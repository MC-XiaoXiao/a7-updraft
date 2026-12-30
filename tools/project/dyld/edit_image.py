"""Create a cache-aware Mach-O edit view with an exact reverse byte mapping.

VM addresses and cached-image semantics are retained. File offsets and the
shared LINKEDIT payloads are presented locally; synthesized metadata is read
only. Slide v2 pointers are shown as their unslid values instead of chain bits.
"""

from dataclasses import dataclass
import struct

from project.dyld.cache import string, trie
from project.dyld.image import commands


@dataclass(frozen=True)
class EditSpan:
    file: int
    cache: int
    size: int
    vmaddr: int
    name: str


@dataclass(frozen=True)
class ProtectedRange:
    file: int
    size: int
    reason: str


@dataclass(frozen=True)
class EditSection:
    name: str
    segment: str
    file: int
    size: int
    vmaddr: int
    flags: int


@dataclass
class EditView:
    data: bytes
    spans: list[EditSpan]
    image_header: int
    pointers: dict[int, tuple[int, int]]
    protected: list[ProtectedRange]
    path: str
    image_number: int
    sections: list[EditSection]


def _mappings(cache):
    offset, count = struct.unpack_from('<II', cache, 16)
    return [struct.unpack_from('<3Q2I', cache, offset + index * 32) for index in range(count)]


def _address_offset(regions, address):
    return next(file + address - start for start, size, file, _, _ in regions
                if start <= address < start + size)


def _name(data, offset):
    return data[offset:offset + 16].split(b'\0', 1)[0].decode()


def slide_page_pointers(cache, page_index):
    """Decode every chain slot on one RW page, including slots of other images."""
    from project.dyld.slide import slide_range
    slide_at, _ = slide_range(cache)
    rw_file = next(file for _, _, file, _, prot in _mappings(cache) if prot == 3)
    return mapping_page_pointers(cache, page_index, slide_at, rw_file)


def mapping_page_pointers(cache, page_index, slide_at, rw_file):
    """Slide offsets and page numbers are relative to the owning cache mapping."""
    version, page_size, starts, _, extras, _, mask, value_add = struct.unpack_from('<6I2Q', cache, slide_at)
    if version != 2:
        raise ValueError('cache edit views require slide info v2')
    start, = struct.unpack_from('<H', cache, slide_at + starts + page_index * 2)
    if start == 0x4000:
        return {}
    if start & 0x8000:
        index = start & 0x3fff
        chain_starts = []
        while True:
            entry, = struct.unpack_from('<H', cache, slide_at + extras + index * 2)
            chain_starts.append((entry & 0x3fff) * 4)
            index += 1
            if entry & 0x8000:
                break
    else:
        chain_starts = [start * 4]
    delta_shift = (mask & -mask).bit_length() - 3
    result = {}
    for position in chain_starts:
        while True:
            file = rw_file + page_index * page_size + position
            raw, = struct.unpack_from('<Q', cache, file)
            value = raw & ~mask
            result[file] = value + value_add if value else 0
            delta = (raw & mask) >> delta_shift
            if not delta:
                break
            position += delta
    return result


def image_location(cache, path):
    regions = _mappings(cache)
    images_at, images_count = struct.unpack_from('<II', cache, 24)
    if images_count:
        trie_address, trie_size = struct.unpack_from('<QQ', cache, 264)
        trie_at = _address_offset(regions, trie_address)
        image_index = trie(cache[trie_at:trie_at + trie_size])[path]
        image_address, = struct.unpack_from('<Q', cache, images_at + image_index * 32)
        return regions, image_index, _address_offset(regions, image_address)
    images_at, images_count = struct.unpack_from('<II', cache, 0x1c0)
    for image_index in range(images_count):
        image_address, _, _, name_offset, _ = struct.unpack_from('<3Q2I', cache, images_at + image_index * 32)
        if string(cache, name_offset, len(cache)) == path:
            return regions, image_index, _address_offset(regions, image_address)
    raise KeyError(path)


def has_extracted_objc(cache, header):
    """dyldex uses this real donor segment name for its temporary ObjC buffer."""
    return any(kind == 0x19 and _name(cache, at + 8) == '__EXTRA_OBJC'
               for at, kind, _ in commands(cache, header))


