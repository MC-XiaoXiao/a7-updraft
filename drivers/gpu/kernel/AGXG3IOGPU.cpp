// IOGPUFamily owns the device, event scheduler and client mappings.
// The MMU, power sequence and firmware transport remain G3_B0.
#include "AGXG3IOGPU.h"
#include "AGXG3PlatformPower.h"
#include "AGXG3NativePlatform.h"
#include "AGXG3NativeBus.h"
#include "AGXG3FirmwareTrace.h"
#include "AGXFirmwareKextG3.h"
#include <IOKit/IOLib.h>
#include <mach/kmod.h>
#include <mach/mach_time.h>
#include <mach/vm_param.h>
#include <kern/debug.h>
#include <sys/sysctl.h>

OSDefineMetaClassAndStructors(AGXAcceleratorG3_B0, IOGPU)
OSDefineMetaClassAndStructors(AGXG3EventMachine, IOGPUEventMachine)

extern "C" void agx_gpu_init_events(AGXG3ContextWaitList *);
extern "C" void agx_gpu_signal_error(IOGPUScheduler *, UInt32, SInt32);
extern "C" void agx_gpu_fail_all(IOGPUScheduler *, UInt32);
extern "C" void agx_gpu_fail_queue(IOGPUScheduler *, IOGPUCommandQueue *, UInt32);
extern "C" void agx_gpu_retire_stamps(IOGPUEventMachine *);
extern "C" void agx_gpu_resume_fences(void *);
extern "C" struct sysctl_oid agx_gpu_oid_wired_limit, agx_gpu_oid_rsrc_limit, agx_gpu_oid_enable_pq;
extern "C" AGXG3CommandDescriptor *agx_gpu_find_stamp(IOGPUWorkQueue *, SInt32, UInt32);
extern "C" AGXG3CommandDescriptor *agx_gpu_front(IOGPUWorkQueue *);

// AGXAccelerator restart action 6c831e4: the native iterator holds the
// scheduler mutex from construction through the last queue access.
struct WorkQueueIterator { IOGPUWorkQueue *next; void *lock; };
extern "C" void agx_gpu_begin_queues(WorkQueueIterator *, IOGPUScheduler *);
extern "C" AGXG3WorkQueue *agx_gpu_next_queue(WorkQueueIterator *);
extern "C" void agx_gpu_end_queues(WorkQueueIterator *);

extern "C" uint32_t agxg3_native_event_count(OSObject *events)
{
    return gpuField<UInt32>(events, AGX_EVENT_COUNT);
}

extern "C" void agxg3_native_event_init(OSObject *, AGXG3ContextWaitList *list)
{
    agx_gpu_init_events(list);
}

IOGPUEventMachine *AGXAcceleratorG3_B0::newEventMachine() { return new AGXG3EventMachine; }

void AGXG3EventMachine::writeStamp(SInt32 index, UInt32 *record, UInt32 stamp)
{
    record[0] = stamp;
    record[1] = index;
}

void AGXG3EventMachine::resetBarriers(UInt32 *list) { *list = 0; }
bool AGXG3EventMachine::acceptsBarrierList() { return true; }

void AGXG3EventMachine::appendBarrier(UInt32 *list, SInt32 index, UInt32 stamp)
{
    UInt32 count = *list;
    if (count < gpuField<UInt32>(this, AGX_EVENT_COUNT)) {
        list[1 + count * 2] = stamp;
        list[2 + count * 2] = index;
    }
    *list = count + 1;
}

void AGXG3EventMachine::signalStamp(SInt32 index, UInt32 stamp)
{
    auto owner = gpuField<AGXAcceleratorG3_B0 *>(this, AGX_EVENT_GPU);
    volatile UInt32 *completed = owner->stamps[0];
    if (SInt32(stamp - completed[index]) > 0) {
        completed[index] = stamp;
        owner->stamps[1][index] = completed[index];
    }
    agx_gpu_notify_stamp(this, index, completed[index]);
    agx_gpu_wake_scheduler(owner);
}

