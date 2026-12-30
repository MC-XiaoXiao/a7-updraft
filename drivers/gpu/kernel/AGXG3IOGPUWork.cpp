#include "AGXG3IOGPU.h"
#include "AGXG3FirmwareImage.h"
#include <IOKit/IOLib.h>
#include <kern/task.h>
#include <kern/debug.h>
#include <mach/vm_param.h>

OSDefineMetaClassAndStructors(AGXG3WorkResource, OSObject)
OSDefineMetaClassAndStructors(AGXG3CommandDescriptor, IOGPUCommandDescriptor)
OSDefineMetaClassAndStructors(AGXG3WorkQueue, IOGPUWorkQueue)
OSDefineMetaClassAndStructors(AGXG3Scheduler, IOGPUScheduler)

extern "C" AGXG3Allocation *agx_gpu_alloc(IOGPU *, task_t, void *, void *, UInt32, UInt64);
extern "C" AGXG3Allocation *agx_gpu_with_descriptor(IOGPU *, void *, IOMemoryDescriptor *);
extern "C" void agx_gpu_private_memory(IOGPUMemory *);
extern "C" bool agx_gpu_add_object(IOGPUCommandDescriptor *, OSObject *);
extern "C" bool agx_gpu_add_memory(IOGPUCommandDescriptor *, IOGPUMemory *);
extern "C" void agx_gpu_set_priority(IOGPUWorkQueue *, UInt32);

AGXG3Allocation *AGXG3Allocation::withOptions(IOGPU *gpu, task_t task, void *a, void *b,
    UInt32 options, UInt64 length, bool)
{
    auto memory = agx_gpu_alloc(gpu, task, a, b, options, length);
    if (memory) agx_gpu_private_memory(memory);
    return memory;
}

AGXG3Allocation *AGXG3Allocation::withDescriptor(IOGPU *gpu, void *client, IOMemoryDescriptor *backing)
{
    return agx_gpu_with_descriptor(gpu, client, backing);
}

void AGXG3Task::publishPageTables()
{
    gpuField<AGXAcceleratorG3_B0 *>(this, AGX_TASK_GPU)->contexts.publishTask(&context);
}

AGXG3WorkResource *AGXG3WorkResource::newKernelResource(IOGPU *gpu, IOGPUDevice *device,
    UInt64 length, UInt32 options, UInt32 region, UInt32 cache)
{
    auto task = device ? gpuField<IOGPUTask *>(device, AGX_DEVICE_TASK) : gpu->globalTask();
    auto allocation = AGXG3Allocation::withOptions(gpu, kernel_task, nullptr, nullptr,
        cache | 0x63, (length + PAGE_MASK) & ~UInt64(PAGE_MASK), false);
    if (!allocation) return nullptr;
    if (options & 0x200000) allocation->mode() = 3;
    auto map = allocation->getMemoryMap(task, (UInt64(region) << 32) | 7);
    allocation->release();
    if (!map) return nullptr;
    auto resource = new AGXG3WorkResource;
    resource->init();
    resource->mapping = map;
    for (auto &wait : resource->events) gpu->eventMachine()->initializeEvents(&wait);
    return resource;
}

UInt64 AGXG3WorkResource::kernelAddress(UInt32)
{
    auto allocation = static_cast<AGXG3Allocation *>(mapping->memoryObject());
    return reinterpret_cast<UInt64>(static_cast<IOBufferMemoryDescriptor *>(
        allocation->memoryDescriptor())->getBytesNoCopy());
}

bool AGXG3WorkResource::prepare()
{
    if (!mapping->prepare()) return false;
    ++uses;
    return true;
}

void AGXG3WorkResource::complete()
{
    mapping->complete();
    --uses;
}

void AGXG3WorkResource::beginChannelUse(IOGPUChannel *channel, bool write)
{
    if (write) channel->includeEvent(&events[1]);
}

void AGXG3WorkResource::endChannelUse(IOGPUChannel *channel)
{
    channel->includeEvent(&events[0]);
}

void AGXG3WorkResource::free()
{
    mapping->release();
    OSObject::free();
}

void AGXG3CommandDescriptor::attach(IOGPUMemoryMap *map)
{
    agx_gpu_add_object(this, map);
    agx_gpu_add_memory(this, map->memoryObject());
}

