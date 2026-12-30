#ifndef A7_GPU_AGXG3_VIRTUAL_ADDRESS_ALLOCATOR_H
#define A7_GPU_AGXG3_VIRTUAL_ADDRESS_ALLOCATOR_H

#include <IOKit/IORangeAllocator.h>
#include "AGXG3MapABI.h"

struct AGXG3VirtualAddressRegion {
    uint64_t base;
    uint64_t bytes;
    uint64_t page_flags;
};

struct AGXG3VirtualRange {
    uint64_t address;
    uint64_t bytes;
    uint64_t reserved_bytes;
    uint32_t context;
};

/* Native iOS 13 free-range ownership with G3 hardware regions. The accelerator
 * serializes calls and returns each range once, after its GPU users stop and
 * mappings are removed. All ranges are returned before free().
 */
class AGXG3VirtualAddressAllocator {
public:
    static constexpr uint32_t DefaultMappingAlignment = 0x4000;
    enum Context : unsigned {
#if AGX_IOGPU_FAMILY
        Default, User1, User2, User3, SharedHeap, User0, FirmwareImage,
#else
        User0, User1, User2, User3, SharedHeap, FirmwareImage,
#endif
        SharedData, BootParameters, Registers, Auxiliary,
#if AGX_IOGPU_FAMILY
        Region11, Region12,
#endif
        RegionCount
    };

    bool init(uint8_t gpuPageShift);
    void free();
    bool allocate(unsigned context, uint64_t bytes, AGXG3MapAlignment alignmentBytes, AGXG3VirtualRange *range);
#if AGX_IOGPU_FAMILY
    bool allocateAt(unsigned, uint64_t, uint64_t, uint32_t, AGXG3VirtualRange *);
#endif
    void deallocate(const AGXG3VirtualRange *range);
    static const AGXG3VirtualAddressRegion *regions();

private:
    IORangeAllocator *allocator[RegionCount];
    uint8_t page_shift;
};

#endif
