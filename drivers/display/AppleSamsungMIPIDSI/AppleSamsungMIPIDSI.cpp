/* Reconstructed hardware behavior: Apple Inc., AppleSamsungIP-128.200.2.
 * Native provider bindings are generated from the selected iOS 13 kernelcache.
 */
#include "AppleSamsungMIPIDSI.h"
#include <AppleDisplay/Functions.h>
#include <IOKit/IOLib.h>
#include <kern/clock.h>
#include <pexpert/pexpert.h>

OSDefineMetaClassAndStructors(AppleSamsungMIPIDSIController, AppleARMMIPIDSIController)

struct SamsungBus {
    AppleSamsungMIPIDSIController &owner;
    UInt32 read(UInt32 offset) { return owner.registers[offset / 4]; }
    void write(UInt32 offset, UInt32 value) { owner.registers[offset / 4] = value; OSSynchronizeIO(); }
    void delayUS(unsigned value) { IODelay(value); }
    void sleepMS(unsigned value) { IOSleep(value); }
    void relax() { __asm__ volatile("yield" ::: "memory"); }
    UInt64 timeUS() {
        uint64_t time, ns; clock_get_uptime(&time); absolutetime_to_nanoseconds(time, &ns);
        return ns / 1000;
    }
    IOReturn gates(bool enabled) { return owner.acquireGates(enabled); }
    IOReturn adaptive(bool enabled) { return owner.setAdaptive(enabled); }
    void synchronizePower(bool enabled) { owner.powered = enabled; }
};

class SamsungDSIFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(SamsungDSIFunction)
    AppleSamsungMIPIDSIController *controller = nullptr;
    UInt32 operation = 0;
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!N51Display::functionType(data, operation) ||
            !AppleARMFunction::initFunction(provider, data, name)) return false;
        controller = OSDynamicCast(AppleSamsungMIPIDSIController, provider);
        return controller != nullptr;
    }
    IOReturn callFunction(void *value, void *, void *) override {
        if (!controller) return kIOReturnNotReady;
        switch (operation) {
            case 0x6d697052: return controller->resetHighSpeedClock();
            case 0x6d697048: return controller->setDSIHighSpeed(value != nullptr);
            case 0x6d697055: return controller->canUseAutomaticULPS();
            default: return kIOReturnUnsupported;
        }
    }
};
OSDefineMetaClassAndStructors(SamsungDSIFunction, AppleARMFunction)

bool AppleSamsungMIPIDSIController::start(IOService *provider)
{
    if (!AppleARMMIPIDSIController::start(provider)) return false;
    device = provider;
    UInt32 lanes = 0, revision = 0, automatic = 0, active = 0;
    if (!provider->metaCast("AppleARMIODevice") || !N51Display::word(provider, "#lanes", lanes)) goto failed;
    N51Display::word(provider, "mipi-version", revision);
    N51Display::word(provider, "supports-auto-ulps", automatic);
    N51Display::word(provider, "mipi-has-active-clock", active);
    activeClock = active != 0;
    if (!hardware.configure(lanes, revision, automatic != 0)) goto failed;
    apiLock = IOLockAlloc(); loop = IOWorkLoop::workLoop();
    if (!apiLock || !loop) goto failed;
    registerMap = provider->mapDeviceMemoryWithIndex(0);
    if (!registerMap || registerMap->getLength() < 0x80) goto failed;
    registers = reinterpret_cast<volatile UInt32 *>(registerMap->getVirtualAddress());
    N51Display::word(provider, "sac-version", adaptiveVersion);
    if (adaptiveVersion) {
        adaptiveMap = provider->mapDeviceMemoryWithIndex(1);
        if (!adaptiveMap || adaptiveMap->getLength() < 0x1b004 || adaptiveVersion != 4) goto failed;
        adaptiveRegisters = reinterpret_cast<volatile UInt32 *>(adaptiveMap->getVirtualAddress());
    }
    if (acquireGates(true) != kIOReturnSuccess) goto failed;
    {
        SamsungBus bus{*this}; hardware.snapshot(bus); powered = hardware.powered;
    }
    if (!powered && acquireGates(false) != kIOReturnSuccess) goto failed;
    if (!initializeAdaptive()) goto failed;
    if (!N51Display::publishFunctions(provider, this)) goto failed;
    enumerateNubs(provider);
    registerService();
    IOLog("AppleSamsungMIPIDSI: native iOS 13 ABI, %u lanes, SAC v%u\n", lanes, adaptiveVersion);
    return true;
failed:
    releaseResources();
    AppleARMMIPIDSIController::stop(provider);
    return false;
}

