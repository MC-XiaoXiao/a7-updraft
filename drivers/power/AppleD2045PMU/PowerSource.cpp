/* Apple Inc. 16H88 AppleD2045PMUPowerSource, adapted to the selected
 * AppleARMFunctionCharger ABI. All register values are from that backend.
 */
#include "AppleD2045PMU.h"
#include "PowerSource.h"
#include <pexpert/pexpert.h>
#include <libkern/c++/OSSymbol.h>

OSDefineMetaClassAndStructors(AppleD2045PMUPowerSource, AppleARMFunctionCharger)

// 16H88 __const at 0xfffffff0070aa668/674/681/68d. The first two
// masks are zero in the original image, including byte 12.
static const UInt8 errorMask[13] = {};
static const UInt8 wakeMask[13] = {};
static const UInt8 statusMask[13] = {1};
static const UInt8 chargingMask[13] = {0, 0, 3};

bool AppleD2045PMUPowerSource::startCharger(IOService *provider)
{
    pmu = OSDynamicCast(AppleD2045PMU, functionProvider);
    if (!pmu) return false;
    UInt32 option;
    debug = PE_parse_boot_argn("pmu-debug", &option, sizeof(option)) && option;
    if (PE_parse_boot_argn("pmu-bringup", &option, sizeof(option))) debug = option;
    UInt8 value;
    chargeLimit = pmu->read(0x4c7, &value, 1) ? 31 : value & 63;
    auto *data = OSDynamicCast(OSData, provider->getProperty("usb-input-limit-calibration"));
    calibration = data ? static_cast<const SInt32 *>(data->getBytesNoCopy(0, 12)) : nullptr;
    debugPower = n51_pmu_function_with_provider(pmu->getProvider(), "function-set_dbgpwr");
    pmu->registerChargerEvents(statusMask, this, interrupt);
    pmu->registerChargerEvents(errorMask, this, interrupt);
    pmu->registerChargerEvent(0x220, this, interrupt);
    return true;
}

void AppleD2045PMUPowerSource::notify(UInt32 event)
{
    if (callback) callback(callbackTarget, this, event);
}

void AppleD2045PMUPowerSource::interrupt(void *target, void *, void *, int event)
{
    auto *self = static_cast<AppleD2045PMUPowerSource *>(target);
    if (self->debug) IOLog("AppleD2045PMUPowerSource::handleInterrupt(%#x)\n", event);
    if ((UInt8(event) & errorMask[UInt32(event) >> 8]) != 0) {
        self->notify(1);
        return;
    }
    if (event == 0x220) {
        self->notify(16);
        return;
    }
    UInt8 status[13];
    self->pmu->read(0x60, status, sizeof(status));
    bool stopped = false;
    if (self->inputSetting >= 13 && (status[12] & 1)) {
        UInt8 setting;
        self->pmu->read(0x4c0, &setting, 1);
        stopped = setting == 3;
    }
    self->notify(stopped ? 6 : 2);
}

IOReturn AppleD2045PMUPowerSource::enableStatusInterrupts(bool enabled)
{
    return pmu->enableChargerEvents(statusMask, enabled);
}

IOReturn AppleD2045PMUPowerSource::enableErrorInterrupts(bool enabled)
{
    return pmu->enableChargerEvents(errorMask, enabled);
}

IOReturn AppleD2045PMUPowerSource::unsupportedControl(UInt32)
{
    return kIOReturnUnsupported;
}

IOReturn AppleD2045PMUPowerSource::enableEOCInterrupt(bool enabled)
{
    return pmu->enableChargerEvent(0x220, enabled);
}

OSSet *AppleD2045PMUPowerSource::copyAdapterTypes(bool sleeping)
{
    auto *reasons = OSSet::withCapacity(1);
    UInt8 status[13];
    pmu->read(0x60, status, sizeof(status));
    if ((status[0] & 1) && (!sleeping || (status[0] & 8))) {
        auto *reason = OSSymbol::withCString("USB");
        reasons->setObject(reason);
        reason->release();
    }
    for (unsigned i = 0; i != 13; ++i) {
        if (wakeMask[i] & status[i]) {
            auto *reason = OSSymbol::withCString("FireWire");
            reasons->setObject(reason);
            reason->release();
            break;
        }
    }
    return reasons;
}

bool AppleD2045PMUPowerSource::externalConnected()
{
    UInt8 status[13];
    pmu->read(0x60, status, sizeof(status));
    return (status[2] & 0x20) && (status[12] & 1);
}

IOReturn AppleD2045PMUPowerSource::getChargerStatus(bool *charging, bool *full,
    bool *fault, const char **reason)
{
    UInt8 status[13];
    pmu->read(0x60, status, sizeof(status));
    *charging = false;
    for (unsigned i = 0; i != 13; ++i)
        if (chargingMask[i] & status[i]) { *charging = true; break; }
    *fault = (status[2] & 0x10) != 0;
    *full = (status[2] & 4) != 0;
    *reason = (status[0] & 0x80) ? "HighOrLowTemperature" : nullptr;
    return kIOReturnSuccess;
}

