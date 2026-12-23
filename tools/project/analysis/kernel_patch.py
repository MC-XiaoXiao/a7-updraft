"""Relocate manifest-listed native SEP/ANS/APFS adapters onto A7.

Adapters: CelestialSayuki and n56-patcher contributors, GPL-3.0-only,
26cf67d8283ebac0e9254e7d17df7c10d5040169. The recipe contains byte templates,
code/data partitions and instruction windows. Native addresses are resolved
from the input images before relocating the original adapters.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project import ROOT
from project.analysis import armv8, clpc
from project.analysis.kernel_anchors import AnchorMismatch, anchored_address, linked_regions, locate, stock_regions
from project.analysis.native_abi import adrp_target

PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/sep-ans-generic-transfer.json'
CATALOG = ROOT / 'patches/platforms/apple/s5l8960x/kernel.json'


def need(condition, message):
    if not condition:
        raise ValueError('SEP/ANS/APFS: ' + message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def select(source: Path, members, catalogs=None) -> list[Path]:
    """Select provider layouts by their instruction records, independent of release."""
    from project.analysis.native_abi import ProviderImage
    from project.build.releases import ios_profile

    available = {member['bundle'] if isinstance(member, dict) else member for member in members}
    image = ProviderImage(source)
    read = stock_regions(image)
    selected = []
    catalogs = catalogs if catalogs is not None else [ROOT / name for name in ios_profile()['patches']['kernel']]
    paths = [catalog.parent / name for catalog in catalogs
             for name in json.loads(catalog.read_text())['recipes']]
    for path in paths:
        profile = json.loads(path.read_text())
        if profile.get('engine') == 'legacy_sep':
            from project.analysis import legacy_sep

            if legacy_sep.selected(source, [{'bundle': name} for name in available]):
                selected.append(path)
            continue
        if not set(profile['required_providers']) <= available:
            continue
        try:
            locate(profile['anchors'], read)
        except AnchorMismatch:
            continue
        selected.append(path)
    return selected


def selected(record):
    return bool(select(Path(record['source']), record['members']))


def symbols(data, kernel):
    """Resolve the four rebuilt-kernel functions by their real nlist names."""
    command = next(pos for kind, pos, _ in kernel.commands if kind == 2)
    symoff, count, stroff, strsize = struct.unpack_from('<4I', data, command + 8)
    strings = data[stroff:stroff + strsize]
    result = {}
    for index in range(count):
        name, kind, _, _, value = struct.unpack_from('<IBBHQ', data, symoff + index * 16)
        if value and name and not kind & 0xe0:
            end = strings.index(0, name)
            result[strings[name:end].decode()] = value
    return result


def immediate(word, pc, target, bits, shift, alignment=4):
    delta = target - pc
    need(delta % alignment == 0 and
         -(1 << (bits - 1)) <= delta // alignment < (1 << (bits - 1)),
         f'PC reference out of range {pc:#x} -> {target:#x}')
    mask = ((1 << bits) - 1) << shift
    return (word & ~mask) | (((delta // alignment) & ((1 << bits) - 1)) << shift)


def relocate(blob, address, references, resolve):
    """Change only the sealed PC fields; all other source bits are retained."""
    result = bytearray(blob)
    records = []
    for ref in references:
        at, kind = ref['offset'], ref['kind']
        pc, target = address + at, resolve(ref['target'])
        word, = struct.unpack_from('<I', blob, at)
        if kind in ('adr', 'adrp'):
            delta = ((target & ~4095) - (pc & ~4095)) // 4096 if kind == 'adrp' else target - pc
            need(-(1 << 20) <= delta < (1 << 20), 'ADR/ADRP reference out of range')
            value = delta & 0x1fffff
            word = (word & ~((3 << 29) | (0x7ffff << 5))) | ((value & 3) << 29) | ((value >> 2) << 5)
            if kind == 'adrp':
                consumer = ref['consumer_offset']
                add, = struct.unpack_from('<I', blob, consumer)
                struct.pack_into('<I', result, consumer,
                                 (add & ~(0xfff << 10)) |
                                 (((target & 4095) // ref.get('consumer_scale', 1)) << 10))
        elif kind in ('b', 'bl'):
            word = immediate(word, pc, target, 26, 0)
        elif kind in ('tbz', 'tbnz'):
            word = immediate(word, pc, target, 14, 5)
        else:  # The sealed list contains B.cond and CBZ/CBNZ here.
            word = immediate(word, pc, target, 19, 5)
        struct.pack_into('<I', result, at, word)
        records.append(dict(kind=kind, offset=at, target_pc=hex(pc), target=hex(target)))
    return bytes(result), records


def layout(data, kernel, images, profile_path=PROFILE):
    profile = json.loads(profile_path.read_bytes())
    need(set(profile['required_providers']) <= images.keys(), 'required native providers are missing')
    anchors = locate(profile['anchors'], linked_regions(data, kernel, images))
    exports = symbols(data, kernel) if profile['kernel_exports'] else {}
    primitives, export_report = {}, []
    for original in profile['kernel_exports']:
        address = exports[original['name']]
        need(all(exports[name] == address for name in original['aliases']), 'kernel export aliases disagree')
        primitives[original['name']] = address
        export_report.append(dict(symbol=original['name'], target=hex(address), aliases=original['aliases']))

    # Claims are actual mapped Kext vmsizes. The aggregate PLK section is a
    # container, not a claim over every byte of its file-backed envelope.
    claims = [(s['vm'], s['vm'] + s['vmsize']) for image in images.values()
              for s in image.segments if s['vmsize']]
    packed = {'__PRELINK_TEXT', '__PLK_TEXT_EXEC', '__PRELINK_DATA'}
    claims += [(s['vm'], s['vm'] + s['size']) for s in kernel.sections
               if s['segment'] not in packed and s['size']]
    clpc_reservation = None
    if clpc.BUNDLE in images:
        address, size = clpc.adapter_reservation(kernel, images)
        claims.append((address, address + size))
        clpc_reservation = dict(address=hex(address), end=hex(address + size), bytes=size)
    envelope = next(s for s in kernel.segments if s['name'] == '__PLK_TEXT_EXEC')
    lo, hi = envelope['vm'], envelope['vm'] + envelope['size']
    addresses = {patch.get('id', patch['name']): anchored_address(anchors, patch['location'])
                 for patch in profile['patches'] if not patch['cave']}
    cave_report = []
    for name in profile['cave_allocation_order']:
        patch = next(p for p in profile['patches'] if p['name'] == name)
        size = len(bytes.fromhex(patch['after']))
        cursor = lo
        for start, end in sorted(claims) + [(hi, hi)]:
            if end <= lo:
                continue
            address = armv8.align(cursor, 16)
            if address + size <= min(start, hi):
                break
            cursor = max(cursor, end)
        else:
            raise ValueError('SEP/ANS/APFS: no unclaimed packed executable gap')
        need(address + size <= hi and kernel.executable(address), 'cave outside packed executable bytes')
        claims.append((address, address + size))
        addresses[name] = address
        cave_report.append(dict(name=name, address=hex(address), end=hex(address + size), bytes=size,
                                host_segment='__PLK_TEXT_EXEC'))

    def resolve(reference):
        if 'anchor' in reference:
            return anchored_address(anchors, reference)
        if 'patch' in reference:
            return addresses[reference['patch']] + reference.get('offset', 0)
        if 'symbol' in reference:
            return primitives[reference['symbol']]
        pc = anchored_address(anchors, reference['adrp'])
        page, = struct.unpack_from('<I', data, kernel.offset(pc, 4))
        at = pc + reference['consumer_offset']
        consumer, = struct.unpack_from('<I', data, kernel.offset(at, 4))
        need(page & 0x9f000000 == 0x90000000 and (consumer >> 5 & 31) == (page & 31)
             and consumer & 0xffc003ff == int(reference['consumer'], 16), 'native page reference differs')
        return adrp_target(pc, page) + (consumer >> 10 & 4095) * reference['scale']

    changes, references, by_site = [], [], {}
    for patch in profile['patches']:
        identity = patch.get('id', patch['name'])
        address = addresses[identity]
        before, after = bytes.fromhex(patch['before']), bytes.fromhex(patch['after'])
        before, _ = relocate(before, address, patch['before_references'], resolve)
        after, records = relocate(after, address, patch['references'], resolve)
        changes.append(dict(name=patch['name'], address=address, offset=kernel.offset(address, len(after)),
                            before=before, after=after, cave=patch['cave'], spans=patch['spans']))
        references.extend(dict(namespace=patch['namespace'], patch=patch['name'], **r) for r in records)
        by_site.update({(identity, r['offset']): r for r in records})
    object_references = []
    for original in profile['object_references']:
        reference = by_site[original['patch'], original['offset']]
        need(int(reference['target'], 16) == resolve(original['target']), 'C object and decoded PC references disagree')
        object_references.append(dict(symbol=original['symbol'], target_pc=reference['target_pc'],
                                      target=reference['target']))
    return changes, dict(caves=cave_report, CLPC_reserved=clpc_reservation, kernel_exports=export_report,
                         PC_references=references, object_references=object_references)


def audit(data, kernel, images, source=None, *, required=False, profile_path=PROFILE):
    profile = json.loads(profile_path.read_bytes())
    if profile.get('engine') == 'legacy_sep':
        from project.analysis import legacy_sep

        return legacy_sep.audit(data, kernel, images, source, required=required)
    if not set(profile['required_providers']) <= images.keys():
        need(not required, 'required native providers are missing')
        return {'applied': False}
    try:
        changes, report = layout(data, kernel, images, profile_path)
    except AnchorMismatch:
        if required:
            raise
        return {'applied': False}
    by_name = {change['name']: change for change in changes}
    present = any(data[by_name[header['patch']]['offset'] + header['offset']:
                       by_name[header['patch']]['offset'] + header['offset'] + len(bytes.fromhex(header['bytes']))]
                  == bytes.fromhex(header['bytes']) for header in profile['recipe_headers'])
    if not present:
        need(not required, 'compatibility adapters are missing')
        return {'applied': False}
    for change in changes:
        offset, after = change['offset'], change['after']
        need(data[offset:offset + len(after)] == after,
             f"regenerated patch differs: {change['name']} at {change['address']:#x}")
    decoder = armv8.Decoder()
    code_words, crc_words = 0, 0
    for change in changes:
        for span in change['spans']:
            if span['kind'] != 'code':
                continue
            start = change['offset'] + span['offset']
            for word, in struct.iter_unpack('<I', data[start:start + span['size']]):
                instruction = decoder.decode(word)
                need(instruction is not None, f"unsupported target adapter instruction in {change['name']}")
                code_words += 1
                crc_words += instruction.startswith('crc32')
    report.update(applied=True, profile=str(profile_path),
                  reference=profile['reference']['repository'] + '@' + profile['reference']['commit'],
                  patch_count=len(changes), adapter_code_words=sum(s['size'] // 4 for p in changes
                      for s in p['spans'] if s['kind'] == 'code'),
                  target_ISA=dict(profile=armv8.PROFILE, code_words=code_words, CRC_words=crc_words,
                                  unknown_words=0, data_spans_excluded=True),
                  data_bytes=sum(s['size'] for p in changes for s in p['spans'] if s['kind'] == 'data'),
                  patches=[dict(name=p['name'], address=hex(p['address']), bytes=len(p['after']),
                                sha256=digest(p['after'])) for p in changes],
                  source_recipe_headers_preserved=True, hardware_verified=False)
    return report


def apply(path: Path, source: Path, profile_path=PROFILE):
    if json.loads(profile_path.read_text()).get('engine') == 'legacy_sep':
        from project.analysis import legacy_sep

        return legacy_sep.apply(path, source)
    data, kernel, images = armv8.context(path)
    changes, _ = layout(data, kernel, images, profile_path)
    result = bytearray(data)
    for change in changes:
        offset, before = change['offset'], change['before']
        need(data[offset:offset + len(before)] == before,
             f"unexpected original bytes: {change['name']} at {change['address']:#x}")
        result[offset:offset + len(change['after'])] = change['after']
    report = audit(result, kernel, images, source, required=True, profile_path=profile_path)
    path.write_bytes(result)
    return report
