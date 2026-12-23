/* N51 D2045 PMU backend reconstructed from Apple Inc.'s 16H88
 * AppleDialogPMU-884.260.9. The iOS 13 framework retains its I2C transport,
 * bus lock, command gate, registry interface and work loop.
 */
#include "AppleD2045PMU.h"
#include "Calibration.h"
#include "Regulators.h"
#include <kern/kern_types.h>
#include <IOKit/IOLib.h>
#include <IOKit/IOInterruptEventSource.h>
#include <IOKit/IOPlatformExpert.h>
#include <IOKit/IODeviceTreeSupport.h>
#include <IOKit/pwr_mgt/RootDomain.h>
#include <IOKit/IOMessage.h>
#include <kern/clock.h>
#include <pexpert/pexpert.h>
#include <libkern/c++/OSSymbol.h>
#include <libkern/c++/OSNumber.h>
#include <libkern/c++/OSString.h>
#include <libkern/crypto/sha1.h>
#include <libkern/OSByteOrder.h>
#include <libkern/version.h>

OSDefineMetaClassAndStructors(AppleD2045PMU, AppleDialogPMU)

void AppleD2045PMU::publishBootState()
{
    const struct { const char *key; UInt16 address; UInt8 count; } fields[] = {
        {"IOPMUBootStage", D2045BootState::Stage, 1},
        {"IOPMUBootErrorStage", D2045BootState::ErrorStage, 1},
        {"IOPMUBootDebug", D2045BootState::Debug, 1},
        {"IOPMUBootUPOState", D2045BootState::UPOState, 1},
        {"IOPMUBootUPOCounter", D2045BootState::UPOCounter, 2},
        {"IOPMUBootBatteryHealthMetric", D2045BootState::BatteryHealth, 2},
        {"IOPMUBootPosm", D2045BootState::Posm, 1},
    };
    for (const auto &field : fields) {
        UInt32 value = 0;
        if (!readRegisters(field.address, &value, field.count)) setProperty(field.key, value, 32);
    }
    UInt8 errors;
    if (!readRegisters(D2045BootState::Errors, &errors, 1)) {
        setProperty("IOPMUBootErrorFailCount", errors & 15, 32);
        setProperty("IOPMUBootErrorPanicCount", errors >> 4, 32);
    }
    UInt32 appName;
    if (!readRegisters(D2045BootState::AppName, &appName, sizeof(appName)))
        setProperty("IOPMUBootAppName", UInt64(OSSwapInt32(appName)), 64);
    setProperty("IOPMUBootErrorClear", 0ULL, 32);
}

bool AppleD2045PMU::start(IOService *provider)
{
    if (!AppleDialogPMU::start(provider)) return false;
    if (startPMU(provider)) return true;
    releaseResources();
    return false;
}

