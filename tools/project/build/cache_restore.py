"""Restore a named function from the selected original firmware cache."""
import struct

from project.abi.core import adrp_target, branch_target
from project.dyld.image import function_starts


def restore_function(cache, reference, rule):
    target_image = cache.view(rule['image'])
    source_image = reference.view(rule['image'])
    start = target_image.symbol(rule['symbol'])
    source_start = source_image.symbol(rule['symbol'])
    end = next(pc for pc in function_starts(target_image.data, target_image.header) if pc > start)
    source_end = next(pc for pc in function_starts(source_image.data, source_image.header) if pc > source_start)
    if end - start != source_end - source_start:
        raise ValueError('The reference and selected function have different layouts')

    owners = [(rule['image'], s) for s in source_image.segments if s['name'] != '__LINKEDIT']
    targets = {rule['image']: target_image.segments}
    all_images = False

    def relocate_address(address):
        nonlocal all_images
        if source_start <= address < source_end:
            return start + address - source_start
        # The original source is supplied for this firmware. Its native section
        # displacement is read here, rather than stored in the restoration recipe.
        owner = next(((name, s) for name, s in owners if s['vm'] <= address < s['vm'] + s['size']), None)
        if owner is None and not all_images:
            for path in reference.images:
                owners.extend((path, s) for s in reference.layout(path)[0] if s['name'] != '__LINKEDIT')
            all_images = True
            owner = next((name, s) for name, s in owners if s['vm'] <= address < s['vm'] + s['size'])
        name, source = owner
        if name not in targets:
            targets[name] = cache.layout(name)[0]
        target = next(s for s in targets[name] if s['name'] == source['name'])
        return target['vm'] + address - source['vm']

    result = bytearray(reference.read(source_start, source_end - source_start))
    for index in range(0, len(result), 4):
        word, = struct.unpack_from('<I', result, index)
        pc, destination = source_start + index, start + index
        if word & 0x7c000000 == 0x14000000:
            delta = relocate_address(branch_target(pc, word)) - destination
            word = word & 0xfc000000 | (delta // 4 & 0x3ffffff)
        elif word & 0xff000010 == 0x54000000 or word & 0x7e000000 == 0x34000000 or word & 0x3b000000 == 0x18000000:
            delta = (word >> 5 & 0x7ffff ^ 0x40000) - 0x40000
            delta = relocate_address(pc + delta * 4) - destination
            word = word & ~0xffffe0 | (delta // 4 & 0x7ffff) << 5
        elif word & 0x7e000000 == 0x36000000:
            delta = (word >> 5 & 0x3fff ^ 0x2000) - 0x2000
            delta = relocate_address(pc + delta * 4) - destination
            word = word & ~0x7ffe0 | (delta // 4 & 0x3fff) << 5
        elif word & 0x9f000000 == 0x90000000:
            target = relocate_address(adrp_target(pc, word))
            delta = (target >> 12) - (destination >> 12)
            word = word & 0x9f00001f | (delta & 3) << 29 | (delta >> 2 & 0x7ffff) << 5
        elif word & 0x9f000000 == 0x10000000:
            delta = (word >> 5 & 0x7ffff) << 2 | (word >> 29 & 3)
            target = relocate_address(pc + ((delta ^ 0x100000) - 0x100000))
            delta = target - destination
            word = word & 0x9f00001f | (delta & 3) << 29 | (delta >> 2 & 0x7ffff) << 5
        struct.pack_into('<I', result, index, word)
    return start, bytes(result)
