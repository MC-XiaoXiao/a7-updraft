"""Locate dyld slide-info in legacy and per-mapping ARM64 cache headers.

Apple dyld-750.6 and dyld-832.7.3, dyld_cache_format.h (APSL-2.0).
The supported production caches have one RW mapping with slide-info v2.
"""
import struct


def slide_range(data):
    offset, length = struct.unpack_from('<QQ', data, 56)
    if length:
        return offset, length
    table, count = struct.unpack_from('<II', data, 0x138)
    for index in range(count):
        row = table + index * 56
        offset, length = struct.unpack_from('<QQ', data, row + 24)
        if length:
            return offset, length


def write_mapping_slides(data, mappings, slide=None):
    """Keep the per-mapping table aligned with the legacy mapping table."""
    _, legacy_length = struct.unpack_from('<QQ', data, 56)
    if legacy_length:
        if slide is not None:
            struct.pack_into('<QQ', data, 56, *slide)
        return
    table, count = struct.unpack_from('<II', data, 0x138)
    for index, mapping in enumerate(mappings):
        row = table + index * 56
        struct.pack_into('<3Q', data, row, mapping.address, mapping.size, mapping.file)
        if slide is not None and struct.unpack_from('<Q', data, row + 32)[0]:
            struct.pack_into('<QQ', data, row + 24, *slide)
