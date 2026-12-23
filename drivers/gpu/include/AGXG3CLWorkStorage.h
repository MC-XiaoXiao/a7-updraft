#ifndef A7_GPU_CL_WORK_STORAGE_H
#define A7_GPU_CL_WORK_STORAGE_H
#include "AGXG3FirmwareWorkPool.h"
#include "AGXG3FirmwareCommandStream.h"

/* Original FW shared-allocation compute phase: three records per resolved
 * channel depth,704-byte pool units and a192-byte engine2 stream per actual
 * pool slot. The final firmware service owns this storage. Stop GPU users
 * before free; channels borrow both objects through their configuration.
 */
class AGXG3CLWorkStorage {
    AGXG3FirmwareWorkPool records;
    AGXG3FirmwareCommandStream commands;
    bool records_prepared = false, commands_prepared = false;
public:
    bool init(AGXG3Accelerator *, UInt32 channelDepth, bool forceAddressBit31);
    void free();
    AGXG3FirmwareWorkPool *recordPool() { return &records; }
    AGXG3FirmwareCommandStream *commandStream() { return &commands; }
};
static_assert(sizeof(AGXG3CLWorkStorage)==176,"owned compute pool and stream");
#endif
