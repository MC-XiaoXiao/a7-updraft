"""Adapt the selected native CLPC to Cyclone.

Apple Inc.'s N51 16H88 driver supplies the hardware event IDs and AMC policy.
The selected driver retains its native classes and control logic.
The two small adapters reproduce N51's normal/analysis AMC graph distinction.
"""
from __future__ import annotations

import json
from pathlib import Path
import struct

from project import ROOT
from project.analysis import armv8
from project.abi.core import ProviderImage, adrp_target, branch_target, match_instructions

PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/clpc.json'
BUNDLE = 'com.apple.driver.AppleT7000CLPC'
S8000 = 'com.apple.driver.AppleS8000CLPC'
BUNDLES = (BUNDLE, S8000)
PERSONALITY = 'com.apple.driver.AppleS5L8960XCLPC'
MARKER = b'N51_NATIVE_CLPC_V1\0'
LAYOUT_TAG = b'CLPC'
LAYOUT_FIELDS = struct.Struct('<4s7I')
ADAPTER_SIZE = 13 * 4 + len(MARKER) + LAYOUT_FIELDS.size


def need(ok: bool, message: str) -> None:
    if not ok:
        raise ValueError('N51 CLPC: ' + message)


def adrp_add(site: int, target: int, register: int) -> bytes:
    delta = ((target & ~4095) - (site & ~4095)) // 4096
    need(-(1 << 20) <= delta < (1 << 20), 'adapter ADRP out of range')
    immediate = delta & 0x1fffff
    return struct.pack('<II', 0x90000000 | ((immediate & 3) << 29) |
                       ((immediate >> 2) << 5) | register,
                       0x91000000 | ((target & 4095) << 10) | (register << 5) | register)


def segment_address(segments: dict, record: dict, length: int = 1) -> int:
    segment = segments.get(record['segment'])
    relative = record['relative']
    need(segment is not None and 0 <= relative <= segment['size'] - length,
         f"profile outside native segment {record['segment']}")
    return segment['vm'] + relative


def native_bundle(images):
    bundle, = images.keys() & BUNDLES
    return bundle


def provider_profile(bundle):
    profile = json.loads(PROFILE.read_text())
    s8000 = profile.pop('s8000')
    if bundle == S8000:
        profile['bundle'] = bundle
        profile['match'].update(s8000['match'])
        profile['event_scope'] = s8000['event_scope']
        profile['preserved'] = s8000['preserved']
        profile['events'] = s8000['events']
        profile['patches'] = s8000['patches'] + [
            record for record in profile['patches'] if record['segment'] == '__TEXT']
    return profile


def profile_for_layout(sites, bundle=BUNDLE):
    profile = provider_profile(bundle)
    events, initializers, counter, amc, gfx, skip, analysis = sites
    for segment, start in (('__DATA', events), ('__TEXT_EXEC', initializers), ('__TEXT', counter)):
        group = [record for record in profile['patches'] if record['segment'] == segment]
        for record in group:
            record['relative'] = start + record['offset']
    profile.update(amc_hook=dict(segment='__TEXT_EXEC', relative=amc, before='e00313aa'),
                   gfx_hook=dict(segment='__TEXT_EXEC', relative=gfx,
                                 counter_name=dict(segment='__TEXT', relative=counter),
                                 skip=dict(segment='__TEXT_EXEC', relative=skip)),
                   analysis_load=struct.pack('<I', analysis).hex(), sites=sites)
    return profile


