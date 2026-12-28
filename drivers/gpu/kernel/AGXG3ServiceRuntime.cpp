/* Normal A7 service startup on the retained13 family. Firmware wire formats
 * stay A7; all task, event, work-loop and memory objects use native13 APIs. */
#include "AGXG3ServiceRuntime.h"
#include "AGXG3B0Accelerator.h"
#include "AGXG3NativeBus.h"
#include "AGXG3FirmwareTrace.h"
#include <mach/mach_time.h>
#include <kern/clock.h>
#include <IOKit/IOLib.h>
#include <kern/debug.h>
#include <pexpert/pexpert.h>

bool AGXG3ServiceRuntime::prepare(AGXG3B0Accelerator *accelerator)
{
    owner = accelerator;
    auto options = AGXG3FirmwareResources::normalOptions();
    if (!resources.initDeviceMemory(options))
        return false;
    owner->configureMemoryFactories(&resources, &contexts,
        options->table_cache_mode, options->gpu_page_shift);
    events.firmware_restart_reason = &messages.faultState()->reason;
    owner->configureEventMachine(nullptr, &events);
    owner->configureCommandBuffers(4, options->firmware_cache_mode);
    return true;
}

bool AGXG3ServiceRuntime::init(IOService *provider, const void *payload, const UInt32 *probed)
{
    UInt32 interval = owner->eventWaitSeconds();
    if (!owner->initContextManagement(&firmware, &kick, interval))
        return false;
    contexts_ready = true;
    const auto device = owner->platformDevice();
    platform_power.init(provider, device);
    platform_power.start();
    bus = agxg3_native_bus(device->gpuMapping());
    if (device->fenderMapping())
        fender = agxg3_native_bus(device->fenderMapping());
    if (!configuration.init(provider, device, probed)
        || !resources.stageFirmware(payload, device->registerRegions()))
        return false;
    trace_lock = IOLockAlloc();
    graphics_lock = IOLockAlloc();
    parameter_lock = IOLockAlloc();
    if (!trace_lock || !graphics_lock || !parameter_lock || !statistics.init(owner))
        return false;
    UInt32 bucket = resources.configureController(configuration.platformConfiguration(),
        configuration.powerConfiguration(), configuration.powerModel(),
        configuration.performanceConfiguration(), mach_absolute_time());
    statistics.setInitialPowerTarget(bucket);
    if (!owner->initStampTables(0, &events)
        || !owner->initFirmwareChannelStorage(36)
        || !owner->initFirmwareTimestampStorage()
        || !owner->initFirmwareWorkStorage(3*36, 3*36, false)
        || !owner->initRenderFirmwareWorkStorage(3*36, 3*36, false))
        return false;
    if (!owner->initParameterIDs() || !messages.init(owner, this))
        return false;
    auto sink = messages.sink();
    work_loop = IOWorkLoop::workLoop();
    if (!work_loop || !firmware.init(owner, provider, work_loop, &resources,
                                    &sink, false))
        return false;
    firmware_ready = true;
    perf_counters.init(owner, this,
        resources.shared()->cpuAddress(AGXG3FirmwareSharedMemory::SharedParameters));
    UInt32 core = AGXG3FirmwareTrace::registerCore();
    if (!core) return false;
    firmware.configureDiagnostics(statistics.statistics(), trace_lock, core);
    AGXG3FirmwareTrace::attach(&firmware, static_cast<volatile UInt32 *>(
        resources.shared()->cpuAddress(AGXG3FirmwareSharedMemory::SharedParameters)));
    AGXG3ServiceTimerInputs timerInputs = {
        owner, &firmware, &bus, &dispatch, &drain, work_loop, 5
    };
    if (!timers.init(&timerInputs) || !timers.initStatistics())
        return false;
    AGXG3TimestampEventInputs timestampInputs = {
        owner, &firmware, &events, &dispatch, timers.idleTimer(), 40
    };
    if (!timestamp.init(&timestampInputs))
        return false;
    kick.gpu = &bus;
    kick.fender = device->fenderMapping() ? &fender : nullptr;
    kick.gpc_enabled = (device->configurationFlags() & 2) != 0;
    kick.idle_poweroff = 1;
    AGXG3FirmwareRecoveryInputs recoveryInputs = {
        owner, &firmware, &bus, &events, &dispatch, interval, this, resetControllerAction
    };
    recovery.configure(&recoveryInputs, &kick);
    AGXG3WakeInputs wakeInputs = {
        owner, provider, &firmware, &bus, &events, &dispatch, timers.idleTimer(),
        timestamp.eventSource(), messages.eventSource(),
        {firmware.interruptSource(), nullptr}, 0, 0, interval
    };
    AGXG3ChannelDispatchInputs dispatchInputs = {
        owner, &firmware, &kick, &dispatch, &events, timers.idleTimer(),
        timers.statisticsTimer(), nullptr, interval
    };
    // The original zeroed owner4060 changes only with gpu_iofence_mode.
    // Stream identity is allocated by the real family; zero is not a default.
    owner->configureExecution(&wakeInputs, &dispatchInputs,
        owner->fenceStreamIdentifier(), 0, 1, false);
    execution_ready = true;
    AGXG3FirmwareInterruptInputs interruptInputs = {
        owner, &firmware, &bus, &events,
        {timestamp.eventSource(), owner->fenceWaiterSource(), owner->fenceCompletionSource()},
        sink
    };
    interrupts.configure(&interruptInputs);
    if (!owner->prepareFirmwareGuardPage())
        return false;
    guard_ready = true;
    owner->refreshFirmwareGuardPage();
    AGXG3GLServiceInputs glInputs = {
        0, false, false, 0, 0, false, graphics_lock, parameter_lock
    };
    synchronous_submission = glInputs.synchronous_submission;
    owner->configureGLFactory(&glInputs);
    AGXG3MetalServiceInputs metalInputs = {
        // Both branches use owner3560 bit80 in the donor. B0.start sets it.
        statistics.channelStatistics(), true, true
    };
    return owner->initMetalRuntime(&metal, resources.shared(), &metalInputs);
}

