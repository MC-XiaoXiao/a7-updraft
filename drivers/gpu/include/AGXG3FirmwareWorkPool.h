#ifndef A7_GPU_FIRMWARE_WORK_POOL_H
#define A7_GPU_FIRMWARE_WORK_POOL_H
#include "AGXG3WorkTypes.h"
#if !AGX_IOGPU_FAMILY
#include "IOAccel13EventMachine.h"
#include "IOAccel13MemoryMap.h"
class AGXG3Accelerator;
#endif
class AGXG3Allocation;

/* Serialized by the firmware owner. The GPU/event consumer must be stopped
 * before free; the owner pairs prepare/complete. A7 records use native13
 * allocation, global-task mapping and event snapshots.
 */
class AGXG3FirmwareWorkPool {
    IOAccelEventMachine2 *events = nullptr;
    AGXG3Allocation *allocation = nullptr;
    IOAccelMemoryMap *mapping = nullptr;
    UInt8 *cpu = nullptr;
    AGXG3ContextWaitList *snapshots = nullptr;
    UInt64 stride = 0;
    UInt32 count = 0;
    UInt32 cursor = 0;
    void *scan(const AGXG3ContextWaitList *, UInt64 *gpuAddress);
public:
    bool init(AGXG3Accelerator *, UInt64 unitBytes, UInt32 requestedSlots);
    bool prepare();
    void complete();
    void free();
    void *take(const AGXG3ContextWaitList *, UInt64 *gpuAddress, UInt64 *polls);
    UInt32 slotCount() const { return count; }
};
static_assert(sizeof(AGXG3FirmwareWorkPool) == 56, "G3 record pool state");
#endif
