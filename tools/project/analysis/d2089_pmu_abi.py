"""Bind D2089's native PMU, I2C timing and sensor framework."""
import json
import struct

from project.analysis.d2045_pmu_abi import pmu_bindings
from project.analysis.native_abi import ProviderImage, inspect_classes
from project.analysis.pmgr_abi import resolve


def d2089_bindings(source, kernel, directory):
    image = ProviderImage(source)
    record = pmu_bindings(source, kernel, directory)
    abi = inspect_classes(source, kernel, directory)
    classes = {c['name']: c for c in abi['classes']}
    service = classes['IOService']
    iic = classes['AppleARMIICDevice']
    # 16H88 AppleDialogPMU::_getIICTransferDuration dispatches through the
    # second AppleARMIICDevice tail entry, copying four 32-bit bus fields.
    symbols = {'_d2089_iic_bus_info': iic['slots'][len(service['slots']) + 1]}
    sensor_start, sensor_size = image.section('com.apple.driver.AppleEmbeddedTempSensor', b'__TEXT_EXEC', b'__text')
    start, size = image.section('com.apple.driver.AppleD2207PMU', b'__TEXT_EXEC', b'__text')
    _, stubs = image.regions('com.apple.driver.AppleD2207PMU')
    sensor_calls = set()
    for offset, (word,) in enumerate(struct.iter_unpack('<I', image.read(start, size))):
        if word & 0x7c000000 != 0x14000000:
            continue
        immediate = word & 0x3ffffff
        if immediate & 0x2000000:
            immediate -= 0x4000000
        target = start + 4 * offset + 4 * immediate
        if any(a <= target < a + n for a, n in stubs):
            target = resolve(image, target)
        if sensor_start <= target < sensor_start + sensor_size:
            sensor_calls.add(target)
    factory, = sensor_calls
    symbols['_d2089_register_sensor'] = factory
    base_symbols = (directory / 'd2045-pmu-symbols.txt').read_text()
    (directory / 'd2089-pmu-symbols.txt').write_text(
        base_symbols + ''.join(f'{a:x},{n}\n' for n, a in symbols.items()))
    (directory / 'NativeD2089Extras.h').write_text('''/* Selected native provider entry points. */
#pragma once
#include "NativeD2045PMU.h"
extern "C" IOReturn d2089_iic_bus_info(IOService *, UInt32 *);
extern "C" IOService *d2089_register_sensor(IOService *, IOService *, UInt32,
    const char *, const char *, IOReturn (*)(OSObject *, UInt32, SInt32 *), UInt32);
''')
    record['d2089_symbols'] = {n: hex(a) for n, a in symbols.items()}
    record['scope'] = 'D2089 hardware backend on selected AppleDialogPMU, ARMFunction, charger, RTC and sensor providers'
    (directory / 'd2089-pmu-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
