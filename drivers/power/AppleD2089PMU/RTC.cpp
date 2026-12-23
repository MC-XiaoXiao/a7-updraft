/* Reconstructed from iPad4,7 16H88 AppleDialogPMU-884.260.9.
 * Native calendar policy and service lifecycle remain in AppleARMRTC.
 */
#include "AppleD2089PMU.h"
#include "RTC.h"
#include "../AppleD2045PMU/RTCTicks.h"
#include <kern/clock.h>
#include <pexpert/pexpert.h>

OSDefineMetaClassAndStructors(AppleD2089PMURTC, AppleARMRTC)

SYSCTL_DECL(_kern);
UInt64 AppleD2089PMURTC::counterRate = 1000000;
#if defined(__clang__)
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wmissing-designated-field-initializers"
#endif
struct sysctl_oid AppleD2089PMURTC::counterOID = SYSCTL_STRUCT_INIT(
    _kern, OID_AUTO, monotonicclock, CTLTYPE_INT | CTLFLAG_RD | CTLFLAG_LOCKED,
    nullptr, 0, counterSysctl, "IU", "elapsed time");
struct sysctl_oid AppleD2089PMURTC::counterUsecsOID = SYSCTL_STRUCT_INIT(
    _kern, OID_AUTO, monotonicclock_usecs, CTLTYPE_QUAD | CTLFLAG_RD | CTLFLAG_LOCKED,
    nullptr, 0, counterUsecsSysctl, "Q", "elapsed time");
struct sysctl_oid AppleD2089PMURTC::rateOID = SYSCTL_STRUCT_INIT(
    _kern, OID_AUTO, monotonicclock_rate_usecs, CTLTYPE_QUAD | CTLFLAG_RD | CTLFLAG_LOCKED,
    &counterRate, 0, sysctl_handle_quad, "Q", "elapsed time rate");
struct sysctl_oid AppleD2089PMURTC::offsetOID = SYSCTL_STRUCT_INIT(
    _kern, OID_AUTO, monotoniclock_offset_usecs,
    CTLTYPE_QUAD | CTLFLAG_RW | CTLFLAG_ANYBODY | CTLFLAG_LOCKED,
    nullptr, 0, offsetSysctl, "Q", "calendar time offset");
#if defined(__clang__)
#pragma clang diagnostic pop
#endif

bool AppleD2089PMURTC::handleStart(IOService *provider)
{
    pmu = OSDynamicCast(AppleD2089PMU, provider);
    if (!pmu) return false;
    UInt32 debug;
    debugRTC = PE_parse_boot_argn("pmu-debug-rtc", &debug, sizeof(debug)) && debug;
    UInt8 seconds[4], fraction[2];
    if (pmu->read(0x4004, seconds, sizeof(seconds)) ||
        pmu->read(0x4015, fraction, sizeof(fraction))) return false;
    offsetTicks = D2045RTC::offset(seconds, fraction);
    if (debugRTC) {
        IOLog("%s::%s [%02x%02x%02x%02x][%02x%02x] _currentOffsetTicks=%lld\n",
              getMetaClass()->getClassName(), "handleStart", seconds[0], seconds[1],
              seconds[2], seconds[3], fraction[0], fraction[1], offsetTicks);
    }
    counterOID.oid_arg1 = this;
    sysctl_register_oid(&counterOID);
    counterUsecsOID.oid_arg1 = this;
    sysctl_register_oid(&counterUsecsOID);
    counterRate >>= 15;
    sysctl_register_oid(&rateOID);
    offsetOID.oid_arg1 = this;
    sysctl_register_oid(&offsetOID);
    return true;
}

void AppleD2089PMURTC::free()
{
    AppleARMRTC::free();
}

bool AppleD2089PMURTC::getCurrentDateTime(void *)
{
    panic("AppleD2089PMURTC::getCurrentDateTime() should not be called");
    return false;
}

bool AppleD2089PMURTC::setCurrentDateTime(const void *)
{
    panic("AppleD2089PMURTC::setCurrentDateTime() should not be called");
    return false;
}

