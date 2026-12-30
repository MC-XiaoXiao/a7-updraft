#include "AGXG3IOGPU.h"
#include <kern/task.h>
#include <kern/debug.h>
#include <mach/vm_param.h>

OSDefineMetaClassAndStructors(AGXG3Task, IOGPUTask)
OSDefineMetaClassAndStructors(AGXG3Allocation, IOGPUSysMemory)
OSDefineMetaClassAndStructors(AGXG3Resource, IOGPUResource)
OSDefineMetaClassAndStructors(AGXG3MemoryMap, IOGPUMemoryMap)
OSDefineMetaClassAndStructors(AGXG3BlockFence, IOGPUBlockFence)

IOGPUMemory *AGXAcceleratorG3_B0::newMemory()
{
    auto allocation = new AGXG3Allocation;
    allocation->mode() = 0; // AGXAllocation::MetaClass::alloc, 227.6.5
    return allocation;
}

IOGPUResource *AGXAcceleratorG3_B0::newResource() { return new AGXG3Resource; }
IOGPUMemoryMap *AGXAcceleratorG3_B0::newMemoryMap() { return new AGXG3MemoryMap; }
IOGPUBlockFence *AGXAcceleratorG3_B0::newBlockFence() { return new AGXG3BlockFence; }

// AGXResource[27..28] in 227.6.5.
void AGXG3Resource::native27()
{
    panic("\"bad logic, should not reach here\" @%s:%d", "agxk_resource.cpp", 640);
}

void *AGXG3Resource::native28() { return nullptr; }

static AGXG3Task *createGart(AGXAcceleratorG3_B0 *owner, task_t task, bool kernel)
{
    auto gart = new AGXG3Task;
    if (!gart->initGart(owner, task, kernel)) {
        gart->release();
        return nullptr;
    }
    return gart;
}

IOGPUTask *AGXAcceleratorG3_B0::createTask(task_t task) { return createGart(this, task, false); }
IOGPUTask *AGXAcceleratorG3_B0::createKernelGPUTask() { return createGart(this, kernel_task, true); }

bool AGXG3Task::initGart(AGXAcceleratorG3_B0 *owner, task_t task, bool kernel)
{
    if (!IOGPUTask::initTask(owner, task, AGXG3VirtualAddressAllocator::RegionCount, nullptr))
        return false;
    if (kernel) {
        context.init(owner->resources.addressSpace());
        ranges = owner->resources.virtualAddresses();
        context.ids[3] = 0;
        return true;
    }
    context.init(&user_space);
    ranges = &user_ranges;
    auto options = AGXG3FirmwareResources::normalOptions();
    return ranges->init(options->gpu_page_shift) &&
           user_space.init(options->table_cache_mode, options->gpu_page_shift) &&
           user_space.attachSharedTables(owner->resources.sharedTables());
}

void AGXG3Task::free()
{
    if (ranges == &user_ranges) {
        auto owner = gpuField<AGXAcceleratorG3_B0 *>(this, AGX_TASK_GPU);
        owner->contexts.releaseTask(&context);
        user_space.free();
        user_ranges.free();
    }
    IOGPUTask::free();
}

UInt64 AGXG3Task::allocateGPUAddress(IOGPUMemoryMap *map)
{
    auto &range = static_cast<AGXG3MemoryMap *>(map)->range;
    auto lock = gpuField<IORecursiveLock *>(this, AGX_TASK_LOCK);
    IORecursiveLockLock(lock);
    UInt64 fixed = gpuField<UInt16>(map, AGX_MAP_FLAGS) & 0x40 ? map->getGPUAddress() : 0;
    bool ok = fixed ? ranges->allocateAt(map->region(), fixed, map->getLength(), map->alignment(), &range)
                    : ranges->allocate(map->region(), map->getLength(), map->alignment(), &range);
    if (ok) {
        ok = context.space->retainRange(range.address, range.bytes);
        if (ok) {
            auto &tail = gpuField<IOGPUMemoryMap **>(this, AGX_TASK_MAP_TAIL);
            auto &next = gpuField<IOGPUMemoryMap *>(map, AGX_MAP_PREVIOUS - sizeof(void *));
            gpuField<UInt64>(this, AGX_TASK_USED + 8 * range.context) += range.bytes;
            next = nullptr;
            gpuField<IOGPUMemoryMap **>(map, AGX_MAP_PREVIOUS) = tail;
            *tail = map;
            tail = &next;
        } else {
            ranges->deallocate(&range);
        }
    }
    IORecursiveLockUnlock(lock);
    return ok ? range.address : 0;
}