IOReturn AGXG3ServiceRuntime::bootAction(OSObject *, void *context, void *, void *, void *)
{
    auto self = static_cast<AGXG3ServiceRuntime *>(context);
    IOLog("AGXG3: Firmware addresses catalog=%llx image=%llx boot=%llx shared=%llx\n",
        self->resources.addressSpace()->catalogPhysicalAddress(),
        self->resources.firmware()->gpuAddress(),
        self->resources.shared()->gpuAddress(AGXG3FirmwareSharedMemory::BootParameters),
        self->resources.shared()->gpuAddress(AGXG3FirmwareSharedMemory::SharedParameters));
    auto image = self->resources.firmware()->imageInfo();
    auto words = reinterpret_cast<const UInt32 *>(image->memory + 512);
    IOLog("AGXG3: Firmware image size=%llu entry=%08x/%08x script=%08x/%08x/%08x/%08x\n",
        image->layout.total_size, image->entry_words[0], image->entry_words[1],
        words[0], words[1], words[2], words[3]);
    IOLog("AGXG3: Firmware PTE image=%llx boot=%llx shared=%llx\n",
        self->resources.addressSpace()->pageEntry(self->resources.firmware()->gpuAddress()),
        self->resources.addressSpace()->pageEntry(self->resources.shared()->gpuAddress(AGXG3FirmwareSharedMemory::BootParameters)),
        self->resources.addressSpace()->pageEntry(self->resources.shared()->gpuAddress(AGXG3FirmwareSharedMemory::SharedParameters)));
    IOLog("AGXG3: Firmware boot power on\n");
    self->owner->wake_backend.setPowerState(1);
    IOLog("AGXG3: Firmware boot hardware reset\n");
    self->firmware.resetHardware(&self->bus);
    IOLog("AGXG3: Firmware boot enable sources\n");
    self->owner->wake_backend.setEventSources(true);
    UInt32 interval = self->owner->eventWaitSeconds();
    UInt32 shortWait = 0;
    if (PE_parse_boot_argn("a7.gpu-short-boot-wait", &shortWait, sizeof(shortWait)) && shortWait)
        interval = 1;
    IOLog("AGXG3: Firmware boot alive wait interval=%u seconds\n", interval);
    bool alive = self->firmware.startFirmware(&self->bus, interval);
    IOLog("AGXG3: Firmware boot result=%u META enable=%08x/%08x\n", alive,
        agxg3_meta_read(&self->bus, 0x4800000), agxg3_meta_read(&self->bus, 0x4801000));
    return alive ? kIOReturnSuccess : kIOReturnError;
}

bool AGXG3ServiceRuntime::boot()
{
    if (firmware.commandGate()->runAction(bootAction, this) != kIOReturnSuccess)
        return false;
    owner->setClientAccessEnabled(true);
    return true;
}

IOReturn AGXG3ServiceRuntime::stopAction(OSObject *, void *context, void *, void *, void *)
{
    auto self = static_cast<AGXG3ServiceRuntime *>(context);
    self->owner->setClientAccessEnabled(false);
    self->firmware.stopFirmware(&self->bus, self->events.power_state, self->dispatch.debug_flags);
    self->owner->wake_backend.setEventSources(false);
    if (self->events.power_state == 1) {
        // Fender must complete its shutdown handshake while the GPU domain
        // is still powered. The later releaseAfterFamilyStop is idempotent.
        self->platform_power.stop();
        self->owner->wake_backend.setPowerState(0);
    }
    return kIOReturnSuccess;
}

