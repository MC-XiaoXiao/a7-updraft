#ifndef A7_GPU_G3_SERVICE_H
#define A7_GPU_G3_SERVICE_H
#include "AGXG3B0Accelerator.h"
#include "AGXG3ServiceRuntime.h"

/* Public A7 IOClass identity preserved for the original user-space bundles. */
class AGXAcceleratorG3_B0 : public AGXG3B0Accelerator {
    OSDeclareDefaultStructors(AGXAcceleratorG3_B0)
    UInt32 probed_hardware_info[20];
    mutable AGXG3ServiceRuntime runtime;
    UInt32 power_override = 0;
    bool ppm_target_enabled = false;
    bool minimum_rt_enabled = true;
    UInt32 pb_minimum = 0, pb_maximum = 0, pb_memoryless = 0;
    static constexpr UInt32 default_minimum = 0x40000, memoryless_limit = 0x6000000;
    static constexpr UInt32 default_maximum = memoryless_limit / 3;
    static IOReturn idlePolicyAction(OSObject *, void *, void *, void *, void *);
    IOReturn setLockedProperties(OSDictionary *);
    bool prepared = false, family_started = false, power_registered = false;
    void unwind(IOService *);
public:
    using AGXG3B0Accelerator::copyProperty;
    OSObject *copyProperty(const char *) const override;
    IOReturn setProperties(OSObject *) override;
    IOService *probe(IOService *, SInt32 *) override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    void systemWillShutdown(UInt32) override;
    void free() override;
    IOUserClient *newDeviceUserClient() override;
    IOUserClient *newSharedUserClient() override;
    void restartForHardwareError(IOAccelChannel2 *channel, const UInt64 *traceIdentifier) {
        runtime.restartForHardwareError(channel, traceIdentifier);
    }
    const void *hardwareInformation() const { return runtime.hardwareInformation(); }
    AGXG3PerfCounterSampler *perfCounters() { return runtime.perfCounters(); }
    bool releaseProfileBuffer(IOAccelMemoryMap *map) { return runtime.releaseProfileBuffer(map); }
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *) override;
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *) override;
};
#endif