void AppleD2089PMURTC::writeOffset(UInt64 ticks)
{
    if (ticks == UInt64(offsetTicks)) return;
    UInt8 seconds[4], fraction[2];
    D2045RTC::encodeOffset(ticks, seconds, fraction);
    if (pmu->write(0x4004, seconds, sizeof(seconds))) return;
    if (!pmu->write(0x4015, fraction, sizeof(fraction))) offsetTicks = SInt64(ticks);
}

void AppleD2089PMURTC::sampleCounter(UInt64 *ticks, UInt64 *timestamp)
{
    UInt64 duration = pmu->rtcTransferDuration(6);
    *ticks = pmu->readRTCTicks();
    *timestamp = mach_absolute_time() - duration;
}

void AppleD2089PMURTC::getUTCTimeOfDay(UInt64 *seconds, UInt32 *nanoseconds)
{
    UInt64 ticks = pmu->readRTCTicks() + UInt64(offsetTicks);
    *seconds = ticks >> 15;
    *nanoseconds = ((ticks & 0x7fff) * 1000000000ULL) >> 15;
}

void AppleD2089PMURTC::setUTCTimeOfDay(UInt64 seconds, UInt32 nanoseconds)
{
    UInt64 ticks = (seconds << 15) + UInt64(nanoseconds) * 32768 / 1000000000;
    writeOffset(ticks - pmu->readRTCTicks());
}

IOReturn AppleD2089PMURTC::setAlarm(const void *date)
{
    pmu->setRTCAlarm(UInt32(n51_rtc_date_to_seconds(date) - offsetTicks / 32768));
    return kIOReturnSuccess;
}

void AppleD2089PMURTC::disableAlarm()
{
    pmu->setRTCAlarm(0);
}

IOReturn AppleD2089PMURTC::callPlatformFunction(const OSSymbol *name, bool wait,
    void *a, void *b, void *c, void *d)
{
    if (name->isEqualTo("setChargerWakeAlarm")) {
        pmu->setChargerWakeAlarm(*static_cast<UInt32 *>(a));
        return kIOReturnSuccess;
    }
    return AppleARMRTC::callPlatformFunction(name, wait, a, b, c, d);
}

int AppleD2089PMURTC::counterSysctl SYSCTL_HANDLER_ARGS
{
    auto *rtc = static_cast<AppleD2089PMURTC *>(arg1);
    UInt32 seconds = rtc->pmu->rtcSeconds();
    return SYSCTL_OUT(req, &seconds, sizeof(seconds));
}

int AppleD2089PMURTC::counterUsecsSysctl SYSCTL_HANDLER_ARGS
{
    auto *rtc = static_cast<AppleD2089PMURTC *>(arg1);
    UInt64 result[2];
    UInt64 ticks;
    if (req->oldlen >= 9) {
        rtc->sampleCounter(&ticks, &result[1]);
        result[0] = (ticks >> 15) * 1000000 + ((ticks & 0x7fff) * 1000000 >> 15);
        return SYSCTL_OUT(req, result, sizeof(result));
    }
    ticks = rtc->pmu->readRTCTicks();
    result[0] = (ticks >> 15) * 1000000 + ((ticks & 0x7fff) * 1000000 >> 15);
    return SYSCTL_OUT(req, result, sizeof(result[0]));
}

int AppleD2089PMURTC::offsetSysctl SYSCTL_HANDLER_ARGS
{
    auto *rtc = static_cast<AppleD2089PMURTC *>(arg1);
    SInt64 ticks = rtc->offsetTicks;
    SInt64 seconds = ticks / 32768;
    UInt64 value = UInt64(seconds) * 1000000 +
                  ((UInt64(ticks - seconds * 32768) * 1000000) >> 15);
    int error = SYSCTL_OUT(req, &value, sizeof(value));
    if (error) return error;
    if (req->newptr) {
        error = SYSCTL_IN(req, &value, sizeof(value));
        if (error) return error;
        rtc->writeOffset((value / 1000000 << 15) + (value % 1000000 << 15) / 1000000);
    }
    return 0;
}
