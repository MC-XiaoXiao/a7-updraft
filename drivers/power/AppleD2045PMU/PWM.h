/* Apple Inc. D2045 vibration PWM, on the native iOS 13 PWM framework. */
#pragma once
#include "NativeD2045PWM.h"
#include "NativeARMFunction.h"
class AppleD2045PMU;

class AppleD2045PMUPWM : public AppleARMPWM {
    OSDeclareDefaultStructors(AppleD2045PMUPWM)
    AppleD2045PMU *pmu;
    UInt8 duty;
    AppleARMFunction *enable;
public:
    bool start(IOService *) override;
    void free() override;
    UInt64 getFrequency() override { return 1000000000; }
    IOReturn startPWM(const UInt8 *, UInt64, UInt64, UInt32) override;
    IOReturn startPWM(const UInt8 *, UInt64, UInt64, UInt64, UInt32) override;
    IOReturn stopPWM() override;
    IOReturn enablePWM(const UInt8 *, bool) override;
};
