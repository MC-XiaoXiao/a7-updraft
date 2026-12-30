"""Recover the display transport ABI from the selected native providers."""
from __future__ import annotations

from copy import copy
import hashlib
import json
from pathlib import Path
import struct

from project.abi.core import ProviderContext, constructor, stack_frame_lifecycle
from .dptx import dptx_bindings as dptx
from .surface import emit_surface_header, surface_contract
from .swap import emit_swap_header, swap_contract
from .framebuffer import framebuffer_contract, emit_framebuffer_facade, shutdown_contract
from .current_frame import current_frame_contract, emit_current_frame_header
from .boot_framebuffer import boot_framebuffer_contract, emit_boot_framebuffer_header
from .adbe import adbe_contract, emit_adbe_facade
from .color import color_contract, emit_color_facade
from .profile import emit_profile_header
from .display_async import asynchronous_contract, emit_asynchronous_header
from .ioav import ioav_contract, emit_ioav_facade


def require(ok: bool, message: str) -> None:
    if not ok:
        raise ValueError('display ABI: ' + message)


def framebuffer_parent_lifecycle(image, classes, symbols):
    regions = image.regions('com.apple.iokit.IOMobileGraphicsFamily')[0]
    name = classes['AppleDisplayPipe']['super']
    vtable = symbols[f'__ZTV{len(name)}{name}']
    if name == 'IOMobileFramebuffer':
        return constructor(image, regions, vtable)
    require(name == 'IOMobileFramebufferLegacy', 'unrecognized display-pipe parent')
    return stack_frame_lifecycle(image, regions, vtable)


def framebuffer_registrations(image, classes, abi):
    # In the unoptimized family the static initializer calls a forwarding
    # constructor, then the registration body reloads this from the stack.
    from project.abi.graph import BundleIndex

    bundle = 'com.apple.iokit.IOMobileGraphicsFamily'
    graph = BundleIndex(image, bundle, abi)
    base, size = image.section(bundle, b'__DATA_CONST', b'__const')
    data = image.read(base, size)
    symbols = abi['symbols']
    names = {row['meta_object']: name for name, row in classes.items()}
    getter = classes['OSObject']['slots'].index(symbols['__ZNK8OSObject12getMetaClassEv'])
    for entry in graph.query(calls=['__ZN11OSMetaClassC2EPKcPKS_j']):
        registration = graph.functions[entry]
        name, = registration.strings
        forward, = registration.callers
        initializer, = graph.functions[forward].callers
        meta, = graph.functions[initializer].refs
        size, = (w >> 5 & 65535 for w, in struct.iter_unpack('<I', image.read(entry, registration.size))
                 if w & 0xffe0001f == 0x52800003)
        # The two class pointers precede the Itanium vtable header.
        pos, = (at for at in range(0, len(data)-32, 8)
                if struct.unpack_from('<Q', data, at)[0] == meta and data[at+16:at+32] == bytes(16)
                and meta in graph.functions[struct.unpack_from('<Q', data, at+32+8*getter)[0]].refs)
        slots = []
        for slot, in struct.iter_unpack('<Q', data[pos+32:]):
            if not slot:
                break
            slots.append(slot)
        names[meta] = name
        classes[name] = dict(name=name, meta_object=meta, instance_size=size, slots=slots,
                             super=struct.unpack_from('<Q', data, pos+8)[0])
        tag = f'{len(name)}{name}'
        symbols[f'__ZTV{tag}'] = base + pos + 16
        symbols[f'__ZN{tag}10gMetaClassE'] = meta
        symbols[f'__ZN{tag}9metaClassE'] = base + pos
        symbols[f'__ZN{tag}10superClassE'] = base + pos + 8
    for name in names.values():
        row = classes[name]
        if isinstance(row['super'], int):
            row['super'] = names[row['super']]
    parent, = struct.unpack('<Q', image.read(symbols['__ZN16AppleDisplayPipe10superClassE'], 8))
    classes['AppleDisplayPipe']['super'] = names[parent]