IOMemoryDescriptor *AGXAcceleratorG3_B0::completionMemory(UInt32 *offset)
{
    *offset = 0;
    return stamp_memory[0];
}

bool AGXAcceleratorG3_B0::initStamps()
{
    auto space = resources.addressSpace();
    for (UInt32 i = 0; i < 2; ++i) {
        auto &memory = stamp_memory[i];
        memory = IOBufferMemoryDescriptor::withOptions(0x10003, page_size, page_size);
        if (!memory) return false;
        stamps[i] = static_cast<UInt32 *>(memory->getBytesNoCopy());
        bzero(stamps[i], page_size);
        auto region = AGXG3VirtualAddressAllocator::SharedData + i;
        if (memory->prepare() != kIOReturnSuccess ||
            !resources.virtualAddresses()->allocate(region, page_size,
                AGXG3VirtualAddressAllocator::DefaultMappingAlignment, &stamp_range[i]) ||
            !space->mapPage(stamp_range[i].address, memory->getPhysicalAddress(),
                AGXG3VirtualAddressAllocator::regions()[region].page_flags, false))
            panic("AGXk: Failed to prepare timestamp mapping[%u]", i);
    }
    eventMachine()->setStampMemory(stamps[0]);
    return true;
}

bool AGXAcceleratorG3_B0::configureDevice(IOService *provider) { return device.init(provider); }
void AGXAcceleratorG3_B0::stopDevice() {}

UInt64 AGXAcceleratorG3_B0::calculateMemoryCapacity(UInt64 bytes)
{
    return (2 * (bytes / 3) + page_size - 1) & -UInt64(page_size);
}

void AGXAcceleratorG3_B0::getDeviceInfo(void *info)
{
    // AGX slots 192 and 256 (262 on 21H16), with the G3_B0 texture and page geometry.
    gpuField<const char *>(info, 0) = "AGXG3_B0";
    gpuField<UInt64>(info, 8) = 0x404340;
    gpuField<UInt32>(info, 16) = 0;
    gpuField<UInt32>(info, 24) = 128;
    gpuField<UInt64>(info, 32) = gpuField<UInt64>(info, 40) = 0;
    gpuField<UInt64>(info, 48) = UINT64_C(0xd20002000);
    gpuField<UInt32>(info, 56) = PAGE_MASK;
    gpuField<UInt32>(info, 60) = 7;
    gpuField<UInt32>(info, 64) = 0x8000;
    gpuField<UInt32>(info, 68) = gpuField<UInt32>(info, 72) = 8;
    gpuField<UInt32>(info, 76) = 0;
    gpuField<UInt32>(info, 80) |= 0xc0;
    UInt32 timeout = (device.configurationFlags() & 0x10) ? 180 : 5;
    gpuField<UInt32>(info, 84) = timeout;
    gpuField<UInt32>(info, 88) = 2;
    auto &deadline = gpuField<UInt32>(info, 132);
    if (deadline && deadline < 2 * timeout) deadline = 2 * timeout;
}

IOService *AGXAcceleratorG3_B0::probe(IOService *provider, SInt32 *score)
{
    if (!IOService::probe(provider, score)) return nullptr;
    AGXG3PlatformDevice candidate = {};
    if (!candidate.init(provider)) return nullptr;
    AGXG3PlatformPower probe_power = {};
    probe_power.init(provider, &candidate);
    probe_power.start();
    auto registers = agxg3_native_bus(candidate.gpuMapping());
    bool matched = AGXG3StartupConfiguration::readHardwareInformation(&registers, hardware);
    probe_power.stop();
    candidate.free();
    if (!matched) return nullptr;
    *score = 10000;
    return this;
}

void AGXAcceleratorG3_B0::power(bool on)
{
    UInt32 previous = 0;
    agxg3_native_clock_gate(getProvider(), on, 0);
    agxg3_native_power_gate(getProvider(), on, &previous, 0);
    if (kick.fender) {
        fender.setPowered(on);
        if (on) fender.setPowerInterruptEnable(3);
    }
    powered = on;
}

