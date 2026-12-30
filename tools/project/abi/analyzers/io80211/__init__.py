"""IO80211Family controller, virtual interfaces and CoreCapture ABI for A7."""
from pathlib import Path

from project.abi.core import MachOFile, ProviderContext, darwin_major, require_arm64
from .core import (
    CoreNativeImports, direct_tx_status_layout, primary_scan_metric_layout, primary_tx_status_20,
    tx_code_regions, tx_status_layout_21,
)
from .power import write_power_statistics_header
from .ranging import ranging_result_definitions


def write_headers(native, bindings, directory):
    layout = ranging_result_definitions(native.ranging_result)
    if native.darwin >= 20:
        layout += f'#define N51_WLAN_EVENT_ABI "{native.darwin}"\n'
    if native.darwin == 21:
        layout += '#define N51_WLAN_NATIVE_INLINE_SCAN_RESULT 1\n'
    (directory / 'NativeWiFiCoreLayout.h').write_text(layout)
    power = native.power_statistics_layout(bindings['_n51_wifi_native_report_power_statistics13'])
    write_power_statistics_header(power, directory / 'NativeWiFiPowerStatistics.h')
    size = native.chip_statistics_bytes(bindings['_n51_wifi_native_report_chip_statistics13'])
    mapping = native.chip_statistics['21' if native.darwin == 21 else 'default']
    (directory / 'NativeWiFiChipStatistics.h').write_text(
        f'#define N51_WLAN_CHIP_STATISTICS_BYTES {size}\n'
        '#define N51_WLAN_CHIP_STATISTICS_MAP(COUNTER) \\\n    '
        + ' \\\n    '.join(f'COUNTER({target}, {source})' for source, target in mapping) + '\n')


def slot_maps(native):
    # The embedded slot numbers already include the Darwin 19 Dispatch entry.
    maps = {name: {i: i for i in range(len(native.classes[name]['slots']))}
            for name in ('IOService', 'IOEventSource', 'IOCommand', 'IOUserClient', 'OSObject')}
    controller = {i: native.controller_slot(i) for i in range(298 + 84)}
    # Calls retain the inherited trampoline. Override its destination in the table.
    maps['AppleBCMWLANCore'] = controller.copy()
    controller[111] = native.workloop_slot('IO80211Controller')
    maps['IO80211Controller'] = controller
    prefix = native.virtual_interface_prefix_slots
    count = len(native.classes['IO80211P2PInterface']['slots'])
    maps['IO80211P2PInterface'] = {i: prefix.get(i, i) if i < 193 else count + i - 193
                                   for i in range(193 + 88)}
    maps['CCLogStream'] = {i: i - (native.darwin == 21 and i >= 179) for i in range(183)}
    return maps


