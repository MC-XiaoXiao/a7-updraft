/* Apple Inc. 16H88 D2089 platform sleep, wake, shutdown and restart. */
#include "AppleD2089PMU.h"
#include "Tables.h"
#include <IOKit/IOPlatformExpert.h>
#include <IOKit/pwr_mgt/RootDomain.h>
#include <libkern/c++/OSIterator.h>

static void claimWake(IOService *pmu, const char *reason, const char *suffix = nullptr)
{
    char property[32], name[32] = {};
    snprintf(property, sizeof(property), "event_name-%s", reason);
    auto *data = OSDynamicCast(OSData, pmu->getProvider()->getProperty(property));
    strlcpy(name, data ? static_cast<const char *>(data->getBytesNoCopy()) : reason, sizeof(name));
    if (suffix) strlcat(name, suffix, sizeof(name));
    pmu->getPMRootDomain()->claimSystemWakeEvent(pmu, 1, name, nullptr);
}

IOReturn AppleD2089PMU::callPlatformFunction(const OSSymbol *name, bool wait,
    void *a, void *b, void *c, void *d)
{
    if (name->isEqualTo("newAppleARMFunction"))
        return newFunction(OSDynamicCast(OSData, static_cast<OSObject *>(c)), static_cast<OSObject **>(d));
    if (name == gIOPlatformSleepActionKey) {
        interruptSource->disable();
        IOLockLock(powerLock);
        setIICPolled(true);
        applyGPIODefaults(gpioDefaults[1]);
        registerThread = nullptr;
        return kIOReturnSuccess;
    }
    if (name == gIOPlatformWakeActionKey) {
        registerThread = IOThreadSelf();
        applyGPIODefaults(gpioDefaults[0]);
        setIICPolled(false);
        IOLockUnlock(powerLock);
        readEvents(savedEvents);
        writeRegisters(0x70, masks, sizeof(masks));
        UInt8 events[14];
        memcpy(events, savedEvents, sizeof(events));
        if (sleepType != 7) { readRegisters(0x400d, &events[11], 1); savedEvents[11] |= events[11]; }
        UInt8 value;
        readRegisters(0x11, &value, 1); value |= 1; writeRegisters(0x11, &value, 1);
        readRegisters(0x4c6, &value, 1); value &= 0x7f; writeRegisters(0x4c6, &value, 1);
        UInt32 pending = rtcWakeMask;
        while (pending) {
            UInt32 bit = __builtin_ctz(pending);
            pending &= ~(1U << bit);
            char gpio[8]; snprintf(gpio, sizeof(gpio), "gpio%d", bit + 1);
            claimWake(this, gpio, "_rtc_wake");
        }
        const struct { UInt8 bank, mask; const char *reason; } reasons[] = {
            {11, 1, "rtc"}, {0, 4, "acc"}, {0, 8, "usb"},
            {1, 2, "hold"}, {1, 1, "menu"}, {1, 4, "ringerab"}, {1, 8, "button4"},
            {2, 4, "chg_end"}, {0, 0x80, "tbat"}
        };
        for (const auto &reason : reasons)
            if (events[reason.bank] & reason.mask) claimWake(this, reason.reason);
        for (unsigned i = 0; i != 17; ++i) if (events[3 + i / 8] & (1U << (i & 7))) {
            char gpio[8]; snprintf(gpio, sizeof(gpio), "gpio%d", i + 1); claimWake(this, gpio);
        }
        readRegisters(0x5c4, &value, 1); value &= ~0x40; writeRegisters(0x5c4, &value, 1);
        wakeEvents = true;
        interruptSource->interruptOccurred(nullptr, getProvider(), 0);
        interruptSource->enable();
        return kIOReturnSuccess;
    }
    if (name == gIOPlatformQuiesceActionKey) {
        registerThread = IOThreadSelf();
        UInt32 vbus = 0;
        if (vbusDetect) vbusDetect->callFunction(&vbus, nullptr, nullptr);
        else {
            UInt8 events[14];
            if (!readEvents(events)) vbus = (events[0] & 8) != 0;
        }
        if (vbus) {
            IOLog("%s: late vbus detect. scheduling rtc immediate wake\n", getName());
            programRTCAlarm(rtcSeconds() + 5);
            vectors[88].interruptDisabledSoft = vectors[88].interruptDisabledHard = false;
            enableVector(88, &vectors[88]);
        } else {
            UInt32 alarm = wakeTime;
            if (wakeLimit && wakeTime - 1 >= wakeLimit) alarm = wakeLimit;
            programRTCAlarm(alarm);
        }
        applyGPIODefaults(gpioDefaults[2]);
        readEvents(savedEvents);
        UInt8 value;
        readRegisters(0x4c6, &value, 1); value |= 0x80; writeRegisters(0x4c6, &value, 1);
        writeRegisters(0x70, D2089::SleepMasks, sizeof(D2089::SleepMasks));
        memset(accumulators, 0, sizeof(accumulators));
        UInt8 config[17];
        IOReturn result = readGPIOConfig(0, config, sizeof(config));
        if (result) IOLog("%s::%s cannot read GPIO config (%#x)\n", getMetaClass()->getClassName(), "callPlatformFunction", result);
        IOLog("pmu go hib (0x%x)\n", sleepType);
        readRegisters(0x400f, &value, 1); value = (value & 0x2f) | 0x80; writeRegisters(0x400f, &value, 1);
        readRegisters(0x10, &value, 1);
        if (sleepType != 7) { value |= 2; writeRegisters(0x10, &value, 1); }
        if (suspendHelper) suspendHelper->callFunction(nullptr, nullptr, nullptr);
        registerThread = nullptr;
        return kIOReturnSuccess;
    }
    return IOService::callPlatformFunction(name, wait, a, b, c, d);
}

