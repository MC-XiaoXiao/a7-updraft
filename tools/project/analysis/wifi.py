"""Inspect N51 Wi-Fi donors and verify the recovered HSIC USB device offline."""
from __future__ import annotations

import argparse
from contextlib import ExitStack
import hashlib
import json
from pathlib import Path
import plistlib
import struct
import subprocess
import tarfile
from tempfile import TemporaryDirectory

from project import ROOT
from project.analysis.audio import MachOFile, relocated_native, relocated_symbol
from project.analysis.kernelcache import architecture_property, inspect, matching_personalities
from project.analysis.native_abi import ProviderImage, inspect_classes
from project.analysis.wifi_core_abi import CoreNativeImports
from project.build import context
from project.build.binary_patch import ALGORITHMS, der_entitlements, sign, signature_location
from project.build.context import DEFAULT_BOARD, board_profile
from project.dyld.image import LC_CODE_SIGNATURE, LC_SEGMENT_64, align, commands
from project.build.ios13 import parse
from project.build.ipsw import mother_kernelcache
from project.build.ramdisk import overlay_trustcache
from project.build.system import _roots, group_files, system_configuration

KERNEL = ROOT / 'build/apple/s5l8960x/output/mach.development.s5l8960x.unstripped'
DIRECTORY = ROOT / 'build/apple/s5l8960x/wifi'
MISSING = tuple('com.apple.driver.' + n for n in (
    'AppleBCMWLANCoreLegacy', 'AppleBCMWLANBusInterfaceHSIC',
    'AppleBCMWLANBusInterfaceHSICShim', 'AppleBCMWLANHSICDevice'))
HOST = tuple('com.apple.driver.' + n for n in (
    'AppleEmbeddedUSB', 'usb.AppleUSBHostT7000', 'AppleS5L8960XUSB',
    'usb.AppleUSBEHCI', 'AppleUSBHSIC'))


def survey(source: Path, original: Path | None, kernel: Path, tree: Path, directory: Path) -> dict:
    directory.mkdir(parents=True, exist_ok=True)
    abi = json.loads((directory / 'generated/provider-abi.json').read_text())
    classes = {c['name']: c for c in abi['classes']}
    metadata, entries = inspect(source)
    original_sha, reference = matching_personalities(original or ROOT / board_profile()['matching_reference'])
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
        'reference': {'path': str((original or ROOT / board_profile()['matching_reference']).resolve()), 'sha256': original_sha},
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


def stage_firmware(resources: Path, directory: Path, board: str = DEFAULT_BOARD) -> dict:
    profile = board_profile(board)
    config = system_configuration(board)
    group = config['groups']['wifi']
    manifest = profile.get('wifi_firmware_manifest', group.get('manifest'))
    if manifest:
        reference = json.loads((ROOT / manifest).read_text())
        selection = {'paths': [item['path'] for item in reference[group.get('manifest_key', 'files')]]}
        origin = reference['source']
    else:
        selection = group
        origin = config['sources'][group['source']]
    files = []
    with ExitStack() as inputs:
        source = resources
        if resources.suffix == '.ipsw':
            from project.build.rootfs import extract
            temporary = Path(inputs.enter_context(TemporaryDirectory()))
            source = temporary / 'firmware.tar'
            extract(resources, profile['board'], _roots(selection), source)
        archive = inputs.enter_context(tarfile.open(source))
        for file in group_files(archive, selection):
            member = file.member
            digest = file.sha256
            target = file.stage(directory / 'system-overlay')
            files.append({'path': '/' + member.name, 'staged': str(target.resolve()),
                          'bytes': member.size, 'sha256': digest,
                          'uid': member.uid, 'gid': member.gid, 'mode': oct(member.mode)})
    record = {'source': str(resources.resolve()), 'installation_performed': False, 'files': files,
              'reference': origin,
              'scope': f"{profile['board'].upper().removesuffix('AP')} firmware staged from the selected archive"}
    return record


