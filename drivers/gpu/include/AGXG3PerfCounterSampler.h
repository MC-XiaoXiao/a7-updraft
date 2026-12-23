#ifndef A7_GPU_G3_PERF_COUNTER_SAMPLER_H
#define A7_GPU_G3_PERF_COUNTER_SAMPLER_H
#include "AGXG3DeviceControl.h"
#include <libkern/c++/OSArray.h>
class AGXG3Accelerator;
class AGXG3ServiceRuntime;
class AGXG3Shared;
class AGXG3Allocation;
class IOAccelMemoryMap;

struct AGXG3PerfCounterControl { UInt32 words[6]; };
static_assert(sizeof(AGXG3PerfCounterControl)==24, "A7 sampler control ABI");

/* Source pre-G10 HAL. No retained G4P sampler layout or virtual calls.
 * Shared owns the client buffer map; this owns its snapshot map/allocation.
 * Commands0..9 run under family serialization. Shared serializes10/11 with
 * its buffer lifetime. Firmware/shared storage outlives this object.
 */
class AGXG3PerfCounterSampler {
    struct Counter {
        UInt64 selection;
        UInt8 partition, slot, output;
        UInt8 padding[5];
    } counters[64] = {};
    AGXG3Accelerator *accelerator = nullptr;
    AGXG3ServiceRuntime *runtime = nullptr;
    AGXG3Shared *owner = nullptr;
    IOAccelMemoryMap *buffer = nullptr, *snapshot = nullptr;
    AGXG3Allocation *snapshot_allocation = nullptr;
    volatile UInt8 *parameters = nullptr;
    UInt32 used[7] = {}, count = 0, buffer_bytes = 0;
    UInt8 mode = 0, flags = 0;
    bool active = false, owns_buffer = false;
    void publishState();
    bool allocateSnapshot();
    void freeSnapshot();
    void flushBufferRange(UInt32, UInt32);
    void flushBufferSpan(UInt32, UInt32, UInt32);
    bool addCounter(const AGXG3PerfCounterControl *);
    bool generateCommands(void *, UInt32, UInt32 *) const;
    bool commitCounters();
    bool copyCommands(const AGXG3PerfCounterControl *) const;
public:
    void init(AGXG3Accelerator *, AGXG3ServiceRuntime *, void *sharedParameters);
    void free();
    void reset();
    bool hasOwner(const AGXG3Shared *shared) const { return owner==shared; }
    bool registerOwner(AGXG3Shared *, bool);
    void releaseOwner(AGXG3Shared *);
    bool bindBuffer(IOAccelMemoryMap *);
    bool releaseBuffer(IOAccelMemoryMap *, bool firmwareRunning);
    bool control(AGXG3PerfCounterControl *);
    OSArray *copyPartitionInfo() const;
};
#endif
