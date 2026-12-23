/* Apple Samsung S5L8960X PHY behavior reconstructed from 16H88.
 * Native 19H422 supplies the IOService lifecycle, MMIO map and command gate.
 */
#include "AppleSamsungDPTX.h"
#include <IOKit/IOLib.h>
#include <kern/clock.h>

OSDefineMetaClassAndStructors(AppleSamsungDPTXPHYS5L8960X, AppleDPTXPHY)

struct SamsungDPTXPHYBus {
    AppleSamsungDPTXPHYS5L8960X &owner;
    bool powered() { return owner.nativeEnabled(); }
    UInt32 readReg(UInt32 offset, bool) { return dptx_phy_read_register(&owner, offset); }
    void writeReg(UInt32 offset, UInt32 value) { dptx_phy_write_register(&owner, offset, value); }
    UInt32 maximumLaneCount() { return owner.maximumLanes; }
    void delayUS(UInt32 value) { IODelay(value); }
    void sleepMS(UInt32 value) { IOSleep(value); }
    UInt64 now() { UInt64 value; clock_get_uptime(&value); return value; }
    UInt64 deadlineMS(UInt32 value) { UInt64 deadline; clock_interval_to_deadline(value, kMillisecondScale, &deadline); return deadline; }
    [[noreturn]] void panicPLLLock(UInt32 milliseconds, UInt32 status, UInt32 power) {
        panic("DP PLL failed to lock after %u ms: DP_DEBUG_CTL=0x%02x DP_PHY_PD=0x%02x\n", milliseconds, status, power);
    }
    void publishLaneCount(UInt32 value) { owner.setProperty("LaneCount", value, 32); }
    void storeRequestedDriveLevel(UInt32 lane, UInt32 voltage, UInt32 emphasis) {
        DPTXDriveLevel levels[4];
        owner.getStoredDriveSettings(levels, owner.maximumLanes);
        levels[lane] = {voltage, emphasis};
        owner.storeDriveSettings(levels, owner.maximumLanes);
    }
};

static void readWord(IOService *provider, const char *name, UInt32 &value)
{
    OSData *data = OSDynamicCast(OSData, provider->getProperty(name));
    if (data) value = *static_cast<const UInt32 *>(data->getBytesNoCopy());
}

bool AppleSamsungDPTXPHYS5L8960X::registerRegisterSets()
{
    return addRegisterSet("S5L8960X_DPTX_PHY", 0, 4, 0, 0x800, (0x8c0 - 0x800) / 4 + 1,
                          this, dptx_phy_register_read, nullptr);
}

bool AppleSamsungDPTXPHYS5L8960X::handleStart(IOService *provider)
{
    device = provider;
    readWord(provider, "analog_ctl_1", configuration.analog[0]);
    readWord(provider, "analog_ctl_2", configuration.analog[1]);
    readWord(provider, "analog_ctl_3", configuration.analog[2]);
    readWord(provider, "pll_ctl", configuration.pll);
    readWord(provider, "max_lane_count", maximumLanes);
    UInt32 downspread = 0, lowPower = 0, version = 0;
    readWord(provider, "downspread_support", downspread);
    readWord(provider, "LowPowerMode", lowPower);
    readWord(provider, "calibration_version", version);
    configuration.downspread = downspread != 0;
    configuration.lowPower = lowPower != 0;
    OSData *data = OSDynamicCast(OSData, provider->getProperty("calibration_data"));
    calibration = AppleSamsungDPTXLinkCalibration::withData(data, version);
    if (!calibration) return false; // Original S5L8960X requires its calibration provider.
    calibrationEnabled = true;
    setProperty("UseCalibration", kOSBooleanTrue);
    return AppleDPTXPHY::handleStart(provider);
}

void AppleSamsungDPTXPHYS5L8960X::free()
{
    if (calibration) calibration->release();
    AppleDPTXPHY::free();
}

UInt32 AppleSamsungDPTXPHYS5L8960X::getMaximumLaneCount() { return maximumLanes; }
UInt32 AppleSamsungDPTXPHYS5L8960X::getMaximumLinkRate() { return 10; }

void AppleSamsungDPTXPHYS5L8960X::nativeSlot180()
{
    // Native AppleLPDPTXPHY[180] is the original empty callback in the selected 19H422 provider.
}

