#ifndef A7_GPU_G3_SERVICE_RUNTIME_H
#define A7_GPU_G3_SERVICE_RUNTIME_H
#include "AGXG3FirmwareResources.h"
#include "AGXG3ContextManager.h"
#include "AGXG3StartupConfiguration.h"
#include "AGXG3StatisticsRuntime.h"
#include "AGXG3MetalRuntime.h"
#include "AGXG3ServiceTimers.h"
#include "AGXG3TimestampEvent.h"
#include "AGXG3FirmwareInterruptDispatch.h"
#include "AGXG3FirmwareRecovery.h"
#include "AGXG3PlatformPower.h"
#include "AGXG3FirmwareMessages.h"
#include "AGXG3PerfCounterSampler.h"
class AGXG3B0Accelerator;

/* Concrete normal-start ownership, shared by the final service's start, stop
 * and failed-start unwind. The service calls prepare before native family
 * start, init/boot afterwards; it closes clients and drains outstanding work,
 * calls releaseBeforeFamilyStop, native family stop, then releaseAfterFamilyStop.
 * Final native free follows both phases. This retains the device root through
 * native global-task teardown, without accessing an already-freed service.
 * Fault/control messages and the invalid channel are owned here; GFXFW
 * registration is module-owned and detaches before firmware storage is freed.
 */
class AGXG3ServiceRuntime {
    friend class AGXAcceleratorG3_B0;
    AGXG3B0Accelerator *owner = nullptr;
    AGXG3FirmwareResources resources = {};
    AGXG3ContextManager contexts = {};
    AGXG3StartupConfiguration configuration;
    AGXG3StatisticsRuntime statistics;
    AGXG3MetalRuntime metal;
    AGXG3FirmwareRuntime firmware = {};
    AGXG3ServiceTimers timers;
    AGXG3TimestampEvent timestamp;
    AGXG3FirmwareInterruptDispatch interrupts;
    AGXG3FirmwareRecovery recovery;
    AGXG3FirmwareMessages messages;
    AGXG3PerfCounterSampler perf_counters;
    AGXG3PlatformPower platform_power = {};
    AGXG3EventMachineState events = {};
    AGXG3ChannelDispatchState dispatch = {};
    AGXG3CommandDrainState drain = {};
    AGXG3Bus bus = {}, fender = {};
    AGXG3FirmwareKick kick = {};
    IOWorkLoop *work_loop = nullptr;
    IOLock *trace_lock = nullptr, *graphics_lock = nullptr, *parameter_lock = nullptr;
    bool contexts_ready = false, firmware_ready = false;
    bool guard_ready = false, execution_ready = false;
    bool synchronous_submission = false;
    static IOReturn restartAction(OSObject *, void *, void *, void *, void *);
    static void resetControllerAction(void *);
    static IOReturn bootAction(OSObject *, void *, void *, void *, void *);
    static IOReturn shutdownAction(OSObject *, void *, void *, void *, void *);
    static IOReturn statisticsAction(OSObject *, void *, void *, void *, void *);
    static IOReturn stopAction(OSObject *, void *, void *, void *, void *);
    static IOReturn controlAction(OSObject *, void *, void *, void *, void *);
public:
    bool prepare(AGXG3B0Accelerator *);
    bool init(IOService *, const void *payload, const UInt32 *probed);
    void resetController();
    void restartForHardwareError(IOAccelChannel2 *, const UInt64 *traceIdentifier);
    bool inRecovery() { return recovery.inProgress() || messages.faultState()->recovering; }
    IOReturn submitDeviceControl(const AGXG3DeviceControlRecord *, UInt32 flags = 1);
    bool boot();
    void stop();
    void shutdown();
    void drainStatistics();
    void releaseBeforeFamilyStop();
    void releaseAfterFamilyStop();
    AGXG3StatisticsRuntime *reporting() { return &statistics; }
    AGXG3EventMachineState *eventState() { return &events; }
    AGXG3FirmwareRuntime *firmwareRuntime() { return &firmware; }
    const void *hardwareInformation() const { return configuration.hardwareInformation(); }
    AGXG3PerfCounterSampler *perfCounters() { return &perf_counters; }
    bool releaseProfileBuffer(IOAccelMemoryMap *);
    void updatePerfCounterState(UInt8 active, UInt8 mode, UInt8 flags);
    OSArray *copyPerfCounterPartitionInfo() const { return perf_counters.copyPartitionInfo(); }
};
#endif
