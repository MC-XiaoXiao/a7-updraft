"""Turn an existing dyld extraction into a page-mappable standalone image.

No cache extraction is performed. Preferred code/data addresses are preserved;
file layout and dyld fixups are rebuilt for the native16KB loader. Bind opcodes
are decoded into addresses before segments are rounded/coalesced. Lazy imports
become ordinary eager imports, avoiding stale stub-helper byte offsets.
"""
from collections import defaultdict
from dataclasses import dataclass
import struct
from pathlib import Path
from project.abi.macho import MachO

PAGE = 16384


def align(value, unit=PAGE):
    return (value+unit-1)&-unit


def read_leb(data, position, signed=False):
    value = shift = 0
    while True:
        byte = data[position]; position += 1
        value |= (byte&127)<<shift; shift += 7
        if not byte&128:
            if signed and byte&64: value -= 1<<shift
            return value,position


def leb(value, signed=False):
    output = bytearray()
    while True:
        byte = value&127; value >>= 7
        done = (value==0 and not byte&64) or (value==-1 and byte&64) if signed else value==0
        output.append(byte if done else byte|128)
        if done: return output


@dataclass
class Binding:
    address: int
    symbol: str
    ordinal: int
    flags: int
    kind: int
    addend: int


def bindings(data, segments, *, lazy=False, weak=False):
    """Decode pointer bind records; return weak definitions separately."""
    result,definitions = [],{}
    position = address = ordinal = flags = addend = 0
    kind,symbol = 1,''
    while position<len(data):
        byte = data[position]; position += 1
        op,imm = byte&0xf0,byte&15
        if op==0:
            if not lazy: break
            address = ordinal = flags = addend = 0; kind,symbol = 1,''
        elif op==0x10: ordinal = imm
        elif op==0x20: ordinal,position = read_leb(data,position)
        elif op==0x30: ordinal = imm-16 if imm else 0
        elif op==0x40:
            end = data.index(0,position)
            symbol = data[position:end].decode(); position = end+1; flags = imm
            if weak: definitions[symbol] = flags
        elif op==0x50: kind = imm
        elif op==0x60: addend,position = read_leb(data,position,True)
        elif op==0x70:
            offset,position = read_leb(data,position)
            address = (segments[imm]['vmaddr']+offset)&0xffffffffffffffff
        elif op==0x80:
            delta,position = read_leb(data,position); address = (address+delta)&0xffffffffffffffff
        elif op in (0x90,0xa0,0xb0,0xc0):
            count,skip = 1,0
            if op==0xa0: skip,position = read_leb(data,position)
            elif op==0xb0: skip = imm*8
            elif op==0xc0:
                count,position = read_leb(data,position)
                skip,position = read_leb(data,position)
            for _ in range(count):
                result.append(Binding(address,symbol,ordinal,flags,kind,addend))
                address = (address+8+skip)&0xffffffffffffffff
        else: raise ValueError(f'Unsupported bind opcode {byte:#x}')
    return result,definitions


def _segment_location(groups, address):
    for index,group in enumerate(groups):
        if group['vmaddr']<=address<group['vmaddr']+group['vmsize']:
            return index,address-group['vmaddr']
    raise ValueError(f'Fixup outside image: {address:#x}')


def encode_bindings(entries, groups, definitions=None):
    output = bytearray()
    if definitions is not None:
        by_name = defaultdict(list)
        for entry in entries: by_name[entry.symbol].append(entry)
        names = sorted(set(definitions)|set(by_name))
        ordered = [(name,by_name[name]) for name in names]
    else: ordered = [(entry.symbol,[entry]) for entry in entries]
    for name,items in ordered:
        flags = definitions.get(name,0) if definitions is not None else items[0].flags
        output += bytes([0x40|flags])+name.encode()+b'\0'
        for entry in items:
            if entry.kind!=1: raise ValueError('Expected ARM64 pointer binding')
            if definitions is None:
                if entry.ordinal<0: output.append(0x30|(entry.ordinal&15))
                elif entry.ordinal<16: output.append(0x10|entry.ordinal)
                else: output.append(0x20); output += leb(entry.ordinal)
            segment,offset = _segment_location(groups,entry.address)
            output += bytes([0x51,0x60])+leb(entry.addend,True)
            output += bytes([0x70|segment])+leb(offset)+b'\x90'
    return output+b'\0'


def encode_rebases(addresses, groups):
    output = bytearray([0x11])
    for address in sorted(addresses):
        segment,offset = _segment_location(groups,address)
        output += bytes([0x20|segment])+leb(offset)+b'\x51'
    return output+b'\0'