IOReturn AppleSamsungMIPIDSIController::acquireGates(bool enabled)
{
    if (enabled) {
        if (!clockHeld) {
            IOReturn result = n51_display_clock_gate(device, 1, 0);
            if (result) return result;
            clockHeld = true;
        }
        if (!powerHeld) {
            IOReturn result = n51_display_power_gate(device, 1, nullptr, 0);
            if (result) {
                n51_display_clock_gate(device, 0, 0); clockHeld = false;
                return result;
            }
            powerHeld = true;
        }
    } else {
        if (powerHeld) {
            IOReturn result = n51_display_power_gate(device, 0, nullptr, 0);
            if (result) return result;
            powerHeld = false;
        }
        if (clockHeld) {
            IOReturn result = n51_display_clock_gate(device, 0, 0);
            if (result) return result;
            clockHeld = false;
        }
    }
    return kIOReturnSuccess;
}

bool AppleSamsungMIPIDSIController::initializeAdaptive()
{
    unsigned enable = 1;
    PE_parse_boot_argn("mipi-sac", &enable, sizeof(enable));
    if (!enable || !adaptiveVersion) { adaptiveVersion = 0; return true; }
    OSData *ranges = OSDynamicCast(OSData, device->getProperty("sac-range"));
    if (!ranges || !ranges->getLength() || ranges->getLength() % sizeof(N51DSI::FrequencyRange)) return false;
    frequencies = static_cast<N51DSI::Frequency *>(IOMalloc(1024 * sizeof(*frequencies)));
    if (!frequencies) return false;
    size_t count = 0;
    if (!N51DSI::generateFrequencies(n51_display_clock_frequency(device, "nclk"),
        static_cast<const N51DSI::FrequencyRange *>(ranges->getBytesNoCopy()),
        ranges->getLength() / sizeof(N51DSI::FrequencyRange), frequencies, 1024, count)) return false;
    frequencyCount = UInt32(count);
    frequencyHz = static_cast<UInt64 *>(IOMalloc(count * sizeof(*frequencyHz)));
    noiseHz = static_cast<UInt32 *>(IOMalloc(count * sizeof(*noiseHz)));
    if (!frequencyHz || !noiseHz) return false;
    for (unsigned i = 0; i < count; ++i) { frequencyHz[i] = frequencies[i].hz >> 3; noiseHz[i] = frequencies[i].noise; }
    adaptiveTimer = IOTimerEventSource::timerEventSource(this, frequencyChanged);
    if (!adaptiveTimer || loop->addEventSource(adaptiveTimer)) return false;
    aggressor = n51_display_sac_aggressor(device, "function-saca", this, frequencyRequested,
                                         frequencyCount, frequencyHz, noiseHz);
    if (!aggressor) return false;
    setProperty("AppleARMSlowAdaptiveClockingFrequencyList", frequencyHz, count * sizeof(*frequencyHz));
    setProperty("AppleARMSlowAdaptiveClockingNoiseWidthList", noiseHz, count * sizeof(*noiseHz));
    // The SAC register window follows the DSI power domain. An iBoot-disabled
    // controller must not touch it until power() has acquired the domain.
    return !powered || setAdaptive(true) == kIOReturnSuccess;
}

IOReturn AppleSamsungMIPIDSIController::setAdaptive(bool enabled)
{
    if (!adaptiveVersion) return kIOReturnSuccess;
    if (!enabled) {
        adaptiveRegisters[0x1b000 / 4] = 0; OSSynchronizeIO();
        setProperty("AppleARMSlowAdaptiveClockingFrequencyValid", UInt64(0), 32);
        return kIOReturnSuccess;
    }
    adaptiveRegisters[0x1b000 / 4] |= 0x10000001; OSSynchronizeIO();
    SamsungBus bus{*this}; UInt64 start = bus.timeUS();
    while (adaptiveRegisters[0] & 0x100) {
        if (bus.timeUS() - start >= 5000000) return kIOReturnTimeout;
        bus.relax();
    }
    adaptiveRegisters[1] = (adaptiveRegisters[1] & 65535) | 851;
    adaptiveRegisters[0] = (adaptiveRegisters[0] & 0xdfe00e00) | frequencies[frequencyIndex].pll | 0x20000000;
    OSSynchronizeIO();
    setProperty("AppleARMSlowAdaptiveClockingFrequencyValid", UInt64(1), 32);
    return kIOReturnSuccess;
}

