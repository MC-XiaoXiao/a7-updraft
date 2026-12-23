#ifndef A7_GPU_G3_BLOCK_FENCE_H
#define A7_GPU_G3_BLOCK_FENCE_H
#include "IOAccel13BlockFence.h"
class AGXG3FirmwareSharedMemory;

// Fixed A7 pool in region10, separate from the dynamic per-channel12-byte
// timestamp records. Native family serialization covers every operation.
class AGXG3BlockTimestampPool {
    UInt64 *cpu = nullptr;
    UInt64 gpu = 0;
    UInt64 free_groups = 0;
    UInt64 free_bits[4] = {};
public:
    void init(AGXG3FirmwareSharedMemory *);
    UInt64 take();
    void put(UInt64);
    UInt64 read(UInt64) const;
};
static_assert(sizeof(AGXG3BlockTimestampPool)==56,"A7 fixed256 timestamp cells");

class AGXG3BlockFence : public IOAccelBlockFence {
    OSDeclareDefaultStructors(AGXG3BlockFence)
    UInt64 start_gpu = 0, end_gpu = 0, cpu_start = 0, cpu_end = 0;
public:
    void free() override;
    bool initBlockFence(IOGraphicsAccelerator2 *, IOAccelSubmitter2 *, OSObject *, UInt64, UInt64) override;
    void getTimeStamps(UInt64 *, UInt64 *) override;
};
static_assert(sizeof(AGXG3BlockFence)==272,"A7 capture state on native13 block fence");
#endif
