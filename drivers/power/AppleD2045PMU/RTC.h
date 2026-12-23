/* Apple Inc. D2045 RTC backend; calendar policy stays in AppleARMRTC. */
#pragma once
#include "NativeD2045RTC.h"
class AppleD2045PMU;

class AppleD2045PMURTC : public AppleARMRTC {
    OSDeclareDefaultStructors(AppleD2045PMURTC)
    AppleD2045PMU *pmu;
    SInt64 offsetTicks;
    IOLock *offsetLock;
    IOReturn writeOffset(UInt64);
public:
    bool handleStart(IOService *) override;
    void free() override;
    bool getCurrentDateTime(void *) override;
    bool setCurrentDateTime(const void *) override;
    IOReturn setAlarm(const void *) override;
    void disableAlarm() override;
    void getUTCTimeOfDay(UInt64 *, UInt32 *) override;
    void setUTCTimeOfDay(UInt64, UInt32) override;
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
};
