/* Apple Inc. 16H88 D2089 ADC, BIST and sensor publication. */
#include "AppleD2089PMU.h"
#include "NativeD2089Extras.h"
#include "Tables.h"
#include <kern/clock.h>

IOReturn AppleD2089PMU::readADC(UInt32 channel, UInt32 options, UInt32 *output)
{
    struct Request { UInt32 channel, options; UInt32 *output; } request{channel, options, output};
    return commandGate->runAction([](OSObject *owner, void *arg, void *, void *, void *) -> IOReturn {
        auto *r = static_cast<Request *>(arg);
        return static_cast<AppleD2089PMU *>(owner)->readADCGated(r->channel, r->options, r->output);
    }, &request);
}

IOReturn AppleD2089PMU::readBIST(UInt32 channel, UInt32 *output)
{
    UInt8 control = channel | 0x80, value[2];
    IOReturn result = writeRegisters(0x541, &control, 1);
    if (result) return result;
    IOSleep(1);
    result = readRegisters(0x541, &control, 1);
    if (result) return result;
    if (control & 0x80) {
        control = 0;
        writeRegisters(0x541, &control, 1);
        return kIOReturnTimeout;
    }
    result = readRegisters(0x542, value, 2);
    if (!result) *output = (value[0] & 15) | (value[1] << 4);
    return result;
}

IOReturn AppleD2089PMU::readADCGated(UInt32 channel, UInt32 options, UInt32 *output)
{
    if (channel & 0x10000) {
        IOReturn result = readBIST(channel & 0x7f, output);
        if (result) IOLog("%s: BIST ADC read failed: %s\n", getName(), stringFromReturn(result));
        return result;
    }
    while (adcState) commandGate->commandSleep(&adcState, THREAD_UNINT);
    UInt8 control = adcMode | (channel & 0x3f), value;
    UInt64 deadline;
    if (channel == 3 || (options & 1)) {
        adcState = 1;
        readRegisters(0x501, &value, 1); value = (value & 7) | 0x40; writeRegisters(0x501, &value, 1);
        clock_interval_to_deadline(80, kMillisecondScale, &deadline);
        while (commandGate->commandSleep(&adcState, deadline, THREAD_UNINT) != THREAD_TIMED_OUT) {}
    }
    control |= 0x80;
    adcState = 1;
    writeRegisters(0x500, &control, 1);
    UInt64 startTime = 0, duration;
    if (debugFlags) clock_get_uptime(&startTime);
    clock_interval_to_deadline(1000, kMillisecondScale, &deadline);
    while (adcState != 2 && commandGate->commandSleep(&adcState, deadline, THREAD_UNINT) != THREAD_TIMED_OUT) {}
    if (debugFlags) {
        UInt64 now;
        clock_get_uptime(&now);
        absolutetime_to_nanoseconds(now - startTime, &duration);
        if (debugFlags > 1 || duration >= 30001000)
            IOLog("AppleD2089PMU::_readADCGated(%ld) ADC read duration: %lld\n", static_cast<unsigned long>(channel), duration / 1000);
    }
    IOReturn result;
    if (adcState == 2) {
        UInt8 raw[2];
        result = readRegisters(0x502, raw, sizeof(raw));
        if (!result) {
            if ((raw[0] & 0x80) && (channel == 5 || channel == 9)) result = kIOReturnOverrun;
            else *output = (raw[0] & 15) | (raw[1] << 4);
        }
    } else {
        IOLog("AppleD2089PMU::_readADCGated(%ld) ADC read bad state: %d\n", static_cast<unsigned long>(channel), adcState);
        result = kIOReturnTimeout;
    }
    readRegisters(0x501, &value, 1); value &= 7; writeRegisters(0x501, &value, 1);
    control &= ~0x80; writeRegisters(0x500, &control, 1);
    adcState = 0;
    commandGate->commandWakeup(&adcState, false);
    if (result && result != kIOReturnOverrun)
        IOLog("AppleD2089PMU::_readADCGated(%ld) failed with status=%08x\n", static_cast<unsigned long>(channel), result);
    return result;
}

static SInt32 thermistor(UInt32 resistance)
{
    UInt32 index = 0, lower = D2089::Thermistor[2];
    while (lower >= resistance && D2089::Thermistor[2 * index + 4]) {
        ++index; lower = D2089::Thermistor[2 * index + 2];
    }
    UInt32 high = D2089::Thermistor[2 * index];
    SInt32 t1 = D2089::Thermistor[2 * index + 1], t2 = D2089::Thermistor[2 * index + 3];
    return SInt32((SInt64(SInt32(UInt32(t1 - t2) << 16)) * (resistance - lower)) / SInt32(high - lower)) + (UInt32(t2) << 16);
}

