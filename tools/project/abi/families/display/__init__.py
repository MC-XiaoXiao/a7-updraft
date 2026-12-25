"""Recover the display transport ABI from the selected native providers."""
from __future__ import annotations

from copy import copy
import hashlib
import json
from pathlib import Path
import struct

from project.abi.core import (
    ProviderContext, adrp_target, calls, constructor, match_instructions, stack_frame_lifecycle,
)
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
    supported = {'Darwin Kernel Version 19.': 'iOS 13 arm64',
                 'Darwin Kernel Version 20.': 'iOS 14 arm64',
                 'Darwin Kernel Version 21.': 'iOS 15 arm64'}
    provider_abi = next((name for prefix, name in supported.items() if image.darwin_version.startswith(prefix)), None)
    require(provider_abi is not None, 'unsupported provider for the selected display ABI')
    require(struct.unpack_from('<I', image.data, 8)[0] == 0, 'arm64e provider is unsupported')
    if not classes['AppleDisplayPipe']['super']:
        classes = {name: row.copy() for name, row in classes.items()}
        abi = dict(abi, symbols=ctx.exports.copy())
        framebuffer_registrations(image, classes, abi)
    image.function_starts = sorted({a for c in classes.values() for a in c['slots'] if a})
    return abi, classes, image, provider_abi


