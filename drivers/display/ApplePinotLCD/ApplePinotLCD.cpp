/* Reconstructed from Apple Inc., ApplePinotLCD-46.200.1, N51/16H88. */
#include <AppleDisplay/Functions.h>
#include <IOKit/IOLocks.h>
#include <libkern/OSAtomic.h>
#include <kern/clock.h>
#include "Sequence.h"

class ApplePinotLCD : public IOService {
    OSDeclareDefaultStructors(ApplePinotLCD)
    friend struct PinotBus;
    IOService *nub = nullptr;
    AppleARMFunction *ldo = nullptr, *reset = nullptr, *trace = nullptr;
    IOLock *lock = nullptr;
    OSData *errors = nullptr;
    volatile SInt32 errorCount = 0;
    N51Pinot::State state;
    bool registeredIRQ = false, started = false;
    static void interrupt(OSObject *owner, void *, IOService *, int) {
        auto *panel = static_cast<ApplePinotLCD *>(owner);
        OSIncrementAtomic(&panel->errorCount);
        if (panel->errors)
            OSIncrementAtomic(const_cast<SInt32 *>(
                static_cast<const SInt32 *>(panel->errors->getBytesNoCopy())));
    }
    void releaseResources();
public:
    bool start(IOService *) override;
    void stop(IOService *) override;
    void free() override {
        releaseResources();
        if (lock) { IOLockFree(lock); lock = nullptr; }
        IOService::free();
    }
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
    IOReturn setPanelPower(bool, void *, void (*)(void *, bool), UInt64 *);
};
OSDefineMetaClassAndStructors(ApplePinotLCD, IOService)

struct PinotBus {
    ApplePinotLCD &owner;
    void *completionTarget;
    void (*completionAction)(void *, bool);
    IOReturn ldo(bool enabled) { UInt32 value = enabled; return owner.ldo ? owner.ldo->callFunction(&value,nullptr,nullptr) : kIOReturnSuccess; }
    IOReturn reset(bool asserted) { UInt32 value = asserted; return owner.reset->callFunction(&value,nullptr,nullptr); }
    IOReturn trace(UInt32 value) { return owner.trace ? owner.trace->callFunction(&value,nullptr,nullptr) : kIOReturnSuccess; }
    IOReturn dsiPower(bool enabled) { return n51_display_nub_power(owner.nub, enabled); }
    IOReturn highSpeed(bool enabled) { return n51_display_nub_high_speed(owner.nub, enabled); }
    IOReturn video(bool enabled) { return n51_display_nub_video(owner.nub, enabled); }
    IOReturn command(UInt8 value) { return n51_display_nub_short_write(owner.nub, 5, value, 0); }
    void sleepMS(unsigned ms) { IOSleep(ms); }
    void delayUS(unsigned us) { IODelay(us); }
    UInt64 deadlineMS(unsigned ms) { UInt64 result; clock_interval_to_deadline(ms, 1000000, &result); return result; }
    void waitUntil(UInt64 deadline) { clock_delay_until(deadline); }
    void completion(bool enabled) { if (completionAction) completionAction(completionTarget, enabled); }
    void interrupt(bool enabled) {
        if (owner.registeredIRQ) {
            if (enabled) owner.nub->enableInterrupt(0);
            else owner.nub->disableInterrupt(0);
        }
    }
};

bool ApplePinotLCD::start(IOService *provider)
{
    if (!IOService::start(provider)) return false;
    UInt32 panel = 0;
    if (!provider->metaCast("AppleARMMIPIDSIDevice") || !N51Display::word(provider,"lcd-panel-id",panel) || !panel) goto failed;
    nub = provider; state.panelClass = panel & 0x38 ? 2 : 1;
    lock = IOLockAlloc();
    ldo = n51_display_function_with_provider(provider, "function-lcd_ldo");
    reset = n51_display_function_with_provider(provider, "function-reset");
    trace = n51_display_function_with_provider(provider, "function-gpio");
    if (!lock || !reset) goto failed;
    if (trace && trace->callFunction(nullptr,nullptr,nullptr)) goto failed;
    if (provider->registerInterrupt(0, this, interrupt) == kIOReturnSuccess) {
        registeredIRQ = true;
        errors = OSData::withBytes(const_cast<SInt32 *>(&errorCount), sizeof(errorCount));
        if (!errors || !setProperty("ApplePinotLCDErrorCount", errors)) goto failed;
        provider->enableInterrupt(0);
    }
    if (!N51Display::publishFunctions(provider, this)) goto failed;
    started = true; registerService();
    return true;
failed:
    releaseResources(); IOService::stop(provider); return false;
}
IOReturn ApplePinotLCD::setPanelPower(bool enable, void *target, void (*action)(void *, bool), UInt64 *deadline)
{
    if (!lock) return kIOReturnNotReady;
    IOLockLock(lock);
    IOReturn result = kIOReturnNotReady;
    if (started) { PinotBus bus{*this,target,action}; result = state.setPower(bus,enable,deadline); }
    IOLockUnlock(lock); return result;
}
IOReturn ApplePinotLCD::callPlatformFunction(const OSSymbol *name, bool wait,
    void *a, void *b, void *c, void *d)
{
    if (name && name->isEqualTo("callAppleARMFunction")) {
        UInt32 type;
        if (!N51Display::functionType(OSDynamicCast(OSData, static_cast<OSObject *>(a)), type) || type != 0x6c636445)
            return kIOReturnBadArgument;
        auto *completion = static_cast<N51Display::PanelCompletion *>(c);
        return setPanelPower(b != nullptr, completion ? completion->target : nullptr,
                             completion ? completion->action : nullptr, static_cast<UInt64 *>(d));
    }
    return IOService::callPlatformFunction(name, wait, a,b,c,d);
}
void ApplePinotLCD::releaseResources()
{
    if (lock) IOLockLock(lock);
    started = false;
    if (registeredIRQ) { nub->disableInterrupt(0); nub->unregisterInterrupt(0); registeredIRQ = false; }
    if (errors) { removeProperty("ApplePinotLCDErrorCount"); errors->release(); errors = nullptr; }
    if (trace) { trace->release(); trace = nullptr; }
    if (reset) { reset->release(); reset = nullptr; }
    if (ldo) { ldo->release(); ldo = nullptr; }
    // Platform functions can still hold this service after stop(). Keep the
    // lock until free(), so those calls can observe started == false safely.
    if (lock) IOLockUnlock(lock);
}
void ApplePinotLCD::stop(IOService *provider) { releaseResources(); IOService::stop(provider); }