IOReturn AppleD2089PMU::readTemperature(UInt32 channel, SInt32 *output)
{
    IOReturn result = kIOReturnUnsupported;
    SInt32 voltage;
    UInt32 raw;
    if (channel == 2 || channel - 10 <= 8) {
        result = readVoltage(channel, &voltage);
        if (!result) *output = thermistor(UInt32((SInt64(20000) * voltage) >> 16));
    }
    if (channel == 8) {
        result = readADCGated(channel, 0, &raw);
        if (!result) {
            UInt16 offset = UInt32(temperatureOffset) - 1000 <= 100 ? temperatureOffset : 1048;
            SInt32 numerator = SInt32(UInt32(-2162688) * (raw - offset) + 170393600);
            *output = numerator / 100;
        }
    } else if (channel - 22 <= 8) {
        result = readADCGated(channel, 0, &raw);
        if (!result) *output = (6553600LL * (2502LL - raw)) / 567;
    }
    return result;
}

IOReturn AppleD2089PMU::readVoltage(UInt32 channel, SInt32 *output)
{
    UInt32 raw;
    IOReturn result = readADCGated(channel, 0, &raw);
    if (result) return result;
    if (channel & 0x10000) {
        UInt32 selection = UInt8((UInt8(channel) << 6) | ((channel >> 1) & 0x3f)) ^ 0x20;
        switch (selection & 0x7f) {
        case 0: case 1: case 2: case 3: case 4: case 0x21: case 0x2b:
        case 0x31: case 0x33: case 0x34: case 0x35: case 0x3a: case 0x3c: case 0x3d:
            *output = 40 * raw; break;
        case 0x20: case 0x22: case 0x23: case 0x24: case 0x25: case 0x26: case 0x27:
        case 0x28: case 0x29: case 0x2a: case 0x2f: case 0x30: case 0x38: case 0x39:
            *output = 80 * raw; break;
        case 0x2c: case 0x2d: case 0x2e: case 0x37: *output = (105600LL * SInt32(raw)) / 1000; break;
        case 0x32: case 0x36: *output = 400 * raw; break;
        default: return kIOReturnUnsupported;
        }
    } else {
        UInt32 selection = channel - 11 < 8 ? 10 : channel;
        switch (selection) {
        case 0: case 4: *output = (40000LL * SInt32(raw) + 163840000) / 1000; break;
        case 2: case 3: case 7: case 10: *output = 40 * raw; break;
        case 6: *output = (80000LL * SInt32(raw) + 2621440) / 1000; break;
        case 19: *output = 88 * raw; break;
        default: return kIOReturnUnsupported;
        }
    }
    return kIOReturnSuccess;
}

IOReturn AppleD2089PMU::readCurrent(UInt32 channel, SInt32 *output)
{
    UInt32 raw;
    if (channel == 9) {
        IOReturn result = readADCGated(channel, 0, &raw);
        if (!result) *output = (52800LL * SInt32(raw)) / 1000;
        return result;
    }
    IOReturn result = kIOReturnUnsupported;
    if ((channel & 0xfffdffff) == 1) {
        if (!(channel & 0x20000)) result = readADCGated(channel, 0, &raw);
        else {
            UInt8 value;
            result = readRegisters(0x4e7, &value, 1);
            if (!result) {
                if (value == 255) result = kIOReturnNotReady;
                else raw = 16 * value;
            }
        }
        if (!result) *output = 16 * raw;
    }
    if (channel - 32 <= 5) {
        result = readADCGated(channel, 0, &raw);
        *output = ((channel < 35 ? 35200LL : 36800LL) * SInt32(raw)) / 1000;
    }
    if (channel & 0x10000) {
        UInt32 index = (channel + 127) & 0x7f;
        if (index > 30 || !((0x55555555U >> ((channel + 127) & 31)) & 1)) return kIOReturnUnsupported;
        result = readADCGated(channel, 0, &raw);
        if (!result) *output = (D2089::CurrentScale[index] * SInt32(raw)) / 1000;
    }
    return result;
}

