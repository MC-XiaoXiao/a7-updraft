/* 16H88 event registration and gated ADC entry points for the charger. */
#include "AppleD2089PMU.h"

IOReturn AppleD2089PMU::registerChargerEvent(UInt32 event, void *target, IOInterruptHandler handler)
{
    UInt32 index = 31 - __builtin_clz(event & 255) + ((event >> 8) * 8);
    auto &vector = vectors[index];
    IOLockLock(vector.interruptLock);
    if (vector.interruptRegistered) {
        IOLockUnlock(vector.interruptLock);
        return kIOReturnNoResources;
    }
    vector.target = target;
    vector.handler = handler;
    vector.refCon = reinterpret_cast<void *>(uintptr_t(event));
    vector.nub = nullptr;
    vector.source = 0;
    initVector(index, &vector);
    vector.interruptDisabledSoft = true;
    vector.interruptDisabledHard = true;
    vector.interruptRegistered = true;
    IOLockUnlock(vector.interruptLock);
    return kIOReturnSuccess;
}

IOReturn AppleD2089PMU::registerChargerEvents(const UInt8 *mask, void *target, IOInterruptHandler handler)
{
    for (unsigned byte = 0; byte != 14; ++byte) {
        UInt32 pending = mask[byte];
        while (pending) {
            unsigned bit = __builtin_ctz(pending);
            pending &= ~(1U << bit);
            IOReturn result = registerChargerEvent((byte << 8) | (1U << bit), target, handler);
            if (result) return result;
        }
    }
    return kIOReturnSuccess;
}

IOReturn AppleD2089PMU::enableChargerEvent(UInt32 event, bool enabled)
{
    UInt32 index = 31 - __builtin_clz(event & 255) + ((event >> 8) * 8);
    auto &vector = vectors[index];
    vector.interruptDisabledSoft = !enabled;
    if (enabled) {
        vector.interruptDisabledHard = false;
        enableVector(index, &vector);
    }
    return kIOReturnSuccess;
}

IOReturn AppleD2089PMU::enableChargerEvents(const UInt8 *mask, bool enabled)
{
    for (unsigned byte = 0; byte != 14; ++byte) {
        UInt32 pending = mask[byte];
        while (pending) {
            unsigned bit = __builtin_ctz(pending);
            pending &= ~(1U << bit);
            enableChargerEvent((byte << 8) | (1U << bit), enabled);
        }
    }
    return kIOReturnSuccess;
}

IOReturn AppleD2089PMU::chargerVoltage(UInt32 channel, SInt32 *value)
{
    IOReturn result = commandGate->runAction([](OSObject *owner, void *a, void *b, void *, void *) -> IOReturn {
        return static_cast<AppleD2089PMU *>(owner)->readVoltage(UInt32(uintptr_t(a)), static_cast<SInt32 *>(b));
    }, reinterpret_cast<void *>(uintptr_t(channel)), value);
    // 16H88 public ADC wrapper: signed Q16 multiplication by 0x10000,
    // add 0x8000, then truncate toward zero.
    if (!result && *value < 0) ++*value;
    return result;
}

IOReturn AppleD2089PMU::chargerCurrent(UInt32 channel, SInt32 *value)
{
    IOReturn result = commandGate->runAction([](OSObject *owner, void *a, void *b, void *, void *) -> IOReturn {
        return static_cast<AppleD2089PMU *>(owner)->readCurrent(UInt32(uintptr_t(a)), static_cast<SInt32 *>(b));
    }, reinterpret_cast<void *>(uintptr_t(channel)), value);
    if (!result && *value < 0) ++*value;
    return result;
}

IOReturn AppleD2089PMU::chargerTemperature(UInt32 channel, SInt32 *value)
{
    IOReturn result = commandGate->runAction([](OSObject *owner, void *a, void *b, void *, void *) -> IOReturn {
        return static_cast<AppleD2089PMU *>(owner)->readTemperature(UInt32(uintptr_t(a)), static_cast<SInt32 *>(b));
    }, reinterpret_cast<void *>(uintptr_t(channel)), value);
    if (!result && *value < 0) ++*value;
    return result;
}