def _display_provider(ctx):
    abi = ctx.abi
    classes = ctx.classes
    image = copy(ctx.image)
    image.dpb_class = 'DPBDriverV1'
    image.dither_class = 'DitherDriverH6'
    image.aap_class = 'AAPDriverH8' if 'AAPDriverH8' in classes else 'AAPDriverPreH8'
    image.adbe_provider = ('com.apple.driver.AppleH8ADBE0' if 'com.apple.driver.AppleH8ADBE0' in image.kexts
                           else 'com.apple.driver.AppleH7ADBE0')
    if image.darwin_version.startswith('Darwin Kernel Version 23.'):
        image.dpb_class = 'DPBDriver_Impl'
        image.dither_class = 'DitherDriver_Impl'
        image.aap_class = 'AAPDriverH8G'
        image.adbe_provider = 'com.apple.driver.AppleMobileDispH9P'
    supported = {'Darwin Kernel Version 19.': 'iOS 13 arm64',
                 'Darwin Kernel Version 20.': 'iOS 14 arm64',
                 'Darwin Kernel Version 21.': 'iOS 15 arm64',
                 'Darwin Kernel Version 22.': 'iOS 16 arm64',
                 'Darwin Kernel Version 23.': 'iOS 17 arm64'}
    provider_abi = next((name for prefix, name in supported.items() if image.darwin_version.startswith(prefix)), None)
    require(provider_abi is not None, 'unsupported provider for the selected display ABI')
    require(struct.unpack_from('<I', image.data, 8)[0] == 0, 'arm64e provider is unsupported')
    if not classes['AppleDisplayPipe']['super']:
        classes = {name: row.copy() for name, row in classes.items()}
        abi = dict(abi, symbols=ctx.exports.copy())
        framebuffer_registrations(image, classes, abi)
    image.function_starts = sorted({a for c in classes.values() for a in c['slots'] if a})
    return abi, classes, image, provider_abi


