/* D2089 chip methods recovered from Apple Inc.'s 16H88 implementation. */
#pragma once
#include "NativeD2045Charger.h"
class AppleD2089PMU;

class AppleD2089PMUPowerSource : public AppleARMFunctionCharger {
    OSDeclareDefaultStructors(AppleD2089PMUPowerSource)
    AppleD2089PMU *pmu;
    bool debug;
    UInt8 chargeLimit;
    UInt8 padding74[6];
    const SInt32 *calibration;
    AppleARMFunction *debugPower;
    UInt8 chargeSetting;
    UInt8 inputSetting;
    UInt8 padding98[6];
    static void interrupt(void *, void *, void *, int);
    UInt32 calibratedCurrent(UInt32);
    UInt8 inputCode(UInt32, bool *);
    IOReturn enableCharging(UInt32, bool *);
    void notify(UInt32);
public:
    bool startCharger(IOService *) override;
    IOReturn enableStatusInterrupts(bool) override;
    IOReturn enableErrorInterrupts(bool) override;
    IOReturn unsupportedControl(UInt32) override;
    IOReturn enableEOCInterrupt(bool) override;
    OSSet *copyAdapterTypes(bool) override;
    bool externalConnected() override;
    IOReturn getChargerStatus(bool *, bool *, bool *, const char **) override;
    IOReturn setInputCurrent(UInt32) override;
    UInt32 inputCurrentSetting(UInt32, UInt32 *, UInt32 *) override;
    UInt32 maxInputCurrent() override;
    UInt32 rampInputCurrent(UInt32, UInt32, UInt32) override;
    IOReturn setChargeCurrentLimit(UInt32, UInt32) override;
    IOReturn resetCharger() override;
    IOReturn resetEndOfCharge(UInt32) override;
    IOReturn unsupportedEOC(UInt32) override;
    UInt32 getChargeCurrent() override;
    UInt32 nativeSlot37() override;
    IOReturn readVBUS(SInt32 *) override;
    IOReturn readChargerTemperature(SInt32 *) override;
    IOReturn readInputVoltage(SInt32 *) override;
    IOReturn readInputCurrent(SInt32 *) override;
    IOReturn readBatteryVoltage(SInt32 *) override;
    void setDebugProperties(OSDictionary *) override;
    OSObject *copyDebugProperty(const char *) override;
};
static_assert(sizeof(AppleD2089PMUPowerSource) == sizeof(AppleARMFunctionCharger) + 40, "D2089 charger layout");
