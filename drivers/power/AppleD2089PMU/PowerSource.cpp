/* Apple Inc. 16H88 AppleD2089PMUPowerSource, adapted to the selected
 * AppleARMFunctionCharger ABI. All register values are from that backend.
 */
#include "AppleD2089PMU.h"
#include "PowerSource.h"
#include "Calibration.h"
#include <pexpert/pexpert.h>
#include <libkern/c++/OSSymbol.h>

OSDefineMetaClassAndStructors(AppleD2089PMUPowerSource, AppleARMFunctionCharger)

// 16H88 __const at 0xfffffff00715e688/696/6a3/6b1. The first two
// masks are zero in the original image, including byte 12.
static const UInt8 errorMask[14] = {};
static const UInt8 wakeMask[13] = {};
static const UInt8 statusMask[14] = {1};
static const UInt8 chargingMask[13] = {0, 0, 3};

bool AppleD2089PMUPowerSource::startCharger(IOService *provider)
{
    pmu = OSDynamicCast(AppleD2089PMU, functionProvider);
    if (!pmu) return false;
    UInt32 option;
    debug = PE_parse_boot_argn("pmu-debug", &option, sizeof(option)) && option;
    if (PE_parse_boot_argn("pmu-bringup", &option, sizeof(option))) debug = option;
    UInt8 value;
    chargeLimit = pmu->read(0x4c7, &value, 1) ? 31 : value & 63;
    auto *data = OSDynamicCast(OSData, provider->getProperty("usb-input-limit-calibration"));
    calibration = data ? static_cast<const SInt32 *>(data->getBytesNoCopy(0, 20)) : nullptr;
    debugPower = n51_pmu_function_with_provider(pmu->getProvider(), "function-set_dbgpwr");
    pmu->registerChargerEvents(statusMask, this, interrupt);
    pmu->registerChargerEvents(errorMask, this, interrupt);
    pmu->registerChargerEvent(0x220, this, interrupt);
    return true;
}

void AppleD2089PMUPowerSource::notify(UInt32 event)
{
    if (callback) callback(callbackTarget, this, event);
}

void AppleD2089PMUPowerSource::interrupt(void *target, void *refCon, void *, int)
{
    auto *self = static_cast<AppleD2089PMUPowerSource *>(target);
    UInt32 event = UInt32(uintptr_t(refCon));
    if (self->debug) IOLog("AppleD2089PMUPowerSource::handleInterrupt(%#x)\n", event);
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
    if (self->inputSetting >= 10 && (status[12] & 1)) {
        UInt8 setting;
        self->pmu->read(0x4c0, &setting, 1);
        stopped = setting == 2;
    }
    self->notify(stopped ? 6 : 2);
}

IOReturn AppleD2089PMUPowerSource::enableStatusInterrupts(bool enabled)
{
    return pmu->enableChargerEvents(statusMask, enabled);
}

IOReturn AppleD2089PMUPowerSource::enableErrorInterrupts(bool enabled)
{
    return pmu->enableChargerEvents(errorMask, enabled);
}

IOReturn AppleD2089PMUPowerSource::unsupportedControl(UInt32)
{
    return kIOReturnUnsupported;
}

IOReturn AppleD2089PMUPowerSource::enableEOCInterrupt(bool enabled)
{
    return pmu->enableChargerEvent(0x220, enabled);
}

OSSet *AppleD2089PMUPowerSource::copyAdapterTypes(bool sleeping)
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

bool AppleD2089PMUPowerSource::externalConnected()
{
    UInt8 status[13];
    pmu->read(0x60, status, sizeof(status));
    return (status[2] & 0x20) && (status[12] & 1);
}

