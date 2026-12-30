#ifndef A7_GPU_FIRMWARE_CHANNEL_STORAGE_H
#define A7_GPU_FIRMWARE_CHANNEL_STORAGE_H
#include "AGXG3WorkTypes.h"
#if !AGX_IOGPU_FAMILY
#include "IOAccel13MemoryMap.h"
class AGXG3Accelerator;
#endif
class AGXG3Allocation;
#if !AGX_IOGPU_FAMILY
class IOAccelEventMachine2;
#endif

/* Native13 resource-manager policy with A7 element sizes/address regions.
 * Each borrowed element owns one map prepare reference. The channel stops
 * hardware users and returns all elements before its firmware owner frees
 * this manager. Producers and releases are serialized by that owner.
 */
class AGXG3FirmwareChannelStorage {
    struct Block {
        UInt32 references;
        AGXG3Allocation *allocation;
        IOAccelMemoryMap *mapping;
        UInt8 *cpu;
    };
    static_assert(sizeof(Block) == 32, "channel backing");
    AGXG3Accelerator *owner = nullptr;
    IOAccelEventMachine2 *events = nullptr;
    void *storage = nullptr;
    UInt64 storage_bytes = 0;
    Block **blocks = nullptr;
    UInt32 block_count = 0;
    UInt32 live_blocks = 0;
    UInt64 block_bytes = 0;
    UInt32 per_block = 0;
    UInt32 region = 0;
    UInt64 free_groups = 0;
    UInt32 *free_bits = nullptr;
    UInt32 bit_capacity = 0;
    UInt32 bitmap_bytes = 0;
    UInt64 unit = 0;
    UInt32 live_capacity = 0;
    bool resize(UInt32);
    bool grow();
    void markBlock(UInt32 index, bool available);
public:
    bool init(AGXG3Accelerator *, UInt64 unitBytes, UInt32 addressRegion);
    void *take(UInt32 *elementID, UInt64 *gpuAddress);
    void put(UInt32 elementID);
    void free();
};
static_assert(sizeof(AGXG3FirmwareChannelStorage) == 104, "source channel storage state");
#endif
