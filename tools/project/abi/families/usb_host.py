"""Target-kernelcache ABI provider for AppleUSBHost (OHCI/EHCI/CompositeDevice)."""
from __future__ import annotations

import hashlib
from pathlib import Path
import struct

from project.abi.core import ProviderContext, constructor, require_arm64


def resolve(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    image = ctx.image
    require_arm64(image)
    classes = ctx.classes
    exports = ctx.exports

    metaclass = classes['OSMetaClass']
    if metaclass['instance_size'] != 40:
        raise ValueError(f'unexpected OSMetaClass size: {metaclass["instance_size"]}')
    meta_slots = list(metaclass['slots'])

    bindings: dict[str, int] = {}
    constants: dict[str, int] = {}
    slot_maps: dict[str, dict[int, int]] = {}

    if 'AppleUSBOHCIARM' in classes and 'com.apple.driver.usb.AppleUSBHostT7000' in image.kexts:
        parent = classes['AppleUSBOHCIARM']
        service = classes['IOService']['slots']
        start_slot = service.index(exports['__ZN9IOService5startEPS_'])
        stop_slot = service.index(exports['__ZN9IOService4stopEPS_'])
        regions, _ = image.regions('com.apple.driver.usb.AppleUSBHostT7000')
        c2, d2 = constructor(image, regions, exports['__ZTV15AppleUSBOHCIARM'])
        bindings.update({
            '__ZN15AppleUSBOHCIARM10gMetaClassE': exports['__ZN15AppleUSBOHCIARM10gMetaClassE'],
            '__ZN20AppleS5L8960XUSBEHCI10gMetaClassE': exports['__ZN20AppleS5L8960XUSBEHCI10gMetaClassE'],
            '__abi_ctor_AppleUSBOHCIARM': c2,
            '__abi_dtor_AppleUSBOHCIARM': d2,
            '__abi_super_AppleUSBOHCIARM_start': parent['slots'][start_slot],
            '__abi_super_AppleUSBOHCIARM_stop': parent['slots'][stop_slot],
        })
        fn = parent['slots'][start_slot]
        next_slot = min(a for c in classes.values() for a in c['slots'] if a > fn)
        code = [w for w, in struct.iter_unpack('<I', image.read(fn, next_slot - fn))]
        log_flags, = {
            (load >> 10) & 4095 for load, test in zip(code, code[1:])
            if (load & 0xffc003ff) == 0x39400288 and (test & 0xfff8001f) == 0x36180008
        }
        companion = len(classes['AppleUSBEHCI']['slots'])
        def slot_off(name: str) -> int:
            return 8 * parent['slots'].index(exports[name])
        constants.update({
            'ohci_instance_size': parent['instance_size'] + 8,
            'ohci_companion': parent['instance_size'],
            'ohci_log_flags': log_flags,
            'ohci_log_id': log_flags + 8,
            'ohci_get_property': slot_off('__ZNK15IORegistryEntry11getPropertyEPK8OSSymbol'),
            'ohci_get_name': slot_off('__ZNK15IORegistryEntry7getNameEPK15IORegistryPlane'),
            'ohci_get_location': slot_off('__ZNK15IORegistryEntry11getLocationEPK15IORegistryPlane'),
            'ohci_stop': 8 * stop_slot,
            'ohci_retain': slot_off('__ZNK8OSObject6retainEv'),
            'ohci_release': slot_off('__ZNK8OSObject7releaseEv'),
            'ehci_open_companion': 8 * companion,
            'ehci_close_companion': 8 * (companion + 1),
        })
        slot_maps['AppleUSBOHCIARM'] = {i: i for i in range(len(parent['slots']))}

    if 'AppleUSBHostCompositeDevice' in classes and 'com.apple.driver.usb.AppleUSBHostCompositeDevice' in image.kexts:
        comp = classes['AppleUSBHostCompositeDevice']
        if comp['instance_size'] != 168 or len(comp['slots']) != 171:
            raise ValueError('AppleUSBHostCompositeDevice layout changed')
        regions, _ = image.regions('com.apple.driver.usb.AppleUSBHostCompositeDevice')
        c2, d2 = constructor(image, regions, exports['__ZTV27AppleUSBHostCompositeDevice'])
        bindings.update({
            '__abi_ctor_AppleUSBHostCompositeDevice': c2,
            '__abi_dtor_AppleUSBHostCompositeDevice': d2,
            '__ZTV27AppleUSBHostCompositeDevice': exports['__ZTV27AppleUSBHostCompositeDevice'],
            '__ZN27AppleUSBHostCompositeDevice10gMetaClassE': exports['__ZN27AppleUSBHostCompositeDevice10gMetaClassE'],
        })
        slot_maps['AppleUSBHostCompositeDevice'] = {i: (i if i < 12 else i + 1) for i in range(170)}

    return {
        'provider': str(source.resolve()),
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'constants': constants,
        'slot_maps': slot_maps,
        'bindings': bindings,
        'provider_classes': classes,
        'provider_exports': exports,
        'meta_vtable_slots': meta_slots,
        'native_symbol_prefix': '_abi_usb_native_',
    }