IOReturn AppleSamsungDPTXPHYS5L8960X::initializeGated(OSObject *object, void *, void *, void *, void *)
{
    auto *phy = static_cast<AppleSamsungDPTXPHYS5L8960X *>(object);
    SamsungDPTXPHYBus bus{*phy};
    SamsungDPTX::initializeAnalog(bus, phy->configuration);
    return kIOReturnSuccess;
}
void AppleSamsungDPTXPHYS5L8960X::initPHY()
{
    nativeCommandGate()->runAction(initializeGated);
}
IOReturn AppleSamsungDPTXPHYS5L8960X::shutdownGated(OSObject *object, void *, void *, void *, void *)
{
    dptx_phy_write_register(static_cast<AppleSamsungDPTXPHYS5L8960X *>(object), 0x720, 0x20);
    return kIOReturnSuccess;
}
void AppleSamsungDPTXPHYS5L8960X::shutdownPHY()
{
    nativeCommandGate()->runAction(shutdownGated);
}
IOReturn AppleSamsungDPTXPHYS5L8960X::laneMapGated(OSObject *object, void *value, void *, void *, void *)
{
    static_cast<AppleSamsungDPTXPHYS5L8960X *>(object)->laneMap = *static_cast<UInt64 *>(value);
    return kIOReturnSuccess;
}
void AppleSamsungDPTXPHYS5L8960X::setLaneMap(UInt64 value)
{
    nativeCommandGate()->runAction(laneMapGated, &value);
}
bool AppleSamsungDPTXPHYS5L8960X::getDriveSettingsUseCalibration() { return calibrationEnabled; }
IOReturn AppleSamsungDPTXPHYS5L8960X::calibrationGated(OSObject *object, void *value, void *, void *, void *)
{
    auto *phy = static_cast<AppleSamsungDPTXPHYS5L8960X *>(object);
    phy->calibrationEnabled = *static_cast<UInt8 *>(value) != 0;
    phy->setProperty("UseCalibration", phy->calibrationEnabled ? kOSBooleanTrue : kOSBooleanFalse);
    return kIOReturnSuccess;
}
void AppleSamsungDPTXPHYS5L8960X::setDriveSettingsUseCalibration(UInt32 value)
{
    UInt8 enabled = value;
    nativeCommandGate()->runAction(calibrationGated, &enabled);
}
IOReturn AppleSamsungDPTXPHYS5L8960X::getDriveSettingsGated(OSObject *object, void *value, void *, void *, void *)
{
    auto *phy = static_cast<AppleSamsungDPTXPHYS5L8960X *>(object);
    auto *request = static_cast<DPTXDriveSettings *>(value);
    return phy->getStoredDriveSettings(request->levels, request->count);
}
IOReturn AppleSamsungDPTXPHYS5L8960X::getDriveSettings(DPTXDriveSettings *request)
{
    return nativeCommandGate()->runAction(getDriveSettingsGated, request);
}
IOReturn AppleSamsungDPTXPHYS5L8960X::setDriveSettingsGated(OSObject *object, void *value, void *, void *, void *)
{
    auto *phy = static_cast<AppleSamsungDPTXPHYS5L8960X *>(object);
    auto *request = static_cast<DPTXDriveSettingsUpdate *>(value);
    IOReturn result = phy->storeDriveSettings(request->levels, request->count);
    if (result) return result;
    SamsungDPTXPHYBus bus{*phy};
    for (UInt32 lane = 0; lane < request->count; ++lane) {
        result = SamsungDPTX::setDriveLevel(bus, phy->calibrationEnabled ? phy->calibration : nullptr,
            lane, request->levels[lane].voltage, request->levels[lane].preEmphasis,
            reinterpret_cast<bool *>(request->maximumVoltage + lane),
            reinterpret_cast<bool *>(request->maximumPreEmphasis + lane));
        if (result) return result;
    }
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXPHYS5L8960X::setDriveSettings(DPTXDriveSettingsUpdate *request)
{
    return nativeCommandGate()->runAction(setDriveSettingsGated, request);
}

// Both fine-adjust methods are the original S5L8960X MOV W0,#0; RET methods.
IOReturn AppleSamsungDPTXPHYS5L8960X::setVoltageFineAdjust(UInt32, SInt32) { return kIOReturnSuccess; }
IOReturn AppleSamsungDPTXPHYS5L8960X::setEQFineAdjust(UInt32, SInt32) { return kIOReturnSuccess; }

IOReturn AppleSamsungDPTXPHYS5L8960X::getLinkRateGated(OSObject *object, void *value, void *, void *, void *)
{
    auto *phy = static_cast<AppleSamsungDPTXPHYS5L8960X *>(object);
    if (!phy->nativeEnabled()) return kIOReturnNotReady;
    *static_cast<UInt8 *>(value) = dptx_phy_read_register(phy, 0x680);
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXPHYS5L8960X::getLinkRate(UInt8 *value)
{
    return nativeCommandGate()->runAction(getLinkRateGated, value);
}
IOReturn AppleSamsungDPTXPHYS5L8960X::setLinkRateGated(OSObject *object, void *value, void *, void *, void *)
{
    auto *phy = static_cast<AppleSamsungDPTXPHYS5L8960X *>(object);
    if (!phy->nativeEnabled()) return kIOReturnNotReady;
    dptx_phy_write_register(phy, 0x680, *static_cast<UInt8 *>(value));
    if (phy->frequencyFunction) {
        UInt32 frequency = 171000000;
        phy->frequencyFunction->callFunction(&frequency, nullptr, nullptr);
    }
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXPHYS5L8960X::setLinkRate(UInt8 value)
{
    return nativeCommandGate()->runAction(setLinkRateGated, &value);
}
IOReturn AppleSamsungDPTXPHYS5L8960X::setLaneCountGated(OSObject *object, void *value, void *, void *, void *)
{
    auto *phy = static_cast<AppleSamsungDPTXPHYS5L8960X *>(object);
    SamsungDPTXPHYBus bus{*phy};
    return SamsungDPTX::setLaneCount(bus, phy->configuration, *static_cast<UInt32 *>(value));
}
IOReturn AppleSamsungDPTXPHYS5L8960X::setLaneCount(UInt32 value)
{
    return nativeCommandGate()->runAction(setLaneCountGated, &value);
}
