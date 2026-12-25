"""Registry and aggregator for Family-level target kernelcache ABI providers."""
from __future__ import annotations

from importlib import import_module
from pathlib import Path

from project.abi.core import ProviderContext


FAMILIES: dict[str, str] = {
    'apple.baseband': 'project.abi.families.baseband',
    'apple.ioaccel': 'project.abi.families.ioaccel',
    'apple.usb_debug': 'project.abi.families.usb_debug',
    'apple.display_transport': 'project.abi.families.display:display_transport',
    'apple.mobile_graphics': 'project.abi.families.display:mobile_graphics',
    'apple.dptx': 'project.abi.families.display:dptx',
    'apple.pmgr': 'project.abi.families.power:pmgr',
    'apple.soc_tuner': 'project.abi.families.power:soc_tuner',
    'apple.d2045_pmu': 'project.abi.families.power:d2045_pmu',
    'apple.d2089_pmu': 'project.abi.families.power:d2089_pmu',
    'apple.embedded_audio': 'project.abi.families.embedded_audio',
    'apple.io80211': 'project.abi.families.io80211',
    'apple.io80211_bus': 'project.abi.families.io80211.bus',
    'apple.usb_host': 'project.abi.families.usb_host',
    'apple.iosurface': 'project.abi.families.iosurface',
}


def resolve_families(names: list[str], source: Path, kernel: Path, directory: Path, *, cache=None) -> dict:
    """Resolve one or more Family ABI providers and merge their outputs."""
    if cache is None:
        cache = {}
    merged = {
        'constants': {},
        'slot_maps': {},
        'bindings': {},
        'symbol_renames': {},
        'classes': {},
        'generated_sources': {},
        'provider_classes': {},
        'provider_exports': {},
        'meta_vtable_slots': [],
    }
    provider = (source, kernel)
    for name in dict.fromkeys(names):
        if name not in FAMILIES:
            raise ValueError(f'unknown ABI family: {name!r}')
        if provider not in cache:
            cache[provider] = ProviderContext.load(source, kernel, directory)
        key = (source, kernel, directory, name)
        if key not in cache:
            module, _, method = FAMILIES[name].partition(':')
            resolve = getattr(import_module(module), method or 'resolve')
            cache[key] = resolve(source, kernel, directory, ctx=cache[provider])
        part = cache[key]
        for key in ('constants', 'slot_maps', 'bindings', 'symbol_renames', 'classes', 'generated_sources'):
            merged[key].update(part.get(key, {}))
        if part.get('native_symbol_prefix'):
            merged['native_symbol_prefix'] = part['native_symbol_prefix']
        if part.get('provider_classes'):
            merged['provider_classes'] = part['provider_classes']
        if part.get('provider_exports'):
            merged['provider_exports'] = part['provider_exports']
        if part.get('meta_vtable_slots'):
            merged['meta_vtable_slots'] = part['meta_vtable_slots']
    return merged
