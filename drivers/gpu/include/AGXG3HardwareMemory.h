#ifndef A7_GPU_AGXG3_HARDWARE_MEMORY_H
#define A7_GPU_AGXG3_HARDWARE_MEMORY_H

#include "AGXG3VirtualAddressAllocator.h"
#include "AGXG3Platform.h"
#include <IOKit/IOBufferMemoryDescriptor.h>

class AGXG3AddressSpace;

/* G3_B0 hardware mappings. The address space and allocator outlive this object.
 * The accelerator stops GPU users and invalidates before address reuse.
 */
class AGXG3HardwareMemory {
public:
    enum Region : unsigned { BRN44455, BorderColor, YUVColorSpace };
    bool init(AGXG3AddressSpace *space, AGXG3VirtualAddressAllocator *allocator,
              IOOptionBits cacheMode, uint8_t gpuPageShift);
    void free();
    uint64_t gpuAddress(unsigned region) const;
    void *cpuAddress(unsigned region) const;
    /* Normal G3 startup defaults and the three addresses owned here. */
    void bindPlatform(AGXG3PlatformConfig *platform) const;

private:
    AGXG3AddressSpace *address_space;
    AGXG3VirtualAddressAllocator *virtual_allocator;
    IOBufferMemoryDescriptor *memory[3];
    AGXG3VirtualRange ranges[3];
    IOByteCount mapped_bytes[3];
    bool prepared[3];
    uint8_t page_shift;
};

#endif
