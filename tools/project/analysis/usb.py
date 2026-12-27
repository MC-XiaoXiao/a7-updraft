"""Compare the iPhone 5s USB stack with the selected prelink image and board DeviceTree."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

from project import ROOT
from project.build.context import BOARDS, DEFAULT_BOARD, board_profile, board_profiles
from project.build.ipsw import mother_kernelcache
from project.build.releases import ios_abi_major
from project.analysis.kernelcache import architecture_libraries, architecture_property, closure, image_architecture, inspect
from project.abi.core import ProviderImage, inspect_classes
from project.build.ios13 import parse


# Both 16H88 iPhone 5s board identities use kernelcache.release.iphone6.
USB_REFERENCE = BOARDS / 'n51ap/resources/ios12/USBReference.json'
OTG = 'com.apple.driver.AppleSynopsysOTGDevice'
OLD_HOST = 'com.apple.driver.usb.AppleUSBHostS5L8960X'
HOST = 'com.apple.driver.usb.AppleUSBHostT7000'
HOST_FAMILY = 'com.apple.iokit.IOUSBHostFamily'
OLD_USER_CLIENT = 'com.apple.iokit.usb.AppleUSBHostUserClient'
ACCESSORY_PORT = 'com.apple.iokit.IOAccessoryPortUSB'
ACCESSORY_MANAGER = 'com.apple.iokit.IOAccessoryManager'
DEBUG_USB = 'org.n51.driver.A7DebugUSB'
OHCI = 'AppleS5L8960XUSBOHCI'
EHCI = 'AppleS5L8960XUSBEHCI'

USB_PROVIDERS = {
    'com.apple.driver.AppleEmbeddedUSB', 'com.apple.driver.AppleS5L8960XUSB',
    OTG, 'com.apple.iokit.IOUSBDeviceFamily',
    'com.apple.driver.usb.AppleUSBCommon', 'com.apple.driver.AppleUSBHostMergeProperties',
    HOST_FAMILY, OLD_HOST, 'com.apple.driver.AppleEmbeddedUSBHost', 'com.apple.driver.usb.AppleUSBHostPacketFilter',
    'com.apple.driver.usb.AppleUSBEHCI', 'com.apple.driver.usb.AppleUSBOHCI',
    'com.apple.driver.AppleUSBHSIC', 'com.apple.driver.usb.AppleUSBHub',
    'com.apple.driver.usb.AppleUSBHostCompositeDevice',
}
USB_FUNCTION_PROVIDERS = {
    'IOUSBDeviceController', 'IOUSBDeviceInterface', 'IOUSBHostDevice',
    'IOUSBHostInterface', 'IOUSBHostResources', 'IOUSBHostHIDDevice',
    'IOUSBDevice', 'IOUSBInterface', 'AppleEmbeddedUSBDevice', 'AppleUSBHSICDevice',
    'IOUSBMassStorageDriverNub', 'IOUSBMassStorageInterfaceNub', 'AppleUSBDeviceAudioNub',
}
USB_FUNCTION_BUNDLES = {
    'com.apple.driver.AppleTriStar', 'com.apple.driver.usb.networking', ACCESSORY_MANAGER,
}
WLAN = {'com.apple.driver.' + name for name in (
    'AppleBCMWLANHSICDevice', 'AppleBCMWLANBusInterfaceHSICShim',
    'AppleBCMWLANBusInterfaceHSIC', 'AppleBCMWLANCoreLegacy',
)}

DT_MATCHES = (
    ('/arm-io/otgphyctrl', 'AppleARMIODevice', 'AppleS5L8960XUSBPhy'),
    ('/arm-io/usb-complex', 'AppleARMIODevice', 'AppleS5L8960XUSBArbitrator'),
    ('/arm-io/usb-complex/usb-device', 'AppleEmbeddedUSBNub', None),
    ('/arm-io/usb-complex/usb-ehci0', 'AppleEmbeddedUSBNub', EHCI),
    ('/arm-io/usb-complex/usb-ehci1', 'AppleEmbeddedUSBNub', EHCI),
    ('/arm-io/usb-complex/usb-ohci0', 'AppleEmbeddedUSBNub', OHCI),
    ('/arm-io/i2c0/tristar', 'AppleARMIICDevice', 'AppleTriStarBuiltIn'),
)
WLAN_NODE = '/arm-io/usb-complex/usb-ehci1/wlan'


def read_cache(path):
    info, entries = inspect(path)
    by_id = {entry['CFBundleIdentifier']: entry for entry in entries}
    identity = {key: info[key] for key in ('sha256', 'darwin_version', 'size')}
    return dict(identity, path=str(path), kext_count=len(entries)), by_id, image_architecture(info)


def personalities(entry, arch):
    return architecture_property(entry, 'IOKitPersonalities', arch, {})


def bundle_record(entry, arch):
    if entry is None:
        return None
    matches = personalities(entry, arch)
    return {
        'bundle': entry['CFBundleIdentifier'],
        'version': entry['CFBundleVersion'],
        'type': 'executable' if entry.get('CFBundleExecutable') else 'codeless',
        'executable': entry.get('CFBundleExecutable'),
        'path': entry.get('_PrelinkBundlePath'),
        'provider_classes': sorted({p['IOProviderClass'] for p in matches.values() if 'IOProviderClass' in p}),
        'matching_classes': sorted({p['IOClass'] for p in matches.values() if 'IOClass' in p}),
        'dependencies': architecture_libraries(entry, arch),
    }


def string_list(data):
    return data.rstrip(b'\0').decode().split('\0') if data else []


def read_tree(path):
    data = path.read_bytes()
    if path.suffix == '.im4p':
        with TemporaryDirectory() as directory:
            raw = Path(directory) / 'DeviceTree.raw'
            img4 = ROOT / 'build/deps/sshrd/Linux/img4'
            subprocess.run([str(img4), '-i', str(path), '-o', str(raw)],
                           check=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            data = raw.read_bytes()
    root, _ = parse(data)

    def walk(node, prefix):
        yield prefix, node
        for child in node.children:
            yield from walk(child, prefix + '/' + child.name)

    identity = {
        'path': str(path), 'raw_sha256': hashlib.sha256(data).hexdigest(),
        'model': string_list(root.properties.get('model')), 'compatible': string_list(root.properties.get('compatible')),
    }
    return identity, dict(walk(root, ''))


def tree_matches(nodes, images, otg_class='AppleSynopsysOTGDevice'):
    matches = []
    for path, provider, expected in DT_MATCHES:
        compatible = string_list(nodes[path].properties.get('compatible')) if path in nodes else []
        record = {'path': path, 'compatible': compatible, 'provider': provider, 'expected_class': expected or otg_class}
        for label, (entries, arch) in images.items():
            candidates = []
            for identifier, entry in entries.items():
                for name, personality in personalities(entry, arch).items():
                    if personality.get('IOProviderClass') != provider:
                        continue
                    names = personality.get('IONameMatch', [])
                    names = [names] if isinstance(names, str) else names
                    if set(compatible).intersection(names):
                        candidates.append({'bundle': identifier, 'personality': name,
                                           'class': personality['IOClass'], 'name_match': names,
                                           'probe_score': personality.get('IOProbeScore')})
            record[label] = candidates
        matches.append(record)
    return matches


def linked_classes(path, requests):
    if not requests:
        return []
    with TemporaryDirectory() as directory:
        inventory = inspect_classes(path, path, Path(directory))
    image = ProviderImage(path)
    by_name = {entry['name']: entry for entry in inventory['classes']}
    results = []
    for bundle, name, superclass in requests:
        evidence = {'bundle': bundle, 'class': name, 'expected_superclass': superclass, 'verified': False}
        entry = by_name.get(name)
        if entry and image.kexts[bundle].get('_PrelinkExecutableLoadAddr'):
            text, stubs = image.regions(bundle)
            methods = [index for index, address in enumerate(entry['slots'])
                       if index not in (0, 1, 7) and any(start <= address < start + size for start, size in text)
                       and not any(start <= address < start + size for start, size in stubs)]
            evidence.update(superclass=entry['super'], instance_size=entry['instance_size'],
                            vtable_slots=entry['vtable_slots'], local_method_slots=methods,
                            verified=entry['super'] == superclass and bool(methods))
        results.append(evidence)
    return results


def audit(ios12, ios13, kernelcache, device_tree, board=DEFAULT_BOARD):
    if ios12:
        stock_info, stock, stock_arch = read_cache(ios12)
    else:
        ref = json.loads(USB_REFERENCE.read_text())
        stock_info, stock, stock_arch = ref['image'], ref['entries'], ref['architecture']
    native_info, native, native_arch = read_cache(ios13)
    native_major = ios_abi_major(native_info['darwin_version'])
    native_label = f'ios{native_major}' if native_major is not None else 'native'
    final_info, final, final_arch = read_cache(kernelcache)
    tree_info, nodes = read_tree(device_tree)
    otg = personalities(native.get(OTG, {}), native_arch).get('AppleSynopsysOTG2Device', {})
    matches = tree_matches(nodes, {'ios12': (stock, stock_arch), native_label: (native, native_arch),
                                   'final': (final, final_arch)}, otg.get('IOClass', 'AppleSynopsysOTGDevice'))
    groups = {
        'providers': USB_PROVIDERS & stock.keys(),
        'usb_function_drivers': {
            identifier for identifier, entry in stock.items() if identifier not in USB_PROVIDERS | WLAN
            and (identifier in USB_FUNCTION_BUNDLES or any(
                p.get('IOProviderClass') in USB_FUNCTION_PROVIDERS for p in personalities(entry, stock_arch).values()))
        },
        'wlan_over_hsic': WLAN & stock.keys(),
        f'{native_label}_additions': {HOST, ACCESSORY_PORT, 'com.apple.driver.usb.AppleUSBHostPlatformProperties'},
    }
    expected = set().union(*groups.values())
    problems = []
    bundles = {}
    for identifier in sorted(expected - {OLD_HOST, OLD_USER_CLIENT}):
        donor, target = native.get(identifier), final.get(identifier)
        if target is None:
            status = 'missing'
        elif donor is None:
            status = 'target-replacement'
        elif (donor.get('CFBundleExecutable'), donor['CFBundleVersion'], architecture_libraries(donor, native_arch),
              personalities(donor, native_arch)) == (
                  target.get('CFBundleExecutable'), target['CFBundleVersion'], architecture_libraries(target, final_arch),
                  personalities(target, final_arch)):
            status = f'reused-{native_label}-metadata'
        else:
            status = f'{native_label}-metadata-differs'
        if status in ('missing', f'{native_label}-metadata-differs'):
            problems.append({'bundle': identifier, 'reason': status})
        bundles[identifier] = {'status': status, 'ios12': bundle_record(stock.get(identifier), stock_arch),
                               native_label: bundle_record(donor, native_arch), 'final': bundle_record(target, final_arch)}

    if board.upper() not in tree_info['compatible']:
        problems.append({'reason': f'DeviceTree is not {board.upper()}'})
    if WLAN_NODE not in nodes:
        problems.append({'path': WLAN_NODE, 'reason': 'HSIC WLAN node missing'})

    matched = {}
    for record in matches:
        owners = {match['bundle'] for match in record['final'] if match['class'] == record['expected_class']}
        record['matched_bundles'] = sorted(owners)
        matched.setdefault(record['expected_class'], set()).update(owners)
        if not owners:
            problems.append({'path': record['path'], 'class': record['expected_class'], 'reason': 'matching personality missing'})
        for match in record['final']:
            if match['bundle'] == DEBUG_USB:
                problems.append({'path': record['path'], **match, 'reason': 'debug driver competes for the USB provider'})

    ohci_requests = [(owner, OHCI, 'AppleUSBOHCIARM') for owner in sorted(matched[OHCI])]
    user_clients = sorted({p['IOProviderMergeProperties']['IOUserClientClass']
                           for p in personalities(stock.get(OLD_USER_CLIENT, {}), stock_arch).values()})
    client_requests = [(HOST_FAMILY, c, 'AppleUSBHostUserClient') for c in user_clients if HOST_FAMILY in final]
    class_results = linked_classes(kernelcache, ohci_requests + client_requests)
    for result in class_results:
        if not result['verified']:
            problems.append({'bundle': result['bundle'], 'class': result['class'], 'reason': 'linked implementation unverified'})
    ohci_verified = any(r['class'] == OHCI and r['verified'] for r in class_results)
    ehci_matched = all(record['matched_bundles'] for record in matches if record['expected_class'] == EHCI)
    clients_verified = bool(user_clients) and all(c in {r['class'] for r in class_results if r['verified']} for c in user_clients)
    bundles[OLD_HOST] = {
        'status': 'target-replacement' if ohci_verified and ehci_matched else 'incomplete',
        'ios12': bundle_record(stock.get(OLD_HOST), stock_arch),
        native_label: bundle_record(native.get(HOST), native_arch),
        'final_ehci_bundles': sorted(matched[EHCI]), 'final_ohci_bundles': sorted(matched[OHCI]),
    }
    bundles[OLD_USER_CLIENT] = {
        'status': 'target-replacement' if clients_verified else 'missing',
        'ios12': bundle_record(stock.get(OLD_USER_CLIENT), stock_arch),
        native_label: bundle_record(native.get(HOST_FAMILY), native_arch),
        'final': bundle_record(final.get(HOST_FAMILY), final_arch), 'expected_classes': user_clients,
    }
    if not clients_verified:
        problems.append({'bundle': OLD_USER_CLIENT, 'reason': 'IOUSBHostFamily user clients unverified'})

    old_port = personalities(stock.get(ACCESSORY_MANAGER, {}), stock_arch).get('IAP USB Port')
    final_port = personalities(final.get(ACCESSORY_PORT, {}), final_arch).get('IAP USB Port')
    port_keys = ('IOClass', 'IOProviderClass', 'IOPropertyMatch')
    if not old_port or not final_port or any(old_port.get(key) != final_port.get(key) for key in port_keys):
        problems.append({'bundle': ACCESSORY_PORT, 'reason': 'IAP USB port matching differs from 16H88'})

    final_roots = (expected - {OLD_HOST, OLD_USER_CLIENT}) | matched[OHCI]
    dependencies = {
        'ios12': closure(stock, sorted(expected & stock.keys()), stock_arch),
        native_label: closure(native, sorted(expected & native.keys()), native_arch),
        'final': closure(final, sorted(final_roots), final_arch),
    }
    for identifier in dependencies['final']['missing']:
        if identifier not in final_roots:
            problems.append({'bundle': identifier, 'reason': 'declared dependency missing'})
    return {
        'status': 'verified-offline' if not problems else 'incomplete', 'hardware_verified': False,
        'scope': f'Prelink metadata, declared dependencies, {board.upper()} DeviceTree matching and selected linked classes',
        'board': board, 'ios12': stock_info, native_label: native_info, 'final': final_info, 'device_tree': tree_info,
        'groups': {name: sorted(identifiers) for name, identifiers in groups.items()},
        'bundles': bundles, 'dependencies': dependencies, 'device_tree_matches': matches,
        'linked_classes': class_results, 'debug_usb_present': DEBUG_USB in final,
        'iap_usb_port': {'ios12': old_port, 'final': final_port}, 'problems': problems,
    }


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--board', choices=sorted(board_profiles()), default=DEFAULT_BOARD)
    parser.add_argument('--ios12', type=Path, help='decompressed 16H88 iPhone 5s kernelcache')
    parser.add_argument('--source', '--ios13', type=Path, help='override the kernelcache from the selected mother IPSW')
    parser.add_argument('--kernelcache', type=Path, help='decompressed candidate kernelcache')
    parser.add_argument('--device-tree', type=Path, help='selected board DeviceTree, raw or IM4P')
    args = parser.parse_args(argv)
    profile = board_profile(args.board)
    kernelcache = args.kernelcache or ROOT / profile['workspace'] / 'output' / f'kernelcache.{args.board}'
    device_tree = args.device_tree or ROOT / profile['device_tree']
    report = audit(args.ios12, args.source or mother_kernelcache(), kernelcache, device_tree, args.board)
    print(json.dumps(report, indent=2, ensure_ascii=False))
    return 1 if report['problems'] else 0


if __name__ == '__main__':
    raise SystemExit(main())
