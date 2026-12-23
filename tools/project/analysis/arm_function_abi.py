"""Bind the shared AppleARMFunction ABI, independently of any peripheral."""
from project.analysis.display_abi import constructor
from project.analysis.native_abi import validate_inherited_overrides


def arm_function_bindings(image, abi, directory):
    classes = {c['name']: c for c in abi['classes']}
    base, function = classes['OSObject'], classes['AppleARMFunction']
    regions, _ = image.regions('com.apple.driver.AppleARMPlatform')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV16AppleARMFunction'])
    init_function, call_function = function['slots'][len(base['slots']):]
    free_slot = base['slots'].index(abi['symbols']['__ZN8OSObject4freeEv'])
    validate_inherited_overrides(function, base, {free_slot})
    symbols = {
        '__ZN16AppleARMFunctionC2EPK11OSMetaClass': c2,
        '__ZN16AppleARMFunctionD2Ev': d2,
        '__ZN16AppleARMFunction4freeEv': function['slots'][free_slot],
        '__ZN16AppleARMFunction12initFunctionEP9IOServiceP6OSDataPK8OSSymbol': init_function,
        '__ZN16AppleARMFunction12callFunctionEPvS0_S0_': call_function,
    }
    header = '''/* Generated from the selected native iOS 13 AppleARMFunction. */
#pragma once
#include <IOKit/IOService.h>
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
'''
    for name in ('IOService', 'OSObject', 'AppleARMFunction'):
        header += f'static_assert(sizeof({name}) == {classes[name]["instance_size"]}, "native {name} layout");\n'
    (directory / 'NativeARMFunction.h').write_text(header)
    return symbols, {'super': function['super'], 'size': function['instance_size'],
                     'virtual_count': len(function['slots'])}