void AGXG3ServiceRuntime::stop()
{
    if (execution_ready)
        firmware.commandGate()->runAction(stopAction, this);
}

// G3 drainDeviceEvents 8745c60. The drain timer wakes the busy byte.
IOReturn AGXG3ServiceRuntime::shutdownAction(OSObject *, void *context, void *, void *, void *)
{
    auto self = static_cast<AGXG3ServiceRuntime *>(context);
    if (!self->firmware.hasPendingFirmwareEvents() && self->owner->eventMachine()->allEventsComplete())
        return kIOReturnSuccess;
    auto &drain = self->drain;
    drain.busy = true;
    drain.pending = true;
    auto timer = self->timers.drainTimer();
    constexpr UInt32 delayMS = 100; // configureDevice 8742af4
    timer->enable();
    timer->setTimeoutMS(delayMS);
    UInt64 deadline;
    clock_interval_to_deadline(2 * delayMS, 1000000, &deadline);
    IOReturn result = self->firmware.commandGate()->commandSleep(&drain.busy, deadline, THREAD_UNINT);
    if (result == THREAD_AWAKENED) {
        if (drain.busy) IOLog("AGXk: agxk_accelerator.cpp:2023:drainDeviceEvents: *** Draining of commands did not complete\n");
    } else {
        drain.pending = false;
        timer->cancelTimeout();
        if (result == THREAD_TIMED_OUT)
            IOLog("AGXk: agxk_accelerator.cpp:2029:drainDeviceEvents: *** Draining of commands timed out\n");
    }
    return kIOReturnSuccess;
}

void AGXG3ServiceRuntime::shutdown()
{
    firmware.commandGate()->runAction(shutdownAction, this);
}

IOReturn AGXG3ServiceRuntime::statisticsAction(OSObject *, void *context, void *, void *, void *)
{
    auto self = static_cast<AGXG3ServiceRuntime *>(context);
    UInt64 now = mach_absolute_time();
    self->firmware.processStatistics();
    self->statistics.advance(now);
    return kIOReturnSuccess;
}

void AGXG3ServiceRuntime::drainStatistics()
{
    firmware.commandGate()->runAction(statisticsAction, this);
}

void AGXG3ServiceRuntime::releaseBeforeFamilyStop()
{
    // Caller has stopped client/fence producers while the family is still live.
    // Native stop removes/releases its recovery source and progress timers.
    // It clears the retained pointers, so the later family.stop is idempotent.
    owner->eventMachine()->stop();
    // Remove/join producers while retaining their source objects. A worker
    // already running can still send its reply through the live gate/firmware;
    // wake.setEventSources(false) below also still has valid source pointers.
    if (firmware_ready) firmware.quiesceInterrupt();
    messages.quiesce();
    stop();
    execution_ready = false;
    messages.free();
    timestamp.free();
    timers.free();
    metal.free();
    owner->freeFences();
    owner->freeRenderFirmwareWorkStorage();
    owner->freeFirmwareWorkStorage();
    owner->freeFirmwareTimestampStorage();
    owner->freeFirmwareChannelStorage();
    if (guard_ready) {
        owner->completeFirmwareGuardPage();
        guard_ready = false;
    }
    if (firmware_ready) {
        AGXG3FirmwareTrace::detach();
        firmware.free();
        firmware_ready = false;
    }
    if (work_loop) { work_loop->release(); work_loop = nullptr; }
}

void AGXG3ServiceRuntime::releaseAfterFamilyStop()
{
    // Native family no longer reads completion memory or owns globalTask.
    perf_counters.free();
    owner->freeStampTables();
    if (contexts_ready) { contexts.free(); contexts_ready = false; }
    statistics.free();
    if (trace_lock) { IOLockFree(trace_lock); trace_lock = nullptr; }
    if (graphics_lock) { IOLockFree(graphics_lock); graphics_lock = nullptr; }
    if (parameter_lock) { IOLockFree(parameter_lock); parameter_lock = nullptr; }
    platform_power.stop();
    resources.free();
}

void AGXG3ServiceRuntime::resetControllerAction(void *context)
{
    static_cast<AGXG3ServiceRuntime *>(context)->resetController();
}

void AGXG3ServiceRuntime::resetController()
{
    UInt32 bucket = resources.configureController(configuration.platformConfiguration(),
        configuration.powerConfiguration(), configuration.powerModel(),
        configuration.performanceConfiguration(), mach_absolute_time());
    statistics.setInitialPowerTarget(bucket);
    AGXG3FirmwareTrace::attach(&firmware, static_cast<volatile UInt32 *>(
        resources.shared()->cpuAddress(AGXG3FirmwareSharedMemory::SharedParameters)));
}

