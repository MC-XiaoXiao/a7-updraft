#include "AGXG3RegisterMemory.h"
#include "AGXG3AddressSpace.h"
#include <mach/vm_param.h>
#include <kern/task.h>

bool AGXG3RegisterMemory::init(AGXG3AddressSpace *space, const AGXG3RegisterRegion regions[12],
                              const uint64_t gpuBases[12], uint8_t gpuPageShift)
{
    return initMappings(space, regions, gpuBases, nullptr, gpuPageShift);
}

bool AGXG3RegisterMemory::initWithAllocator(AGXG3AddressSpace *space, const AGXG3RegisterRegion regions[12],
                                           AGXG3VirtualAddressAllocator *allocator, uint8_t gpuPageShift)
{
    return initMappings(space, regions, nullptr, allocator, gpuPageShift);
}

bool AGXG3RegisterMemory::initMappings(AGXG3AddressSpace *space, const AGXG3RegisterRegion regions[12],
                                      const uint64_t *gpuBases, AGXG3VirtualAddressAllocator *allocator,
                                      uint8_t gpuPageShift)
{
    address_space = space;
    virtual_allocator = allocator;
    page_shift = gpuPageShift;
    for (unsigned i = 0; i < 12; ++i) {
        memory[i] = nullptr;
        cpu_maps[i] = nullptr;
        gpu_bases[i] = gpuBases ? gpuBases[i] : 0;
        virtual_ranges[i] = {};
        mapped_end[i] = 0;
        prepared[i] = false;
    }
    for (unsigned i = 0; i < 12; ++i) {
        if (i == 3 || !regions[i].address || !regions[i].length)
            continue;
        IOByteCount bytes = ((IOByteCount)regions[i].length + page_size - 1) & ~(page_size - 1);
        if (virtual_allocator) {
            /* G3 HAL slot 327 returns a 16 KB mapping alignment. */
            if (!virtual_allocator->allocate(AGXG3VirtualAddressAllocator::Registers, bytes, 0x4000, &virtual_ranges[i])) {
                free();
                return false;
            }
            gpu_bases[i] = virtual_ranges[i].address;
        }
        memory[i] = IOMemoryDescriptor::withPhysicalAddress(regions[i].address, bytes, kIODirectionInOut);
        if (!memory[i]) {
            free();
            return false;
        }
        cpu_maps[i] = memory[i]->createMappingInTask(kernel_task, 0, kIOMapAnywhere | kIOMapInhibitCache);
        if (!cpu_maps[i]) {
            free();
            return false;
        }
    }
    return true;
}

bool AGXG3RegisterMemory::prepare()
{
    IOByteCount pageBytes = UINT64_C(1) << page_shift;
    for (unsigned i = 0; i < 12; ++i) {
        if (!memory[i])
            continue;
        if (memory[i]->prepare(kIODirectionInOut) != kIOReturnSuccess) {
            complete();
            return false;
        }
        prepared[i] = true;
        IOByteCount offset = 0;
        for (;;) {
            IOByteCount segmentBytes;
            IOPhysicalAddress physical = memory[i]->getPhysicalSegment(offset, &segmentBytes);
            if (!physical)
                break;
            /* The G3 mapper emits complete GPU pages in each physical segment,
             * leaving sub-page remainders unmapped. Its context 8 flags are 0x18.
             */
            for (IOByteCount page = 0; page < (segmentBytes >> page_shift); ++page) {
                IOByteCount pageOffset = offset + page * pageBytes;
                if (!address_space->mapPage(gpu_bases[i] + pageOffset, physical + page * pageBytes, 0x18, false)) {
                    complete();
                    return false;
                }
                mapped_end[i] = pageOffset + pageBytes;
            }
            offset += segmentBytes;
        }
    }
    return true;
}

void AGXG3RegisterMemory::complete()
{
    IOByteCount pageBytes = UINT64_C(1) << page_shift;
    for (unsigned i = 0; i < 12; ++i) {
        if (!prepared[i])
            continue;
        for (IOByteCount offset = 0; offset < mapped_end[i]; offset += pageBytes)
            address_space->unmapPage(gpu_bases[i] + offset);
        mapped_end[i] = 0;
        memory[i]->complete();
        prepared[i] = false;
    }
}

void AGXG3RegisterMemory::free()
{
    complete();
    for (unsigned i = 0; i < 12; ++i) {
        if (cpu_maps[i]) {
            cpu_maps[i]->release();
            cpu_maps[i] = nullptr;
        }
        if (memory[i]) {
            memory[i]->release();
            memory[i] = nullptr;
        }
        if (virtual_ranges[i].reserved_bytes) {
            virtual_allocator->deallocate(&virtual_ranges[i]);
            virtual_ranges[i] = {};
        }
    }
}

uintptr_t AGXG3RegisterMemory::cpuAddress(unsigned region) const
{
    return cpu_maps[region] ? cpu_maps[region]->getVirtualAddress() : 0;
}

uint64_t AGXG3RegisterMemory::gpuAddress(unsigned region) const
{
    return memory[region] ? gpu_bases[region] : 0;
}
