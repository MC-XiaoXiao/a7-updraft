"""Recover the AppleARMFunctionCharger interface used by the D2045 backend."""
from project.analysis.display_abi import constructor
from project.analysis.native_abi import canonical_moves, match_instructions


# Methods appended to the AppleARMFunction primary vtable.
METHODS = [
    ('bool', 'startCharger', 'IOService *', 'EP9IOService'),
    ('IOReturn', 'enableStatusInterrupts', 'bool', 'Eb'),
    ('IOReturn', 'enableErrorInterrupts', 'bool', 'Eb'),
    ('IOReturn', 'unsupportedControl', 'UInt32', 'Ej'),
    ('IOReturn', 'enableEOCInterrupt', 'bool', 'Eb'),
    ('bool', 'registerCallback', 'void (*)(void *, void *, UInt32), void *', 'EPFvPvS0_jES0_'),
    ('OSSet *', 'copyAdapterTypes', 'bool', 'Eb'),
    ('bool', 'externalConnected', '', 'Ev'),
    ('IOReturn', 'getChargerStatus', 'bool *, bool *, bool *, const char **', 'EPbS0_S0_PPKc'),
    ('void', 'nativeSlot26', '', 'Ev'),
    ('IOReturn', 'setInputCurrent', 'UInt32', 'Ej'),
    ('UInt32', 'inputCurrentSetting', 'UInt32, UInt32 *, UInt32 *', 'EjPjS0_'),
    ('UInt32', 'maxInputCurrent', '', 'Ev'),
    ('UInt32', 'rampInputCurrent', 'UInt32, UInt32, UInt32', 'Ejjj'),
    ('IOReturn', 'nativeSlot31', 'UInt32', 'Ej'),
    ('IOReturn', 'setChargeCurrentLimit', 'UInt32, UInt32', 'Ejj'),
    ('IOReturn', 'resetCharger', '', 'Ev'),
    ('IOReturn', 'resetEndOfCharge', 'UInt32', 'Ej'),
    ('IOReturn', 'unsupportedEOC', 'UInt32', 'Ej'),
    ('UInt32', 'getChargeCurrent', '', 'Ev'),
    ('UInt32', 'nativeSlot37', '', 'Ev'),
    ('IOReturn', 'readVBUS', 'SInt32 *', 'EPi'),
    ('IOReturn', 'readChargerTemperature', 'SInt32 *', 'EPi'),
    ('IOReturn', 'readInputVoltage', 'SInt32 *', 'EPi'),
    ('IOReturn', 'readInputCurrent', 'SInt32 *', 'EPi'),
    ('IOReturn', 'readBatteryVoltage', 'SInt32 *', 'EPi'),
    ('void', 'nativeSlot43', 'OSDictionary *', 'EP12OSDictionary'),
    ('void', 'setDebugProperties', 'OSDictionary *', 'EP12OSDictionary'),
    ('OSObject *', 'copyDebugProperty', 'const char *', 'EPKc'),
]


def charger_bindings(image, abi, directory):
    classes = {c['name']: c for c in abi['classes']}
    base = classes['AppleARMFunctionCharger']
    parent = classes[base['super']]
    regions, _ = image.regions('com.apple.driver.AppleARMPMU')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV23AppleARMFunctionCharger'])
    prefix = '__ZN23AppleARMFunctionCharger'
    symbols = {prefix + 'C2EPK11OSMetaClass': c2, prefix + 'D2Ev': d2,
               prefix + '12callFunctionEPvS0_S0_': base['slots'][len(parent['slots']) - 1]}
    # The family stores the value in its state, then sends event 2 through
    # callback(target, this, event). D2207 calls it from resetEndOfCharge.
    start, size = image.section('com.apple.driver.AppleARMPMU', b'__TEXT_EXEC', b'__text')
    code = [(start, canonical_moves(image.read(start, size)))]
    def callbacks(prefix):
        return [pc for args in ('aa0803e1 52800042', '52800042 aa0803e1')
                for pc in match_instructions(code, prefix + args + ' d61f0060 d65f03c0')]

    separate = callbacks(
        'f9400009/ffc003ff b9000121/ffc003ff f9400003/ffc003ff b4000003/ff00001f '
        'aa0003e8 f9400000/ffc003ff ')
    paired = callbacks(
        'a9400c09/ffc07fff b9000121/ffc003ff b4000003/ff00001f '
        'aa0003e8 f9400000/ffc003ff ')
    helper, = separate + paired
    if paired:
        state = ((image.word(helper) >> 15) & 0x7f) * 8
        callback, target = state + 8, ((image.word(helper + 16) >> 10) & 4095) * 8
    else:
        state, callback, target = [((image.word(helper + offset) >> 10) & 4095) * 8
                                   for offset in (0, 8, 20)]
    layout = {name: offset - parent['instance_size'] for name, offset in
              [('chargerState', state), ('callback', callback), ('callbackTarget', target)]}
    state_field = ((image.word(helper + 4) >> 10) & 4095) * 4
    header = '''/* Generated from the selected AppleARMPMU charger provider. */
#pragma once
#include "NativeARMFunction.h"
#include <libkern/c++/OSSet.h>
#include <libkern/c++/OSDictionary.h>
class AppleARMFunctionCharger : public AppleARMFunction {
    OSDeclareAbstractStructors(AppleARMFunctionCharger)
protected:
'''
    header += f'    struct {{ UInt8 prefix[{state_field}]; UInt32 endOfCharge; }} *chargerState;\n'
    header += '''
    void (*callback)(void *, void *, UInt32);
    void *callbackTarget;
public:
    IOReturn callFunction(void *, void *, void *) override;
'''
    pure = abi['symbols']['___cxa_pure_virtual']
    for (result, name, args, encoding), address in zip(METHODS, base['slots'][len(parent['slots']):], strict=True):
        header += f'    virtual {result} {name}({args})' + (' = 0' if address == pure else '') + ';\n'
        if address != pure:
            symbols[prefix + str(len(name)) + name + encoding] = address
    header += '''#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
    static void assertNativeLayout() {
'''
    for name, delta in layout.items():
        header += (f'        static_assert(__builtin_offsetof(AppleARMFunctionCharger, {name}) == '
                   f'sizeof(AppleARMFunction) + {delta}, "native {name}");\n')
    header += '''
    }
#pragma clang diagnostic pop
};
'''
    header += (f'static_assert(sizeof(AppleARMFunctionCharger) == sizeof(AppleARMFunction) + '
               f'{base["instance_size"] - parent["instance_size"]}, "native charger layout");\n')
    (directory / 'NativeD2045Charger.h').write_text(header)
    return symbols, {'super': base['super'], 'size': base['instance_size'],
                     'virtual_count': len(base['slots']), 'after_parent': layout,
                     'end_of_charge_in_state': state_field, 'end_of_charge_helper': hex(helper)}
