"""Bind the N51 OHCI specialization to the selected arm64 USB host kext."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project import ROOT
from project.analysis.display_abi import constructor
from project.analysis.native_abi import ProviderImage, inspect_classes


def ohci_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    driver = ROOT / 'drivers/usb/AppleS5L8960XUSBOHCI'
    reference = json.loads((driver / 'Sources.json').read_text())
    native = reference['native']
    original = reference['original']
    image = ProviderImage(source)
    if struct.unpack_from('<II', image.data, 4) != (0x0100000c, 0):
        raise ValueError('OHCI ABI requires an arm64 kernelcache')

    abi = inspect_classes(source, kernel, directory)
    classes = {entry['name']: entry for entry in abi['classes']}
    parent = classes[original['parent']]
    metaclass = classes['OSMetaClass']
    exports = abi['symbols']
    service = classes['IOService']['slots']
    start = service.index(exports['__ZN9IOService5startEPS_'])
    stop = service.index(exports['__ZN9IOService4stopEPS_'])
    names = {address: name for name, address in exports.items()}
    bindings = {
        '__ZN15AppleUSBOHCIARM10gMetaClassE': exports['__ZN15AppleUSBOHCIARM10gMetaClassE'],
        '__ZN20AppleS5L8960XUSBEHCI10gMetaClassE': exports['__ZN20AppleS5L8960XUSBEHCI10gMetaClassE'],
    }

    def symbol(address: int) -> str:
        if address in names:
            return names[address]
        name = f'_n51_ohci_native_{address:x}'
        bindings[name] = address
        return name

    regions, _ = image.regions(native['bundle'])
    initialize, destroy = constructor(image, regions, exports['__ZTV15AppleUSBOHCIARM'])
    bindings.update({
        '_n51_ohci_parent_constructor': initialize,
        '_n51_ohci_parent_destructor': destroy,
        '_n51_ohci_parent_start': parent['slots'][start],
        '_n51_ohci_parent_stop': parent['slots'][stop],
    })
    overrides = {
        0: '__ZN20AppleS5L8960XUSBOHCID1Ev',
        1: '__ZN20AppleS5L8960XUSBOHCID0Ev',
        7: '__ZNK20AppleS5L8960XUSBOHCI12getMetaClassEv',
        start: '_n51_ohci_start',
        stop: '_n51_ohci_stop',
    }
    meta_overrides = {
        0: '_n51_ohci_metaclass_destructor',
        1: '_n51_ohci_metaclass_deleting_destructor',
        13: '_n51_ohci_alloc',
    }
    table = [overrides[i] if i in overrides else symbol(address)
             for i, address in enumerate(parent['slots'])]
    meta_table = [meta_overrides[i] if i in meta_overrides else symbol(address)
                  for i, address in enumerate(metaclass['slots'])]
    tables = [
        '.section __DATA_CONST,__const',
        '.p2align 3',
        '.globl __ZN20AppleS5L8960XUSBOHCI9metaClassE',
        '__ZN20AppleS5L8960XUSBOHCI9metaClassE:',
        '    .quad __ZN20AppleS5L8960XUSBOHCI10gMetaClassE',
        '.globl __ZN20AppleS5L8960XUSBOHCI10superClassE',
        '__ZN20AppleS5L8960XUSBOHCI10superClassE:',
        '    .quad __ZN15AppleUSBOHCIARM10gMetaClassE',
        '.globl __ZTV20AppleS5L8960XUSBOHCI',
        '__ZTV20AppleS5L8960XUSBOHCI:',
        '    .quad 0, 0',
        *('    .quad ' + entry for entry in table),
        '.p2align 3',
        'L_metaclass_vtable:',
        '    .quad 0, 0',
        *('    .quad ' + entry for entry in meta_table),
    ]
    (directory / 'NativeOHCIVTables.inc').write_text('\n'.join(tables) + '\n')

    def offset(name: str) -> int:
        return 8 * parent['slots'].index(exports[name])

    instance_size = parent['instance_size'] + original['class_size'] - original['parent_size']
    # In both host families start() tests bit 3 of the log flags. The
    # kdebug event ID is two UInt32 fields after that byte.
    function = parent['slots'][start]
    next_slot = min(a for c in classes.values() for a in c['slots'] if a > function)
    code = [w for w, in struct.iter_unpack('<I', image.read(function, next_slot - function))]
    log_flags, = {load >> 10 & 4095 for load, test in zip(code, code[1:])
                  if load & 0xffc003ff == 0x39400288 and test & 0xfff8001f == 0x36180008}
    # AppleUSBEHCIARM introduces the companion open/close pair immediately
    # after AppleUSBEHCI; the SoC subclass inherits those methods.
    companion = len(classes['AppleUSBEHCI']['slots'])
    layout = {
        'OHCI_INSTANCE_SIZE': instance_size,
        'OHCI_METACLASS_SIZE': metaclass['instance_size'],
        'OHCI_COMPANION': parent['instance_size'],
        'OHCI_LOG_FLAGS': log_flags,
        'OHCI_LOG_ID': log_flags + 8,
        'OHCI_GET_PROPERTY': offset('__ZNK15IORegistryEntry11getPropertyEPK8OSSymbol'),
        'OHCI_GET_NAME': offset('__ZNK15IORegistryEntry7getNameEPK15IORegistryPlane'),
        'OHCI_GET_LOCATION': offset('__ZNK15IORegistryEntry11getLocationEPK15IORegistryPlane'),
        'OHCI_STOP': 8 * stop,
        'OHCI_RETAIN': offset('__ZNK8OSObject6retainEv'),
        'OHCI_RELEASE': offset('__ZNK8OSObject7releaseEv'),
        'EHCI_OPEN_COMPANION': 8 * companion,
        'EHCI_CLOSE_COMPANION': 8 * (companion + 1),
    }
    (directory / 'NativeOHCILayout.h').write_text(
        '/* Generated from the selected arm64 USB host ABI. */\n'
        + ''.join(f'#define {name} {value:#x}\n' for name, value in layout.items())
    )
    (directory / 'usb-ohci-symbols.txt').write_text(
        ''.join(f'{address:x},{name}\n' for name, address in bindings.items())
    )
    record = {
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'class': original['class'],
        'super': parent['name'],
        'size': instance_size,
        'virtual_count': len(table),
        'meta_virtual_count': len(meta_table),
        'overrides': overrides,
        'layout': layout,
        'symbols': {name: hex(address) for name, address in bindings.items()},
        'hardware_verified': False,
    }
    (directory / 'usb-ohci-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