def sign_legacy_loader_der(path: Path) -> bytes:
    """Add a DER slot to the donor's CodeDirectory while retaining its XML."""
    data = bytearray(path.read_bytes())
    offset, capacity = signature_location(data)
    magic, _, count = struct.unpack_from('>III', data, offset)
    blobs = {}
    for index in range(count):
        slot, relative = struct.unpack_from('>II', data, offset + 12 + index * 8)
        start = offset + relative
        _, size = struct.unpack_from('>II', data, start)
        if slot != 0x10000:
            blobs[slot] = data[start:start + size]

    encoded = der_entitlements(plistlib.loads(blobs[5][8:]))
    der = struct.pack('>II', 0xfade7172, len(encoded) + 8) + encoded
    blobs[7] = der
    for blob in blobs.values():
        if struct.unpack_from('>I', blob)[0] != 0xfade0c02:
            continue
        hash_offset, _, special_count = struct.unpack_from('>III', blob, 16)
        width, kind = blob[36:38]
        growth = max(0, 7 - special_count) * width
        special_start = hash_offset - special_count * width
        blob[special_start:special_start] = bytes(growth)
        hash_offset += growth
        struct.pack_into('>I', blob, 4, len(blob))
        struct.pack_into('>I', blob, 16, hash_offset)
        struct.pack_into('>I', blob, 24, max(7, special_count))
        digest = hashlib.new(ALGORITHMS[kind], der).digest()[:width]
        blob[hash_offset - 7 * width:hash_offset - 6 * width] = digest

    cursor = 12 + 8 * len(blobs)
    index = bytearray()
    for slot, blob in blobs.items():
        index.extend(struct.pack('>II', slot, cursor))
        cursor += len(blob)
    signature = struct.pack('>III', magic, cursor, len(blobs)) + index + b''.join(blobs.values())
    new_capacity = align(len(signature), 16)
    for pos, command, _ in commands(data):
        if command == LC_CODE_SIGNATURE:
            struct.pack_into('<I', data, pos + 12, new_capacity)
        elif command == LC_SEGMENT_64 and data[pos + 8:pos + 24].rstrip(b'\0') == b'__LINKEDIT':
            file_offset, = struct.unpack_from('<Q', data, pos + 40)
            struct.pack_into('<Q', data, pos + 48, offset + new_capacity - file_offset)
    data[offset:offset + capacity] = signature.ljust(new_capacity, b'\0')
    path.write_bytes(data)
    sign(path)
    return path.read_bytes()


