/* Apple Inc. AppleDialogPMU-884.260.9, D2089 RTC backend. */
#pragma once
#include "NativeD2045RTC.h"
#include <sys/sysctl.h>

class AppleD2089PMU;

class AppleD2089PMURTC : public AppleARMRTC {
    OSDeclareDefaultStructors(AppleD2089PMURTC)
    AppleD2089PMU *pmu;
    SInt64 offsetTicks;
    bool debugRTC;
    void writeOffset(UInt64);
    void sampleCounter(UInt64 *, UInt64 *);
    static int counterSysctl SYSCTL_HANDLER_ARGS;
    static int counterUsecsSysctl SYSCTL_HANDLER_ARGS;
    static int offsetSysctl SYSCTL_HANDLER_ARGS;
    static struct sysctl_oid counterOID;
    static struct sysctl_oid counterUsecsOID;
    static struct sysctl_oid rateOID;
    static struct sysctl_oid offsetOID;
    static UInt64 counterRate;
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
