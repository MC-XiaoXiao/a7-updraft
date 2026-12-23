"""ARM64 classic pointer fixups, export tries and cache slide-info v2.

Promoted from this project's dyld3-research experiments. Split relocation
semantics follow Apple dyld-750.6 AdjustDylibSegments.cpp.
"""

from dataclasses import dataclass
import struct

from project.dyld.cache import split_seg_references, uleb

POINTER_SIZE = 8
POINTER_MASK = (1 << 64)-1
NO_REBASE = 0x4000
PAGE_EXTRAS = 0x8000
EXTRAS_END = 0x8000
EXTRAS_INDEX_MASK = 0x3fff


@dataclass(frozen=True)
class Bind:
    segment: int
    offset: int
    ordinal: int
    symbol: str
    addend: int
    weak_import: bool


def rebase_locations(data):
    cursor = segment = offset = 0
    while cursor < len(data):
        byte = data[cursor]
        cursor += 1
        opcode, immediate = byte & 0xf0, byte & 0xf
        if opcode == 0x00:
            return
        if opcode == 0x10:
            if immediate != 1:
                raise ValueError(f'unsupported rebase type {immediate}')
        elif opcode == 0x20:
            segment = immediate
            offset, cursor = uleb(data, cursor)
        elif opcode == 0x30:
            delta, cursor = uleb(data, cursor)
            offset = (offset+delta) & POINTER_MASK
        elif opcode == 0x40:
            offset = (offset+immediate*POINTER_SIZE) & POINTER_MASK
        elif opcode in (0x50, 0x60, 0x70, 0x80):
            count = immediate if opcode == 0x50 else 1
            skip = 0
            if opcode in (0x60, 0x80):
                count, cursor = uleb(data, cursor)
            if opcode in (0x70, 0x80):
                skip, cursor = uleb(data, cursor)
            for _ in range(count):
                yield segment, offset
                offset = (offset+POINTER_SIZE+skip) & POINTER_MASK
        else:
            raise ValueError(f'unsupported rebase opcode {opcode:#x}')


def bindings(data, lazy=False):
    cursor = segment = offset = ordinal = addend = 0
    kind = 1
    symbol = ''
    weak_import = False
    while cursor < len(data):
        byte = data[cursor]
        cursor += 1
        opcode, immediate = byte & 0xf0, byte & 0xf
        if opcode == 0x00:
            if not lazy:
                return
            segment = offset = ordinal = addend = 0
            kind = 1
            symbol = ''
            weak_import = False
        elif opcode == 0x10:
            ordinal = immediate
        elif opcode == 0x20:
            ordinal, cursor = uleb(data, cursor)
        elif opcode == 0x30:
            ordinal = immediate - 16 if immediate else 0
        elif opcode == 0x40:
            end = data.index(0, cursor)
            symbol = data[cursor:end].decode()
            cursor = end + 1
            weak_import = bool(immediate & 1)
        elif opcode == 0x50:
            kind = immediate
        elif opcode == 0x60:
            start = cursor
            addend, cursor = uleb(data, cursor)
            if data[cursor - 1] & 0x40:
                addend -= 1 << (7 * (cursor - start))
        elif opcode == 0x70:
            segment = immediate
            offset, cursor = uleb(data, cursor)
        elif opcode == 0x80:
            value, cursor = uleb(data, cursor)
            offset = (offset+value) & POINTER_MASK
        elif opcode in (0x90, 0xa0, 0xb0, 0xc0):
            if kind != 1:
                raise ValueError(f'unsupported bind type {kind}')
            count = 1
            skip = immediate * POINTER_SIZE if opcode == 0xb0 else 0
            if opcode == 0xc0:
                count, cursor = uleb(data, cursor)
            if opcode in (0xa0, 0xc0):
                skip, cursor = uleb(data, cursor)
            for _ in range(count):
                yield Bind(segment, offset, ordinal, symbol, addend, weak_import)
                offset = (offset+POINTER_SIZE+skip) & POINTER_MASK
        else:
            raise ValueError(f'unsupported bind opcode {opcode:#x}')