bool AppleD2045PMU::startPMU(IOService *provider)
{
    propertiesLock = IOLockAlloc();
    powerLock = IOLockAlloc();
    maskLock = IOSimpleLockAlloc();
    if (!propertiesLock || !powerLock || !maskLock) return false;
    UInt32 chip;
    IOReturn result = readRegisters(0, &chip, sizeof(chip));
    if (result) { IOLog("AppleD2045PMU: chip read failed %08x\n", result); return false; }
    setProperty("ChipID", chip, 32);
    interruptSource = IOInterruptEventSource::interruptEventSource(this, interruptAction, provider, 0);
    if (!interruptSource || getWorkLoop()->addEventSource(interruptSource)) return false;
    interruptAdded = true;
    vectors = static_cast<IOInterruptVector *>(IOMalloc(sizeof(IOInterruptVector) * 96));
    if (!vectors) return false;
    bzero(vectors, sizeof(IOInterruptVector) * 96);
    for (unsigned i = 0; i != 96; ++i) {
        vectors[i].interruptLock = IOLockAlloc();
        if (!vectors[i].interruptLock) return false;
    }
    memset(masks, 0xff, sizeof(masks));
    masks[11] &= ~0x10;
    writeRegisters(0x70, masks, sizeof(masks));
    auto &adc = vectors[89];
    adc.target = this; adc.handler = adcComplete; adc.refCon = reinterpret_cast<void *>(0xb02);
    adc.interruptRegistered = true;
    enableVector(89, &adc);
    readRegisters(0x4a9, &temperatureOffset, 1);
    UInt8 upper;
    readRegisters(0x4aa, &upper, 1);
    temperatureOffset = (temperatureOffset << 4) | (upper & 15);
    UInt8 calibration[8];
    readRegisters(0x519, calibration, 8);
    currentCalibration[0] = SInt32((UInt32(calibration[0]) | UInt32(calibration[1]) << 8) << 16);
    currentCalibration[1] = SInt32((UInt32(calibration[3]) | UInt32(calibration[2]) << 8) << 16);
    currentCalibration[2] = (SInt64(SInt32(UInt32(currentCalibration[1]) - UInt32(currentCalibration[0]))) * 65536) / 5243;
    currentCalibration[3] = 6553;
    batteryCalibration[0] = SInt32((UInt32(calibration[4]) | UInt32(calibration[5]) << 8) << 16);
    batteryCalibration[1] = SInt32((UInt32(calibration[6]) | UInt32(calibration[7]) << 8) << 16);
    batteryCalibration[2] = (SInt64(SInt32(UInt32(batteryCalibration[1]) - UInt32(batteryCalibration[0]))) * 65536) / 5243;
    batteryCalibration[3] = 6553;
    readRegisters(0x4a0, buckCalibration, 8);
    if (auto *data = OSDynamicCast(OSData, provider->getProperty("ibat-sense-mohm")))
        memcpy(&senseResistance, data->getBytesNoCopy(), sizeof(senseResistance));
    upoDelay = -1;
    if (!PE_parse_boot_argn("upo-shutdown-delay", &upoDelay, sizeof(upoDelay))) {
        if (auto *data = OSDynamicCast(OSData, provider->getProperty("upo-shutdown-delay")))
            memcpy(&upoDelay, data->getBytesNoCopy(), sizeof(upoDelay));
    }
    const char *defaults[] = {"gpio-activate-defaults", "gpio-suspend-defaults", "gpio-quiesce-defaults"};
    for (unsigned i = 0; i != 3; ++i)
        if (auto *data = OSDynamicCast(OSData, provider->getProperty(defaults[i])))
            gpioDefaults[i] = static_cast<const UInt8 *>(data->getBytesNoCopy());
    gpioPinConfig = nullptr;
    if (auto *data = OSDynamicCast(OSData, provider->getProperty("gpio-pin-config")))
        gpioPinConfig = static_cast<const UInt8 *>(data->getBytesNoCopy());
    applyGPIODefaults(0);
    UInt8 value;
    readRegisters(0x444, &value, 1); value |= 15; writeRegisters(0x444, &value, 1);
    readRegisters(0x11, &value, 1); value |= 1; writeRegisters(0x11, &value, 1);
    UInt32 charge = 0;
    if (!PE_parse_boot_argn("pmu-chargetrap", &charge, sizeof(charge))) {
        auto *chosen = IORegistryEntry::fromPath("/chosen", gIODTPlane);
        if (auto *data = chosen ? OSDynamicCast(OSData, chosen->getProperty("software-behavior")) : nullptr) {
            memcpy(&charge, data->getBytesNoCopy(), sizeof(charge));
            charge &= 0x40;
        }
        if (chosen) chosen->release();
    }
    chargeTrap = charge != 0;
    PMinit();
    powerInitialized = true;
    static IOPMPowerState states[] = {
        {1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
        {1, kIOPMDeviceUsable, kIOPMPowerOn, kIOPMPowerOn, 0, 0, 0, 0, 0, 0, 0, 0}
    };
    provider->joinPMtree(this);
    if (registerPowerDriver(this, states, 2)) return false;
    publishBootState();
    UInt32 emptyApp = 0;
    writeRegisters(D2045BootState::AppName, &emptyApp, 4);
    UInt8 stage = 0x30;
    result = writeRegisters(D2045BootState::Stage, &stage, 1);
    if (result) { IOLog("AppleD2045PMU: boot stage write failed %08x\n", result); return false; }
    IOLog("AppleD2045PMU: chip=%08x boot stage=30; native AppleDialogPMU transport; publishing IOPMU\n", chip);
    auto *name = OSDynamicCast(OSSymbol, provider->getProperty("InterruptControllerName"));
    if (!name) return false;
    setProperty("InterruptControllerName", name);
    if (getPlatform()->registerInterruptController(name, this)) return false;
    controllerRegistered = true;
    auto *handle = static_cast<OSData *>(provider->getProperty(gIODTPHandleKey));
    char functionParent[33];
    snprintf(functionParent, sizeof(functionParent), "IOFunctionParent%08X",
             OSReadLittleInt32(handle->getBytesNoCopy(), 0));
    auto *empty = OSData::withBytes(nullptr, 0);
    setProperty(functionParent, empty);
    empty->release();
    suspendHelper = n51_pmu_function_with_provider(provider, "function-suspend_helper");
    externalShutdown = n51_pmu_function_with_provider(provider, "function-external_shutdown");
    panicReset = n51_pmu_function_with_provider(provider, "function-panic_reset");
    vbusDetect = n51_pmu_function_with_provider(provider, "function-get_vbus_detect");
    interruptSource->enable();
#if VERSION_MAJOR >= 20
    // 18H17 watchdogd matches IOService with IOPMUPrimary = NSNumber(1).
    setProperty("IOPMUPrimary", 1ULL, 32);
#endif
    publishResource("IOPMU", this);
    publishPWM();
    registerService();
    return true;
}

void AppleD2045PMU::releaseResources()
{
    if (pwm) {
        pwm->stop(this);
        pwm->detach(this);
        OSSafeReleaseNULL(pwm);
    }
    if (interruptSource) {
        interruptSource->disable();
        if (interruptAdded) getWorkLoop()->removeEventSource(interruptSource);
        interruptAdded = false;
        OSSafeReleaseNULL(interruptSource);
    }
    if (controllerRegistered) {
        auto *name = OSDynamicCast(OSSymbol, getProperty("InterruptControllerName"));
        getPlatform()->deregisterInterruptController(name);
        controllerRegistered = false;
    }
    if (powerInitialized) {
        PMstop();
        powerInitialized = false;
    }
    OSSafeReleaseNULL(suspendHelper);
    OSSafeReleaseNULL(externalShutdown);
    OSSafeReleaseNULL(panicReset);
    OSSafeReleaseNULL(vbusDetect);
    if (vectors) {
        for (unsigned i = 0; i != 96; ++i)
            if (vectors[i].interruptLock) IOLockFree(vectors[i].interruptLock);
        IOFree(vectors, sizeof(IOInterruptVector) * 96);
        vectors = nullptr;
    }
}

void AppleD2045PMU::stop(IOService *provider)
{
    releaseResources();
    AppleDialogPMU::stop(provider);
}

void AppleD2045PMU::free()
{
    releaseResources();
    if (propertiesLock) IOLockFree(propertiesLock);
    if (powerLock) IOLockFree(powerLock);
    if (maskLock) IOSimpleLockFree(maskLock);
    AppleDialogPMU::free();
}

IOReturn AppleD2045PMU::readEvents(UInt8 *events)
{
    UInt8 discarded[12];
    return readRegisters(0x50, events ? events : discarded, 12);
}

bool AppleD2045PMU::restartGated(bool panic)
{
    readEvents(nullptr);
    UInt8 value = panic ? 0xe0 : 0;
    writeRegisters(D2045BootState::Stage, &value, 1);
    value = panic && panicReset ? 0x2f : 0x2b;
    writeRegisters(0x20, &value, 1);
    if (panic && panicReset) panicReset->callFunction(nullptr, nullptr, nullptr);
    for (;;) IOSleep(1000);
}

IOReturn AppleD2045PMU::writeNumber(OSDictionary *dict, const char *name, UInt16 reg, UInt32 count)
{
    auto *number = OSDynamicCast(OSNumber, dict->getObject(name));
    if (!number) return kIOReturnSuccess;
    UInt32 value = number->unsigned32BitValue();
    return writeRegisters(reg, &value, count);
}

IOReturn AppleD2045PMU::setProperties(OSObject *object)
{
    if (halting) return kIOReturnSuccess;
    auto *dict = OSDynamicCast(OSDictionary, object);
    if (!dict) return kIOReturnBadArgument;
    IOLockLock(propertiesLock);
    IOReturn result = kIOReturnSuccess;
    UInt8 clear = 0;
    auto number = [&](const char *name) { return OSDynamicCast(OSNumber, dict->getObject(name)); };
    if (auto *value = number("IOPMUBootErrorClear")) {
        if (value->unsigned32BitValue()) clear = 0xff;
    }
    if (auto *value = number("IOPMUBootErrorFailCount")) {
        if (!value->unsigned32BitValue()) clear |= 0x0f;
    }
    if (auto *value = number("IOPMUBootErrorPanicCount")) {
        if (!value->unsigned32BitValue()) clear |= 0xf0;
    }
    const struct { const char *key; UInt16 address; UInt8 count; } fields[] = {
        {"IOPMUBootStage", D2045BootState::Stage, 1},
        {"IOPMUBootPosm", D2045BootState::Posm, 1},
        {"IOPMUBootBatteryHealthMetric", D2045BootState::BatteryHealth, 2},
    };
    for (const auto &field : fields) {
        result = writeNumber(dict, field.key, field.address, field.count);
        if (result) goto done;
    }
    if (auto *value = number("IOPMUBootStage")) {
        if (value->unsigned8BitValue() == 0xff) clear |= 0x0f;
        UInt8 readback;
        result = readRegisters(D2045BootState::Stage, &readback, 1);
        if (result) goto done;
        IOLog("AppleD2045PMU: IOPMUBootStage write=%02x readback=%02x\n", value->unsigned8BitValue(), readback);
    }
    if (auto *value = dict->getObject("IOPMUBootForcePrecharge")) {
        result = D2045BootState::updateBits(*this, D2045BootState::Debug, 0x10, value == kOSBooleanTrue);
        if (result) goto done;
    }
    if (auto *value = dict->getObject("IOPMUBootForceThermalTrap")) {
        result = D2045BootState::updateBits(*this, D2045BootState::Options, 1, value == kOSBooleanTrue);
        if (result) goto done;
    }
    result = writeNumber(dict, "IOPMUBootDebug", D2045BootState::Debug, 1);
    if (result) goto done;
    if (auto *value = number("IOPMUBootUPOState")) {
        if (!value->unsigned32BitValue() || upoDelay != -1) {
            UInt8 state = 0;
            if (value->unsigned32BitValue()) {
                result = readRegisters(D2045BootState::UPOState, &state, 1);
                if (result) goto done;
                state |= 0x80;
            }
            result = writeRegisters(D2045BootState::UPOState, &state, 1);
            if (result) goto done;
        }
    }
    if (auto *value = number("IOPMUBootUPOCounter")) {
        UInt16 counter = 0;
        if (value->unsigned32BitValue()) {
            result = readRegisters(D2045BootState::UPOCounter, &counter, 2);
            if (result) goto done;
            if (counter != 0xffff) ++counter;
        }
        result = writeRegisters(D2045BootState::UPOCounter, &counter, 2);
        if (result) goto done;
    }
    if (auto *value = dict->getObject("IOPMUBootAppName")) {
        UInt32 app;
        if (auto *n = OSDynamicCast(OSNumber, value)) app = OSSwapInt32(n->unsigned32BitValue());
        else {
            auto *string = OSDynamicCast(OSString, value);
            if (!string) { result = kIOReturnBadArgument; goto done; }
            SHA1_CTX context;
            UInt32 digest[5];
            SHA1Init(&context);
            SHA1Update(&context, string->getCStringNoCopy(), string->getLength());
            SHA1Final(digest, &context);
            app = digest[0] ^ digest[1] ^ digest[2] ^ digest[3] ^ digest[4];
        }
        result = writeRegisters(D2045BootState::AppName, &app, 4);
        if (result) goto done;
    }
    if (clear) {
        result = D2045BootState::clearErrors(*this, clear);
        if (result) goto done;
    }
    if (auto *value = number("IOPMUBootErrorClear")) {
        if (value->unsigned32BitValue()) {
            UInt8 zero = 0;
            result = writeRegisters(D2045BootState::ErrorStage, &zero, 1);
        }
    }
    publishBootState();
done:
    IOLockUnlock(propertiesLock);
    if (!result) setDebugProperties(dict);
    return result;
}

void AppleD2045PMU::interruptAction(OSObject *owner, IOInterruptEventSource *, int)
{
    auto *self = static_cast<AppleD2045PMU *>(owner);
    UInt8 events[12];
    if (self->readEvents(events)) return;
    if (self->wakeEvents) {
        for (unsigned i = 0; i != 12; ++i) events[i] |= self->savedEvents[i];
        self->wakeEvents = false;
    }
    for (unsigned byte = 0; byte != 12; ++byte) {
        UInt32 pending = events[byte];
        while (pending) {
            unsigned bit = 31 - __builtin_clz(pending);
            pending &= ~(1U << bit);
            unsigned index = byte * 8 + bit;
            auto &vector = self->vectors[index];
            if (!vector.interruptDisabledSoft && vector.interruptRegistered)
                vector.handler(vector.target, vector.refCon, vector.nub, vector.source);
            if (vector.interruptDisabledSoft) {
                vector.interruptDisabledHard = true;
                self->disableVectorHard(index, &vector);
            }
        }
    }
}

void AppleD2045PMU::adcComplete(void *target, void *, void *, int)
{
    auto *self = static_cast<AppleD2045PMU *>(target);
    if (self->adcState == 1) {
        self->adcState = 2;
        self->commandGate->commandWakeup(&self->adcState);
    }
}

void AppleD2045PMU::disableVectorHard(IOInterruptVectorNumber index, IOInterruptVector *)
{
    unsigned byte = unsigned(index) / 8;
    IOInterruptState state = IOSimpleLockLockDisableInterrupt(maskLock);
    masks[byte] |= 1U << (index & 7);
    IOSimpleLockUnlockEnableInterrupt(maskLock, state);
    writeRegisters(0x70 + byte, &masks[byte], 1);
}

void AppleD2045PMU::enableVector(IOInterruptVectorNumber index, IOInterruptVector *)
{
    unsigned byte = unsigned(index) / 8;
    IOInterruptState state = IOSimpleLockLockDisableInterrupt(maskLock);
    masks[byte] &= ~(1U << (index & 7));
    IOSimpleLockUnlockEnableInterrupt(maskLock, state);
    writeRegisters(0x70 + byte, &masks[byte], 1);
}

int AppleD2045PMU::getVectorType(IOInterruptVectorNumber index, IOInterruptVector *)
{
    if (index >= 24 && index < 40) {
        UInt8 config;
        if (!readRegisters(gpioAddress(index - 24), &config, 1)) {
            UInt8 mode = config & 0xe0;
            if (mode == 0x80 || mode == 0x60) return kIOInterruptTypeLevel;
        }
    }
    return kIOInterruptTypeEdge;
}

void AppleD2045PMU::applyGPIODefaults(unsigned which)
{
    const UInt8 *defaults = gpioDefaults[which];
    if (!defaults) return;
    UInt8 status[13], config[16];
    readRegisters(0x60, status, sizeof(status));
    if (readRegisters(gpioAddress(0), config, sizeof(config))) return;
    for (unsigned i = 0; i != 16; ++i)
        config[i] = (config[i] & ~defaults[2 * i]) | (defaults[2 * i] & defaults[2 * i + 1]);
    writeRegisters(gpioAddress(0), config, sizeof(config));
}

IOReturn AppleD2045PMU::setWakeAlarm(UInt32 seconds)
{
    UInt8 control = 1;
    if (seconds) {
        control = 0x41;
        IOReturn result = writeRegisters(0x5c0, &seconds, sizeof(seconds));
        if (result) return result;
    }
    return writeRegisters(0x5c4, &control, 1);
}

UInt64 AppleD2045PMU::rtcTicks()
{
    UInt8 data[6];
    if (readRegisters(0x5c6, data, sizeof(data))) return 0;
    UInt64 raw = 0;
    for (unsigned i = 0; i != 6; ++i) raw |= UInt64(data[i]) << (8 * i);
    return raw >> 1;
}

IOReturn AppleD2045PMU::setPowerStateGated(unsigned long state)
{
    if (adcSleeping != !state) {
        adcSleeping = !state;
        if (state) {
            adcState = 0;
            sleepType = 0;
            commandGate->commandWakeup(&adcState);
        } else {
            while (adcState) commandGate->commandSleep(&adcState);
            adcState = 3;
            auto *type = OSDynamicCast(OSNumber, getPMRootDomain()->getProperty("IOPMSystemSleepType"));
            sleepType = type ? type->unsigned32BitValue() : 2;
        }
    }
    return kIOReturnSuccess;
}

IOReturn AppleD2045PMU::shutdownGated()
{
    readEvents(nullptr);
    UInt8 disabled[12]; memset(disabled, 0xff, sizeof(disabled));
    writeRegisters(0x70, disabled, sizeof(disabled));
    setWakeAlarm(wakeTime);
    UInt8 value = 0;
    writeRegisters(D2045BootState::Stage, &value, 1);
    writeRegisters(D2045BootState::ErrorStage, &value, 1);
    if (externalShutdown) {
        UInt32 requested = 1;
        externalShutdown->callFunction(&requested, nullptr, nullptr);
        for (;;) IOSleep(1000);
    }
    bool standby = true;
    auto *matching = serviceMatching("AppleARMPMUPowerSource");
    auto *iterator = getMatchingServices(matching);
    matching->release();
    if (iterator) {
        auto *power = static_cast<IOService *>(iterator->getNextObject());
        if (power && power->getProperty("AppleRawExternalConnected") == kOSBooleanTrue) standby = false;
        iterator->release();
    }
    if (getResourceService()->getProperty("AppleUSBCableDetect") == kOSBooleanTrue) standby = false;
    readRegisters(D2045BootState::Options, &value, 1);
    value &= 0x2f;
    if (chargeTrap) value |= 0x10;
    else if (!standby) value |= 0x90;
    IOReturn result = writeRegisters(D2045BootState::Options, &value, 1);
    if (result) return result;
    if (upoDelay != -1) {
        result = readRegisters(D2045BootState::UPOState, &value, 1);
        if (result) return result;
        if (value) {
            if (!(value & 0x80) || !standby) {
                value = 0;
                result = writeRegisters(D2045BootState::UPOState, &value, 1);
            } else if (upoDelay) {
                setWakeAlarm(UInt32(rtcTicks() >> 15) + upoDelay);
                masks[11] &= ~1;
                enableVector(88, &vectors[88]);
            } else {
                standby = false;
            }
        }
    }
    if (standby) {
        UInt8 gpio[16];
        if (!readRegisters(gpioAddress(0), gpio, sizeof(gpio))) {
            for (auto &config : gpio) if (config >= 0x60) config &= ~2;
            writeRegisters(gpioAddress(0), gpio, sizeof(gpio));
        }
        readEvents(nullptr);
        readRegisters(0x10, &value, 1); value |= 1;
        writeRegisters(0x10, &value, 1);
        for (;;) IOSleep(1000);
    }
    return result;
}

IOReturn AppleD2045PMU::callPlatformFunction(const OSSymbol *name, bool wait,
    void *a, void *b, void *c, void *d)
{
    if (name->isEqualTo("newAppleARMFunction")) {
        return newFunction(OSDynamicCast(OSData, static_cast<OSObject *>(c)),
                           static_cast<OSObject **>(d));
    }
    if (name == gIOPlatformSleepActionKey) {
        interruptSource->disable();
        IOLockLock(powerLock);
        setIICPolled(true);
        applyGPIODefaults(1);
        registerThread = nullptr;
        return kIOReturnSuccess;
    }
    if (name == gIOPlatformWakeActionKey) {
        registerThread = IOThreadSelf();
        applyGPIODefaults(0);
        setIICPolled(false);
        IOLockUnlock(powerLock);
        readEvents(savedEvents);
        writeRegisters(0x70, masks, sizeof(masks));
        UInt8 value;
        readRegisters(0x5c4, &value, 1); value &= ~0x40;
        writeRegisters(0x5c4, &value, 1);
        wakeEvents = true;
        interruptSource->interruptOccurred(nullptr, getProvider(), 0);
        interruptSource->enable();
        registerThread = nullptr;
        return kIOReturnSuccess;
    }
    if (name == gIOPlatformQuiesceActionKey) {
        registerThread = IOThreadSelf();
        UInt32 vbus = 0;
        if (vbusDetect) vbusDetect->callFunction(&vbus, nullptr, nullptr);
        else {
            UInt8 events[12];
            if (!readEvents(events)) vbus = (events[0] & 8) != 0;
        }
        if (vbus) {
            setWakeAlarm(UInt32(rtcTicks() >> 15) + 5);
            enableVector(88, &vectors[88]);
        } else {
            UInt32 alarm = wakeTime;
            if (wakeLimit && (!alarm || wakeLimit < alarm)) alarm = wakeLimit;
            setWakeAlarm(alarm);
        }
        applyGPIODefaults(2);
        readEvents(savedEvents);
        UInt8 value;
        readRegisters(0x4c6, &value, 1); value |= 0x80;
        writeRegisters(0x4c6, &value, 1);
        UInt8 disabled[12]; memset(disabled, 0xff, sizeof(disabled));
        writeRegisters(0x70, disabled, sizeof(disabled));
        readRegisters(D2045BootState::Options, &value, 1);
        value = (value & 0x2f) | 0x80;
        writeRegisters(D2045BootState::Options, &value, 1);
        readRegisters(0x10, &value, 1);
        if (sleepType != 7) { value |= 2; writeRegisters(0x10, &value, 1); }
        if (suspendHelper) suspendHelper->callFunction(nullptr, nullptr, nullptr);
        registerThread = nullptr;
        return kIOReturnSuccess;
    }
    return AppleDialogPMU::callPlatformFunction(name, wait, a, b, c, d);
}

IOReturn AppleD2045PMU::configureGPIO(UInt32 index, UInt32 mode)
{
    UInt16 address = gpioAddress(index);
    if (address == 0xffff) return kIOReturnBadArgument;
    IOLockLock(powerLock);
    UInt8 value;
    IOReturn result = readRegisters(address, &value, 1);
    if (!result && (value >= 0x60 ? 1U : 2U) != mode) {
        value = (value & 0x1f) | (mode == 2 ? 0 : 0x60);
        if (gpioPinConfig) {
            unsigned offset = 4 * index + (mode == 2 ? 2 : 0);
            value = (value & ~gpioPinConfig[offset]) | gpioPinConfig[offset + 1];
        }
        result = writeRegisters(address, &value, 1);
    }
    IOLockUnlock(powerLock);
    return result;
}

IOReturn AppleD2045PMU::setGPIOFunction(UInt32 index, UInt32 function, bool polarity)
{
    UInt16 address = gpioAddress(index);
    if (address == 0xffff) return kIOReturnBadArgument;
    IOLockLock(powerLock);
    UInt8 value;
    IOReturn result = readRegisters(address, &value, 1);
    if (!result) {
        if (gpioPinConfig) {
            unsigned offset = 4 * index + 2;
            value = (value & ~gpioPinConfig[offset]) | gpioPinConfig[offset + 1];
        }
        value &= 0x1d;
        switch (function) {
            case 0: break;
            case 1: value |= 2; break;
            case 2: value |= 0x40; break;
            default:
                IOLockUnlock(powerLock);
                return kIOReturnBadArgument;
        }
        if (!polarity) value ^= 2;
        result = writeRegisters(address, &value, 1);
    }
    IOLockUnlock(powerLock);
    return result;
}

IOReturn AppleD2045PMU::readGPIO(UInt32 index, UInt8 *value)
{
    IOReturn result = configureGPIO(index, 1);
    if (result) return result;
    UInt8 bank;
    result = readRegisters(0x63 + (index >> 3), &bank, 1);
    *value = (bank >> (index & 7)) & 1;
    return result;
}

IOReturn AppleD2045PMU::setLDO(UInt32 index, UInt32 voltage, UInt32 options, bool enabled)
{
    IOLockLock(powerLock);
    IOReturn result = D2045Regulators::setLDO(*this, index, voltage, options, enabled);
    IOLockUnlock(powerLock);
    return result;
}

IOReturn AppleD2045PMU::readADC(UInt32 channel, UInt32 options, UInt32 *value)
{
    return commandGate->runAction([](OSObject *owner, void *a, void *b, void *c, void *) -> IOReturn {
        return static_cast<AppleD2045PMU *>(owner)->readADCGated(UInt32(reinterpret_cast<uintptr_t>(a)),
            UInt32(reinterpret_cast<uintptr_t>(b)), static_cast<UInt32 *>(c));
    }, reinterpret_cast<void *>(uintptr_t(channel)), reinterpret_cast<void *>(uintptr_t(options)), value);
}

IOReturn AppleD2045PMU::readADCGated(UInt32 channel, UInt32 options, UInt32 *value)
{
    if (channel & 0x10000) {
        UInt8 command = (channel & 0x3f) | 0x80;
        IOReturn result = writeRegisters(0x541, &command, 1);
        if (result) return result;
        IOSleep(1);
        result = readRegisters(0x541, &command, 1);
        if (result) return result;
        if (command & 0x80) {
            command = 0;
            writeRegisters(0x541, &command, 1);
            return kIOReturnTimeout;
        }
        UInt8 data[2];
        result = readRegisters(0x542, data, sizeof(data));
        if (!result) *value = (data[0] & 15) | (UInt32(data[1]) << 4);
        return result;
    }
    while (adcState) commandGate->commandSleep(&adcState);
    UInt8 command = adcMode | (channel & 31);
    UInt8 control;
    UInt64 deadline;
    if (channel == 3 || (options & 1)) {
        adcState = 1;
        readRegisters(0x501, &control, 1);
        control = (control & 1) | 0x40;
        writeRegisters(0x501, &control, 1);
        clock_interval_to_deadline(80, kMillisecondScale, &deadline);
        while (commandGate->commandSleep(&adcState, deadline, THREAD_UNINT) != THREAD_TIMED_OUT) {}
    }
    command |= 0x80;
    adcState = 1;
    writeRegisters(0x500, &command, 1);
    clock_interval_to_deadline(1000, kMillisecondScale, &deadline);
    while (adcState != 2 && commandGate->commandSleep(&adcState, deadline, THREAD_UNINT) != THREAD_TIMED_OUT) {}
    IOReturn result = kIOReturnTimeout;
    if (adcState == 2) {
        UInt8 data[2];
        result = readRegisters(0x502, data, sizeof(data));
        if (!result) {
            if ((data[0] & 0x80) && (channel == 5 || channel == 9)) result = kIOReturnOverrun;
            else *value = (data[0] & 15) | (UInt32(data[1]) << 4);
        }
    }
    readRegisters(0x501, &control, 1); control &= 1;
    writeRegisters(0x501, &control, 1);
    command &= ~0x80;
    writeRegisters(0x500, &command, 1);
    adcState = 0;
    commandGate->commandWakeup(&adcState);
    return result;
}

SInt64 AppleD2045PMU::currentCorrection(SInt32 vbus, SInt32 temperature)
{
    using namespace D2045Calibration;
    unsigned v = 0, t = 0;
    for (int i = 7; i >= 0; --i)
        if (BusVoltages[i] <= vbus && BusVoltages[i + 1] >= vbus) { v = i; break; }
    for (int i = 5; i >= 0; --i)
        if (Temperatures[i] <= temperature && Temperatures[i + 1] >= temperature) { t = i; break; }
    SInt64 width = BusVoltages[v + 1] - BusVoltages[v];
    SInt64 low = ((BusVoltages[v + 1] - vbus) * OnResistance[t * 9 + v] +
                 (vbus - BusVoltages[v]) * OnResistance[t * 9 + v + 1]) / width;
    SInt64 high = ((BusVoltages[v + 1] - vbus) * OnResistance[(t + 1) * 9 + v] +
                  (vbus - BusVoltages[v]) * OnResistance[(t + 1) * 9 + v + 1]) / width;
    return low + (temperature - Temperatures[t]) * (high - low) / (Temperatures[t + 1] - Temperatures[t]);
}

IOReturn AppleD2045PMU::readCurrent(UInt32 channel, SInt32 *value)
{
    UInt32 raw;
    if (channel == 9) {
        IOReturn result = readADC(channel, 0, &raw);
        if (result) return result;
        SInt32 voltage, temperature;
        result = readVoltage(15, &voltage);
        if (result) return result;
        result = readTemperature(20, &temperature);
        if (result) return result;
        UInt64 scaled = (UInt64(raw) << 32) / batteryCalibration[2];
        *value = batteryCalibration[3] + (scaled << 16) / (currentCorrection(voltage, temperature) + 65536);
        return kIOReturnSuccess;
    }
    if ((channel & ~0x20000U) == 1) {
        if (channel & 0x20000) {
            UInt8 byte;
            IOReturn result = readRegisters(0x4e2, &byte, 1);
            if (result) return result;
            if (byte == 0xff) return kIOReturnNotReady;
            raw = 16U * byte;
        } else {
            IOReturn result = readADC(channel, 0, &raw);
            if (result) return result;
        }
        *value = 16U * raw;
        return kIOReturnSuccess;
    }
    if (channel & 0x10000) {
        unsigned index = (((channel + 27) & 1) << 5) | (((channel + 27) >> 1) & 31);
        if (index > 28 || !(0x1fff0001U & (1U << index))) return kIOReturnUnsupported;
        IOReturn result = readADC(channel, 0, &raw);
        if (!result) *value = D2045Calibration::CurrentScale[index] * raw / 1000;
        return result;
    }
    return kIOReturnUnsupported;
}

IOReturn AppleD2045PMU::readVoltage(UInt32 channel, SInt32 *value)
{
    UInt32 raw;
    IOReturn result = readADC(channel, 0, &raw);
    if (result) return result;
    if (channel & 0x10000) {
        unsigned index = (((channel + 28) & 1) << 5) | (((channel + 28) >> 1) & 31);
        if (index > 28) return kIOReturnUnsupported;
        if (0x15fdc001U & (1U << index)) *value = 80U * raw;
        else if (0x0a0200fcU & (1U << index)) *value = 40U * raw;
        else return kIOReturnUnsupported;
        return kIOReturnSuccess;
    }
    unsigned kind = channel >= 11 && channel <= 14 ? 10 : channel;
    switch (kind) {
    case 0: case 4: *value = (40000LL * raw + 163840000) / 1000; break;
    case 2: case 3: case 7: case 10: *value = 40U * raw; break;
    case 6: *value = (80000LL * raw + 2621440) / 1000; break;
    case 15: *value = 88U * raw; break;
    default: return kIOReturnUnsupported;
    }
    return kIOReturnSuccess;
}

IOReturn AppleD2045PMU::readTemperature(UInt32 channel, SInt32 *value)
{
    if (channel == 2 || (channel >= 10 && channel <= 14)) {
        SInt32 voltage;
        IOReturn result = readVoltage(channel, &voltage);
        if (result) return result;
        UInt32 resistance = (20000LL * voltage) >> 16;
        const auto *lut = D2045Calibration::Thermistor;
        unsigned i = 0;
        for (;;) {
            if (lut[i + 1].resistance < resistance || !lut[i + 2].resistance) break;
            ++i;
        }
        const auto &a = lut[i], &b = lut[i + 1];
        *value = (SInt64(a.degrees - b.degrees) * 65536 * (resistance - b.resistance)) /
                 (a.resistance - b.resistance) + b.degrees * 65536;
        return kIOReturnSuccess;
    }
    UInt32 raw;
    if (channel == 8) {
        IOReturn result = readADC(channel, 0, &raw);
        if (!result) {
            SInt32 offset = (temperatureOffset & 0xfff0) ? temperatureOffset : 1061;
            *value = (SInt64(offset - SInt32(raw)) * 2097152 + 170393600) / 100;
        }
        return result;
    }
    if (channel >= 18 && channel <= 25) {
        IOReturn result = readADC(channel, 0, &raw);
        if (!result) *value = (65536000000LL - 113770496LL * (SInt64(raw) - 16 * buckCalibration[channel - 18])) / 10000;
        return result;
    }
    return kIOReturnUnsupported;
}

IOReturn AppleD2045PMU::accumulatedGated(UInt8 channel, UInt64 *value)
{
    if (channel > 1) return kIOReturnBadArgument;
    UInt8 data[11];
    IOReturn result = readRegisters(0x50e, data, sizeof(data));
    if (result) return result;
    UInt32 current = data[0] | UInt32(data[1]) << 8 | UInt32(data[2]) << 16;
    UInt32 voltage = data[3] | UInt32(data[4]) << 8 | UInt32(data[5]) << 16;
    UInt32 samples = data[9] | UInt32(data[10] & 2) << 8;
    SInt32 vbus, temperature;
    result = readVoltage(15, &vbus);
    if (result) return result;
    result = readTemperature(20, &temperature);
    if (result) return result;
    UInt64 scaled = ((UInt64(current) << 32) / currentCalibration[2]) << 16;
    accumulators[0] += (scaled / (currentCorrection(vbus, temperature) + 65536) + currentCalibration[3] * samples) / 100;
    accumulators[1] += UInt64(voltage) * 2750 / 3125;
    *value = accumulators[channel];
    result = readRegisters(0x501, data, 1);
    if (result) return result;
    data[0] |= 1;
    return writeRegisters(0x501, data, 1);
}

IOReturn AppleD2045PMU::setIICPolled(bool enabled)
{
    if (enabled) {
        IOLockLock(registerLock);
        registerThread = IOThreadSelf();
        return n51_pmu_iic_polled(iic, 1);
    }
    IOReturn result = n51_pmu_iic_polled(iic, 0);
    registerThread = nullptr;
    IOLockUnlock(registerLock);
    return result;
}

OSObject *AppleD2045PMU::copyDebugProperty(const char *key)
{
    if (!strcmp(key, "AppleRegisterDump")) {
        UInt8 registers[128];
        return readRegisters(0, registers, sizeof(registers)) ? nullptr : OSData::withBytes(registers, sizeof(registers));
    }
    if (!strcmp(key, "AppleEFIDump")) {
        UInt8 registers[8];
        return readRegisters(0x8040, registers, sizeof(registers)) ? nullptr : OSData::withBytes(registers, sizeof(registers));
    }
    return AppleDialogPMU::copyDebugProperty(key);
}
