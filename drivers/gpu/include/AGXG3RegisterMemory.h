#ifndef A7_GPU_AGXG3_REGISTER_MEMORY_H
#define A7_GPU_AGXG3_REGISTER_MEMORY_H

#include "AGXG3Platform.h"
#include "AGXG3VirtualAddressAllocator.h"
#include <IOKit/IOMemoryDescriptor.h>

class AGXG3AddressSpace;

/* Native iOS 13 ownership for G3 META register mappings. init() uses caller-
 * reserved GPU bases; initWithAllocator() owns their reservations and borrows
 * an allocator that outlives this object. The accelerator serializes:
 * init -> prepare -> GPU use -> stop -> complete -> free. The owner performs
 * hardware invalidation before reusing the GPU virtual addresses.
 * prepare/complete can be repeated after stopping the previous GPU user.
 * Region 3 (RGX) is handled separately by the original hardware path.
 */
class AGXG3RegisterMemory {
public:
    bool init(AGXG3AddressSpace *space, const AGXG3RegisterRegion regions[12],
              const uint64_t gpuBases[12], uint8_t gpuPageShift);
    bool initWithAllocator(AGXG3AddressSpace *space, const AGXG3RegisterRegion regions[12],
                           AGXG3VirtualAddressAllocator *allocator, uint8_t gpuPageShift);
    bool prepare();
    void complete();
    void free();
    uintptr_t cpuAddress(unsigned region) const;
    uint64_t gpuAddress(unsigned region) const;

private:
    bool initMappings(AGXG3AddressSpace *space, const AGXG3RegisterRegion regions[12],
                      const uint64_t *gpuBases, AGXG3VirtualAddressAllocator *allocator, uint8_t gpuPageShift);
    AGXG3AddressSpace *address_space;
    AGXG3VirtualAddressAllocator *virtual_allocator;
    AGXG3VirtualRange virtual_ranges[12];
    IOMemoryDescriptor *memory[12];
    IOMemoryMap *cpu_maps[12];
    uint64_t gpu_bases[12];
    IOByteCount mapped_end[12];
    bool prepared[12];
    uint8_t page_shift;
};

#endif
