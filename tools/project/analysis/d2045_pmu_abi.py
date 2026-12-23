"""Bind the native iOS 13 AppleDialogPMU framework for the D2045 subclass."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

from project.analysis.display_abi import constructor
from project.analysis.native_abi import ProviderImage, inspect_classes, validate_inherited_overrides
from project.analysis.pmgr_abi import calls
from project.analysis.arm_function_abi import arm_function_bindings


def pmu_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    abi = inspect_classes(source, kernel, directory)
    classes = {c['name']: c for c in abi['classes']}
    image = ProviderImage(source)
    base = classes['AppleDialogPMU']
    parent = classes['IOInterruptController']
    service = classes['IOService']
    regions, _ = image.regions('com.apple.driver.AppleDialogPMU')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV14AppleDialogPMU'])
    prefix = '__ZN14AppleDialogPMU'
    symbols = {prefix + 'C2EPK11OSMetaClass': c2, prefix + 'D2Ev': d2}
    for original, local in [
        ('__ZN9IOService4freeEv', prefix + '4freeEv'),
        ('__ZNK15IORegistryEntry12copyPropertyEPKc', '__ZNK14AppleDialogPMU12copyPropertyEPKc'),
        ('__ZN9IOService5startEPS_', prefix + '5startEP9IOService'),
        ('__ZNK9IOService11getWorkLoopEv', '__ZNK14AppleDialogPMU11getWorkLoopEv'),
        ('__ZN9IOService13setPowerStateEmPS_', prefix + '13setPowerStateEmP9IOService'),
    ]:
        symbols[local] = base['slots'][service['slots'].index(abi['symbols'][original])]
    validate_inherited_overrides(base, parent, {service['slots'].index(abi['symbols'][n]) for n in (
        '__ZN9IOService4freeEv', '__ZNK15IORegistryEntry12copyPropertyEPKc',
        '__ZN9IOService5startEPS_', '__ZNK9IOService11getWorkLoopEv',
        '__ZN9IOService13setPowerStateEmPS_')})
    # These names describe the recovered interface; optional framework entries
    # stay bound to their original implementations and are never replaced.
    tail = [
        ('readRegisters', 'EjPvj', 'IOReturn', 'UInt32, void *, UInt32'),
        ('writeRegisters', 'EjPKvj', 'IOReturn', 'UInt32, const void *, UInt32'),
        ('copyDebugProperty', 'EPKc', 'OSObject *', 'const char *'),
        ('setDebugProperties', 'EP12OSDictionary', 'void', 'OSDictionary *'),
        ('testMode', 'Ebb', 'IOReturn', 'bool, bool'),
        ('readADCGated', 'EjjPj', 'IOReturn', 'UInt32, UInt32, UInt32 *'),
        ('nativeOption6', 'Ev', 'void', ''),
        ('nativeOption7', 'Ev', 'void', ''),
        ('nativeOption8', 'Ev', 'void', ''),
        ('finishStart', 'EP9IOService', 'bool', 'IOService *'),
        ('readEvents', 'EPh', 'IOReturn', 'UInt8 *'),
        ('getConfig', 'EP9IOService', 'const UInt8 *', 'IOService *'),
        ('readCurrent', 'EjPi', 'IOReturn', 'UInt32, SInt32 *'),
        ('readVoltage', 'EjPi', 'IOReturn', 'UInt32, SInt32 *'),
        ('readTemperature', 'EjPi', 'IOReturn', 'UInt32, SInt32 *'),
        ('accumulatedGated', 'EhPy', 'IOReturn', 'UInt8, UInt64 *'),
        ('setPowerStateGated', 'Em', 'IOReturn', 'unsigned long'),
        ('shutdownGated', 'Ev', 'IOReturn', ''),
        ('restartGated', 'Eb', 'bool', 'bool'),
    ]
    for (name, encoding, _, _), address in zip(tail, base['slots'][len(parent['slots']):], strict=True):
        symbols[prefix + str(len(name)) + name + encoding] = address
    header = '''/* Generated from the selected native iOS 13 AppleDialogPMU provider. */
#pragma once
#include <IOKit/IOInterruptController.h>
#include <libkern/c++/OSDictionary.h>
#include <IOKit/IOCommandGate.h>
#include <IOKit/IOWorkLoop.h>
#include <IOKit/IOLib.h>
#include "NativeARMFunction.h"
class AppleDialogPMU : public IOInterruptController {
    OSDeclareAbstractStructors(AppleDialogPMU)
protected:
    UInt32 debugFlags;
    bool debugWake;
    UInt8 reserved165[3];
    IOCommandGate *commandGate;
    bool halting;
    UInt8 reserved177[3];
    UInt32 interruptHack;
    UInt32 adcState;
    UInt8 adcMode;
    bool adcSleeping;
    UInt8 reserved190[2];
    void *traceBuffer;
    const UInt8 *pmuConfig;
    IOWorkLoop *nativeLoop;
    IOService *iic;
    IOLock *registerLock;
    void *registerThread;
    UInt64 reserved240;
    AppleDialogPMU *proxy;
    bool hasPanicReset;
    UInt8 reserved257[7];
public:
    void free() override;
    OSObject *copyProperty(const char *) const override;
    bool start(IOService *) override;
    IOWorkLoop *getWorkLoop() const override;
    IOReturn setPowerState(unsigned long, IOService *) override;
'''
    for name, _, result, args in tail:
        header += f'    virtual {result} {name}({args});\n'
    header += '#pragma clang diagnostic push\n#pragma clang diagnostic ignored "-Winvalid-offsetof"\n'
    header += '    static void assertNativeLayout() {\n'
    for member, offset in [('commandGate', 168), ('halting', 176), ('adcState', 184),
                           ('traceBuffer', 192), ('pmuConfig', 200), ('nativeLoop', 208),
                           ('iic', 216), ('registerLock', 224), ('registerThread', 232),
                           ('proxy', 248), ('hasPanicReset', 256)]:
        header += f'        static_assert(__builtin_offsetof(AppleDialogPMU, {member}) == {offset}, "native {member} offset");\n'
    header += '    }\n#pragma clang diagnostic pop\n'
    header += '};\n'
    for name in ('IOService', 'IOInterruptController', 'AppleDialogPMU'):
        header += f'static_assert(sizeof({name}) == {classes[name]["instance_size"]}, "native {name} layout");\n'
    function_symbols, function_class = arm_function_bindings(image, abi, directory)
    symbols.update(function_symbols)
    from project.analysis.battery_abi import charger_bindings
    charger_symbols, charger_class = charger_bindings(image, abi, directory)
    symbols.update(charger_symbols)
    from project.analysis.rtc_abi import rtc_bindings
    rtc_symbols, rtc_class = rtc_bindings(image, abi, directory)
    symbols.update(rtc_symbols)
    from project.analysis.pwm_abi import pwm_bindings
    pwm_symbols, pwm_class = pwm_bindings(image, abi, directory)
    symbols.update(pwm_symbols)
    image.function_starts = sorted({v for c in classes.values() for v in c['slots']})
    start_index = service['slots'].index(abi['symbols']['__ZN9IOService5startEPS_'])
    watchdog = classes.get('AppleS5L8960XWatchDogTimer') or classes['AppleARMWatchdogTimer']
    factory = []
    for _, target, args in calls(image, watchdog['slots'][start_index]):
        if args.get(1):
            try:
                key = image.read(args[1], len(b'function-panic_halt_helper\0'))
            except ValueError:
                continue
            if key == b'function-panic_halt_helper\0':
                factory.append(target)
    (factory_address,) = factory
    symbols['_n51_pmu_function_with_provider'] = factory_address
    symbols['_n51_pmu_iic_polled'] = classes['AppleARMIICDevice']['slots'][len(service['slots']) + 3]
    header += 'extern "C" AppleARMFunction *n51_pmu_function_with_provider(IOService *, const char *);\n'
    header += 'extern \"C\" IOReturn n51_pmu_iic_polled(IOService *, UInt32);\n'
    (directory / 'NativeD2045PMU.h').write_text(header)
    (directory / 'd2045-pmu-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in symbols.items()))
    record = {
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'classes': {n: {'super': classes[n]['super'], 'size': classes[n]['instance_size'],
                        'virtual_count': len(classes[n]['slots'])}
                    for n in ('IOService', 'IOInterruptController', 'AppleDialogPMU', 'AppleD2207PMU')},
        'symbols': {n: hex(a) for n, a in symbols.items()},
        'scope': 'Native AppleDialogPMU transport, locking and framework; reconstructed D2045 hardware subclass',
    }
    record['classes']['AppleARMFunction'] = function_class
    record['classes']['AppleARMFunctionCharger'] = charger_class
    record['classes']['AppleARMRTC'] = rtc_class
    record['classes']['AppleARMPWM'] = pwm_class
    (directory / 'd2045-pmu-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