def _section_commands(image):
    result,ordinal = defaultdict(list),0
    for cmd,position,_ in image.commands:
        if cmd!=0x19: continue
        count, = struct.unpack_from('<I',image.data,position+64)
        vm, = struct.unpack_from('<Q',image.data,position+24)
        for i in range(count):
            ordinal += 1
            raw = bytearray(image.data[position+72+i*80:position+152+i*80])
            result[vm].append((ordinal,raw))
    return result


def standalone(image: MachO, data: bytearray, *, additions=(), extra_rebases=(), extra_bindings=(),
               dependencies=(), binding_overrides=None, retarget_symbols=False, move_imageinfo=False):
    """Build from modified extraction bytes and optional source-owned segments.

    An addition contains name/vmaddr/vmsize/prot/blob and section byte records.
    All code addresses stay fixed, so its existing ADRP/branch displacements
    remain valid. The return value is unsigned; signing follows this stage.
    """
    base = image.segments[0]['vmaddr']
    linkedit = next(s for s in image.segments if s['name']=='__LINKEDIT')
    section_commands = _section_commands(image)
    dyld = next((p for c,p,_ in image.commands if c in (0x22,0x80000022)), None)
    if dyld is None:
        # Split caches retain only the export trie. The caller supplies the
        # exact slide-chain sites instead of inferring rebases from data words.
        trie = next(p for c,p,_ in image.commands if c==0x80000033)
        fields = (0,)*8 + struct.unpack_from('<2I',data,trie+8)
    else:
        fields = struct.unpack_from('<10I',data,dyld+8)
    normal,_ = bindings(data[fields[2]:fields[2]+fields[3]],image.segments)
    normal += list(extra_bindings)
    weak,definitions = bindings(data[fields[4]:fields[4]+fields[5]],image.segments,weak=True)
    lazy,_ = bindings(data[fields[6]:fields[6]+fields[7]],image.segments,lazy=True)
    if binding_overrides:
        for binding in normal + lazy:
            replacement = binding_overrides.get((binding.ordinal, binding.symbol))
            if replacement:
                binding.ordinal, binding.symbol = replacement
    # Cached extraction's rebase stream is empty. Every internally addressed
    # pointer in its writable metadata needs a real image-slide fixup. Imported
    # locations are owned by bind/weak-bind instead, including eager lazy GOTs.
    if fields[1]: raise ValueError('Expected an extraction without an existing rebase stream')
    imported = {b.address for b in normal+weak+lazy}
    rebases = set(extra_rebases)
    for segment in (image.segments if dyld is not None else ()):
        if segment['prot']&4 or segment['name']=='__LINKEDIT': continue
        for address in range(align(segment['vmaddr'],8),segment['vmaddr']+segment['filesize']-7,8):
            if address in imported: continue
            pointer, = struct.unpack_from('<Q',data,image.offset(address))
            if any(s['vmaddr']<=pointer<s['vmaddr']+s['vmsize'] for s in image.segments):
                rebases.add(address)
    members = []
    for index,segment in enumerate(image.segments):
        if segment is linkedit: continue
        p = next(p for c,p,_ in image.commands if c==0x19
                 and struct.unpack_from('<Q',image.data,p+24)[0]==segment['vmaddr'])
        maxprot,initprot,_,flags = struct.unpack_from('<iiII',image.data,p+56)
        member = dict(segment,old_index=index,maxprot=maxprot,flags=flags,
                      blob=data[segment['fileoff']:segment['fileoff']+segment['filesize']],
                      sections=section_commands[segment['vmaddr']])
        member['start'] = base+((segment['vmaddr']-base)&-PAGE)
        member['end'] = base+align(segment['vmaddr']-base+segment['vmsize'])
        members.append(member)
    for i,addition in enumerate(additions):
        member = dict(addition,old_index=len(image.segments)+i,maxprot=addition['prot'],flags=0)
        member['start'] = base+((member['vmaddr']-base)&-PAGE)
        member['end'] = base+align(member['vmaddr']-base+member['vmsize'])
        member['sections'] = [(None,bytearray(s)) for s in member.get('sections',[])]
        members.append(member)
    if move_imageinfo:
        # 20H392 dyld reads imageinfo by VM offset in the flat file mapping.
        # The selector page follows __TEXT in both layouts, unlike cached __DATA_CONST.
        const = next(m for m in members if m['name'] == '__DATA_CONST')
        entry = next(s for s in const['sections'] if s[1][:16] == b'__objc_imageinfo')
        const['sections'].remove(entry)
        _, section = entry
        size, offset = struct.unpack_from('<QI', section, 40)
        payload = data[offset:offset + size]
        dirty = min((m for m in members if m['name'] == '__DATA_DIRTY'),
                    key=lambda m: m['vmaddr'], default=None)
        if dirty is not None:
            struct.pack_into('<Q', section, 32, dirty['vmaddr'] + len(dirty['blob']))
            dirty['blob'] += payload
            dirty['sections'].append(entry)
        else:
            text = next(m for m in members if m['name'] == '__TEXT')
            end = max(struct.unpack_from('<Q', s, 32)[0] - text['vmaddr'] + struct.unpack_from('<Q', s, 40)[0]
                      for _, s in text['sections'])
            pos = align(end, 8)
            if pos + size > len(text['blob']) or any(text['blob'][pos:pos + size]):
                raise ValueError('No zero padding in __TEXT for __objc_imageinfo')
            blob = bytearray(text['blob'])
            blob[pos:pos + size] = payload
            text['blob'] = blob
            struct.pack_into('<Q', section, 32, text['vmaddr'] + pos)
            text['sections'].append(entry)
    clusters = []
    for member in sorted(members,key=lambda s:s['start']):
        if clusters and member['start']<clusters[-1]['end']:
            cluster = clusters[-1]
            if cluster['prot']!=member['prot']:
                raise ValueError('Overlapping cache pages with different protections')
            cluster['members'].append(member);cluster['end'] = max(cluster['end'],member['end'])
        else: clusters.append(dict(start=member['start'],end=member['end'],prot=member['prot'],members=[member]))
    groups = []
    # dyld3 serializes VM gaps as unsigned page counts in load-command order.
    # Cache segment order is not VM order; retaining it underflows a backwards
    # gap and makes the next mmap target an address outside the process map.
    for cluster in sorted(clusters,key=lambda c:c['start']):
        order = sorted(cluster['members'],key=lambda m:m['old_index'])
        group = dict(name=order[0]['name'],vmaddr=cluster['start'],vmsize=cluster['end']-cluster['start'],
                     prot=cluster['prot'],maxprot=order[0]['maxprot'],flags=order[0]['flags'],sections=[])
        group['blob'] = bytearray(group['vmsize'])
        for member in order:
            offset = member['vmaddr']-group['vmaddr']
            group['blob'][offset:offset+len(member['blob'])] = member['blob']
            group['sections'] += member['sections']
        groups.append(group)
    linkbase = base+((linkedit['vmaddr']-base)&-PAGE)
    prefix = linkedit['vmaddr']-linkbase
    original_linkedit = bytearray(prefix)+data[linkedit['fileoff']:linkedit['fileoff']+linkedit['filesize']]
    groups.append(dict(name='__LINKEDIT',vmaddr=linkbase,vmsize=align(len(original_linkedit)),prot=1,maxprot=1,flags=0,
                       sections=[],blob=original_linkedit))
    file_position = 0
    for group in groups:
        group['fileoff'] = file_position
        file_position = align(file_position+len(group['blob']))
    link = groups[-1]

    def relocated_file_offset(old):
        if not old: return 0
        for segment in image.segments:
            if segment['fileoff']<=old<segment['fileoff']+segment['filesize']:
                vm = segment['vmaddr']+old-segment['fileoff']
                index,offset = _segment_location(groups,vm)
                return groups[index]['fileoff']+offset
        raise ValueError(f'Unmapped file offset {old:#x}')

    eager = {entry.address:entry for entry in lazy}
    eager.update((entry.address,entry) for entry in normal)
    streams = []
    for content in [encode_rebases(rebases,groups),encode_bindings(list(eager.values()),groups),
                    encode_bindings(weak,groups,definitions) if weak or definitions else b'',
                    data[fields[8]:fields[8]+fields[9]]]:
        offset = align(len(link['blob']),8);link['blob'] += bytes(offset-len(link['blob']))+content
        streams += [link['fileoff']+offset if content else 0,len(content)]
    if retarget_symbols:
        # Keep LC_SYMTAB and the indirect symbol table consistent with dyld's
        # rewritten two-level imports, including the new provider ordinals.
        symtab = next(p for cmd, p, _ in image.commands if cmd == 2)
        symbols, count, strings, size = struct.unpack_from('<4I', data, symtab + 8)
        names = bytearray(data[strings:strings + size])
        for index in range(count):
            entry = symbols + 16 * index
            name, kind, _, desc = struct.unpack_from('<IBBH', data, entry)
            if kind != 1:
                continue
            symbol = names[name:names.index(0, name)].decode()
            replacement = binding_overrides.get((desc >> 8, symbol))
            if replacement:
                ordinal, new = replacement
                offset = relocated_file_offset(entry) - link['fileoff']
                struct.pack_into('<I', link['blob'], offset, len(names))
                link['blob'][offset + 7] = ordinal
                names.extend(new.encode() + b'\0')
        new_strings = link['fileoff'] + len(link['blob'])
        link['blob'] += names
    link['vmsize'] = align(len(link['blob']))
    old_to_new_section = {};next_section = 0
    segment_commands = []
    for group in groups:
        sections = bytearray()
        if dyld is None and group['prot'] & 2 and group['sections']:
            # The first cache section can start mid-page. Give the leading
            # bytes a section so LLVM's section-based dyld reader shares
            # dyld's segment-relative origin. No payload addresses move.
            first, = struct.unpack_from('<Q', group['sections'][0][1], 32)
            if first > group['vmaddr']:
                padding = struct.pack('<16s16sQQ8I', b'__padding', group['name'].encode(),
                    group['vmaddr'], first - group['vmaddr'], group['fileoff'], 3, 0, 0, 0, 0, 0, 0)
                group['sections'].insert(0, (None, padding))
        for old_ordinal,original in group['sections']:
            section = bytearray(original);next_section += 1
            if old_ordinal: old_to_new_section[old_ordinal] = next_section
            address, = struct.unpack_from('<Q',section,32)
            flags, = struct.unpack_from('<I',section,64)
            section[16:32] = group['name'].encode().ljust(16,b'\0')
            if flags&255 not in (1,12,18):
                struct.pack_into('<I',section,48,group['fileoff']+address-group['vmaddr'])
            reloff, = struct.unpack_from('<I',section,56)
            if reloff: struct.pack_into('<I',section,56,relocated_file_offset(reloff))
            sections += section
        segment_commands.append(bytearray(struct.pack('<II16sQQQQiiII',0x19,72+len(sections),
            group['name'].encode().ljust(16,b'\0'),group['vmaddr'],group['vmsize'],group['fileoff'],
            len(group['blob']),group['maxprot'],group['prot'],len(group['sections']),group['flags']))+sections)
    commands = segment_commands
    symbol_table = None
    for cmd,position,size in image.commands:
        if cmd==0x19: continue
        command = bytearray(data[position:position+size])
        if cmd==0x80000033 and dyld is None:
            command = struct.pack('<12I',0x80000022,48,*streams[:6],0,0,*streams[6:])
        elif cmd in (0x22,0x80000022):
            struct.pack_into('<10I',command,8,*streams[:6],0,0,*streams[6:])
        elif cmd==2:
            for offset in (8,16): struct.pack_into('<I',command,offset,relocated_file_offset(struct.unpack_from('<I',command,offset)[0]))
            if retarget_symbols:
                struct.pack_into('<II', command, 16, new_strings, len(names))
            symbol_table = struct.unpack_from('<II',command,8)
        elif cmd==0xb:
            for offset in (32,40,48,56,64,72):
                struct.pack_into('<I',command,offset,relocated_file_offset(struct.unpack_from('<I',command,offset)[0]))
        elif cmd==0x80000033:
            struct.pack_into('<2I',command,8,*streams[6:])
        elif cmd in (0x1d,0x1e,0x26,0x29,0x2b,0x2e):
            struct.pack_into('<I',command,8,relocated_file_offset(struct.unpack_from('<I',command,8)[0]))
        commands.append(command)
    for dependency in dependencies:
        name = dependency.encode()+b'\0';size = align(24+len(name),8)
        commands.append(bytearray(struct.pack('<6I',0xc,size,24,0,0x10000,0x10000)+name+bytes(size-24-len(name))))
    header_end = 32+sum(map(len,commands))
    first_section = min(s['offset'] for s in image.sections if s['offset'])
    if header_end>first_section: raise ValueError('Standalone load commands exceed existing header padding')
    output = bytearray(link['fileoff']+len(link['blob']))
    for group in groups: output[group['fileoff']:group['fileoff']+len(group['blob'])] = group['blob']
    output[:32] = data[:32]
    struct.pack_into('<3I',output,16,len(commands),header_end-32,struct.unpack_from('<I',data,24)[0]&~0x80000000)
    output[32:first_section] = b''.join(commands)+bytes(first_section-header_end)
    if symbol_table:
        symbol_offset,count = symbol_table
        for i in range(count):
            position = symbol_offset+16*i
            if output[position+4]&14==14 and output[position+5]:
                output[position+5] = old_to_new_section[output[position+5]]
    return output,dict(rebases=len(rebases),eager_bindings=len(eager),weak_bindings=len(weak),
                       page_bytes=PAGE,segments=[dict(name=g['name'],address=hex(g['vmaddr']),bytes=g['vmsize']) for g in groups])
