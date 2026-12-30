// 20H392 AGXCommandQueue[24,33] and AGXAllocationList2[15]. The family
// owns the namespace lock across lookup and references each segment shmem.
#include "AGXG3IOGPU.h"
#include <IOKit/IOLib.h>
#include <IOKit/IOKernelReporters.h>
#include <libkern/OSAtomic.h>
#include <kern/task.h>
#include <mach/mach_time.h>
#include <mach/vm_param.h>

OSDefineMetaClassAndStructors(AGXG3CommandQueue, IOGPUCommandQueue)
OSDefineMetaClassAndStructors(AGXG3SegmentResourceList, IOGPUSegmentResourceList)

extern "C" bool agx_gpu_init_set(IOGPUResourceSet *, UInt64);
extern "C" AGXG3Resource *agx_gpu_lookup_resource(IOGPUDevice *, UInt32);
extern "C" void *agx_gpu_resource_surface(IOGPUResource *);

struct IOGPUResourceGroups {
    UInt64 identifier;
    UInt32 data[5], count;
    struct Group {
        UInt32 handles[6];
        UInt32 data[6];
        UInt16 usage[6], reserved, count;
    } groups[];
};
static_assert(sizeof(IOGPUResourceGroups) == 32 && sizeof(IOGPUResourceGroups::Group) == 64);
#if AGX_IOGPU_DARWIN23
static_assert(sizeof(IOGPUResourceGroups) == AGX_RESOURCE_GROUPS_BYTES);
static_assert(sizeof(IOGPUResourceGroups::Group) == AGX_RESOURCE_GROUP_BYTES);
static_assert(sizeof(AGXG3SegmentResourceList) == AGX_AGXAllocationList2_BYTES);
static_assert(sizeof(AGXG3Resource) == AGX_AGXResource_BYTES);
#else
static_assert(sizeof(AGXG3SegmentResourceList) == 128);
static_assert(sizeof(AGXG3Resource) == 320);
#endif

IOGPUCommandQueue *AGXAcceleratorG3_B0::newCommandQueue() { return new AGXG3CommandQueue; }

IOGPUSegmentResourceList *AGXG3CommandQueue::newSegmentResourceList(IOGPUDevice *device,
    const IOGPUResourceGroups *groups, IOGPUDeviceShmem *memory)
{
    AGXG3SegmentResourceList *list;
    if (gpuField<UInt32>(this, AGX_QUEUE_DEPTH) <= 1 && cached) {
        list = cached;
        cached = nullptr;
    } else {
        list = new AGXG3SegmentResourceList;
    }
    if (!list->initWithResources(device, groups, memory)) {
        list->release();
        return nullptr;
    }
    return list;
}

void AGXG3CommandQueue::recycleSegmentResourceList(IOGPUSegmentResourceList *list)
{
    if (gpuField<UInt32>(this, AGX_QUEUE_DEPTH) <= 1) {
        cached = static_cast<AGXG3SegmentResourceList *>(list);
        cached->retain();
        cached->recycle();
    }
}

void AGXG3CommandQueue::free()
{
    if (queue_link.le_prev) {
        IOLockLock(owner()->parameter_statistics.lock);
        LIST_REMOVE(this, queue_link);
        IOLockUnlock(owner()->parameter_statistics.lock);
    }
    if (graphics) graphics->release();
    if (compute) compute->release();
    if (parameters) parameters->release();
    if (target) target->release();
    if (fast) fast->release();
    if (timestamps) timestamps->release();
    if (completion) {
        completion->complete();
        completion->release();
    }
    if (cached) cached->release();
    IOGPUCommandQueue::free();
}

bool AGXG3SegmentResourceList::initWithResources(IOGPUDevice *device,
    const IOGPUResourceGroups *groups, IOGPUDeviceShmem *memory)
{
    UInt64 length = memory->getLength();
    auto base = static_cast<const UInt8 *>(memory->getKernelData());
#if AGX_IOGPU_DARWIN23
    auto start = reinterpret_cast<const UInt8 *>(groups);
    Cursor cursor = {start, base + length, start};
    bool ok = readGroups(device, &cursor);
#else
    bool ok = collect(device, groups, base + length);
#endif
    memory->releaseKernelData();
    return ok;
}