def display_transport(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    abi, classes, image, _ = _display_provider(ctx)
    symbols: dict[str, int] = {}
    service = classes['IOService']
    controller, function = classes['AppleARMMIPIDSIController'], classes['AppleARMFunction']
    require(controller['super'] == 'IOService' and controller['instance_size'] == service['instance_size'] + 8,
            'MIPI controller inheritance/state layout changed')
    tail = controller['slots'][len(service['slots']):]
    pure = abi['symbols']['___cxa_pure_virtual']
    require(len(tail) == 13 and tail[:7] == [pure] * 7, 'MIPI native interface changed')
    # Three iOS 13 additions follow the seven legacy transport methods. Keep
    # their native unsupported/zero/unsupported behavior; do not shift nubs.
    require(image.read(tail[7], 12) == image.read(tail[9], 12), 'native optional MIPI methods differ')
    require(image.read(tail[8], 8) == struct.pack('<II', 0x52800000, 0xd65f03c0),
            'native optional MIPI zero method changed')
    regions, _ = image.regions('com.apple.driver.AppleARMPlatform')
    for name in ('AppleARMMIPIDSIController', 'AppleARMFunction'):
        c2, d2 = constructor(image, regions, abi['symbols'][f'__ZTV{len(name)}{name}'])
        symbols[f'__ZN{len(name)}{name}C2EPK11OSMetaClass'] = c2
        symbols[f'__ZN{len(name)}{name}D2Ev'] = d2
    for symbol, index in [('__ZN25AppleARMMIPIDSIController13nativeOption7Ev', 7),
                          ('__ZN25AppleARMMIPIDSIController13nativeOption8Ev', 8),
                          ('__ZN25AppleARMMIPIDSIController13nativeOption9Ev', 9),
                          ('__ZN25AppleARMMIPIDSIController9createNubEP15IORegistryEntryPS_', 10),
                          ('__ZN25AppleARMMIPIDSIController13enumerateNubsEP9IOService', 11),
                          ('__ZN25AppleARMMIPIDSIController13nativeCompareEPK9IOServiceP8OSStringPS4_', 12)]:
        symbols[symbol] = tail[index]
    set_properties = abi['symbols']['__ZN15IORegistryEntry13setPropertiesEP8OSObject']
    index = service['slots'].index(set_properties)
    require(controller['slots'][index] != set_properties, 'native MIPI setProperties override absent')
    symbols['__ZN25AppleARMMIPIDSIController13setPropertiesEP8OSObject'] = controller['slots'][index]
    base = classes['OSObject']
    require(function['super'] == 'OSObject' and function['instance_size'] == base['instance_size'] + 24
            and len(function['slots']) == len(base['slots']) + 2, 'AppleARMFunction layout changed')
    symbols['__ZN16AppleARMFunction12initFunctionEP9IOServiceP6OSDataPK8OSSymbol'] = function['slots'][-2]
    symbols['__ZN16AppleARMFunction12callFunctionEPvS0_S0_'] = function['slots'][-1]
    call_entry=function['slots'][-1]
    call_words=struct.unpack('<11I',image.read(call_entry,44))
    require(call_words[:3]==(0xaa0303e6,0xaa0203e5,0xaa0103e4)
        and call_words[3]&0x9f00001f==0x90000008
        and call_words[4]&0xffc003ff==0xf9400101
        and call_words[5:8]==(0xa9410c08,0xf9400109,0xf941d527)
        and set(call_words[8:10])=={0xaa0803e0,0x52800002} and call_words[10]==0xd61f00e0,
        'AppleARMFunction platform forwarding changed')
    function_call={'entry':hex(call_entry),'provider_field':16,'data_field':24,'name_field':32,
        'call_symbol_cell':hex(adrp_target(call_entry+12,call_words[3])+((call_words[4]>>10)&4095)*8),
        'platform_function_slot':117}
    index = base['slots'].index(abi['symbols']['__ZN8OSObject4freeEv'])
    symbols['__ZN16AppleARMFunction4freeEv'] = function['slots'][index]
    # Recover withProvider through two native clients and named function keys.
    start_index = service['slots'].index(abi['symbols']['__ZN9IOService5startEPS_'])
    helpers = []
    for name, key in [('AppleARMPWMBacklight', b'function-backlight_enable'),
                      ('AppleSynopsysMIPIDSIController', b'function-gpio')]:
        matches = []
        for _, target, args in calls(image, classes[name]['slots'][start_index]):
            try:
                if args.get(1) and image.read(args[1], len(key) + 1) == key + b'\0':
                    matches.append(target)
            except ValueError:
                pass
        require(len(matches) == 1, f'{name} function factory is absent or ambiguous')
        helpers += matches
    require(helpers[0] == helpers[1], 'native function factory clients disagree')
    symbols['_n51_display_function_with_provider'] = helpers[0]
    # The SAC factory is a seven-argument native interface in iOS 13. Locate
    # its actual client calls; no old ARMPlatform offsets are reused.
    sac_helpers = []
    for start, size in image.regions('com.apple.driver.AppleSynopsysMIPIDSI')[0]:
        end = (start + size) & ~3
        require(size <= 131072, 'native DSI text exceeds call graph scan bound')
        image.function_starts.append(end)
        for _, target, args in calls(image, start, end=end):
            try:
                if args.get(1) and image.read(args[1], 14) == b'function-saca\0':
                    sac_helpers.append(target)
            except ValueError:
                pass
    require(len(set(sac_helpers)) == 1, 'native SAC aggressor factory absent or ambiguous')
    symbols['_n51_display_sac_aggressor'] = sac_helpers[0]
    # Provider clock and power entry points are retained native operations.
    device_tail = classes['AppleARMIODevice']['slots'][len(service['slots']):]
    require(len(device_tail) == 10, 'AppleARMIODevice interface changed')
    symbols['_n51_display_clock_frequency'] = device_tail[3]
    for label, trace in [('clock', 0x05070000), ('power', 0x05070004)]:
        candidates = [a for a in device_tail if any(c[2].get(0) == trace for c in calls(image, a))]
        require(len(candidates) == 1, f'native {label} trace signature differs')
        symbols[f'_n51_display_{label}_gate'] = candidates[0]
    iic = classes['AppleARMIICDevice']['slots'][len(service['slots']):]
    require(len(iic) == 6, 'native IIC interface changed')
    symbols['_n51_display_iic_transfer'] = iic[4]
    nub_tail = classes['AppleARMMIPIDSIDevice']['slots'][len(service['slots']):]
    require(len(nub_tail) == 9, 'native MIPI nub interface changed')
    for label, target in zip(('power', 'high_speed', 'video', 'short_write', 'long_write'), nub_tail[1:6]):
        symbols['_n51_display_nub_' + label] = target
    directory.mkdir(parents=True, exist_ok=True)
    header = '''/* Generated from the selected arm64 display transport provider. */
#pragma once
#include <IOKit/IOService.h>
#include <IOKit/IOWorkLoop.h>
#include <libkern/c++/OSData.h>
#include <libkern/c++/OSSymbol.h>
class AppleARMFunction : public OSObject {
    OSDeclareAbstractStructors(AppleARMFunction)
protected:
    IOService *functionProvider;
    OSData *functionData;
    const OSSymbol *functionName;
public:
    void free() override;
    virtual bool initFunction(IOService *, OSData *, const OSSymbol *);
    virtual IOReturn callFunction(void *, void *, void *);
};
class AppleARMMIPIDSIController : public IOService {
    OSDeclareAbstractStructors(AppleARMMIPIDSIController)
protected:
    bool powered;
    UInt8 nativePadding[7];
public:
    IOReturn setProperties(OSObject *) override;
    virtual IOReturn setDSIPower(bool) = 0;
    virtual IOReturn setDSIHighSpeed(bool) = 0;
    virtual IOReturn setDSIVideo(bool) = 0;
    virtual IOReturn writeDSIShort(UInt8, UInt8, UInt8) = 0;
    virtual IOReturn writeDSILong(UInt8, const UInt8 *, UInt64) = 0;
    virtual IOReturn readDSIShort(UInt8, UInt8 *) = 0;
    virtual IOReturn readDSILong(UInt8, UInt8 *, UInt64 *) = 0;
    virtual IOReturn nativeOption7();
    virtual IOReturn nativeOption8();
    virtual IOReturn nativeOption9();
    virtual IOService *createNub(IORegistryEntry *, AppleARMMIPIDSIController *);
    virtual void enumerateNubs(IOService *);
    virtual bool nativeCompare(const IOService *, OSString *, OSString **);
};
extern "C" AppleARMFunction *n51_display_function_with_provider(IOService *, const char *);
extern "C" IOReturn n51_display_clock_gate(IOService *, UInt32, UInt32);
extern "C" IOReturn n51_display_power_gate(IOService *, UInt32, UInt32 *, UInt32);
extern "C" IOReturn n51_display_iic_transfer(IOService *, UInt32, UInt32, UInt8 *, UInt32, UInt8 *);
extern "C" IOReturn n51_display_nub_power(IOService *, bool);
extern "C" IOReturn n51_display_nub_high_speed(IOService *, bool);
extern "C" IOReturn n51_display_nub_video(IOService *, bool);
extern "C" IOReturn n51_display_nub_short_write(IOService *, UInt8, UInt8, UInt8);
extern "C" IOReturn n51_display_nub_long_write(IOService *, UInt8, const UInt8 *, UInt64);
'''
    for name in ('IOService', 'OSObject', 'OSData', 'AppleARMFunction', 'AppleARMMIPIDSIController'):
        header += f'static_assert(sizeof({name}) == {classes[name]["instance_size"]}, "native {name} layout");\n'
    (directory / 'NativeDisplay.h').write_text(header)
    (directory / 'display-transport-symbols.txt').write_text(
        ''.join(f'{v:x},{k}\n' for k, v in symbols.items()))
    record = {'provider_sha256': hashlib.sha256(image.data).hexdigest(),
              'classes': {name: {'instance_size': classes[name]['instance_size'],
                                 'virtual_count': len(classes[name]['slots'])}
                          for name in ('IOService', 'AppleARMFunction', 'AppleARMMIPIDSIController',
                                       'AppleARMMIPIDSIDevice', 'AppleARMIICDevice')},
              'arm_function_call': function_call, 'hardware_verified': False}
    (directory / 'display-transport-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return {**record, 'bindings': symbols}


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
    adbe_lifecycle = constructor(image,image.regions('com.apple.driver.AppleH7ADBE0')[0],
                                 abi['symbols']['__ZTV16ADBE0Driver_Impl'])
    adbe = adbe_contract(image,classes,abi['symbols'],adbe_lifecycle)
    adbe_facade = emit_adbe_facade(adbe,classes,abi['symbols'],directory)
    symbols.update({name:int(address,16) for name,address in adbe_facade['symbols'].items()})
    block_lifecycle = constructor(image,image.regions('com.apple.driver.AppleH7ADBE0')[0],abi['symbols']['__ZTV5Block'])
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