def edit_view(cache, path, location=None):
    """Extract one cache path or alias into an editable, VM-preserving Mach-O."""
    regions, image_index, image_header = location or image_location(cache, path)
    load_commands = list(commands(cache, image_header))
    command_size, = struct.unpack_from('<I', cache, image_header + 20)
    header_size = 32 + command_size
    spans, sections = [], []
    data = bytearray()
    linkedit_command = None
    canonical = path

    def grow(size):
        data.extend(bytes(max(0, size - len(data))))

    for position, command, _ in load_commands:
        if command == 0xd:
            name_at = position + struct.unpack_from('<I', cache, position + 8)[0]
            canonical = string(cache, name_at, position + struct.unpack_from('<I', cache, position + 4)[0])
        if command != 0x19:
            continue
        name = _name(cache, position + 8)
        vm, _, original_file, size = struct.unpack_from('<4Q', cache, position + 24)
        if name == '__LINKEDIT':
            linkedit_command = position - image_header
            continue
        local_file = 0 if original_file == image_header else (len(data) + 0xfff) & -0x1000
        if original_file != image_header:
            local_file += vm & 0xfff
        grow(local_file + size)
        data[local_file:local_file + size] = cache[original_file:original_file + size]
        spans.append(EditSpan(local_file, original_file, size, vm, name))

    for span in spans:
        position = next(at for at, kind, _ in load_commands
                        if kind == 0x19 and _name(cache, at + 8) == span.name)
        at = position - image_header
        struct.pack_into('<Q', data, at + 40, span.file)
        for index in range(struct.unpack_from('<I', cache, position + 64)[0]):
            source = position + 72 + index * 80
            section = source - image_header
            name = _name(cache, source)
            vm, size, original_file = struct.unpack_from('<QQI', cache, source + 32)
            flags, = struct.unpack_from('<I', cache, source + 64)
            file = 0 if not original_file or flags & 0xff in (1, 12, 18) else span.file + original_file - span.cache
            struct.pack_into('<I', data, section + 48, file)
            sections.append(EditSection(name, span.name, file, size, vm, flags))

    linkedit_at = (len(data) + 0xfff) & -0x1000
    grow(linkedit_at)

    def emit(payload, alignment=8):
        if not payload:
            return 0
        at = (len(data) + alignment - 1) & -alignment
        grow(at)
        data.extend(payload)
        return at

    # Keep symbol indexes stable while copying only strings this image uses.
    symtab = next((position for position, command, _ in load_commands if command == 2), None)
    strings = bytearray(b'\0')
    string_offsets = {0: 0}
    string_source = struct.unpack_from('<I', cache, symtab + 16)[0] if symtab is not None else 0

    def symbol_string(index):
        if index not in string_offsets:
            start = string_source + index
            end = cache.find(b'\0', start)
            string_offsets[index] = len(strings)
            strings.extend(cache[start:end + 1])
        return string_offsets[index]

    for position, command, _ in load_commands:
        local = position - image_header
        if command == 2:
            start, count = struct.unpack_from('<II', cache, position + 8)
            symbols = bytearray(cache[start:start + count * 16])
            for offset in range(0, len(symbols), 16):
                index, = struct.unpack_from('<I', symbols, offset)
                struct.pack_into('<I', symbols, offset, symbol_string(index))
                kind = symbols[offset + 4]
                if not kind & 0xe0 and kind & 0x0e == 0x0a:  # N_INDR value is another string index.
                    index, = struct.unpack_from('<Q', symbols, offset + 8)
                    struct.pack_into('<Q', symbols, offset + 8, symbol_string(index))
            struct.pack_into('<I', data, local + 8, emit(symbols))
        elif command == 0xb:
            for relative, item_size in ((32, 8), (40, 56), (48, 4), (56, 4), (64, 8), (72, 8)):
                start, count = struct.unpack_from('<II', cache, position + relative)
                payload = bytearray(cache[start:start + count * item_size])
                if relative == 40:  # dylib_module_64.module_name is a string-table offset.
                    for offset in range(0, len(payload), item_size):
                        name, = struct.unpack_from('<I', payload, offset)
                        struct.pack_into('<I', payload, offset, symbol_string(name))
                struct.pack_into('<I', data, local + relative, emit(payload))
        elif command in (0x22, 0x80000022):
            for relative in (8, 16, 24, 32, 40):
                start, size = struct.unpack_from('<II', cache, position + relative)
                struct.pack_into('<I', data, local + relative, emit(cache[start:start + size]))
        elif command in (0x1d, 0x2b):
            struct.pack_into('<II', data, local + 8, 0, 0)  # Old code-signing data is not usable here.
        elif command in (0x1e, 0x26, 0x29, 0x2e, 0x80000033, 0x80000034):
            start, size = struct.unpack_from('<II', cache, position + 8)
            struct.pack_into('<I', data, local + 8, emit(cache[start:start + size]))
        elif command == 0x16:
            start, count = struct.unpack_from('<II', cache, position + 8)
            struct.pack_into('<I', data, local + 8, emit(cache[start:start + count * 4]))
    if symtab is not None:
        strings_at = emit(strings)
        struct.pack_into('<II', data, symtab - image_header + 16, strings_at, len(strings))
    if linkedit_command is not None:
        struct.pack_into('<QQ', data, linkedit_command + 40, linkedit_at, len(data) - linkedit_at)

    rw = next(region for region in regions if region[4] == 3)
    from project.dyld.slide import slide_range
    slide_at, _ = slide_range(cache)
    page_size, = struct.unpack_from('<I', cache, slide_at + 4)
    pages = set()
    for span in spans:
        start = max(span.cache, rw[2])
        end = min(span.cache + span.size, rw[2] + rw[1])
        if start < end:
            pages.update(range((start - rw[2]) // page_size, (end - 1 - rw[2]) // page_size + 1))
    pointers = {}
    for page in sorted(pages):
        for cache_file, value in slide_page_pointers(cache, page).items():
            span = next((span for span in spans if span.cache <= cache_file
                         and cache_file + 8 <= span.cache + span.size), None)
            if span is not None:
                file = span.file + cache_file - span.cache
                pointers[file] = (cache_file, value)
                struct.pack_into('<Q', data, file, value)

    protected = [ProtectedRange(0, header_size, 'Mach-O header and load commands'),
                 ProtectedRange(linkedit_at, len(data) - linkedit_at, 'repacked shared LINKEDIT')]
    cursor = 0
    for span in sorted(spans, key=lambda item: item.file):
        if cursor < span.file:
            protected.append(ProtectedRange(cursor, span.file - cursor, 'local file alignment'))
        cursor = span.file + span.size
    if cursor < linkedit_at:
        protected.append(ProtectedRange(cursor, linkedit_at - cursor, 'local file alignment'))
    return EditView(bytes(data), spans, image_header, pointers, protected,
                    canonical, image_index + 1, sections)