void AGXG3Task::deallocateGPUAddress(IOGPUMemoryMap *map, UInt64 address)
{
    auto &range = static_cast<AGXG3MemoryMap *>(map)->range;
    auto lock = gpuField<IORecursiveLock *>(this, AGX_TASK_LOCK);
    IORecursiveLockLock(lock);
    ranges->deallocate(&range);
    gpuField<UInt64>(this, AGX_TASK_USED + 8 * range.context) -= range.bytes;
    auto next = gpuField<IOGPUMemoryMap *>(map, AGX_MAP_PREVIOUS - sizeof(void *));
    auto previous = gpuField<IOGPUMemoryMap **>(map, AGX_MAP_PREVIOUS);
    if (next) gpuField<IOGPUMemoryMap **>(next, AGX_MAP_PREVIOUS) = previous;
    else gpuField<IOGPUMemoryMap **>(this, AGX_TASK_MAP_TAIL) = previous;
    *previous = next;
    context.space->releaseRange(address, range.bytes);
    IORecursiveLockUnlock(lock);
}

bool AGXG3MemoryMap::initMap(IOGPU *owner, IOGPUTask *task, IOGPUMemory *memory, UInt64 options, UInt32)
{
    UInt32 requested = alignment();
    if (!IOGPUMemoryMap::initMap(owner, task, memory, options, requested))
        return false;
    // AGXLegacyMemoryMap[17]. The region moved into the high word.
    relative = (options >> 36) & 1;
    flag16 = (options >> 38) & 1;
    UInt32 region = (options >> 32) & 15;
    if (!region) region = AGXG3VirtualAddressAllocator::User0;
    UInt32 align = 1u << ((options >> 43) & 31);
    if (align < AGXG3VirtualAddressAllocator::DefaultMappingAlignment)
        align = AGXG3VirtualAddressAllocator::DefaultMappingAlignment;
    if (align < requested) align = requested;
    align = 1u << ((32 - __builtin_clz(align - 1)) & 31);
    auto allocation = static_cast<AGXG3Allocation *>(memory);
    if (allocation->mode() == 1) align = allocation->geometry.rows.stride << 12;
    agx_gpu_configure_address(this, region, align);
    return true;
}

UInt64 AGXG3MemoryMap::clientAddress()
{
    auto address = getGPUAddress();
    return relative ? address - AGXG3VirtualAddressAllocator::regions()[region()].base : address;
}

UInt64 AGXG3MemoryMap::getLength()
{
    auto memory = gpuField<AGXG3Allocation *>(this, AGX_MAP_MEMORY);
    auto layout = memory->layout();
    return (agxg3_memory_length(&layout, memory->getLength(), memory->trailing) + PAGE_MASK) & ~UInt64(PAGE_MASK);
}

bool AGXG3MemoryMap::mapGPUPageTable()
{
    auto task = gpuField<AGXG3Task *>(this, AGX_MAP_TASK);
    auto memory = gpuField<AGXG3Allocation *>(this, AGX_MAP_MEMORY);
    auto layout = memory->layout();
    UInt64 data = agxg3_memory_length(&layout, memory->getLength(), memory->trailing);
    auto descriptor = agx_gpu_backing_descriptor(memory);
    auto space = task->context.space;
    const UInt64 page = UInt64(1) << space->pageShift();
    auto flags = UInt32(AGXG3VirtualAddressAllocator::regions()[region()].page_flags);
    if (!(gpuField<UInt16>(this, AGX_MAP_FLAGS) & 4)) flags |= 1;
    if (flag16) flags |= 16;
    UInt64 base = getGPUAddress();
    IOByteCount offset = 0;
    for (;;) {
        IOByteCount length;
        auto physical = descriptor->getPhysicalSegment(offset, &length);
        if (!physical) break;
        IOByteCount span = (length + (physical & (page - 1)) + page - 1) & -page;
        physical &= -page;
        for (IOByteCount i = 0; i < span; i += page) {
            UInt64 va = agxg3_memory_address(&layout, base, offset + i);
            if (va - base >= data) return true;
            if (!space->mapPage(va, physical + i, flags, false)) return false;
            if (layout.mode == 3 && !space->mapPage(va + descriptor->getLength(), physical + i, flags, false))
                return false;
        }
        offset += length;
    }
    return true;
}

