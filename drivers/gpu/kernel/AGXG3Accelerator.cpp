#include "AGXG3Accelerator.h"
#include "AGXG3Allocation.h"
#include "AGXG3MemoryMap.h"
#include "AGXG3Resource.h"
#include "AGXG3Task.h"
#include "AGXG3EventMachine.h"
#include "AGXG3Shared.h"
#include "AGXG3FirmwareResources.h"
#include "AGXG3ContextManager.h"
#include "AGXG3Wake.h"
#include "AGXG3TimeStampQueue.h"
#include "AGXG3FastRenderTarget.h"
#include <libkern/OSAtomic.h>
#include <sys/kdebug_kernel.h>
#include <sys/proc.h>
#include <kern/debug.h>
#include <mach/vm_param.h>

OSDefineMetaClassAndAbstractStructors(AGXG3Accelerator, IOGraphicsAccelerator2)

// G3 slot 202 / G4P slot 204. Divide before doubling, including at UINT64_MAX.
UInt64 AGXG3Accelerator::calculateMemoryCapacity(UInt64 bytes)
{
    return (2 * (bytes / 3) + page_size - 1) & -UInt64(page_size);
}

UInt64 AGXG3Accelerator::firmwareEngineParametersGPU(UInt32 engine) const
{
    return firmware_resources->shared()->gpuAddress(AGXG3FirmwareSharedMemory::TAParameters + engine);
}

const UInt32 *AGXG3Accelerator::firmwareChannelContexts() const
{
    return context_manager->channelContexts();
}

bool AGXG3Accelerator::initContextManagement(AGXG3FirmwareRuntime *runtime,
    const AGXG3FirmwareKick *kick, UInt32 intervalSeconds)
{
    return context_manager->init(static_cast<AGXG3Task *>(globalTask())->contextTask(),
        familyEventMachine(), runtime, kick, intervalSeconds);
}

void AGXG3Accelerator::lockFamilyAccess()
{
    OSIncrementAtomic(familyLockUsers());
    IOLockLock(familyLock());
    OSDecrementAtomic(familyLockUsers());
    retainedNativeMethod_168();
}

bool AGXG3Accelerator::tryLockFamilyAccess()
{
    if (!IOLockTryLock(familyLock())) return false;
    retainedNativeMethod_168();
    return true;
}

void AGXG3Accelerator::unlockFamilyAccess()
{
    retainedNativeMethod_169();
    IOLockUnlock(familyLock());
}

void AGXG3Accelerator::configurePowerManagement(AGXG3Wake *backend, UInt8 requested, bool enabled)
{
    power_management = backend;
    requested_power = requested;
    client_access_enabled = enabled;
    context_manager->setRunning(enabled);
}

IOReturn AGXG3Accelerator::setPowerState(unsigned long state, IOService *)
{
    return power_management->requestPowerState(state, &requested_power);
}

void AGXG3Accelerator::completePowerOff()
{
    power_management->completePowerOff(&requested_power);
}

void AGXG3Accelerator::stopForIdle()
{
    power_management->stopIfIdle(1, &requested_power);
}

void AGXG3Accelerator::signalRetiredFirmwareWork()
{
    fenceCompletionSource()->interruptOccurred(nullptr, nullptr, 0);
}

void AGXG3Accelerator::resetTaskContextsForFirmwareRestart()
{
    for (auto task = firstTask(); task;) {
        auto next = task->nextInFamily();
        context_manager->resetTaskForFirmwareRestart(static_cast<AGXG3Task *>(task)->contextTask());
        task = next;
    }
}

void AGXG3Accelerator::setClientAccessEnabled(bool enabled)
{
    OSIncrementAtomic(familyLockUsers());
    IOLockLock(familyLock());
    OSDecrementAtomic(familyLockUsers());
    // The two original family hooks only perform optional native tracing.
    retainedNativeMethod_168();
    client_access_enabled = enabled;
    context_manager->setRunning(enabled);
    if (enabled)
        IOLockWakeup(familyLock(), &client_access_enabled, false);
    retainedNativeMethod_169();
    IOLockUnlock(familyLock());
}