struct ServiceControlSubmission {
    const AGXG3DeviceControlRecord *record;
    UInt32 flags, slot;
};

IOReturn AGXG3ServiceRuntime::controlAction(OSObject *, void *context, void *arguments, void *, void *)
{
    auto self = static_cast<AGXG3ServiceRuntime *>(context);
    auto submit = static_cast<ServiceControlSubmission *>(arguments);
    // Original accelerator8747b44: cancel an armed idle timer or wake from
    // idle power2 before the actual firmware control enqueue. The outer API
    // waits for consumption after leaving this gate, as the retained13 path.
    if ((self->dispatch.debug_flags&0x12)!=0x10) {
        if (self->dispatch.idle_timer_pending) {
            self->dispatch.idle_timer_pending = false;
            self->timers.idleTimer()->cancelTimeout();
        } else if (self->events.power_state==2 && self->owner->idlePowerOff()) {
            self->owner->wake_backend.wake();
        }
        if (!self->owner->idlePowerOff() && !self->dispatch.firmware_busy)
            panic("AGXMetaFirmware::setGFXDeviceBusy(bool): Unimplemented");
    }
    return self->firmware.submitDeviceControl(&self->kick,submit->record,submit->flags,
        &submit->slot,self->owner->eventWaitSeconds());
}

IOReturn AGXG3ServiceRuntime::submitDeviceControl(const AGXG3DeviceControlRecord *record, UInt32 flags)
{
    UInt32 initial = firmware.deviceControlReadIndex();
    ServiceControlSubmission submit = {record,flags,0};
    IOReturn result = firmware.commandGate()->runAction(controlAction,this,&submit);
    if (result || !(flags&2)) return result;
    return firmware.waitForDeviceControl(initial,submit.slot,owner->eventWaitSeconds(),record);
}

bool AGXG3ServiceRuntime::releaseProfileBuffer(IOAccelMemoryMap *mapping)
{
    return perf_counters.releaseBuffer(mapping, execution_ready);
}

void AGXG3ServiceRuntime::updatePerfCounterState(UInt8 active, UInt8 mode, UInt8 flags)
{
    // Original GL874e558 and Metal87650f8 wait on the submitter's event list
    // when sampler54 && (sampler53&2), or when normal synchronous mode is set.
    bool wait = synchronous_submission || (active && (flags&2));
    owner->setSamplerState(active,mode,wait);
    metal.setSamplerState(active,mode,wait);
}

void AGXG3ServiceRuntime::restartForHardwareError(IOAccelChannel2 *channel, const UInt64 *traceIdentifier)
{
    firmware.commandGate()->runAction(restartAction, this, channel, const_cast<UInt64 *>(traceIdentifier));
}

IOReturn AGXG3ServiceRuntime::restartAction(OSObject *, void *context, void *guilty, void *traceIdentifier, void *)
{
    auto self = static_cast<AGXG3ServiceRuntime *>(context);
    auto state = self->messages.faultState();
    state->recovering = true;
    if (!state->reason) state->reason = 1;
    IOLog("AGXG3: Hardware restart reason=%u code=%u channel=%d information=%08x/%08x\n",
        state->reason, state->code, state->channel, state->information[0], state->information[1]);
    if (traceIdentifier)
        IOLog("AGXG3: command_buffer_trace_id=%llu\n", *static_cast<const UInt64 *>(traceIdentifier));
    // Normal8748110: prune client/FIFO state, stop74, repair stamps, reset all
    // queues/task IDs/fences, rebuild controller18, then resume75. Its power
    // cycle branch is disabled by normal143 flags and absent private interface.
    self->owner->pruneForFirmwareRestart(static_cast<IOAccelChannel2 *>(guilty),
        static_cast<IOAccelChannel2 *>(self->events.special_object), !state->firmware_handled);
    self->firmware.stopFirmware(&self->bus, self->events.power_state, self->dispatch.debug_flags);
    ++state->host_restarts;
    self->owner->retireFirmwareStamps();
    self->owner->resetForFirmwareRestart();
    self->resetController();
    if (self->events.power_state == 1)
        self->firmware.resetHardware(&self->bus);
    __asm__ volatile("dmb ish" ::: "memory");
    if (self->events.power_state == 1 &&
        !self->firmware.startFirmware(&self->bus, self->owner->eventWaitSeconds()))
        panic("AGXG3: Failed to reboot the firmware");
    self->owner->signalFirmwareRestartComplete();
    state->reason = 0;
    state->code = UInt32(-1);
    state->information[0] = state->information[1] = 0;
    state->firmware_handled = false;
    state->recovering = false;
    return kIOReturnSuccess;
}