bool AGXG3MemoryMap::unmapGPUPageTable()
{
    auto space = gpuField<AGXG3Task *>(this, AGX_MAP_TASK)->context.space;
    UInt64 base = getGPUAddress(), bytes = getLength();
    for (UInt64 i = 0; i < bytes; i += UInt64(1) << space->pageShift())
        space->unmapPage(base + i);
    return true;
}

extern "C" UInt32 agxg3_native_surface_tiled(void *);
extern "C" UInt64 agxg3_native_surface_row_bytes(void *, UInt32);

static_assert(sizeof(AGXG3Allocation) == 232);

bool AGXG3Resource::initResource(IOGPU *gpu, IOGPUDevice *device, UInt32 kind)
{
    bool ok = IOGPUResource::initResource(gpu, device, kind);
    agxg3_native_event_init(gpu->eventMachine(), &waits[0]);
    agxg3_native_event_init(gpu->eventMachine(), &waits[1]);
#if AGX_IOGPU_DARWIN23
    agxg3_native_event_init(gpu->eventMachine(), &waits[2]);
    flags[2] = flags[3] = flags[4] = 0;
#endif
    private_data[0] = 0;
    flags[0] = flags[1] = 0;
    return ok;
}

void *AGXG3Resource::native26() { return nullptr; }

void AGXG3Resource::native29()
{
    IOGPUResource::native29();
    auto machine = gpuField<IOGPU *>(this, AGX_RESOURCE_GPU)->eventMachine();
    agxg3_native_event_retire(machine, &waits[0]);
    agxg3_native_event_retire(machine, &waits[1]);
#if AGX_IOGPU_DARWIN23
    agxg3_native_event_retire(machine, &waits[2]);
#endif
}

namespace {
// AGXResource[17,18]. In 20H392 these fields are read from the request,
// not from the old IOAccelResource2 object.
struct CreateInfo {
    UInt32 type, reserved;
    UInt16 width, height, slices, reserved14;
    UInt8 factor, reserved17[2], block_bytes;
    UInt32 options;
    UInt64 reserved24, address, length, reserved48[5];
    UInt64 flags, trailing;
};
static_assert(sizeof(CreateInfo) == 0x68 && __builtin_offsetof(CreateInfo, flags) == 0x58);

static AGXG3Resource *backing(AGXG3Resource *resource)
{
    return gpuField<UInt8>(resource, AGX_RESOURCE_KIND) == 0x82
        ? gpuField<AGXG3Resource *>(resource, AGX_RESOURCE_REFERENCE) : resource;
}

static bool surfaceRows(AGXG3Resource *base, UInt32 *row)
{
    auto reference = gpuField<void *>(base, AGX_RESOURCE_REFERENCE);
    auto surface = gpuField<void *>(reference, 16);
    if (!agxg3_native_surface_tiled(surface)) return false;
    *row = UInt32(agxg3_native_surface_row_bytes(surface, gpuField<UInt32>(reference, 76)));
    return true;
}

static bool tiledRow(UInt32 row)
{
    return !(row & (PAGE_MASK >> 4)) && row >= 512 && (((row >> 8) - 1) & ~15u) == 16;
}

static UInt32 regionForAddress(UInt64 address)
{
    auto regions = AGXG3VirtualAddressAllocator::regions();
    for (UInt32 index = 1; index < AGXG3VirtualAddressAllocator::RegionCount; ++index)
        if (address - regions[index].base < regions[index].bytes) return index;
    return 0;
}
}

bool AGXG3Resource::initialize(IOGPUDevice *device, const void *data, UInt64 size)
{
    auto info = static_cast<const CreateInfo *>(data);
    if (info && size < sizeof(CreateInfo)) return false;
    if (!IOGPUResource::initialize(device, data, size)) return false;
    auto kind = gpuField<UInt8>(this, AGX_RESOURCE_KIND);
    auto base = backing(this);
    if (kind == 0x82 || (kind == 0x80 && gpuField<void *>(this, AGX_RESOURCE_REFERENCE))) {
        auto memory = gpuField<AGXG3Allocation *>(base, AGX_RESOURCE_MEMORY);
        UInt32 row;
        if (surfaceRows(base, &row)) {
            if (!tiledRow(row)) return false;
            memory->mode() = 1;
            memory->geometry.rows = {32, row >> 8};
        } else if (info && (info->flags & 1)) {
            memory->texture(static_cast<const UInt8 *>(data), 1);
        } else {
            memory->mode() = 0;
        }
    } else if (info) {
        if (info->flags & (UINT64_C(1) << 36)) return false;
        if (!(kind & 0x7f) && info->block_bytes) {
            if (info->flags & 1)
                gpuField<AGXG3Allocation *>(base, AGX_RESOURCE_MEMORY)->texture(static_cast<const UInt8 *>(data), 0);
        }
    }
    if (info) {
        flags[0] = (info->options >> 13) & 1;
        flags[2] = (info->flags >> 34) & 1;
        flags[3] = (info->flags >> 35) & 1;
#if AGX_IOGPU_DARWIN23
        flags[4] = (info->flags >> 37) & 1;
#endif
    }
    return true;
}