void AppleSamsungMIPIDSIController::frequencyRequested(OSObject *target, UInt32 index)
{
    auto *self = static_cast<AppleSamsungMIPIDSIController *>(target);
    __atomic_store_n(&self->desiredFrequency, index, __ATOMIC_RELEASE);
    if (self->adaptiveTimer) self->adaptiveTimer->setTimeoutMS(1);
}

void AppleSamsungMIPIDSIController::frequencyChanged(OSObject *target, IOTimerEventSource *)
{
    auto *self = static_cast<AppleSamsungMIPIDSIController *>(target);
    IOLockLock(self->apiLock);
    const UInt32 desired = __atomic_load_n(&self->desiredFrequency, __ATOMIC_ACQUIRE);
    if (!self->stopping && self->powered && desired < self->frequencyCount && desired != self->frequencyIndex) {
        unsigned i;
        for (i = 0; i < 17 && !(self->adaptiveRegisters[0] & 0x100); ++i) IOSleep(1);
        if (i < 17) {
            self->adaptiveRegisters[0] = (self->adaptiveRegisters[0] & 0xdfe00e00) |
                self->frequencies[desired].pll | 0x20000000;
            OSSynchronizeIO(); self->frequencyIndex = desired;
            self->setProperty("AppleARMSlowAdaptiveClockingFrequency", self->frequencyHz[desired], 64);
            self->setProperty("AppleARMSlowAdaptiveClockingFrequencyIndex", UInt64(desired), 32);
        } else self->adaptiveTimer->setTimeoutMS(1);
    }
    IOLockUnlock(self->apiLock);
}

IOReturn AppleSamsungMIPIDSIController::enterAPI()
{
    if (!apiLock) return kIOReturnNotReady;
    IOLockLock(apiLock);
    if (stopping || !registers) { IOLockUnlock(apiLock); return kIOReturnNotReady; }
    if (activeClock) {
        UInt32 index = 0;
        IOReturn result = n51_display_clock_gate(device, 1, 1);
        if (result) { IOLockUnlock(apiLock); return result; }
        result = n51_display_power_gate(device, 1, &index, 1);
        if (result) { n51_display_clock_gate(device, 0, 1); IOLockUnlock(apiLock); return result; }
    }
    ++apiUsers;
    return kIOReturnSuccess;
}
void AppleSamsungMIPIDSIController::leaveAPI()
{
    --apiUsers;
    if (activeClock) {
        UInt32 index = 0;
        n51_display_power_gate(device, 0, &index, 1);
        n51_display_clock_gate(device, 0, 1);
    }
    IOLockUnlock(apiLock);
}

#define DSI_OPERATION(expression) \
    IOReturn result = enterAPI(); if (result) return result; \
    SamsungBus bus{*this}; result = (expression); leaveAPI(); return result
IOReturn AppleSamsungMIPIDSIController::setDSIPower(bool enable) {
    IOReturn result = enterAPI(); if (result) return result;
    SamsungBus bus{*this}; result = hardware.power(bus, enable);
    if (!result) { powered = enable; if (enable && adaptiveTimer) adaptiveTimer->setTimeoutMS(1); }
    leaveAPI(); return result;
}
IOReturn AppleSamsungMIPIDSIController::setDSIHighSpeed(bool enable) { DSI_OPERATION(hardware.highSpeed(bus, enable)); }
IOReturn AppleSamsungMIPIDSIController::setDSIVideo(bool enable) { DSI_OPERATION(hardware.video(bus, enable)); }
IOReturn AppleSamsungMIPIDSIController::writeDSIShort(UInt8 t, UInt8 a, UInt8 b) { DSI_OPERATION(hardware.shortWrite(bus,t,a,b)); }
IOReturn AppleSamsungMIPIDSIController::writeDSILong(UInt8 t, const UInt8 *p, UInt64 n) { DSI_OPERATION(hardware.longWrite(bus,t,p,n)); }
IOReturn AppleSamsungMIPIDSIController::readDSIShort(UInt8 t, UInt8 *p) { DSI_OPERATION(hardware.shortRead(bus,t,p)); }
IOReturn AppleSamsungMIPIDSIController::readDSILong(UInt8 t, UInt8 *p, UInt64 *n) { DSI_OPERATION(hardware.longRead(bus,t,p,n)); }
#undef DSI_OPERATION

