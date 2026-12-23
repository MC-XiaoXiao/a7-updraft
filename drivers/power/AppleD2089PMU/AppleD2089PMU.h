/* Apple Inc. AppleDialogPMU-884.260.9 / 16H88 D2089 hardware backend. */
#pragma once
#include <libkern/version.h>
#if VERSION_MAJOR != 19 && VERSION_MAJOR != 21
#error AppleD2089PMU requires Darwin 19 or 21 AppleDialogPMU ABI
#endif
#include "NativeD2045PMU.h"
#include <IOKit/IOInterruptEventSource.h>

class AppleD2089PMU : public AppleDialogPMU {
    OSDeclareDefaultStructors(AppleD2089PMU)
    IOInterruptEventSource *interruptSource;
    UInt32 chipID;
    AppleARMFunction *suspendHelper, *externalShutdown, *panicReset, *vbusDetect;
    bool wakeEvents;
    UInt8 reserved313;
    UInt8 savedEvents[14];
    bool chargeTrap;
    UInt16 temperatureOffset;
    UInt8 buckCalibration[9];
    UInt32 senseResistance;
    const OSSymbol *controllerName;
    UInt8 masks[14];
    IOSimpleLock *maskLock;
    IOLock *propertiesLock, *powerLock;
    const UInt8 *gpioDefaults[3];
    const UInt8 *gpioPinConfig;
    SInt32 upoDelay;
    UInt32 wakeTime, wakeLimit, rtcWakeMask, sleepType;
    UInt8 reserved452[16];
    UInt8 wledEnables;
    bool backlightAutomatic, dwiControl;
    UInt32 dwiRegister;
    bool directBoost;
    AppleARMFunction *chargerFunction;
    UInt8 accumulators[3];
    static void interruptAction(OSObject *, IOInterruptEventSource *, int);
    static void adcComplete(void *, void *, void *, int);
    IOReturn applyGPIODefaults(const UInt8 *);
    void publishBootState(bool);
    IOReturn programRTCAlarm(UInt32);
    IOReturn setIICPolled(bool);
    IOReturn readBIST(UInt32, UInt32 *);
    IOReturn readADCGated(UInt32, UInt32, UInt32 *) override;
    IOReturn readCurrent(UInt32, SInt32 *) override;
    IOReturn readVoltage(UInt32, SInt32 *) override;
    IOReturn readTemperature(UInt32, SInt32 *) override;
    IOReturn accumulatedGated(UInt8, UInt64 *) override;
    IOReturn setPowerStateGated(unsigned long) override;
    IOReturn shutdownGated() override;
    bool restartGated(bool) override;
    OSObject *copyDebugProperty(const char *) override;
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
    bool vectorCanBeShared(IOInterruptVectorNumber, IOInterruptVector *) override { return false; }
    void initVector(IOInterruptVectorNumber, IOInterruptVector *) override {}
    int getVectorType(IOInterruptVectorNumber, IOInterruptVector *) override;
    void disableVectorHard(IOInterruptVectorNumber, IOInterruptVector *) override;
    void enableVector(IOInterruptVectorNumber, IOInterruptVector *) override;
    IOReturn newFunction(OSData *, OSObject **);
    IOReturn sensorInfo(UInt32, char *, UInt32, UInt8 *, char *, char *);
    void publishSensor(UInt32);
public:
    static void assertD2089Layout() {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
        static_assert(__builtin_offsetof(AppleD2089PMU, interruptSource) == 264, "D2089 event source");
        static_assert(__builtin_offsetof(AppleD2089PMU, savedEvents) == 314, "D2089 wake events");
        static_assert(__builtin_offsetof(AppleD2089PMU, temperatureOffset) == 330, "D2089 ADC calibration");
        static_assert(__builtin_offsetof(AppleD2089PMU, masks) == 360, "D2089 interrupt masks");
        static_assert(__builtin_offsetof(AppleD2089PMU, powerLock) == 392, "D2089 register lock");
        static_assert(__builtin_offsetof(AppleD2089PMU, gpioDefaults) == 400, "D2089 GPIO defaults");
        static_assert(__builtin_offsetof(AppleD2089PMU, wakeTime) == 436, "D2089 RTC alarm");
        static_assert(__builtin_offsetof(AppleD2089PMU, wledEnables) == 468, "D2089 WLED channels");
        static_assert(__builtin_offsetof(AppleD2089PMU, chargerFunction) == 480, "D2089 charger");
#pragma clang diagnostic pop
    }
    bool start(IOService *) override;
    void free() override;
    bool requestTerminate(IOService *, IOOptionBits) override { return false; }
    IOReturn setProperties(OSObject *) override;
    const UInt8 *getConfig(IOService *) override;
    IOReturn readEvents(UInt8 *) override;
    virtual UInt16 gpioAddress(UInt32);
    IOReturn readGPIOConfig(UInt32, UInt8 *, UInt32);
    IOReturn configureGPIO(UInt32, UInt32);
    IOReturn setGPIOFunction(UInt32, UInt32, bool);
    IOReturn readGPIO(UInt32, bool *, bool);
    IOReturn configureGPIOBits(UInt32, UInt8, UInt8, UInt8);
    IOReturn setLDO(UInt32, UInt32, UInt32, bool);
    IOReturn readStatus(UInt8, UInt8, UInt32 *);
    IOReturn modifyRegister(UInt32, UInt8, UInt8);
    IOReturn readADC(UInt32, UInt32, UInt32 *);
    IOReturn scaledADC(UInt32, UInt32, SInt32, SInt32 *);
    IOReturn getIDAC(UInt32 *);
    IOReturn setIDAC(UInt32);
    IOReturn backlightEnable(UInt32 *, UInt32 *);
    void disableAutomaticBacklight();
    UInt64 readRTCTicks();
    UInt32 rtcSeconds() { return UInt32(readRTCTicks() >> 15); }
    UInt64 rtcTransferDuration(UInt32);
    void setRTCAlarm(UInt32 value) { wakeTime = value; }
    void setChargerWakeAlarm(UInt32 value) { wakeLimit = value; }
    int read(UInt16 address, void *data, UInt32 count) { return readRegisters(address, data, count); }
    int write(UInt16 address, const void *data, UInt32 count) { return writeRegisters(address, data, count); }
    IOReturn registerChargerEvent(UInt32, void *, IOInterruptHandler);
    IOReturn registerChargerEvents(const UInt8 *, void *, IOInterruptHandler);
    IOReturn enableChargerEvent(UInt32, bool);
    IOReturn enableChargerEvents(const UInt8 *, bool);
    IOReturn chargerVoltage(UInt32, SInt32 *);
    IOReturn chargerCurrent(UInt32, SInt32 *);
    IOReturn chargerTemperature(UInt32, SInt32 *);
    void setChargerDebugProperties(OSDictionary *d) { setDebugProperties(d); }
    OSObject *copyChargerDebugProperty(const char *s) { return copyDebugProperty(s); }
};
static_assert(sizeof(AppleD2089PMU) == 496, "D2089 hardware state layout");