void AGXAcceleratorG3_B0::prepareDeviceControl()
{
    if (!powered) power(true);
}

IOReturn AGXAcceleratorG3_B0::bootAction(OSObject *object, void *, void *, void *, void *)
{
    auto owner = static_cast<AGXAcceleratorG3_B0 *>(object);
    auto &runtime = owner->firmware;
    owner->power(true);
    if (owner->kick.fender) owner->fender.requestPerformanceState(0);
    runtime.resetHardware(&owner->bus);
    runtime.interruptSource(0)->enable();
    if (runtime.interruptCount() == 5) runtime.interruptSource(4)->enable();
    return runtime.startFirmware(&owner->bus, owner->eventWaitSeconds()) ? kIOReturnSuccess : kIOReturnError;
}

static constexpr UInt64 firmwareGuardEnd = UINT64_C(0x10000000000);

bool AGXAcceleratorG3_B0::initFirmware(IOService *provider, const void *payload)
{
    auto task = static_cast<AGXG3Task *>(globalTask());
    if (!contexts.init(&task->context, eventMachine(), &firmware, &kick, eventWaitSeconds()))
        return false;
    contexts_ready = true;
    bus = agxg3_native_bus(device.gpuMapping());
    if (device.fenderMapping()) {
        fender_bus = agxg3_native_bus(device.fenderMapping());
        fender.init(&fender_bus);
        kick.fender = &fender;
    }
    if (!configuration.init(provider, &device, hardware) ||
        !resources.stageFirmware(payload, device.registerRegions())) return false;
    trace_lock = IOLockAlloc();
    if (!trace_lock || !statistics.init(this)) return false;
    statistics.setInitialPowerTarget(resources.configureController(configuration.platformConfiguration(),
        configuration.powerConfiguration(), configuration.powerModel(),
        configuration.performanceConfiguration(), mach_absolute_time()));
    parameter_statistics.lock = IOLockAlloc();
    if (!parameter_statistics.lock || !initStamps() || !initWorkStorage()) return false;
    AGXG3FirmwareEventSink sink = {this, messageFromFirmware};
    loop = IOWorkLoop::workLoop();
    if (!loop || !firmware.init(this, provider, loop, &resources, &sink, &interrupts))
        return false;
    firmware_ready = true;
    grow_loop = IOWorkLoop::workLoop();
    if (!grow_loop) return false;
    grow_source = IOInterruptEventSource::interruptEventSource(this, growAction, nullptr, 0);
    if (!grow_source || grow_loop->addEventSource(grow_source)) return false;
    grow_source->enable();
    auto sw = device.softwareInterrupt();
    firmware.bindPower(kick.fender, device.configurationFlags(),
        reinterpret_cast<volatile UInt32 *>(resources.registerMemory()->cpuAddress(2)
            + (sw->word8 - device.registerRegions()[2].address)), sw->word16);
    UInt32 core = AGXG3FirmwareTrace::registerCore();
    if (!core) return false;
    firmware.configureDiagnostics(statistics.statistics(), trace_lock, core);
    AGXG3FirmwareTrace::attach(&firmware, static_cast<volatile UInt32 *>(
        resources.shared()->cpuAddress(AGXG3FirmwareSharedMemory::SharedParameters)));
    kick.gpu = &bus;
    kick.accelerator = this;
    kick.restart_uninitialized = restartUninitialized;
    kick.idle_poweroff = 1;
    // G3_B0 slots 330/331 map the last GPU page in the device catalog before reset.
    auto guard = IOBufferMemoryDescriptor::withOptions(0, 1, 1);
    if (!guard) return false;
    if (guard->prepare(kIODirectionNone) != kIOReturnSuccess) {
        guard->release();
        return false;
    }
    bzero(guard->getBytesNoCopy(), 1);
    auto space = task->context.space;
    UInt64 bytes = UInt64(1) << space->pageShift();
    UInt64 address = firmwareGuardEnd - bytes;
    space->retainRange(address, bytes);
    space->mapPage(address, guard->getPhysicalAddress(), 0, false);
    space->mapPage(address, guard->getPhysicalAddress(), 0, true);
    firmware_guard = guard;
    return firmware.commandGate()->runAction(bootAction) == kIOReturnSuccess;
}