def stage_userspace(source: Path, directory: Path) -> dict:
    reference = json.loads((ROOT / 'drivers/wifi/userspace/Sources.json').read_text())
    use_der = context.RELEASE['version'].startswith('15.')
    files = []
    for item in reference['files']:
        relative = item['path'].lstrip('/')
        data = (source / relative).read_bytes()
        target = directory / 'system-overlay' / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
        if use_der and relative == 'usr/libexec/wifiFirmwareLoaderLegacy':
            data = sign_legacy_loader_der(target)
            item = {**item, 'bytes': len(data)}
        target.chmod(int(item['mode'], 8))
        files.append({**item, 'sha256': hashlib.sha256(data).hexdigest(),
                      'staged': str(target.resolve())})
    generated = directory / 'generated/legacy-loader'
    generated.mkdir(parents=True, exist_ok=True)
    assembly = generated / 'imports.S'
    assembly.write_text('.section __DATA,__const\n.globl _n51_legacy_loader_imports\n'
                        '_n51_legacy_loader_imports:\n' + ''.join(
                            '  .quad ' + item['symbol'] + '\n' for item in reference['imports']))
    sdk = context.SDK_SOURCE
    framework_paths = ['-F' + str(sdk / 'System/Library/PrivateFrameworks')]
    framework_paths[:0] = ['-F' + str(ROOT / path)
                          for path in context.RELEASE.get('wifi_sdk_framework_paths', [])]
    commands = [
        ['clang', '-target', 'arm64-apple-ios13.0', '-c', str(assembly),
         '-o', str(generated / 'imports.o')],
        ['ld64.lld', '-dylib', '-arch', 'arm64', '-platform_version', 'ios', '13.0', context.RELEASE['sdk'],
         '-syslibroot', str(sdk), *framework_paths,
         '-lSystem', '-framework', 'CoreCaptureControl', '-framework', 'IOKit',
         '-framework', 'CoreFoundation', '-framework', 'SystemConfiguration',
         str(generated / 'imports.o'), '-o', str(generated / 'imports.dylib')],
    ]
    for command in commands:
        subprocess.run(command, check=True)
    executable = 'Original executable code with DER signing' if use_der else 'Original executable bytes'
    record = {'source': reference['source'], 'files': files,
              'import_count': len(reference['imports']), 'arm64_sdk_link': 'passed',
              'commands': commands, 'provider_filter': reference['provider_filter'],
              'user_client': reference['user_client'], 'sandbox': reference['sandbox'],
              'execution_verified': False,
              'installation_performed': False,
              'scope': f"{executable} and import closure against the local iOS {context.RELEASE['sdk']} arm64 SDK; no execution or device testing"}
    (directory / 'userspace-analysis.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def package_system(records: list[dict], directory: Path) -> dict:
    files = [item for record in records for item in record['files']]
    target = directory / 'system-overlay.tar'
    with tarfile.open(target, 'w', format=tarfile.USTAR_FORMAT) as archive:
        for item in sorted(files, key=lambda item: item['path']):
            info = archive.gettarinfo(item['staged'], item['path'].lstrip('/'))
            info.uid, info.gid = item['uid'], item['gid']
            info.uname = info.gname = ''
            info.mtime = 0
            with Path(item['staged']).open('rb') as stream:
                archive.addfile(info, stream)
    module, signed = overlay_trustcache(target)
    trustcache = directory / 'system-overlay.trustcache'
    trustcache.write_bytes(module)
    record = {'installation_performed': False, 'files': files,
              'sources': [record['source'] for record in records],
              'archive': str(target.resolve()), 'archive_sha256': hashlib.sha256(target.read_bytes()).hexdigest(),
              'trustcache': str(trustcache.resolve()), 'trustcache_sha256': hashlib.sha256(module).hexdigest(),
              'code_directories': signed,
              'scope': 'Offline staging only; preserves per-device syscfg calibration and MAC sources'}
    (directory / 'system-files.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def verify_device(directory: Path, source: Path, kernel: Path) -> dict:
    manifest = json.loads((directory / 'platform-manifest.json').read_text())
    candidate = directory / (Path(manifest['image']).name if 'image' in manifest else manifest['driver_plan']['output'])
    packed, donor = ProviderImage(candidate), ProviderImage(source)
    local = MachOFile(kernel)
    rebuilt = MachOFile(directory / 'AppleBCMWLANHSICDevice.kext/AppleBCMWLANHSICDevice')
    abi = inspect_classes(source, kernel, directory / 'generated')
    reference = json.loads((ROOT / 'drivers/wifi/AppleBCMWLANHSICDevice/Sources.json').read_text())
    names = {a: n for n, a in abi['symbols'].items()}
    parent = next(c for c in abi['classes'] if c['name'] == reference['parent'])
    identifier = 'com.apple.driver.AppleBCMWLANHSICDevice'

    def pointer(address):
        name = names.get(address)
        return local.symbols[name] if name in local.symbols else relocated_native(donor, packed, address)

    counts = []
    for label, original, overrides in (
        ('N51_WLAN_DEVICE_VTABLE', parent['slots'], reference['instance_overrides']),
        ('N51_WLAN_DEVICE_META_VTABLE', struct.unpack('<14Q', donor.read(abi['symbols']['__ZTV11OSMetaClass'] + 16, 112)), reference['meta_overrides'])):
        expected = [pointer(a) for a in original]
        for index, address in overrides.items():
            i = int(index)
            i += i >= 12
            if i == len(expected):
                expected.append(0)
            expected[i] = relocated_symbol(packed, rebuilt, identifier, '_n51_wlan_device_' + address.removeprefix('0x'))
        table = relocated_symbol(packed, rebuilt, identifier, label) + 16
        assert list(struct.unpack('<' + 'Q' * len(expected), packed.read(table, len(expected) * 8))) == expected
        counts.append(len(expected))
    assert packed.kexts[identifier]['IOKitPersonalities'] == original_device_personality()
    record = {'status': 'offline-verified-device-component', 'hardware_verified': False,
              'kernelcache': str(candidate.resolve()), 'sha256': hashlib.sha256(packed.data).hexdigest(),
              'instance_virtual_entries': counts[0], 'meta_virtual_entries': counts[1],
              'scope': 'HSIC USB device virtual tables and N51 matching personality'}
    (directory / 'wifi-device-verification.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def original_device_personality() -> dict:
    _, entries = matching_personalities(ROOT / board_profile()['matching_reference'])
    return entries['com.apple.driver.AppleBCMWLANHSICDevice']


def verify_wireless(directory: Path, source: Path, kernel: Path, candidate: Path) -> dict:
    """Read the linked Core table and wireless matching dictionaries from the output cache."""
    packed, native = ProviderImage(candidate), ProviderImage(source)
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    identifier = 'com.apple.driver.AppleBCMWLANCoreLegacy'
    core = MachOFile(directory / 'AppleBCMWLANCoreLegacy.kext/AppleBCMWLANCoreLegacy')
    layout = json.loads((driver / 'CoreVTable.json').read_text())
    controller = json.loads((driver.parent / 'IO80211ABI.json').read_text())['IO80211Controller']
    requests = json.loads((driver / 'NativeRequestCommandABI.json').read_text())['request_entries']
    abi = json.loads((directory / 'generated/provider-abi.json').read_text())
    selected = CoreNativeImports(native, abi)

    def table(address, length):
        return list(struct.unpack(f'<{length}Q', packed.read(address + 16, length * 8)))

    def core_symbol(name):
        return relocated_symbol(packed, core, identifier, name)

    parent = relocated_native(native, packed, abi['symbols']['__ZTV17IO80211Controller'])
    expected = table(parent, len(selected.classes['IO80211Controller']['slots']))
    bridges = {255: '_n51_wifi_core_ioctl13', **{int(k): v['symbol'] for k, v in requests.items()}}
    for old, address in layout['prefix_overrides'].items():
        slot = (selected.workloop_slot('IO80211Controller') if old == '110' else
                selected.controller_slot(controller['slot_correspondence'][old]['native_slot']))
        symbol = bridges.get(int(old), '_n51_wifi_core_code_' + address[2:])
        expected[slot] = core_symbol(symbol)
    expected.extend(core_symbol('_n51_wifi_core_code_' + address[2:]) for address in layout['tail'])
    assert expected == table(core_symbol('N51_WLAN_CORE_VTABLE'), len(expected))
    meta = table(MachOFile(kernel).symbols['__ZTV11OSMetaClass'], 14)
    for slot, address in layout['meta_overrides'].items():
        meta[int(slot)] = core_symbol('_n51_wifi_core_code_' + address[2:])
    assert meta == table(core_symbol('N51_WLAN_CORE_META_VTABLE'), len(meta))

    switches = {}
    for name, prefix in [('AppleBCMWLANCoreLegacy', 'core'), ('AppleBCMWLANBusInterfaceHSIC', 'hsic')]:
        bundle = 'com.apple.driver.' + name
        rebuilt = core if bundle == identifier else MachOFile(directory / (name + '.kext') / name)
        records = {}
        for path in (driver.parent / name).glob('*Switches.json'):
            for switch in json.loads(path.read_text())['tables']:
                records[switch['table']] = switch
        def entry(address):
            symbol = f'_n51_wifi_{prefix}_code_{int(address, 0):x}'
            return relocated_symbol(packed, rebuilt, bundle, symbol)
        for address, switch in records.items():
            base = entry(address)
            offsets = struct.unpack(f'<{switch["count"]}i', packed.read(base, 4 * switch['count']))
            assert [base + delta for delta in offsets] == [entry(case) for case in switch['targets']], address
        switches[name] = {'tables': len(records), 'targets': sum(s['count'] for s in records.values())}

    bt = json.loads((ROOT / 'drivers/bluetooth/NativeABI.json').read_text())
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
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--source', type=Path)
    p.add_argument('--original', type=Path)
    p.add_argument('--kernel', type=Path, default=context.BUILD / 'output' / (context.KERNEL_FILE + '.unstripped'))
    p.add_argument('--device-tree', type=Path, default=ROOT / board_profile()['device_tree'])
    p.add_argument('--output-directory', type=Path, default=context.BUILD / 'wifi')
    p.add_argument('--system-resources', type=Path)
    p.add_argument('--legacy-userspace', type=Path, help='extracted N51 16H88 filesystem files')
    p.add_argument('--verify-device', type=Path, help='directory produced by build drivers --driver AppleBCMWLANHSICDevice')
    a = p.parse_args(argv)
    if a.source is None:
        a.source = mother_kernelcache()
    record = survey(a.source, a.original, a.kernel, a.device_tree, a.output_directory)
    system = []
    if a.system_resources:
        system.append(stage_firmware(a.system_resources, a.output_directory))
    if a.legacy_userspace:
        system.append(stage_userspace(a.legacy_userspace, a.output_directory))
    if system:
        record['system_files'] = package_system(system, a.output_directory)
    if a.verify_device:
        record['device_component'] = verify_device(a.verify_device, a.source, a.kernel)
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