IOReturn AppleSamsungMIPIDSIController::resetHighSpeedClock()
{
    if (!apiLock || !IOLockTryLock(apiLock)) return kIOReturnNotReady;
    IOReturn result = kIOReturnNotReady;
    if (!apiUsers && powered && !stopping && registers[2] & 0x80000000) {
        UInt32 value = registers[2]; registers[2] = value & 0x7fffffff;
        OSSynchronizeIO(); IODelay(1); registers[2] = value; OSSynchronizeIO(); result = kIOReturnSuccess;
    }
    IOLockUnlock(apiLock); return result;
}
IOReturn AppleSamsungMIPIDSIController::canUseAutomaticULPS()
{
    if (!apiLock || !IOLockTryLock(apiLock)) return kIOReturnNotReady;
    const IOReturn result = !apiUsers && powered && !stopping && hardware.autoULPS ? kIOReturnSuccess : kIOReturnNotReady;
    IOLockUnlock(apiLock); return result;
}
IOReturn AppleSamsungMIPIDSIController::callPlatformFunction(const OSSymbol *name, bool wait,
    void *a, void *b, void *c, void *d)
{
    if (name && name->isEqualTo("newAppleARMFunction")) {
        OSData *data = OSDynamicCast(OSData, static_cast<OSObject *>(c)); UInt32 type;
        if (!d || !N51Display::functionType(data, type)) return kIOReturnBadArgument;
        OSObject *function = nullptr;
        if (type == 0x53414343) function = OSMetaClass::allocClassWithName("AppleARMFunctionSlowAdaptiveClocking");
        else if (type == 0x6d697052 || type == 0x6d697048 || type == 0x6d697055) function = new SamsungDSIFunction;
        else return AppleARMMIPIDSIController::callPlatformFunction(name, wait, a,b,c,d);
        *static_cast<OSObject **>(d) = function;
        return function ? kIOReturnSuccess : kIOReturnNoMemory;
    }
    if (name && name->isEqualTo("callAppleARMFunction")) return kIOReturnNotReady;
    return AppleARMMIPIDSIController::callPlatformFunction(name, wait, a,b,c,d);
}

void AppleSamsungMIPIDSIController::releaseResources()
{
    if (apiLock) IOLockLock(apiLock);
    stopping = true;
    if (apiLock) IOLockUnlock(apiLock);
    // Timer actions take apiLock while holding the workloop gate. Remove
    // their source without apiLock held, then release their data and maps.
    if (aggressor) { aggressor->release(); aggressor = nullptr; }
    if (adaptiveTimer) { adaptiveTimer->cancelTimeout(); if (loop) loop->removeEventSource(adaptiveTimer); }
    if (apiLock) IOLockLock(apiLock);
    if (device) acquireGates(false);
    if (frequencyHz) IOFree(frequencyHz, frequencyCount * sizeof(*frequencyHz));
    if (noiseHz) IOFree(noiseHz, frequencyCount * sizeof(*noiseHz));
    if (frequencies) IOFree(frequencies, 1024 * sizeof(*frequencies));
    frequencyHz = nullptr; noiseHz = nullptr; frequencies = nullptr;
    if (adaptiveMap) { adaptiveMap->release(); adaptiveMap = nullptr; }
    if (registerMap) { registerMap->release(); registerMap = nullptr; }
    registers = adaptiveRegisters = nullptr;
    if (loop) { loop->release(); loop = nullptr; }
    if (apiLock) IOLockUnlock(apiLock);
}
void AppleSamsungMIPIDSIController::stop(IOService *provider) {
    releaseResources(); AppleARMMIPIDSIController::stop(provider);
}
void AppleSamsungMIPIDSIController::free() {
    releaseResources();
    if (adaptiveTimer) { adaptiveTimer->release(); adaptiveTimer = nullptr; }
    if (apiLock) { IOLockFree(apiLock); apiLock = nullptr; }
    AppleARMMIPIDSIController::free();
}
