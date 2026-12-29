#!/usr/bin/env python3
"""Generate the N51 personality and BBU cache profile on the host.

Original machine code/LSDA: Apple Inc., libBBUpdaterDynamic16H88 and17H35.
Ported from local/baseband-runtime/{plan-personality.py,factory-audit,
loader-audit/relocate.py,unwind-audit}. No USB or installation actions.
"""
import argparse
import hashlib
import json
import mmap
from pathlib import Path
import struct
import subprocess

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

from project import ROOT
from project.abi.macho import MachO
from project.gpu.dyld_abi import Cache
from project.gpu.standalone_macho import PAGE, align

from project.build.context import PATCH_DIR
from project.dyld.cache import uleb
from project.dyld.fixups import bindings, encode_uleb
from project.dyld.image import function_starts
from project.build.macho_locations import Image

HERE = PATCH_DIR
STEM = 'commcenter-radio-module'
BBU = '/usr/lib/libBBUpdaterDynamic.dylib'
COMM = '/System/Library/Frameworks/CoreTelephony.framework/Support/libCommCenterBase.dylib'
LOADER_GATES = 0x580  # Layout of the assembled overlay inside the loader cave.


def branch(pc, target, link=False):
    delta = target-pc
    assert delta % 4 == 0 and -(1<<27) <= delta < (1<<27)
    return struct.pack('<I', (0x94000000 if link else 0x14000000) | ((delta>>2)&0x3ffffff))


def adrp(reg, pc, target):
    delta = ((target&~4095)-(pc&~4095))>>12
    assert -(1<<20) <= delta < (1<<20)
    return struct.pack('<I', 0x90000000|((delta&3)<<29)|(((delta>>2)&0x7ffff)<<5)|reg)


def far_tail(pc, target):
    return adrp(16,pc,target)+struct.pack('<II',0x91000210|((target&4095)<<10),0xd61f0200)


