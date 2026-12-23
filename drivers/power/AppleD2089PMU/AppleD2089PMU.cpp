/* Apple Inc. AppleDialogPMU-884.260.9 / iPad4,7 16H88.
 * The selected native AppleDialogPMU retains I2C transport and gating.
 */
#include "AppleD2089PMU.h"
#include "Tables.h"
#include "NativeD2089Extras.h"
#include <IOKit/IOPlatformExpert.h>
#include <IOKit/IODeviceTreeSupport.h>
#include <IOKit/pwr_mgt/RootDomain.h>
#include <libkern/OSByteOrder.h>
#include <libkern/c++/OSNumber.h>
#include <libkern/c++/OSString.h>
#include <libkern/c++/OSArray.h>
#include <libkern/crypto/sha1.h>
#include <kern/clock.h>
#include <pexpert/pexpert.h>

OSDefineMetaClassAndStructors(AppleD2089PMU, AppleDialogPMU)

const UInt8 *AppleD2089PMU::getConfig(IOService *) { return D2089::Config; }

bool AppleD2089PMU::start(IOService *provider)
{
    if (!AppleDialogPMU::start(provider)) return false;
    readRegisters(0, &chipID, 4);
    controllerName = OSDynamicCast(OSSymbol, getProvider()->getProperty("InterruptControllerName"));
    if (!controllerName) return false;
    setProperty("InterruptControllerName", controllerName);
    interruptSource = IOInterruptEventSource::interruptEventSource(this, interruptAction, getProvider(), 0);
    if (!interruptSource) return false;
    getWorkLoop()->addEventSource(interruptSource);
    vectors = static_cast<IOInterruptVector *>(IOMalloc(sizeof(IOInterruptVector) * 112));
    if (!vectors) return false;
    bzero(vectors, sizeof(IOInterruptVector) * 112);
    for (UInt32 i = 0; i != 112; ++i) {
        vectors[i].interruptLock = IOLockAlloc();
        if (!vectors[i].interruptLock) {
            for (UInt32 j = 0; j != 112; ++j)
                if (vectors[j].interruptLock) IOLockFree(vectors[j].interruptLock);
            IOFree(vectors, sizeof(IOInterruptVector) * 112);
            return false;
        }
    }
    maskLock = IOSimpleLockAlloc();
    propertiesLock = IOLockAlloc();
    powerLock = IOLockAlloc();
    char functionParent[33];
    auto *handle = static_cast<OSData *>(provider->getProperty(gIODTPHandleKey));
    snprintf(functionParent, sizeof(functionParent), "IOFunctionParent%08X",
             OSReadLittleInt32(handle->getBytesNoCopy(), 0));
    auto *empty = OSData::withBytes(nullptr, 0);
    setProperty(functionParent, empty);
    empty->release();
    memset(masks, 0xff, sizeof(masks));
    masks[11] &= ~0x10;
    writeRegisters(0x70, masks, sizeof(masks));
    registerChargerEvent(0xb02, this, adcComplete);
    auto &adc = vectors[89];
    adc.interruptDisabledSoft = adc.interruptDisabledHard = false;
    enableVector(89, &adc);
    directBoost = false;
    UInt8 value;
    if (provider->getProperty("lcm-boost-direct-control")) {
        readRegisters(0x84, &value, 1);
        directBoost = (value & 3) != 0;
    }
    UInt16 calibration = 0;
    readRegisters(0x4ab, &calibration, 1);
    readRegisters(0x4ac, reinterpret_cast<UInt8 *>(&calibration) + 1, 1);
    temperatureOffset = (UInt8(calibration) << 4) | ((calibration >> 8) & 15);
    readRegisters(0x4a0, buckCalibration, sizeof(buckCalibration));
    if (auto *data = OSDynamicCast(OSData, provider->getProperty("ibat-sense-mohm")))
        senseResistance = OSReadLittleInt32(data->getBytesNoCopy(), 0);
    if (!PE_parse_boot_argn("upo-shutdown-delay", &upoDelay, sizeof(upoDelay))) {
        auto *data = OSDynamicCast(OSData, provider->getProperty("upo-shutdown-delay"));
        upoDelay = data ? SInt32(OSReadLittleInt32(data->getBytesNoCopy(), 0)) : -1;
    }
    const char *keys[] = {"gpio-activate-defaults", "gpio-suspend-defaults", "gpio-quiesce-defaults"};
    for (unsigned i = 0; i != 3; ++i)
        if (auto *data = OSDynamicCast(OSData, provider->getProperty(keys[i])))
            gpioDefaults[i] = static_cast<const UInt8 *>(data->getBytesNoCopy());
    if (auto *data = OSDynamicCast(OSData, provider->getProperty("gpio-pin-config"))) {
        gpioPinConfig = static_cast<const UInt8 *>(data->getBytesNoCopy());
        if (data->getLength() != 68) panic("AppleD2089PMU::start: gpio-pin-config is sized incorrectly!");
    }
    applyGPIODefaults(gpioDefaults[0]);
    readRegisters(0x444, &value, 1); value |= 15; writeRegisters(0x444, &value, 1);
    readRegisters(0x11, &value, 1); value |= 1; writeRegisters(0x11, &value, 1);
    dwiControl = false;
    if (auto *data = OSDynamicCast(OSData, provider->getProperty("dwi-buck-control")))
        dwiRegister = OSReadLittleInt32(data->getBytesNoCopy(), 0);
    wledEnables = 1;
    if (auto *data = OSDynamicCast(OSData, provider->getProperty("wled-enables")))
        wledEnables = OSReadLittleInt32(data->getBytesNoCopy(), 0);
    readRegisters(0x605, &value, 1); value = (value & 0xf2) | 4; writeRegisters(0x605, &value, 1);
    readRegisters(0x605, &value, 1); value |= 2; writeRegisters(0x605, &value, 1);
    backlightAutomatic = true;
    UInt32 option;
    if (PE_parse_boot_argn("pmu-chargetrap", &option, sizeof(option))) chargeTrap = option != 0;
    else {
        auto *chosen = IORegistryEntry::fromPath("/chosen", gIODTPlane);
        auto *data = chosen ? OSDynamicCast(OSData, chosen->getProperty("software-behavior")) : nullptr;
        chargeTrap = data && (OSReadLittleInt32(data->getBytesNoCopy(), 0) & 0x40);
        if (chosen) chosen->release();
    }
    interruptSource->enable();
    PMinit();
    provider->joinPMtree(this);
    static IOPMPowerState states[] = {
        {1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
        {1, kIOPMDeviceUsable, kIOPMPowerOn, kIOPMPowerOn, 0, 0, 0, 0, 0, 0, 0, 0}
    };
    registerPowerDriver(this, states, 2);
    IOLockLock(propertiesLock);
    value = 0x30;
    writeRegisters(0x4001, &value, 1);
    publishBootState(true);
    IOLockUnlock(propertiesLock);
    publishResource("IOPMU", this);
    // 19H422 watchdogd matches IOService with IOPMUPrimary = CFNumber(1).
    // The native D2207 subclass sets it; AppleDialogPMU does not.
    setProperty("IOPMUPrimary", 1ULL, 32);
    getPlatform()->registerInterruptController(const_cast<OSSymbol *>(controllerName), this);
    registerService();
    suspendHelper = n51_pmu_function_with_provider(getProvider(), "function-suspend_helper");
    externalShutdown = n51_pmu_function_with_provider(getProvider(), "function-external_shutdown");
    panicReset = n51_pmu_function_with_provider(getProvider(), "function-panic_reset");
    vbusDetect = n51_pmu_function_with_provider(getProvider(), "function-get_vbus_detect");
    for (UInt32 i = 0; i != 63; ++i) publishSensor(i);
    publishSensor(0x20001);
    for (UInt32 i = 0; i != 127; ++i) publishSensor(i | 0x10000);
    return finishStart(provider);
}

void AppleD2089PMU::free()
{
    if (interruptSource) { interruptSource->release(); interruptSource = nullptr; }
    AppleDialogPMU::free();
}

IOReturn AppleD2089PMU::readEvents(UInt8 *output)
{
    UInt8 events[14];
    return readRegisters(0x50, output ? output : events, sizeof(events));
}

void AppleD2089PMU::interruptAction(OSObject *owner, IOInterruptEventSource *, int)
{
    auto *self = static_cast<AppleD2089PMU *>(owner);
    UInt8 events[14];
    self->readEvents(events);
    if (self->wakeEvents) {
        for (unsigned i = 0; i != 14; ++i) events[i] |= self->savedEvents[i];
        self->wakeEvents = false;
    }
    for (unsigned i = 0; i != 14; ++i) {
        UInt32 pending = events[i];
        while (pending) {
            UInt32 bit = 31 - __builtin_clz(pending);
            pending &= ~(1U << bit);
            UInt32 index = i * 8 + bit;
            auto &vector = self->vectors[index];
            if (vector.interruptDisabledSoft) vector.interruptDisabledHard = true;
            else {
                if (!vector.interruptRegistered) continue;
                vector.handler(vector.target, vector.refCon, vector.nub, vector.source);
                if (!vector.interruptDisabledSoft) continue;
                vector.interruptDisabledHard = true;
            }
            self->disableVectorHard(index, &vector);
        }
    }
}

void AppleD2089PMU::adcComplete(void *owner, void *, void *, int)
{
    auto *self = static_cast<AppleD2089PMU *>(owner);
    if (self->adcState == 1) {
        self->adcState = 2;
        self->commandGate->commandWakeup(&self->adcState, false);
    }
}

void AppleD2089PMU::disableVectorHard(IOInterruptVectorNumber vector, IOInterruptVector *)
{
    unsigned bank = UInt8(vector / 8), bit = UInt32(vector) & 7;
    bool state = IOSimpleLockLockDisableInterrupt(maskLock);
    masks[bank] |= 1U << bit;
    IOSimpleLockUnlockEnableInterrupt(maskLock, state);
    writeRegisters(0x70 + bank, masks + bank, 1);
}

void AppleD2089PMU::enableVector(IOInterruptVectorNumber vector, IOInterruptVector *)
{
    unsigned bank = UInt8(vector / 8), bit = UInt32(vector) & 7;
    bool state = IOSimpleLockLockDisableInterrupt(maskLock);
    masks[bank] &= ~(1U << bit);
    IOSimpleLockUnlockEnableInterrupt(maskLock, state);
    writeRegisters(0x70 + bank, masks + bank, 1);
}

int AppleD2089PMU::getVectorType(IOInterruptVectorNumber vector, IOInterruptVector *)
{
    SInt32 bank = SInt32(vector) / 8, bit = SInt32(vector) % 8;
    UInt8 gpio = bank == 3 ? UInt8(bit + 1) : bank == 4 ? UInt8(bit + 9) : bank == 5 && !bit ? 17 : 0;
    if (!gpio) return kIOInterruptTypeEdge;
    UInt8 config;
    readRegisters(gpioAddress(gpio - 1), &config, 1);
    return (config & 0xe0) == 0x60 || (config & 0xe0) == 0x80 ? kIOInterruptTypeLevel : kIOInterruptTypeEdge;
}

UInt16 AppleD2089PMU::gpioAddress(UInt32 index) { return index <= 16 ? UInt16(index | 0x400) : 0xffff; }

IOReturn AppleD2089PMU::readGPIOConfig(UInt32 index, UInt8 *output, UInt32 count)
{
    UInt16 address = gpioAddress(UInt8(index));
    if (address == 0xffff) return kIOReturnBadArgument;
    if (count == 1) return readRegisters(address, output, 1);
    if (!index && count == 17) {
        UInt8 config[17];
        IOReturn result = readRegisters(address, config, sizeof(config));
        if (!result) memcpy(output, config, sizeof(config));
        return result;
    }
    return kIOReturnBadArgument;
}

IOReturn AppleD2089PMU::applyGPIODefaults(const UInt8 *defaults)
{
    if (!defaults) return kIOReturnSuccess;
    UInt8 status[13], config[17];
    readRegisters(0x60, status, sizeof(status));
    IOReturn result = readGPIOConfig(0, config, sizeof(config));
    if (result) return result;
    for (unsigned i = 0; i != 17; ++i)
        config[i] = (config[i] & ~defaults[2 * i]) | (defaults[2 * i + 1] & defaults[2 * i]);
    UInt16 address = gpioAddress(0);
    return address == 0xffff ? kIOReturnBadArgument : writeRegisters(address, config, sizeof(config));
}

IOReturn AppleD2089PMU::configureGPIO(UInt32 index, UInt32 mode)
{
    UInt16 address = gpioAddress(UInt8(index));
    if (address == 0xffff) return kIOReturnBadArgument;
    IOLockLock(powerLock);
    UInt8 config;
    IOReturn result = readRegisters(address, &config, 1);
    if (!result && (config >= 0x60 ? 1U : 2U) != mode) {
        config = (config & 0x1f) | (mode == 2 ? 0 : 0x60);
        if (gpioPinConfig) {
            unsigned offset = 4 * index + (mode == 2 ? 2 : 0);
            config = (config & ~gpioPinConfig[offset]) | gpioPinConfig[offset + 1];
        }
        result = writeRegisters(address, &config, 1);
    }
    IOLockUnlock(powerLock);
    return result;
}

IOReturn AppleD2089PMU::setGPIOFunction(UInt32 index, UInt32 function, bool polarity)
{
    UInt16 address = gpioAddress(UInt8(index));
    if (address == 0xffff) return kIOReturnBadArgument;
    IOLockLock(powerLock);
    UInt8 config;
    IOReturn result = readRegisters(address, &config, 1);
    if (!result) {
        if (gpioPinConfig) config = (config & ~gpioPinConfig[4 * index + 2]) | gpioPinConfig[4 * index + 3];
        config &= 0x1d;
        switch (function) {
        case 0: break;
        case 1: config |= 2; break;
        case 2: config |= 0x40; break;
        default:
            IOLog("AppleD2089PMU::_setGPIOFunction: unsupported function, %d\n", function);
            return kIOReturnBadArgument;
        }
        if (!polarity) {
            if (config >= 0x60) IOLog("AppleD2089PMU::_setGPIOFunction: tried to set polarity on input, not supported\n");
            else config ^= 2;
        }
        result = writeRegisters(address, &config, 1);
    }
    IOLockUnlock(powerLock);
    return result;
}

IOReturn AppleD2089PMU::readGPIO(UInt32 index, bool *output, bool configure)
{
    if (configure) {
        IOReturn result = configureGPIO(SInt16(index), 1);
        if (result) return result;
    } else if (gpioAddress(UInt8(index)) == 0xffff) return kIOReturnBadArgument;
    UInt8 value;
    UInt16 pin = UInt16(index);
    UInt32 bank = UInt8((((32 * pin) & 0xff00) + 768) >> 8);
    IOReturn result = readRegisters(0x60 + bank, &value, 1);
    *output = (value & (1U << (pin & 7))) != 0;
    return result;
}

IOReturn AppleD2089PMU::setLDO(UInt32 index, UInt32 voltage, UInt32 options, bool enabled)
{
    if (index > 21) return kIOReturnBadArgument;
    const UInt8 *entry = D2089::LDO + 12 * index;
    UInt32 base = OSReadLittleInt16(entry, 0);
    bool programVoltage = voltage && ((0xf7ffU >> index) & 1);
    if (programVoltage && (voltage < base || voltage > base + entry[2] * entry[3])) return kIOReturnBadArgument;
    IOLockLock(powerLock);
    IOReturn result;
    UInt8 value;
    if ((index | 4) == 5 && (options & 1)) {
        result = readRegisters(0x388, &value, 1);
        if (result) goto out;
        value = enabled ? value | entry[5] : value & ~entry[5];
        result = writeRegisters(0x388, &value, 1);
        if (result) goto out;
    }
    if (programVoltage) {
        UInt16 address = OSReadLittleInt16(entry, 6);
        result = readRegisters(address, &value, 1);
        if (result) goto out;
        value = (value & ~entry[4]) | (entry[4] & (SInt32(voltage - base) / entry[2]));
        result = writeRegisters(address, &value, 1);
        if (result || (options & 1)) goto out;
    } else if (options & 1) { result = kIOReturnSuccess; goto out; }
    {
        UInt16 address = OSReadLittleInt16(entry, 8);
        result = readRegisters(address, &value, 1);
        if (result) goto out;
        value = (value & ~entry[10]) | (enabled ? entry[10] : 0);
        if (index - 13 <= 2) {
            if ((0x30181U >> index) & 1) directBoost = enabled;
            value = (value & 0x1c) || directBoost ? value | 3 : value & 0xfc;
        }
        result = writeRegisters(address, &value, 1);
    }
out:
    IOLockUnlock(powerLock);
    return result;
}

IOReturn AppleD2089PMU::getIDAC(UInt32 *output)
{
    UInt8 value;
    IOReturn result = readRegisters(0x600, &value, 1);
    if (!result) {
        *output = 8 * value;
        result = readRegisters(0x601, &value, 1);
        *output |= value & 7;
    }
    return result;
}

IOReturn AppleD2089PMU::setIDAC(UInt32 value)
{
    UInt8 code = value >> 3;
    IOLog(" %s: idac %x MSB iset %x\n", "_setIDAC", value, code);
    IOReturn result = writeRegisters(0x600, &code, 1);
    if (result) return result;
    code = value & 7;
    return writeRegisters(0x601, &code, 1);
}

IOReturn AppleD2089PMU::backlightEnable(UInt32 *input, UInt32 *output)
{
    UInt8 value;
    if (input) { value = *input ? wledEnables : 0; return writeRegisters(0x604, &value, 1); }
    if (!output) return kIOReturnError;
    IOReturn result = readRegisters(0x604, &value, 1);
    *output = value & 1;
    return result;
}

void AppleD2089PMU::disableAutomaticBacklight()
{
    UInt8 value;
    readRegisters(0x605, &value, 1); value &= ~2; writeRegisters(0x605, &value, 1);
    backlightAutomatic = false;
}

UInt64 AppleD2089PMU::readRTCTicks()
{
    UInt8 counter[6];
    if (readRegisters(0x5c6, counter, sizeof(counter))) return 0;
    UInt64 value = counter[0] >> 1;
    for (unsigned i = 1; i != 6; ++i) value |= UInt64(counter[i]) << (8 * i - 1);
    return value;
}

IOReturn AppleD2089PMU::programRTCAlarm(UInt32 seconds)
{
    UInt8 control = 1;
    if (seconds) { control = 0x41; writeRegisters(0x5c0, &seconds, sizeof(seconds)); }
    return writeRegisters(0x5c4, &control, 1);
}

UInt64 AppleD2089PMU::rtcTransferDuration(UInt32 count)
{
    UInt32 info[4];
    UInt64 duration = 0;
    if (!d2089_iic_bus_info(iic, info))
        clock_interval_to_absolutetime_interval(info[1] * (9 * count + 1), 1, &duration);
    return duration;
}

IOReturn AppleD2089PMU::setIICPolled(bool polled)
{
    if (polled) {
        IOLockLock(registerLock);
        registerThread = IOThreadSelf();
        return n51_pmu_iic_polled(iic, 1);
    }
    IOReturn result = n51_pmu_iic_polled(iic, 0);
    registerThread = nullptr;
    IOLockUnlock(registerLock);
    return result;
}

IOReturn AppleD2089PMU::setPowerStateGated(unsigned long state)
{
    if (adcSleeping != !state) {
        adcSleeping = !state;
        if (state) {
            adcState = 0;
            sleepType = 0;
            commandGate->commandWakeup(&adcState, false);
        } else {
            while (adcState) commandGate->commandSleep(&adcState, THREAD_UNINT);
            adcState = 3;
            auto *number = OSDynamicCast(OSNumber, getPMRootDomain()->getProperty("IOPMSystemSleepType"));
            sleepType = number ? number->unsigned32BitValue() : 2;
        }
    }
    return kIOReturnSuccess;
}

IOReturn AppleD2089PMU::accumulatedGated(UInt8, UInt64 *) { return kIOReturnUnsupported; }
