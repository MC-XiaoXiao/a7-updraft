/* Register protocol reconstructed from Apple Inc.'s 16H88 ARM64. */
#include "AppleD2045PMU.h"
#include "PWM.h"
#include <IOKit/IODeviceTreeSupport.h>

OSDefineMetaClassAndStructors(AppleD2045PMUPWM, AppleARMPWM)

bool AppleD2045PMUPWM::start(IOService *provider)
{
    if (!AppleARMPWM::start(provider)) return false;
    pmu = OSDynamicCast(AppleD2045PMU, provider);
    if (!pmu) return false;
    enable = n51_pmu_function_with_provider(this, "function-enable");
    if (!enable) return false;
    createChildNubs(this);
    return true;
}

void AppleD2045PMUPWM::free()
{
    OSSafeReleaseNULL(enable);
    AppleARMPWM::free();
}

IOReturn AppleD2045PMUPWM::startPWM(const UInt8 *data, UInt64 period, UInt64 count, UInt32 options)
{
    return startPWM(data, period, count, 0x100000000ULL, options);
}

IOReturn AppleD2045PMUPWM::startPWM(const UInt8 *data, UInt64, UInt64, UInt64 scale, UInt32)
{
    UInt8 value = scale >> 32 ? *data : (UInt64(*data) * scale + 0x80000000ULL) >> 32;
    if (value != duty) {
        pmu->write(0x581, &value, 1);
        duty = value;
    }
    UInt32 on = 1;
    return enable->callFunction(&on, nullptr, nullptr);
}

IOReturn AppleD2045PMUPWM::stopPWM()
{
    UInt32 on = 0;
    return enable->callFunction(&on, nullptr, nullptr);
}

IOReturn AppleD2045PMUPWM::enablePWM(const UInt8 *data, bool enabled)
{
    if (enabled) {
        UInt8 values[] = {UInt8((data[1] & 0xc) | 1), data[0]};
        IOReturn result = pmu->write(0x580, values, sizeof(values));
        if (!result) duty = data[0];
        return result;
    }
    UInt8 value = 0;
    return pmu->write(0x580, &value, 1);
}

void AppleD2045PMU::publishPWM()
{
    auto *entry = getProvider()->childFromPath("vib-pwm", gIODTPlane);
    if (!entry) return;
    auto *child = new AppleD2045PMUPWM;
    if (child && child->init(entry, gIODTPlane)) {
        if (child->attach(this)) {
            if (child->start(this)) pwm = child;
            else { child->stop(this); child->detach(this); }
        }
    }
    if (child && child != pwm) child->release();
    entry->release();
}