IOReturn AppleD2089PMUPowerSource::getChargerStatus(bool *charging, bool *full,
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

UInt32 AppleD2089PMUPowerSource::calibratedCurrent(UInt32 target)
{
    return D2089Calibration::inputCurrent(target, calibration);
}

UInt8 AppleD2089PMUPowerSource::inputCode(UInt32 target, bool *belowMinimum)
{
    target = calibratedCurrent(target);
    *belowMinimum = target < 75;
    if (target > 3261) return 255;
    if (target < 75) return 0;
    return UInt8(((8 * UInt16(target) - 600) & 0xfff8) / 100);
}

IOReturn AppleD2089PMUPowerSource::enableCharging(UInt32 setting, bool *previous)
{
    UInt8 value;
    pmu->read(0x10, &value, 1);
    if (previous) *previous = (value & 4) != 0;
    value = setting ? value | 4 : value & 0xfb;
    return pmu->write(0x10, &value, 1);
}

IOReturn AppleD2089PMUPowerSource::setInputCurrent(UInt32 target)
{
    UInt8 value;
    pmu->read(0x4c0, &value, 1);
    bool belowMinimum, previous;
    UInt8 setting = inputCode(target, &belowMinimum);
    enableCharging(belowMinimum, &previous);
    inputSetting = setting;
    return pmu->write(0x4c0, &setting, 1);
}

UInt32 AppleD2089PMUPowerSource::inputCurrentSetting(UInt32 target, UInt32 *limited, UInt32 *actual)
{
    UInt32 maximum = maxInputCurrent();
    *limited = target < maximum ? target : maximum;
    bool belowMinimum;
    UInt8 setting = inputCode(*limited, &belowMinimum);
    *actual = belowMinimum ? 0 : setting ? (100 * setting + 7) / 8 + 75 : 75;
    return setting;
}

UInt32 AppleD2089PMUPowerSource::maxInputCurrent() { return 3262; }

UInt32 AppleD2089PMUPowerSource::rampInputCurrent(UInt32 current, UInt32 target, UInt32 step)
{
    if (target >= current) {
        UInt32 next = current + step;
        if (next >= target) next = target;
        if (current < 100) return 100;
        if (next > 3262) return 3262;
        UInt16 rounded = 8 * next + 99;
        return (100 * (rounded / 100) - rounded + 8 * next + 106) / 8;
    }
    UInt32 change = target - current;
    if (change > step) change = step;
    UInt32 next = current - change;
    if (next < 100) return 0;
    if (next < 200) return 100;
    if (next > 3261) return 3263;
    return (100 * UInt8(((8 * UInt16(next) - 600) & 0xfff8) / 100) + 7) / 8 + 75;
}

IOReturn AppleD2089PMUPowerSource::setChargeCurrentLimit(UInt32, UInt32 milliamps)
{
    UInt32 limit = milliamps >= 3150 ? 3150 : milliamps;
    UInt8 setting = (limit / 50) & 63;
    chargeSetting = setting > chargeLimit ? chargeLimit : setting;
    return pmu->write(0x4c6, &chargeSetting, 1);
}

IOReturn AppleD2089PMUPowerSource::resetCharger()
{
    UInt8 value;
    pmu->read(0x4c8, &value, 1);
    UInt8 cleared = value & 8;
    pmu->write(0x4c8, &cleared, 1);
    return pmu->write(0x4c8, &value, 1);
}

IOReturn AppleD2089PMUPowerSource::resetEndOfCharge(UInt32 argument)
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

IOReturn AppleD2089PMUPowerSource::unsupportedEOC(UInt32) { return kIOReturnUnsupported; }

UInt32 AppleD2089PMUPowerSource::getChargeCurrent()
{
    UInt8 value;
    pmu->read(0x4ce, &value, 1);
    pmu->read(0x4ce, &value, 1);
    return 50 * (value & 63);
}

UInt32 AppleD2089PMUPowerSource::nativeSlot37() { return 0; }
IOReturn AppleD2089PMUPowerSource::readVBUS(SInt32 *v) { return pmu->chargerVoltage(19, v); }
IOReturn AppleD2089PMUPowerSource::readChargerTemperature(SInt32 *v) { return pmu->chargerCurrent(9, v); }
IOReturn AppleD2089PMUPowerSource::readInputVoltage(SInt32 *v) { return pmu->chargerVoltage(4, v); }
IOReturn AppleD2089PMUPowerSource::readInputCurrent(SInt32 *v) { return pmu->chargerCurrent(2, v); }
IOReturn AppleD2089PMUPowerSource::readBatteryVoltage(SInt32 *v) { return pmu->chargerVoltage(0, v); }

void AppleD2089PMUPowerSource::setDebugProperties(OSDictionary *properties)
{
    if (properties->getObject("AppleForceResetEndOfCharge")) resetEndOfCharge(0);
    else pmu->setChargerDebugProperties(properties);
}

OSObject *AppleD2089PMUPowerSource::copyDebugProperty(const char *key)
{
    return pmu->copyChargerDebugProperty(key);
}
