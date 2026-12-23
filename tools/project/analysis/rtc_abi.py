"""Recover AppleARMRTC's iOS 13 ABI for the integrated D2045 child."""
from project.analysis.display_abi import constructor
from project.analysis.native_abi import validate_inherited_overrides
from project.analysis.pmgr_abi import calls


def rtc_bindings(image, abi, directory):
    classes = {c['name']: c for c in abi['classes']}
    service, base = classes['IOService'], classes['AppleARMRTC']
    regions, _ = image.regions('com.apple.driver.AppleARMPlatform')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV11AppleARMRTC'])
    prefix = '__ZN11AppleARMRTC'
    symbols = {prefix + 'C2EPK11OSMetaClass': c2, prefix + 'D2Ev': d2}
    methods = [
        ('__ZN9IOService4initEP12OSDictionary', '4initEP12OSDictionary'),
        ('__ZN9IOService4freeEv', '4freeEv'),
        ('__ZN9IOService5startEPS_', '5startEP9IOService'),
        ('__ZN9IOService4stopEPS_', '4stopEP9IOService'),
        ('__ZN15IORegistryEntry13setPropertiesEP8OSObject', '13setPropertiesEP8OSObject'),
        ('__ZN9IOService20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_',
         '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'),
    ]
    for original, local in methods:
        symbols[prefix + local] = base['slots'][service['slots'].index(abi['symbols'][original])]
    validate_inherited_overrides(base, service,
        {service['slots'].index(abi['symbols'][name]) for name, _ in methods})
    tail = [
        ('bool', 'handleStart', 'IOService *', 'EP9IOService'),
        ('bool', 'getCurrentDateTime', 'void *', 'EPv'),
        ('bool', 'setCurrentDateTime', 'const void *', 'EPKv'),
        ('IOReturn', 'setAlarm', 'const void *', 'EPKv'),
        ('void', 'disableAlarm', '', 'Ev'),
        ('UInt64', 'getGMTTimeOfDay', '', 'Ev'),
        ('void', 'setGMTTimeOfDay', 'UInt64', 'Ey'),
        ('void', 'getUTCTimeOfDay', 'UInt64 *, UInt32 *', 'EPyPj'),
        ('void', 'setUTCTimeOfDay', 'UInt64, UInt32', 'Eyj'),
    ]
    header = '''/* Generated from the selected native iOS 13 AppleARMRTC. */
#pragma once
#include <IOKit/IOService.h>
#include <IOKit/IOLocks.h>
class AppleARMRTC : public IOService {
    OSDeclareAbstractStructors(AppleARMRTC)
protected:
'''
    header += f'    UInt8 nativeState[{base["instance_size"] - service["instance_size"]}];\n'
    header += '''public:
    bool init(OSDictionary *) override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    void free() override;
    IOReturn setProperties(OSObject *) override;
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
'''
    pure = abi['symbols']['___cxa_pure_virtual']
    for (result, name, args, encoding), address in zip(tail, base['slots'][len(service['slots']):], strict=True):
        header += f'    virtual {result} {name}({args})' + (' = 0' if address == pure else '') + ';\n'
        if address != pure:
            symbols[prefix + str(len(name)) + name + encoding] = address
    header += '};\n'
    header += f'static_assert(sizeof(AppleARMRTC) == {base["instance_size"]}, "native RTC layout");\n'
    image.function_starts = sorted({v for c in classes.values() for v in c['slots']})
    # getGMTTimeOfDay calls getCurrentDateTime virtually, then the native
    # calendar-to-epoch helper directly. Bind that helper from this provider.
    (conversion,) = calls(image, base['slots'][len(service['slots']) + 5])
    symbols['_n51_rtc_date_to_seconds'] = conversion[1]
    header += 'extern "C" UInt64 n51_rtc_date_to_seconds(const void *);\n'
    (directory / 'NativeD2045RTC.h').write_text(header)
    return symbols, {'super': base['super'], 'size': base['instance_size'],
                     'virtual_count': len(base['slots'])}
