/* Reconstructed from Apple Inc., AppleDisplayPMU-19.20.1 / Chestnut. */
#include <AppleDisplay/Functions.h>
#include <IOKit/IOLocks.h>
#include "Power.h"

class AppleChestnutDisplayPMU : public IOService {
    OSDeclareDefaultStructors(AppleChestnutDisplayPMU)
    IOService *iic = nullptr;
    IOLock *lock = nullptr;
    N51Chestnut::State state;
    bool started = false;
    void releaseResources() { if (lock) { IOLockFree(lock); lock = nullptr; } }
public:
    bool start(IOService *) override;
    void stop(IOService *provider) override {
        if (lock) IOLockLock(lock);
        started = false;
        if (lock) IOLockUnlock(lock);
        IOService::stop(provider);
    }
    void free() override { releaseResources(); IOService::free(); }
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
    IOReturn setLDO(UInt32, UInt32, bool);
};
OSDefineMetaClassAndStructors(AppleChestnutDisplayPMU, IOService)

class ChestnutLDOFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(ChestnutLDOFunction)
    AppleChestnutDisplayPMU *pmu = nullptr;
    UInt8 ldo = 0, options = 0;
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!data || data->getLength() < 12 || !AppleARMFunction::initFunction(provider, data, name)) return false;
        const auto *bytes = static_cast<const UInt8 *>(data->getBytesNoCopy());
        ldo = bytes[8]; options = bytes[9];
        pmu = OSDynamicCast(AppleChestnutDisplayPMU, provider);
        return pmu && ldo <= 3;
    }
    IOReturn callFunction(void *a, void *b, void *c) override {
        if (!a || b || c || !pmu) return kIOReturnBadArgument;
        return pmu->setLDO(ldo, options, *static_cast<UInt32 *>(a) != 0);
    }
};
OSDefineMetaClassAndStructors(ChestnutLDOFunction, AppleARMFunction)

bool AppleChestnutDisplayPMU::start(IOService *provider)
{
    if (!IOService::start(provider)) return false;
    UInt32 sage = 0;
    UInt8 address = 5, value = 0;
    if (!provider->metaCast("AppleARMIICDevice") || !N51Display::word(provider, "sage-ldo", sage)) goto failed;
    iic = provider; lock = IOLockAlloc();
    if (!lock || n51_display_iic_transfer(iic, 1, 1, &address, 1, &value) || !state.initialize(value, sage)) goto failed;
    if (!N51Display::publishFunctions(provider, this)) goto failed;
    started = true;
    registerService(); return true;
failed:
    releaseResources(); IOService::stop(provider); return false;
}
IOReturn AppleChestnutDisplayPMU::setLDO(UInt32 ldo, UInt32 options, bool enable)
{
    if (!lock) return kIOReturnNotReady;
    IOLockLock(lock);
    if (!started) { IOLockUnlock(lock); return kIOReturnNotReady; }
    UInt8 address = 5, value = 0, next = 0;
    N51Chestnut::State candidate;
    IOReturn result = n51_display_iic_transfer(iic, 1, 1, &address, 1, &value);
    if (!result) {
        if (!state.transition(value, ldo, options, enable, next, candidate)) result = kIOReturnBadArgument;
        else {
            if (next != value) result = n51_display_iic_transfer(iic, 2, 1, &address, 1, &next);
            // A failed write must not consume a dependency reference.
            if (!result) state = candidate;
        }
    }
    IOLockUnlock(lock); return result;
}
IOReturn AppleChestnutDisplayPMU::callPlatformFunction(const OSSymbol *name, bool wait,
    void *a, void *b, void *c, void *d)
{
    if (name && name->isEqualTo("newAppleARMFunction")) {
        UInt32 type;
        if (!d || !N51Display::functionType(OSDynamicCast(OSData, static_cast<OSObject *>(c)), type))
            return kIOReturnBadArgument;
        if (type != 0x64704c45) return kIOReturnUnsupported;
        auto *function = new ChestnutLDOFunction;
        *static_cast<OSObject **>(d) = function;
        return function ? kIOReturnSuccess : kIOReturnNoMemory;
    }
    if (name && name->isEqualTo("IOPlatformQuiesceAction")) {
        // Platform quiesce executes with interrupts disabled; no sleeping lock.
        const bool quiesced = !state.sageUsers && !state.boostUsers;
        return quiesced ? kIOReturnSuccess : kIOReturnBusy;
    }
    return IOService::callPlatformFunction(name, wait, a,b,c,d);
}