def relocate_split_seg(raw, encoded, original_sections, new_sections, rebases=()):
    """Apply ARM64 split records for text/data placement with classic pointer rebases."""
    image_base = new_sections[0]
    pointers = {}
    for source, source_offset, target, target_offset, kind in split_seg_references(encoded):
        # The linker uses section 255 for an absolute/non-adjusted target.
        if target == 255:
            continue
        file, old_source = original_sections[source]
        _, old_target = original_sections[target]
        site = file + source_offset
        source_address = new_sections[source] + source_offset
        target_address = new_sections[target] + target_offset
        if kind == 2 and site in rebases:
            continue
        if kind == 2:
            tag = struct.unpack_from('<Q', raw, site)[0] & 0xff00000000000000
            pointers[site] = tag | target_address
            struct.pack_into('<Q', raw, site, pointers[site])
        elif kind == 5:
            word, = struct.unpack_from('<I', raw, site)
            instruction = word & 0x9f000000
            delta = ((target_address >> 12) - (source_address >> 12)
                     if instruction == 0x90000000 else target_address - source_address)
            if instruction not in (0x90000000, 0x10000000) or not -(1 << 20) <= delta < (1 << 20):
                raise ValueError(f'unsupported ARM64 ADRP relocation at {site:#x}')
            word = word & 0x9f00001f | (delta & 3) << 29 | (delta >> 2 & 0x7ffff) << 5
            struct.pack_into('<I', raw, site, word)
        elif kind == 6:
            word, = struct.unpack_from('<I', raw, site)
            if word & 0x3b000000 == 0x39000000:
                shift = word >> 30
                if shift == 0 and word & 0x04800000 == 0x04800000:
                    shift = 4
            elif word & 0xffc00000 == 0x91000000:
                shift = 0
            elif word == 0xd503201f:
                continue
            else:
                raise ValueError(f'unsupported ARM64 OFF12 instruction {word:#x}')
            delta = (target_address & 0xfff) - ((old_target + target_offset) & 0xfff)
            if delta % (1 << shift):
                raise ValueError(f'unaligned ARM64 OFF12 relocation at {site:#x}')
            immediate = ((word >> 10 & 0xfff) + (delta >> shift)) % (0x1000 >> shift)
            struct.pack_into('<I', raw, site, word & 0xffc003ff | immediate << 10)
        elif kind in (3, 4):
            fmt = '<i' if kind == 3 else '<q'
            value, = struct.unpack_from(fmt, raw, site)
            adjustment = (new_sections[target] - old_target) - (new_sections[source] - old_source)
            struct.pack_into(fmt, raw, site, value + adjustment)
        elif kind == 7:
            word, = struct.unpack_from('<I', raw, site)
            delta = target_address - source_address
            if word & 0x7c000000 != 0x14000000 or delta % 4 or not -(1 << 27) <= delta < (1 << 27):
                raise ValueError(f'unsupported ARM64 branch relocation at {site:#x}')
            struct.pack_into('<I', raw, site, word & 0xfc000000 | ((delta >> 2) & 0x3ffffff))
        elif kind == 12:
            struct.pack_into('<I', raw, site, target_address - image_base)
        else:
            raise ValueError(f'unsupported ARM64 split relocation kind {kind} at {site:#x}')
    return pointers


