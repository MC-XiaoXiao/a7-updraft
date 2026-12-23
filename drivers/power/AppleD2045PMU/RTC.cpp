/* 16H88 AppleD2045PMURTC, reusing the iOS 13 AppleARMRTC framework. */
#include "AppleD2045PMU.h"
#include "RTC.h"
#include "RTCTicks.h"

OSDefineMetaClassAndStructors(AppleD2045PMURTC, AppleARMRTC)

bool AppleD2045PMURTC::handleStart(IOService *provider)
{
    pmu = OSDynamicCast(AppleD2045PMU, provider);
    if (!pmu) return false;
    offsetLock = IOLockAlloc();
    if (!offsetLock) return false;
    UInt8 seconds[4], fraction[2];
    if (pmu->read(0x4004, seconds, sizeof(seconds)) ||
        pmu->read(0x4015, fraction, sizeof(fraction))) return false;
    offsetTicks = D2045RTC::offset(seconds, fraction);
    return true;
}

void AppleD2045PMURTC::free()
{
    if (offsetLock) IOLockFree(offsetLock);
    AppleARMRTC::free();
}

bool AppleD2045PMURTC::getCurrentDateTime(void *)
{
    panic("AppleD2045PMURTC::getCurrentDateTime should not be called");
    return false;
}

bool AppleD2045PMURTC::setCurrentDateTime(const void *)
{
    panic("AppleD2045PMURTC::setCurrentDateTime should not be called");
    return false;
}

IOReturn AppleD2045PMURTC::setAlarm(const void *date)
{
    IOLockLock(offsetLock);
    pmu->setRTCAlarm(UInt32(n51_rtc_date_to_seconds(date) - offsetTicks / 32768));
    IOLockUnlock(offsetLock);
    return kIOReturnSuccess;
}

void AppleD2045PMURTC::disableAlarm()
{
    pmu->setRTCAlarm(0);
}

void AppleD2045PMURTC::getUTCTimeOfDay(UInt64 *seconds, UInt32 *nanoseconds)
{
    IOLockLock(offsetLock);
    UInt8 counter[6];
    UInt64 ticks = pmu->read(0x5c6, counter, sizeof(counter)) ? 0 : D2045RTC::counter(counter);
    ticks += offsetTicks;
    *seconds = ticks >> 15;
    *nanoseconds = (1000000000ULL * (ticks & 0x7fff)) >> 15;
    IOLockUnlock(offsetLock);
}

IOReturn AppleD2045PMURTC::writeOffset(UInt64 ticks)
{
    if (ticks == UInt64(offsetTicks)) return kIOReturnSuccess;
    UInt8 seconds[4], fraction[2];
    D2045RTC::encodeOffset(ticks, seconds, fraction);
    IOReturn result = pmu->write(0x4004, seconds, sizeof(seconds));
    if (!result) result = pmu->write(0x4015, fraction, sizeof(fraction));
    if (!result) offsetTicks = SInt64(ticks);
    return result;
}

void AppleD2045PMURTC::setUTCTimeOfDay(UInt64 seconds, UInt32 nanoseconds)
{
    IOLockLock(offsetLock);
    UInt8 counter[6];
    UInt64 ticks = pmu->read(0x5c6, counter, sizeof(counter)) ? 0 : D2045RTC::counter(counter);
    writeOffset((seconds << 15) + UInt64(nanoseconds) * 32768 / 1000000000 - ticks);
    IOLockUnlock(offsetLock);
}

IOReturn AppleD2045PMURTC::callPlatformFunction(const OSSymbol *name, bool wait,
    void *a, void *b, void *c, void *d)
{
    if (name->isEqualTo("setChargerWakeAlarm")) {
        pmu->setChargerWakeAlarm(*static_cast<UInt32 *>(a));
        return kIOReturnSuccess;
    }
    return AppleARMRTC::callPlatformFunction(name, wait, a, b, c, d);
}
