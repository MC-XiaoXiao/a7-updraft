#pragma once
#include "NativeD2045PMU.h"
#include "BootState.h"
#include <IOKit/IOInterruptEventSource.h>

class AppleD2045PMU : public AppleDialogPMU {
    OSDeclareDefaultStructors(AppleD2045PMU)
    IOLock *propertiesLock;
    IOLock *powerLock;
    IOReturn setIICPolled(bool);
    IOSimpleLock *maskLock;
    IOInterruptEventSource *interruptSource;
    UInt8 masks[12];
    UInt8 savedEvents[12];
    bool wakeEvents;
    const UInt8 *gpioDefaults[3];
    const UInt8 *gpioPinConfig;
    AppleARMFunction *suspendHelper;
    AppleARMFunction *externalShutdown;
    AppleARMFunction *panicReset;
    AppleARMFunction *vbusDetect;
    SInt32 upoDelay;
    UInt32 wakeTime, wakeLimit, sleepType;
    bool chargeTrap;
    UInt16 temperatureOffset;
    SInt32 batteryCalibration[4], currentCalibration[4];
    UInt8 buckCalibration[8];
    UInt32 senseResistance;
    UInt64 accumulators[2];
    AppleARMFunction *chargerFunction;
    bool interruptAdded, controllerRegistered, powerInitialized;
    IOReturn newFunction(OSData *, OSObject **);
    void releaseResources();
    bool startPMU(IOService *);
    void publishPWM();
    IOService *pwm;
    static void interruptAction(OSObject *, IOInterruptEventSource *, int);
    static void adcComplete(void *, void *, void *, int);
    void applyGPIODefaults(unsigned);
    IOReturn setWakeAlarm(UInt32);
    UInt64 rtcTicks();
    IOReturn setPowerStateGated(unsigned long) override;
    IOReturn shutdownGated() override;
    IOReturn readADCGated(UInt32, UInt32, UInt32 *) override;
    IOReturn readCurrent(UInt32, SInt32 *) override;
    IOReturn readVoltage(UInt32, SInt32 *) override;
    IOReturn readTemperature(UInt32, SInt32 *) override;
    IOReturn accumulatedGated(UInt8, UInt64 *) override;
    SInt64 currentCorrection(SInt32, SInt32);
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
    void disableVectorHard(IOInterruptVectorNumber, IOInterruptVector *) override;
    void enableVector(IOInterruptVectorNumber, IOInterruptVector *) override;
    bool vectorCanBeShared(IOInterruptVectorNumber, IOInterruptVector *) override { return false; }
    void initVector(IOInterruptVectorNumber, IOInterruptVector *) override {}
    int getVectorType(IOInterruptVectorNumber, IOInterruptVector *) override;

    OSObject *copyDebugProperty(const char *) override;
    void publishBootState();
    IOReturn writeNumber(OSDictionary *, const char *, UInt16, UInt32);
public:
    bool start(IOService *) override;
    void stop(IOService *) override;
    void free() override;
    bool requestTerminate(IOService *, IOOptionBits) override { return false; }
    IOReturn setProperties(OSObject *) override;
    const UInt8 *getConfig(IOService *) override { return D2045BootState::Config; }
    IOReturn readEvents(UInt8 *) override;
    bool restartGated(bool) override;
    virtual UInt16 gpioAddress(UInt32 index) { return index < 16 ? UInt16(0x400 + index) : 0xffff; }
    IOReturn configureGPIO(UInt32, UInt32);
    IOReturn setGPIOFunction(UInt32, UInt32, bool);
    IOReturn readGPIO(UInt32, UInt8 *);
    IOReturn setLDO(UInt32, UInt32, UInt32, bool);
    IOReturn configureGPIOBits(UInt32, UInt8, UInt8, UInt8);
    IOReturn readStatus(UInt8, UInt8, UInt32 *);
    IOReturn modifyRegister(UInt32, UInt8, UInt8);
    IOReturn readADC(UInt32, UInt32, UInt32 *);
    IOReturn scaledADC(UInt32, UInt32, SInt32, SInt32 *);
    void setRTCAlarm(UInt32 seconds) { wakeTime = seconds; }
    void setChargerWakeAlarm(UInt32 seconds) { wakeLimit = seconds; }
    int read(uint16_t reg, void *data, uint32_t count) { return readRegisters(reg, data, count); }
    int write(uint16_t reg, const void *data, uint32_t count) { return writeRegisters(reg, data, count); }
    IOReturn registerChargerEvent(UInt32, void *, IOInterruptHandler);
    IOReturn registerChargerEvents(const UInt8 *, void *, IOInterruptHandler);
    IOReturn enableChargerEvent(UInt32, bool);
    IOReturn enableChargerEvents(const UInt8 *, bool);
    IOReturn chargerVoltage(UInt32, SInt32 *);
    IOReturn chargerCurrent(UInt32, SInt32 *);
    IOReturn chargerTemperature(UInt32, SInt32 *);
    void setChargerDebugProperties(OSDictionary *d) { setDebugProperties(d); }
    OSObject *copyChargerDebugProperty(const char *k) { return copyDebugProperty(k); }
};