void AGXG3Accelerator::waitForClientAccess(UInt32 processID, UInt64 identifier, UInt32 kind)
{
    if (client_access_enabled)
        return;
    char name[36] = {};
    if (SInt32(processID) > 0) {
        proc_name(processID, name, sizeof(name));
        name[35] = 0;
    }
    if (agx13_family_trace_flags)
        kernel_debug(0x85020080, processID, identifier, kind, 0, 0);
    if (device_configuration_flags & 0x800)
        panic("AGXk: pid=%u name=%s panicking due to submission while the GPU is powered off!", processID, name);
    do {
        retainedNativeMethod_169();
        IOLockSleep(familyLock(), &client_access_enabled, THREAD_UNINT);
        retainedNativeMethod_168();
    } while (!client_access_enabled);
    if (agx13_family_trace_flags)
        kernel_debug(0x85020084, processID, identifier, kind, 0, 0);
}

void AGXG3Accelerator::configureFences(const AGXG3FenceEnvironment *inputs, UInt32 mode)
{
    fence_environment = *inputs;
    fence_environment.events = eventMachine();
    fence_mode = mode;
    fence_manager.init(&fence_environment);
}

void AGXG3Accelerator::freeFences()
{
    fence_manager.free();
}

struct FenceSubmission {
    AGXG3FenceChannel *channel;
    UInt32 write;
    UInt8 suppress;
};

IOReturn AGXG3Accelerator::submitFenceAction(OSObject *, void *accelerator, void *arguments, void *, void *)
{
    auto owner = static_cast<AGXG3Accelerator *>(accelerator);
    auto args = static_cast<FenceSubmission *>(arguments);
    owner->fence_manager.submit(args->channel, args->write, args->suppress);
    return 0;
}

IOReturn AGXG3Accelerator::submitFirmwareChannel(AGXG3FenceChannel *channel, UInt32 write, UInt8 suppress)
{
    FenceSubmission arguments = {channel, write, suppress};
    return fence_environment.gate->runAction(submitFenceAction, this, &arguments);
}

bool AGXG3Accelerator::initFirmwareChannelStorage(UInt32 depth)
{
    UInt64 ringBytes = 96+4*UInt64(UInt32(9*depth));
    if (!channel_storage[0].init(this, 128, 7)
        || !channel_storage[1].init(this, ringBytes, 6)) {
        freeFirmwareChannelStorage();
        return false;
    }
    return true;
}

void AGXG3Accelerator::freeFirmwareChannelStorage()
{
    channel_storage[0].free();
    channel_storage[1].free();
}

bool AGXG3Accelerator::initFirmwareTimestampStorage()
{
    return timestamp_storage.init(this, 12, 7);
}

void AGXG3Accelerator::freeFirmwareTimestampStorage()
{
    timestamp_storage.free();
}

AGXG3TimeStampQueue *AGXG3Accelerator::newTimeStampQueue(bool force)
{
    return AGXG3TimeStampQueue::withStorage(&timestamp_storage, force);
}

AGXG3FastRenderTarget *AGXG3Accelerator::newFastRenderTarget()
{
    return new AGXG3FastRenderTarget;
}

bool AGXG3Accelerator::initFirmwareWorkStorage(UInt32 requestedTA, UInt32 barriers, bool force)
{
    const UInt64 units[4] = {1408, 64, 64, 64};
    for (unsigned i = 0; i < 4; ++i) {
        if (!work_pools[i].init(this, units[i], i == BarrierWork ? barriers : requestedTA)
            || !work_pools[i].prepare()) {
            freeFirmwareWorkStorage();
            return false;
        }
        work_pools_prepared |= UInt32(1)<<i;
    }
    if (!initFirmwareCommandStream(work_pools[TAWork].slotCount(), force)) {
        freeFirmwareWorkStorage();
        return false;
    }
    return true;
}

void AGXG3Accelerator::freeFirmwareWorkStorage()
{
    freeFirmwareCommandStream();
    for (unsigned i = 0; i < 4; ++i) {
        if (work_pools_prepared & (UInt32(1)<<i))
            work_pools[i].complete();
        work_pools[i].free();
    }
    work_pools_prepared = 0;
}

bool AGXG3Accelerator::initFirmwareCommandStream(UInt32 slots, bool force)
{
    ta_command_stream.init(this, 1, force);
    if (!ta_command_stream.allocate(256, slots)) {
        ta_command_stream.free();
        return false;
    }
    if (!ta_command_stream.prepare()) {
        ta_command_stream.free();
        return false;
    }
    ta_command_stream_ready = true;
    return true;
}