def symbol_tables(m):
    result = {v['address']:k for k,v in m.symbols().items() if v['address']}
    for cmd,pos,_ in m.commands:
        if cmd==2: so,n,st,ss=struct.unpack_from('<4I',m.data,pos+8)
        if cmd==0xb: io,ic=struct.unpack_from('<2I',m.data,pos+56)
    strings=m.data[st:st+ss]; names=[]
    for i in range(n):
        at=struct.unpack_from('<I',m.data,so+16*i)[0]
        names.append(strings[at:strings.find(b'\0',at)].decode(errors='replace'))
    for cmd,pos,_ in m.commands:
        if cmd!=0x19: continue
        for number in range(struct.unpack_from('<I',m.data,pos+64)[0]):
            row=struct.unpack_from('<16s16sQQIIIIIIII',m.data,pos+72+80*number)
            if row[0].rstrip(b'\0')!=b'__stubs': continue
            for i in range(row[3]//row[10]):
                number=struct.unpack_from('<I',m.data,io+4*(row[9]+i))[0]
                result[row[2]+i*row[10]]=names[number]
    return result,names


def object_calls(m):
    _,names=symbol_tables(m)
    # Relocatable section records retain their relocation offset/count.
    for cmd,pos,_ in m.commands:
        if cmd!=0x19: continue
        for i in range(struct.unpack_from('<I',m.data,pos+64)[0]):
            row=struct.unpack_from('<16s16sQQIIIIIIII',m.data,pos+72+80*i)
            if row[0].rstrip(b'\0')!=b'__text': continue
            for j in range(row[7]):
                off,bits=struct.unpack_from('<iI',m.data,row[6]+8*j)
                assert bits>>28==2 and bits>>27&1
                yield off,names[bits&0xffffff]


def compile_sources(out, bbu_cave, gate_cave, symbols):
    obj=out/'personality.o'
    subprocess.run(['clang','--target=arm64-apple-ios13.0','-Os','-ffreestanding','-fno-stack-protector','-c',str(HERE/'sources'/(STEM+'.c')),'-o',str(obj)],check=True)
    ao=out/'gates.o'; elf=out/'gates.elf'
    subprocess.run(['clang','--target=aarch64-none-elf','-c',str(HERE/'sources'/(STEM+'.S')),'-o',str(ao)],check=True)
    subprocess.run([
        'ld.lld', f'-Ttext={bbu_cave:#x}', f'--section-start=.loader_gates={gate_cave:#x}',
        '--entry=bbu_helper_anchor', *[f'--defsym={name}={address:#x}' for name, address in symbols.items()],
        str(ao), '-o', str(elf),
    ], check=True)
    blobs=[]
    for section,name in [('.text','bbu.bin'),('.loader_gates','loader-gates.bin')]:
        target=out/name
        subprocess.run(['llvm-objcopy','-O','binary','--only-section='+section,str(elf),str(target)],check=True)
        blobs.append(target.read_bytes())
    return MachO(obj),*blobs


def personality(obj, locations, hardware_config):
    sec = next(section for section in obj.sections if section['name'] == '__text')
    code = bytearray(obj.read(sec['address'], sec['size']))
    origin = locations['personality_cave']
    helper = origin + 12
    thunk = helper + len(code)
    targets = {
        '_TelephonyRadiosGetProduct': locations['product_stub'],
        '_TelephonyRadiosGetHardwareConfig': thunk,
    }
    for offset, symbol in object_calls(obj):
        code[offset:offset + 4] = branch(helper + offset, targets[symbol], True)
    return (struct.pack('<I', 0xaa1303e0) + branch(origin + 4, helper, True)
            + branch(origin + 8, locations['personality_continue']) + code
            + far_tail(thunk, hardware_config))


def binding_addresses(image, rules):
    command = next(at for kind, at, _ in image.commands if kind in (0x22, 0x80000022))
    offset, size = struct.unpack_from('<II', image.data, command + 16)
    entries = tuple(bindings(image.data[offset:offset + size]))
    addresses = []
    for rule in rules:
        entry, = (row for row in entries if row.symbol == rule['symbol'] and row.addend == rule['addend'])
        addresses.append(image.segments[entry.segment]['vmaddr'] + entry.offset)
    return addresses


def call_site_bounds(raw):
    # The original EUR loader and GSM caller use omitted LPStart and type
    # tables with unsigned LEB128 call-site records.
    assert raw[:3] == b'\xff\xff\x01'
    size, start = uleb(raw, 3)
    return start, start + size


def compact_lsda(image, function):
    section = next(section for section in image.sections if section['name'] == '__unwind_info')
    raw = image.read(section['address'], section['size'])
    index, count = struct.unpack_from('<II', raw, 20)
    first, = struct.unpack_from('<I', raw, index + 8)
    end, = struct.unpack_from('<I', raw, index + 12 * (count - 1) + 8)
    base = next(segment['vmaddr'] for segment in image.segments if segment['name'] == '__TEXT')
    offset, = (lsda for pc, lsda in struct.iter_unpack('<II', raw[first:end]) if base + pc == function)
    address = base + offset
    section = next(section for section in image.sections if section['name'] == '__gcc_except_tab')
    raw = image.read(address, section['address'] + section['size'] - address)
    _, end = call_site_bounds(raw)
    return address, raw[:end]


def call_sites(raw):
    cursor, end = call_site_bounds(raw)
    while cursor < end:
        start, cursor = uleb(raw, cursor)
        size, cursor = uleb(raw, cursor)
        landing, cursor = uleb(raw, cursor)
        _, cursor = uleb(raw, cursor)
        yield start, start + size, landing


def personality_lsda(image, locations, address):
    constructor = locations['personality_ctor']
    dispatch = locations['personality_dispatch'] - constructor
    _, raw = compact_lsda(image, constructor)
    landing, = (landing for start, end, landing in call_sites(raw) if start <= dispatch < end)
    # The bridge retains the original constructor landing pad. LPStart is
    # relative to the address of its encoded pointer.
    call_site = b'\0\x0c' + encode_uleb(landing) + b'\0'
    return (b'\x1b' + struct.pack('<i', constructor - (address + 1)) +
            b'\xff\x01' + encode_uleb(len(call_site)) + call_site)


def loader_extent(donor, origin):
    return next(pc for pc in function_starts(donor.data) if pc > origin) - origin


def relocate_loader(old, new, origin, start, targets, data_targets, external):
    oldnames, _ = symbol_tables(old)
    newnames = {symbol: address for address, symbol in symbol_tables(new)[0].items()}
    original = old.read(start, loader_extent(old, start))
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    instructions = list(md.disasm(original, start))
    blob = bytearray(original)
    changes, thunks, strings = [], {}, {}

    def append(data, alignment=4):
        blob.extend(bytes((-len(blob)) % alignment))
        address = origin + len(blob)
        blob.extend(data)
        return address

    for ins in instructions:
        if ins.mnemonic != 'bl':
            continue
        address = ins.operands[0].imm
        symbol = oldnames.get(address)
        if address in targets:
            target = targets[address]
        else:
            target = newnames[symbol] if symbol in newnames else external[symbol]
        offset = ins.address - start
        site = origin + offset
        if not -(1 << 27) <= target - site < (1 << 27):
            if target not in thunks:
                thunks[target] = append(far_tail(align(origin + len(blob), 4), target))
            target = thunks[target]
        blob[offset:offset + 4] = branch(site, target, True)
        changes.append(dict(source=hex(ins.address), destination=hex(site), kind='call',
                            original_target=hex(address), target=hex(target), symbol=symbol))

    for ins, consumer in zip(instructions, instructions[1:]):
        if ins.mnemonic != 'adrp':
            continue
        base = ins.operands[1].imm
        address = base + (consumer.operands[2].imm if consumer.mnemonic == 'add'
                          else consumer.operands[1].mem.disp)
        if address in data_targets:
            target = data_targets[address]
        else:
            if address not in strings:
                offset = old.offset(address)
                strings[address] = append(old.data[offset:old.data.index(0, offset) + 1], 1)
            target = strings[address]
        offset = ins.address - start
        site = origin + offset
        blob[offset:offset + 4] = adrp(ins.bytes[0] & 31, site, target)
        word, = struct.unpack('<I', consumer.bytes)
        value = target & 4095 if consumer.mnemonic == 'add' else (target & 4095) // 8
        offset = consumer.address - start
        blob[offset:offset + 4] = struct.pack('<I', (word & ~(0xfff << 10)) | (value << 10))
        changes.append(dict(source=hex(ins.address), destination=hex(site), kind='data',
                            original_target=hex(address), target=hex(target)))

    _, lsda = compact_lsda(old, start)
    lsda_address = append(lsda)
    return bytes(blob), changes, lsda_address


def unwind_table(m, raw=None):
    sec = next(s for s in m.sections if s['name'] == '__unwind_info')
    if raw is None:
        raw = m.read(sec['address'], sec['size'])
    h = struct.unpack_from('<7I', raw)
    common=list(struct.unpack_from('<'+'I'*h[2],raw,h[1]));idx=[struct.unpack_from('<III',raw,h[5]+12*i) for i in range(h[6])]
    funcs=[]
    for first in idx[:-1]:
        f,p,_=first;k,e,n,co,cn=struct.unpack_from('<I4H',raw,p);assert k==3
        enc=common+list(struct.unpack_from('<'+'I'*cn,raw,p+co))
        for i in range(n):
            x=struct.unpack_from('<I',raw,p+e+4*i)[0];funcs.append((f+(x&0xffffff),enc[x>>24]))
    return sec,raw,h,common,idx,funcs


def prepend_unwind(m, entries):
    sec,raw,h,common,idx,funcs=unwind_table(m);new=bytearray(raw)
    records=[(f,l) for f,e,l in entries if l is not None];delta=len(records)*8
    f0,p0,l0=idx[0];nextp=idx[1][1];k,eo,n,co,cn=struct.unpack_from('<I4H',raw,p0);end=p0+co+cn*4
    assert end+delta+4*len(entries)<=nextp and not any(raw[end:nextp])
    new[l0+delta:p0+delta]=raw[l0:p0]
    for i,row in enumerate(records):struct.pack_into('<II',new,l0+8*i,*row)
    for i,(f,p,l) in enumerate(idx):struct.pack_into('<III',new,h[5]+12*i,entries[0][0] if i==0 else f,p0+delta if i==0 else p,l if i==0 else l+delta)
    p=p0+delta;struct.pack_into('<I4H',new,p,3,eo,n+len(entries),co+4*len(entries),cn)
    for i,(f,e,l) in enumerate(entries):struct.pack_into('<I',new,p+eo+4*i,(common.index(e)<<24)|(f-entries[0][0]))
    for i in range(n):
        word=struct.unpack_from('<I',raw,p0+eo+4*i)[0];struct.pack_into('<I',new,p+eo+4*(i+len(entries)),(word&0xff000000)|((word&0xffffff)+f0-entries[0][0]))
    new[p+co+4*len(entries):p+co+4*len(entries)+cn*4]=raw[p0+co:end]
    return sec, bytes(new), nextp


def personality_unwind(m, raw, origin, size):
    _, raw, h, common, idx, _ = unwind_table(m, raw)
    new = bytearray(raw)
    f0,p0,l0=idx[0];f1,p1,l1=idx[1];_,_,le=idx[2]
    _,_,_,c0,cn0=struct.unpack_from('<I4H',raw,p0);end0=p0+c0+cn0*4
    _,e1,n1,c1,cn1=struct.unpack_from('<I4H',raw,p1);end1=p1+c1+cn1*4
    assert p1-end0==20 and end1==len(raw)
    lsda = origin + size
    new[p0:p0+8]=struct.pack('<II', origin, lsda);new[p0+8:end0+8]=raw[p0:end0]
    np = p1 - 12
    added = [(origin, 0x5400001f), (origin + 12, 0x04000001), (lsda - 12, 0x02000000)]
    struct.pack_into('<I4H',new,np,3,e1,n1+3,c1+12,cn1);new[np+e1:np+e1+4*n1]=raw[p1+e1:p1+e1+4*n1]
    for i,(f,e) in enumerate(added):struct.pack_into('<I',new,np+e1+4*(n1+i),(common.index(e)<<24)|(f-f1))
    new[np+c1+12:np+c1+12+4*cn1]=raw[p1+c1:end1]
    for i,row in enumerate([(f0,p0+8,l0),(f1,np,l1),(lsda,0,le+8)]):struct.pack_into('<III',new,h[5]+12*i,*row)
    return bytes(new)


def cache_image(cache, name):
    if len(cache._data) > 1:
        return Image(cache.image(name).data)
    return Image(cache.data, cache.offset(cache.images[name]), cache.maps)


def generate(cache, donor, out, *, profile=None):
    profile = profile if profile is not None else json.loads((HERE / (STEM + '.json')).read_text())
    bb = cache.image(BBU)
    comm = cache.image(COMM)
    b = cache_image(cache, BBU).anchors(profile['bbu_anchors'])
    c = cache_image(cache, COMM).anchors(profile['commcenter_anchors'])
    d = Image(donor.data).anchors(profile['donor_anchors'])
    external = {symbol: address for path, rules in profile['external_anchors'].items()
                for symbol, address in cache_image(cache, path).anchors(rules).items()}

    gate_cave = c['loader_cave'] + LOADER_GATES
    symbols = {name: b[name] for name in profile['gate_symbols']}
    symbols.update(orig_new=b['native_new'], native_radio=external['native_radio'],
                   native_resume=external['native_resume'], migrated_slot4=c['loader_cave'])
    obj, bbu, gates = compile_sources(out, b['cave'], gate_cave, symbols)

    words = profile['word_patches']
    patches = []

    def patch(address, data, reason):
        patches.append(dict(address=hex(address), offset=cache.offset(address),
                            before=cache.read(address, len(data)).hex(), after=data.hex(), reason=reason))

    def redirect(address, target, reason):
        patch(address, branch(address, target), reason)

    bridge = personality(obj, c, external['hardware_config'])
    patch(c['personality_cave'], bridge,
          'N51 native hardware module, Mav7 capability, always-on, iPhone carrier directory and five packet contexts')
    redirect(c['personality_dispatch'], c['personality_cave'], 'Original Unknown personality branch to N51 helper')
    patch(b['cave'], bbu[:236], 'Radio1 Initializer and original seven programmer timeouts')
    patch(b['communication_mask'], bytes.fromhex(words['communication_mask']), 'Communication mask44→46')
    redirect(b['initializer_dispatch'], b['cave'], 'Radio1 BBUEUR5Initializer')
    patch(b['personalization_mask'], bytes.fromhex(words['personalization_mask']), 'Personalization mask15c→15e')
    patch(b['timeout_range'], bytes.fromhex(words['timeout_lower_bound']), 'Loader timeout range lower bound1')
    patch(b['timeout_range'] + 4, bytes.fromhex(words['timeout_length']), 'Loader timeout range length11')
    redirect(b['timeout_dispatch'], b['cave'] + 0x28, 'Radio1 programmer timeout dispatcher')
    patch(b['cave'] + 0xf0, bbu[0xf0:0x120], 'Radio1 BBUEUR4Programmer constructor')
    redirect(b['programmer_dispatch'], b['cave'] + 0xf0, 'Radio1 programmer factory dispatcher')
    patch(b['cave'] + 0x120, bbu[0x120:], 'Original operator-delete/Resume paths and constructor LSDAs')

    bbu_relative = b['cave'] - cache.images[BBU]
    sec, unwind, split = prepend_unwind(bb, [
        (bbu_relative, 0x54000001, bbu_relative + 0x150),
        (bbu_relative + 0x28, 0x04000001, None),
        (bbu_relative + 0xf0, 0x54000003, bbu_relative + 0x164),
        (bbu_relative + 0x120, 0x04000001, None),
        (bbu_relative + 0x138, 0x04000003, None),
    ])
    patch(sec['address'], unwind[:split], 'BBU helper compact unwind; all original entries retained')

    targets = {d[name]: b[name] for name in profile['loader_call_map']}
    data_targets = {d[name]: b[name] for name in profile['loader_data_map']}
    binding_rules = profile['loader_bindings']
    data_targets.update(zip(binding_addresses(donor, binding_rules), binding_addresses(bb, binding_rules)))
    relocated, relocations, loader_lsda = relocate_loader(
        donor, bb, c['loader_cave'], d['loader'], targets, data_targets, external)
    loader = relocated + bytes(LOADER_GATES - len(relocated)) + gates
    patch(c['loader_cave'], loader, 'Apple16H88 EUR4 loader bytes/LSDA relocated to17H35, native13 factory and gates')
    redirect(b['factory_dispatch'], gate_cave, 'Loader factory radio1')
    redirect(b['personalization_reader'], gate_cave + 0x40, 'Loader personalization reader radio1')
    redirect(b['name_getter'], gate_cave + 0x70, 'Loader name radio1')

    comm_base = cache.images[COMM]
    gate_relative = gate_cave - comm_base
    sec, unwind, second_page = prepend_unwind(comm, [
        (c['loader_cave'] - comm_base, 0x54000017, loader_lsda - comm_base),
        (gate_relative, 0x54000001, gate_relative + 0xac),
        (gate_relative + 0x40, 0x04000000, None),
        (gate_relative + 0x70, 0x04000000, None),
    ])
    personality_cave = c['personality_cave']
    unwind = personality_unwind(comm, unwind, personality_cave - comm_base, len(bridge))
    boundary = align(sec['address'] + second_page, PAGE)
    split = boundary - sec['address']
    patch(sec['address'], unwind[:split], 'Final CommCenterBase compact-unwind page1 including Loader and personality')
    patch(boundary, unwind[split:], 'Final CommCenterBase compact-unwind page2 including personality tail')

    address = personality_cave + len(bridge)
    patch(address, personality_lsda(comm, c, address),
          'Personality bridge original-caller cleanup LSDA using pcrel LPStart')
    (out / 'loader-relocations.json').write_text(json.dumps(relocations, indent=2) + '\n')
    return patches


def prepare_candidate(source, patches, out, donor, profile):
    from project.build.shared_cache_patch import rehash
    from project.build.signing import code_directory_hashes

    with source.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_COPY) as data:
        signature_offset, capacity = struct.unpack_from('<QQ', data, 40)
        for p in patches:
            before=bytes.fromhex(p['before']);after=bytes.fromhex(p['after']);off=p['offset']
            assert len(before)==len(after) and data[off:off+len(before)]==before
            data[off:off+len(after)]=after
        signature=rehash(data,data[signature_offset:signature_offset+capacity])
        assert len(signature)<=capacity
        signature+=bytes(capacity-len(signature));data[signature_offset:signature_offset+capacity]=signature
        digest=hashlib.sha256(data).hexdigest()
        with (out/'dyld_shared_cache_arm64').open('wb') as candidate:candidate.write(data)
        (out/'cache-signature.bin').write_bytes(signature)
        entries=b''.join(sorted(set(code_directory_hashes(signature))))
        (out/'cache.tc').write_bytes(struct.pack('<I16sI',1,hashlib.sha256(entries).digest()[:16],len(entries)//22)+entries)
        report = dict(description=profile['description'], patches=patches, output_sha256=digest)
    generator = Path(__file__).resolve().relative_to(ROOT)
    report['source_files'] = profile['source_files']
    report['reproduce'] = dict(generator=str(generator), donor_image=str(donor.path),
                               prepare_cache=str(source), output_directory=str(out))
    loader = Image(donor.data).anchors(profile['donor_anchors'])['loader']
    size = loader_extent(donor, loader)
    lsda, lsda_data = compact_lsda(donor, loader)
    report['provenance'] = dict(profile['provenance'], loader_function=hex(loader), loader_bytes=size,
                                loader_sha256=hashlib.sha256(donor.read(loader, size)).hexdigest(),
                                loader_lsda=hex(lsda), loader_lsda_bytes=len(lsda_data))
    report['validation'] = dict(cdhashes=[entry[:20].hex() for entry in code_directory_hashes(signature)],
                                cold_boot_verified=False, full_radio_service_verified=False, installed=False)
    (out / 'profile.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(dict(candidate=str(out / 'dyld_shared_cache_arm64'), sha256=digest,
                          cdhashes=report['validation']['cdhashes']), indent=2))
    return report


def main(argv=None):
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path)
    p.add_argument('--donor-image',type=Path,required=True)
    p.add_argument('--output-directory',type=Path,required=True)
    p.add_argument('--prepare-cache',type=Path)
    a=p.parse_args(argv)
    source = a.prepare_cache or a.cache
    if source is None:
        p.error('--cache or --prepare-cache is required')
    a.output_directory.mkdir(parents=True, exist_ok=True)
    donor = MachO(a.donor_image)
    profile = json.loads((HERE / (STEM + '.json')).read_text())
    patches = generate(Cache(source, rebase=False), donor, a.output_directory, profile=profile)
    path=a.output_directory/'patches.json';path.write_text(json.dumps(dict(patches=patches),indent=2)+'\n')
    if a.prepare_cache:prepare_candidate(source, patches, a.output_directory, donor, profile)
    else:print(path)
    return 0


if __name__=='__main__':main()
