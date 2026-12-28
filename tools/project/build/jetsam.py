"""Merge target iOS Jetsam policy updates onto a 1 GB A7 board baseline."""
from __future__ import annotations

from copy import deepcopy

MEMORY_LIMIT_KEYS = (
    'ActiveSoftMemoryLimit',
    'ActiveHardMemoryLimit',
    'InactiveSoftMemoryLimit',
    'InactiveHardMemoryLimit',
)

GLOBAL_POLICY_KEYS = (
    'EnergyEfficiencyMode',
    'LogicalWritesLimit',
    'SoftPortLimit',
    'HardPortLimit',
    'ThreadLimit',
    'EnablePressuredExit',
    'EnableTransactions',
    'EnableIdleHysteresis',
    'JetsamPriority',
)

ENTRY_POLICY_KEYS = (
    'SoftPortLimit',
    'HardPortLimit',
    'ThreadLimit',
    'AlwaysSIGTERMOnShutdown',
    'EnablePressuredExit',
    'EnableTransactions',
    'EnableIdleHysteresis',
)


def scale_1gb_limit(value: int) -> int:
    """Scale a 2 GB reference memory limit (MiB) onto a 1 GB A7 budget."""
    if value <= 32:
        return value
    if value <= 100:
        return 32 + round((value - 32) * 0.55)
    if value <= 400:
        return 70 + round((value - 100) * 0.45)
    return min(240, 205 + round((value - 400) * 0.15))


def _scale_new_entry(entry: dict) -> dict:
    scaled = deepcopy(entry)
    for key in MEMORY_LIMIT_KEYS:
        value = scaled.get(key)
        if isinstance(value, int) and value > 0:
            scaled[key] = scale_1gb_limit(value)
    active = [scaled[k] for k in ('ActiveSoftMemoryLimit', 'ActiveHardMemoryLimit')
              if isinstance(scaled.get(k), int) and scaled[k] > 0]
    if active:
        cap = max(active)
        for key in ('InactiveSoftMemoryLimit', 'InactiveHardMemoryLimit'):
            value = scaled.get(key)
            if isinstance(value, int) and value > cap:
                scaled[key] = cap
    return scaled


def _merge_shared_entry(base: dict, ref: dict) -> None:
    if 'EnergyEfficiencyMode' in ref:
        base['EnergyEfficiencyMode'] = ref['EnergyEfficiencyMode']
    if 'JetsamPriority' in ref:
        base['JetsamPriority'] = ref['JetsamPriority']
    for key in ENTRY_POLICY_KEYS:
        if key in ref and key not in base:
            base[key] = deepcopy(ref[key])

    # iOS 14/15 replaces SpringBoard's finite InactiveHardMemoryLimit with -1
    # paired with InactiveSoftMemoryLimit. Preserve the 1 GB active ceiling and
    # keep the reference inactive-to-active ratio so caches still purge early.
    if (ref.get('InactiveHardMemoryLimit') == -1
            and ref.get('ActiveHardMemoryLimit') != -1
            and 'InactiveSoftMemoryLimit' in ref
            and isinstance(base.get('InactiveHardMemoryLimit'), int)
            and base['InactiveHardMemoryLimit'] > 0):
        base['InactiveHardMemoryLimit'] = -1
        ref_inactive = ref['InactiveSoftMemoryLimit']
        base_active = base.get('ActiveSoftMemoryLimit')
        ref_active = ref.get('ActiveSoftMemoryLimit')
        if (isinstance(ref_inactive, int) and ref_inactive > 0
                and isinstance(base_active, int) and base_active > 0
                and isinstance(ref_active, int) and ref_active > 0):
            base['InactiveSoftMemoryLimit'] = min(
                base_active, round(base_active * ref_inactive / ref_active))
        elif isinstance(ref_inactive, int) and ref_inactive > 0:
            base['InactiveSoftMemoryLimit'] = scale_1gb_limit(ref_inactive)
        else:
            base['InactiveSoftMemoryLimit'] = ref_inactive
        return

    # Adopt newly introduced memory fields only when the reference did not lift
    # a finite 1 GB hard cap to unrestricted (-1) (e.g. AudioUnit-UI 360 -> 768).
    lifted_hard_cap = (
        (ref.get('ActiveHardMemoryLimit') == -1 and base.get('ActiveHardMemoryLimit', -1) > 0)
        or (ref.get('InactiveHardMemoryLimit') == -1 and base.get('InactiveHardMemoryLimit', -1) > 0)
    )
    if not lifted_hard_cap:
        for key in MEMORY_LIMIT_KEYS:
            if key in ref and key not in base:
                value = ref[key]
                base[key] = scale_1gb_limit(value) if isinstance(value, int) and value > 0 else value


def merge(base: dict, reference: dict) -> dict:
    """Merge target iOS 13/14/15 Jetsam policies into an A7 1 GB baseline plist."""
    document = deepcopy(base)
    base_v4 = document['Version4']
    ref_v4 = reference['Version4']

    ref_sys_global = ref_v4.get('System', {}).get('Override', {}).get('Global', {})
    if 'DarkBootSystemUIHardLimit' in ref_sys_global:
        sys_global = base_v4.setdefault('System', {}).setdefault('Override', {}).setdefault('Global', {})
        sys_global['DarkBootSystemUIHardLimit'] = ref_sys_global['DarkBootSystemUIHardLimit']

    for section, ref_sec in ref_v4.items():
        if section in ('PListDevice', 'System') or not isinstance(ref_sec, dict):
            continue
        if section not in base_v4:
            created = {}
            if 'Default' in ref_sec:
                created['Default'] = deepcopy(ref_sec['Default'])
            if 'Override' in ref_sec:
                created['Override'] = {
                    name: deepcopy(entry) if name == 'Global' else _scale_new_entry(entry)
                    for name, entry in ref_sec['Override'].items()
                }
            base_v4[section] = created
            continue

        base_sec = base_v4[section]
        if 'Default' in ref_sec:
            base_def = base_sec.setdefault('Default', {})
            for name, entry in ref_sec['Default'].items():
                if name not in base_def:
                    base_def[name] = deepcopy(entry)

        ref_override = ref_sec.get('Override', {})
        if not ref_override:
            continue
        base_override = base_sec.setdefault('Override', {})

        ref_global = ref_override.get('Global')
        if isinstance(ref_global, dict):
            base_global = base_override.setdefault('Global', {})
            for key in GLOBAL_POLICY_KEYS:
                if key in ref_global:
                    base_global[key] = deepcopy(ref_global[key])
            if 'JetsamPriority' in base_global and 'JetsamPriority' not in ref_global:
                del base_global['JetsamPriority']

        for name, ref_entry in ref_override.items():
            if name == 'Global' or not isinstance(ref_entry, dict):
                continue
            if name not in base_override:
                base_override[name] = _scale_new_entry(ref_entry)
            else:
                _merge_shared_entry(base_override[name], ref_entry)

    return document
