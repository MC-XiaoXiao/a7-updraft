"""Write iOS 13 dyld3 cached-image records without changing existing image IDs.

Layout and initializer traversal follow Apple dyld-750.6 Closure.h,
ClosureWriter.cpp and ClosureBuilder.cpp (buildImage/computeInitOrder).
"""

from collections import defaultdict
from dataclasses import dataclass
from os.path import commonprefix
import struct

from project.dyld.cache import closure_attributes, string


MISSING_WEAK_IMAGE = 0x0fffffff
MH_WEAK_DEFINES = 0x8000
LINK_KINDS = {0xc: 0, 0x80000018: 1, 0x80000023: 2, 0x8000001f: 3, 0x20: 0}


@dataclass
class CacheImage:
    path: str
    uuid: bytes
    segments: list[tuple[int, int, int]]  # VM address, VM size, protections
    dependencies: list[tuple[str, int]]  # path, closure LinkKind
    macho_flags: int = 0
    has_objc: bool = False
    has_plus_loads: bool = False
    init_offsets: tuple[int, ...] = ()
    dof_offsets: tuple[int, ...] = ()
    aliases: tuple[str, ...] = ()


def from_placement(image, placed, layout):
    """Adapt dyld_image's original and placed Mach-O to closure metadata."""
    return CacheImage(
        image.path, image.uuid,
        [(layout[segment.index][0], placed.sizes[segment.index][0], segment.initprot)
         for segment in image.segments],
        [(dependency.path, LINK_KINDS[dependency.kind]) for dependency in image.dependencies],
        image.flags, placed.objc, placed.plus_loads,
        tuple(placed.initializers), tuple(placed.dof_offsets),
    )


def record(kind, payload):
    payload += bytes(-len(payload) % 4)
    return struct.pack('<I', len(payload) << 8 | kind) + payload


def path_record(path):
    value = 0
    for byte in path.encode():
        value = (value * 5 + byte) & 0xffffffff
    return record(8, struct.pack('<I', value) + path.encode() + b'\0')


def _uleb(number):
    encoded = bytearray()
    while number > 127:
        encoded.append(number & 127 | 128)
        number >>= 7
    encoded.append(number)
    return bytes(encoded)


def trie_encode(values):
    """Encode cache path -> integer entries as a compressed dyld trie."""
    order = []

    def node(prefix, entries):
        terminal = b''
        groups = defaultdict(list)
        for name, value in entries:
            suffix = name[len(prefix):]
            if suffix:
                groups[suffix[0]].append((name, value))
            else:
                terminal = _uleb(value)
        result = [_uleb(len(terminal)) + terminal + bytes([len(groups)]), [], 0]
        order.append(result)
        for group in groups.values():
            edge = commonprefix([group[0][0], group[-1][0]])[len(prefix):]
            result[1].append((edge.encode() + b'\0', node(prefix + edge, group)))
        return result

    node('', sorted(values.items()))

    def encode(item):
        prefix, children, _ = item
        return prefix + b''.join(edge + _uleb(child[2]) for edge, child in children)

    while True:
        offset = 0
        changed = False
        for item in order:
            changed |= item[2] != offset
            item[2] = offset
            offset += len(encode(item))
        if not changed:
            return b''.join(map(encode, order))


def image_records(array):
    """Return each existing Image's complete TypedBytes, in image-table order."""
    count, = struct.unpack_from('<I', array, 8)
    for index in range(count & 0x7fffffff):
        relative, = struct.unpack_from('<I', array, 12 + index * 4)
        start = 4 + relative
        tag, = struct.unpack_from('<I', array, start)
        yield array[start:start + 4 + (tag >> 8)]


def _uints(payload):
    return list(struct.unpack(f'<{len(payload) // 4}I', payload))


