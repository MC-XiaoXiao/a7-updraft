"""Inspect board Wi-Fi donors and verify the recovered HSIC USB device offline."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import struct

from project import ROOT
from project.abi.families import resolve_families
from project.abi.families.io80211 import slot_maps
from project.abi.relink import _emit_vtables, _extract_and_strip_spec
from project.abi.core import inspect_classes, MachOFile, relocated_native, relocated_symbol, ProviderImage
from project.analysis.kernelcache import architecture_property, inspect, matching_personalities
from project.abi.families.io80211.core import CoreNativeImports
from project.build import context
from project.build.context import board_profile
from project.build.ios13 import parse
from project.build.ipsw import mother_kernelcache

KERNEL = ROOT / 'build/apple/s5l8960x/output/mach.development.s5l8960x.unstripped'
DIRECTORY = ROOT / 'build/apple/s5l8960x/wifi'
MISSING = tuple('com.apple.driver.' + n for n in (
    'AppleBCMWLANCoreLegacy', 'AppleBCMWLANBusInterfaceHSIC',
    'AppleBCMWLANBusInterfaceHSICShim', 'AppleBCMWLANHSICDevice'))
HOST = tuple('com.apple.driver.' + n for n in (
    'AppleEmbeddedUSB', 'usb.AppleUSBHostT7000', 'AppleS5L8960XUSB',
    'usb.AppleUSBEHCI', 'AppleUSBHSIC'))


def survey(source: Path, original: Path | None, kernel: Path, tree: Path, directory: Path,
           board: str = context.DEFAULT_BOARD) -> dict:
    directory.mkdir(parents=True, exist_ok=True)
    abi = inspect_classes(source, kernel, directory / 'generated')
    classes = {c['name']: c for c in abi['classes']}
    metadata, entries = inspect(source)
    original = original or ROOT / board_profile(board)['matching_reference']
    original_sha, reference = matching_personalities(original)
    native = {k['CFBundleIdentifier']: k for k in entries}
    dt, _ = parse(tree.read_bytes())
    usb = dt.child('arm-io').child('usb-complex')
    controller = usb.child('usb-ehci1')
    wlan = controller.child('wlan')
    hosts = {}
    for identifier in HOST:
        entry = native[identifier]
        hosts[identifier] = {
            'version': entry['CFBundleVersion'],
            'personalities': architecture_property(entry, 'IOKitPersonalities', default={}),
        }
    needed_classes = ('AppleS5L8960XUSBEHCI', 'AppleS5L8960XUSBHSICPort', 'AppleUSBHSICDevice',
                      'AppleUSBHostCompositeDevice', 'IOUSBHostDevice', 'IOUSBHostInterface',
                      'IOUSBHostPipe', 'IO80211Controller', 'IO80211Interface',
                      'IO80211P2PInterface', 'AppleBCMWLANCore', 'AppleBCMWLANBusInterface')
    shim = reference['com.apple.driver.AppleBCMWLANBusInterfaceHSICShim']['43342']
    products = shim['HSICProductInfo']
    module = wlan.properties['module-instance'].rstrip(b'\0').decode()
    file_maps = [product['FilesDB'] for product in products.values()]
    firmware = sorted({p for files in file_maps for p in files.get(module, files['default']).values()})
    parent = classes['IO80211Controller']
    record = {
        'status': 'reference-and-provider-inventory', 'hardware_verified': False,
        'reference': {'path': str(original.resolve()), 'sha256': original_sha},
        'native': {'path': str(source.resolve()), 'sha256': metadata['sha256']},
        'device_tree': {'sha256': hashlib.sha256(tree.read_bytes()).hexdigest(),
                        'node': '/arm-io/usb-complex/usb-ehci1/wlan',
                        'module_instance': module,
                        'host_compatible': controller.properties['compatible'].rstrip(b'\0').decode(),
                        'port': struct.unpack('<I', wlan.properties['port'])[0],
                        'functions': {n: v.hex() for n, v in wlan.properties.items() if n.startswith('function-')}},
        'native_host_providers': hosts,
        'native_classes': {n: {'super': classes[n]['super'],
                               'instance_size': classes[n]['instance_size'],
                               'virtual_count': len(classes[n]['slots'])} for n in needed_classes},
        'wlan_bundles': {n: {'present_in_reference': n in reference, 'present_in_native': n in native}
                         for n in MISSING},
        'original_matching': {n: reference[n] for n in MISSING},
        'native_wlan_matching': {n: architecture_property(k, 'IOKitPersonalities', default={})
                                 for n, k in native.items() if 'WLAN' in n},
        'firmware': {'usb_vendor': shim['idVendor'], 'usb_product': shim['idProduct'],
                     'paths': ['/usr/share/firmware/wifi/' + p for p in firmware]},
        'decision': {
            'usb_host': 'Reuse the selected EHCI/HSIC/PHY implementations with the supplied DeviceTree',
            'wlan': f'{sum(n in native for n in MISSING)} of the four Legacy WLAN bundles present in the selected provider',
            'core_abi': (f"Original IO80211Controller is 944 bytes / 288 slots. Selected native parent is "
                         f"{parent['instance_size']} bytes / {len(parent['slots'])} slots"),
            'collection': 'wireless',
            'runtime_unverified': ['HSIC enumeration and firmware-loader exchange',
                                   f'scan, association and traffic on the {module} radio'],
        },
    }
    (directory / 'wifi-analysis.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def _driver_spec(driver: Path) -> dict:
    units = json.loads((driver / 'Build.json').read_text())['source_units']
    binary = next(unit['binary'] for unit in units if isinstance(unit, dict) and 'binary' in unit)
    return _extract_and_strip_spec((driver / binary).read_bytes())[1]


def verify_device(directory: Path, source: Path, kernel: Path, board: str = context.DEFAULT_BOARD,
                  original: Path | None = None) -> dict:
    manifest = json.loads((directory / 'platform-manifest.json').read_text())
    candidate = directory / (Path(manifest['image']).name if 'image' in manifest else manifest['driver_plan']['output'])
    packed, donor = ProviderImage(candidate), ProviderImage(source)
    local = MachOFile(kernel)
    rebuilt = MachOFile(directory / 'AppleBCMWLANHSICDevice.kext/AppleBCMWLANHSICDevice')
    usb_abi = resolve_families(['apple.usb_host'], source, kernel, directory / 'generated')
    driver = ROOT / 'drivers/wifi/AppleBCMWLANHSICDevice'
    spec = _driver_spec(driver)
    layout, = spec['vtables']
    names = {a: n for n, a in usb_abi['provider_exports'].items()}
    parent = usb_abi['provider_classes'][layout['parent']]
    smap = usb_abi['slot_maps'][layout['parent']]
    old_parent_count = layout['old_parent_slots']
    new_parent_count = len(parent['slots'])
    identifier = 'com.apple.driver.AppleBCMWLANHSICDevice'

    def pointer(address):
        name = names.get(address)
        return local.symbols[name] if name in local.symbols else relocated_native(donor, packed, address)

    meta = _emit_vtables([{**layout, 'meta_only': True}], usb_abi, {})
    meta_entries = meta.splitlines()[-len(usb_abi['meta_vtable_slots']):]
    meta_overrides = {meta_entries.index(f'.quad {symbol}'): symbol
                      for symbol in layout['meta_overrides'].values()}
    counts = []
    for label, slots, overrides, is_meta in (
        (layout['vtable'], parent['slots'], layout['overrides'], False),
        (layout['meta_vtable'], usb_abi['meta_vtable_slots'], meta_overrides, True)):
        expected = [pointer(a) for a in slots]
        for index, symbol in overrides.items():
            i = int(index)
            if not is_meta:
                i = smap[i] if i < old_parent_count else new_parent_count + i - old_parent_count
            while len(expected) <= i:
                expected.append(0)
            expected[i] = relocated_symbol(packed, rebuilt, identifier, symbol)
        table = relocated_symbol(packed, rebuilt, identifier, label) + 16
        assert list(struct.unpack('<' + 'Q' * len(expected), packed.read(table, len(expected) * 8))) == expected
        counts.append(len(expected))
    assert packed.kexts[identifier]['IOKitPersonalities'] == original_device_personality(board, original)
    record = {'status': 'offline-verified-device-component', 'hardware_verified': False,
              'kernelcache': str(candidate.resolve()), 'sha256': hashlib.sha256(packed.data).hexdigest(),
              'instance_virtual_entries': counts[0], 'meta_virtual_entries': counts[1],
              'scope': 'HSIC USB device virtual tables and board matching personality'}
    (directory / 'wifi-device-verification.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def original_device_personality(board, original) -> dict:
    _, entries = matching_personalities(original or ROOT / board_profile(board)['matching_reference'])
    return entries['com.apple.driver.AppleBCMWLANHSICDevice']


def verify_wireless(directory: Path, source: Path, kernel: Path, candidate: Path) -> dict:
    """Read the linked Core table and wireless matching dictionaries from the output cache."""
    packed, native = ProviderImage(candidate), ProviderImage(source)
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    identifier = 'com.apple.driver.AppleBCMWLANCoreLegacy'
    core = MachOFile(directory / 'AppleBCMWLANCoreLegacy.kext/AppleBCMWLANCoreLegacy')
    spec = _driver_spec(driver)
    layout, = (t for t in spec['vtables'] if t['class'] == 'AppleBCMWLANCore')
    abi = inspect_classes(source, kernel, directory / 'generated')
    selected = CoreNativeImports(native, abi)

    def table(address, length):
        return list(struct.unpack(f'<{length}Q', packed.read(address + 16, length * 8)))

    def core_symbol(name):
        return relocated_symbol(packed, core, identifier, name)

    parent = relocated_native(native, packed, abi['symbols']['__ZTV17IO80211Controller'])
    expected = table(parent, len(selected.classes['IO80211Controller']['slots']))
    slots = slot_maps(selected)[layout['parent']]
    overrides = dict(layout['overrides'])
    if selected.darwin == 21:
        overrides.update(layout['conditional_overrides']['legacy_primary'])
    for old, symbol in overrides.items():
        slot = slots[int(old)]
        if slot == len(expected):
            expected.append(core_symbol(symbol))
        else:
            expected[slot] = core_symbol(symbol)
    assert expected == table(core_symbol(layout['vtable']), len(expected))
    meta = table(MachOFile(kernel).symbols['__ZTV11OSMetaClass'], 14)
    for slot, symbol in layout['meta_overrides'].items():
        meta[int(slot)] = core_symbol(symbol)
    assert meta == table(core_symbol(layout['meta_vtable']), len(meta))

    text, tables = core_symbol('_wl_text'), core_symbol('_wl_switch')
    records = spec['switches']
    for offset, targets in records.items():
        base = tables + int(offset)
        deltas = struct.unpack(f'<{len(targets)}i', packed.read(base, 4 * len(targets)))
        assert [base + delta for delta in deltas] == [text + t for t in targets], offset
    switches = {driver.name: {'tables': len(records), 'targets': sum(map(len, records.values()))}}

    bt = json.loads((ROOT / 'drivers/bluetooth/NativeBundles.json').read_text())
    for bundle in MISSING:
        name = bundle.rsplit('.', 1)[1]
        info = plistlib.loads((ROOT / 'drivers/wifi' / name / 'Info.plist').read_bytes())
        assert architecture_property(packed.kexts[bundle], 'IOKitPersonalities') == info['IOKitPersonalities']
    bt_bundles = bt['kernel_provider']['native_bundles']
    for bundle in bt_bundles:
        for field in ('CFBundleVersion', 'IOKitPersonalities', 'OSBundleLibraries'):
            assert architecture_property(packed.kexts[bundle], field) == architecture_property(native.kexts[bundle], field)
    return {'core_vtable_slots': len(expected), 'core_metaclass_slots': len(meta),
            'linked_switches': switches,
            'wlan_personalities': list(MISSING), 'bluetooth_bundles': bt_bundles,
            'hardware_verified': False}


def main(argv=None):
    from project.build.wifi import package_system, stage_firmware, stage_userspace

    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--board', default=context.DEFAULT_BOARD)
    p.add_argument('--source', type=Path)
    p.add_argument('--original', type=Path)
    p.add_argument('--kernel', type=Path, default=context.BUILD / 'output' / (context.KERNEL_FILE + '.unstripped'))
    p.add_argument('--device-tree', type=Path)
    p.add_argument('--output-directory', type=Path, default=context.BUILD / 'wifi')
    p.add_argument('--system-resources', type=Path)
    p.add_argument('--legacy-userspace', type=Path, help='extracted N51 16H88 filesystem files')
    p.add_argument('--verify-device', type=Path, help='directory produced by build drivers --driver AppleBCMWLANHSICDevice')
    a = p.parse_args(argv)
    if a.source is None:
        a.source = mother_kernelcache()
    tree = a.device_tree or ROOT / board_profile(a.board)['device_tree']
    record = survey(a.source, a.original, a.kernel, tree, a.output_directory, board=a.board)
    system = []
    if a.system_resources:
        system.append(stage_firmware(a.system_resources, a.output_directory, board=a.board))
    if a.legacy_userspace:
        system.append(stage_userspace(a.legacy_userspace, a.output_directory))
    if system:
        record['system_files'] = package_system(system, a.output_directory)
    if a.verify_device:
        record['device_component'] = verify_device(a.verify_device, a.source, a.kernel,
                                                   board=a.board, original=a.original)
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
