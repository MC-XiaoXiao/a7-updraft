"""Relocate the n61-patcher legacy SEP/APFS compatibility profile after prelink.

Profile and RPC adapters: CelestialSayuki and n61-patcher contributors,
GPL-3.0-only. See the A7 legacy-sep.json profile.
The native patch sites and helper calls are matched in their owning kexts.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project import ROOT
from project.analysis import armv8
from project.analysis.kernel_anchors import AnchorMismatch, anchored_address, linked_regions, locate, stock_regions
from project.analysis.kernel_patch import relocate
from project.analysis.native_abi import ProviderImage

PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/legacy-sep.json'
KEYSTORE = 'com.apple.driver.AppleSEPKeyStore'
MARKER = b'A7_LEGACY_SEP_V1\0'
RECEIPT = b'A7SITES\0'.ljust(32, b'\0')


def need(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError('legacy SEP: ' + message)


def selected(source: Path, members: list[dict]) -> bool:
    profile = json.loads(PROFILE.read_text())
    if not set(profile['required_providers']) <= {member['bundle'] for member in members}:
        return False
    try:
        locate(profile['anchors'], stock_regions(ProviderImage(source)))
    except AnchorMismatch:
        return False
    return True


def layout(data: bytes, kernel, images: dict) -> tuple[list[dict], int, bytes]:
    profile = json.loads(PROFILE.read_text())
    need(set(profile['required_providers']) <= images.keys(), 'required SEP/APFS providers are missing')
    anchors = locate(profile['anchors'], linked_regions(data, kernel, images))
    # The prelinker page-aligns each Kext. Use only the unclaimed executable
    # gap immediately after KeyStore, never bytes owned by another Kext.
    segment = next(s for s in images[KEYSTORE].segments if s['name'] == '__TEXT_EXEC')
    cave = armv8.align(segment['vm'] + segment['vmsize'], 16)
    envelope = next(s for s in kernel.segments if s['name'] == '__PLK_TEXT_EXEC')
    boundary = min([s['vm'] for image in images.values() for s in image.segments
                    if s['vmsize'] and s['vm'] >= cave]
                   + [envelope['vm'] + envelope['size']])
    adapter = profile['adapter']
    body = bytes.fromhex(adapter['after'])
    tag = MARKER + RECEIPT
    need(cave + len(body) + len(tag) <= boundary and kernel.executable(cave),
         'no unclaimed executable padding for RPC adapters')
    addresses = {patch['name']: anchored_address(anchors, patch['location']) for patch in profile['patches']}
    addresses['adapter'] = cave

    def resolve(reference):
        if 'anchor' in reference:
            return anchored_address(anchors, reference)
        return addresses[reference['patch']] + reference.get('offset', 0)

    body, _ = relocate(body, cave, adapter['references'], resolve)
    changes = []
    for patch in profile['patches']:
        address = addresses[patch['name']]
        before, after = bytes.fromhex(patch['before']), bytes.fromhex(patch['after'])
        before, _ = relocate(before, address, patch['before_references'], resolve)
        after, _ = relocate(after, address, patch['references'], resolve)
        changes.append(dict(owner=patch['owner'].partition('/')[0], address=address,
                            offset=kernel.offset(address, len(before)),
                            before=before, after=after))
    return changes, cave, body + tag


def audit(data: bytes, kernel, images: dict, source: Path | None = None, *, required=False) -> dict:
    if MARKER not in data:
        need(not required, 'compatibility adapters are missing')
        return {'applied': False}
    profile = json.loads(PROFILE.read_text())
    if source is not None:
        locate(profile['anchors'], stock_regions(ProviderImage(source)))
    changes, cave, body = layout(data, kernel, images)
    need(data.count(MARKER) == 1, 'duplicate compatibility marker')
    offset = kernel.offset(cave, len(body))
    # Earlier receipts stored profile metadata in the padding after the marker.
    length = len(body) - len(RECEIPT)
    need(data[offset:offset + length] == body[:length], 'RPC adapters differ from regenerated code')
    for patch in changes:
        off = patch['offset']
        need(data[off:off + len(patch['after'])] == patch['after'],
             f"patch mismatch at {patch['address']:#x}")
    decoder = armv8.Decoder()
    code = body[:-len(MARKER) - len(RECEIPT)]
    need(all(decoder.decode(word[0]) for word in struct.iter_unpack('<I', code)),
         'RPC adapters contain unsupported instructions')
    return dict(applied=True, profile_sha256=hashlib.sha256(PROFILE.read_bytes()).hexdigest(),
                reference=profile['source_repository'] + '@' + profile['source_commit'],
                patch_count=len(changes), adapter_address=hex(cave), adapter_bytes=len(code),
                providers=sorted(profile['required_providers']), hardware_verified=False)


def apply(path: Path, source: Path) -> dict:
    profile = json.loads(PROFILE.read_text())
    locate(profile['anchors'], stock_regions(ProviderImage(source)))
    data, kernel, images = armv8.context(path)
    need(MARKER not in data, 'image is already patched; audit instead')
    changes, cave, body = layout(data, kernel, images)
    result = bytearray(data)
    offset = kernel.offset(cave, len(body))
    need(not any(data[offset:offset + len(body)]), 'adapter padding is not zero')
    for patch in changes:
        off = patch['offset']
        need(data[off:off + len(patch['before'])] == patch['before'],
             f"unexpected original bytes at {patch['address']:#x}")
        result[off:off + len(patch['after'])] = patch['after']
    result[offset:offset + len(body)] = body
    report = audit(result, kernel, images, required=True)
    path.write_bytes(result)
    return report
