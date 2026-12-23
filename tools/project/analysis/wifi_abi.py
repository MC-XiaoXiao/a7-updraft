"""Bind the recovered N51 Wi-Fi drivers to their native providers."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project import ROOT
from project.analysis.display_abi import constructor
from project.analysis.wifi_core_abi import (
    CoreNativeImports, MEMBER_FUNCTION, member_function_symbol, write_tx_status_layout, tx_status_layout_21, tx_code_regions,
    primary_tx_status_20,
)
from project.analysis.wifi_core_layout import bus_log_source_layout, core_source_layout
from project.analysis.native_abi import ProviderImage, adrp_target, branch_target, canonical_moves, inspect_classes, match_instructions
from project.analysis.wifi_power_abi import write_power_statistics_header
from project.analysis.wifi_ranging_abi import ranging_result_definitions


def _wifi_provider(source: Path, *, ios14: bool = False, ios15: bool = False) -> ProviderImage:
    image = ProviderImage(source)
    versions = ('Darwin Kernel Version 19.',)
    if ios14 or ios15:
        versions += ('Darwin Kernel Version 20.',)
    if ios15:
        versions += ('Darwin Kernel Version 21.',)
    if (not image.darwin_version.startswith(versions)
            or struct.unpack_from('<II', image.data, 4) != (0x0100000c, 0)):
        raise ValueError('unsupported arm64 Wi-Fi provider for this driver')
    return image


def _bus_imports(image: ProviderImage, abi: dict, entries) -> dict[str, int]:
    exports = abi['symbols']
    darwin = image.darwin_version.split()[3].split('.')[0]
    signatures = json.loads((ROOT / 'drivers/wifi/NativeBusImports.json').read_text())
    code = {}
    bindings = {}
    for entry in entries:
        name = entry['symbol']
        if 'address' not in entry:
            if name == MEMBER_FUNCTION + 'm':
                name = member_function_symbol(exports)
            bindings[name] = exports[name]
            continue
        signature = signatures[entry['address']]
        provider = signature['provider']
        if provider not in code:
            regions, _ = image.regions(provider)
            code[provider] = [(start, canonical_moves(image.read(start, size))) for start, size in regions]
        fingerprint = signature.get('darwin_fingerprints', {}).get(darwin, signature['fingerprint'])
        matches = match_instructions(code[provider], fingerprint)
        if 'alternate_fingerprint' in signature:
            matches += match_instructions(code[provider], signature['alternate_fingerprint'])
        if 'tail_target' in signature:
            targets = set(match_instructions(code[provider], signature['tail_target']))
            branch_offset = 4 * (len(fingerprint.split()) - 1)
            branches = [site + branch_offset for site in matches]
            matches = [site - branch_offset for site in branches
                       if branch_target(site, image.word(site)) in targets]
        if 'forwarded_slot' in signature:
            dispatch = signature['forwarded_slot']
            parent = next(cls for cls in abi['classes'] if cls['name'] == dispatch['parent'])
            slot = parent['vtable_slots'] + dispatch['relative_slot']
            matches = [site for site in matches if
                       (image.word(site + 4 * dispatch['instruction']) >> 10 & 4095) == slot]
        if len(matches) != 1:
            raise ValueError(f'Wi-Fi ABI: {name} in {provider} has {len(matches)} matches')
        bindings[name] = matches[0]
    return bindings


def core_virtual_metadata_bindings(source: Path, kernel: Path, directory: Path, *,
                                   native_imports: CoreNativeImports | None = None) -> dict:
    """Build real Legacy VIF class metadata over the selected native P2P prefix."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    layout = json.loads((driver / 'CoreVirtualMetadataLayout.json').read_text())
    digest = native_imports.digest
    parent = next(c for c in abi['classes'] if c['name'] == 'IO80211P2PInterface')
    if native_imports.image.darwin_version.startswith('Darwin Kernel Version 21.'):
        # The P2P subclass contributes no further slots on this ABI. Keep
        # this whole prefix ahead of the original concrete A7 virtual tail.
        vif = native_imports.classes['IO80211VirtualInterface']
        assert parent['super'] == vif['name'] and len(parent['slots']) == len(vif['slots'])
    else:
        assert len(parent['slots']) == layout['parent_virtuals'][1]
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings, methods, tables, counts = {}, set(), [], {}

    def native(address: int) -> str:
        name = names.get(address, f'_n51_wifi_virtual_parent_native_{address:x}')
        bindings[name] = address
        return name

    def legacy(address: str) -> str:
        value = int(address, 0)
        name = f'_n51_wifi_core_code_{value:x}'
        methods.add(name)
        return name

    def emit_table(address: str, entries: list[str]) -> None:
        name = f'_n51_wifi_core_data_{int(address, 0):x}'
        tables.extend(['.section __DATA_CONST,__const', '.p2align 3', '.globl ' + name,
                       name + ':', '.quad 0, 0'])
        tables.extend('.quad ' + entry for entry in entries)

    image = native_imports.image
    meta_prefix = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    sizes = []
    for name, record in layout['classes'].items():
        size = parent['instance_size'] + record['instance_bytes'][0] - layout['parent_bytes'][0]
        sizes.append(f'#define N51_{name}_BYTES {size}')
        if not record['abstract']:
            assert set(record['prefix_overrides']) == {'0', '1', '7', '13'}
            slots = [native(address) for address in parent['slots']]
            for old, address in record['prefix_overrides'].items():
                index = int(old)
                slots[index + (index >= 12)] = legacy(address)
            slots.extend(legacy(address) for address in record['tail'])
            assert len(record['tail']) == 88 and len(slots) == len(parent['slots']) + 88
            emit_table(record['reference_vtable'], slots)
        meta = [native(address) for address in meta_prefix]
        assert set(record['meta_overrides']) == {'0', '1', '13'}
        for index, address in record['meta_overrides'].items():
            meta[int(index)] = legacy(address)
        emit_table(record['reference_meta_vtable'], meta)
        counts[name] = {'instance_bytes': size,
                        'instance_virtuals': 0 if record['abstract'] else len(slots),
                        'meta_virtuals': len(meta), 'abstract': record['abstract']}
    for entry in json.loads((driver / 'CoreVirtualMetadataImports.json').read_text()).values():
        assert not entry.get('provider')
        bindings[entry['symbol']] = native_imports.address(entry)
    bindings['__ZN19IO80211P2PInterface10gMetaClassE'] = exports['__ZN19IO80211P2PInterface10gMetaClassE']
    record = {'provider_sha256': digest, 'classes': counts,
              'symbols': {n: hex(a) for n, a in bindings.items()},
              'referenced_source_methods': sorted(methods),
              'scope': 'Actual abstract/base and concrete MetaClass records; native P2P prefix plus both complete88-method Legacy tails. No native Modern WLAN class replacement',
              'hardware_verified': False}
    (directory / 'NativeWiFiVirtualSizes.h').write_text('\n'.join(sizes) + '\n')
    (directory / 'NativeWiFiVirtualMetadataTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-core-virtual-metadata-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-virtual-metadata-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record



def core_ring_metadata_bindings(source: Path, kernel: Path, directory: Path, *,
                                native_imports: CoreNativeImports | None = None) -> dict:
    """Build the real four-class ring chain over the native IOEventSource prefix."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    layout = json.loads((driver / 'CoreRingMetadataLayout.json').read_text())
    digest = native_imports.digest
    parent = next(c for c in abi['classes'] if c['name'] == 'IOEventSource')
    assert parent['instance_size'] == 72 and len(parent['slots']) == 27
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings, methods, tables, counts = {}, set(), [], {}

    def native(address: int) -> str:
        name = names.get(address, f'_n51_wifi_ring_parent_native_{address:x}')
        bindings[name] = address
        return name

    def legacy(address: str) -> str:
        value = int(address, 0)
        name = f'_n51_wifi_core_code_{value:x}'
        methods.add(name)
        return name

    def emit_table(address: str, entries: list[str]) -> None:
        name = f'_n51_wifi_core_data_{int(address, 0):x}'
        tables.extend(['.section __DATA_CONST,__const', '.p2align 3', '.globl ' + name,
                       name + ':', '.quad 0, 0'])
        tables.extend('.quad ' + entry for entry in entries)

    image = native_imports.image
    meta_prefix = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    for name, record in layout['classes'].items():
        if not record['abstract']:
            assert set(record['prefix_overrides']) == {'0', '1', '7', '13', '15'}
            slots = [native(address) for address in parent['slots']]
            for old, address in record['prefix_overrides'].items():
                index = int(old)
                slots[index + (index >= 12)] = legacy(address)
            slots.extend(legacy(address) for address in record['tail'])
            assert len(record['tail']) == 15 and len(slots) == 42
            emit_table(record['reference_vtable'], slots)
        meta = [native(address) for address in meta_prefix]
        assert set(record['meta_overrides']) == {'0', '1', '13'}
        for index, address in record['meta_overrides'].items():
            meta[int(index)] = legacy(address)
        emit_table(record['reference_meta_vtable'], meta)
        counts[name] = {'instance_bytes': record['instance_bytes'][1],
                        'instance_virtuals': 0 if record['abstract'] else 42,
                        'meta_virtuals': len(meta), 'abstract': record['abstract']}
    for entry in json.loads((driver / 'CoreRingMetadataImports.json').read_text()).values():
        assert not entry.get('provider')
        bindings[entry['symbol']] = native_imports.address(entry)
    bindings['__ZN13IOEventSource10gMetaClassE'] = exports['__ZN13IOEventSource10gMetaClassE']
    record = {'provider_sha256': digest, 'classes': counts,
              'symbols': {n: hex(a) for n, a in bindings.items()},
              'referenced_source_methods': sorted(methods),
              'scope': 'Actual three abstract MetaClasses and concrete ParseRing table; native IOEventSource prefix plus the complete15-method source tail. No native Modern WLAN class replacement',
              'hardware_verified': False}
    (directory / 'NativeWiFiRingMetadataTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-core-ring-metadata-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-ring-metadata-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_support_metadata_bindings(source: Path, kernel: Path, directory: Path, *,
                                   native_imports: CoreNativeImports | None = None) -> dict:
    """Rebuild the recovered OSObject leaf tables over the actual native prefix."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    layout = json.loads((driver / 'CoreSupportMetadataLayout.json').read_text())
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    parent = classes['OSObject']
    assert parent['instance_size'] == 16 and len(parent['slots']) == 15
    assert classes['OSMetaClass']['instance_size'] == 40
    assert len(classes['OSMetaClass']['slots']) == 14
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings, methods, tables, counts = {}, set(), [], {}

    def native(address: int) -> str:
        name = names.get(address, f'_n51_wifi_support_parent_native_{address:x}')
        bindings[name] = address
        return name

    def legacy(address: str) -> str:
        entry = int(address, 0)
        name = f'_n51_wifi_core_code_{entry:x}'
        methods.add(name)
        return name

    def emit_table(address: str, entries: list[str]) -> None:
        name = f'_n51_wifi_core_data_{int(address, 0):x}'
        tables.extend(['.section __DATA_CONST,__const', '.p2align 3', '.globl ' + name,
                       name + ':', '.quad 0, 0'])
        tables.extend('.quad ' + entry for entry in entries)

    image = native_imports.image
    meta_prefix = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    for name, record in layout['classes'].items():
        slots = [native(address) for address in parent['slots']]
        for old, address in record['prefix_overrides'].items():
            index = int(old)
            assert index in (0, 1, 7, 12, 13)
            slots[index + (index >= 12)] = legacy(address)
        slots.extend(legacy(address) for address in record['tail'])
        assert len(slots) == record['reference_virtual_count'] + 1
        meta = [native(address) for address in meta_prefix]
        assert set(record['meta_overrides']) == {'0', '1', '13'}
        for index, address in record['meta_overrides'].items():
            meta[int(index)] = legacy(address)
        emit_table(record['reference_vtable'], slots)
        emit_table(record['reference_meta_vtable'], meta)
        counts[name] = {'instance_bytes': record['instance_bytes'],
                        'instance_virtuals': len(slots), 'meta_virtuals': len(meta)}
    for entry in json.loads((driver / 'CoreSupportMetadataImports.json').read_text()).values():
        assert not entry.get('provider')
        bindings[entry['symbol']] = native_imports.address(entry)
    bindings['__ZN8OSObject10gMetaClassE'] = exports['__ZN8OSObject10gMetaClassE']
    record = {'provider_sha256': digest, 'classes': counts,
              'symbols': {n: hex(a) for n, a in bindings.items()},
              'referenced_source_methods': sorted(methods),
              'scope': 'Actual native OSObject and OSMetaClass prefixes; Legacy leaf layouts and overrides retained. Other virtual bodies remain source dependencies',
              'hardware_verified': False}
    (directory / 'NativeWiFiSupportMetadataTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-core-support-metadata-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-support-metadata-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record



def core_leaf_metadata_bindings(source: Path, kernel: Path, directory: Path, *,
                                native_imports: CoreNativeImports | None = None) -> dict:
    """Rebuild the recovered OSObject leaf tables over the actual native prefix."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    layout = json.loads((driver / 'CoreLeafMetadataLayout.json').read_text())
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    parent = classes['OSObject']
    assert parent['instance_size'] == 16 and len(parent['slots']) == 15
    assert classes['OSMetaClass']['instance_size'] == 40
    assert len(classes['OSMetaClass']['slots']) == 14
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings, methods, tables, counts = {}, set(), [], {}

    def native(address: int) -> str:
        name = names.get(address, f'_n51_wifi_leaf_parent_native_{address:x}')
        bindings[name] = address
        return name

    def legacy(address: str) -> str:
        entry = int(address, 0)
        name = f'_n51_wifi_core_code_{entry:x}'
        methods.add(name)
        return name

    def emit_table(address: str, entries: list[str]) -> None:
        name = f'_n51_wifi_core_data_{int(address, 0):x}'
        tables.extend(['.section __DATA_CONST,__const', '.p2align 3', '.globl ' + name,
                       name + ':', '.quad 0, 0'])
        tables.extend('.quad ' + entry for entry in entries)

    image = native_imports.image
    meta_prefix = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    for name, record in layout['classes'].items():
        slots = [native(address) for address in parent['slots']]
        for old, address in record['prefix_overrides'].items():
            index = int(old)
            assert index in (0, 1, 7, 12, 13)
            slots[index + (index >= 12)] = legacy(address)
        slots.extend(legacy(address) for address in record['tail'])
        assert len(slots) == record['reference_virtual_count'] + 1
        meta = [native(address) for address in meta_prefix]
        assert set(record['meta_overrides']) == {'0', '1', '13'}
        for index, address in record['meta_overrides'].items():
            meta[int(index)] = legacy(address)
        emit_table(record['reference_vtable'], slots)
        emit_table(record['reference_meta_vtable'], meta)
        counts[name] = {'instance_bytes': record['instance_bytes'],
                        'instance_virtuals': len(slots), 'meta_virtuals': len(meta)}
    for entry in json.loads((driver / 'CoreLeafMetadataImports.json').read_text()).values():
        assert not entry.get('provider')
        bindings[entry['symbol']] = native_imports.address(entry)
    bindings['__ZN8OSObject10gMetaClassE'] = exports['__ZN8OSObject10gMetaClassE']
    record = {'provider_sha256': digest, 'classes': counts,
              'symbols': {n: hex(a) for n, a in bindings.items()},
              'referenced_source_methods': sorted(methods),
              'scope': 'Actual native OSObject and OSMetaClass prefixes; Legacy leaf layouts and overrides retained. Other virtual bodies remain source dependencies',
              'hardware_verified': False}
    (directory / 'NativeWiFiLeafMetadataTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-core-leaf-metadata-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-leaf-metadata-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_support_methods_bindings(source: Path, kernel: Path, directory: Path, *,
                                  native_imports: CoreNativeImports | None = None) -> dict:
    """Bind the recovered leaf virtual methods and their qualified base calls."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    proof = json.loads((driver / 'CoreSupportMethodsABIProof.json').read_text())
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    for name, record in proof['native_classes'].items():
        assert classes[name]['instance_size'] == record['instance_bytes']
        assert len(classes[name]['slots']) == record['virtual_slots'][1]
    for owner in ('IO80211Interface', 'CCLogPipe'):
        assert classes[owner]['slots'][4:6] == classes['OSObject']['slots'][4:6]
    for entry in proof['qualified_native_targets'].values():
        assert classes['OSObject']['slots'][entry['native_slot']] == abi['symbols'][entry['symbol']]
    bindings, dependencies = {}, []
    for filename in ('CoreSupportMethodsImports.json', 'CoreSupportMethodsNativeData.json',
                     'CoreSupportMethodsDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            if entry.get('provider'):
                dependencies.append(entry)
            else:
                bindings[entry['symbol']] = native_imports.address(entry)
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': dependencies,
              'scope': 'Recovered support-class virtual bodies and actual native OSObject base calls; other helpers/data remain source dependencies',
              'hardware_verified': False}
    (directory / 'wifi-core-support-methods-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-support-methods-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_helpers_bindings(source: Path, kernel: Path, directory: Path, *,
                          native_imports: CoreNativeImports | None = None) -> dict:
    """Bind recovered support helpers to the selected native provider."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    proof = json.loads((driver / 'CoreHelpersABIProof.json').read_text())
    for name, layout in proof['native_classes'].items():
        assert classes[name]['instance_size'] == layout['instance_bytes']
        assert len(classes[name]['slots']) == layout['virtual_slots'][1]
    bindings, dependencies = {}, []
    for filename in ('CoreHelpersImports.json', 'CoreHelpersNativeData.json', 'CoreHelpersDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            if entry.get('provider'):
                dependencies.append(entry)
            else:
                bindings[entry['symbol']] = native_imports.address(entry)
    bindings['___stack_chk_guard'] = abi['symbols']['___stack_chk_guard']
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': dependencies,
              'scope': 'Recovered support-helper bodies; class metadata, remaining methods/data and unreviewed APIs remain dependencies',
              'hardware_verified': False}
    (directory / 'wifi-core-helpers-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-helpers-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record



def core_virtual_methods_bindings(source: Path, kernel: Path, directory: Path, *,
                                  native_imports: CoreNativeImports | None = None) -> dict:
    """Bind restored Legacy VIF methods to the proved native parent contracts."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source,ios14=True,ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    proof = json.loads((driver / 'CoreVirtualMethodsABIProof.json').read_text())
    capture = native_imports.capture_log_layout
    for name, layout in proof['native_classes'].items():
        if name == 'CCLogStream' and capture:
            continue  # capture_log_layout verifies the selected stream policy getter.
        assert classes[name]['instance_size'] == layout['instance_bytes']
        assert len(classes[name]['slots']) == layout['virtual_slots'][1]
    parent = classes['IO80211P2PInterface']
    if capture or native_imports.image.darwin_version.startswith('Darwin Kernel Version 20.'):
        vif = classes[parent['super']]
        assert vif['name'] == 'IO80211VirtualInterface' and len(parent['slots']) == len(vif['slots'])
        assert parent['instance_size'] == vif['instance_size']
    else:
        assert parent['instance_size'] == 544 and len(parent['slots']) == 193
    bindings, dependencies = {}, []
    for filename in ('CoreVirtualMethodsImports.json', 'CoreVirtualMethodsNativeData.json', 'CoreVirtualMethodsDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            if entry.get('provider'):
                dependencies.append(entry)
            else:
                bindings[entry['symbol']] = native_imports.address(entry)
    bindings['___stack_chk_guard'] = abi['symbols']['___stack_chk_guard']
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': dependencies,
              'scope': 'Recovered APSTA and Proximity method bodies over native P2P; other helpers, lifecycle bodies, data and unreviewed APIs remain source dependencies',
              'hardware_verified': False}
    (directory / 'wifi-core-virtual-methods-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-virtual-methods-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_auxiliary_bindings(source: Path, kernel: Path, directory: Path, *,
                            native_imports: CoreNativeImports | None = None) -> dict:
    """Bind restored Core support helpers to their proved native contracts."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    proof = json.loads((driver / 'CoreAuxiliaryABIProof.json').read_text())
    capture = native_imports.capture_log_layout
    for name, layout in proof['native_classes'].items():
        if capture and name == 'CCLogStream':
            continue
        if name != 'CCLogPipe':
            assert classes[name]['instance_size'] == layout['instance_bytes']
        assert len(classes[name]['slots']) == layout['virtual_slots'][1]
    # The sole CCLogPipe call in this unit uses the inherited startPipe
    # virtual. Allocation and all access to the pipe's storage stay native.
    start_pipe = proof['native_virtuals']['CCLogPipe']['167']['native_slot']
    inherited_pipe = classes['CCDataPipe'] if capture else classes['CCPipe']
    assert classes['CCLogPipe']['slots'][start_pipe] == inherited_pipe['slots'][start_pipe]
    parent = classes['IO80211P2PInterface']
    vif = json.loads((driver / 'CoreVirtualMetadataLayout.json').read_text())
    if capture:
        native_vif = classes['IO80211VirtualInterface']
        assert parent['super'] == native_vif['name'] and len(parent['slots']) == len(native_vif['slots'])
    else:
        assert len(parent['slots']) == vif['parent_virtuals'][1]
    association = native_imports.association_completion
    bindings, dependencies = {}, []
    channel_update = native_imports.native_channel_update
    if channel_update:
        bindings['_n51_wifi_family_native_update_channels14'] = channel_update['entry']
    for filename in ('CoreAuxiliaryImports.json', 'CoreAuxiliaryNativeData.json', 'CoreAuxiliaryDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            if association and entry.get('restored_association'):
                continue
            entry = native_imports.selected_import(entry)
            if entry.get('provider'):
                dependencies.append(entry)
            else:
                bindings[entry['symbol']] = native_imports.address(entry)
    if association:
        bindings['_n51_wifi_family_native_complete_association'] = association['entry']
    power = json.loads((driver / 'PowerStatisticsABI.json').read_text())['native_monitor']['native_binding']
    bindings[power['symbol']] = native_imports.address(power)
    power_layout = native_imports.power_statistics_layout(bindings[power['symbol']])
    write_power_statistics_header(power_layout, directory / 'NativeWiFiPowerStatistics.h')
    bindings['___stack_chk_guard'] = abi['symbols']['___stack_chk_guard']
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'power_statistics': power_layout,
              'source_dependencies': dependencies,
              'scope': 'Recovered Core support and VIF helpers; remaining methods, data and native/family adapters remain source dependencies',
              'hardware_verified': False}
    if association:
        record['association_completion'] = {key: hex(value) if key != 'primary_interface_slot' else value
                                            for key, value in association.items()}
    (directory / 'wifi-core-auxiliary-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-auxiliary-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_private_bindings(source: Path, kernel: Path, directory: Path, *,
                          native_imports: CoreNativeImports | None = None) -> dict:
    """Bind reviewed private-Core imports; unresolved ABI work stays explicit."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = native_imports.classes
    controller = classes['IO80211Controller']
    p2p, vif = (classes[name] for name in ('IO80211P2PInterface', 'IO80211VirtualInterface'))
    assert controller['super'] == 'IOEthernetController'
    assert native_imports.controller_slot(297) == len(controller['slots']) - 1
    assert p2p['super'] == vif['name'] and vif['super'] == 'IOService'
    assert len(p2p['slots']) == len(vif['slots'])
    state = native_imports.interface_layout[2]
    if state:
        # The last inherited word points to the native VIF state. The Legacy
        # subclasses place their private tail after that inherited word.
        assert p2p['instance_size'] == vif['instance_size'] == state + 8
        assert all(p2p['slots'][slot] == vif['slots'][slot]
                   for slot in native_imports.virtual_interface_prefix_slots.values())
    bindings, dependencies = {}, []
    for filename in ('CorePrivateImports.json', 'CorePrivateNativeData.json', 'CorePrivateDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            entry = native_imports.selected_import(entry)
            if entry.get('provider'):
                dependencies.append(entry)
            else:
                bindings[entry['symbol']] = native_imports.address(entry)
    bindings['___stack_chk_guard'] = abi['symbols']['___stack_chk_guard']
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': dependencies,
              'scope': 'Recovered private Core bodies; unreviewed native calls and missing support/data implementations are not bound',
              'hardware_verified': False}
    (directory / 'wifi-core-private-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-private-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_startup_bindings(source: Path, kernel: Path, directory: Path, *,
                          native_imports: CoreNativeImports | None = None) -> dict:
    """Bind remaining main Core methods to reviewed native parents, APIs and globals."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    controller = classes['IO80211Controller']
    assert controller['super'] == 'IOEthernetController'
    assert native_imports.controller_slot(297) == len(controller['slots']) - 1
    assert classes['IOUserClient']['instance_size'] == 216 and len(classes['IOUserClient']['slots']) == 186
    for owner, slot, name in (
        ('OSArray', 18, '__ZNK7OSArray8getCountEv'),
        ('OSArray', 35, '__ZNK7OSArray9getObjectEj'),
        ('OSNumber', 20, '__ZNK8OSNumber18unsigned16BitValueEv'),
        ('OSNumber', 21, '__ZNK8OSNumber18unsigned32BitValueEv'),
        ('OSSymbol', 25, '__ZNK8OSSymbol9isEqualToEPKS_'),
        ('IOService', 147, '__ZN9IOService19registerPowerDriverEPS_P14IOPMPowerStatem'),
    ):
        assert classes[owner]['slots'][slot] == abi['symbols'][name]
    bindings, dependencies = {}, []
    for filename in ('CoreStartupImports.json', 'CoreStartupNativeData.json', 'CoreStartupDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            entry = native_imports.selected_import(entry)
            if entry.get('provider'):
                dependencies.append(entry)
            else:
                address = native_imports.address(entry)
                if 'native_parent_slot' in entry:
                    assert controller['slots'][native_imports.controller_slot(entry['native_parent_slot'])] == address
                bindings[entry['symbol']] = address
    bindings['___stack_chk_guard'] = abi['symbols']['___stack_chk_guard']
    image = native_imports.image
    # Both setter bodies return whether the ifnet was unattached and use the
    # same expansion-field store on that path.
    expansion = (0xf9404808, 0xb4000068, 0x52800000, 0xd65f03c0,
                 0xf9408408, 0xb9011901, 0x52800020, 0xd65f03c0)
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
        expansion = (0xf9404808, 0xb5000068, 0xf9408409, 0xb9011921,
                     0xf100011f, 0x1a9f17e0, 0xd65f03c0)
    assert canonical_moves(image.read(bindings['_n51_wifi_native_interface_set_expansion280'], len(expansion) * 4)) == struct.pack(
        f'<{len(expansion)}I', *expansion)
    # The disconnect predicate only tests equality. Darwin 20 swaps the two
    # operands while keeping the original notification and flag update.
    disconnect = struct.unpack('<11I', canonical_moves(image.read(bindings['_n51_wifi_native_interface_trigger_disconnect'], 44)))
    assert disconnect[1] in (0x6b08003f, 0x6b01011f)
    assert disconnect[:1] + disconnect[2:] == (
        0x394b8008, 0x54000041, 0xd65f03c0, 0x390b8001, 0xf9400008,
        0xf942c103, 0x52800081, 0x72bfe001, 0xd2800002, 0xd61f0060)
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': dependencies,
              'scope': 'Remaining main Core bodies and reviewed native dependencies; support classes/callbacks and complete driver closure remain required',
              'hardware_verified': False}
    (directory / 'wifi-core-startup-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-startup-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_interfaces_bindings(source: Path, kernel: Path, directory: Path, *,
                             native_imports: CoreNativeImports | None = None) -> dict:
    """Bind interface factories to the native P2P constructor, preserving Legacy subclasses."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    parent = next(c for c in abi['classes'] if c['name'] == 'IO80211P2PInterface')
    layout = json.loads((driver / 'CoreVirtualMetadataLayout.json').read_text())
    if native_imports.interface_layout[2]:
        vif = native_imports.classes['IO80211VirtualInterface']
        assert parent['super'] == vif['name'] and len(parent['slots']) == len(vif['slots'])
        assert native_imports.capture_buffer['vif_state'] == native_imports.interface_layout[2]
    else:
        assert len(parent['slots']) == layout['parent_virtuals'][1]
    image = native_imports.image
    regions, _ = image.regions('com.apple.iokit.IO80211Family')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV19IO80211P2PInterface'])
    bindings, dependencies = {}, []
    for filename in ('CoreInterfacesImports.json', 'CoreInterfacesDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            if entry.get('provider'):
                dependencies.append(entry)
            else:
                bindings[entry['symbol']] = native_imports.address(entry)
    assert bindings['_n51_wifi_interface_parent_c2'] == c2
    bindings['___stack_chk_guard'] = abi['symbols']['___stack_chk_guard']
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': dependencies,
              'native_p2p_constructor': hex(c2), 'native_p2p_destructor': hex(d2),
              'scope': 'Native P2P construction and kernel APIs; Legacy subclass metadata, tables and remaining bodies still required',
              'hardware_verified': False}
    (directory / 'wifi-core-interfaces-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-interfaces-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_services_bindings(source: Path, kernel: Path, directory: Path, *,
                           native_imports: CoreNativeImports | None = None) -> dict:
    """Bind reviewed service APIs; unresolved Legacy implementations stay external."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    for name, size in (('OSObject', 16), ('IOWorkLoop', 72), ('IOCommandGate', 80), ('OSOrderedSet', 72)):
        assert classes[name]['instance_size'] == size
    for owner, slot, name in (
        ('IOCommandGate', 29, '__ZN13IOCommandGate9runActionEPFiP8OSObjectPvS2_S2_S2_ES2_S2_S2_S2_'),
        ('IOWorkLoop', 18, '__ZNK10IOWorkLoop8onThreadEv'),
        ('IOWorkLoop', 19, '__ZNK10IOWorkLoop6inGateEv'),
        ('OSOrderedSet', 18, '__ZNK12OSOrderedSet8getCountEv'),
        ('OSOrderedSet', 37, '__ZNK12OSOrderedSet9getObjectEj'),
    ):
        assert classes[owner]['slots'][slot] == abi['symbols'][name]
    bindings, dependencies = {}, []
    for filename in ('CoreServicesImports.json', 'CoreServicesDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            if entry.get('provider'):
                dependencies.append(entry)
            else:
                bindings[entry['symbol']] = native_imports.address(entry)
    bindings['___stack_chk_guard'] = abi['symbols']['___stack_chk_guard']
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': dependencies,
              'scope': 'Recovered main Core service bodies; remaining Legacy helpers, classes and global initializers still required',
              'hardware_verified': False}
    (directory / 'wifi-core-services-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-services-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_control_bindings(source: Path, kernel: Path, directory: Path, *,
                          native_imports: CoreNativeImports | None = None) -> dict:
    """Bind control-path kernel calls; retain unverified interface message APIs as dependencies."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    for name, size, count in (('IOService', 136, 168), ('OSData', 40, 34), ('IOCommandGate', 80, 35)):
        assert classes[name]['instance_size'] == size and len(classes[name]['slots']) == count
    bindings, dependencies = {}, []
    for entry in json.loads((driver / 'CoreControlImports.json').read_text()).values():
        if entry.get('provider'):
            dependencies.append(entry)
        else:
            bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('_gIOServicePlane', '__ZN6OSData10gMetaClassE'):
        bindings[name] = abi['symbols'][name]
    assert classes['OSData']['slots'][28] == abi['symbols']['__ZNK6OSData14getBytesNoCopyEjj']
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': dependencies,
              'scope': 'Kernel APIs and parent prefixes; Legacy virtual postMessage is defined by CoreFamilyVirtualEvents, while primary postMessage and virtual debug still require compatibility implementations',
              'hardware_verified': False}
    (directory / 'wifi-core-control-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-control-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_dispatch_bindings(source: Path, kernel: Path, directory: Path, *,
                           native_imports: CoreNativeImports | None = None) -> dict:
    """Bind Core forwarding to the actual native Controller parent entries."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True), inspect_classes(source, kernel, directory))
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    slot_map = json.loads((ROOT / 'drivers/wifi/IO80211ABI.json').read_text())['IO80211Controller']['slot_correspondence']
    bindings = {}
    for entry in json.loads((driver / 'CoreDispatchImports.json').read_text()).values():
        old, native = entry['old_parent_slot'], entry['native_parent_slot']
        assert slot_map[str(old)]['native_slot'] == native
        bindings[entry['symbol']] = native_imports.address(entry)
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'source_dependencies': [],
              'error_conversion': 'Use restored Legacy converters; native mappings differ in12 cases for each API',
              'hardware_verified': False}
    (directory / 'wifi-core-dispatch-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-dispatch-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_lifecycle_bindings(source: Path, kernel: Path, directory: Path, *,
                            native_imports: CoreNativeImports | None = None) -> dict:
    """Bind original Core lifecycle calls to the selected native parent and APIs."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    parent = classes['IO80211Controller']
    bindings, dependencies = {}, []
    for entry in json.loads((driver / 'CoreLifecycleImports.json').read_text()).values():
        if entry.get('provider'):
            dependencies.append(entry)
        else:
            bindings[entry['symbol']] = native_imports.address(entry)
    for method, slot in (('free', 14), ('init', 21), ('stop', 87)):
        assert bindings['_n51_wifi_core_parent_' + method] == parent['slots'][native_imports.controller_slot(slot)]
    # All secondary object accesses are superclass calls, with no private fields.
    for name, size, slots in (('IOService', 136, 168), ('IOWorkLoop', 72, 35),
                              ('IOTimerEventSource', 96, 43), ('OSObject', 16, 15)):
        assert classes[name]['instance_size'] == size and len(classes[name]['slots']) == slots
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'remaining_dependencies': dependencies, 'hardware_verified': False}
    (directory / 'wifi-core-lifecycle-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-lifecycle-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def primary_scan_metric_layout(native_imports: CoreNativeImports) -> dict:
    image = native_imports.image
    if image.darwin_version.startswith('Darwin Kernel Version 20.'):
        regions, _ = image.regions('com.apple.iokit.IO80211Family')
        text = [(start, image.read(start, size)) for start, size in regions]
        entry, = match_instructions(text,
            'a9bd57f6 a9014ff4 a9027bfd 910083fd aa0203f3 aa0103f4 aa0003f5 f9400008 '
            'f9400108/ffc003ff d63f0100 b4000000/ff00001f f94002a8 f9400108/ffc003ff '
            'aa1503e0 d63f0100 f9400000/ffc003ff b4000000/ff00001f b9400008/ffc003ff '
            '71000d1f 54000000/ff00001f 94000000/fc000000 14000000/fc000000')
        getter = (image.word(entry + 32) >> 10 & 4095) * 8
        monitor = (image.word(entry + 60) >> 10 & 4095) * 8
        metric = (image.word(entry + 68) >> 10 & 4095) * 4
        restore = branch_target(entry + 80, image.word(entry + 80))
        vif = branch_target(entry + 84, image.word(entry + 84))
        assert getter == native_imports.controller_slot(255) * 8
        assert image.word(entry + 32) == image.word(entry + 48)
        assert image.word(restore + 20) & 0xffc07fff == 0x29402015
        assert metric == (image.word(restore + 20) >> 15 & 127) * 4
        assert metric == (image.word(restore + 24) >> 10 & 4095) * 4
        assert image.read(vif + 8, 16) == struct.pack('<4I', 0xaa1403e1, 0x52800002,
                                                    0xd2800003, 0xaa1303e4)
        assert image.word(vif + 24) & 0xfc000000 == 0x94000000
        assert image.word(vif + 28) & 0xffc003ff == 0xf94002a0
        return {'PRIMARY_GETTER': getter, 'PRIMARY_MONITOR': monitor,
                'PRIMARY_SCAN_METRIC': metric, 'PRIMARY_SCAN_VIF': (image.word(vif) >> 10 & 4095) * 8,
                'PRIMARY_SCAN_VIF_SECOND': (image.word(vif + 28) >> 10 & 4095) * 8}
    if not image.darwin_version.startswith('Darwin Kernel Version 21.'):
        return {}
    regions, _ = image.regions('com.apple.iokit.IO80211Family')
    text = [(start, image.read(start, size)) for start, size in regions]
    caller = ('a9bd57f6 a9014ff4 a9027bfd 910083fd aa0203f3 aa0103f4 aa0003f5 f9400008 '
              'f9400108/ffc003ff d63f0100 b40001a0 f94002a8 f9400108/ffc003ff aa1503e0 '
              'd63f0100 f9400000/ffc003ff b40002e0 f9400008/ffc003ff b9400108/ffc003ff '
              '71000d1f 54000260 94000000/fc000000 14000000/fc000000')
    sites = match_instructions(text, caller)
    if len(sites) != 1:
        raise ValueError('Wi-Fi Core ABI: primary scan metric caller absent or ambiguous')
    entry = sites[0]
    getter = (image.word(entry + 32) >> 10 & 4095) * 8
    monitor = (image.word(entry + 60) >> 10 & 4095) * 8
    state = (image.word(entry + 68) >> 10 & 4095) * 8
    metric = (image.word(entry + 72) >> 10 & 4095) * 4
    restore = branch_target(entry + 84, image.word(entry + 84))
    vif = branch_target(entry + 88, image.word(entry + 88))
    restore_body = ('a9bd57f6 a9014ff4 a9027bfd 910083fd aa0003f3 f9400008/ffc003ff '
                    '29402515/ffc07fff b9000109/ffc003ff f9400114/ffc003ff f9400100/ffc003ff')
    vif_call = ('f94002a0/ffc003ff b40000c0 aa1403e1 52800002 d2800003 aa1303e4 94000000/fc000000')
    classes = native_imports.classes
    if (getter != native_imports.controller_slot(255) * 8
            or image.word(entry + 32) != image.word(entry + 48)
            or monitor + 8 > classes['IO80211Interface']['instance_size']
            or state + 8 != classes['IO80211InterfaceMonitor']['instance_size']
            or not match_instructions([(restore, image.read(restore, 40))], restore_body)
            or state != (image.word(restore + 20) >> 10 & 4095) * 8
            or metric != (image.word(restore + 24) >> 15 & 127) * 4
            or metric != (image.word(restore + 28) >> 10 & 4095) * 4
            or not match_instructions([(vif, image.read(vif, 28))], vif_call)):
        raise ValueError('Wi-Fi Core ABI: primary scan metric clients disagree')
    return {'PRIMARY_GETTER': getter, 'PRIMARY_MONITOR': monitor, 'PRIMARY_MONITOR_STATE': state,
            'PRIMARY_SCAN_METRIC': metric, 'PRIMARY_SCAN_VIF': (image.word(vif) >> 10 & 4095) * 8}


def legacy_primary_interface_bindings(native_imports: CoreNativeImports) -> dict | None:
    """Recover the retained legacy interface lifecycle's Darwin 21 boundaries."""
    image = native_imports.image
    if not image.darwin_version.startswith('Darwin Kernel Version 21.'):
        return None
    classes = native_imports.classes
    controller = classes['IO80211Controller']['slots']
    # These are the inherited IONetworkController methods, before the WLAN tail.
    for slot, words in ((214, (0x52800000, 0xd65f03c0)),
                        (215, (0xd65f03c0,)),
                        (216, (0xd2800000, 0xd65f03c0))):
        assert image.read(controller[slot], 4 * len(words)) == struct.pack(f'<{len(words)}I', *words)
    getter = controller[native_imports.controller_slot(255)]
    load, page, add, cast = struct.unpack('<4I', image.read(getter, 16))
    assert load & 0xffc003ff == 0xf9400000
    assert adrp_target(getter + 4, page) + (add >> 10 & 4095) == native_imports.exports['__ZN16IO80211Interface10gMetaClassE']
    # IO80211Interface still has its native init(IONetworkController*) override.
    interface = classes['IO80211Interface']
    assert interface['super'] == 'IOEthernetInterface'
    assert interface['slots'][169] != classes['IOEthernetInterface']['slots'][169]
    network = classes['IOEthernetController']['slots']
    return {
        'primary_offset': (load >> 10 & 4095) * 8,
        'getter': getter,
        'interface_init': interface['slots'][169],
        'overrides': {214: '_n51_wifi_legacy_attach_interface',
                      215: '_n51_wifi_legacy_detach_interface',
                      216: '_n51_wifi_legacy_create_interface'},
        'symbols': {'_n51_wifi_network_attach_interface': network[214],
                    '_n51_wifi_network_detach_interface': network[215],
                    '__ZN16IO80211Interface10gMetaClassE': interface['meta_object']},
    }


def core_metadata_bindings(source: Path, kernel: Path, directory: Path, *,
                           native_imports: CoreNativeImports | None = None) -> dict:
    """Build the full Legacy Core table over the native Controller prefix."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    layout = json.loads((driver / 'CoreVTable.json').read_text())
    controller_abi = json.loads((ROOT / 'drivers/wifi/IO80211ABI.json').read_text())
    digest = native_imports.digest
    parent = next(c for c in abi['classes'] if c['name'] == 'IO80211Controller')
    instance_bytes = parent['instance_size'] + layout['instance_bytes'][0] - layout['parent_bytes'][0]
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_core_parent_native_{address:x}')
        bindings[name] = address
        return name

    slot_map = {int(i): native_imports.controller_slot(x['native_slot'])
                for i, x in controller_abi['IO80211Controller']['slot_correspondence'].items()}
    # Leave the newer inherited getWorkLoop trampoline in place. Native VIF
    # calls use its target directly, so override that actual getter.
    slot_map[110] = native_imports.workloop_slot('IO80211Controller')
    assert set(slot_map) == set(range(288)) and len(set(slot_map.values())) == 288
    assert slot_map[273] == native_imports.controller_slot(278) and slot_map[274] == native_imports.controller_slot(277)
    image = native_imports.image
    requests = json.loads((driver / 'NativeRequestCommandABI.json').read_text())
    slots = [symbol(address) for address in parent['slots']]
    methods = set()
    request_entries = {255: '_n51_wifi_core_ioctl13'}
    for old, request in requests['request_entries'].items():
        assert slot_map[int(old)] == native_imports.controller_slot(request['native_slot'])
        assert layout['prefix_overrides'][old] == request['body']
        request_entries[int(old)] = request['symbol']
    for old, address in layout['prefix_overrides'].items():
        index = int(old)
        entry = request_entries.get(index, f'_n51_wifi_core_code_{int(address, 0):x}')
        slots[slot_map[index]] = entry
        methods.add(entry)
    legacy_primary = legacy_primary_interface_bindings(native_imports)
    if legacy_primary:
        bindings.update(legacy_primary['symbols'])
        for index, entry in legacy_primary['overrides'].items():
            slots[index] = entry
            methods.add(entry)
    for address in layout['tail']:
        entry = f'_n51_wifi_core_code_{int(address, 0):x}'
        slots.append(entry)
        methods.add(entry)
    assert len(layout['tail']) == 84 and len(slots) == len(parent['slots']) + 84
    meta = [symbol(address) for address in struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))]
    for index, address in layout['meta_overrides'].items():
        meta[int(index)] = f'_n51_wifi_core_code_{int(address, 0):x}'
    tables = ['.section __DATA_CONST,__const', '.p2align 3', '.globl N51_WLAN_CORE_VTABLE',
              'N51_WLAN_CORE_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + entry for entry in slots]
    tables += ['.globl N51_WLAN_CORE_META_VTABLE', 'N51_WLAN_CORE_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + entry for entry in meta]
    regions, _ = image.regions('com.apple.iokit.IO80211Family')
    c2, d2 = constructor(image, regions, exports['__ZTV17IO80211Controller'])
    for entry in json.loads((driver / 'CoreMetadataImports.json').read_text()).values():
        assert not entry.get('provider')
        bindings[entry['symbol']] = native_imports.address(entry)
    assert bindings['_n51_wifi_core_parent_c2'] == c2 and bindings['_n51_wifi_core_parent_d2'] == d2
    bindings['__ZN17IO80211Controller10gMetaClassE'] = exports['__ZN17IO80211Controller10gMetaClassE']
    primary_id, virtual_id, state_offset = native_imports.interface_layout
    # getName reads the field immediately before the ID from the same storage.
    get_name = native_imports.virtual_accessors['name']
    name_field = image.word(get_name + (4 if state_offset else 0)) >> 10 & 4095
    tx_status = write_tx_status_layout(image, directory)
    primary_scan = primary_scan_metric_layout(native_imports)
    primary_snapshot = (json.loads((driver / 'NativePrimaryEventsABI.json').read_text())
                        ['ios15_primary_events']['snapshot_parser']['fields']
                        if image.darwin_version.startswith('Darwin Kernel Version 21.') else {})
    primary_transport = native_imports.primary_event_transport
    primary_backend = (f'#define N51_WLAN_PRIMARY_BACKEND_EVENT_METHOD {primary_transport["method"]}\n'
                       if primary_transport else '')
    primary_scan_state = ('#define N51_WLAN_PRIMARY_NATIVE_SCAN_STATE 1\n'
                          if image.darwin_version.startswith(('Darwin Kernel Version 20.', 'Darwin Kernel Version 21.')) else '')
    inline_scan_result = ('#define N51_WLAN_NATIVE_INLINE_SCAN_RESULT 1\n'
                          if image.darwin_version.startswith('Darwin Kernel Version 21.') else '')
    channel_update = ('#define N51_WLAN_NATIVE_CHANNEL_UPDATE 1\n'
                      if native_imports.native_channel_update else '')
    primary_peer_event = ''
    if primary_transport and 'peer_event' in primary_transport:
        peer = primary_transport['peer_event']
        assert peer['vif'] == primary_scan['PRIMARY_SCAN_VIF']
        primary_peer_event = (f'#define N51_WLAN_PRIMARY_PEER_EVENT_BACKEND {peer["backend"]}\n'
                              f'#define N51_WLAN_PRIMARY_PEER_EVENT_METHOD {peer["method"]}\n')
    association = '#define N51_WLAN_NATIVE_ASSOCIATION_COMPLETION 1\n' if native_imports.association_completion else ''
    debug_method = 8 * native_imports.vif_debug_list[0] if native_imports.vif_debug_list else 0
    legacy_primary_layout = (f'#define N51_WLAN_LEGACY_PRIMARY_INTERFACE_OFFSET {legacy_primary["primary_offset"]}\n'
                             if legacy_primary else '')
    (directory / 'NativeWiFiCoreLayout.h').write_text(
        f'#define N51_WLAN_CORE_BYTES {instance_bytes}\n'
        f'#define N51_WLAN_PRIMARY_ID {primary_id}\n#define N51_WLAN_VIRTUAL_ID {virtual_id}\n'
        f'#define N51_WLAN_VIRTUAL_NAME {name_field}\n'
        f'#define N51_WLAN_VIRTUAL_STAGED_DEBUG_METHOD {debug_method}\n'
        f'#define N51_WLAN_VIRTUAL_STATE {state_offset}\n' +
        association + primary_backend + primary_scan_state + inline_scan_result + primary_peer_event + channel_update + legacy_primary_layout +
        ''.join(f'#define N51_WLAN_PRIMARY_SNAPSHOT_{key} {value}\n' for key, value in primary_snapshot.items()) +
        ''.join(f'#define N51_WLAN_{key} {value}\n' for key, value in primary_scan.items()) +
        ranging_result_definitions(native_imports.ranging_result))
    (directory / 'NativeWiFiCoreTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-core-metadata-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {'provider_sha256': digest, 'instance_bytes': instance_bytes, 'virtual_count': len(slots),
              'legacy_primary_interface': legacy_primary,
              'tx_status': tx_status,
              'primary_event_transport': primary_transport,
              'primary_snapshot': primary_snapshot,
              'meta_virtual_count': len(meta), 'symbols': {n: hex(a) for n, a in bindings.items()},
              'referenced_core_methods': sorted(methods),
              'scope': 'Actual Core metadata and complete virtual table description; unresolved method bodies remain source dependencies',
              'hardware_verified': False}
    (directory / 'wifi-core-metadata-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def device_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    abi = inspect_classes(source, kernel, directory)
    classes = {c['name']: c for c in abi['classes']}
    image = _wifi_provider(source, ios15=True)
    reference = json.loads((ROOT / 'drivers/wifi/AppleBCMWLANHSICDevice/Sources.json').read_text())
    parent = classes[reference['parent']]
    assert parent['instance_size'] == 168 and len(parent['slots']) == 171
    exports = abi['symbols']
    names = {a: n for n, a in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        if address in names:
            return names[address]
        name = f'_n51_wifi_native_{address:x}'
        bindings[name] = address
        return name

    regions, _ = image.regions('com.apple.driver.usb.AppleUSBHostCompositeDevice')
    c2, d2 = constructor(image, regions, exports['__ZTV27AppleUSBHostCompositeDevice'])
    bindings['_n51_wifi_usb_composite_c2'] = c2
    bindings['_n51_wifi_usb_composite_d2'] = d2
    for name in ('__ZTV27AppleUSBHostCompositeDevice',
                 '__ZN27AppleUSBHostCompositeDevice10gMetaClassE'):
        bindings[name] = exports[name]
    tables = ['.section __DATA_CONST,__const', '.p2align 3',
              '.globl N51_WLAN_DEVICE_VTABLE', 'N51_WLAN_DEVICE_VTABLE:', '.quad 0, 0']
    slots = [symbol(a) for a in parent['slots']]
    for index, address in reference['instance_overrides'].items():
        i = int(index)
        i += i >= 12
        if i == len(slots):
            slots.append('0')
        slots[i] = '_n51_wlan_device_' + address.removeprefix('0x')
    tables += ['.quad ' + name for name in slots]
    meta = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    meta_slots = [symbol(a) for a in meta]
    for index, address in reference['meta_overrides'].items():
        i = int(index)
        i += i >= 12
        meta_slots[i] = '_n51_wlan_device_' + address.removeprefix('0x')
    tables += ['.p2align 3', 'N51_WLAN_DEVICE_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in meta_slots]
    header = ('/* Generated from the selected USB composite device provider. */\n'
              '#define N51_WLAN_USB_COMPOSITE_C2 _n51_wifi_usb_composite_c2\n'
              '#define N51_WLAN_USB_COMPOSITE_D2 _n51_wifi_usb_composite_d2\n')
    (directory / 'NativeWiFiDevice.h').write_text(header)
    (directory / 'NativeWiFiDeviceTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-device-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'classes': {'AppleUSBHostCompositeDevice': {'size': 168, 'virtual_count': 171},
                    'AppleBCMWLANHSICDevice': {'size': 168, 'virtual_count': len(slots),
                                              'meta_virtual_count': len(meta_slots)}},
        'symbols': {n: hex(a) for n, a in bindings.items()},
        'hardware_verified': False,
    }
    (directory / 'wifi-device-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def shim_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    abi = inspect_classes(source, kernel, directory)
    classes = {c['name']: c for c in abi['classes']}
    image = _wifi_provider(source, ios15=True)
    driver = ROOT / 'drivers/wifi/AppleBCMWLANBusInterfaceHSICShim'
    reference = json.loads((driver / 'Sources.json').read_text())
    service = classes['IOService']
    assert service['instance_size'] == 136 and len(service['slots']) == 168
    # The IOSource overload precedes the endpoint getter. Darwin 21 adds
    # a Pipe overload at slot 57, after all slots used by the shim.
    io_slots = classes['IOUSBHostIOSource']['slots']
    assert len(io_slots) in (36, 37)
    assert image.read(io_slots[-14], 8) == struct.pack('<II', 0xb9404400, 0xd65f03c0)
    pipe_slots = 30 if image.darwin_version.startswith('Darwin Kernel Version 21.') else 29
    expected = {'IOUSBHostInterface': (464, 196), 'IOUSBHostDevice': (336, 219),
                'IOUSBHostPipe': (184, len(io_slots) + pipe_slots), 'IOCommandGate': (80, 35), 'IOWorkLoop': (72, 35)}
    for name, (size, count) in expected.items():
        assert classes[name]['instance_size'] == size and len(classes[name]['slots']) == count
    exports = abi['symbols']
    names = {a: n for n, a in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        if address in names:
            return names[address]
        name = f'_n51_wifi_shim_native_{address:x}'
        bindings[name] = address
        return name

    slots = [symbol(a) for a in service['slots']]
    for index, address in reference['instance_overrides'].items():
        i = int(index)
        i += i >= 12
        slots[i] = '_n51_wifi_shim_code_' + address.removeprefix('0x')
    tables = ['.section __DATA_CONST,__const', '.p2align 3',
              '.globl N51_WLAN_SHIM_VTABLE', 'N51_WLAN_SHIM_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in slots]
    original = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    meta_slots = [symbol(a) for a in original]
    for index, address in reference['meta_overrides'].items():
        i = int(index)
        i += i >= 12
        meta_slots[i] = '_n51_wifi_shim_code_' + address.removeprefix('0x')
    tables += ['.p2align 3', '.globl N51_WLAN_SHIM_META_VTABLE',
               'N51_WLAN_SHIM_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in meta_slots]
    imports = json.loads((driver / 'Imports.json').read_text())
    bindings.update(_bus_imports(image, abi, (entry for entry in imports.values() if not entry.get('provider'))))
    for index in (14, 76, 77, 86, 87, 94, 109):
        bindings[f'_n51_wifi_shim_service_slot_{index}'] = service['slots'][index]
    for name in ('__ZN9IOService10gMetaClassE', '__ZN18IOUSBHostInterface10gMetaClassE',
                 '__ZN12OSDictionary10gMetaClassE'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiShim.h').write_text(
        f'#define N51_SHIM_MEMBER_FUNCTION {member_function_symbol(exports)}\n'
        f'#define N51_SHIM_PIPE_OFFSET(delta) (({len(io_slots)} + (delta)) * 8)\n')
    (directory / 'NativeWiFiShimTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-shim-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'classes': {name: {'size': classes[name]['instance_size'],
                           'virtual_count': len(classes[name]['slots'])}
                    for name in ('IOService', *expected)},
        'instance_size': 232, 'virtual_count': len(slots), 'meta_virtual_count': len(meta_slots),
        'symbols': {n: hex(a) for n, a in bindings.items()},
        'remaining_dependency': 'Recovered AppleBCMWLANCoreLegacy shared logging entry',
        'hardware_verified': False,
    }
    if generated := bus_log_source_layout(driver, directory, CoreNativeImports(image, abi)):
        record['generated_sources'] = generated
    (directory / 'wifi-shim-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def userclient_bindings(source: Path, kernel: Path, directory: Path, *,
                        native_imports: CoreNativeImports | None = None) -> dict:
    """Bind the recovered UserClient; private Legacy Core calls remain unresolved."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    classes = {c['name']: c for c in abi['classes']}
    image = native_imports.image
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    reference = json.loads((driver / 'Sources.json').read_text())
    parent = classes['IOUserClient']
    assert parent['instance_size'] == 216 and len(parent['slots']) == 186
    exports = abi['symbols']
    names = {a: n for n, a in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        if address in names:
            return names[address]
        name = f'_n51_wifi_user_native_{address:x}'
        bindings[name] = address
        return name

    recovered = reference['recovered']['AppleBCMWLANUserClient']
    slots = [symbol(a) for a in parent['slots']]
    for old, address in recovered['instance_overrides'].items():
        old = int(old)
        slots[old + (old >= 12)] = '_n51_wifi_core_code_' + address.removeprefix('0x')
    tables = ['.section __DATA_CONST,__const', '.p2align 3', '.globl N51_WLAN_USER_VTABLE',
              'N51_WLAN_USER_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in slots]
    meta = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    meta_slots = [symbol(a) for a in meta]
    for old, address in recovered['meta_overrides'].items():
        old = int(old)
        meta_slots[old + (old >= 12)] = '_n51_wifi_core_code_' + address.removeprefix('0x')
    tables += ['.p2align 3', 'N51_WLAN_USER_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in meta_slots]
    imports = json.loads((driver / 'UserClientImports.json').read_text())
    for entry in imports.values():
        if entry.get('provider'):
            continue
        name = entry['symbol']
        bindings[name] = native_imports.address(entry)
    # These original pointer cells/direct super calls have been reviewed separately.
    for name in ('__ZTV12IOUserClient', '__ZN12IOUserClient10gMetaClassE',
                 '__ZN12IOUserClient4freeEv', '__ZN9OSBoolean10gMetaClassE',
                 '__ZN6OSData10gMetaClassE', '_gIODTPlane', '__ZN9IOService5startEPS_',
                 '__ZN12IOUserClient12initWithTaskEP4taskPvjP12OSDictionary',
                 '__ZN12IOUserClient14externalMethodEjP25IOExternalMethodArgumentsP24IOExternalMethodDispatchP8OSObjectPv'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiUserClientTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-userclient-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {
        'provider_sha256': native_imports.digest,
        'instance_size': 272, 'virtual_count': len(slots), 'meta_virtual_count': len(meta_slots),
        'symbols': {n: hex(a) for n, a in bindings.items()},
        'remaining_dependencies': [entry for entry in imports.values() if entry.get('provider')]
                                + [{'symbol': '_n51_wifi_core_data_fffffff0088e4840',
                                    'provider': 'com.apple.driver.AppleBCMWLANCoreLegacy'}],
        'hardware_verified': False,
    }
    (directory / 'wifi-userclient-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def command_queue_bindings(source: Path, kernel: Path, directory: Path, *,
                           native_imports: CoreNativeImports | None = None) -> dict:
    """Bind the restored OSObject queue and its opaque native lock resources."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_queue_native_{address:x}')
        bindings[name] = address
        return name

    parent = next(c for c in abi['classes'] if c['name'] == 'OSObject')
    assert parent['instance_size'] == 16 and len(parent['slots']) == 15
    slots = [symbol(address) for address in parent['slots']]
    for index, name in {
        0: '_n51_wifi_core_code_fffffff008052d34',
        1: '_n51_wifi_core_code_fffffff008052d38',
        7: '_n51_wifi_core_code_fffffff008052d50',
        14: '_n51_wifi_core_code_fffffff008052d5c',
    }.items():
        slots[index] = name
    slots.append('_n51_wifi_core_code_fffffff008052de8')
    image = native_imports.image
    meta = [symbol(address) for address in struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))]
    for index, name in {
        0: '_n51_wifi_core_code_fffffff008052f58',
        1: '_n51_wifi_core_code_fffffff008052f5c',
        13: '_n51_wifi_core_code_fffffff008052f60',
    }.items():
        meta[index] = name
    tables = ['.section __DATA_CONST,__const', '.p2align 3', 'N51_WLAN_COMMAND_QUEUE_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in slots]
    tables += ['N51_WLAN_COMMAND_QUEUE_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in meta]
    imports = json.loads((driver / 'QueueImports.json').read_text())
    for entry in imports.values():
        assert not entry.get('provider')
        bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN8OSObject10gMetaClassE', '__ZN8OSObject4initEv', '__ZN8OSObject4freeEv'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiCommandQueueTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-command-queue-symbols.txt').write_text(''.join(f'{address:x},{name}\n' for name, address in bindings.items()))
    record = {'provider_sha256': digest, 'instance_size': 88, 'virtual_count': len(slots),
              'meta_virtual_count': len(meta), 'symbols': {name: hex(address) for name, address in bindings.items()},
              'remaining_dependencies': [], 'scope': 'Queue class and named kernel lock/atomic imports; hardware not exercised',
              'hardware_verified': False}
    (directory / 'wifi-command-queue-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def tx_buffer_bindings(source: Path, kernel: Path, directory: Path, *,
                       native_imports: CoreNativeImports | None = None) -> dict:
    """Bind both transmit buffers over the selected native IOCommand prefix."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_tx_buffer_native_{address:x}')
        bindings[name] = address
        return name

    parent = next(c for c in abi['classes'] if c['name'] == 'IOCommand')
    assert parent['instance_size'] == 32 and len(parent['slots']) == 15
    image = native_imports.image
    native_meta = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    layouts = json.loads((driver / 'TxBufferVTables.json').read_text())
    tables, classes = [], {}
    for name, layout in layouts.items():
        assert layout['old_slots'] == 15
        slots = [symbol(address) for address in parent['slots']]
        for old, address in layout['overrides'].items():
            index = int(old)
            slots[index + (index >= 12)] = f'_n51_wifi_core_code_{int(address, 0):x}'
        slots += [f'_n51_wifi_core_code_{int(address, 0):x}' for address in layout['tail']]
        meta = [symbol(address) for address in native_meta]
        for index, address in layout['meta_overrides'].items():
            meta[int(index)] = f'_n51_wifi_core_code_{int(address, 0):x}'
        prefix = 'N51_WLAN_' + name.removeprefix('AppleBCMWLAN').upper()
        tables += ['.section __DATA_CONST,__const', '.p2align 3', '.globl ' + prefix + '_VTABLE',
                   prefix + '_VTABLE:', '.quad 0, 0']
        tables += ['.quad ' + entry for entry in slots]
        tables += ['.globl ' + prefix + '_META_VTABLE', prefix + '_META_VTABLE:', '.quad 0, 0']
        tables += ['.quad ' + entry for entry in meta]
        classes[name] = {'instance_bytes': layout['instance_bytes'], 'virtual_count': len(slots),
                         'meta_virtual_count': len(meta)}
    for entry in json.loads((driver / 'TxBufferImports.json').read_text()).values():
        assert not entry.get('provider')
        bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN9IOCommand10gMetaClassE', '__ZN9IOCommand4initEv', '__ZN8OSObject4freeEv', '_kernel_task'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiTxBufferTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-tx-buffer-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {'provider_sha256': digest, 'classes': classes,
              'symbols': {name: hex(address) for name, address in bindings.items()},
              'remaining_dependencies': [], 'hardware_verified': False}
    (directory / 'wifi-tx-buffer-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record



def taskmaster_bindings(source: Path, kernel: Path, directory: Path, *,
                        native_imports: CoreNativeImports | None = None) -> dict:
    """Bind WorkOrder/Taskmaster and retain the four recovered queue dependencies."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_taskmaster_native_{address:x}')
        bindings[name] = address
        return name

    parents = {c['name']: c for c in abi['classes'] if c['name'] in ('IOCommand', 'OSObject')}
    assert parents['IOCommand']['instance_size'] == 32 and parents['OSObject']['instance_size'] == 16
    assert all(len(c['slots']) == 15 for c in parents.values())
    image = native_imports.image
    native_meta = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    layouts = json.loads((driver / 'TaskmasterVTables.json').read_text())
    tables, classes = [], {}
    for name, layout in layouts.items():
        assert layout['old_slots'] == 15
        parent = parents[layout['parent']]
        slots = [symbol(address) for address in parent['slots']]
        for old, address in layout['overrides'].items():
            index = int(old)
            slots[index + (index >= 12)] = f'_n51_wifi_core_code_{int(address, 0):x}'
        slots += [f'_n51_wifi_core_code_{int(address, 0):x}' for address in layout['tail']]
        meta = [symbol(address) for address in native_meta]
        for index, address in layout['meta_overrides'].items():
            meta[int(index)] = f'_n51_wifi_core_code_{int(address, 0):x}'
        prefix = 'N51_WLAN_' + name.removeprefix('AppleBCMWLAN').upper()
        tables += ['.section __DATA_CONST,__const', '.p2align 3', '.globl ' + prefix + '_VTABLE',
                   prefix + '_VTABLE:', '.quad 0, 0']
        tables += ['.quad ' + entry for entry in slots]
        tables += ['.globl ' + prefix + '_META_VTABLE', prefix + '_META_VTABLE:', '.quad 0, 0']
        tables += ['.quad ' + entry for entry in meta]
        classes[name] = {'instance_bytes': layout['instance_bytes'], 'virtual_count': len(slots),
                         'meta_virtual_count': len(meta)}
    dependencies = []
    for entry in json.loads((driver / 'TaskmasterImports.json').read_text()).values():
        if entry.get('provider'):
            dependencies.append(entry)
            continue
        bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN9IOCommand10gMetaClassE', '__ZN9IOCommand4initEv', '__ZN8OSObject4freeEv', '__ZN8OSObject4initEv', '__ZN8OSObject10gMetaClassE'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiTaskmasterTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-taskmaster-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {'provider_sha256': digest, 'classes': classes,
              'symbols': {name: hex(address) for name, address in bindings.items()},
              'remaining_dependencies': dependencies, 'hardware_verified': False}
    (directory / 'wifi-taskmaster-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def logger_bindings(source: Path, kernel: Path, directory: Path, *,
                    native_imports: CoreNativeImports | None = None) -> dict:
    """Build the recovered80-byte logger over native OSObject and CoreCapture metas."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_logger_native_{address:x}')
        bindings[name] = address
        return name

    layout = json.loads((driver / 'LoggerVTable.json').read_text())
    parent = next(c for c in abi['classes'] if c['name'] == 'OSObject')
    assert parent['instance_size'] == 16 and len(parent['slots']) == 15
    assert layout['instance_bytes'] == 80 and layout['old_slots'] == 15
    slots = [symbol(address) for address in parent['slots']]
    for old, address in layout['overrides'].items():
        index = int(old)
        slots[index + (index >= 12)] = f'_n51_wifi_core_code_{int(address, 0):x}'
    slots += [f'_n51_wifi_core_code_{int(address, 0):x}' for address in layout['tail']]
    image = native_imports.image
    meta = [symbol(address) for address in struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))]
    for index, address in layout['meta_overrides'].items():
        meta[int(index)] = f'_n51_wifi_core_code_{int(address, 0):x}'
    tables = ['.section __DATA_CONST,__const', '.p2align 3', '.globl N51_WLAN_LOGGER_VTABLE',
              'N51_WLAN_LOGGER_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + entry for entry in slots]
    tables += ['.globl N51_WLAN_LOGGER_META_VTABLE', 'N51_WLAN_LOGGER_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + entry for entry in meta]
    dependencies = []
    for entry in json.loads((driver / 'LoggerImports.json').read_text()).values():
        if entry.get('provider'):
            dependencies.append(entry)
        else:
            bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN8OSObject10gMetaClassE', '__ZN8OSObject4initEv', '__ZN8OSObject4freeEv',
                 '__ZN9CCLogPipe10gMetaClassE', '__ZN11CCLogStream10gMetaClassE',
                 '__ZN12CCDataStream10gMetaClassE', '___stack_chk_guard'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiLoggerTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-logger-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {'provider_sha256': digest, 'instance_bytes': 80, 'virtual_count': len(slots),
              'meta_virtual_count': len(meta), 'symbols': {name: hex(address) for name, address in bindings.items()},
              'remaining_dependencies': dependencies, 'hardware_verified': False}
    (directory / 'wifi-logger-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def profiling_bindings(source: Path, kernel: Path, directory: Path, *,
                       native_imports: CoreNativeImports | None = None) -> dict:
    """Build Stopwatch/Histogram tables over the selected native OSObject prefix."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_profiling_native_{address:x}')
        bindings[name] = address
        return name

    parent = next(c for c in abi['classes'] if c['name'] == 'OSObject')
    assert parent['instance_size'] == 16 and len(parent['slots']) == 15
    image = native_imports.image
    native_meta = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    layouts = json.loads((driver / 'ProfilingVTables.json').read_text())
    tables, classes = [], {}
    for name, layout in layouts.items():
        assert layout['old_slots'] == 14
        slots = [symbol(address) for address in parent['slots']]
        for old, address in layout['overrides'].items():
            index = int(old)
            slots[index + (index >= 12)] = f'_n51_wifi_core_code_{int(address, 0):x}'
        meta = [symbol(address) for address in native_meta]
        for index, address in layout['meta_overrides'].items():
            meta[int(index)] = f'_n51_wifi_core_code_{int(address, 0):x}'
        prefix = 'N51_WLAN_' + name.removeprefix('AppleBCMWLAN').upper()
        tables += ['.section __DATA_CONST,__const', '.p2align 3', '.globl ' + prefix + '_VTABLE',
                   prefix + '_VTABLE:', '.quad 0, 0']
        tables += ['.quad ' + entry for entry in slots]
        tables += ['.globl ' + prefix + '_META_VTABLE', prefix + '_META_VTABLE:', '.quad 0, 0']
        tables += ['.quad ' + entry for entry in meta]
        classes[name] = {'instance_bytes': layout['instance_bytes'], 'virtual_count': len(slots),
                         'meta_virtual_count': len(meta)}
    for entry in json.loads((driver / 'ProfilingImports.json').read_text()).values():
        assert not entry.get('provider')
        bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN8OSObject10gMetaClassE', '__ZN8OSObject4initEv', '__ZN8OSObject4freeEv'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiProfilingTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-profiling-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {'provider_sha256': digest, 'classes': classes,
              'symbols': {name: hex(address) for name, address in bindings.items()},
              'remaining_dependencies': [], 'hardware_verified': False}
    (directory / 'wifi-profiling-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def timekeeper_bindings(source: Path, kernel: Path, directory: Path, *,
                        native_imports: CoreNativeImports | None = None) -> dict:
    """Build the restored TimeKeeper's OSObject/meta tables against native13."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_timekeeper_native_{address:x}')
        bindings[name] = address
        return name

    parent = next(c for c in abi['classes'] if c['name'] == 'OSObject')
    assert parent['instance_size'] == 16 and len(parent['slots']) == 15
    slots = [symbol(address) for address in parent['slots']]
    for index, name in {
        0: '_n51_wifi_core_code_fffffff007fecd34',
        1: '_n51_wifi_core_code_fffffff007fecd38',
        7: '_n51_wifi_core_code_fffffff007fecd50',
        14: '_n51_wifi_core_code_fffffff007fecd5c',
    }.items():
        slots[index] = name
    slots.append('_n51_wifi_core_code_fffffff007fecdd0')
    image = native_imports.image
    meta = [symbol(address) for address in struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))]
    for index, name in {
        0: '_n51_wifi_core_code_fffffff007fecee0',
        1: '_n51_wifi_core_code_fffffff007fecee4',
        13: '_n51_wifi_core_code_fffffff007fecee8',
    }.items():
        meta[index] = name
    tables = ['.section __DATA_CONST,__const', '.p2align 3', 'N51_WLAN_TIMEKEEPER_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in slots]
    tables += ['N51_WLAN_TIMEKEEPER_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in meta]
    imports = json.loads((driver / 'TimeKeeperImports.json').read_text())
    for entry in imports.values():
        if not entry.get('provider'):
            bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN8OSObject10gMetaClassE', '__ZN8OSObject4initEv', '__ZN8OSObject4freeEv'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiTimeKeeperTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-timekeeper-symbols.txt').write_text(''.join(f'{address:x},{name}\n' for name, address in bindings.items()))
    record = {'provider_sha256': digest, 'instance_size': 72, 'virtual_count': len(slots),
              'meta_virtual_count': len(meta), 'symbols': {name: hex(address) for name, address in bindings.items()},
              'remaining_dependencies': [entry for entry in imports.values() if entry.get('provider')],
              'scope': 'TimeKeeper and Core synchronizeTime gate; callback scheduling follows original Commander protocol',
              'hardware_verified': False}
    (directory / 'wifi-timekeeper-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def bus_base_bindings(source: Path, kernel: Path, directory: Path, *,
                      native_imports: CoreNativeImports | None = None) -> dict:
    """Keep the Legacy bus's private layout and replace its IOService prefix."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_bus_base_native_{address:x}')
        bindings[name] = address
        return name

    classes = {c['name']: c for c in abi['classes']}
    for owner, slot, name in (('OSBoolean', 15, '__ZNK9OSBoolean6isTrueEv'),
                              ('OSData', 20, '__ZNK6OSData9getLengthEv'),
                              ('OSData', 28, '__ZNK6OSData14getBytesNoCopyEjj'),
                              ('OSString', 21, '__ZNK8OSString16getCStringNoCopyEv')):
        assert classes[owner]['slots'][slot] == exports[name]
    layout = json.loads((driver / 'BusBaseVTable.json').read_text())
    parent = next(c for c in abi['classes'] if c['name'] == 'IOService')
    assert parent['instance_size'] == 136 and len(parent['slots']) == 168
    assert layout['instance_size'] == 376 and layout['old_parent_count'] == 167 and layout['old_count'] == 227
    slots = [symbol(address) for address in parent['slots']]
    for index, address in layout['prefix_overrides'].items():
        old = int(index)
        slots[old + (old >= 12)] = f'_n51_wifi_core_code_{int(address, 0):x}'
    slots += layout['tail']
    assert len(slots) == 228
    image = native_imports.image
    meta = [symbol(address) for address in struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))]
    for index, name in {
        0: '_n51_wifi_core_code_fffffff007fedfe0',
        1: '_n51_wifi_core_code_fffffff007fedfe4',
        13: '_n51_wifi_core_code_fffffff007fedfe8',
    }.items():
        meta[index] = name
    tables = ['.section __DATA_CONST,__const', '.p2align 3', 'N51_WLAN_BUS_BASE_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in slots]
    tables += ['N51_WLAN_BUS_BASE_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in meta]
    imports = json.loads((driver / 'BusBaseImports.json').read_text())
    for entry in imports.values():
        if not entry.get('provider'):
            bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN9IOService10gMetaClassE', '__ZN9IOService4initEP12OSDictionary', '__ZN9IOService4freeEv',
                 '__ZN9IOService5startEPS_', '__ZN9IOService4stopEPS_', '__ZN9OSBoolean10gMetaClassE',
                 '__ZN6OSData10gMetaClassE', '_gIOServicePlane', '___stack_chk_guard', '___cxa_pure_virtual'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiBusBaseTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-bus-base-symbols.txt').write_text(''.join(f'{address:x},{name}\n' for name, address in bindings.items()))
    record = {'provider_sha256': digest, 'instance_size': 376, 'virtual_count': len(slots),
              'meta_virtual_count': len(meta), 'symbols': {name: hex(address) for name, address in bindings.items()},
              'remaining_dependencies': [entry for entry in imports.values() if entry.get('provider')],
              'scope': 'Original abstract Legacy bus and native IOService prefix; modern536-byte WLAN bus is not substituted',
              'hardware_verified': False}
    (directory / 'wifi-bus-base-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def hsic_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    """Build the complete HSIC class table over the restored376-byte Legacy bus."""
    abi = inspect_classes(source, kernel, directory)
    driver = ROOT / 'drivers/wifi/AppleBCMWLANBusInterfaceHSIC'
    core = driver.parent / 'AppleBCMWLANCoreLegacy'
    image = _wifi_provider(source, ios15=True)
    digest = hashlib.sha256(image.data).hexdigest()
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_hsic_parent_native_{address:x}')
        bindings[name] = address
        return name

    parent = next(c for c in abi['classes'] if c['name'] == 'IOService')
    assert parent['instance_size'] == 136 and len(parent['slots']) == 168
    base = json.loads((core / 'BusBaseVTable.json').read_text())
    layout = json.loads((driver / 'MainVTable.json').read_text())
    assert layout['instance_size'] == 2040 and layout['parent_size'] == base['instance_size'] == 376
    assert base['old_count'] == layout['old_count'] == 227
    slots = [symbol(address) for address in parent['slots']]
    for key, address in base['prefix_overrides'].items():
        old = int(key)
        slots[old + (old >= 12)] = f'_n51_wifi_core_code_{int(address, 0):x}'
    slots += base['tail']
    for key, address in layout['overrides'].items():
        old = int(key)
        slots[old + (old >= 12)] = f'_n51_wifi_hsic_code_{int(address, 0):x}'
    assert len(slots) == 228
    meta = [symbol(address) for address in struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))]
    for index, name in {
        0: '_n51_wifi_hsic_code_fffffff0080c32f8',
        1: '_n51_wifi_hsic_code_fffffff0080c32fc',
        13: '_n51_wifi_hsic_code_fffffff0080c3300',
    }.items():
        meta[index] = name
    tables = ['.section __DATA_CONST,__const', '.p2align 3', '.globl N51_WLAN_HSIC_VTABLE',
              'N51_WLAN_HSIC_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in slots]
    tables += ['.globl N51_WLAN_HSIC_META_VTABLE', 'N51_WLAN_HSIC_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in meta]
    imports = json.loads((driver / 'MainImports.json').read_text())
    dependencies = {entry['symbol']: entry for entry in imports.values() if entry.get('provider')}
    # The only allocation is a nonzero, zero-filled 152-byte buffer. Darwin 21
    # keeps that allocation and its unsized free in the libkern C++ array API.
    allocators = {'_kern_os_malloc': '_kern_os_malloc', '_kern_os_free': '_kern_os_free'}
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
        allocators = {'_kern_os_malloc': '__Znam', '_kern_os_free': '__ZdaPv'}
    native_imports = ({**entry, 'symbol': allocators.get(entry['symbol'], entry['symbol'])}
                      for entry in imports.values() if not entry.get('provider'))
    bindings.update(_bus_imports(image, abi, native_imports))
    for name in ('___stack_chk_guard', '_gIOServicePlane', '___cxa_pure_virtual', '_PE_parse_boot_argn', '_panic'):
        bindings[name] = exports[name]
    for entry in json.loads((driver / 'MainDataBindings.json').read_text()).values():
        bindings[entry['symbol']] = exports[entry['symbol']]
    core_native = CoreNativeImports(image, abi)
    capture_pipes_slot = core_native.controller_slot(277)
    # Class-meta imports are pinned actual symbols of the selected native image.
    (directory / 'NativeWiFiHSICTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'NativeWiFiHSIC.h').write_text(
        f'#define N51_HSIC_MEMBER_FUNCTION {member_function_symbol(exports)}\n'
        f'#define N51_HSIC_ALLOC {allocators["_kern_os_malloc"]}\n'
        f'#define N51_HSIC_FREE {allocators["_kern_os_free"]}\n'
        f'#define N51_HSIC_CORE_CAPTURE_PIPES_METHOD {capture_pipes_slot * 8}\n')
    (directory / 'wifi-hsic-symbols.txt').write_text(''.join(f'{address:x},{name}\n' for name, address in bindings.items()))
    for name in slots:
        if name.startswith('_n51_wifi_core_code_'):
            dependencies[name] = {'symbol': name, 'provider': 'com.apple.driver.AppleBCMWLANCoreLegacy',
                                  'evidence': 'Inherited source method of the restored Legacy bus'}
    for name in ('__ZN25AppleBCMWLANHSICMdWrapper10gMetaClassE', '__ZTV25AppleBCMWLANHSICMdWrapper',
                 '__ZN42AppleBCMWLANHSICCommandMbufWrappingAdapter10gMetaClassE'):
        dependencies[name] = {'symbol': name, 'provider': 'com.apple.driver.AppleBCMWLANBusInterfaceHSIC',
                              'evidence': 'Recovered C++ support class meta object/vtable'}
    for name in ('_n51_wifi_core_data_fffffff0088e47c0', '_n51_wifi_core_data_fffffff0088e47c8',
                 '_n51_wifi_core_data_fffffff0088e4d30'):
        dependencies[name] = {'symbol': name, 'provider': 'com.apple.driver.AppleBCMWLANCoreLegacy',
                              'evidence': 'Original Legacy Core symbol/global/meta object; source definition required'}
    name = '_n51_wifi_shim_data_fffffff0088e53c8'
    dependencies[name] = {'symbol': name, 'provider': 'com.apple.driver.AppleBCMWLANBusInterfaceHSICShim',
                          'evidence': 'Exported original Shim meta object alias'}
    data = json.loads((driver / 'MainDataReferences.json').read_text())
    record = {'provider_sha256': digest, 'instance_size': 2040, 'virtual_count': len(slots),
              'core_capture_pipes_slot': capture_pipes_slot,
              'meta_virtual_count': len(meta), 'symbols': {name: hex(address) for name, address in bindings.items()},
              'source_dependencies': list(dependencies.values()), 'unreviewed_data': data,
              'scope': 'Complete main-class source table and reviewed native imports only; dependency closure and class/runtime validation remain required',
              'hardware_verified': False}
    if generated := bus_log_source_layout(driver, directory, core_native):
        record['generated_sources'] = generated
    (directory / 'wifi-hsic-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def commander_bindings(source: Path, kernel: Path, directory: Path, *,
                       native_imports: CoreNativeImports | None = None) -> dict:
    """Build both command-class tables and their reviewed native API imports."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    classes = {c['name']: c for c in abi['classes']}
    exports = abi['symbols']
    names = {address: name for name, address in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_commander_native_{address:x}')
        bindings[name] = address
        return name

    image = native_imports.image
    meta_parent = struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))
    tables = ['.section __DATA_CONST,__const', '.p2align 3']
    layouts = {}
    for name, parent_name, size, parent_count, label, overrides, tail, meta_overrides in (
        ('AppleBCMWLANCommander', 'IOEventSource', 280, 27, 'COMMANDER',
         {
             0: '_n51_wifi_core_code_fffffff0080714a8',
             1: '_n51_wifi_core_code_fffffff0080714ac',
             7: '_n51_wifi_core_code_fffffff0080714c4',
             14: '_n51_wifi_core_code_fffffff0080714d0',
             16: '_n51_wifi_core_code_fffffff008071500',
         },
         '_n51_wifi_core_code_fffffff00807158c',
         {
             0: '_n51_wifi_core_code_fffffff0080737f4',
             1: '_n51_wifi_core_code_fffffff0080737f8',
             13: '_n51_wifi_core_code_fffffff0080737fc',
         }),
        ('AppleBCMWLANCommand', 'IOCommand', 264, 15, 'COMMAND',
         {
             0: '_n51_wifi_core_code_fffffff00807217c',
             1: '_n51_wifi_core_code_fffffff008072180',
             7: '_n51_wifi_core_code_fffffff008072198',
             14: '_n51_wifi_core_code_fffffff0080721a4',
         },
         '_n51_wifi_core_code_fffffff0080721e8',
         {
             0: '_n51_wifi_core_code_fffffff00807384c',
             1: '_n51_wifi_core_code_fffffff008073850',
             13: '_n51_wifi_core_code_fffffff008073854',
         }),
    ):
        parent = classes[parent_name]
        assert parent['instance_size'] == (72 if parent_name == 'IOEventSource' else 32)
        assert len(parent['slots']) == parent_count
        slots = [symbol(address) for address in parent['slots']]
        for index, method in overrides.items():
            slots[index] = method
        slots.append(tail)
        meta = [symbol(address) for address in meta_parent]
        for index, method in meta_overrides.items():
            meta[index] = method
        tables += [f'N51_WLAN_{label}_VTABLE:', '.quad 0, 0']
        tables += ['.quad ' + symbol_name for symbol_name in slots]
        tables += [f'N51_WLAN_{label}_META_VTABLE:', '.quad 0, 0']
        tables += ['.quad ' + symbol_name for symbol_name in meta]
        layouts[name] = {'instance_size': size, 'virtual_count': len(slots), 'meta_virtual_count': len(meta)}
    imports = json.loads((driver / 'CommanderImports.json').read_text())
    for entry in imports.values():
        if not entry.get('provider'):
            bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN13IOEventSource10gMetaClassE', '__ZN9IOCommand10gMetaClassE',
                 '__ZN13IOEventSource4freeEv', '__ZN13IOEventSource4initEP8OSObjectPFvS1_zE',
                 '__ZN9IOCommand4initEv', '__ZN8OSObject4freeEv', '__ZN11CCLogStream10gMetaClassE',
                 '___stack_chk_guard'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiCommanderTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-commander-symbols.txt').write_text(''.join(f'{address:x},{name}\n' for name, address in bindings.items()))
    record = {'provider_sha256': digest, 'classes': layouts, 'symbols': {name: hex(address) for name, address in bindings.items()},
              'remaining_dependencies': [entry for entry in imports.values() if entry.get('provider')],
              'scope': 'Reassembled command classes; recovered capture packing helpers resolve in combined source; full driver integration incomplete',
              'hardware_verified': False}
    (directory / 'wifi-commander-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def provisioning_bindings(source: Path, kernel: Path, directory: Path, *,
                          native_imports: CoreNativeImports | None = None) -> dict:
    """Build the recovered OSObject subclass tables against the selected native cache."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    exports = abi['symbols']
    names = {a: n for n, a in exports.items()}
    bindings = {}

    def symbol(address: int) -> str:
        name = names.get(address, f'_n51_wifi_provision_native_{address:x}')
        bindings[name] = address
        return name

    parent = next(c for c in abi['classes'] if c['name'] == 'OSObject')
    assert parent['instance_size'] == 16 and len(parent['slots']) == 15
    slots = [symbol(a) for a in parent['slots']]
    for slot, name in {
        0: '_n51_wifi_core_code_fffffff008048098',
        1: '_n51_wifi_core_code_fffffff00804809c',
        7: '_n51_wifi_core_code_fffffff0080480b4',
        14: '_n51_wifi_core_code_fffffff0080480c0',
    }.items():
        slots[slot] = name
    slots.append('_n51_wifi_core_code_fffffff00804815c')
    image = native_imports.image
    meta = [symbol(a) for a in struct.unpack('<14Q', image.read(exports['__ZTV11OSMetaClass'] + 16, 112))]
    for slot, name in {
        0: '_n51_wifi_core_code_fffffff008048360',
        1: '_n51_wifi_core_code_fffffff008048364',
        13: '_n51_wifi_core_code_fffffff008048368',
    }.items():
        meta[slot] = name
    tables = ['.section __DATA_CONST,__const', '.p2align 3',
              'N51_WLAN_PROVISION_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in slots]
    tables += ['.p2align 3', 'N51_WLAN_PROVISION_META_VTABLE:', '.quad 0, 0']
    tables += ['.quad ' + name for name in meta]
    imports = json.loads((driver / 'ProvisionImports.json').read_text())
    for entry in imports.values():
        if not entry.get('provider'):
            bindings[entry['symbol']] = native_imports.address(entry)
    for name in ('__ZN8OSObject10gMetaClassE', '__ZN8OSObject4initEv', '__ZN8OSObject4freeEv',
                 '__ZN6OSData10gMetaClassE', '__ZN8OSNumber10gMetaClassE', '__ZN8OSString10gMetaClassE',
                 '__ZN9IOService10gMetaClassE', '_gIOServicePlane', '_gIOFirstPublishNotification',
                 '___stack_chk_guard'):
        bindings[name] = exports[name]
    (directory / 'NativeWiFiProvisionTables.inc').write_text('\n'.join(tables) + '\n')
    (directory / 'wifi-provision-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {'provider_sha256': digest, 'instance_size': 624, 'virtual_count': len(slots),
              'meta_virtual_count': len(meta), 'symbols': {n: hex(a) for n, a in bindings.items()},
              'remaining_dependencies': [entry for entry in imports.values() if entry.get('provider')],
              'scope': 'ProvisioningManager tables and imports; complete driver integration remains required',
              'hardware_verified': False}
    (directory / 'wifi-provision-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def shared_log_bindings(source: Path, kernel: Path, directory: Path, *,
                        native_imports: CoreNativeImports | None = None) -> dict:
    """Resolve the restored Legacy logging helper entirely against the native cache."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source), inspect_classes(source, kernel, directory))
    digest = native_imports.digest
    imports = json.loads((ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy/SharedLogImports.json').read_text())
    bindings = {entry['symbol']: native_imports.address(entry) for entry in imports.values()}
    (directory / 'wifi-shared-log-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
              'remaining_dependencies': [], 'hardware_verified': False}
    (directory / 'wifi-shared-log-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_family_virtual_events_bindings(source: Path, kernel: Path, directory: Path, *,
                                        native_imports: CoreNativeImports | None = None) -> dict:
    """Bind the restored Legacy virtual-event flow to its reviewed native APIs."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    proof = json.loads((driver / 'NativeVirtualEventsABI.json').read_text())
    classes = {c['name']: c for c in abi['classes']}
    transport = native_imports.virtual_event_transport
    if transport:
        controller = classes['IO80211Controller']
        vif = classes['IO80211VirtualInterface']
        p2p = classes['IO80211P2PInterface']
        assert controller['super'] == 'IOEthernetController'
        assert len(controller['slots']) == native_imports.controller_slot(297) + 1
        assert p2p['super'] == vif['name']
        assert p2p['instance_size'] == vif['instance_size']
        if transport['state']:
            assert vif['instance_size'] == transport['state'] + 8
        slot = transport['direct']['interface error-string virtual'] // 8
        assert p2p['slots'][slot] == vif['slots'][slot]
    else:
        assert classes['IO80211Controller']['instance_size'] == 976
        assert classes['IO80211P2PInterface']['instance_size'] == 544
    bindings = {}
    for entry in json.loads((driver / 'CoreFamilyVirtualEventsImports.json').read_text()).values():
        if entry.get('legacy_ranging_notification') and native_imports.ranging_result.get('notification_bytes'):
            continue
        bindings[entry['symbol']] = native_imports.address(entry)
    if transport:
        bindings['_n51_wifi_family_native_vif_log_blob'] = transport['log_blob']
    record = {'provider_sha256': native_imports.digest,
              'symbols': {name: hex(address) for name, address in bindings.items()},
              'source_dependencies': [], 'scope': proof['flow'], 'hardware_verified': False}
    if transport:
        record['ordinary_transport'] = {
            'vif_state': transport['state'], 'state_fields': transport['fields'],
            'object_fields_and_slots': transport['direct'],
            'queue': 'The native wire helper owns asynchronous enqueue and copies the event vectors.',
            'return_abi': 'The A7 gated path returns the Controller gate status. The selected native path returns a Boolean. '
                          'The A7 ungated path maps the native wire errno to its original IOReturn values.',
        }
    (directory / 'wifi-core-family-virtual-events-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    (directory / 'wifi-core-family-virtual-events-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def frame_statistics_bindings(source: Path, kernel: Path, directory: Path, *,
                              native_imports: CoreNativeImports | None = None) -> dict:
    """Bind the explicit Legacy36-counter to Native frame-record bridge."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True), inspect_classes(source, kernel, directory))
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    proof = json.loads((driver / 'FrameStatisticsABI.json').read_text())
    assert proof['native_record_bytes'] == 1064 and proof['native_record_qwords'] == 133
    assert len(proof['mapping']) == 36
    assert sorted(v['firmware_offset'] for v in proof['mapping']) == list(range(4, 148, 4))
    assert sorted(v['legacy_index'] for v in proof['mapping']) == proof['legacy_defined_indices']
    assert sorted(v['native_index'] for v in proof['mapping']) == proof['native_assigned_indices']
    assert {50, 62}.isdisjoint(proof['legacy_defined_indices'])
    assert {108, 120}.isdisjoint(proof['native_assigned_indices'])
    imports = json.loads((driver / 'CorePrivateImports.json').read_text())
    reviewed = json.loads((driver / 'CorePrivateABIProof.json').read_text())['reviewed_direct_targets']
    assert imports[proof['original_wrapper']['entry']] == reviewed[proof['original_wrapper']['entry']] == proof['binding']
    binding = proof['native_binding']
    assert binding['address'] == proof['native_wrapper']['entry']
    address = native_imports.address(binding)
    record = {'provider_sha256': native_imports.digest, 'symbols': {binding['symbol']: hex(address)},
              'source_bridge': proof['source'], 'scope': proof['scope'], 'hardware_verified': False}
    (directory / 'wifi-frame-statistics-symbols.txt').write_text(f"{address:x},{binding['symbol']}\n")
    (directory / 'wifi-frame-statistics-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def chip_statistics_bindings(source: Path, kernel: Path, directory: Path, *,
                             native_imports: CoreNativeImports | None = None) -> dict:
    """Bind the explicit Legacy full-counter bridge to the Native chip record ABI."""
    native_imports = native_imports or CoreNativeImports(
        _wifi_provider(source, ios14=True), inspect_classes(source, kernel, directory))
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    proof = json.loads((driver / 'ChipStatisticsABI.json').read_text())
    assert proof['native_record_bytes'] == 1880 and proof['native_record_qwords'] == 235
    assert len(proof['mapping']) == 123
    assert sorted(v['legacy_index'] for v in proof['mapping']) == proof['legacy_read_indices']
    assert len(set(proof['legacy_read_indices'])) == len(proof['legacy_read_indices'])
    assert len({v['native_index'] for v in proof['mapping']}) == 123
    imports = json.loads((driver / 'CorePrivateImports.json').read_text())
    reviewed = json.loads((driver / 'CorePrivateABIProof.json').read_text())['reviewed_direct_targets']
    assert imports[proof['original_wrapper']['entry']] == reviewed[proof['original_wrapper']['entry']] == proof['binding']
    binding = proof['native_binding']
    assert binding['address'] == proof['native_wrapper']['entry']
    # The recorded consumer is from 17H35. Take the allocation size from
    # the producer in the selected kernelcache.
    assert proof['native_consumer']['instructions'] == 593
    assert proof['native_consumer']['payload_pointer_stores'] == 0
    address = native_imports.address(binding)
    size = native_imports.chip_statistics_bytes(address)
    selected = proof['darwin_21'] if native_imports.image.darwin_version.startswith('Darwin Kernel Version 21.') else None
    if selected is not None:
        assert size == selected['record_bytes']
        assert set(selected['channels']) == {row['channel'] for row in proof['mapping']}
        indices = selected['channels']
    else:
        indices = {row['channel']: row['native_index'] for row in proof['mapping']}
    mapping = [(indices[row['channel']], row['legacy_index']) for row in proof['mapping']]
    assert len({native for native, _ in mapping}) == 123 and max(indices.values()) * 8 < size
    (directory / 'NativeWiFiChipStatistics.h').write_text(
        f'#define N51_WLAN_CHIP_STATISTICS_BYTES {size}\n'
        '#define N51_WLAN_CHIP_STATISTICS_MAP(COUNTER) \\\n    '
        + ' \\\n    '.join(f'COUNTER({native}, {legacy})' for native, legacy in mapping) + '\n')
    record = {'provider_sha256': native_imports.digest,
              'symbols': {binding['symbol']: hex(address)},
              'native_record_bytes': size,
              'source_bridge': proof['source'], 'scope': proof['scope'],
              'hardware_verified': False}
    (directory / 'wifi-chip-statistics-symbols.txt').write_text(
        f"{address:x},{binding['symbol']}\n")
    (directory / 'wifi-chip-statistics-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def core_support_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    """Collect reviewed native imports for the currently recovered Core source units."""
    native_imports = CoreNativeImports(
        _wifi_provider(source, ios14=True, ios15=True), inspect_classes(source, kernel, directory))
    abi = native_imports.abi
    driver = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
    digest = native_imports.digest
    capture = json.loads((driver / 'FamilyPacketPathABI.json').read_text())['awdl_capture']
    capture_import = {'symbol': capture['native_symbol'], 'address': capture['native']['entry']}
    bindings = {capture['native_symbol']: native_imports.address(capture_import)}
    ranging = native_imports.ranging_result
    if native_imports.native_channel_update:
        bindings['_n51_wifi_family_native_update_channels14'] = native_imports.native_channel_update['entry']
    if 'consumer' in ranging:
        bindings['_n51_wifi_native_primary_ranging_event'] = ranging['primary']
        bindings['_n51_wifi_native_virtual_ranging_event'] = ranging['virtual']
    tx = json.loads((driver / 'TxStatusABI.json').read_text())
    if native_imports.image.darwin_version.startswith('Darwin Kernel Version 20.'):
        bindings['_n51_wifi_native_primary_tx_status14'] = primary_tx_status_20(native_imports.image)
    if native_imports.image.darwin_version.startswith('Darwin Kernel Version 21.'):
        (directory/'wifi-capture-buffer-bindings.json').write_text(json.dumps(native_imports.capture_buffer, indent=2)+'\n')
        _, helpers = tx_status_layout_21(native_imports.image, *tx_code_regions(native_imports.image))
        bindings.update(helpers)
    else:
        for name, helper in tx['native_helpers'].items():
            bindings[name] = native_imports.address({'symbol': name, 'address': helper['native']['entry']})
    dependencies = {}
    for filename in ('UserClientImports.json', 'SharedLogImports.json', 'DebugImports.json',
                     'ImageImports.json', 'IOCtlImports.json', 'ProvisionImports.json', 'HexLogImports.json',
                     'CommandImports.json', 'CommanderImports.json', 'QueueImports.json', 'CaptureGlueImports.json',
                     'TimeKeeperImports.json', 'BusBaseImports.json', 'ProfilingImports.json', 'BusUtilityImports.json',
                     'PacketParserImports.json', 'LoggerImports.json', 'TxBufferImports.json', 'TaskmasterImports.json',
                     'CoreMetadataImports.json', 'CoreLifecycleImports.json', 'CoreDispatchImports.json',
                     'CoreControlImports.json', 'CoreServicesImports.json', 'CoreServicesDataReferences.json',
                     'CoreInterfacesImports.json', 'CoreInterfacesDataReferences.json',
                     'CoreStartupImports.json', 'CoreStartupNativeData.json', 'CoreStartupDataReferences.json',
                     'CorePrivateImports.json', 'CorePrivateNativeData.json', 'CorePrivateDataReferences.json',
                     'CoreHelpersImports.json', 'CoreHelpersNativeData.json', 'CoreHelpersDataReferences.json',
                     'CoreSupportMetadataImports.json', 'CoreSupportMethodsImports.json',
                     'CoreSupportMethodsNativeData.json', 'CoreSupportMethodsDataReferences.json',
                     'CoreLeafMetadataImports.json', 'CoreRingMetadataImports.json', 'CoreFamilyVirtualEventsImports.json',
                     'CoreFamilyPrimaryEventsImports.json', 'CoreVirtualMetadataImports.json', 'CoreVirtualMethodsImports.json',
                     'CoreVirtualMethodsNativeData.json', 'CoreVirtualMethodsDataReferences.json',
                     'CoreAuxiliaryImports.json', 'CoreAuxiliaryNativeData.json', 'CoreAuxiliaryDataReferences.json'):
        for entry in json.loads((driver / filename).read_text()).values():
            if entry.get('legacy_ranging_notification') and ranging.get('notification_bytes'):
                continue
            if entry.get('restored_association') and native_imports.association_completion:
                continue
            if (entry.get('native_primary_scan_state')
                    and not native_imports.image.darwin_version.startswith(('Darwin Kernel Version 20.', 'Darwin Kernel Version 21.'))):
                continue
            entry = native_imports.selected_import(entry)
            name = entry['symbol']
            if entry.get('provider'):
                dependencies[name] = entry
                continue
            address = native_imports.address(entry)
            if name in bindings:
                assert bindings[name] == address
            bindings[name] = address
    controller = native_imports.classes['IO80211Controller']
    assert controller['super'] == 'IOEthernetController'
    assert native_imports.controller_slot(297) == len(controller['slots']) - 1
    classes = {c['name']: c for c in abi['classes']}
    for owner, slot, name in (('OSString', 18, '__ZNK8OSString9getLengthEv'),
                             ('OSString', 21, '__ZNK8OSString16getCStringNoCopyEv'),
                             ('OSData', 20, '__ZNK6OSData9getLengthEv'),
                             ('OSData', 27, '__ZNK6OSData14getBytesNoCopyEv'),
                             ('IOService', 26, '__ZN15IORegistryEntry11setPropertyEPKcS1_')):
        assert classes[owner]['slots'][slot] == abi['symbols'][name]
    ioctl_slot = native_imports.controller_slot(257)
    bindings['_n51_wifi_native_family_ioctl'] = controller['slots'][ioctl_slot]
    frame_statistics = frame_statistics_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in frame_statistics['symbols'].items()})
    chip_statistics = chip_statistics_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in chip_statistics['symbols'].items()})
    bindings['___stack_chk_guard'] = abi['symbols']['___stack_chk_guard']
    userclient = userclient_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in userclient['symbols'].items()})
    provision = provisioning_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in provision['symbols'].items()})
    commander = commander_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in commander['symbols'].items()})
    queue = command_queue_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in queue['symbols'].items()})
    timekeeper = timekeeper_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in timekeeper['symbols'].items()})
    bus_base = bus_base_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in bus_base['symbols'].items()})
    profiling = profiling_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in profiling['symbols'].items()})
    logger = logger_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in logger['symbols'].items()})
    tx_buffer = tx_buffer_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in tx_buffer['symbols'].items()})
    taskmaster = taskmaster_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in taskmaster['symbols'].items()})
    core_metadata = core_metadata_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in core_metadata['symbols'].items()})
    lifecycle = core_lifecycle_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in lifecycle['symbols'].items()})
    dispatch = core_dispatch_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in dispatch['symbols'].items()})
    control = core_control_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in control['symbols'].items()})
    services = core_services_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in services['symbols'].items()})
    interfaces = core_interfaces_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in interfaces['symbols'].items()})
    startup = core_startup_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in startup['symbols'].items()})
    private = core_private_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in private['symbols'].items()})
    helpers = core_helpers_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in helpers['symbols'].items()})
    ring_metadata = core_ring_metadata_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in ring_metadata['symbols'].items()})
    leaf_metadata = core_leaf_metadata_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in leaf_metadata['symbols'].items()})
    support_metadata = core_support_metadata_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in support_metadata['symbols'].items()})
    support_methods = core_support_methods_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in support_methods['symbols'].items()})
    auxiliary = core_auxiliary_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in auxiliary['symbols'].items()})
    virtual_events = core_family_virtual_events_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in virtual_events['symbols'].items()})
    virtual_methods = core_virtual_methods_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in virtual_methods['symbols'].items()})
    virtual_metadata = core_virtual_metadata_bindings(source, kernel, directory, native_imports=native_imports)
    bindings.update({name: int(address, 0) for name, address in virtual_metadata['symbols'].items()})
    for name in virtual_metadata['referenced_source_methods']:
        dependencies.setdefault(name, {
            'symbol': name,
            'provider': 'com.apple.driver.AppleBCMWLANCoreLegacy',
            'evidence': 'Actual Legacy APSTA/Proximity instance or MetaClass virtual target; resolve against original source bodies',
        })
    for name in ring_metadata['referenced_source_methods']:
        dependencies.setdefault(name, {'symbol': name, 'provider': 'com.apple.driver.AppleBCMWLANCoreLegacy',
                                       'evidence': 'Actual source ring instance/MetaClass target; preserve the complete source class chain'})
    for name in leaf_metadata['referenced_source_methods']:
        dependencies.setdefault(name, {'symbol': name, 'provider': 'com.apple.driver.AppleBCMWLANCoreLegacy',
                                       'evidence': 'Actual ChanSpec/CoreDbg virtual-table target; keep the original source implementation'})
    for name in support_metadata['referenced_source_methods']:
        dependencies.setdefault(name, {
            'symbol': name,
            'provider': 'com.apple.driver.AppleBCMWLANCoreLegacy',
            'evidence': 'Actual Legacy support-class virtual target; resolve against recovered source in the combined module',
        })
    for name in core_metadata['referenced_core_methods']:
        dependencies.setdefault(name, {
            'symbol': name,
            'provider': 'com.apple.driver.AppleBCMWLANCoreLegacy',
            'evidence': 'Complete Legacy Core virtual table target; resolve against recovered source methods in the combined module',
        })
    (directory / 'wifi-core-support-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {
        'provider_sha256': digest, 'symbols': {n: hex(a) for n, a in bindings.items()},
        'ranging_result': ranging,
        'source_dependencies': list(dependencies.values()),
        'ioctl_entry': {'native_virtual_slot': ioctl_slot, 'symbol': '_n51_wifi_core_ioctl13',
                        'parent_bridge': '_n51_wifi_core_parent_ioctl12',
                        'native_parent': hex(controller['slots'][ioctl_slot]),
                        'request_entries': {str(native_imports.controller_slot(260)): '_n51_wifi_core_request13',
                                            str(native_imports.controller_slot(261)): '_n51_wifi_core_virtual_request13'},
                        'request_payloads': 'The CoreDbg entry translates the 17H35 type 157 debug tail. See NativeRequestCommandABI.json for per-entry evidence.',
                        'installation': 'The Core vtable installs the ioctl and both Family request bridges.'},
        'scope': 'Reviewed imports for recovered units; dependency list precedes resolution within their combined object',
        'hardware_verified': False,
    }
    if (source == kernel or native_imports.controller_slot_insertions != ((284, 0),)
            or native_imports.image.darwin_version.startswith(('Darwin Kernel Version 20.', 'Darwin Kernel Version 21.'))):
        record['generated_sources'] = core_source_layout(driver, directory, native_imports)
    (directory / 'wifi-core-support-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
