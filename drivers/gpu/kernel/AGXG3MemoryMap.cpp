#include "AGXG3MemoryMap.h"
#include "AGXG3Allocation.h"
#include "AGXG3Task.h"
#include <IOKit/IOLib.h>
#include <mach/vm_param.h>

OSDefineMetaClassAndStructors(AGXG3MemoryMap, IOAccelMemoryMap)

AGXG3MemoryMapParameters AGXG3MemoryMapParameters::fromAllocation(const IOAccelMemory *memory,
    UInt32 options, uint8_t cpuPageShift, UInt32 defaultAlignment)
{
    auto *allocation = reinterpret_cast<const AGXG3AllocationView *>(memory);
    AGXG3MemoryMapParameters result = {};
    result.layout.mode = allocation->mode;
    if (allocation->mode == 1) {
        result.layout.stride_pages = allocation->geometry.rows.stride_pages;
        result.layout.mapped_pages = allocation->geometry.rows.mapped_pages;
    } else if (allocation->mode == 2) {
        result.layout.plane[0] = allocation->geometry.plane[0];
        result.layout.plane[1] = allocation->geometry.plane[1];
        result.layout.second_plane = allocation->second_plane;
    }
    result.data_bytes = agxg3_memory_length(&result.layout, allocation->bytes, allocation->trailing_bytes);
    UInt64 page_bytes = UINT64_C(1) << cpuPageShift;
    result.virtual_bytes = (result.data_bytes + page_bytes - 1) & -page_bytes;
    result.region = (options >> 16) & 15;
    result.alignment = allocation->mode == 1
        ? allocation->geometry.rows.stride_pages << 12 : defaultAlignment;
    result.flag16 = (options & 0x400000) != 0;
    result.relative_client_address = (options & 0x100000) != 0;
    return result;
}

AGXG3MemoryMap *AGXG3MemoryMap::withAllocation(IOGraphicsAccelerator2 *accelerator, AGXG3Task *task,
    IOAccelMemory *memory, UInt32 options)
{
    AGXG3MemoryMap *map = create();
    if (!map->init(accelerator, task, memory, options)) {
        map->release();
        return nullptr;
    }
    return map;
}

AGXG3MemoryMap *AGXG3MemoryMap::create() { return new AGXG3MemoryMap; }

bool AGXG3MemoryMap::init(IOGraphicsAccelerator2 *accelerator, IOAccelTask *task,
    IOAccelMemory *memory, UInt32 options)
{
    if (!IOAccelMemoryMap::init(accelerator, task, memory, options))
        return false;
    parameters = AGXG3MemoryMapParameters::fromAllocation(memory, options, PAGE_SHIFT,
        AGXG3VirtualAddressAllocator::DefaultMappingAlignment);
    configureAddress(parameters.region, parameters.alignment);
    return true;
}

AGXG3MemoryMap *AGXG3MemoryMap::withMemory(IOGraphicsAccelerator2 *accelerator, AGXG3Task *task,
                                         IOAccelMemory *memory, UInt32 options,
                                         const AGXG3MemoryMapParameters *shape)
{
    AGXG3MemoryMap *map = new AGXG3MemoryMap;
    if (!map->IOAccelMemoryMap::init(accelerator, task, memory, options)) {
        map->release();
        return nullptr;
    }
    map->parameters = *shape;
    map->parameters.relative_client_address = (options & 0x100000) != 0;
    map->configureAddress(shape->region, shape->alignment);
    return map;
}

IOMemoryDescriptor *AGXG3MemoryMap::descriptor() const
{
    /* 17H35 IOAccelSysMemory is 400 bytes; native descriptor accessors and
     * AGXLegacyMemoryMap both read its backing descriptor at +200.
     */
    return *reinterpret_cast<IOMemoryDescriptor *const *>(
        reinterpret_cast<const UInt8 *>(mappedMemory()) + 200);
}

UInt64 AGXG3MemoryMap::getLength() { return parameters.virtual_bytes; }

UInt64 AGXG3MemoryMap::retainedNativeMethod_18()
{
    UInt64 address = getGPUAddress();
    if (parameters.relative_client_address)
        address -= AGXG3VirtualAddressAllocator::regions()[addressRegion()].base;
    return address;
}

bool AGXG3MemoryMap::mapGPUPageTable()
{
    auto *task = static_cast<AGXG3Task *>(mappedTask());
    AGXG3AddressSpace *space = task->addressSpace();
    IOMemoryDescriptor *memory = descriptor();
    UInt64 descriptor_bytes = memory->getLength();
    UInt64 base = getGPUAddress();
    uint8_t shift = space->pageShift();
    UInt64 page_bytes = UINT64_C(1) << shift;
    UInt32 flags = (UInt32)AGXG3VirtualAddressAllocator::regions()[addressRegion()].page_flags;
    if (!(mappingFlags() & 0x200)) flags |= 1;
    if (parameters.flag16) flags |= 0x10;
    UInt64 offset = 0;
    for (;;) {
        IOByteCount length;
        IOPhysicalAddress physical = memory->getPhysicalSegment(offset, &length);
        if (!physical) break;
        UInt32 pages = (UInt32)(length >> shift);
        for (UInt32 page = 0; page < pages; ++page) {
            UInt64 address = agxg3_memory_address(&parameters.layout, base,
                                                 offset + ((UInt64)page << shift));
            if (address - base >= parameters.data_bytes)
                goto padding;
            if (!space->mapPage(address, physical, flags, false))
                return false;
            if (parameters.layout.mode == 3 &&
                !space->mapPage(address + descriptor_bytes, physical, flags, false))
                return false;
            physical += page_bytes;
        }
        offset += length;
    }
padding:
    IOPhysicalAddress dummy = task->dummyPhysicalAddress();
    if (parameters.virtual_bytes > parameters.data_bytes) {
        UInt32 pages = (UInt32)(parameters.virtual_bytes - parameters.data_bytes) >> shift;
        for (UInt32 page = 0; page < pages; ++page) {
            UInt64 address = base + parameters.data_bytes + (UInt32)(page << shift);
            if (space->pageEntry(address) == 0 && !space->mapPage(address, dummy, 1, false))
                return false;
        }
    }
    return true;
}

bool AGXG3MemoryMap::unmapGPUPageTable()
{
    auto *task = static_cast<AGXG3Task *>(mappedTask());
    AGXG3AddressSpace *space = task->addressSpace();
    UInt64 base = getGPUAddress();
    UInt64 page_bytes = UINT64_C(1) << space->pageShift();
    for (UInt64 offset = 0; offset < parameters.virtual_bytes; offset += page_bytes) {
        UInt64 address = base + offset;
        if (!agxg3_memory_hole(&parameters.layout, offset) ||
            space->isDummyPage(address, task->dummyPhysicalAddress()))
            space->unmapPage(address);
    }
    return true;
}

bool AGXG3MemoryMap::updateGPUPageTable()
{
    IOLog("AGXk: !!! Asking to update mappings, should never happen\n");
    panic("AGXk: !!! Asking to update mappings, should never happen\n");
}
