#ifndef A7_GPU_G3_METAL_RUNTIME_H
#define A7_GPU_G3_METAL_RUNTIME_H
#include "AGXG3CommandQueue.h"
#include "AGXG3CLWorkStorage.h"
#include "AGXG3BlockFence.h"
class AGXG3B0Accelerator;
class AGXG3FirmwareSharedMemory;
struct AGXG3GLRuntimeConfiguration;

struct AGXG3MetalServiceInputs {
    const AGXG3QueueChannelStatistics *channel_statistics;
    bool track_aliases, serialize_resources;
};

// The final service owns this state. Initialize after firmware mappings,
// stamp tables and GL policy; free after the last queue/fence has retired.
class AGXG3MetalRuntime {
    AGXG3B0Accelerator *owner = nullptr;
    AGXG3CommandQueueConfiguration configuration = {};
    AGXG3CLChannelConfiguration compute = {};
    AGXG3CLWorkStorage storage;
    AGXG3BlockTimestampPool block_timestamps;
public:
    bool init(AGXG3B0Accelerator *, AGXG3FirmwareSharedMemory *,
              const AGXG3GLRuntimeConfiguration *, const AGXG3MetalServiceInputs *);
    void free();
    void setSamplerState(UInt8 active, UInt8 mode, bool synchronous);
};
#endif