def mobile_graphics(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    abi, classes, image, provider_abi = _display_provider(ctx)
    symbols = {}
    surface = surface_contract(image, classes)
    symbols.update(emit_surface_header(surface, directory))
    memory_classes = ('OSObject', 'IOMemoryDescriptor', 'IOGeneralMemoryDescriptor', 'IOBufferMemoryDescriptor')
    memory_header = ('/* Generated from the selected arm64 provider. */\n#pragma once\n'
                     '#include <IOKit/IOBufferMemoryDescriptor.h>\n')
    for name in memory_classes:
        memory_header += (f'static_assert(sizeof({name}) == {classes[name]["instance_size"]}, '
                          f'"native {name} layout");\n')
    (directory / 'NativeDisplayMemory.h').write_text(memory_header)
    event_classes = ('OSObject', 'IOWorkLoop', 'IOInterruptEventSource', 'IOFilterInterruptEventSource')
    event_header = ('/* Generated from the selected arm64 provider. */\n#pragma once\n'
                    '#include <IOKit/IOFilterInterruptEventSource.h>\n#include <IOKit/IOWorkLoop.h>\n')
    for name in event_classes:
        event_header += (f'static_assert(sizeof({name}) == {classes[name]["instance_size"]}, '
                         f'"native {name} layout");\n')
    (directory / 'NativeDisplayEvents.h').write_text(event_header)
    asynchronous = asynchronous_contract(image, classes, abi['symbols'])
    symbols.update(emit_asynchronous_header(asynchronous, directory))
    swap = swap_contract(image, classes)
    emit_swap_header(swap, directory)
    iomfb_lifecycle = framebuffer_parent_lifecycle(image, classes, abi['symbols'])
    framebuffer = framebuffer_contract(image,classes,abi['symbols'],iomfb_lifecycle)
    for key,value in framebuffer['output']['inactive_power_fields'].items():
        if value!=framebuffer['power']['fields'][key]:raise ValueError('display ABI: inactive output and power clients disagree')
    if framebuffer['output']['queued_field']!=framebuffer['power']['fields']['queued']:
        raise ValueError('display ABI: output serialization and native swap queue disagree')
    framebuffer['current_frame'] = current_frame_contract(image,classes,framebuffer['completion'],swap)
    output_fields=framebuffer['output']['cache_layer_fields']
    for key,expected in [('pending',framebuffer['completion']['pending_field']),
        ('enabled',swap['fields']['enabled']),('pending_surface',swap['fields']['surface']),
        ('pending_source',swap['fields']['source']),('current_surface',framebuffer['current_frame']['fields']['surface']),
        ('current_source',framebuffer['current_frame']['fields']['source']),('plane_count',surface['fields']['plane_count']['offset'])]:
        if output_fields[key]!=expected:raise ValueError('display ABI: output policy and surface/swap/current layouts disagree')
    if framebuffer['current_frame']['fields']['frame_size']!=framebuffer['hardware_io']['frame_width_field']:
        raise ValueError('display ABI: video budget and current frame dimensions disagree')
    emit_current_frame_header(framebuffer['current_frame'],directory)
    framebuffer['boot_framebuffer'] = boot_framebuffer_contract(image,classes,framebuffer['current_frame'],surface)
    framebuffer['shutdown']=shutdown_contract(image,classes,framebuffer,surface)
    emit_boot_framebuffer_header(framebuffer['boot_framebuffer'],directory)
    facade = emit_framebuffer_facade(framebuffer,classes,abi['symbols'],directory)
    symbols.update({name:int(address,16) for name,address in facade['symbols'].items()})
    profile = emit_profile_header(framebuffer['profile'],directory)
    symbols.update({name:int(address,16) for name,address in profile['symbols'].items()})
    if 'native_only_factories' in profile:
        from .h4_backends import emit_backend_bases
        symbols.update(emit_backend_bases(image, classes, abi['symbols'], profile, directory))
    adbe_lifecycle = constructor(image,image.regions(image.adbe_provider)[0],
                                 abi['symbols']['__ZTV16ADBE0Driver_Impl'])
    adbe = adbe_contract(image,classes,abi['symbols'],adbe_lifecycle)
    adbe_facade = emit_adbe_facade(adbe,classes,abi['symbols'],directory)
    symbols.update({name:int(address,16) for name,address in adbe_facade['symbols'].items()})
    block_lifecycle = constructor(image,image.regions(image.adbe_provider)[0],abi['symbols']['__ZTV5Block'])
    color = color_contract(image,classes,abi['symbols'],block_lifecycle)
    if color['initialization']['parent_fields']['provider']!=framebuffer['mobile_controller']['startup']['initial']['provider_field']:
        raise ValueError('display ABI: controller and color factory bind different providers')
    if color['initialization']['parent_fields']['profile']!=framebuffer['profile']['profile_field']:
        raise ValueError('display ABI: color factory and framebuffer profile getter disagree')
    if color['initialization']['parent_fields']['color']!=framebuffer['hardware_io']['color_field']:
        raise ValueError('display ABI: register access and color backend alias disagree')
    if color['initialization']['parent_fields']['timing']!=framebuffer['panel_completion']['timing_field']:
        raise ValueError('display ABI: panel completion and source timing backend alias disagree')
    color_facade = emit_color_facade(color,classes,abi['symbols'],directory)
    symbols.update({name:int(address,16) for name,address in color_facade['symbols'].items()})
    ioav_lifecycle=constructor(image,image.regions('com.apple.iokit.IOMobileGraphicsFamily')[0],
        abi['symbols']['__ZTV26IOAVHandlerInternalDisplay'])
    ioav=ioav_contract(image,classes,abi['symbols'],ioav_lifecycle,asynchronous)
    ioav_facade=emit_ioav_facade(ioav,classes,abi['symbols'],directory)
    symbols.update({name:int(address,16) for name,address in ioav_facade['symbols'].items()})
    # Include facade aliases in the same selected-provider binding file.
    (directory / 'display-symbols.txt').write_text(''.join(f'{v:x},{k}\n' for k,v in symbols.items()))
    record = {'provider': str(source.resolve()), 'provider_sha256': hashlib.sha256(image.data).hexdigest(),
              'abi': provider_abi,
              'hardware_verified': False,
              'classes': {name: {'instance_size': classes[name]['instance_size'], 'virtual_count': len(classes[name]['slots'])}
                          for name in ('IOMobileFramebuffer', 'AppleDisplayPipe',
                                       'IOSurface', 'OSData', *memory_classes, *event_classes)},
              'surface_contract': surface,
              'swap_contract': swap,
              'framebuffer_contract': framebuffer,
              'framebuffer_facade': facade,
              'profile_contract': profile,
              'asynchronous_contract': asynchronous,
              'adbe_facade': adbe_facade,
              'color_facade': color_facade,
              'ioav_facade': ioav_facade,
              'symbols': {k: hex(v) for k, v in symbols.items()}}
    (directory / 'display-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return {**record, 'bindings': symbols}