def native_profile(source: Path, *, optional=False) -> dict | None:
    """Locate the native event records, dynamic initializers and AMC call boundaries."""
    image = ProviderImage(source)
    if optional and image.kexts.keys().isdisjoint(BUNDLES):
        return None
    need(not image.kexts.keys().isdisjoint(BUNDLES) and struct.unpack_from('<II', image.data, 4) == (0x0100000c, 0),
         'expected a native arm64 CLPC provider')
    bundle = native_bundle(image.kexts)
    segments = {segment[2].rstrip(b'\0').decode(): {'vm': segment[3], 'size': segment[6]}
                for segment, _ in image.kext_segments(bundle)}
    profile = provider_profile(bundle)
    match = profile['match']
    executable = segments['__TEXT_EXEC']
    code = image.read(executable['vm'], executable['size'])
    text_segment = segments['__TEXT']
    text = image.read(text_segment['vm'], text_segment['size'])
    data_segment = segments['__DATA']
    data = image.read(data_segment['vm'], data_segment['size'])

    def unique(matches, name):
        need(len(matches) == 1, f'expected one native {name} match')
        return matches[0]

    def instructions(name, start=0, end=None):
        return [pc for pattern in (match[name], *profile['alternate_match'].get(name, ()))
                for pc in match_instructions([(start, code[start:end])], pattern)]

    def reference(relative):
        page, add = struct.unpack_from('<II', code, relative)
        return adrp_target(executable['vm'] + relative, page) + (add >> 10 & 0xfff)

    counter_name = b'gfx-read\0gfx-write\0'
    counter = text.find(counter_name)
    need(counter >= 0 and text.find(counter_name, counter + 1) < 0, 'expected one native AMC counter pair')
    gfx = unique([at for at in instructions('gfx') if reference(at) == text_segment['vm'] + counter],
                 'GFX AMC call')
    skip = unique(instructions('skip', gfx, gfx + 256), 'normal AMC path')
    amc = unique(instructions('amc'), 'AMC configuration call')
    config = reference(amc) - data_segment['vm']
    need(0 <= config <= len(data) - 4 and data[config:config + 4] == b'\x04\0\0\0',
         'native AMC configuration differs')
    analysis = unique(instructions('analysis', amc, amc + 256), 'analysis-level stack load')
    if bundle == S8000:
        # S8000 populates two instruction events in slots 6/7 at runtime.
        # It has no T7000 L2 miss stores. The factory receives the bank
        # header in x1, whose second field points at 32 24-byte records.
        header = reference(unique(instructions('table'), 'event bank factory') + 4)
        events, = struct.unpack('<Q', image.read(header + 8, 8))
        initializers = unique(instructions('initializers'), 'analysis event stores')
        need(reference(initializers) == events + 6 * 24, 'analysis bank differs')
        for offset, name in ((16, 'inst-branch'), (44, 'inst-int-alu-shift')):
            need(image.read(reference(initializers + offset), len(name) + 1) == name.encode() + b'\0',
                 f'analysis event differs for {name}')
        for index, event in enumerate(profile['events']):
            value, pointer, flags = struct.unpack('<QQQ', image.read(events + index * 24, 24))
            if event is None:
                matches = (value, pointer, flags) == (0, 0, 0)
            else:
                selector, name = event
                matches = (value == selector and flags == 0x101
                           and image.read(pointer, len(name) + 1) == name.encode() + b'\0')
            need(matches, f'native event record differs at slot {index}')
        events -= data_segment['vm']
        names, = struct.unpack_from('<Q', data, config + 8)
        for pointer, name in zip(struct.unpack('<4Q', image.read(names, 32)),
                                 (b'cpu-read', b'cpu-write', b'gfx-read', b'gfx-write')):
            need(image.read(pointer, len(name) + 1) == name + b'\0', 'native AMC counters differ')
    else:
        initializers = unique(instructions('l2'), 'L2 event stores')

        first = next(record for record in profile['patches'] if record['segment'] == '__DATA')
        event_name = first['reason'].partition(': ')[2].encode() + b'\0'
        name = text.find(event_name)
        need(name >= 0, 'native event name is missing')
        event_pointer = struct.pack('<Q', text_segment['vm'] + name) + b'\x01\x01'
        hit = data.find(event_pointer)
        need(hit >= 8 and hit % 8 == 0 and data.find(event_pointer, hit + 1) < 0,
             'expected one native event table')
        events = hit - 8
    sites = (events, initializers, counter, amc + 8, gfx, skip, struct.unpack_from('<I', code, analysis)[0])
    profile = profile_for_layout(sites, bundle)
    profile['evidence'] = {'config_relative': config}

    for record in profile['patches']:
        before = bytes.fromhex(record['before'])
        at = segment_address(segments, record, len(before))
        need(image.read(at, len(before)) == before,
             f"provider bytes differ at {record['segment']}+{record['relative']:#x}")
        if record['segment'] == '__DATA':
            name = record['reason'].partition(': ')[2].encode() + b'\0'
            pointer, = struct.unpack('<Q', image.read(at + 8, 8))
            relative = pointer - text_segment['vm']
            need(0 <= relative and text[relative:relative + len(name)] == name
                 and image.read(at + 16, 2) == b'\x01\x01',
                 f"provider event record differs for {record['reason']}")
    return profile


