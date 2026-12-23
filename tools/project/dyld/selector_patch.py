"""Restore the HealthRecordsExtraction selector consumer after extraction.

The stock function keeps a selector page in X28/X25 across a loop. Its final
consumer writes a selector into a stack slot instead of directly into X1, so
selector_loads did not rewrite it. The preceding repaired X8 page already owns
the exact local __objc_selrefs entry. Replace only that consumer, before signing.
Evidence: local/ios15-preparation/iphone-comparison/reconstruction-n69/health-page-review.
"""
import json
import struct

from project import ROOT
from project.analysis.native_abi import adrp_target, match_instructions
from project.dyld.image import commands
from project.dyld.fixups import rebase_locations
from project.dyld.recover import layout
from project.build.releases import build_ios_major

PROFILE = ROOT / 'patches/ios/dyld-health-selector.json'
RECIPE = json.loads(PROFILE.read_text())
LIBRARY = RECIPE['image']
SELECTOR = RECIPE['selector'].encode()


def repair(raw, library, build=None):
    """Return the edits and evidence for the matching consumer instructions."""
    if library != LIBRARY or (build is not None and build_ios_major(build) != 15):
        return raw, None
    segments, sections = layout(raw)

    def file(address):
        segment = next(s for s in segments if s['vm'] <= address < s['vm'] + s['length'])
        return segment['file'] + address - segment['vm']

    # The only static entry to the consumer is this consecutive three-word block.
    # LDR X9 preserves X8. No control-flow edge enters the second/third word.
    text = next(section for section in sections if section['name'] == '__text')
    matches = match_instructions([(text['vm'], raw[text['file']:text['file'] + text['size']])], RECIPE['match'])
    if not matches:
        return raw, None
    address, = matches
    position = file(address)
    page = adrp_target(address, struct.unpack_from('<I', raw, position)[0])
    refs = []
    for section in sections:
        if section['name'] != '__objc_selrefs':
            continue
        for slot in range(section['vm'], section['vm'] + section['size'], 8):
            pointer, = struct.unpack_from('<Q', raw, file(slot))
            start = file(pointer)
            if raw[start:raw.index(0, start)] == SELECTOR:
                refs.append(slot)
    slot, = refs
    if slot & -4096 != page:
        raise ValueError('HealthRecordsExtraction selector is outside the consumer page')
    dyld = next(at for at, kind, _ in commands(raw) if kind == 0x80000022)
    offset, size = struct.unpack_from('<II', raw, dyld + 8)
    rebases = {segments[index]['vm'] + delta
               for index, delta in rebase_locations(raw[offset:offset + size])}
    if slot not in rebases:
        raise ValueError('HealthRecordsExtraction selector slot is absent from the rebase stream')
    displacement = slot - page
    base, result = RECIPE['page_register'], RECIPE['result_register']
    replacement = struct.pack('<I', 0xf9400000 | ((displacement // 8) << 10) | (base << 5) | result)
    consumer = RECIPE['consumer_offset']
    start = position + consumer
    data = bytearray(raw)
    data[start:start + 4] = replacement
    return bytes(data), dict(site=hex(address + consumer), before=raw[start:start + 4].hex(), after=replacement.hex(),
        instruction=f'ldr x{result}, [x{base}, #{displacement:#x}]', selector=RECIPE['selector'], selref=hex(slot),
        selector_page=hex(page), signature_required=True,
        scope='One selector consumer; all other instructions, pointers and relocation streams preserved')
