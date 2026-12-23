/* Apple N51 Samsung display transport, rebuilt against native iOS 13 classes. */
#pragma once
#include "NativeDisplay.h"
#include <IOKit/IOLocks.h>
#include <IOKit/IOTimerEventSource.h>
#include "Hardware.h"
#include "AdaptiveClock.h"

extern "C" AppleARMFunction *n51_display_sac_aggressor(IOService *, const char *, OSObject *,
    void (*)(OSObject *, UInt32), UInt32, UInt64 *, UInt32 *);
extern "C" UInt64 n51_display_clock_frequency(IOService *, const char *);

class AppleSamsungMIPIDSIController : public AppleARMMIPIDSIController {
    OSDeclareDefaultStructors(AppleSamsungMIPIDSIController)
    friend struct SamsungBus;
    IOService *device = nullptr;
    IOMemoryMap *registerMap = nullptr, *adaptiveMap = nullptr;
    volatile UInt32 *registers = nullptr, *adaptiveRegisters = nullptr;
    IOWorkLoop *loop = nullptr;
    IOTimerEventSource *adaptiveTimer = nullptr;
    IOLock *apiLock = nullptr;
    AppleARMFunction *aggressor = nullptr;
    N51DSI::Hardware hardware;
    N51DSI::Frequency *frequencies = nullptr;
    UInt64 *frequencyHz = nullptr;
    UInt32 *noiseHz = nullptr;
    UInt32 frequencyCount = 0, frequencyIndex = 0, desiredFrequency = 0;
    UInt32 adaptiveVersion = 0, apiUsers = 0;
    bool activeClock = false, clockHeld = false, powerHeld = false, stopping = false;
    IOReturn acquireGates(bool);
    IOReturn setAdaptive(bool);
    bool initializeAdaptive();
    void releaseResources();
    static void frequencyRequested(OSObject *, UInt32);
    static void frequencyChanged(OSObject *, IOTimerEventSource *);
    IOReturn enterAPI();
    void leaveAPI();
public:
    bool start(IOService *) override;
    void stop(IOService *) override;
    void free() override;
    IOWorkLoop *getWorkLoop() const override { return loop; }
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
    IOReturn setDSIPower(bool) override;
    IOReturn setDSIHighSpeed(bool) override;
    IOReturn setDSIVideo(bool) override;
    IOReturn writeDSIShort(UInt8, UInt8, UInt8) override;
    IOReturn writeDSILong(UInt8, const UInt8 *, UInt64) override;
    IOReturn readDSIShort(UInt8, UInt8 *) override;
    IOReturn readDSILong(UInt8, UInt8 *, UInt64 *) override;
    IOReturn resetHighSpeedClock();
    IOReturn canUseAutomaticULPS();
};