def _existing_graph(records):
    paths, graph, with_inits = {}, {}, set()
    for image in records:
        attributes = list(closure_attributes(image, 0, 3))
        flags, = struct.unpack('<Q', next(payload for kind, payload in attributes if kind == 7))
        number = flags & 0xffff
        graph[number] = []
        for kind, payload in attributes:
            if kind == 8:
                paths[string(payload, 4, len(payload))] = number
            elif kind == 15:
                graph[number] = [(value & 0x3fffffff, value >> 30) for value in _uints(payload)]
            elif kind in (16, 26):
                with_inits.add(number)
            elif kind == 25 and number in _uints(payload):
                # Preserve the original builder's knowledge of initializer sections.
                with_inits.add(number)
        if flags & (1 << 32):
            with_inits.add(number)
    return paths, graph, with_inits


def _init_order(root, graph, with_inits):
    visited, upward, ordered = set(), set(), []

    def visit(number):
        if number in visited:
            return
        visited.add(number)
        upward.discard(number)
        for dependent, kind in graph[number]:
            if dependent == MISSING_WEAK_IMAGE:
                continue
            if kind == 2:
                if dependent not in visited:
                    upward.add(dependent)
            else:
                visit(dependent)
        if number in with_inits:
            ordered.append(number)

    visit(root)
    # Apple walks load order once, visiting dangling upward dependencies last.
    for number in graph:
        if number not in visited and number in upward:
            visit(number)
    return ordered


def _image_record(image, number, cache_base, dependencies, init_order):
    flags = number | sum(1 << bit for bit in (29, 30, 35, 39, 42))
    if image.has_objc:
        flags |= 1 << 31
        if image.has_plus_loads:
            flags |= 1 << 32
    if image.macho_flags & MH_WEAK_DEFINES:
        flags |= 1 << 34
    payload = record(7, struct.pack('<Q', flags))
    payload += path_record(image.path)
    payload += b''.join(path_record(path) for path in image.aliases)
    if image.uuid:
        payload += record(11, image.uuid)
    payload += record(15, struct.pack(f'<{len(dependencies)}I',
                                    *(number | kind << 30 for number, kind in dependencies)))
    payload += record(14, struct.pack(f'<{len(image.segments)}Q',
                                    *(address - cache_base | size << 32 | prot << 60
                                      for address, size, prot in image.segments)))
    if image.init_offsets:
        payload += record(16, struct.pack(f'<{len(image.init_offsets)}I', *image.init_offsets))
    # Cached dylibs are never unloaded: Apple omits termOffsets and hasTerminators.
    # hasReadOnlyData is likewise only set for on-disk segments, not cache segments.
    if image.dof_offsets:
        payload += record(17, struct.pack(f'<{len(image.dof_offsets)}I', *image.dof_offsets))
    payload += record(25, struct.pack(f'<{len(init_order)}I', *init_order))
    return record(3, payload)


def append_image_array(original, additions, cache_base, *, aliases=None):
    """Append images and paths for existing images, preserving their image IDs."""
    first, count = struct.unpack_from('<II', original, 4)
    records = list(image_records(original))
    paths, graph, with_inits = _existing_graph(records)
    extra_paths = defaultdict(list)
    for alias, canonical in (aliases or {}).items():
        number = paths[canonical]
        paths[alias] = number
        extra_paths[number].append(alias)
    for index, number in enumerate(graph):
        if number in extra_paths:
            records[index] = record(3, records[index][4:] + b''.join(
                path_record(path) for path in sorted(extra_paths[number])))
    numbered = [(first + len(records) + index, image) for index, image in enumerate(additions)]
    for number, image in numbered:
        for path in (image.path, *image.aliases):
            paths[path] = number
        if image.init_offsets or (image.has_objc and image.has_plus_loads):
            with_inits.add(number)
    for number, image in numbered:
        graph[number] = [(paths.get(path, MISSING_WEAK_IMAGE) if kind == 1 else paths[path], kind)
                         for path, kind in image.dependencies]
    for number, image in numbered:
        records.append(_image_record(image, number, cache_base, graph[number],
                                     _init_order(number, graph, with_inits)))
    offset = 8 + 4 * len(records)
    offsets = []
    for image in records:
        offsets.append(offset)
        offset += len(image)
    return record(2, struct.pack('<II', first, (count & 0x80000000) | len(records))
                  + struct.pack(f'<{len(offsets)}I', *offsets) + b''.join(records))