UInt64 AGXG3Resource::mappingOptions(const void *data, UInt64 size)
{
    UInt64 options = IOGPUResource::mappingOptions(data, size);
    auto info = static_cast<const CreateInfo *>(data);
    auto kind = gpuField<UInt8>(this, AGX_RESOURCE_KIND);
    if (kind == 0x82 || (kind == 0x80 && gpuField<void *>(this, AGX_RESOURCE_REFERENCE))) {
        UInt32 row;
        if (!surfaceRows(backing(this), &row)) return options | UINT64_C(0x500000000);
        return tiledRow(row) ? options | UINT64_C(0x300000000) : 0;
    }
    if (flags[1]) return (options & 0xfffffffc) | UINT64_C(0x1008b00000001);
    if ((kind & 0x7f) || !info || !info->block_bytes) return options;
    if (!(info->flags & 0x8000000)) {
        UInt32 region = info->address && info->length ? regionForAddress(info->address) : 0;
        return options | (UInt64(region ? region : 5) << 32) | (region == 8 ? UINT64_C(1) << 41 : 0);
    }
    // 16H88 AGXMetalA7 encodes {request=0,1,2} without setting options bit 15.
    // Match AGXG3Resource::initialize's format table: {1, 0x110001, 0x110003}.
    static const UInt32 format[3] = {1, 0x110001, 0x110003};
    UInt32 request = (info->flags >> 28) & 3;
    UInt32 bits = request < 3 ? format[request] : 1;
    UInt32 region = (bits >> 16) & 15;
    bool relative = (bits >> 20) & 1;
    UInt32 access = bits & 3;
    if (!region) region = 5;
    return (options & 0xfffffffc) | access | (UInt64(region) << 32) | (UInt64(relative) << 36);
}

void AGXG3Allocation::texture(const UInt8 *data, UInt8 source)
{
    auto info = reinterpret_cast<const CreateInfo *>(data);
    auto flags = info->flags;
    UInt32 factor = info->factor;
    if (info->slices > 1 && factor > 1) factor = 1;
    AGXG3TextureParameters p = {};
    p.width = info->width;
    p.height = info->height;
    p.unit_bytes = 1u << AGXG3FirmwareResources::normalOptions()->gpu_page_shift;
    p.cpu_page_bytes = PAGE_SIZE;
    p.slices = factor * info->slices;
    p.block_width = (flags >> 15) & 15;
    p.block_height = (flags >> 19) & 15;
    p.levels = (flags >> 23) & 15;
    p.alignment_log = (flags >> 4) & 7;
    p.mode = (flags >> 31) & 3;
    p.dimension_flag = (flags >> 12) & 1;
    p.dimension2_flag = (flags >> 13) & 1;
    UInt32 shift = (flags >> 1) & 7;
    second_plane = (flags >> 7) & 1;
    mode() = 2;
    bzero(geometry.planes, sizeof(geometry.planes));
    for (unsigned i = 0; i < 1u + second_plane; ++i) {
        UInt32 bytes = second_plane ? ((flags >> (8 + i * 2)) & 3) + 1 : info->block_bytes;
        p.block_bytes = bytes << shift;
        agxg3_layout_create(&geometry.planes[i].layout, &p);
    }
    control = source;
    trailing = (flags >> 33) & 1 ? info->trailing : 0;
}

AGXG3MemoryLayout AGXG3Allocation::layout()
{
    AGXG3MemoryLayout result;
    result.mode = mode();
    if (result.mode == 1) {
        result.stride_pages = geometry.rows.stride;
        result.mapped_pages = geometry.rows.pages;
    } else if (result.mode == 2) {
        result.plane[0] = geometry.planes[0].layout;
        result.plane[1] = geometry.planes[1].layout;
        result.second_plane = second_plane;
    }
    return result;
}
