#ifndef A7_GPU_STAMP_TABLES_H
#define A7_GPU_STAMP_TABLES_H
#include <IOKit/IOTypes.h>
class AGXG3Accelerator;
class IOAccelMemoryMap;
class IOMemoryDescriptor;

/* Native13 page-rounded normal stamp storage, using A7 VA regions6/7.
 * Initialize after the family event machine/global task exist. Stop firmware,
 * channels and stamp readers before free; descriptors/CPU pointers are borrowed
 * from the allocations kept alive by the prepared maps.
 */
class AGXG3StampTables {
    IOAccelMemoryMap *maps[2] = {};
    IOMemoryDescriptor *descriptors[2];
    UInt32 *cpu[2];
public:
    bool init(AGXG3Accelerator *, IOOptionBits cacheMode);
    void free();
    IOMemoryDescriptor *descriptor(UInt32 index) const { return descriptors[index]; }
    UInt32 *cpuAddress(UInt32 index) const { return cpu[index]; }
    UInt64 gpuAddress(UInt32 index) const;
};
static_assert(sizeof(AGXG3StampTables) == 48, "owned stamp table mappings");
#endif
