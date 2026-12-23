#include "AGXG3FirmwareMemory.h"
#include "AGXG3AddressSpace.h"
#include <IOKit/IOLib.h>
#include <mach/vm_param.h>

void AGXG3FirmwareMemory::resetHardware(const AGXG3Bus *bus) const
{
    agxg3_reset_firmware(bus, address_space->catalogPhysicalAddress());
}

bool AGXG3FirmwareMemory::init(AGXG3AddressSpace *addressSpace, const void *payload,
                              uint64_t gpuAddress, const AGXG3FirmwareMemoryOptions *options)
{
    address_space = addressSpace;
    gpu_address = gpuAddress;
    page_shift = options->page_shift;
    mapped_bytes = 0;
    agxg3_firmware_plan(payload, &image.layout, ::page_shift);
    IOByteCount pageBytes = UINT64_C(1) << page_shift;
    IOByteCount capacity = (image.layout.total_size + pageBytes - 1) & ~(pageBytes - 1);
    memory = IOBufferMemoryDescriptor::withOptions(options->cache_mode | kIODirectionInOut,
                                                  capacity, pageBytes);
    if (!memory)
        return false;
    if (memory->prepare(kIODirectionInOut) != kIOReturnSuccess) {
        memory->release();
        return false;
    }
    image.memory = static_cast<uint8_t *>(memory->getBytesNoCopy());
    bzero(image.memory, capacity);
    while (mapped_bytes < capacity) {
        IOByteCount segmentBytes;
        IOPhysicalAddress physical = memory->getPhysicalSegment(mapped_bytes, &segmentBytes);
        for (IOByteCount offset = 0; offset < segmentBytes; offset += pageBytes) {
            if (!address_space->mapPage(gpu_address + mapped_bytes, physical + offset,
                                        options->page_flags, false)) {
                free();
                return false;
            }
            mapped_bytes += pageBytes;
        }
    }
    image.script_next = reinterpret_cast<uint64_t *>(image.memory + 512);
    image.entry_words[0] = image.entry_words[1] = 0;
    for (unsigned region = 0; region < 4; ++region)
        agxg3_firmware_bind_region(&image, gpu_address + image.layout.regions[region].offset,
                                   region, options->mmu_context);
    if (!agxg3_firmware_load_records(payload, &image)) {
        free();
        return false;
    }
    agxg3_firmware_finish(&image, gpu_address, options->parameter_gpu_addresses,
                           options->force_address_bit31, &boot);
    return true;
}

const AGXG3FirmwareImage *AGXG3FirmwareMemory::imageInfo() const
{
    return &image;
}

const AGXG3FirmwareBootInfo *AGXG3FirmwareMemory::bootInfo() const
{
    return &boot;
}

uint64_t AGXG3FirmwareMemory::gpuAddress() const
{
    return gpu_address;
}

void AGXG3FirmwareMemory::free()
{
    for (IOByteCount offset = 0; offset < mapped_bytes; offset += UINT64_C(1) << page_shift)
        address_space->unmapPage(gpu_address + offset);
    memory->complete(kIODirectionNone);
    memory->release();
}