IOReturn AppleD2089PMU::shutdownGated()
{
    UInt8 value = 0;
    writeRegisters(0x604, &value, 1);
    readEvents(nullptr);
    writeRegisters(0x70, D2089::SleepMasks, sizeof(D2089::SleepMasks));
    programRTCAlarm(wakeTime);
    value = 0; writeRegisters(0x4001, &value, 1);
    if (debugFlags) { readRegisters(0x4003, &value, 1); IOLog("pmu bootErrorStage=%x\n", value); }
    value = 0; writeRegisters(0x4003, &value, 1);
    if (externalShutdown) {
        UInt32 requested = 1;
        externalShutdown->callFunction(&requested, nullptr, nullptr);
        ml_set_interrupts_enabled(false);
        IOLog("System shutdown complete\n");
        for (;;) {}
    }
    bool standby = true;
    auto *matching = serviceMatching("AppleARMPMUPowerSource");
    if (matching) {
        auto *iterator = getMatchingServices(matching);
        if (iterator) {
            auto *power = static_cast<IOService *>(iterator->getNextObject());
            if (power && power->getProperty("AppleRawExternalConnected") == kOSBooleanTrue) standby = false;
            iterator->release();
        }
        matching->release();
    }
    if (getResourceService()->getProperty("AppleUSBCableDetect") == kOSBooleanTrue) standby = false;
    IOLog("standbyok %d\n", standby);
    readRegisters(0x400f, &value, 1); value &= 0x2f;
    if (chargeTrap) value |= 0x10;
    else if (!standby) value |= 0x90;
    IOReturn result = writeRegisters(0x400f, &value, 1);
    if (upoDelay != -1) {
        value = 0;
        result = readRegisters(0x4018, &value, 1);
        if (result) IOLog("upo error (%x)\n", result);
        else if (value) {
            if (!(value & 0x80) || !standby) {
                value = 0; result = writeRegisters(0x4018, &value, 1); IOLog("upo clear\n");
            } else if (upoDelay) {
                programRTCAlarm(rtcSeconds() + upoDelay);
                vectors[88].interruptDisabledSoft = vectors[88].interruptDisabledHard = false;
                enableVector(88, &vectors[88]);
                IOLog("upo: wake in %d\n", upoDelay);
                result = 0;
            } else {
                IOLog("upo: standbyok=%d\n", 0);
                standby = false; result = 0;
            }
        }
    }
    if (standby) {
        UInt8 config[17];
        IOReturn status = readGPIOConfig(0, config, sizeof(config));
        if (!status) {
            for (auto &gpio : config) if (gpio >= 0x60) gpio &= ~2;
            UInt16 address = gpioAddress(0);
            if (address == 0xffff) status = kIOReturnBadArgument;
            else status = writeRegisters(address, config, sizeof(config));
        }
        if (status) IOLog("%s:%d cannot turn off GPIO wakes\n", "_shutdownGated", 4852);
        if (readEvents(nullptr)) IOLog("%s:%d cannot clear Events\n", "_shutdownGated", 4855);
        IOLog("pmu go stdby\n");
        readRegisters(0x10, &value, 1); value |= 1; writeRegisters(0x10, &value, 1);
        for (;;) IOSleep(1000);
    }
    IOLog("pmu restarting\n");
    return result;
}

bool AppleD2089PMU::restartGated(bool panicRestart)
{
    readEvents(nullptr);
    UInt8 value = panicRestart ? 0xe0 : 0;
    writeRegisters(0x4001, &value, 1);
    value = panicRestart && panicReset ? 6 : 2;
    IOLog("pmu restart\n");
    value |= 0x29;
    writeRegisters(0x20, &value, 1);
    if (panicRestart && panicReset) panicReset->callFunction(nullptr, nullptr, nullptr);
    for (;;) IOSleep(1000);
}
