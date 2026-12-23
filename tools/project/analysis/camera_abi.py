"""Bind VXE380's private IOSurface fence completion in the selected iOS cache."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project import ROOT
from project.analysis.native_abi import ProviderImage, branch_target, inspect_classes, match_instructions
from project.analysis.pmgr_abi import resolve


def surface_calls(provider: ProviderImage) -> dict[str, str]:
    # AVEH7's H264 surface buffer calls these methods directly on 18H17.
    # Resolve its B/BL through the selected client's import stub into IOSurface.
    recipe = json.loads((ROOT / 'drivers/camera/abi/18H17/ave-surface-calls.json').read_text())
    start, size = provider.section(recipe['client'], b'__TEXT_EXEC', b'__text')
    client = [(start, provider.read(start, size))]
    start, size = provider.section(recipe['provider'], b'__TEXT_EXEC', b'__text')
    symbols = {}
    for name, method in recipe['methods'].items():
        sites = match_instructions(client, method['callsite'])
        targets = set()
        for site in sites:
            branch = site + 4 * method['branch_instruction']
            targets.add(resolve(provider, branch_target(branch, provider.word(branch))))
        if len(targets) != 1 or not start <= (target := targets.pop()) < start + size:
            raise ValueError(f'AVE surface call {name} does not resolve to a unique IOSurface method')
        symbols['_n51_vxe_surface_' + name] = hex(target)
    return symbols


def vxe_bindings(image: Path, kernel: Path, directory: Path) -> dict:
    provider = ProviderImage(image)
    abi = inspect_classes(image, kernel, directory)
    classes = {entry['name']: entry for entry in abi['classes']}
    # IOReturn completeFence(fence, status): obtain the surface, store status,
    # signal it, then return the original success or no-surface error.
    regions = [(pc, provider.read(pc, size)) for pc, size in provider.regions('com.apple.iokit.IOSurface')[0]]
    # Both frame placements keep the status store and signal BL at +20/+28.
    candidates = match_instructions(regions,
        'a9bf7bfd 910003fd aa0003e8 f9400800 b40000c0 b9000101/ffc003ff aa0803e1 '
        '94000000/fc000000 52800000 14000003 52805780 72bc0000 a8c17bfd d65f03c0')
    candidates += match_instructions(regions,
        'aa0003e8 f9400800 b4000120 a9bf7bfd 910003fd b9000101/ffc003ff aa0803e1 '
        '94000000/fc000000 52800000 a8c17bfd d65f03c0 52805780 72bc0000 d65f03c0')
    if len(candidates) != 1:
        raise ValueError(f'VXE380 fence-completion body differs: {candidates}')
    complete = candidates[0]
    signal = branch_target(complete + 28, provider.word(complete + 28))
    # The completion status and signal state are adjacent UInt32 fields.
    status_offset = ((provider.word(complete + 20) >> 10) & 4095) * 4
    signal_prefix = struct.unpack('<9I', provider.read(signal, 36))
    if (signal_prefix[:7] != (0xa9bd57f6, 0xa9014ff4, 0xa9027bfd,
                              0x910083fd, 0xaa0103f3, 0xaa0003f4, 0xf9404000)
            or signal_prefix[8] & 0xffc003e0 != 0xb9400260
            or ((signal_prefix[8] >> 10) & 4095) * 4 != status_offset + 4):
        raise ValueError('VXE380 fence signal argument/field ABI differs')
    directory.mkdir(parents=True, exist_ok=True)
    symbols = {'_n51_vxe_complete_fence': hex(complete)}
    root = classes['IOSurfaceRoot']
    direct = root['vtable_slots'] == classes['IOService']['vtable_slots']
    if direct:
        symbols.update(surface_calls(provider))
    (directory / 'VXESurfaceLayout.h').write_text(
        f'#pragma once\n#define VXE_DIRECT_SURFACE_CALLS {int(direct)}\n'
        f'#define VXE_HAS_KERN_OS_MALLOC {int("_kern_os_malloc" in abi["symbols"])}\n')
    (directory / 'camera-symbols.txt').write_text(''.join(
        f'{address},{name}\n' for name, address in symbols.items()))
    record = {'provider': str(image.resolve()),
              'provider_sha256': hashlib.sha256(provider.data).hexdigest(),
              'symbol_bindings': symbols,
              'complete_fence_signature': 'IOReturn(OSObject *fence, IOReturn status)',
              'fence_status_offset': status_offset,
              'signal_target': hex(signal),
              'evidence': 'Unique IOSurface instruction shape and reviewed surface/fence field ABI',
              'classes': {name: {'super': classes[name]['super'],
                                 'virtual_count': classes[name]['vtable_slots'],
                                 'instance_size': classes[name]['instance_size']}
                          for name in ('IOService', 'IOUserClient', 'AppleAVEDriver', 'AppleAVEUserClient',
                                       'IOSurface', 'IOSurfaceRoot')},
              'runtime_verified': False}
    (directory / 'camera-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
