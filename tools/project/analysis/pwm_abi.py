"""Native iOS 13 AppleARMPWM parent for the D2045 vibration backend."""
from project.analysis.display_abi import constructor
from project.analysis.native_abi import validate_inherited_overrides


def pwm_bindings(image, abi, directory):
    classes = {c['name']: c for c in abi['classes']}
    base, service = classes['AppleARMPWM'], classes['IOService']
    regions, _ = image.regions('com.apple.driver.AppleARMPlatform')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV11AppleARMPWM'])
    prefix = '__ZN11AppleARMPWM'
    symbols = {prefix + 'C2EPK11OSMetaClass': c2, prefix + 'D2Ev': d2,
               prefix + '5startEP9IOService': base['slots'][service['slots'].index(abi['symbols']['__ZN9IOService5startEPS_'])]}
    for suffix in ('15configureReportEP19IOReportChannelListjPvS2_',
                   '12updateReportEP19IOReportChannelListjPvS2_',
                   '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'):
        symbols[prefix + suffix] = base['slots'][service['slots'].index(abi['symbols']['__ZN9IOService' + suffix])]
    validate_inherited_overrides(base, service,
        {service['slots'].index(abi['symbols']['__ZN9IOService' + suffix]) for suffix in (
            '5startEPS_', '15configureReportEP19IOReportChannelListjPvS2_',
            '12updateReportEP19IOReportChannelListjPvS2_',
            '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_')})
    methods = [
        ('void', 'createChildNubs', 'IORegistryEntry *', 'EP15IORegistryEntry'),
        ('UInt64', 'getFrequency', '', 'Ev'),
        ('IOReturn', 'startPWM', 'const UInt8 *, UInt64, UInt64, UInt32', 'EPKhyyj'),
        ('IOReturn', 'startPWM', 'const UInt8 *, UInt64, UInt64, UInt64, UInt32', 'EPKhyyyj'),
        ('IOReturn', 'stopPWM', '', 'Ev'),
        ('IOReturn', 'enablePWM', 'const UInt8 *, bool', 'EPKhb'),
        *[('IOReturn', f'nativePWM{i}', '', 'Ev') for i in range(6,14)],
    ]
    header = '''/* Generated from the selected native iOS 13 AppleARMPWM. */
#pragma once
#include <IOKit/IOService.h>
class AppleARMPWM : public IOService {
    OSDeclareAbstractStructors(AppleARMPWM)
public:
    bool start(IOService *) override;
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *) override;
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *) override;
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
'''
    pure = abi['symbols']['___cxa_pure_virtual']
    for (result, name, args, encoding), address in zip(methods, base['slots'][len(service['slots']):], strict=True):
        header += f'    virtual {result} {name}({args})' + (' = 0' if address == pure else '') + ';\n'
        if address != pure:
            symbols[prefix + str(len(name)) + name + encoding] = address
    header += '};\n'
    header += f'static_assert(sizeof(AppleARMPWM) == {base["instance_size"]}, "native PWM layout");\n'
    (directory / 'NativeD2045PWM.h').write_text(header)
    return symbols, {'super': base['super'], 'size': base['instance_size'],
                     'virtual_count': len(base['slots'])}