UInt32 AppleD2045PMUPowerSource::calibratedCurrent(UInt32 target)
{
    if (!calibration) return target;
    SInt32 a = calibration[0], b = calibration[1], c = calibration[2];
    UInt32 adjusted;
    if (target <= 329 && a) {
        SInt32 measured = SInt32(UInt32(a) + 65535) >> 16;
        if (measured == 100) return target;
        adjusted = target + 100 - measured;
    } else {
        if (target < 330 || !b || !c) return target;
        SInt32 span = SInt32(UInt32(c) - UInt32(b));
        SInt32 numerator = SInt32((target << 16) - UInt32(b) + UInt32(span));
        adjusted = SInt32((SInt64(numerator) * 65536) / (span / 500)) >> 16;
    }
    if (!adjusted) return target;
    UInt32 high = (115 * target) / 100;
    if (high < adjusted) return high;
    UInt32 low = (85 * target) / 100;
    return low <= adjusted ? adjusted : low;
}

UInt8 AppleD2045PMUPowerSource::inputCode(UInt32 target, bool *belowMinimum)
{
    target = calibratedCurrent(target);
    *belowMinimum = target < 70;
    if (target > 2619) return 255;
    if (target < 70) return 0;
    return UInt8(((10 * UInt16(target) - 700) & 0xfffe) / 100);
}

IOReturn AppleD2045PMUPowerSource::enableCharging(UInt32 setting, bool *previous)
{
    UInt8 value;
    pmu->read(0x10, &value, 1);
    if (previous) *previous = (value & 4) != 0;
    value = setting ? value | 4 : value & 0xfb;
    return pmu->write(0x10, &value, 1);
}

IOReturn AppleD2045PMUPowerSource::setInputCurrent(UInt32 target)
{
    UInt8 value;
    pmu->read(0x4c0, &value, 1);
    bool belowMinimum, previous;
    UInt8 setting = inputCode(target, &belowMinimum);
    enableCharging(belowMinimum, &previous);
    inputSetting = setting;
    return pmu->write(0x4c0, &setting, 1);
}

UInt32 AppleD2045PMUPowerSource::inputCurrentSetting(UInt32 target, UInt32 *limited, UInt32 *actual)
{
    UInt32 maximum = maxInputCurrent();
    *limited = target < maximum ? target : maximum;
    bool belowMinimum;
    UInt8 setting = inputCode(*limited, &belowMinimum);
    *actual = belowMinimum ? 0 : setting ? (100 * setting + 9) / 10 + 70 : 70;
    return setting;
}

UInt32 AppleD2045PMUPowerSource::maxInputCurrent() { return 2620; }

UInt32 AppleD2045PMUPowerSource::rampInputCurrent(UInt32 current, UInt32 target, UInt32 step)
{
    if (target >= current) {
        UInt32 next = current + step;
        if (next >= target) next = target;
        if (current < 100) return 100;
        if (next > 2620) return 2620;
        UInt16 rounded = 10 * next + 99;
        return (100 * (rounded / 100) - rounded + 10 * next + 108) / 10;
    }
    UInt32 change = target - current;
    if (change > step) change = step;
    UInt32 next = current - change;
    if (next < 100) return 0;
    if (next < 200) return 100;
    if (next > 2619) return 2620;
    return (100 * UInt8(((10 * UInt16(next) - 700) & 0xfffe) / 100) + 9) / 10 + 70;
}

IOReturn AppleD2045PMUPowerSource::setChargeCurrentLimit(UInt32, UInt32 milliamps)
{
    UInt32 limit = milliamps >= 1890 ? 1890 : milliamps;
    UInt8 setting = (limit / 30) & 63;
    chargeSetting = setting > chargeLimit ? chargeLimit : setting;
    return pmu->write(0x4c6, &chargeSetting, 1);
}

IOReturn AppleD2045PMUPowerSource::resetCharger()
{
    UInt8 value;
    pmu->read(0x4c8, &value, 1);
    UInt8 cleared = value & 8;
    pmu->write(0x4c8, &cleared, 1);
    return pmu->write(0x4c8, &value, 1);
}

IOReturn AppleD2045PMUPowerSource::resetEndOfCharge(UInt32 argument)
{
    UInt8 value;
    pmu->read(0x10, &value, 1);
    value |= 4;
    pmu->write(0x10, &value, 1);
    if (argument) unsupportedEOC(argument);
    chargerState->endOfCharge = 0;
    notify(2);
    return kIOReturnSuccess;
}

IOReturn AppleD2045PMUPowerSource::unsupportedEOC(UInt32) { return kIOReturnUnsupported; }

UInt32 AppleD2045PMUPowerSource::getChargeCurrent()
{
    UInt8 value;
    pmu->read(0x4cc, &value, 1);
    pmu->read(0x4cc, &value, 1);
    return 30 * (value & 63);
}

UInt32 AppleD2045PMUPowerSource::nativeSlot37() { return 0; }
IOReturn AppleD2045PMUPowerSource::readVBUS(SInt32 *v) { return pmu->chargerVoltage(15, v); }
IOReturn AppleD2045PMUPowerSource::readChargerTemperature(SInt32 *v) { return pmu->chargerTemperature(9, v); }
IOReturn AppleD2045PMUPowerSource::readInputVoltage(SInt32 *v) { return pmu->chargerVoltage(4, v); }
IOReturn AppleD2045PMUPowerSource::readInputCurrent(SInt32 *v) { return pmu->chargerCurrent(2, v); }
IOReturn AppleD2045PMUPowerSource::readBatteryVoltage(SInt32 *v) { return pmu->chargerVoltage(0, v); }

void AppleD2045PMUPowerSource::setDebugProperties(OSDictionary *properties)
{
    if (properties->getObject("AppleForceResetEndOfCharge")) resetEndOfCharge(0);
    else pmu->setChargerDebugProperties(properties);
}

OSObject *AppleD2045PMUPowerSource::copyDebugProperty(const char *key)
{
    return pmu->copyChargerDebugProperty(key);
}