IOReturn AppleD2089PMU::sensorInfo(UInt32 channel, char *name, UInt32 size, UInt8 *kind, char *group, char *index)
{
    const char *description = nullptr;
    switch (channel) {
    case 0: description = "vcc_main"; *kind = 'V'; *group = 'c'; *index = '0'; break;
    case 1: description = "ich"; *kind = 'I'; *group = 'g'; *index = '0'; break;
    case 2: description = "tbat"; *kind = 'T'; *group = 'B'; *index = '0'; break;
    case 4: description = "vbat"; *kind = 'V'; *group = 'B'; *index = '0'; break;
    case 7: description = "adc_in7"; *kind = getProvider()->getProperty("thermistor-adc_in7") ? 'T' : 'V'; *group = 'd'; *index = '7'; break;
    case 8: description = "tjunc"; *kind = 'T'; *group = 'j'; *index = '0'; break;
    case 9: description = "vbus"; *kind = 'I'; *group = 'u'; *index = '0'; break;
    case 10: description = "tcal"; *kind = 'T'; *group = 'Z'; *index = '0'; break;
    case 19: description = "vbus"; *kind = 'V'; *group = 'u'; *index = '0'; break;
    case 22: description = "buck52_temp"; *kind = 'T'; *group = 'l'; *index = '5'; break;
    case 23: description = "ldo5_temp"; *kind = 'T'; *group = 'l'; *index = '5'; break;
    case 24: description = "cbuck_b_temp"; *kind = 'T'; *group = 'c'; *index = 'b'; break;
    case 30: description = "cbuck_a_temp"; *kind = 'T'; *group = 'c'; *index = 'a'; break;
    case 31: description = "adc_in31"; *kind = 'V'; *group = 'd'; *index = 'v'; break;
    case 0x20001: description = "ich_avg"; *kind = 'I'; *group = 'g'; *index = 'A'; break;
    default:
        if (channel - 11 <= 7) {
            snprintf(name, size, "tdev%d", channel - 10); *kind = 'T'; *group = 'd'; *index = channel + 38; return kIOReturnSuccess;
        }
        if (channel - 32 <= 5) {
            snprintf(name, size, "buck%d", channel - 32); *kind = 'I'; *group = 'b'; *index = channel + 16; return kIOReturnSuccess;
        }
        if (!(channel & 0x10000)) return kIOReturnBadArgument;
        UInt32 selection = channel & 0x7f;
        if (selection <= 23) {
            snprintf(name, size, "ldo%d", selection / 2 + 1); *kind = selection & 1 ? 'I' : 'V'; *group = 'l';
            *index = (selection / 2 + 1 >= 10 ? 88 : 49) + selection / 2; return kIOReturnSuccess;
        }
        if (selection <= 29) {
            unsigned n = (selection - 24) / 2;
            snprintf(name, size, "lcm%d", n + 1); *kind = selection & 1 ? 'I' : 'V'; *group = 'm'; *index = 49 + n; return kIOReturnSuccess;
        }
        if ((selection & 0x7e) == 30) {
            description = "rtc_ldo"; *kind = selection == 30 ? 'V' : 'I'; *group = 'l'; *index = 'R'; break;
        }
        switch (selection - 34) {
        case 0: description = "buck0"; *kind = 'V'; *group = 'b'; *index = '0'; break;
        case 4: case 6: case 8: {
            UInt32 n = (selection - 38) / 2 + 2;
            snprintf(name, size, "buck%d", n); *kind = 'V'; *group = 'b'; *index = '0' + n; return kIOReturnSuccess;
        }
        case 22: description = "buck1"; *kind = 'V'; *group = 'b'; *index = '1'; break;
        case 24: description = "buck5"; *kind = 'V'; *group = 'b'; *index = '5'; break;
        default: return kIOReturnBadArgument;
        }
    }
    strlcpy(name, description, size);
    return kIOReturnSuccess;
}

void AppleD2089PMU::publishSensor(UInt32 channel)
{
    char name[32], group, index;
    UInt8 kind;
    if (sensorInfo(channel, name, sizeof(name), &kind, &group, &index)) return;
    IOReturn (*callback)(OSObject *, UInt32, SInt32 *);
    switch (kind) {
    case 'T': callback = [](OSObject *o, UInt32 c, SInt32 *v) { return static_cast<AppleD2089PMU *>(o)->chargerTemperature(c, v); }; break;
    case 'V': callback = [](OSObject *o, UInt32 c, SInt32 *v) { return static_cast<AppleD2089PMU *>(o)->chargerVoltage(c, v); }; break;
    case 'I': callback = [](OSObject *o, UInt32 c, SInt32 *v) { return static_cast<AppleD2089PMU *>(o)->chargerCurrent(c, v); }; break;
    default: return;
    }
    if (group < 33 || group == 127 || index < 33 || index == 127) return;
    UInt32 tag = UInt32(kind) << 24 | UInt32(UInt8(index)) << 8 | UInt8(group) | 0x500000;
    d2089_register_sensor(this, getProvider(), tag, "PMU", name, callback, channel);
}
