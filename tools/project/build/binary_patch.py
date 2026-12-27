"""Rehash fixed-size Mach-O edits while retaining native signature layouts.

Keep original CodeDirectory layouts and drop the stale Apple CMS. Rehash the
entitlements special slot when the caller supplies a native compatibility edit.
Modified CodeDirectory hashes must be added to the future kernel boot trustcache.
"""
import hashlib,plistlib,struct
from pathlib import Path

ALGORITHMS={1:'sha1',2:'sha256',3:'sha256',4:'sha384'}

def der_entitlements(value) -> bytes:
    """Encode the plist types used by project entitlements as DER.

    Dictionaries are sorted SETs of key/value SEQUENCEs; arrays are SEQUENCEs.
    This is the legacy DER entitlement format used by iOS 15 and ldid.
    """
    def item(tag, payload):
        size = len(payload)
        length = bytes([size]) if size < 128 else size.to_bytes((size.bit_length() + 7) // 8, 'big')
        if size >= 128:
            length = bytes([0x80 | len(length)]) + length
        return bytes([tag]) + length + payload

    if isinstance(value, bool):
        return item(1, bytes([int(value)]))
    if isinstance(value, str):
        return item(12, value.encode())
    if isinstance(value, list):
        return item(48, b''.join(der_entitlements(v) for v in value))
    if isinstance(value, dict):
        entries = [item(48, der_entitlements(k) + der_entitlements(v)) for k, v in value.items()]
        return item(49, b''.join(sorted(entries)))
    raise TypeError(type(value).__name__)

def signature_location(data):
 if data[:4]!=b'\xcf\xfa\xed\xfe':raise ValueError('expected thin arm64 Mach-O')
 pos=32
 for _ in range(struct.unpack_from('<I',data,16)[0]):
  cmd,size=struct.unpack_from('<II',data,pos)
  if cmd==0x1d:return struct.unpack_from('<II',data,pos+8)
  pos+=size
 raise ValueError('no embedded signature')

def sign(path, update_entitlements=None):
 path=Path(path);data=bytearray(path.read_bytes());offset,capacity=signature_location(data)
 magic,length,count=struct.unpack_from('>III',data,offset)
 if magic!=0xfade0cc0:raise ValueError('not a signature superblob')
 blobs=[];hashes=[]
 for i in range(count):
  slot,relative=struct.unpack_from('>II',data,offset+12+i*8)
  size,=struct.unpack_from('>I',data,offset+relative+4)
  if slot==0x10000:continue
  blobs.append((slot,bytearray(data[offset+relative:offset+relative+size])))
 entitlements_blob=None
 if update_entitlements is not None:
  slot_index=next(i for i,(slot,_) in enumerate(blobs) if slot==5)
  entitlements=plistlib.loads(blobs[slot_index][1][8:])
  update_entitlements(entitlements)
  xml=plistlib.dumps(entitlements,sort_keys=False)
  entitlements_blob=struct.pack('>II',0xfade7171,len(xml)+8)+xml
  blobs[slot_index]=(5,entitlements_blob)
 for slot,b in blobs:
  magic=struct.unpack_from('>I',b)[0]
  if magic==0xfade0c02:
   flags,hash_offset,identifier,n_special,n_code,limit=struct.unpack_from('>6I',b,12)
   hash_size,kind,platform,page=b[36:40]
   if limit>offset:raise ValueError('code limit overlaps signature')
   if n_code!=(limit+(1<<page)-1)//(1<<page):raise ValueError('unexpected code slot count')
   struct.pack_into('>I',b,12,flags|2)
   if entitlements_blob is not None:
    digest=hashlib.new(ALGORITHMS[kind],entitlements_blob).digest()[:hash_size]
    b[hash_offset-5*hash_size:hash_offset-4*hash_size]=digest
   for n in range(n_code):
    digest=hashlib.new(ALGORITHMS[kind],data[n*(1<<page):min((n+1)*(1<<page),limit)]).digest()[:hash_size]
    b[hash_offset+n*hash_size:hash_offset+(n+1)*hash_size]=digest
   hashes.append(dict(slot=slot,type=kind,cdhash=hashlib.new(ALGORITHMS[kind],b).digest()[:20].hex()))
 cursor=12+8*len(blobs);index=bytearray();payload=bytearray()
 for slot,b in blobs:
  index+=struct.pack('>II',slot,cursor);payload+=b;cursor+=len(b)
 packed=struct.pack('>III',0xfade0cc0,cursor,len(blobs))+index+payload
 if len(packed)>capacity:raise ValueError('signature cannot fit')
 data[offset:offset+capacity]=packed+bytes(capacity-len(packed));path.write_bytes(data)
 return hashes

def verify(path):
    """Read the embedded signature header for existing diagnostics."""
    data = Path(path).read_bytes()
    offset, capacity = signature_location(data)
    magic, length, _ = struct.unpack_from('>III', data, offset)
    if magic != 0xfade0cc0 or length > capacity:
        raise ValueError('Invalid signature superblob')
    return True


def patch_bytes(data, edit, offset=None, *, bounds=None):
    before = bytes.fromhex(edit['before'])
    after = bytes.fromhex(edit['after'])
    if bounds is not None or offset is None:
        start, end = bounds or (0, len(data))
        offset = data.find(before, start, end)
        if offset < 0 or data.find(before, offset + 1, end) >= 0:
            raise ValueError(f"Expected one byte match for {edit.get('section', 'image')}")
    if len(before) != len(after) or data[offset:offset + len(before)] != before:
        raise ValueError(f'Binary patch mismatch at {offset:#x}')
    return offset, after


def section_bounds(sections, section):
    segment, name = section.split('/')
    for candidate in sections:
        if (candidate['segment'], candidate['name']) == (segment, name):
            return candidate['file'], candidate['file'] + candidate['size']
    raise ValueError(f'Mach-O section is absent: {section}')


def append_dylib(data, name, sections):
    from project.dyld.image import align

    count, length = struct.unpack_from('<II', data, 16)
    start = 32 + length
    path = name.encode() + b'\0'
    size = align(24 + len(path), 8)
    first_section = min(section['file'] for section in sections if section['file'])
    if start + size > first_section or any(data[start:start + size]):
        raise ValueError('No padding for an appended Mach-O load command')
    command = struct.pack('<6I', 0xc, size, 24, 0, 0, 0) + path
    data[start:start + size] = command.ljust(size, b'\0')
    struct.pack_into('<II', data, 16, count + 1, length + size)


def _cfstring_xrefs(image, text: dict, needle: bytes) -> list[int]:
    from project.abi.core import adrp_target

    pos = image.data.find(needle)
    if pos < 0:
        return []
    va = image.address(pos)
    cstr_len = len(needle.rstrip(b'\0'))
    cf_vas = set()
    for sec_name in ('__DATA_CONST/__cfstring', '__DATA/__cfstring'):
        try:
            cf = image.section(sec_name)
        except StopIteration:
            continue
        cfraw = image.read(cf['vm'], cf['size'])
        for i in range(0, len(cfraw) - 31, 32):
            ptr, length = struct.unpack_from('<QQ', cfraw, i + 16)
            if length == cstr_len and (ptr == va or (ptr & 0xffffffff) in (va & 0xffffffff, pos)):
                cf_vas.add(cf['vm'] + i)
    if not cf_vas:
        return []
    raw = image.read(text['vm'], text['size'])
    hits = []
    for index in range(0, len(raw) - 4, 4):
        i1 = struct.unpack_from('<I', raw, index)[0]
        if (i1 & 0x9f000000) != 0x90000000:
            continue
        pc = text['vm'] + index
        page = adrp_target(pc, i1)
        i2 = struct.unpack_from('<I', raw, index + 4)[0]
        if (i2 & 0xffc00000) == 0x91000000 and ((i2 >> 5) & 0x1f) == (i1 & 0x1f):
            target = page + ((i2 >> 10) & 0xfff)
            if target in cf_vas:
                hits.append(pc)
    return hits


def _encode_branch(pc: int, target: int, *, link: bool = False) -> bytes:
    delta = target - pc
    if delta % 4 or not -(1 << 27) <= delta < (1 << 27):
        raise ValueError(f'branch out of range: {pc:#x} -> {target:#x}')
    return struct.pack('<I', (0x94000000 if link else 0x14000000) | ((delta >> 2) & 0x3ffffff))


def resolve_mobileactivation_legacy_uik(data: bytes) -> list[tuple[int, bytes]] | None:
    """Dynamically redirect mobileactivationd's UIK lookup to the legacy-SEP SEA helper.

    Returns None when the image does not import _SecKeyCopySystemKey (e.g. iOS 13/14).
    Supports both the iOS 15 copy_uik(BOOL committed, BOOL *is_legacy, NSError **error)
    ABI and the iOS 16+ copy_uik(uint32_t keyType, NSData **pubKey, NSError **error)
    + security_committed_uik_is_legacy(NSError **error) split ABI.
    """
    from project.abi.core import branch_target
    from project.build.macho_locations import Image
    from project.dyld.image import function_starts, stub_symbols

    stubs = stub_symbols(data)
    sck_stubs = [pc for pc, sym in stubs.items() if sym == '_SecKeyCopySystemKey']
    if not sck_stubs:
        return None
    if len(sck_stubs) != 1:
        raise ValueError(f'expected one _SecKeyCopySystemKey stub, found {len(sck_stubs)}')
    sck_stub = sck_stubs[0]
    if not any(sym == '_IOConnectCallMethod' for sym in stubs.values()):
        raise ValueError('mobileactivationd does not import _IOConnectCallMethod')

    image = Image(data)
    text = image.section('__TEXT/__text')
    starts = sorted(function_starts(data))

    def fn_bounds(pc: int) -> tuple[int, int]:
        start = max(s for s in starts if s <= pc)
        end = next((s for s in starts if s > start), text['vm'] + text['size'])
        return start, end

    def calls_in(start: int, end: int, target: int) -> list[int]:
        raw = image.read(start, end - start)
        found = []
        for off in range(0, len(raw), 4):
            w = struct.unpack_from('<I', raw, off)[0]
            if (w & 0xfc000000) == 0x94000000 and branch_target(start + off, w) == target:
                found.append(start + off)
        return found

    uik_xrefs = _cfstring_xrefs(image, text, b'Failed to query UIK.\0')
    candidates = {}
    for pc in uik_xrefs:
        start, end = fn_bounds(pc)
        sck_calls = calls_in(start, end, sck_stub)
        if sck_calls:
            candidates[start] = (end, sck_calls)
    if len(candidates) != 1:
        raise ValueError(f'expected one copy_uik function, found {len(candidates)}')
    (copy_start, (copy_end, sck_calls)), = candidates.items()
    copy_words = [image.word(pc) for pc in range(copy_start, copy_end, 4)]

    # ABI A (iOS 15): copy_uik(BOOL committed, BOOL *is_legacy, NSError **error)
    # Checks cmp w0, #0 and clears *is_legacy (strb wzr, [xN]) before bl _SecKeyCopySystemKey.
    has_cmp_w0_zero = 0x7100001f in copy_words[:32]
    has_clear_legacy = any(
        any((image.word(pc) & 0xffc0001f) == 0x3900001f for pc in range(max(copy_start, call - 32), call, 4))
        for call in sck_calls
    )
    if has_cmp_w0_zero and has_clear_legacy:
        # orr w0, w0, #0x40000000 ; b _SecKeyCopySystemKey
        patch = struct.pack('<I', 0x32020000) + _encode_branch(copy_start + 4, sck_stub)
        return [(image.offset(copy_start), patch)]

    # ABI B (iOS 16+): copy_uik(uint32_t keyType, NSData **pubKey, NSError **error)
    # Checks cmp w0, #2 ; b.ne <sck_block>, then calls security_committed_uik_is_legacy().
    pem_fns = {fn_bounds(pc)[0] for pc in _cfstring_xrefs(image, text, b'Library/uik/uik.pem\0')}
    for idx in range(min(32, len(copy_words) - 1)):
        if copy_words[idx] != 0x7100081f:  # cmp w0, #2
            continue
        bne_pc = copy_start + (idx + 1) * 4
        bne = copy_words[idx + 1]
        if (bne & 0xff00001f) != 0x54000001:  # b.ne
            continue
        disp19 = (bne >> 5) & 0x7ffff
        if disp19 & 0x40000:
            disp19 -= 0x80000
        sck_block = bne_pc + (disp19 << 2)
        if not any(sck_block <= call < sck_block + 32 for call in sck_calls):
            continue
        is_legacy_fn = None
        for probe in range(bne_pc + 4, min(copy_end, bne_pc + 32), 4):
            w = image.word(probe)
            if (w & 0xfc000000) == 0x94000000:
                target = branch_target(probe, w)
                if target in pem_fns and target != copy_start:
                    is_legacy_fn = target
                    break
        if is_legacy_fn is not None:
            return [
                (image.offset(bne_pc), _encode_branch(bne_pc, sck_block)),
                (image.offset(is_legacy_fn), struct.pack('<II', 0x52800020, 0xd65f03c0)),
            ]

    raise ValueError(f'unrecognized copy_uik ABI at {copy_start:#x}')


def build_helper_dylib(spec: dict, output: Path, *, release: dict | None = None) -> dict:
    """Compile a declarative helper dylib for a binary patch profile."""
    import shutil
    import subprocess
    from project import ROOT
    from project.build import context

    rel = release or context.RELEASE
    sdk_ver = str(rel['sdk'])
    sdk_dir = ROOT / 'tools/sdk' / rel['sdk_source']['directory']
    min_ios = f"{rel['major']}.0"
    compiler = shutil.which('clang')
    linker = shutil.which('ld64.lld')
    if not compiler or not linker:
        raise RuntimeError('clang and ld64.lld are required to build binary patch helper dylibs')

    source = ROOT / spec['source']
    install_name = spec['install_path']
    output.parent.mkdir(parents=True, exist_ok=True)
    cmd = [
        compiler,
        f'--target=arm64-apple-ios{min_ios}',
        '-isysroot', str(sdk_dir),
        '-Wall', '-Wextra', '-Werror',
        *spec.get('cflags', []),
        f'--ld-path={linker}',
        f'-Wl,-platform_version,ios,{min_ios},{sdk_ver},-adhoc_codesign',
        '-Wl,-install_name,' + install_name,
        *spec.get('ldflags', []),
        str(source),
        '-o', str(output),
    ]
    subprocess.run(cmd, check=True)
    output.chmod(0o755)
    raw = output.read_bytes()
    from project.dyld.image import commands as macho_commands
    from project.dyld.recover import layout
    if any(kind == 0x80000034 for _, kind, _ in macho_commands(raw)):
        raise ValueError(f'helper dylib unexpectedly contains LC_DYLD_CHAINED_FIXUPS: {output}')
    if struct.unpack_from('<I', raw, 24)[0] & 0x80000000:
        raise ValueError(f'helper dylib unexpectedly sets MH_DYLIB_IN_CACHE: {output}')
    _, secs = layout(raw)
    if not any(s['name'] == '__interpose' and s['size'] > 0 for s in secs):
        raise ValueError(f'helper dylib is missing __interpose section: {output}')
    return dict(path=str(output), install_path=install_name, sha256=hashlib.sha256(raw).hexdigest())



def resolve_profile(data, profile):
    from project.dyld.recover import layout

    if profile.get('strategy') == 'mobileactivation_legacy_uik':
        return profile, resolve_mobileactivation_legacy_uik(data)
    if 'anchors' in profile:
        from project.build.macho_locations import resolve_recipe
        return profile, resolve_recipe(data, profile)
    for candidate in profile.get('variants', [profile]):
        patches = candidate['patches']
        sections = layout(data)[1] if any('section' in edit for edit in patches) else []
        try:
            edits = [patch_bytes(data, edit, bounds=section_bounds(sections, edit['section'])
                                 if 'section' in edit else None) for edit in patches]
        except ValueError as error:
            mismatch = error
            continue
        # Match against the unchanged image, then write only the changed span.
        # Neighbouring context windows may overlap without restoring old code.
        changes = []
        for offset, after in edits:
            original = data[offset:offset + len(after)]
            changed = [index for index, (a, b) in enumerate(zip(original, after)) if a != b]
            if changed:
                start, end = changed[0], changed[-1] + 1
                changes.append((offset + start, after[start:end]))
        return {**profile, **candidate}, changes
    raise mismatch


def apply_profile(source: Path, output: Path, profile_path: Path, *,
                  root: Path | None = None, release: dict | None = None) -> dict:
    import json
    from project.dyld.recover import layout

    data = bytearray(source.read_bytes())
    profile, edits = resolve_profile(data, json.loads(profile_path.read_text()))
    if edits is None:
        return dict(profile=str(profile_path), output=str(output), applied=False, patch_count=0)
    dependency = profile.get('append_dylib')
    for offset, after in edits:
        data[offset:offset + len(after)] = after
    if dependency:
        append_dylib(data, dependency, layout(data)[1])
    growth = profile.get('signature_growth', {}).get('bytes',
        profile.get('append_bytes', profile.get('output_size', len(data)) - profile.get('source_size', len(data))))
    if 'signature_growth' in profile:
        from project.dyld.image import commands
        for at, kind, _ in commands(data):
            if kind == 0x1d:
                capacity, = struct.unpack_from('<I', data, at + 12)
                struct.pack_into('<I', data, at + 12, capacity + growth)
            elif kind == 0x19 and data[at + 8:at + 24].rstrip(b'\0') == b'__LINKEDIT':
                length, = struct.unpack_from('<Q', data, at + 48)
                length += growth
                alignment = profile['signature_growth']['alignment']
                struct.pack_into('<Q', data, at + 48, length)
                struct.pack_into('<Q', data, at + 32, (length + alignment - 1) & -alignment)
    data.extend(bytes(growth))
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(data)
    entitlements = profile.get('entitlements')
    def update_entitlements(values):
        for key, additions in entitlements.get('append', {}).items():
            values[key].extend(additions)
        values.update(entitlements.get('set', {}))
    hashes = sign(output, update_entitlements=update_entitlements if entitlements else None)
    output.chmod(0o755)
    helper_result = None
    if 'helper' in profile and root is not None:
        helper_spec = profile['helper']
        helper_out = root / helper_spec['install_path'].lstrip('/')
        helper_result = build_helper_dylib(helper_spec, helper_out, release=release)
    result = dict(profile=str(profile_path), output=str(output), applied=True,
                  sha256=hashlib.sha256(output.read_bytes()).hexdigest(),
                  cdhashes=hashes, patch_count=len(edits) + (2 if dependency else 0))
    if helper_result is not None:
        result['helper'] = helper_result
    return result


def main(argv=None):
 import argparse,json
 parser=argparse.ArgumentParser(description='Apply a userland binary patch profile and rehash its native signature')
 parser.add_argument('--profile',type=Path,required=True)
 parser.add_argument('--input',type=Path,required=True)
 parser.add_argument('--output',type=Path,required=True)
 args=parser.parse_args(argv)
 print(json.dumps(apply_profile(args.input,args.output,args.profile),indent=2))
 return 0


if __name__=='__main__':
 raise SystemExit(main())
