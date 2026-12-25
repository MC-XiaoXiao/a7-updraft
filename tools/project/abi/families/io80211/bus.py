"""Target kernelcache bindings for the AppleBCMWLAN HSIC bus and USB shim."""
from __future__ import annotations

import hashlib
from pathlib import Path
import struct

from project import ROOT
from project.abi.core import ProviderContext, darwin_major, require_arm64
from project.abi.rules import RuleSolver
from .core import CoreNativeImports, member_function_symbol


RULES = ROOT / 'abi/families/io80211_bus.json'


def resolve(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    image = ctx.image
    require_arm64(image)
    ios15 = darwin_major(image) == 21
    abi = ctx.abi
    classes = ctx.classes
    exports = ctx.exports
    native = CoreNativeImports(image, abi)
    state, policy = native.capture_log_policy or (0, 0x138)
    member = member_function_symbol(exports)
    renames = {
        'N51_SHIM_MEMBER_FUNCTION': member,
        'N51_HSIC_MEMBER_FUNCTION': member,
        'N51_HSIC_ALLOC': '__Znam' if ios15 else '_kern_os_malloc',
        'N51_HSIC_FREE': '__ZdaPv' if ios15 else '_kern_os_free',
    }
    bindings = RuleSolver(image, abi).resolve_file(RULES)
    bindings.update({name: exports[name] for name in renames.values()})

    service = classes['IOService']['slots']
    meta = list(struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112)))
    inherited = set(service + meta)
    bindings.update({name: addr for name, addr in exports.items() if addr in inherited})

    return {
        'provider': str(source.resolve()),
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'constants': {
            'capture_stream_state': state,
            'capture_log_policy': policy,
            'shim_pipe_base': 8 * len(classes['IOUSBHostIOSource']['slots']),
            'hsic_capture_pipes_method': 8 * native.controller_slot(277),
        },
        'slot_maps': {'IOService': {i: i + (i >= 12) for i in range(167)}},
        'symbol_renames': renames,
        'bindings': bindings,
        'provider_classes': classes,
        'provider_exports': exports,
        'meta_vtable_slots': meta,
    }
