#ifndef A7_GPU_FIRMWARE_COMMAND_STREAM_H
#define A7_GPU_FIRMWARE_COMMAND_STREAM_H
#include "AGXG3WorkTypes.h"
#include "AGXG3Packets.h"
#if !AGX_IOGPU_FAMILY
#include "IOAccel13EventMachine.h"
#include "IOAccel13MemoryMap.h"
class AGXG3Accelerator;
#endif
class AGXG3Allocation;

/* Shared by one engine's channels; TA and render use independent instances.
 * The owner serializes begin/
 * commit/finish and stops GPU users before free. This is an A7 private stream,
 * using the13 allocation/map/event interfaces, not a donor OSObject prefix.
 */
class AGXG3FirmwareCommandStream {
    AGXG3Accelerator *accelerator = nullptr;
    AGXG3Allocation *allocation = nullptr;
    IOAccelMemoryMap *mapping = nullptr;
    UInt8 *cpu = nullptr;
    UInt64 bytes = 0;
    IOAccelEventMachine2 *events = nullptr;
    AGXG3ContextWaitList *snapshots = nullptr;
    UInt64 stride = 0;
    UInt32 count = 0;
    UInt32 offset = 0;
    UInt32 index = 0;
    UInt32 force_address_bit31 = 0;
    UInt32 *next = nullptr;
    UInt32 reserved96[2] = {};
    UInt32 trace = 0;
    UInt32 engine = 0;
public:
    virtual bool init(AGXG3Accelerator *, UInt32 engine, bool forceAddressBit31);
    virtual void free();
    bool allocate(UInt32 unitBytes, UInt32 slots);
    bool prepare();
    void complete();
    void begin(const AGXG3ContextWaitList *, UInt32 trace);
    AGXG3PacketWriter writer() const;
    void commit(const AGXG3PacketWriter *);
    UInt32 finish(UInt32 *roundedBytes);
    UInt64 activeGPUAddress() const;
};
static_assert(sizeof(AGXG3FirmwareCommandStream) == 112, "private G3 stream state");
#endif