def write_slide_pointers(cache, slide_info_at, slide_info_size, rw_file, pointers):
    """Encode unslid pointers in newly allocated pages of a v2 DATA mapping."""
    version, page_size, starts, page_count, extras, extra_count, mask, value_add = (
        struct.unpack_from('<6I2Q', cache, slide_info_at))
    if version != 2:
        raise ValueError(f'unsupported slide info version {version}')
    delta_shift = (mask & -mask).bit_length() - 3
    delta_limit = mask >> delta_shift
    extra_start = slide_info_at + extras
    by_page = {}
    for offset, target in sorted(pointers.items()):
        page, position = divmod(offset - rw_file, page_size)
        if not 0 <= page < page_count or position % 4 or position + 8 > page_size:
            raise ValueError(f'pointer site {offset:#x} outside RW slide pages')
        by_page.setdefault(page, []).append((position, target))

    for page, entries in by_page.items():
        start_field = slide_info_at + starts + page * 2
        if struct.unpack_from('<H', cache, start_field)[0] != NO_REBASE:
            raise ValueError('new pointers overlap a populated slide chain')
        chain_starts = [entries[0][0] // 4]
        for index, (position, target) in enumerate(entries):
            delta = 0
            if index + 1 < len(entries):
                next_position = entries[index + 1][0]
                distance = next_position - position
                if distance <= delta_limit:
                    delta = distance
                else:
                    chain_starts.append(next_position // 4)
            raw = target - value_add
            if raw <= 0 or raw & mask or raw >= 1 << 64:
                raise ValueError(f'pointer target {target:#x} cannot be encoded for sliding')
            site = rw_file + page * page_size + position
            struct.pack_into('<Q', cache, site, raw | (delta << delta_shift))

        if len(chain_starts) == 1:
            start = chain_starts[0]
        else:
            start = PAGE_EXTRAS | extra_count
            if extra_count > EXTRAS_INDEX_MASK or extras + 2 * (extra_count + len(chain_starts)) > slide_info_size:
                raise ValueError('slide info v2 extras table has insufficient space')
            chain_starts[-1] |= EXTRAS_END
            struct.pack_into(f'<{len(chain_starts)}H', cache, extra_start + extra_count * 2, *chain_starts)
            extra_count += len(chain_starts)
        struct.pack_into('<H', cache, start_field, start)
    struct.pack_into('<I', cache, slide_info_at + 20, extra_count)


def export_terminal(data, symbol):
    """Look up the raw terminal in a Mach-O exports trie."""
    node = 0
    remaining = symbol.encode()
    while True:
        size, start = uleb(data, node)
        if not remaining:
            return data[start:start + size] if size else None
        cursor = start + size
        count = data[cursor]
        cursor += 1
        for _ in range(count):
            end = data.index(0, cursor)
            suffix = data[cursor:end]
            child, cursor = uleb(data, end + 1)
            if remaining.startswith(suffix):
                remaining = remaining[len(suffix):]
                node = child
                break
        else:
            return None


@dataclass(frozen=True)
class ExportImage:
    address: int
    trie: bytes
    dependencies: list[str]
    reexports: list[str]


@dataclass(frozen=True)
class Export:
    image: str
    address: int
    flags: int
    resolver: int | None = None
    symbol: str = ''


def resolve_export(lookup_image, path, symbol):
    """Resolve the install-name ordinal's symbol through explicit/implicit reexports."""
    def resolve(path, symbol, visited):
        key = (path, symbol)
        if key in visited:
            return None
        visited.add(key)
        image = lookup_image(path)
        if image is None:
            return None
        terminal = export_terminal(image.trie, symbol) if image.trie else None
        if terminal:
            flags, start = uleb(terminal, 0)
            value, start = uleb(terminal, start)
            if flags & 8:
                name = terminal[start:].split(b'\0', 1)[0].decode() or symbol
                return resolve(image.dependencies[value - 1], name, visited)
            address = value if (flags & 3) == 2 else image.address + value
            resolver = None
            if flags & 0x10:
                resolver, _ = uleb(terminal, start)
                resolver += image.address
            return Export(path, address, flags, resolver, symbol)
        for target in image.reexports:
            result = resolve(target, symbol, visited)
            if result is not None:
                return result
        return None

    return resolve(path, symbol, set())


def encode_uleb(value):
    result = bytearray()
    while value >= 128:
        result.append((value & 127) | 128)
        value >>= 7
    result.append(value)
    return bytes(result)


def trie_entries(data):
    """Decode terminals verbatim; their payloads differ for paths and exports."""
    pending = [(0, '')]
    while pending:
        offset, name = pending.pop()
        size, cursor = uleb(data, offset)
        if size:
            yield name, data[cursor:cursor+size]
        cursor += size
        count = data[cursor]
        cursor += 1
        for _ in range(count):
            end = data.index(0, cursor)
            edge = data[cursor:end].decode()
            offset, cursor = uleb(data, end+1)
            pending.append((offset, name+edge))


def encode_trie(entries):
    """Encode a compressed trie mapping names to raw terminal payloads."""
    nodes = []

    def node(items, prefix=''):
        terminal = b''
        groups = {}
        for name, payload in items:
            if name == prefix:
                terminal = payload
            else:
                groups.setdefault(name[len(prefix)], []).append((name, payload))
        current = [encode_uleb(len(terminal)) + terminal + bytes([len(groups)]), [], 0]
        nodes.append(current)
        for group in groups.values():
            left, right = group[0][0], group[-1][0]
            end = len(prefix)+1
            while end < min(len(left), len(right)) and left[end] == right[end]:
                end += 1
            common = left[:end]
            current[1].append((common[len(prefix):].encode()+b'\0', node(group, common)))
        return current

    node(sorted(entries.items()))

    def encode(item):
        return item[0] + b''.join(edge+encode_uleb(child[2]) for edge, child in item[1])

    while True:
        cursor = 0
        changed = False
        for item in nodes:
            changed |= item[2] != cursor
            item[2] = cursor
            cursor += len(encode(item))
        if not changed:
            return b''.join(map(encode, nodes))


def relocate_exports(data, old_base, new_base, relocate):
    """Keep absolute/reexport terminals; move regular, TLS and resolver addresses."""
    if not data:
        return b''
    entries = {}
    for name, terminal in trie_entries(data):
        flags, cursor = uleb(terminal, 0)
        if flags & 8 or flags & 3 == 2:
            entries[name] = terminal
            continue
        value, cursor = uleb(terminal, cursor)
        output = encode_uleb(flags) + encode_uleb(relocate(old_base+value)-new_base)
        if flags & 0x10:
            resolver, cursor = uleb(terminal, cursor)
            output += encode_uleb(relocate(old_base+resolver)-new_base)
        entries[name] = output
    return encode_trie(entries)