bool AGXAcceleratorG3_B0::start(IOService *provider)
{
    if (!resources.initDeviceMemory() || !IOGPU::start(provider)) goto failed;
    family_started = true;
    {
        auto matching = serviceMatching("AGXFirmwareKextG3");
        if (!matching) goto failed;
        auto service = waitForMatchingService(matching, UINT64_C(10000000000));
        matching->release();
        if (!service) goto failed;
        auto image = OSDynamicCast(AGXFirmwareKextG3, service);
        const void *payload = nullptr;
        UInt64 length = 0;
        bool ready = image && image->getFirmware(&payload, &length) && initFirmware(provider, payload);
        service->release();
        if (!ready) goto failed;
    }
    contexts.setRunning(true);
    setProperty("MetalPluginClassName", "AGXA7Device");
    agx_gpu_device_started(this);
    registerService();
    return true;
failed:
    unwind(provider);
    return false;
}

IOReturn AGXAcceleratorG3_B0::stopAction(OSObject *object, void *, void *, void *, void *)
{
    auto owner = static_cast<AGXAcceleratorG3_B0 *>(object);
    owner->firmware.stopFirmware(&owner->bus, owner->powered, 0);
    owner->power(false);
    return kIOReturnSuccess;
}

void AGXAcceleratorG3_B0::unwind(IOService *provider)
{
    if (family_started) agx_gpu_device_stopped(this);
    if (firmware_ready) {
        firmware.quiesceInterrupt();
        if (grow_source) {
            grow_source->disable();
            grow_loop->removeEventSource(grow_source);
            grow_source->release();
        }
        if (grow_loop) grow_loop->release();
        if (pending_growth) pending_growth->release();
        if (powered) firmware.commandGate()->runAction(stopAction);
        AGXG3FirmwareTrace::detach();
        firmware.free();
        firmware_ready = false;
    }
    if (loop) { loop->release(); loop = nullptr; }
    if (firmware_guard) {
        auto space = resources.addressSpace();
        UInt64 bytes = UInt64(1) << space->pageShift();
        space->unmapPage(firmwareGuardEnd - bytes);
        space->releaseRange(firmwareGuardEnd - bytes, bytes);
        firmware_guard->complete(kIODirectionNone);
        firmware_guard->release();
        firmware_guard = nullptr;
    }
    if (family_started) {
        freeWorkStorage();
#if !AGX_IOGPU_DARWIN23
        // IOGPU::stop removes dynamic_lwm, wired_lwm_mb and the parent, in that order.
        sysctl_unregister_oid(&agx_gpu_oid_enable_pq);
        sysctl_unregister_oid(&agx_gpu_oid_rsrc_limit);
        sysctl_unregister_oid(&agx_gpu_oid_wired_limit);
#endif
        IOGPU::stop(provider);
        family_started = false;
    }
    for (unsigned i = 0; i < 2; ++i) {
        if (stamp_memory[i]) {
            resources.addressSpace()->unmapPage(stamp_range[i].address);
            resources.virtualAddresses()->deallocate(&stamp_range[i]);
            stamp_memory[i]->complete();
            stamp_memory[i]->release();
            stamp_memory[i] = nullptr;
        }
    }
    if (contexts_ready) { contexts.free(); contexts_ready = false; }
    statistics.free();
    if (parameter_statistics.lock) IOLockFree(parameter_statistics.lock);
    if (trace_lock) { IOLockFree(trace_lock); trace_lock = nullptr; }
    resources.free();
}

void AGXAcceleratorG3_B0::stop(IOService *provider) { unwind(provider); }

void AGXAcceleratorG3_B0::free()
{
    device.free();
    IOGPU::free();
}

