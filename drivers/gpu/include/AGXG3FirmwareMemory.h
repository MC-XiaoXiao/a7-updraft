#ifndef A7_GPU_AGXG3_FIRMWARE_MEMORY_H
#define A7_GPU_AGXG3_FIRMWARE_MEMORY_H

#include "AGXG3FirmwareImage.h"
#include "AGXG3Control.h"
#include <IOKit/IOBufferMemoryDescriptor.h>

class AGXG3AddressSpace;

typedef struct {
    IOOptionBits cache_mode;
    uint32_t page_flags;
    uint32_t mmu_context;
    uint8_t page_shift;
    uint8_t force_address_bit31;
    uint64_t parameter_gpu_addresses[2];
} AGXG3FirmwareMemoryOptions;

/* Owns the CPU staging buffer and its GPU page mappings. The caller supplies a
 * GPU address reserved by its iOS 13 allocator, keeps the address space alive,
 * and quiesces firmware use before free(). free() follows a successful init().
 * This does not start the GPU.
 */
class AGXG3FirmwareMemory {
public:
    bool init(AGXG3AddressSpace *addressSpace, const void *payload, uint64_t gpuAddress,
              const AGXG3FirmwareMemoryOptions *options);
    void free();
    const AGXG3FirmwareImage *imageInfo() const;
    const AGXG3FirmwareBootInfo *bootInfo() const;
    uint64_t gpuAddress() const;
    /* Use the device address space for init(). Requires powered GPU and ready
     * shared parameters. This binds its root and leaves hardware in reset.
     */
    void resetHardware(const AGXG3Bus *bus) const;

private:
    AGXG3FirmwareImage image;
    AGXG3FirmwareBootInfo boot;
    AGXG3AddressSpace *address_space;
    IOBufferMemoryDescriptor *memory;
    uint64_t gpu_address;
    IOByteCount mapped_bytes;
    uint8_t page_shift;
};

#endif
