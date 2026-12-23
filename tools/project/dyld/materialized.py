"""Recover donor-initialized bytes omitted from reconstructed zero-fill tails.

Apple's cache contains precomputed ObjC ivar offsets in some __common sections
beyond the individual Mach-O segment's filesize. Section VM ranges identify
those bytes in the shared mapping; segment padding is not image data. Existing
rebase/bind records remain authoritative for pointer slots.
"""

from functools import lru_cache
import struct

from project.dyld.edit_image import image_location, slide_page_pointers
from project.dyld.fixups import bindings, rebase_locations
from project.dyld.image import commands, ZEROFILL
from project.dyld.slide import slide_range


def materialize_zerofill(images, cache):
    """Attach missing section tails to Images for application during placement."""
    report = {}
    pages = lru_cache(maxsize=None)(lambda index: slide_page_pointers(cache, index))
    slide, _ = slide_range(cache)
    page_size, = struct.unpack_from('<I', cache, slide + 4)
    for image in images:
        regions, _, header = image_location(cache, image.path)
        rw_file = next(file for _, _, file, _, prot in regions if prot == 3)
        original = {}
        for at, kind, _ in commands(cache, header):
            if kind != 0x19:
                continue
            segment = cache[at + 8:at + 24].rstrip(b'\0').decode()
            for index in range(struct.unpack_from('<I', cache, at + 64)[0]):
                section = at + 72 + index * 80
                flags, = struct.unpack_from('<I', cache, section + 64)
                if flags & 255 in ZEROFILL:
                    name = cache[section:section + 16].rstrip(b'\0').decode()
                    original[segment, name] = struct.unpack_from('<QQ', cache, section + 32)
        explicit = set(rebase_locations(image.streams['rebase']))
        for name in ('bind', 'lazy'):
            explicit.update((entry.segment, entry.offset)
                            for entry in bindings(image.streams[name], lazy=name == 'lazy'))
        restored = []
        for segment in image.segments:
            for section in segment.sections:
                if section.flags & 255 not in ZEROFILL or not section.size:
                    continue
                old_vm, old_size = original[segment.name, section.name]
                offset = section.addr - segment.vmaddr
                covered = max(0, segment.filesize - offset)
                size = min(section.size, old_size) - covered
                if size <= 0:
                    continue
                address = old_vm + covered
                file = next(file + address - vm for vm, length, file, _, _ in regions
                            if vm <= address < vm + length)
                content = bytearray(cache[file:file + size])
                for page in range((file - rw_file) // page_size, (file + size - 1 - rw_file) // page_size + 1):
                    for site in pages(page):
                        if file <= site < file + size:
                            relative = site - file
                            if (segment.index, offset + covered + relative) not in explicit:
                                raise ValueError(f'{image.path}: donor zero-fill pointer at {address + relative:#x} '
                                                 'has no reconstructed bind/rebase record')
                            content[relative:relative + 8] = bytes(8)
                if any(content):
                    image.materialized_zerofill[segment.index, offset + covered] = bytes(content)
                    restored.append(dict(segment=segment.name, section=section.name, donor_vm=address,
                                         input_vm=section.addr + covered, size=size,
                                         nonzero_bytes=sum(byte != 0 for byte in content)))
        if restored:
            report[image.path] = restored
    return report
