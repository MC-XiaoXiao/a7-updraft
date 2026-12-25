"""Bind inherited IOKit methods and native C++ vtable tails."""
from project.abi.core import constructor, validate_inherited_overrides


def mangle_method(class_name: str, method_name: str, params_encoding: str) -> str:
    return f'__ZN{len(class_name)}{class_name}{len(method_name)}{method_name}{params_encoding}'


def bind_overrides(base: dict, service: dict, exports: dict,
                   pairs: list[tuple[str, str]], *, validate_against: dict | None = None) -> dict[str, int]:
    symbols = {}
    declared = set()
    for original, local in pairs:
        slot = service['slots'].index(exports[original])
        declared.add(slot)
        symbols[local] = base['slots'][slot]
    if validate_against is not None:
        validate_inherited_overrides(base, validate_against, declared)
    return symbols


def bind_tail_slots(class_name: str, base_slots: list[int], start_index: int, methods,
                    pure: int | None = None) -> tuple[dict[str, int], list[str]]:
    symbols, lines = {}, []
    for (result, name, args, encoding), address in zip(methods, base_slots[start_index:], strict=True):
        suffix = ' = 0' if address == pure else ''
        lines.append(f'    virtual {result} {name}({args}){suffix};')
        if address != pure:
            symbols[mangle_method(class_name, name, encoding)] = address
    return symbols, lines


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