IOGPUScheduler *AGXAcceleratorG3_B0::newScheduler() { return new AGXG3Scheduler; }

IOGPUWorkQueue *AGXG3Scheduler::workQueueForChannel(SInt32 channel)
{
    if (channel == 128)
        return gpuField<AGXAcceleratorG3_B0 *>(this, AGX_SCHEDULER_GPU)->invalid_queue;
    return IOGPUScheduler::workQueueForChannel(channel);
}

bool AGXAcceleratorG3_B0::initWorkStorage()
{
    constexpr UInt32 depth = 36;
    if (!storage[0].init(this, 128, 7) || !storage[1].init(this, 96 + 36 * depth, 6) ||
        !storage[2].init(this, 12, 7)) return false;
    const UInt32 units[] = {1408, 64, 64, 64, 2240, 1600};
    for (auto &pool : pools) {
        if (!pool.init(this, units[prepared_pools], 3 * depth) || !pool.prepare()) return false;
        ++prepared_pools;
    }
    for (auto &stream : streams) {
        bool render = prepared_streams != 0;
        stream.init(this, render ? 0 : 1, false);
        if (!stream.allocate(render ? 448 : 256, render ? pools[4].slotCount() + pools[5].slotCount()
                                                      : pools[0].slotCount()) || !stream.prepare())
            return false;
        ++prepared_streams;
    }
    if (!cl_storage.init(this, depth, false) || !parameter_ids.init(eventMachine())) return false;
    auto shared = resources.shared();
    auto a = stamp_range[0].address, b = stamp_range[1].address;
    submission.channel_contexts = contexts.channelContexts();
    ta_config = {a, b, shared->gpuAddress(AGXG3FirmwareSharedMemory::TAParameters), false, 0, 0};
    render_config = {a, b, shared->gpuAddress(AGXG3FirmwareSharedMemory::TAParameters + 1), false, 0, 0};
    cl_config = {a, b, shared->gpuAddress(AGXG3FirmwareSharedMemory::TAParameters + 2),
                 cl_storage.recordPool(), cl_storage.commandStream(), false, 0, 0};
    invalid_queue = new AGXG3WorkQueue;
    return invalid_queue->initChannels(this, nullptr, 0, -1);
}

void AGXAcceleratorG3_B0::freeWorkStorage()
{
    if (invalid_queue) { invalid_queue->release(); invalid_queue = nullptr; }
    parameter_ids.free();
    cl_storage.free();
    while (prepared_streams) streams[--prepared_streams].complete();
    for (auto &stream : streams) stream.free();
    while (prepared_pools) pools[--prepared_pools].complete();
    for (auto &pool : pools) pool.free();
    for (auto &store : storage) store.free();
}

extern "C" AGXG3CommandDescriptor *agx_gpu_front(IOGPUWorkQueue *);
#if AGX_IOGPU_DARWIN23
static_assert(sizeof(AGXG3WorkQueue) == AGX_AGXWorkQueue_BYTES);
#else
static_assert(sizeof(AGXG3WorkQueue) == AGX_IOGPUWorkQueue_BYTES);
#endif
static_assert(sizeof(AGXG3Scheduler) == AGX_IOGPUScheduler_BYTES);

bool AGXG3WorkQueue::initChannels(AGXAcceleratorG3_B0 *gpu, IOGPUCommandQueue *queue,
                                  UInt32 depth, SInt32 lane)
{
    if (!initWorkQueue(gpu, queue, depth)) return false;
    if (!queue) return true; // Scheduler's channel 128 has no hardware ring.
    AGXG3ChannelOptions options = {gpuField<UInt32>(queue, AGX_QUEUE_PID), 0, depth, 144,
        depth * 144, false, UInt8(lane), commands()->timestamps->gpuAddress()};
    if (lane == 2) {
        auto cl = new AGXG3CLChannel;
        first() = cl;
        return cl->initWorkChannel(gpu, &options, &gpu->cl_config, &gpu->submission);
    }
    auto ta = new AGXG3TAChannel;
    first() = ta;
    if (!ta->initWorkChannel(gpu, &options, &gpu->ta_config, &gpu->submission)) return false;
    options.firmware_lane = 1;
    auto render = new AGXG3RenderChannel;
    second() = render;
    return render->initWorkChannel(gpu, &options, &gpu->render_config, &gpu->submission);
}