IOReturn AGXAcceleratorG3_B0::configureReport(IOReportChannelList *channels,
    IOReportConfigureAction action, void *result, void *destination)
{
    return statistics.configureReport(channels, action, result, destination);
}

IOReturn AGXAcceleratorG3_B0::updateReport(IOReportChannelList *channels,
    IOReportUpdateAction action, void *result, void *destination)
{
    if (firmware_ready) firmware.processStatistics();
    return statistics.updateReport(channels, action, result, destination);
}

void AGXAcceleratorG3_B0::messageFromFirmware(void *context, const AGXG3FirmwareEvent *event)
{
    auto owner = static_cast<AGXAcceleratorG3_B0 *>(context);
    auto words = event->words;
    auto scheduler = gpuField<IOGPUScheduler *>(owner, AGX_GPU_SCHEDULER);
    switch (event->type) {
    case 1:
        for (unsigned i = 0; i < 4; ++i) {
            for (UInt32 mask = words[i]; mask; mask &= mask - 1) {
                UInt32 index = 32 * i + __builtin_ctz(mask);
                agx_gpu_notify_stamp(owner->eventMachine(), index, owner->stamps[0][index]);
            }
        }
        agx_gpu_wake_scheduler(owner);
        break;
    case 4:
        IOLog("AGXG3: Firmware fault event channel=%d code=%u record="
              "%08x %08x %08x %08x %08x %08x %08x %08x %08x %08x %08x\n",
            SInt32(words[2]), words[5], event->type,
            words[0], words[1], words[2], words[3], words[4],
            words[5], words[6], words[7], words[8], words[9]);
        if (!owner->recovering) {
            owner->firmware_handled = words[3] != 0;
            agx_gpu_signal_error(scheduler, 1, SInt32(words[2]));
        }
        break;
    case 7: {
        auto manager = AGXG3ParameterManagement::fromHardwareBinding(owner->parameter_ids.lookup(words[1]));
        if (!manager) {
            IOLog("AGXG3: Firmware PB grow requested unknown parameter %u\n", words[1]);
            break;
        }
        manager->retain();
        if (owner->pending_growth) owner->pending_growth->release();
        owner->pending_growth = manager;
        owner->growth_args[0] = words[0];
        owner->growth_args[1] = words[2];
        owner->grow_source->interruptOccurred(nullptr, nullptr, 0);
        break;
    }
    case 8: {
        if (words[0] > 1) panic("AGXG3: ChannelError of unknown type (%u)", words[0]);
        owner->statistics.noteChannelError(words[0], words[1]);
        WorkQueueIterator iterator;
        agx_gpu_begin_queues(&iterator, scheduler);
        while (auto work = agx_gpu_next_queue(&iterator)) {
            auto descriptor = agx_gpu_find_stamp(work, words[2], words[3]);
            if (!descriptor) continue;
            auto submission = gpuField<OSObject *>(descriptor, AGX_DESCRIPTOR_SUBMISSION);
            gpuField<UInt32>(submission, AGX_SUBMISSION_STATUS) = words[0] ? 14 : 13;
            break;
        }
        agx_gpu_end_queues(&iterator);
        AGXG3DeviceControlRecord response = {{13, words[1],
            UInt32(owner->contexts.contextForChannel(words[2])), words[3], 0}};
        owner->firmware.submitDeviceControlSync(&owner->kick, &response, 1, owner->eventWaitSeconds());
        break;
    }
    }
}

void AGXAcceleratorG3_B0::growAction(OSObject *object, IOInterruptEventSource *, int)
{
    auto gpu = static_cast<AGXAcceleratorG3_B0 *>(object);
    auto manager = gpu->pending_growth;
    if (!manager) return;
    UInt32 args[] = {gpu->growth_args[0], gpu->growth_args[1]};
    gpu->pending_growth = nullptr;
    auto head = manager->growImmediately();
    AGXG3DeviceControlRecord reply = {{12, head, manager->immediatePreviousTailMETA(), args[0], args[1]}};
    gpu->firmware.submitDeviceControlSync(&gpu->kick, &reply, 1, gpu->eventWaitSeconds());
    manager->release();
}

