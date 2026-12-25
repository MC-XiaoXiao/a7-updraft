"""Place original ARM64 Mach-O dylibs in the three iOS 13 cache mappings.

Pointer fixups become unslid cache pointers. Split-seg v2 describes references
between independently placed segments; export and function-start tries are
rewritten against the new image base. No disassembly-based relocation guesses
are made for stripped extraction inputs.
"""
from dataclasses import dataclass
from pathlib import Path
import struct

from project.dyld.cache import ARM64, MH_DYLIB, MH_DYLIB_IN_CACHE, macho, string, uleb
from project.dyld.fixups import (
    ExportImage, bindings, encode_uleb, rebase_locations, relocate_exports, relocate_split_seg, trie_entries,
)

LC_SEGMENT_64 = 0x19
LC_SYMTAB = 2
LC_DYSYMTAB = 0xb
LC_ROUTINES_64 = 0x1a
LC_CODE_SIGNATURE = 0x1d
LC_SEGMENT_SPLIT_INFO = 0x1e
LC_FUNCTION_STARTS = 0x26
LC_DATA_IN_CODE = 0x29
LC_DYLIB_CODE_SIGN_DRS = 0x2b
LC_DYLD_EXPORTS_TRIE = 0x80000033
LC_DYLD_CHAINED_FIXUPS = 0x80000034
DYLD_INFO = (0x22, 0x80000022)
DEPENDENCIES = (0xc, 0x80000018, 0x8000001f, 0x80000023, 0x20)
ZEROFILL = (1, 12, 18)


def align(value, alignment=0x4000):
    return (value+alignment-1) & -alignment


def commands(data, image=0):
    position = image+32
    for _ in range(struct.unpack_from('<I', data, image+16)[0]):
        kind, size = struct.unpack_from('<II', data, position)
        yield position, kind, size
        position += size


def layout(data, image=0):
    segments, sections = [], []
    for at, kind, _ in commands(data, image):
        if kind != 0x19:
            continue
        name = data[at+8:at+24].rstrip(b'\0').decode()
        vm, size, file, length = struct.unpack_from('<4Q', data, at+24)
        seg = dict(name=name, vm=vm, size=size, file=file, length=length)
        segments.append(seg)
        for i in range(struct.unpack_from('<I', data, at+64)[0]):
            pos = at+72+i*80
            label = data[pos:pos+16].rstrip(b'\0').decode()
            addr, count, offset = struct.unpack_from('<QQI', data, pos+32)
            sections.append(dict(segment=name, name=label, vm=addr, size=count, file=offset))
    return segments, sections


def function_starts(data, image=0):
    base = next(s['vm'] for s in layout(data, image)[0] if s['file'] == image and s['length'])
    for at, kind, _ in commands(data, image):
        if kind == 0x26:
            cursor, size = struct.unpack_from('<2I', data, at+8)
            end, address = cursor+size, base
            while cursor < end:
                delta, cursor = uleb(data, cursor)
                if not delta:
                    break
                address += delta
                yield address