def adapter_reservation(kernel, images):
    code = next(s for s in images[native_bundle(images)].segments if s['name'] == '__TEXT_EXEC')
    cave = armv8.align(code['vm'] + code['vmsize'], 16)
    envelope = next(s for s in kernel.segments if s['name'] == '__PLK_TEXT_EXEC')
    boundary = min([s['vm'] for im in images.values() for s in im.segments
                    if s['vmsize'] and s['vm'] >= cave]
                   + [envelope['vm'] + envelope['size']])
    if S8000 in images and cave + ADAPTER_SIZE > boundary:
        # The rebuilt executable includes page padding after its last stub.
        boundary = code['vm'] + code['size']
        cave = armv8.align(max(s['vm'] + s['size'] for s in images[S8000].sections
                              if s['segment'] == '__TEXT_EXEC'), 16)
    need(cave + ADAPTER_SIZE <= boundary and kernel.executable(cave), 'no executable padding for adapters')
    return cave, ADAPTER_SIZE


def layout(kernel, images: dict, profile: dict) -> tuple[list[dict], int, bytes]:
    segments = {s['name']: s for s in images[profile['bundle']].segments}

    def address(record: dict) -> int:
        return segment_address(segments, record)

    cave, _ = adapter_reservation(kernel, images)
    # x1 already addresses the native AMC configuration. x8-x10 are volatile
    # across the immediately following factory call; the original MOV x0,x19
    # is replayed. SP is unchanged, so the native analysis-level spill is valid.
    amc = address(profile['amc_hook'])
    body = bytearray.fromhex(profile['analysis_load'])
    body += struct.pack('<6I', 0x7100011f, 0x52800049, 0x5280008a,
                        0x1a8a0128, 0xb9000028, 0xaa1303e0)
    body += armv8.branch(cave + len(body), amc + 4)
    # Normal mode has only CPU read/write AMC counters, just as on N51.
    # Analysis mode additionally creates the renamed ANS metrics. Replay both
    # overwritten address-materialization instructions with their new PC.
    gfx = address(profile['gfx_hook'])
    gfx_cave = cave + len(body)
    body += bytes.fromhex(profile['analysis_load'])
    skip = address(profile['gfx_hook']['skip'])
    delta = skip - (cave + len(body))
    need(delta % 4 == 0 and -(1 << 20) <= delta < (1 << 20), 'adapter CBZ out of range')
    body += struct.pack('<I', 0x34000008 | (((delta // 4) & 0x7ffff) << 5))
    body += adrp_add(cave + len(body), address(profile['gfx_hook']['counter_name']), 1)
    body += armv8.branch(cave + len(body), gfx + 8)
    body += MARKER + LAYOUT_FIELDS.pack(LAYOUT_TAG, *profile['sites'])
    changes = []
    for record in profile['patches']:
        at = address(record)
        changes.append(dict(address=at, offset=kernel.offset(at, len(bytes.fromhex(record['before']))),
                            before=bytes.fromhex(record['before']), after=bytes.fromhex(record['after'])))
    for record, at, target in ((profile['amc_hook'], amc, cave),
                               (profile['gfx_hook'], gfx, gfx_cave)):
        before = (adrp_add(at, address(record['counter_name']), 1)[:4] if record is profile['gfx_hook']
                  else bytes.fromhex(record['before']))
        changes.append(dict(address=at, offset=kernel.offset(at, 4),
                            before=before, after=armv8.branch(at, target)))
    return changes, cave, bytes(body)


def previous_layout(data, kernel, images):
    """Recover the hook sites from the branches in an existing adapter."""
    profile = json.loads(PROFILE.read_text())
    segments = {s['name']: s for s in images[BUNDLE].segments}
    cave, _ = adapter_reservation(kernel, images)
    offset = kernel.offset(cave, 13 * 4)
    words = struct.unpack_from('<13I', data, offset)
    executable = segments['__TEXT_EXEC']['vm']
    amc = branch_target(cave + 28, words[7]) - 4 - executable
    gfx = branch_target(cave + 48, words[12]) - 8 - executable
    displacement = words[9] >> 5 & 0x7ffff
    skip = cave + 36 + 4 * ((displacement ^ 0x40000) - 0x40000) - executable
    counter = adrp_target(cave + 40, words[10]) + (words[11] >> 10 & 0xfff) - segments['__TEXT']['vm']

    def native(segment):
        start = kernel.offset(segments[segment]['vm'], segments[segment]['size'])
        return data[start:start + segments[segment]['size']]

    text = native('__TEXT')
    first = next(record for record in profile['patches'] if record['segment'] == '__DATA')
    name = first['reason'].partition(': ')[2].encode() + b'\0'
    name_at = text.index(name)
    pointer = struct.pack('<Q', segments['__TEXT']['vm'] + name_at) + b'\x01\x01'
    events = native('__DATA').index(pointer) - 8
    fingerprint = profile['match']['l2'].split()
    for record in profile['patches']:
        if record['segment'] == '__TEXT_EXEC':
            word, = struct.unpack('<I', bytes.fromhex(record['after']))
            fingerprint[record['offset'] // 4] = f'{word:08x}'
    l2, = match_instructions([(0, native('__TEXT_EXEC'))], ' '.join(fingerprint))
    return profile_for_layout((events, l2, counter, amc, gfx, skip, words[0]))


def audit(data: bytes, kernel, images: dict, source: Path | None = None, *, required=False, profile=None) -> dict:
    if MARKER not in data:
        need(not required, 'hardware adaptation is missing')
        return {'applied': False}
    need(not images.keys().isdisjoint(BUNDLES), 'native driver is missing')
    need(data.count(MARKER) == 1, 'duplicate adaptation marker')
    tag_at = data.index(MARKER) + len(MARKER)
    kind, *values = LAYOUT_FIELDS.unpack_from(data, tag_at)
    if profile is None and source is not None:
        profile = native_profile(source, optional=kind == LAYOUT_TAG)
    if profile is None and kind == LAYOUT_TAG:
        profile = profile_for_layout(values, native_bundle(images))
    if profile is None:
        profile = previous_layout(data, kernel, images)
    changes, cave, body = layout(kernel, images, profile)
    length = len(body) if kind == LAYOUT_TAG else len(body) - LAYOUT_FIELDS.size
    offset = kernel.offset(cave, length)
    need(data[offset:offset + length] == body[:length], 'adapter bytes differ')
    for change in changes:
        off, after = change['offset'], change['after']
        need(data[off:off + len(after)] == after, f"patch differs at {change['address']:#x}")
    report = dict(applied=True, bundle=profile['bundle'], profile=str(PROFILE),
                  patch_count=len(changes), adapter_address=hex(cave),
                  adapter_bytes=len(body) - len(MARKER) - LAYOUT_FIELDS.size,
                  reference=profile['reference'], native_abi_retained=True, hardware_verified=False)
    if profile['bundle'] == S8000:
        report['event_scope'] = profile['event_scope']
    return report