void AGXAcceleratorG3_B0::restartUninitialized(void *context)
{
    auto gpu = static_cast<AGXAcceleratorG3_B0 *>(context);
    restartAction(gpu, gpu->invalid_queue, gpu, nullptr, nullptr);
}

IOReturn AGXAcceleratorG3_B0::restartAction(OSObject *object, void *work, void *cycle, void *, void *)
{
    auto gpu = static_cast<AGXAcceleratorG3_B0 *>(object);
    auto guilty = static_cast<AGXG3WorkQueue *>(work);
    auto scheduler = gpuField<IOGPUScheduler *>(gpu, AGX_GPU_SCHEDULER);
    gpu->recovering = true;
    agx_gpu_fail_all(scheduler, 5);
    if (guilty != gpu->invalid_queue && !gpu->firmware_handled && agx_gpu_front(guilty)) {
        UInt32 reason = gpuField<UInt32>(scheduler, AGX_SCHEDULER_REASON);
        agx_gpu_fail_queue(scheduler, guilty->commands(), reason - 2 < 3 ? 2 : 3);
    }
    gpu->firmware.stopFirmware(&gpu->bus, gpu->powered, 0);
    if (cycle) {
        gpu->power(false);
        gpu->power(true);
    }
    agx_gpu_retire_stamps(gpu->eventMachine());
    // Both engines share one PB and timestamp queue. Inactive queues also
    // lose their hardware state when the G3 controller restarts.
    IOLockLock(gpu->parameter_statistics.lock);
    AGXG3CommandQueue *queue;
    LIST_FOREACH(queue, &gpu->queues, queue_link) queue->resetForFirmwareRestart();
    IOLockUnlock(gpu->parameter_statistics.lock);
    gpu->statistics.setInitialPowerTarget(gpu->resources.configureController(
        gpu->configuration.platformConfiguration(), gpu->configuration.powerConfiguration(),
        gpu->configuration.powerModel(), gpu->configuration.performanceConfiguration(), mach_absolute_time()));
    AGXG3FirmwareTrace::attach(&gpu->firmware, static_cast<volatile UInt32 *>(
        gpu->resources.shared()->cpuAddress(AGXG3FirmwareSharedMemory::SharedParameters)));
    gpu->firmware.resetHardware(&gpu->bus);
    __asm__ volatile("dmb ish" ::: "memory");
    if (!gpu->firmware.startFirmware(&gpu->bus, gpu->eventWaitSeconds()))
        panic("AGXG3: Failed to reboot the firmware");
    agx_gpu_resume_fences(gpuField<void *>(gpu, AGX_GPU_FENCES));
    gpu->firmware_handled = false;
    gpu->recovering = false;
    return kIOReturnSuccess;
}

void AGXG3FirmwareInterruptDispatch::action(OSObject *object, IOInterruptEventSource *source, int)
{
    auto owner = static_cast<AGXAcceleratorG3_B0 *>(object);
    auto &runtime = owner->firmware;
    int index = source->getIntIndex();
    if (index >= 1 && index <= 3) {
        runtime.fenderController()->ackPowerInterrupt();
        return;
    }
    if (index == 0 && runtime.useGPC()) return;
    runtime.acknowledgeInterrupt(&owner->bus, owner->powered);
    AGXG3FirmwareEventSink sink = {owner, AGXAcceleratorG3_B0::messageFromFirmware};
    runtime.processFirmwareEvents(&sink);
    runtime.processDiagnostics();
}

extern "C" kern_return_t a7_gpu_start(kmod_info_t *, void *) { return KERN_SUCCESS; }
extern "C" kern_return_t a7_gpu_stop(kmod_info_t *, void *) { return KERN_FAILURE; }
extern "C" {
KMOD_EXPLICIT_DECL(com.apple.AGXG3, "1.0.0", a7_gpu_start, a7_gpu_stop)
}