def stub_symbols(data, image=0, *, ordinals=False):
    symbols = strings = indirect = 0
    stubs = []
    for at, kind, _ in commands(data, image):
        if kind == 2:
            symbols, _, strings, _ = struct.unpack_from('<4I', data, at+8)
        elif kind == 0xb:
            indirect, = struct.unpack_from('<I', data, at+56)
        elif kind == 0x19:
            for index in range(struct.unpack_from('<I', data, at+64)[0]):
                section = at+72+80*index
                flags, first, width = struct.unpack_from('<3I', data, section+64)
                if flags & 255 == 8:
                    address, size = struct.unpack_from('<2Q', data, section+32)
                    stubs.append((address, size, first, width))
    result = {}
    for address, size, first, width in stubs:
        for index in range(size//width):
            symbol, = struct.unpack_from('<I', data, indirect+4*(first+index))
            if symbol & 0xc0000000:
                continue
            name, = struct.unpack_from('<I', data, symbols+16*symbol)
            start = strings + name
            name = data[start:data.find(b'\0', start)].decode()
            ordinal = struct.unpack_from('<H', data, symbols+16*symbol+6)[0] >> 8
            result[address+index*width] = (name, ordinal) if ordinals else name
    return result


def dependencies(data, image=0):
    return [string(data, pos+struct.unpack_from('<I', data, pos+8)[0], pos+size)
            for pos, kind, size in commands(data, image) if kind in DEPENDENCIES]


def export_data(data, image=0):
    for pos, kind, _ in commands(data, image):
        if kind in DYLD_INFO:
            offset, size = struct.unpack_from('<II', data, pos+40)
            return data[offset:offset+size]
        if kind == LC_DYLD_EXPORTS_TRIE:
            offset, size = struct.unpack_from('<II', data, pos+8)
            return data[offset:offset+size]
    return b''


@dataclass(frozen=True)
class Dependency:
    path: str
    kind: int


@dataclass(frozen=True)
class Section:
    name: str
    addr: int
    size: int
    offset: int
    flags: int
    command_offset: int


@dataclass(frozen=True)
class Segment:
    index: int
    name: str
    vmaddr: int
    vmsize: int
    fileoff: int
    filesize: int
    maxprot: int
    initprot: int
    flags: int
    sections: list[Section]
    command_offset: int


@dataclass
class PlacedImage:
    segments: dict[int, bytes]
    pointers: dict[int, int]
    sizes: dict[int, tuple[int, int]]
    initializers: list[int]
    terminators: list[int]
    objc: bool
    plus_loads: bool
    read_only_data: bool
    dof_offsets: list[int]


class Image:
    def __init__(self, raw):
        data = raw.read_bytes() if isinstance(raw, Path) else Path(raw).read_bytes() if isinstance(raw, str) else bytes(raw)
        magic, count = struct.unpack_from('>II', data)
        if magic in (0xcafebabe, 0xcafebabf):
            wide = magic == 0xcafebabf
            for index in range(count):
                cpu, subtype, offset, size = struct.unpack_from('>IIQQ' if wide else '>4I', data,
                                                               8+index*(32 if wide else 20))
                if cpu == ARM64 and subtype & 0xffffff in (0, 1):
                    data = data[offset:offset+size]
                    break
            else:
                raise ValueError('universal Mach-O has no arm64 slice')
        kind, self.flags, self.path, _ = macho(data, split_info=True)
        if kind != MH_DYLIB or self.flags & MH_DYLIB_IN_CACHE:
            raise ValueError('native packing requires an original standalone arm64 dylib')
        self.data = data
        self.commands = list(commands(data))
        self.segments = []
        self.relocation_sections = ()
        self.materialized_zerofill = {}
        self.dependencies = []
        self.uuid = bytes(16)
        self.split = b''
        self.streams = dict(rebase=b'', bind=b'', weak=b'', lazy=b'')
        self.function_starts = b''
        signatures = []
        for position, kind, size in self.commands:
            if kind == LC_SEGMENT_64:
                name = data[position+8:position+24].split(b'\0', 1)[0].decode()
                vm, vm_size, file, length, maxprot, prot, nsects, flags = struct.unpack_from('<4Q2i2I', data, position+24)
                sections = []
                for index in range(nsects):
                    at = position+72+80*index
                    addr, section_size, offset = struct.unpack_from('<QQI', data, at+32)
                    section_flags, = struct.unpack_from('<I', data, at+64)
                    sections.append(Section(data[at:at+16].split(b'\0', 1)[0].decode(),
                                            addr, section_size, offset, section_flags, at))
                self.segments.append(Segment(len(self.segments), name, vm, vm_size, file, length,
                                             maxprot, prot, flags, sections, position))
            elif kind in DEPENDENCIES:
                self.dependencies.append(Dependency(string(data, position+struct.unpack_from('<I', data, position+8)[0], position+size), kind))
            elif kind == 0x1b:
                self.uuid = data[position+8:position+24]
            elif kind in DYLD_INFO:
                for index, name in enumerate(self.streams):
                    start, length = struct.unpack_from('<II', data, position+8+8*index)
                    self.streams[name] = data[start:start+length]
            elif kind in (LC_SEGMENT_SPLIT_INFO, LC_FUNCTION_STARTS):
                start, length = struct.unpack_from('<II', data, position+8)
                if kind == LC_SEGMENT_SPLIT_INFO:
                    self.split = data[start:start+length]
                else:
                    self.function_starts = data[start:start+length]
            elif kind in (LC_CODE_SIGNATURE, LC_DYLIB_CODE_SIGN_DRS):
                signatures.append(struct.unpack_from('<II', data, position+8))
            elif kind == LC_DYLD_CHAINED_FIXUPS and struct.unpack_from('<I', data, position+12)[0]:
                raise ValueError('native packing requires classic dyld fixups, not chained fixups')
        self.text = next(segment for segment in self.segments if segment.fileoff == 0 and segment.filesize)
        self.linkedit = next(segment for segment in self.segments if segment.name == '__LINKEDIT')
        self.base = self.text.vmaddr
        self.exports = export_data(data)
        self._linkedit_end = self.linkedit.fileoff+self.linkedit.filesize
        self._signatures = signatures
        for offset, size in sorted(signatures, reverse=True):
            if offset+size == self._linkedit_end:
                self._linkedit_end = offset
        # A reconstructed stream containing just BIND_OPCODE_DONE has no uses.
        self.coalesced_imports = set()
        if self.streams['weak'].rstrip(b'\0') or self.flags & 0x8000:
            # MeasureFoundation records the same import at the same slot in both
            # streams. It has no weak exports of its own.
            imports = {(e.segment, e.offset, e.symbol, e.addend): e.ordinal
                       for e in bindings(self.streams['bind']) if e.ordinal > 0}
            weak = list(bindings(self.streams['weak']))
            if not weak or any(uleb(entry, 0)[0] & 4 for _, entry in trie_entries(self.exports or b'\0\0')):
                raise ValueError('unsupported weak definitions/coalescing')
            for e in weak:
                ordinal = imports.get((e.segment, e.offset, e.symbol, e.addend))
                if ordinal is None or not e.symbol or e.ordinal != 0:
                    raise ValueError('unsupported weak coalescing use')
                self.coalesced_imports.add((self.dependencies[ordinal - 1].path, e.symbol))
        from project.dyld.objc import plan_small_method_lists
        self.method_lists = plan_small_method_lists(data)
        self.output_vmsizes = {segment.index: segment.vmsize for segment in self.segments}
        if self.method_lists.size:
            self.method_segment = next(segment for segment in reversed(self.segments)
                                       if segment.name != '__LINKEDIT' and segment.initprot & 2)
            self.method_tail = align(self.method_segment.vmsize, 8)
            self.output_vmsizes[self.method_segment.index] = align(self.method_tail+self.method_lists.size)

    def relocate(self, address, layout):
        for segment in self.segments:
            if segment.vmaddr <= address < segment.vmaddr+segment.vmsize:
                return layout[segment.index][0]+address-segment.vmaddr
        for segment in self.segments:
            if address == segment.vmaddr+segment.vmsize:
                return layout[segment.index][0]+segment.vmsize
        raise ValueError(f'{self.path}: address {address:#x} is outside the input image')

    def export_image(self, layout=None):
        if layout is None:
            address, exports = self.base, self.exports
        else:
            address = layout[self.text.index][0]
            exports = relocate_exports(self.exports, self.base, address, lambda value: self.relocate(value, layout))
        return ExportImage(address, exports, [dep.path for dep in self.dependencies],
                           [dep.path for dep in self.dependencies if dep.kind == 0x8000001f])

    def _linkedit_additions(self, layout):
        chunks = {}
        cursor = self._linkedit_end-self.linkedit.fileoff
        exported = self.export_image(layout).trie
        starts = bytearray()
        if self.function_starts:
            position, address = 0, self.base
            functions = []
            while position < len(self.function_starts):
                delta, position = uleb(self.function_starts, position)
                if not delta:
                    break
                address += delta
                functions.append(self.relocate(address, layout))
            previous = layout[self.text.index][0]
            for address in sorted(functions):
                starts += encode_uleb(address-previous)
                previous = address
            starts.append(0)
        for kind, content in ((LC_DYLD_EXPORTS_TRIE, exported), (LC_FUNCTION_STARTS, bytes(starts))):
            if content:
                cursor = align(cursor, 8)
                chunks[kind] = (cursor, content)
                cursor += len(content)
        return cursor, chunks

    def placed_sizes(self, layout):
        size, _ = self._linkedit_additions(layout)
        return {segment.index: ((max(segment.vmsize, align(size)), size) if segment is self.linkedit else
                                (self.output_vmsizes[segment.index], self.output_vmsizes[segment.index]
                                 if segment.initprot & 2 else segment.filesize))
                for segment in self.segments}

    def place(self, layout, resolve, coalesced_provider=None):
        """Return placed segment bytes and slide pointer sites.

        resolve(path, symbol, cache_file_offset, addend) returns the symbol's
        unslid address without the addend. The caller records cache patch uses.
        """
        for path, symbol in self.coalesced_imports:
            if coalesced_provider is None or not coalesced_provider(path, symbol):
                raise ValueError(f'{self.path}: ambiguous weak coalescing for {symbol}')
        deltas = {layout[s.index][0]-s.vmaddr for s in self.segments if s is not self.linkedit}
        if len(deltas) > 1 and not self.split:
            raise ValueError(f'{self.path}: independently placed segments require split-seg v2')
        if self.split and self.split[0] != 0x7f:
            raise ValueError(f'{self.path}: native packing requires split-seg v2')
        raw = bytearray(self.data)
        sizes = self.placed_sizes(layout)
        new_base = layout[self.text.index][0]
        pointers = {}
        missing_weak = []

        def file_location(index, offset):
            segment = self.segments[index]
            if not segment.initprot & 2:
                raise ValueError(f'{self.path}: pointer fixup in non-writable {segment.name}')
            return segment.fileoff+offset, layout[index][1]+offset

        def moved_file(offset):
            for segment in self.segments:
                if segment.fileoff <= offset < segment.fileoff+segment.filesize:
                    return layout[segment.index][1]+offset-segment.fileoff
            raise ValueError(f'{self.path}: file offset {offset:#x} is outside the input image')

        rebases = list(rebase_locations(self.streams['rebase']))
        rebased_files = {self.segments[index].fileoff+offset for index, offset in rebases}
        original_sections = [(self.text.fileoff, self.base)]
        new_sections = [new_base]
        for segment in self.segments:
            for section in segment.sections:
                original_sections.append((section.offset, section.addr))
                new_sections.append(layout[segment.index][0]+section.addr-segment.vmaddr)
        for section in self.relocation_sections:
            segment = next(s for s in self.segments if s.name == section['segment'])
            original_sections.append((section['file'], section['vm']))
            new_sections.append(layout[segment.index][0]+section['vm']-segment.vmaddr)
        if self.split:
            split_pointers = relocate_split_seg(raw, self.split, original_sections, new_sections, rebased_files)
            for file, value in split_pointers.items():
                segment = next(s for s in self.segments if s.fileoff <= file < s.fileoff+s.filesize)
                _, target = file_location(segment.index, file-segment.fileoff)
                pointers[target] = value
        for index, offset in rebases:
            old, new = file_location(index, offset)
            value, = struct.unpack_from('<Q', self.data, old)
            tag = value & 0xff00000000000000
            pointers[new] = tag | self.relocate(value & 0x00ffffffffffffff, layout)
        for name in ('bind', 'lazy'):
            for entry in bindings(self.streams[name], lazy=name == 'lazy'):
                if entry.ordinal < 1:
                    raise ValueError(f'{self.path}: native packing requires two-level library ordinals')
                _, location = file_location(entry.segment, entry.offset)
                args = (self.dependencies[entry.ordinal - 1].path, entry.symbol, location, entry.addend)
                value = resolve(*args, weak=True) if entry.weak_import else resolve(*args)
                if value is None:
                    pointers.pop(location, None)
                    missing_weak.append((entry.segment, entry.offset))
                else:
                    pointers[location] = value + entry.addend

        # The original nlist section ordinal identifies a segment-end symbol
        # unambiguously even when the next segment starts at the same old VA.
        sections = [(s, sec) for s in self.segments for sec in s.sections]
        for position, kind, _ in self.commands:
            if kind != LC_SYMTAB:
                continue
            offset, count = struct.unpack_from('<II', raw, position+8)
            for index in range(count):
                at = offset+index*16
                type, section = raw[at+4:at+6]
                if type & 0xe0 or type & 0xe != 0xe or not section:
                    continue
                segment, _ = sections[section-1]
                value, = struct.unpack_from('<Q', raw, at+8)
                struct.pack_into('<Q', raw, at+8, value+layout[segment.index][0]-segment.vmaddr)

        _, link_chunks = self._linkedit_additions(layout)
        export_at, exports = link_chunks.get(LC_DYLD_EXPORTS_TRIE, (0, b''))
        load_commands = []
        removed = (LC_CODE_SIGNATURE, LC_DYLIB_CODE_SIGN_DRS, LC_DYLD_CHAINED_FIXUPS, 0x8000001c)
        for position, kind, size in self.commands:
            if kind in removed:
                continue
            command = bytearray(raw[position:position+size])
            offsets = ()
            if kind == LC_SEGMENT_64:
                segment = next(s for s in self.segments if s.command_offset == position)
                vm, file = layout[segment.index]
                vm_size, file_size = sizes[segment.index]
                struct.pack_into('<4Q', command, 24, vm, vm_size, file, file_size)
                for section in segment.sections:
                    at = section.command_offset-position
                    struct.pack_into('<Q', command, at+32, vm+section.addr-segment.vmaddr)
                    if section.flags & 0xff not in ZEROFILL:
                        struct.pack_into('<I', command, at+48, file+section.offset-segment.fileoff)
                    reloff, = struct.unpack_from('<I', command, at+56)
                    if reloff:
                        raise ValueError(f'{self.path}: object-file section relocations are not cache inputs')
            elif kind in DYLD_INFO:
                struct.pack_into('<8I', command, 8, *(0,)*8)
                struct.pack_into('<II', command, 40, layout[self.linkedit.index][1]+export_at if exports else 0, len(exports))
            elif kind == LC_SEGMENT_SPLIT_INFO:
                struct.pack_into('<II', command, 8, 0, 0)
            elif kind in (LC_DYLD_EXPORTS_TRIE, LC_FUNCTION_STARTS):
                offset, content = link_chunks.get(kind, (0, b''))
                struct.pack_into('<II', command, 8, layout[self.linkedit.index][1]+offset if content else 0, len(content))
            elif kind == LC_SYMTAB:
                offsets = (8, 16)
            elif kind == LC_DYSYMTAB:
                offsets = (32, 40, 48, 56, 64, 72)
            elif kind in (LC_DATA_IN_CODE, 0x2e, 0x16):
                offsets = (8,)
            elif kind == LC_ROUTINES_64:
                init, = struct.unpack_from('<Q', command, 8)
                if init:
                    struct.pack_into('<Q', command, 8, self.relocate(init, layout))
            for at in offsets:
                offset, = struct.unpack_from('<I', command, at)
                if offset:
                    struct.pack_into('<I', command, at, moved_file(offset))
            load_commands.append(command)
        header_end = 32+sum(map(len, load_commands))
        old_end = 32+struct.unpack_from('<I', raw, 20)[0]
        raw[32:old_end] = b''.join(load_commands)+bytes(old_end-header_end)
        struct.pack_into('<3I', raw, 16, len(load_commands), header_end-32, self.flags | MH_DYLIB_IN_CACHE)

        blobs = {}
        for segment in self.segments:
            length = sizes[segment.index][1]
            end = self._linkedit_end if segment is self.linkedit else segment.fileoff+segment.filesize
            blob = bytearray(raw[segment.fileoff:end])
            blob += bytes(length-len(blob))
            if segment is self.linkedit:
                for at, content in link_chunks.values():
                    blob[at:at+len(content)] = content
            blobs[segment.index] = blob
        for (index, offset), content in self.materialized_zerofill.items():
            blobs[index][offset:offset+len(content)] = content
        for file, value in pointers.items():
            segment = next(s for s in self.segments if layout[s.index][1] <= file < layout[s.index][1]+sizes[s.index][1])
            struct.pack_into('<Q', blobs[segment.index], file-layout[segment.index][1], value)
        for index, offset in missing_weak:
            struct.pack_into('<Q', blobs[index], offset, 0)

        if self.method_lists.size:
            from project.dyld.objc import place_small_method_lists

            def read(address, length):
                segment = next(s for s in self.segments
                               if layout[s.index][0] <= address < layout[s.index][0]+sizes[s.index][1])
                offset = address-layout[segment.index][0]
                return blobs[segment.index][offset:offset+length]

            index = self.method_segment.index
            vm, file = layout[index]
            methods = place_small_method_lists(self.method_lists, layout, read,
                                              vm+self.method_tail, file+self.method_tail)
            blobs[index][self.method_tail:self.method_tail+len(methods.data)] = methods.data
            pointers.update(methods.pointers)
            for site, value in methods.pointers.items():
                segment = next(s for s in self.segments
                               if layout[s.index][1] <= site < layout[s.index][1]+sizes[s.index][1])
                struct.pack_into('<Q', blobs[segment.index], site-layout[segment.index][1], value)

        initializers, terminators, dof = [], [], []
        objc = plus_loads = read_only = False
        for segment in self.segments:
            read_only |= bool(segment.flags & 0x10)
            vm = layout[segment.index][0]
            for section in segment.sections:
                if segment.name.startswith('__DATA'):
                    objc |= section.name == '__objc_imageinfo'
                    plus_loads |= section.name in ('__objc_nlclslist', '__objc_nlcatlist')
                section_type = section.flags & 0xff
                at = section.addr-segment.vmaddr
                if section_type in (9, 10):
                    target = initializers if section_type == 9 else terminators
                    for offset in range(at, at+section.size, 8):
                        value, = struct.unpack_from('<Q', blobs[segment.index], offset)
                        target.append(value-new_base)
                elif section_type == 0x16:
                    for offset in range(at, at+section.size, 4):
                        value, = struct.unpack_from('<I', self.data, segment.fileoff+offset)
                        placed = self.relocate(self.base+value, layout)-new_base
                        struct.pack_into('<I', blobs[segment.index], offset, placed)
                        initializers.append(placed)
                elif section_type == 0xf:
                    # dyld-750.6 MachOAnalyzer::forEachDOFSection is segment-relative.
                    dof.append(section.addr-segment.vmaddr)
        for position, kind, _ in self.commands:
            if kind == LC_ROUTINES_64:
                init, = struct.unpack_from('<Q', self.data, position+8)
                if init:
                    initializers.insert(0, self.relocate(init, layout)-new_base)
        return PlacedImage({index: bytes(blob) for index, blob in blobs.items()}, pointers, sizes,
                           initializers, terminators, objc, plus_loads, read_only, dof)