#if AGX_IOGPU_DARWIN23
// AGXAllocationList2[16] reads a 32-byte header followed by 64-byte groups.
bool AGXG3SegmentResourceList::readGroups(IOGPUDevice *device, Cursor *cursor)
{
    auto groups = reinterpret_cast<const IOGPUResourceGroups *>(cursor->position);
    if (cursor->position > cursor->end || UInt64(cursor->end - cursor->position) < sizeof(*groups)) return false;
    cursor->position += sizeof(*groups);
#else
bool AGXG3SegmentResourceList::collect(IOGPUDevice *device, const IOGPUResourceGroups *groups,
                                       const UInt8 *end)
{
#endif
    identifier = groups->identifier;
    UInt32 n = groups->count;
#if !AGX_IOGPU_DARWIN23
    if (reinterpret_cast<const UInt8 *>(groups->groups + n) > end) return false;
#endif
    if (!surfaces) {
        capacity = 4;
        surfaces = static_cast<Surface *>(IOMalloc(capacity * sizeof(Surface)));
        if (!surfaces) return false;
    }
    resources = static_cast<IOGPUResourceSet *>(IOGPUResourceSet::metaClass->alloc());
    if (!resources || !agx_gpu_init_set(resources, 6 * n)) return false;
    for (auto &set : access) {
        if (!set) {
            set = static_cast<IOGPUWeakResourceSet *>(IOGPUWeakResourceSet::metaClass->alloc());
            if (!set || !set->init()) return false;
        }
    }
    for (UInt32 i = 0; i < n; ++i) {
#if AGX_IOGPU_DARWIN23
        auto entry = reinterpret_cast<const IOGPUResourceGroups::Group *>(cursor->position);
        if (UInt64(cursor->end - cursor->position) < sizeof(*entry)) return false;
        cursor->position += sizeof(*entry);
        const auto &group = *entry;
#else
        const auto &group = groups->groups[i];
#endif
        UInt16 entries = group.count;
        if (entries > 6) return false;
        for (unsigned j = 0; j < entries; ++j) {
            UInt16 usage = group.usage[j];
            auto resource = agx_gpu_lookup_resource(device, group.handles[j]);
            if (!resource) return false;
#if AGX_IOGPU_DARWIN23
            UInt32 writes = usage & 0x82a;
            if (writes) {
                if (((usage & 0x415) << 1 & usage) != writes) return false;
            } else if (!(usage & 0x495)) return false;
            if (usage & 0xc3f) {
                if (usage & 0x80) return false;
                if (resource->hasAccessFlag(3)) usage = 0x80;
                if ((group.usage[j] & 0xc00) && (usage & 0xf3ff)) return false;
            }
#else
            UInt32 writes = usage & 0x2a;
            if (writes) {
                if (((usage & 0x15) << 1 & usage) != writes) return false;
            } else if (!(usage & 0x95)) return false;
            if ((usage & 0x80) && (usage & 0x3f)) return false;
            if (resource->hasAccessFlag(3)) usage = 0x80;
#endif
            usage &= ~((usage & 0x2a) >> 1);
            if ((usage & 0x100) && !resource->hasAccessFlag(1)) return false;
#if AGX_IOGPU_DARWIN23
            for (UInt32 bits = usage & 0xfff; bits;) {
#else
            for (UInt32 bits = usage & 0x3ff; bits;) {
#endif
                unsigned bit = 31 - __builtin_clz(bits);
                bits &= ~(1u << bit);
                access[bit]->add(resource);
            }
            resources->add(resource);
            auto surface = agx_gpu_resource_surface(resource);
            if (!surface) continue;
            if (count >= capacity) {
                UInt32 size = 2 * capacity;
                auto replacement = static_cast<Surface *>(IOMalloc(size * sizeof(Surface)));
                if (!replacement) return false;
                memmove(replacement, surfaces, capacity * sizeof(Surface));
                IOFree(surfaces, capacity * sizeof(Surface));
                capacity = size;
                surfaces = replacement;
            }
            surfaces[count].object = surface;
#if AGX_IOGPU_DARWIN23
            surfaces[count++].access = (usage & 0x82a) ? 2 : 1;
#else
            surfaces[count++].access = (usage & 0x2a) ? 2 : 1;
#endif
        }
    }
    return true;
}

void AGXG3SegmentResourceList::recycle()
{
    if (resources) resources->release();
    resources = nullptr;
    for (auto set : access) set->clear();
    count = 0;
}

void AGXG3SegmentResourceList::free()
{
    if (resources) resources->release();
    if (surfaces) IOFree(surfaces, capacity * sizeof(Surface));
    for (auto set : access)
        if (set) set->release();
    IOGPUSegmentResourceList::free();
}

extern "C" void agx_gpu_lock_device(IOGPUDevice *);
extern "C" void agx_gpu_unlock_device(IOGPUDevice *);
extern "C" void agx_gpu_acquire_channel(IOGPUChannel *, IOGPUDevice *);
extern "C" void agx_gpu_submit(IOGPUWorkQueue *, IOGPUCommandDescriptor *);
extern "C" void agx_gpu_set_submission(IOGPUCommandDescriptor *, OSObject *);
extern "C" void agx_gpu_memory_capacity(IOGPUCommandDescriptor *, UInt64);
extern "C" void agx_gpu_signal_channel(IOGPUCommandDescriptor *, SInt32);
extern "C" void agx_gpu_set_waits(IOGPUCommandDescriptor *, const AGXG3ContextWaitList *);
extern "C" bool agx_gpu_add_object(IOGPUCommandDescriptor *, OSObject *);
extern "C" bool agx_gpu_add_memory(IOGPUCommandDescriptor *, IOGPUMemory *);
extern "C" OSObject *agx_gpu_surface_client(IOGPU *);
extern "C" bool agx_gpu_add_surface(IOGPUCommandDescriptor *, void *, UInt32, OSObject *);
extern "C" bool agx_gpu_create_surface_fence(void *, OSObject **, UInt32, UInt32, void *, void *, UInt64, UInt8);
extern "C" void agx_gpu_resource_use(IOGPUResource *, IOGPUChannel *, bool);
extern "C" void agx_gpu_mark_write(IOGPUResource *, UInt32, UInt32);
extern "C" AGXG3Resource *agx_gpu_resource_base(IOGPUResource *);
extern "C" OSObject *agx_gpu_mtl_fence(IOGPUDevice *, UInt32);

// Supply the G3 vtable's opaque slot 191 with AGX's synchronous IOSurface path.
// IOGPU's default implementation only creates write fences.
extern "C" OSObject *agx_IOGPU_191(IOGPU *gpu, void *surface, UInt32 access, IOGPUCommandDescriptor *, OSObject *)
{
    OSObject *fence = nullptr;
    return agx_gpu_create_surface_fence(surface, &fence, access, gpuField<UInt32>(gpu, 0xf8),
                                        nullptr, nullptr, 0, 0) ? fence : nullptr;
}

AGXAcceleratorG3_B0 *AGXG3CommandQueue::owner()
{
    return gpuField<AGXAcceleratorG3_B0 *>(this, AGX_QUEUE_GPU);
}

bool AGXG3CommandQueue::initQueue(IOGPU *accelerator, IOGPUDevice *dev, const void *options)
{
    if (!IOGPUCommandQueue::initQueue(accelerator, dev, options)) return false;
    auto gpu = owner();
    fast = new AGXG3FastRenderTarget;
    if (!fast->init()) return false;
    target = AGXG3RenderTargetMemory::create(36);
    if (!target || !target->init(gpu, dev)) return false;
    auto memory = AGXG3Allocation::withOptions(gpu, kernel_task, nullptr, nullptr,
        gpu->commandBufferCacheMode() | 0x22, page_size, false);
    if (!memory) return false;
    auto map = memory->getMemoryMap(gpu->globalTask(), agxg3_work_map_options(7));
    memory->release();
    if (!map) return false;
    if (!map->prepare()) {
        map->release();
        return false;
    }
    completion = map;
    for (auto &record : records) gpu->eventMachine()->initializeEvents(&record);
    timestamps = AGXG3TimeStampQueue::withStorage(&gpu->storage[2], false);
    if (!timestamps) return false;
    AGXG3ParameterManagementConfiguration config = {
        {36, 512, 0, false}, 2, 256, 768, true, &gpu->parameter_statistics
    };
    parameters = AGXG3ParameterManagement::withConfiguration(gpu, dev, task(), gpu->eventMachine(), &config);
    if (!parameters) return false;
    priority = UINT32_MAX;
    IOLockLock(gpu->parameter_statistics.lock);
    LIST_INSERT_HEAD(&gpu->queues, this, queue_link);
    IOLockUnlock(gpu->parameter_statistics.lock);
    return true;
}

void AGXG3CommandQueue::willSubmit()
{
    IOGPUCommandQueue::willSubmit();
    if (priority != gpuField<UInt32>(this, AGX_QUEUE_STATE)) {
        owner()->eventMachine()->waitForEvents(waits());
        updatePriority();
    }
}

void AGXG3CommandQueue::updatePriority()
{
    priority = gpuField<UInt32>(this, AGX_QUEUE_STATE);
    if (graphics) graphics->setChannelPriority(priority);
    if (compute) compute->setChannelPriority(priority);
}

void AGXG3CommandQueue::retireEvents()
{
    IOGPUCommandQueue::retireEvents();
    for (auto &record : records) owner()->eventMachine()->retireEvents(&record);
    if (graphics) graphics->retireChannels();
}

void AGXG3CommandQueue::resetForFirmwareRestart()
{
    if (graphics) graphics->resetChannels();
    if (compute) compute->resetChannels();
    timestamps->reset();
    parameters->resetParameterState();
    target->clearAuxiliaryForFirmwareRestart();
    owner()->contexts.resetTaskForFirmwareRestart(&static_cast<AGXG3Task *>(task())->context);
}

bool AGXG3CommandQueue::createChannels(UInt32 engine)
{
    auto &work = engine == 3 ? compute : graphics;
    if (work) return true;
    auto queue = new AGXG3WorkQueue;
    if (!queue->initChannels(owner(), this, 36, engine == 3 ? 2 : 0)) {
        queue->release();
        return false;
    }
    queue->setChannelPriority(priority);
    work = queue;
    return true;
}

void AGXG3CommandQueue::captureResources(AGXG3SegmentResourceList *list, UInt32 index,
                                          AGXG3ContextWaitList *pending)
{
    auto events = owner()->eventMachine();
    for (unsigned write = 0; write < 2; ++write) {
        auto set = list->access[index + write];
        for (UInt64 i = 0; i < set->count(); ++i) {
            auto resource = set->at(i);
            auto base = agx_gpu_resource_base(resource);
            if (!write && !(gpuField<UInt8>(base, AGX_RESOURCE_FLAGS) & 0x80)) continue;
            auto use = gpuField<AGXG3ContextWaitList *>(resource, AGX_RESOURCE_EVENTS);
            events->mergeEvents(&use[!write], pending);
            events->mergeEvents(&base->waits[!write], pending);
#if AGX_IOGPU_DARWIN23
            if (index == 2) events->mergeEvents(&base->waits[2], pending);
#endif
        }
    }
}

void AGXG3CommandQueue::recordResources(AGXG3SegmentResourceList *list, UInt32 index,
    AGXG3Channel *channel, AGXG3CommandDescriptor *descriptor)
{
    for (unsigned write = 0; write < 2; ++write) {
        auto set = list->access[index + write];
        for (UInt64 i = 0; i < set->count(); ++i) {
            auto resource = set->at(i);
            if (write) agx_gpu_mark_write(resource, 0, 0);
            agx_gpu_resource_use(resource, channel, write);
            auto base = agx_gpu_resource_base(resource);
            channel->includeEvent(&base->waits[0]);
            if (write) channel->includeEvent(&base->waits[1]);
#if AGX_IOGPU_DARWIN23
            channel->includeEvent(&base->waits[2]);
#endif
            agx_gpu_add_memory(descriptor, gpuField<IOGPUMemory *>(resource, AGX_RESOURCE_MEMORY));
        }
    }
}

struct sIOGPUKernelCommand { UInt32 type, bytes; };

// The A7 plugin writes the 40-byte private prefix and inline fence array.
// In the 20H392 stream the private prefix is 48 bytes and fence IDs live
// in the separate kernel-data range. Register payloads always belong to G3.
#if AGX_IOGPU_DARWIN23
// 21H16 consumes the payload immediately after the header, then auxiliary
// records. Only the fence range is relative to the separate kernel data.
struct G3KernelHeader {
    UInt32 flags, skip, fenceBytes, fenceOffset, auxiliaryBytes, payloadBytes, engine, reserved;
};
static_assert(sizeof(G3KernelHeader) == AGX_COMMAND_BYTES);
#else
struct G3KernelHeader {
    UInt32 flags, skip, reserved[3];
    UInt32 fenceBytes, fenceOffset, auxiliaryBytes, auxiliaryOffset, payloadBytes, payloadOffset, engine;
};
static_assert(sizeof(G3KernelHeader) == 48);
#endif

void AGXG3CommandQueue::processSegmentKernelCommand(IOGPUSegmentResourceList *segment,
    const sIOGPUKernelCommand *command, const sIOGPUKernelCommand *end, const UInt8 *data,
    const UInt8 *dataEnd, const sIOGPUCommandQueueCommandBufferArgs *args)
{
    auto &status = gpuField<UInt32>(this, AGX_QUEUE_STATUS);
    if (gpuField<UInt32>(this, AGX_QUEUE_STATE) == 5) { status = 272; return; }
#if !AGX_IOGPU_DARWIN23
    if (command->type == 0x10001) return;
#endif
    if (command->type != 0x10000) {
        IOGPUCommandQueue::processSegmentKernelCommand(segment, command, end, data, dataEnd, args);
        return;
    }
    const auto raw = reinterpret_cast<const UInt8 *>(command + 1);
    UInt64 length = reinterpret_cast<const UInt8 *>(end) - raw;
#if AGX_IOGPU_DARWIN23
    if (length < sizeof(G3KernelHeader)) { status = 256; return; }
#else
    if (length < 40) { status = 256; return; }
#endif
    auto &header = *reinterpret_cast<const G3KernelHeader *>(raw);
    auto words = reinterpret_cast<const UInt32 *>(raw);
#if AGX_IOGPU_DARWIN23
    // Inline G3 word 6 is the end of the payload. The 21H16 word is an engine ID.
    bool inlineFences = header.engine >= 40 && length >= 40 && words[8] == 40;
    UInt32 offset = inlineFences ? 40 : sizeof(G3KernelHeader);
#else
    bool inlineFences = words[8] == 40;
    if (!inlineFences && length < 48) { status = 256; return; }
    UInt32 offset = inlineFences ? 40 : header.payloadOffset;
    if (!inlineFences && offset != 48) { status = 257; return; }
#endif
    UInt32 engine = inlineFences ? words[9] : header.engine;
    UInt32 size;
    switch (engine) {
    case 1: size = 1480; break;
    case 2: size = 664; break;
    case 3: size = 160; break;
    default: status = 260; return;
    }
    auto payloadBytes = inlineFences ? words[7] : header.payloadBytes;
#if AGX_IOGPU_DARWIN23
    auto auxiliaryOffset = inlineFences ? words[6] : offset + payloadBytes;
    UInt32 fenceBytes = inlineFences ? words[5] : header.fenceBytes;
    UInt32 fenceOffset = inlineFences ? words[6] : header.fenceOffset;
#else
    auto auxiliaryOffset = inlineFences ? words[6] : header.auxiliaryOffset;
#endif
    if (payloadBytes != size || auxiliaryOffset != offset + size) {
        status = engine == 3 ? 259 : 258;
        return;
    }
    if (header.skip) return;
    if (length < auxiliaryOffset) { status = 256; return; }
    auto submission = gpuField<OSObject *>(this, AGX_QUEUE_SUBMISSION);
    UInt64 start = !inlineFences || (header.flags & 1) ? gpuField<UInt64>(submission, AGX_SUBMISSION_START) : 0;
    UInt64 finish = !inlineFences || (header.flags & 2) ? gpuField<UInt64>(submission, AGX_SUBMISSION_END) : 0;
    if (header.flags & 4) {
        cursor = (cursor + 1) % 36;
        owner()->eventMachine()->waitForEvents(&records[cursor]);
        auto memory = static_cast<AGXG3Allocation *>(completion->memoryObject());
        auto buffer = static_cast<IOBufferMemoryDescriptor *>(memory->memoryDescriptor());
        auto record = static_cast<UInt8 *>(buffer->getBytesNoCopy()) + cursor * 92;
        bzero(record, 92);
        *reinterpret_cast<UInt32 *>(record) = OSIncrementAtomic(reinterpret_cast<volatile SInt32 *>(&owner()->sequence));
    }
    if (inlineFences ? (header.flags & 1) : (header.flags & 4)) {
        auto &cpu = gpuField<UInt64>(submission, AGX_SUBMISSION_CPU_START);
        if (!start && !cpu) cpu = mach_absolute_time();
    }
    if (!inlineFences && header.auxiliaryBytes) {
        auto auxiliary = reinterpret_cast<const UInt32 *>(raw + auxiliaryOffset);
        if (length < auxiliaryOffset + 8 || 2ULL * auxiliary[0] + 24ULL * auxiliary[1] != header.auxiliaryBytes ||
            auxiliaryOffset + 8ULL + header.auxiliaryBytes > length) { status = 256; return; }
    }
    const UInt32 *tokens = nullptr;
#if AGX_IOGPU_DARWIN23
    UInt64 span = UInt64(fenceBytes) * (inlineFences && engine == 3 ? 16 : 1);
#else
    UInt64 span = UInt64(header.fenceBytes) * (inlineFences && engine == 3 ? 16 : 1);
#endif
    if (span) {
        if (inlineFences) {
            data = raw;
            dataEnd = raw + length;
        }
        if (!data) { status = 270; return; }
#if AGX_IOGPU_DARWIN23
        auto p = data + fenceOffset;
#else
        auto p = data + header.fenceOffset;
#endif
        if (p + 16 > dataEnd) { status = 269; return; }
        tokens = reinterpret_cast<const UInt32 *>(p);
        UInt64 count = UInt64(tokens[0]) + tokens[2];
#if AGX_IOGPU_DARWIN23
        if (!inlineFences || engine != 3) count += UInt64(tokens[1]) + tokens[3];
#else
        if (engine != 3) count += UInt64(tokens[1]) + tokens[3];
#endif
        if (16 + 2 * count > UInt64(dataEnd - p)) { status = 269; return; }
        if (16 + 2 * count > span) { status = 256; return; }
    }
    auto list = static_cast<AGXG3SegmentResourceList *>(segment);
    agx_gpu_lock_device(device());
    auto descriptor = new AGXG3CommandDescriptor;
    descriptor->initDescriptor(owner(), this, task());
    descriptor->engine = engine;
    descriptor->surface_fence = list->count != 0;
#if AGX_IOGPU_DARWIN23
    descriptor->inline_fences = inlineFences;
#endif
    agx_gpu_memory_capacity(descriptor, list->resources->count() + 32);
    agx_gpu_set_submission(descriptor, submission);
    bool ready = submit(descriptor, list, raw + offset, tokens, start, finish);
    agx_gpu_unlock_device(device());
    if (ready) {
        agx_gpu_submit(engine == 3 ? compute : graphics, descriptor);
        owner()->eventMachine()->copyEvents(waits(), &records[cursor]);
    }
    descriptor->release();
}

bool AGXG3CommandQueue::submit(AGXG3CommandDescriptor *descriptor, AGXG3SegmentResourceList *list,
    const UInt8 *payload, const UInt32 *tokens, UInt64 start, UInt64 finish)
{
    auto gpu = owner();
    auto events = gpu->eventMachine();
    auto &status = gpuField<UInt32>(this, AGX_QUEUE_STATUS);
    UInt32 engine = descriptor->engine;
    bool combined = engine == 1;
    if (!createChannels(engine)) { status = 8; return false; }
    if (combined && payload[252] && payload[1168] != 1) { status = 12; return false; }
    if (engine == 2 && !fast->load(reinterpret_cast<const AGXG3FastRenderTargetParameters *>(payload + 560))) {
        status = 264;
        return false;
    }

    agx_gpu_add_object(descriptor, list->resources);
    auto resident = list->access[7];
    for (UInt64 i = 0; i < resident->count(); ++i)
        agx_gpu_add_memory(descriptor, gpuField<IOGPUMemory *>(resident->at(i), AGX_RESOURCE_MEMORY));
    if (list->count) {
        auto client = agx_gpu_surface_client(gpu);
        for (UInt32 i = 0; i < list->count; ++i) {
            auto &surface = list->surfaces[i];
            if (!agx_gpu_add_surface(descriptor, surface.object, surface.access, client)) {
                if (client) client->release();
                status = 268;
                return false;
            }
        }
        if (client) client->release();
    }

    auto memory = static_cast<AGXG3Allocation *>(completion->memoryObject());
    auto buffer = static_cast<IOBufferMemoryDescriptor *>(memory->memoryDescriptor());
    auto cpu = static_cast<UInt8 *>(buffer->getBytesNoCopy()) + cursor * 92;
    auto address = completion->getGPUAddress() + cursor * 92;
    auto initialize = [&](void *image, UInt32 size) {
        auto prefix = static_cast<AGXG3WorkImage *>(image);
        prefix->wordCount = size;
        prefix->task = static_cast<AGXG3Task *>(task());
        prefix->context = this;
        prefix->submission = gpuField<OSObject *>(this, AGX_QUEUE_SUBMISSION);
        prefix->traceIdentifier = descriptor->trace();
    };
    // Four contiguous ID runs: TA/CL waits, 3D waits, TA/CL signals, 3D signals.
    auto fences = [&](unsigned run, auto visit) {
        if (!tokens) return;
        auto ids = reinterpret_cast<const UInt16 *>(tokens + 4);
        for (unsigned i = 0; i < run; ++i)
#if AGX_IOGPU_DARWIN23
            if (!descriptor->inline_fences || engine != 3 || i != 1) ids += tokens[i];
#else
            if (engine != 3 || i != 1) ids += tokens[i];
#endif
        for (UInt32 i = 0; i < tokens[run]; ++i) {
            if (auto fence = agx_gpu_mtl_fence(device(), ids[i])) {
                visit(&gpuField<AGXG3ContextWaitList>(fence, AGX_FENCE_EVENTS),
                      &gpuField<AGXG3ContextWaitList>(fence, AGX_FENCE_TA_EVENTS));
                fence->release();
            }
        }
    };
    auto capture = [&](AGXG3ContextWaitList *pending, UInt32 index) {
        events->initializeEvents(pending);
        events->mergeEvents(dependencies(), pending);
        captureResources(list, index, pending);
#if AGX_IOGPU_DARWIN23
        if (index == 0) captureResources(list, 10, pending);
#endif
        fences(index / 2, [&](auto use, auto ta) {
            events->mergeEvents(use, pending);
            if (combined && index == 2) events->mergeEvents(ta, pending);
        });
    };
    auto stamp = [&](AGXG3Channel *channel, void *image, AGXG3ContextWaitList *pending,
                     unsigned index, UInt32 sequenceOffset) {
        auto bytes = static_cast<UInt8 *>(image);
        auto stats = gpu->statistics.channelStatistics();
        stats->reporters[index]->incrementValue(stats->channel_ids[index][0], 1);
        agx_gpu_acquire_channel(channel, device());
        channel->buildBarrierList(0, pending, bytes + 88);
        channel->advanceEvent();
        gpuField<UInt64>(channel, AGX_CHANNEL_SUBMISSION) = gpuField<UInt64>(this, AGX_QUEUE_IDENTIFIER);
        channel->writeSubmissionStamp(0, bytes + 80);
        agx_gpu_signal_channel(descriptor, channel->channelIndex());
        gpuField<UInt32>(image, sequenceOffset) = sequences[index]++;
        channel->includeEvent(waits());
        recordResources(list, index == 1 ? 2 : 0, channel, descriptor);
#if AGX_IOGPU_DARWIN23
        if (index != 1) recordResources(list, 10, channel, descriptor);
#endif
        fences(index == 1 ? 3 : 2, [&](auto use, auto ta) {
            channel->includeEvent(use);
            if (combined && index == 1) graphics->first()->includeEvent(ta);
        });
    };

    // The native list has fifteen packed events. A G3 work image has eight
    // barrier records. Retire the external batch before adding its TA stamp.
    auto schedule = [&](AGXG3ContextWaitList *pending, unsigned internal) {
        events->retireEvents(pending);
        agx_gpu_set_waits(descriptor, pending);
        if (__builtin_popcount(UInt32(pending->entries[0])) + internal > 8) {
            events->waitForEvents(pending);
            events->retireEvents(pending);
        }
    };
    AGXG3ContextWaitList pending;
    if (engine == 3) {
        auto &work = descriptor->compute;
        agxg3_cl_work_initialize(&work);
        initialize(&work, sizeof(work));
        agxg3_cl_work_set_completion(&work, address, cpu);
        agxg3_cl_work_load(&work, payload);
        gpuField<UInt64>(&work, 272) = start;
        gpuField<UInt64>(&work, 280) = finish;
        capture(&pending, 0);
        schedule(&pending, 0);
        stamp(compute->first(), &work, &pending, 2, 340);
        return true;
    }

    auto render = static_cast<AGXG3RenderChannel *>(graphics->second());
    auto &work = descriptor->render;
    agxg3_render_work_initialize(&work);
    initialize(&work, sizeof(work));
    agxg3_render_work_set_completion(&work, address, cpu);
    gpuField<UInt64>(&work, 936) = combined ? 0 : start;
    gpuField<UInt64>(&work, 944) = finish;
    capture(&pending, 2);
    if (!combined) {
        agxg3_render_work_load_render(&work, payload);
        agxg3_render_work_bind_registers(&work, fast->registerBinding());
        timestamps->setMode(gpuField<UInt8>(&work, 1146));
        schedule(&pending, 0);
        stamp(render, &work, &pending, 1, 1148);
        return true;
    }

    auto tiler = graphics->first();
    auto &ta = descriptor->ta;
    agxg3_ta_work_initialize(&ta);
    initialize(&ta, sizeof(ta));
    agxg3_ta_work_set_completion(&ta, address, cpu);
    gpuField<UInt64>(&ta, 416) = start;
    gpuField<UInt64>(&ta, 424) = 0;
    target->reset();
    AGXG3ContextWaitList tilerWaits, frameWaits;
    events->initializeEvents(&frameWaits);
    auto config = reinterpret_cast<const AGXG3RenderTargetParameters *>(payload + 1064);
    auto frame = target->acquireFrame(config, &frameWaits);
    if (!frame) { status = 262; return false; }
    parameters->advanceFrame();
    if (!parameters->update(UInt32(config->width * config->height + 0xfffff) & 0xfff00000)) {
        status = 265;
        return false;
    }
    auto main = target->mainResource();
    if (!main->prepare()) { parameters->completeSubmission(); status = 266; return false; }
    auto auxWaits = reinterpret_cast<AGXG3ContextWaitList *>(target->auxiliaryBuffer(0));
    auto auxiliary = target->auxiliaryResource(0);
    if (!auxWaits || !auxiliary->prepare()) {
        main->complete();
        parameters->completeSubmission();
        status = 266;
        return false;
    }
    descriptor->attach(main->memoryMap());
    descriptor->attach(auxiliary->memoryMap());
    descriptor->attach(parameters->memoryMap());
    for (unsigned i = 0; i < 4; ++i)
        descriptor->attach(parameters->resource(AGXG3ParameterBufferResources::Kind(i))->memoryMap());

    capture(&tilerWaits, 0);
    events->mergeEvents(&frameWaits, &tilerWaits);
    parameters->captureFrameEvents(&tilerWaits);
    parameters->captureLookupEvents(&tilerWaits);
    fences(1, [&](auto, auto dependency) { events->mergeEvents(dependency, &tilerWaits); });
    parameters->captureFrameEvents(&pending);
    events->mergeEvents(frame, &pending);
    // Never put this descriptor's own TA completion into scheduler waits.
    schedule(&tilerWaits, 0);
    schedule(&pending, 1);
    agxg3_ta_work_load(&ta, payload);
    target->bindTAWork(&ta, 0);
    parameters->bindTAWork(&ta);
    timestamps->setMode(gpuField<UInt8>(&ta, 641));
    stamp(tiler, &ta, &tilerWaits, 0, 632);
    main->beginChannelUse(tiler, true);
    main->endChannelUse(tiler);
    auxiliary->beginChannelUse(tiler, true);
    auxiliary->endChannelUse(tiler);
    parameters->beginChannelUse(tiler, true);
    parameters->endChannelUse(tiler);
    parameters->releaseRetiredIndices();
    parameters->didSubmit();
    tiler->includeEvent(auxWaits);
    tiler->includeEvent(frame);
    tiler->includeEvent(render->taDependencies());
    tiler->includeEvent(&pending);
    agxg3_render_work_load_combined(&work, payload);
    target->bindRenderWork(&work);
    parameters->bindRenderWork(&work);
    render->preferRenderDependency(tiler->channelIndex());
    stamp(render, &work, &pending, 1, 1148);
    main->beginChannelUse(render, false);
    main->endChannelUse(render);
    parameters->beginChannelUse(render, false);
    parameters->endChannelUse(render);
    render->includeEvent(frame);
    auto id = parameters->acquireHardwareID(render->channelIndex());
    gpuField<UInt32>(&ta, 536) = gpuField<UInt32>(&work, 1056) = id;
    parameters->completeSubmission();
    main->complete();
    auxiliary->complete();
    return true;
}