void AGXG3WorkQueue::free()
{
    if (first()) first()->release();
    if (second()) second()->release();
    IOGPUWorkQueue::free();
}

void AGXG3WorkQueue::setChannelPriority(UInt32 priority)
{
    static const UInt32 schedulerPriority[] = AGX_WORK_PRIORITIES;
    if (first()) first()->setPriority(priority == 5 ? 0 : priority, 0, 0);
    if (second()) second()->setPriority(priority == 5 ? 0 : priority, 0, 0);
    agx_gpu_set_priority(this, schedulerPriority[priority]);
}

void AGXG3WorkQueue::publishWrites(const AGXG3ChannelWrites *writes)
{
    if (second()) {
        if (writes->ta != UINT32_MAX) first()->publishWrite(writes->ta);
        if (writes->render != UINT32_MAX) second()->publishWrite(writes->render);
    } else if (writes->compute != UINT32_MAX) {
        first()->publishWrite(writes->compute);
    }
}

void AGXG3WorkQueue::retireChannels()
{
    if (second())
        commands()->owner()->eventMachine()->retireEvents(
            static_cast<AGXG3RenderChannel *>(second())->taDependencies());
}

void AGXG3WorkQueue::resetChannels()
{
    if (first()) first()->resetForFirmwareRestart();
    if (second()) second()->resetForFirmwareRestart();
    setChannelPriority(commands()->priority);
}

IOGPUChannel *AGXG3WorkQueue::faultChannel()
{
    if (!second()) return first();
    auto front = agx_gpu_front(this);
    if (front && front->engine == 1) {
        auto stamp = reinterpret_cast<UInt32 *>(front->ta.words + 10);
        if (SInt32(stamp[0] - commands()->owner()->stamps[0][stamp[1]]) > 0) return first();
    }
    return second();
}

void AGXG3WorkQueue::restart()
{
    auto gpu = gpuField<AGXAcceleratorG3_B0 *>(this, AGX_WORK_QUEUE_GPU);
    gpu->firmware.commandGate()->runAction(AGXAcceleratorG3_B0::restartAction, this);
}

void AGXG3WorkQueue::dispatch(IOGPUCommandDescriptor *command)
{
    auto gpu = gpuField<AGXAcceleratorG3_B0 *>(this, AGX_WORK_QUEUE_GPU);
    gpu->firmware.commandGate()->runAction(submitAction, this, command);
}

IOReturn AGXG3WorkQueue::submitAction(OSObject *object, void *work, void *command, void *, void *)
{
    auto gpu = static_cast<AGXAcceleratorG3_B0 *>(object);
    auto queue = static_cast<AGXG3WorkQueue *>(work);
    auto descriptor = static_cast<AGXG3CommandDescriptor *>(command);
    auto task = static_cast<AGXG3Task *>(queue->commands()->task());
    auto bind = [&](AGXG3Channel *channel, void *image, UInt32 offset) {
        channel->setSurfaceFence(descriptor->surface_fence);
        gpuField<UInt32>(image, offset) = gpu->contexts.acquire(&task->context, channel->channelIndex());
    };
    AGXG3ChannelWrites writes;
    if (descriptor->engine == 3) {
        bind(queue->first(), &descriptor->compute, 344);
        queue->first()->submitHardwareWork(descriptor);
        writes.compute = queue->first()->firmwareWrite();
        queue->publishWrites(&writes);
    } else {
        auto render = queue->second();
        if (descriptor->engine == 1) bind(queue->first(), &descriptor->ta, 636);
        bind(render, &descriptor->render, 1152);
        render->submitHardwareWork(descriptor);
        writes.ta = UINT32_MAX;
        writes.render = render->firmwareWrite();
        queue->publishWrites(&writes);
        // G3 needs the already published 3D barrier's ring position in TA.
        if (descriptor->engine == 1) {
            gpuField<UInt32>(&descriptor->ta, 644) =
                agxg3_firmware_meta_address(render->firmwareMetadataGPU(), 0, false);
            gpuField<UInt32>(&descriptor->ta, 648) = render->firstRenderBarrierWrite();
            queue->first()->submitHardwareWork(descriptor);
            writes.render = UINT32_MAX;
            writes.ta = queue->first()->firmwareWrite();
            queue->publishWrites(&writes);
        }
    }
    return kIOReturnSuccess;
}
