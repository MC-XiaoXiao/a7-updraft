/* Reconstructed from AppleSamsungDPTX-332.200.4, Apple Inc.
 * Framework objects use the selected native C++ ABI.
 */
#pragma once
#include <libkern/version.h>
#if VERSION_MAJOR != 19 && VERSION_MAJOR != 21
#error AppleSamsungDPTX requires Darwin 19 or 21 DP controller and PHY ABI
#endif
#include "DPTXTypes.h"
#include "NativeDPTX.h"
#include "LinkCalibration.h"
#include "PHYHardware.h"

class AppleSamsungDPTXControllerS5L8960X;
struct SamsungDPTXPHYBus;
struct SamsungDPTXControllerBus;
struct SamsungDPTXTransportBus;

class AppleSamsungDPTXPHYS5L8960X : public AppleDPTXPHY {
    OSDeclareDefaultStructors(AppleSamsungDPTXPHYS5L8960X)
    friend struct SamsungDPTXPHYBus;
    IOService *device = nullptr;
    AppleSamsungDPTXLinkCalibration *calibration = nullptr;
    SamsungDPTX::PHYConfiguration configuration;
    UInt32 maximumLanes = 2;
    UInt64 laneMap = 0x0706050403020100ULL;
    bool calibrationEnabled = false;
    AppleARMFunction *frequencyFunction = nullptr;
    static IOReturn initializeGated(OSObject *, void *, void *, void *, void *);
    static IOReturn shutdownGated(OSObject *, void *, void *, void *, void *);
    static IOReturn laneMapGated(OSObject *, void *, void *, void *, void *);
    static IOReturn calibrationGated(OSObject *, void *, void *, void *, void *);
    static IOReturn getDriveSettingsGated(OSObject *, void *, void *, void *, void *);
    static IOReturn setDriveSettingsGated(OSObject *, void *, void *, void *, void *);
    static IOReturn getLinkRateGated(OSObject *, void *, void *, void *, void *);
    static IOReturn setLinkRateGated(OSObject *, void *, void *, void *, void *);
    static IOReturn setLaneCountGated(OSObject *, void *, void *, void *, void *);
public:
    void free() override;
    bool registerRegisterSets() override;
    bool handleStart(IOService *) override;
    UInt32 getMaximumLaneCount() override;
    UInt32 getMaximumLinkRate() override;
    void setNCOFrequencyFunction(AppleARMFunction *function) { frequencyFunction = function; }
    void nativeSlot180() override;
    void initPHY() override;
    void shutdownPHY() override;
    void setLaneMap(UInt64) override;
    bool getDriveSettingsUseCalibration() override;
    void setDriveSettingsUseCalibration(UInt32) override;
    IOReturn getDriveSettings(DPTXDriveSettings *) override;
    IOReturn setDriveSettings(DPTXDriveSettingsUpdate *) override;
    IOReturn setVoltageFineAdjust(UInt32, SInt32) override;
    IOReturn setEQFineAdjust(UInt32, SInt32) override;
    IOReturn getLinkRate(UInt8 *) override;
    IOReturn setLinkRate(UInt8) override;
    IOReturn setLaneCount(UInt32) override;
};

class AppleSamsungDPTXControllerS5L8960X : public AppleANXDPTXController {
    OSDeclareDefaultStructors(AppleSamsungDPTXControllerS5L8960X)
    friend struct SamsungDPTXControllerBus;
    friend struct SamsungDPTXInterruptBus;
    friend struct SamsungDPTXVideoBus;
    friend struct SamsungDPTXTransportBus;
    friend struct SamsungDPTXLinkBus;
protected:
    // Offsets are the selected framework prefix, not the donor object.
    template<class T> T nativeField(UInt32 offset) const {
        T value;
        __builtin_memcpy(&value, reinterpret_cast<const UInt8 *>(this) + offset, sizeof(value));
        return value;
    }
    template<class T> void setNativeField(UInt32 offset, T value) {
        __builtin_memcpy(reinterpret_cast<UInt8 *>(this) + offset, &value, sizeof(value));
    }
    IOService *hardwareProvider = nullptr;
    // The native ANX prefix owns the PHY reference.
    AppleSamsungDPTXPHYS5L8960X *sourcePHY = nullptr;
    bool sourcePHYAttached = false;
    bool sourcePHYStarted = false;
    AppleARMFunction *ncoFrequency = nullptr;
    bool externalNCO = false;
    bool embeddedDisplay = false;
    static IOReturn readI2CGated(OSObject *, void *, void *, void *, void *);
    static IOReturn writeI2CGated(OSObject *, void *, void *, void *, void *);
    static IOReturn readDPCDGated(OSObject *, void *, void *, void *, void *);
    static IOReturn writeDPCDGated(OSObject *, void *, void *, void *, void *);
    static IOReturn setLaneCountGated(OSObject *, void *, void *, void *, void *);
public:
    bool openAuxiliaryProviders(IOService *) override;
    void closeAuxiliaryProviders() override;
    bool handleStart(IOService *) override;
    void handleStop(IOService *) override;
    void free() override;
    void initializeHardware() override;
    void quiesceHardware() override;
    IOReturn getSlaveVideoLinkDataFromRegisters(void *) override;
    void handleInterrupt(IOInterruptEventSource *) override;
    void disableVideoStream() override;
    void enableVideoStream() override;
    IOReturn resetVideo(IOService *, const void *) override;
    IOReturn configureVideoTiming(IOService *, const void *) override;
    IOReturn configureVideoClock(IOService *, const void *, UInt32) override;
    IOReturn configureVideoColor(IOService *, const void *) override;
    IOReturn configureVideoBIST(IOService *, const void *) override;
    IOReturn readI2C(IOService *, UInt32, UInt32, UInt8 *, UInt32) override;
    IOReturn writeI2C(IOService *, UInt32, UInt32, const UInt8 *, UInt32) override;
    IOReturn readDPCD(IOService *, UInt32, UInt8 *, UInt32, UInt32) override;
    IOReturn writeDPCD(IOService *, UInt32, const UInt8 *, UInt32, UInt32) override;
    IOReturn programTrainingPattern(IOService *, UInt32, bool) override;
    IOReturn programQualityPattern(IOService *, UInt32, bool) override;
    IOReturn setASSREnabledGated(IOService *, const UInt8 *) override;
    IOReturn getASSREnabledGated(IOService *, UInt8 *) override;
    IOReturn setLaneCount(IOService *, UInt32) override;
    IOReturn finishVideoStop(IOService *, const void *) override;
    IOReturn updateLinkRateDependentParameters(IOService *, IOService *, const void *, const void *) override;
    UInt32 getRegisterSpan() override;
    UInt32 getMaximumTrainingPattern() override;
    UInt32 getMaximumPixelClock() override;
    bool supportsSlaveVideo() override;
};
