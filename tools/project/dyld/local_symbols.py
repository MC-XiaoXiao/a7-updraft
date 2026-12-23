"""Append ARM64 image locals to dyld-750.6's detached local-symbol chunk.

The six uint32 header fields and three uint32 image-entry fields follow
Apple's dyld_cache_format.h, structs dyld_cache_local_symbols_info/entry.
"""
import struct


def append_local_symbols(original_blob: bytes, additions: list[tuple[int, bytes, bytes]]) -> bytes:
    if original_blob:
        nlist_at, nlist_count, strings_at, strings_size, entries_at, entries_count = (
            struct.unpack_from('<6I', original_blob))
        nlists = bytearray(original_blob[nlist_at:nlist_at + nlist_count * 16])
        strings = bytearray(original_blob[strings_at:strings_at + strings_size])
        entries = bytearray(original_blob[entries_at:entries_at + entries_count * 12])
    else:
        nlists, strings, entries = bytearray(), bytearray(), bytearray()

    for image_file_offset, local_nlists, string_pool in additions:
        entries.extend(struct.pack('<3I', image_file_offset, len(nlists) // 16, len(local_nlists) // 16))
        adjusted = bytearray(local_nlists)
        for at in range(0, len(adjusted), 16):
            index, = struct.unpack_from('<I', adjusted, at)
            struct.pack_into('<I', adjusted, at, len(strings) + index)
        nlists.extend(adjusted)
        strings.extend(string_pool)

    entries_at = 24
    nlist_at = (entries_at + len(entries) + 15) & -16
    strings_at = nlist_at + len(nlists)
    header = struct.pack('<6I', nlist_at, len(nlists) // 16, strings_at, len(strings),
                         entries_at, len(entries) // 12)
    return header + entries + bytes(nlist_at - entries_at - len(entries)) + nlists + strings


def image_symbols(image, placed, layout) -> tuple[int, bytes, bytes]:
    """Take the local range from the already relocated LINKEDIT symbol table."""
    symoff = stroff = strsize = first = count = 0
    for at, kind, _ in image.commands:
        if kind == 2:  # LC_SYMTAB
            symoff, _, stroff, strsize = struct.unpack_from('<4I', image.data, at + 8)
        elif kind == 0xb:  # LC_DYSYMTAB
            first, count = struct.unpack_from('<2I', image.data, at + 8)
    start = symoff - image.linkedit.fileoff + first * 16
    nlists = placed.segments[image.linkedit.index][start:start + count * 16] if count else b''
    return layout[image.text.index][1], nlists, image.data[stroff:stroff + strsize]
