"""Target-kernelcache ABI provider for IOSurface / AppleAVE (VXE380)."""
from __future__ import annotations

import hashlib
from pathlib import Path
import struct

from project import ROOT
from project.abi.core import (
    ProviderContext,
    branch_target,
    match_instructions,
    require_arm64,
)
from project.abi.rules import RuleSolver


RULES = ROOT / 'abi/families/iosurface.json'


def resolve(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    provider = ctx.image
    require_arm64(provider)
    abi = ctx.abi
    classes = ctx.classes
    exports = ctx.exports

    regions = [(pc, provider.read(pc, size)) for pc, size in provider.regions('com.apple.iokit.IOSurface')[0]]
    candidates = match_instructions(
        regions,
        'a9bf7bfd 910003fd aa0003e8 f9400800 b40000c0 b9000101/ffc003ff aa0803e1 '
        '94000000/fc000000 52800000 14000003 52805780 72bc0000 a8c17bfd d65f03c0',
    )
    candidates += match_instructions(
        regions,
        'aa0003e8 f9400800 b4000120 a9bf7bfd 910003fd b9000101/ffc003ff aa0803e1 '
        '94000000/fc000000 52800000 a8c17bfd d65f03c0 52805780 72bc0000 d65f03c0',
    )
    if len(candidates) != 1:
        raise ValueError(f'IOSurface completeFence body differs: {candidates}')
    complete = candidates[0]
    signal = branch_target(complete + 28, provider.word(complete + 28))
    status_offset = ((provider.word(complete + 20) >> 10) & 4095) * 4
    signal_prefix = struct.unpack('<9I', provider.read(signal, 36))
    if (
        signal_prefix[:7] != (0xa9bd57f6, 0xa9014ff4, 0xa9027bfd, 0x910083fd, 0xaa0103f3, 0xaa0003f4, 0xf9404000)
        or (signal_prefix[8] & 0xffc003e0) != 0xb9400260
        or ((signal_prefix[8] >> 10) & 4095) * 4 != status_offset + 4
    ):
        raise ValueError('IOSurface fence signal argument/field ABI differs')

    bindings = {'_n51_vxe_complete_fence': complete}
    direct = classes['IOSurfaceRoot']['vtable_slots'] == classes['IOService']['vtable_slots']
    if direct:
        bindings.update(RuleSolver(provider, abi).resolve_file(RULES))

    has_kern_os_malloc = '_kern_os_malloc' in exports
    directory.mkdir(parents=True, exist_ok=True)
    (directory / 'VXESurfaceLayout.h').write_text(
        f'#pragma once\n#define VXE_DIRECT_SURFACE_CALLS {int(direct)}\n'
        f'#define VXE_HAS_KERN_OS_MALLOC {int(has_kern_os_malloc)}\n'
    )

    return {
        'provider': str(source.resolve()),
        'provider_sha256': hashlib.sha256(provider.data).hexdigest(),
        'bindings': bindings,
        'symbol_renames': {'__abi_vxe_alloc': '_kern_os_malloc' if has_kern_os_malloc else '_n51_vxe_alloc'},
        'classes': {
            name: {
                'super': classes[name]['super'],
                'virtual_count': classes[name]['vtable_slots'],
                'instance_size': classes[name]['instance_size'],
            }
            for name in ('IOService', 'IOUserClient', 'AppleAVEDriver', 'AppleAVEUserClient', 'IOSurface', 'IOSurfaceRoot')
        },
        'provider_classes': classes,
        'provider_exports': exports,
    }
