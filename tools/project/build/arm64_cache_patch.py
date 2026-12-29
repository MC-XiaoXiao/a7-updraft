"""Resolve manifest ARM64 cache injections from symbols and instruction operands."""
from __future__ import annotations

import struct

from project.abi.core import adrp_target, branch_target, match_instructions
from project.dyld.image import commands, function_starts, stub_symbols
from project.build.graphics_patch import _branch


def resolve_injection(cache, rule):
    name = rule['image']
    index, header = cache.location(cache.images[name])
    data = cache._data[index]
    segments, sections = cache.layout(name)

    def word(address):
        return struct.unpack('<I', cache.read(address, 4))[0]

    def section(name):
        return next(s for s in sections if f"{s['segment']}/{s['name']}" == name)

    labels = {}
    for name, anchor in rule['anchors'].items():
        if 'fingerprint' in anchor:
            region = section(anchor.get('section', '__TEXT/__text'))
            start, end = region['vm'], region['vm'] + region['size']
            if 'symbol' in anchor:
                view = cache.view(rule['image'])
                start = view.symbol(anchor['symbol'])
                end = next((pc for pc in function_starts(view.data, view.header) if pc > start), end)
            matches = match_instructions([(start, cache.read(start, end - start))],
                                         anchor['fingerprint'])
            if len(matches) != 1:
                raise ValueError(f'{name}: expected one instruction match, found {len(matches)}')
            address = matches[0]
        elif 'symbol' in anchor:
            address = cache.view(anchor.get('image', rule['image'])).symbol(anchor['symbol'])
        elif 'stub' in anchor:
            view = cache.view(rule['image'])
            matches = [address for address, symbol in stub_symbols(view.data, view.header).items()
                       if symbol == anchor['stub']]
            if len(matches) != 1:
                raise ValueError(f'{name}: expected one imported stub, found {len(matches)}')
            address = matches[0]
        elif 'branch_target' in anchor:
            source = labels[anchor['branch_target']]
            address = branch_target(source, word(source))
        elif 'adrp_target' in anchor:
            source = labels[anchor['adrp_target']]
            address = adrp_target(source, word(source))
        elif 'adrp_add_target' in anchor:
            source = labels[anchor['adrp_add_target']]
            address = adrp_target(source, word(source)) + (word(source + 4) >> 10 & 0xfff)
        elif 'section_end' in anchor:
            selected = section(anchor['section_end'])
            address = selected['vm'] + selected['size']
        elif 'segment_sections_end' in anchor:
            address = max(s['vm'] + s['size'] for s in sections
                          if s['segment'] == anchor['segment_sections_end'] and s['size'])
        else:
            address = labels[anchor['anchor']]
        address += anchor.get('offset', 0)
        alignment = anchor.get('alignment', 1)
        address = (address + alignment - 1) & -alignment
        labels[name] = address
        if 'space' in anchor:
            length = anchor['space']
            segment = next(s for s in segments if s['vm'] <= address < s['vm'] + s['length'])
            # Cache segment offsets identify their bytes, while the command records protections.
            protection = next(struct.unpack_from('<i', data, at + 60)[0]
                              for at, kind, _ in commands(data, header)
                              if kind == 0x19 and struct.unpack_from('<Q', data, at + 24)[0] == segment['vm'])
            if (not protection & 4 or address + length > segment['vm'] + segment['length']
                    or any(s['size'] and address < s['vm'] + s['size'] and s['vm'] < address + length
                           for s in sections)):
                raise ValueError(f'{name}: injection is outside executable section padding')

    for expected in rule.get('expect', []):
        at = labels[expected['at']] + expected.get('offset', 0)
        before = bytes.fromhex(expected['bytes'])
        if cache.read(at, len(before)) != before:
            raise ValueError(f"{expected['at']}: referenced bytes differ from the profile")

    edits = []
    for edit in rule['writes']:
        address = labels[edit['at']]
        after = bytearray.fromhex(edit['bytes'])
        if 'before' in edit and cache.read(address, len(after)) != bytes.fromhex(edit['before']):
            raise ValueError(f"{edit['at']}: original bytes differ from the profile")
        for relocation in edit.get('relocations', []):
            index = relocation['offset']
            pc, target = address + index, labels[relocation['target']]
            original, = struct.unpack_from('<I', after, index)
            kind = relocation['type']
            if kind == 'branch':
                replacement = _branch(original, pc, target)
            elif kind == 'adrp':
                pages = (target >> 12) - (pc >> 12)
                if not -(1 << 20) <= pages < (1 << 20):
                    raise ValueError('ADRP target is out of ARM64 range')
                encoded = pages & 0x1fffff
                replacement = original & 0x9f00001f | (encoded & 3) << 29 | (encoded >> 2) << 5
            elif kind == 'add':
                replacement = original & ~(0xfff << 10) | (target & 0xfff) << 10
            else:
                raise ValueError(f'Unknown ARM64 relocation {kind}')
            struct.pack_into('<I', after, index, replacement)
        edits.append((address, bytes(after)))
    return edits