def resolve(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    image = ctx.image
    require_arm64(image)
    if darwin_major(image) in (22, 23):
        from .legacy import resolve_legacy
        return resolve_legacy(ctx, directory)
    native = CoreNativeImports(image, ctx.abi)
    classes, exports = native.classes, native.exports
    darwin = native.darwin
    modern = darwin >= 20
    indirect = darwin == 21
    continuous_heartbeat = modern or '_clock_calend' not in MachOFile(kernel).symbols
    controller = classes['IO80211Controller']
    vif = classes['IO80211P2PInterface']
    primary_id, virtual_id, state = native.interface_layout
    accessor = native.virtual_accessors['name']
    constants = {
        'core_parent': controller['instance_size'], 'vif_parent': vif['instance_size'],
        'N51_WLAN_CORE_BYTES': controller['instance_size'] + 8688,
        'N51_WLAN_PRIMARY_ID': primary_id,
        'N51_AppleBCMWLANIO80211VirtualInterface_BYTES': vif['instance_size'] + 144,
        'N51_AppleBCMWLANIO80211APSTAInterface_BYTES': vif['instance_size'] + 192,
        'N51_AppleBCMWLANProximityInterface_BYTES': vif['instance_size'] + 2024,
        'virtual_id': virtual_id, 'virtual_state': state,
        'virtual_name': image.word(accessor + (4 if state else 0)) >> 10 & 4095,
        'legacy_primary': indirect, 'inline_level': indirect, 'modern': modern,
        'heartbeat_cont20': darwin == 20 or (darwin == 19 and continuous_heartbeat),
        **{f'darwin{version}': version == darwin for version in (19, 20, 21)},
    }
    constants.update({'capture_' + k: v for k, v in native.capture_log_layout.items()})
    constants['capture_pipe_reporter'] = constants['capture_reporter']
    transport = native.virtual_event_transport
    if transport:
        constants['event_state'] = transport['state']
        constants['virtual_staged_debug_method'] = 8 * native.vif_debug_list[0]
        constants.update({k.lower(): v for k, v in primary_scan_metric_layout(native).items()})
        if darwin == 20 and 'primary_scan_vif_second' not in constants:
            # The legacy scan dispatcher loads two receivers. Single-VIF controllers
            # have no second field. Reserve a null pointer after the A7 private state
            # in the zero-filled OSObject allocation so the second call is skipped.
            constants['primary_scan_vif_second'] = constants['N51_WLAN_CORE_BYTES']
            constants['N51_WLAN_CORE_BYTES'] += 8
        primary = native.primary_event_transport
        constants['primary_backend_event_method'] = primary['method']
        if 'peer_event' in primary:
            constants['primary_peer_event_backend'] = primary['peer_event']['backend']
            constants['primary_peer_event_method'] = primary['peer_event']['method']
        for role, value in {**transport['fields'], **transport['direct']}.items():
            constants['event_' + role.replace(' ', '_').replace('-', '_')] = value
        if indirect:
            constants['primary_diagnostic'] = transport['direct']['controller diagnostic virtual']

    bindings = {}
    if indirect:
        getter = controller['slots'][native.controller_slot(255)]
        constants['legacy_primary_interface_offset'] = (image.word(getter) >> 10 & 4095) * 8
        tx, helpers = tx_status_layout_21(image, *tx_code_regions(image))
        bindings.update(helpers)
        network = classes['IOEthernetController']['slots']
        bindings['_n51_wifi_network_attach_interface'] = network[214]
        bindings['_n51_wifi_network_detach_interface'] = network[215]
    else:
        tx = direct_tx_status_layout(image, *tx_code_regions(image))
        if darwin == 20:
            bindings['_n51_wifi_native_primary_tx_status14'] = primary_tx_status_20(native)
    constants.update({'tx_' + k.lower(): v for k, v in tx.items()})
    constants['legacy_tx'] = tx['INFO_BYTES'] == 66
    for name, rule in native.rules.items():
        if name in bindings or 'incompatible' in rule:
            continue
        if not modern and name == '_n51_wifi_family_native_primary_association_state':
            continue
        if indirect and name == '_n51_wifi_native_tx_packet_account13':
            continue
        bindings[name] = native.reference_address(name)
    bindings['_n51_wifi_native_family_ioctl'] = controller['slots'][native.controller_slot(257)]
    log = '_n51_wifi_family_native_log_blob'
    vif_log = '_n51_wifi_family_native_vif_log_blob'
    renames = {
        **native.allocation_imports,
        '_wl_virtual_blob': vif_log if transport else log,
        '_wl_primary_blob': vif_log if indirect else log,
        '_wl_complete_association': '_n51_wifi_family_complete_association13_d19',
        '_n51_wifi_family_update_channels13': f'_n51_wifi_family_update_channels13_d{darwin}',
    }
    heartbeat_suffix = f'_cont{darwin}' if modern else ('_cont20' if continuous_heartbeat else '_cal')
    for name in ('_wl_heartbeat_check', '_wl_heartbeat_timer'):
        renames[name] = name + heartbeat_suffix
    for method in ('family_virtual_debug13', 'family_primary_roam_action12', 'primary_tx_status12', 'vif_tx_status12'):
        name = '_n51_wifi_' + method
        renames[name] = f'{name}_d{darwin}'
    if modern:
        bindings[vif_log] = transport['log_blob']
        bindings['_n51_wifi_native_primary_ranging_event'] = native.ranging_result['primary']
        bindings['_n51_wifi_native_virtual_ranging_event'] = native.ranging_result['virtual']
        bindings['_n51_wifi_family_native_complete_association'] = native.association_completion['entry']
        bindings['_n51_wifi_family_native_update_channels14'] = native.native_channel_update['entry']
        renames['_wl_complete_association'] = '_n51_wifi_family_native_complete_association'
    else:
        for interface in ('primary', 'virtual'):
            name = f'_n51_wifi_family_post_{interface}12'
            renames[name] = name + '_d19'
    write_headers(native, bindings, directory)
    bindings.update(exports)
    return {
        'constants': constants, 'slot_maps': slot_maps(native), 'bindings': bindings,
        'symbol_renames': renames, 'provider_classes': classes, 'provider_exports': exports,
        'meta_vtable_slots': classes['OSMetaClass']['slots'],
    }
