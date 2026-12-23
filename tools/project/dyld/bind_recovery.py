"""Recover two-level ordinals lost by cache pointer reconstruction.

The donor undefined nlist supplies the original dylib ordinal. Its dependency
and reexport graph must resolve to the donor slide pointer at the exact input
section-relative site. This does not infer an ordinal from a flat symbol name.
Reexport lookup follows dyld-750.6 MachOLoaded::findExportedSymbol.
"""

from collections import defaultdict
from functools import lru_cache
import struct

from project.dyld.edit_image import slide_page_pointers
from project.dyld.fixups import ExportImage, bindings, resolve_export
from project.dyld.image import commands, dependencies, export_data
from project.dyld.toolchain import layout


def recover_twolevel_ordinals(data, donor, install_name):
    """Return proven corrections for n61-generated flat-lookup bind records."""
    info = next(at for at, kind, _ in commands(data) if kind in (0x22, 0x80000022))
    entries = []
    for stream, field in (('bind', 16), ('lazy', 32)):
        start, size = struct.unpack_from('<II', data, info + field)
        entries.extend((stream, entry) for entry in bindings(data[start:start + size], lazy=stream == 'lazy')
                       if entry.ordinal == -2)
    if not entries:
        return []
    original = donor.images[install_name]
    if not struct.unpack_from('<I', donor.data, original.offset + 24)[0] & 0x80:
        raise ValueError(f'{install_name}: donor does not use a two-level namespace')
    deps = dependencies(donor.data, original.offset)
    ordinals = defaultdict(set)
    for at, kind, _ in commands(donor.data, original.offset):
        if kind != 2:
            continue
        symbols, count, strings, _ = struct.unpack_from('<4I', donor.data, at + 8)
        for index in range(count):
            string, kind, _, descriptor, _ = struct.unpack_from('<IBBHQ', donor.data, symbols + 16 * index)
            if kind & 0xe0 or kind & 0xe or not kind & 1:
                continue
            start = strings + string
            name = donor.data[start:donor.data.find(b'\0', start)].decode()
            ordinals[name].add(descriptor >> 8)
    inputs = layout(data)
    old_sections = {(segment['name'], section['name']): section
                    for segment in layout(donor.data, original.offset) for section in segment['sections']}
    maps, count = struct.unpack_from('<II', donor.data, 16)
    rw_file = next(file for _, _, file, _, prot in
                   (struct.unpack_from('<3Q2I', donor.data, maps + 32 * i) for i in range(count)) if prot == 3)
    slide, = struct.unpack_from('<Q', donor.data, 56)
    page_size, = struct.unpack_from('<I', donor.data, slide + 4)
    pages = lru_cache(maxsize=None)(lambda index: slide_page_pointers(donor.data, index))

    @lru_cache(maxsize=None)
    def lookup(path):
        image = donor.images.get(path)
        if image is None:
            return None
        links, reexports = [], []
        for at, kind, size in commands(donor.data, image.offset):
            if kind not in (0xc, 0x80000018, 0x8000001f, 0x80000023, 0x20):
                continue
            start = at + struct.unpack_from('<I', donor.data, at + 8)[0]
            path = donor.data[start:donor.data.find(b'\0', start, at + size)].decode()
            links.append(path)
            if kind == 0x8000001f:
                reexports.append(path)
        return ExportImage(image.address, export_data(donor.data, image.offset), links, reexports)

    corrections = []
    for stream, entry in entries:
        candidates = ordinals[entry.symbol]
        if len(candidates) != 1 or not 1 <= next(iter(candidates)) <= len(deps):
            raise ValueError(f'{install_name}: flat binding {entry.symbol} has no unique positive donor nlist ordinal')
        ordinal = next(iter(candidates))
        segment = inputs[entry.segment]
        site = segment['vm'] + entry.offset
        section = next((section for section in segment['sections']
                        if section['vm'] <= site and site + 8 <= section['vm'] + section['size']), None)
        old = old_sections.get((segment['name'], section['name'])) if section else None
        if old is None or site - section['vm'] + 8 > old['size']:
            raise ValueError(f'{install_name}: flat binding {entry.symbol} has no matching donor section site')
        donor_site = old['vm'] + site - section['vm']
        file = donor.file_offset(donor_site)
        value = pages((file - rw_file) // page_size).get(file)
        export = resolve_export(lookup, deps[ordinal - 1], entry.symbol)
        if export is None or value != export.address + entry.addend:
            raise ValueError(f'{install_name}: donor pointer does not prove two-level binding for {entry.symbol}')
        corrections.append(dict(stream=stream, segment=entry.segment, offset=entry.offset,
                                symbol=entry.symbol, addend=entry.addend, ordinal=ordinal,
                                dependency=deps[ordinal - 1], donor_site=donor_site, donor_pointer=value,
                                export_image=export.image, export_address=export.address))
    return corrections
