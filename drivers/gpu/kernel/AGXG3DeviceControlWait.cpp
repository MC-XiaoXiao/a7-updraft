/* AppleEmbeddedGPUDrivers 158.9.8 submit-device-control consumer wait. */
#include "AGXG3DeviceControl.h"
#include <IOKit/IOLib.h>
#include <kern/clock.h>
#include <mach/mach_time.h>

IOReturn AGXG3DeviceControl::waitForConsumption(uint32_t initialRead, uint32_t submittedSlot,
                                                uint32_t intervalSeconds,
                                                const AGXG3DeviceControlRecord *record) const
{
    uint32_t distance = submittedSlot - initialRead;
    uint64_t start = mach_absolute_time();
    uint64_t timeout;
    nanoseconds_to_absolutetime(UINT64_C(1000000000) * intervalSeconds, &timeout);
    while (static_cast<uint32_t>(ring.indices->read - initialRead) <= distance &&
           ring.indices->read != ring.indices->write) {
        if (mach_absolute_time() - start >= timeout)
            break;
    }
    if (static_cast<uint32_t>(ring.indices->read - initialRead) > distance)
        return kIOReturnSuccess;
    static const char *const names[16] = {
        "SubmitTA", "Submit3D", "SubmitCL", "DeviceSetGARTPhysical",
        "PerfCtrSamplerSetBuffer", "PerfCtrSamplerReset", "PerfCtrSamplerStart",
        "PerfCtrSamplerStop", "PerfCtrSamplerCommitCounterList", "RDESetBuffer",
        "RDESetBufferState", "RDECommitCommandTable", "DevicePMAllocation",
        "AckChannelError", "GPUIdlePowerOff", "Unknown"
    };
    uint32_t type = record->words[0];
    IOLog("Timeout while waiting for firmware to process submitted command (command type = %s (%u))",
          names[type < 15 ? type : 15], type);
    return kIOReturnError;
}
