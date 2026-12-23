#ifndef A7_GPU_AGXG3_MEMORY_MAP_H
#define A7_GPU_AGXG3_MEMORY_MAP_H
#include "IOAccel13MemoryMap.h"
#include "AGXG3MemoryLayout.h"
#include <IOKit/IOMemoryDescriptor.h>

class AGXG3Task;

struct AGXG3MemoryMapParameters {
    AGXG3MemoryLayout layout;
    UInt64 virtual_bytes;
    UInt64 data_bytes;
    UInt32 region;
    UInt32 alignment;
    bool flag16;
    bool relative_client_address;
    /* The native 17H35 AGXAllocation prefix supplies size/layout. Alignment
     * remains a hardware-profile input; withAllocation uses A7's 16 KB value.
     */
    static AGXG3MemoryMapParameters fromAllocation(const IOAccelMemory *, UInt32 options,
                                                  uint8_t cpuPageShift, UInt32 defaultAlignment);
};

/* Normal (non-lazy) G3 mappings on the iOS 13 family base. The native resource
 * prepare path creates/initializes the map and owns wire; the owner supplies
 * immutable allocation geometry and serializes operations. The descriptor is
 * borrowed through the native memory object.
 * Native family methods own address flags, wire counts, event waits and lists.
 * The accelerator performs publication/coherency/invalidation before reuse.
 */
class AGXG3MemoryMap : public IOAccelMemoryMap {
    OSDeclareDefaultStructors(AGXG3MemoryMap)
public:
    static AGXG3MemoryMap *create();
    bool init(IOGraphicsAccelerator2 *, IOAccelTask *, IOAccelMemory *, UInt32 options) override;
    static AGXG3MemoryMap *withAllocation(IOGraphicsAccelerator2 *accelerator, AGXG3Task *task,
                                         IOAccelMemory *memory, UInt32 options);
    static AGXG3MemoryMap *withMemory(IOGraphicsAccelerator2 *accelerator, AGXG3Task *task,
                                     IOAccelMemory *memory, UInt32 options,
                                     const AGXG3MemoryMapParameters *parameters);
    UInt64 retainedNativeMethod_18() override;
    UInt64 getLength() override;
    bool mapGPUPageTable() override;
    bool unmapGPUPageTable() override;
    bool updateGPUPageTable() override;
private:
    IOMemoryDescriptor *descriptor() const;
    AGXG3MemoryMapParameters parameters;
};
#endif