bool AGXG3Accelerator::initRenderFirmwareWorkStorage(UInt32 normal, UInt32 standalone, bool force)
{
    const UInt64 units[2] = {2240, 1600};
    const UInt32 requested[2] = {normal, standalone};
    for (unsigned i = 0; i < 2; ++i) {
        if (!render_work_pools[i].init(this, units[i], requested[i])
            || !render_work_pools[i].prepare()) {
            freeRenderFirmwareWorkStorage();
            return false;
        }
        render_work_pools_prepared |= UInt32(1)<<i;
    }
    render_command_stream.init(this, 0, force);
    if (!render_command_stream.allocate(448, render_work_pools[0].slotCount()+render_work_pools[1].slotCount())
        || !render_command_stream.prepare()) {
        render_command_stream.free();
        freeRenderFirmwareWorkStorage();
        return false;
    }
    render_command_stream_ready = true;
    return true;
}

void AGXG3Accelerator::freeRenderFirmwareWorkStorage()
{
    if (render_command_stream_ready) {
        render_command_stream.complete();
        render_command_stream.free();
        render_command_stream_ready = false;
    }
    for (unsigned i = 0; i < 2; ++i) {
        if (render_work_pools_prepared & (UInt32(1)<<i))
            render_work_pools[i].complete();
        render_work_pools[i].free();
    }
    render_work_pools_prepared = 0;
}

void AGXG3Accelerator::freeFirmwareCommandStream()
{
    if (ta_command_stream_ready) {
        ta_command_stream.complete();
        ta_command_stream.free();
        ta_command_stream_ready = false;
    }
}

void AGXG3Accelerator::configureCommandBuffers(UInt32 waitCount, IOOptionBits cacheMode)
{
    command_wait_count = waitCount;
    command_cache_mode = cacheMode;
}

IOAccelShared2 *AGXG3Accelerator::newShared() { return AGXG3Shared::create(command_wait_count); }

bool AGXG3Accelerator::configureDevice(IOService *provider)
{
    bool result = platform_device.init(provider);
    // Normal A7/B0 flags; debug boot-argument policy remains separate.
    device_configuration_flags = 0x143;
    return result;
}

void AGXG3Accelerator::getDeviceInfo(IOAccelDeviceInfo13 *info)
{
    agxg3_device_info(info, device_configuration_flags,
                      (platform_device.configurationFlags() & 0x10) != 0);
}

const AGXG3PlatformDevice *AGXG3Accelerator::platformDevice() const { return &platform_device; }

void AGXG3Accelerator::free()
{
    parameter_ids.free();
    freeFences();
    freeFirmwareTimestampStorage();
    freeFirmwareChannelStorage();
    freeRenderFirmwareWorkStorage();
    freeFirmwareWorkStorage();
    platform_device.free();
    IOGraphicsAccelerator2::free();
}

void AGXG3Accelerator::configureMemoryFactories(AGXG3FirmwareResources *resources,
    AGXG3ContextManager *manager, IOOptionBits tableCacheMode, UInt8 gpuPageShift)
{
    firmware_resources = resources;
    context_manager = manager;
    table_cache_mode = tableCacheMode;
    gpu_page_shift = gpuPageShift;
}

void AGXG3Accelerator::configureEventMachine(IOMemoryDescriptor *memory,
    const AGXG3EventMachineState *state)
{
    completion_memory = memory;
    event_state = state;
}

IOMemoryDescriptor *AGXG3Accelerator::completionMemory(UInt32 *byteOffset)
{
    *byteOffset = 0;
    return completion_memory;
}

IOAccelEventMachine2 *AGXG3Accelerator::newEventMachine()
{
    return AGXG3EventMachine::create(event_state);
}

IOAccelTask *AGXG3Accelerator::createTask()
{
    return AGXG3Task::withAccelerator(this, familyEventMachine(), firmware_resources->sharedTables(),
                                    context_manager, table_cache_mode, gpu_page_shift);
}

IOAccelMemory *AGXG3Accelerator::newMemory() { return AGXG3Allocation::create(); }

IOAccelTask *AGXG3Accelerator::createGlobalTask()
{
    return AGXG3Task::withFirmwareResources(this, familyEventMachine(), firmware_resources, context_manager);
}

IOAccelResource2 *AGXG3Accelerator::newResource()
{
    return AGXG3Resource::create(gpuPageBytes());
}

IOAccelMemoryMap *AGXG3Accelerator::newMemoryMap() { return AGXG3MemoryMap::create(); }

SInt32 AGXG3Accelerator::firmwareContextForChannel(UInt32 channel) const
{
    return context_manager->contextForChannel(channel);
}
