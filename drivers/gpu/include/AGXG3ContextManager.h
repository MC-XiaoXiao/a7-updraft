#ifndef A7_GPU_AGXG3_CONTEXT_MANAGER_H
#define A7_GPU_AGXG3_CONTEXT_MANAGER_H

#include "AGXG3NativeEvents.h"
#include "AGXG3FirmwareRuntime.h"

struct AGXG3ContextTask {
    AGXG3AddressSpace *space;
    int32_t ids[4];
    void init(AGXG3AddressSpace *addressSpace);
};

/* Normal G3 HAL profile: eight contexts, one reserved, per-task grouping off.
 * The accelerator serializes calls, retains tasks/event machine/runtime/kick,
 * and updates running with its own state. Native event stamps determine
 * eviction eligibility. releaseTask is for non-device tasks and follows
 * completed fences/invalidation. The reserved device record remains through
 * free, which follows release of every normal task. No page-table ownership
 * is taken.
 */
class AGXG3ContextManager {
public:
    bool init(AGXG3ContextTask *device, OSObject *events, AGXG3FirmwareRuntime *runtime,
              const AGXG3FirmwareKick *kick, uint32_t intervalSeconds);
    void setRunning(bool running);
    bool publishTask(AGXG3ContextTask *task);
    int32_t acquire(AGXG3ContextTask *task, uint32_t channel);
    void releaseTask(AGXG3ContextTask *task);
    // Recovery returns positive hardware IDs only; device0 and event policy stay.
    void resetTaskForFirmwareRestart(AGXG3ContextTask *task);
    int32_t contextForChannel(uint32_t channel) const;
    const uint32_t *channelContexts() const {
        return reinterpret_cast<const uint32_t *>(channel_contexts);
    }
    void free();

private:
    OSObject *event_machine;
    AGXG3FirmwareRuntime *firmware;
    const AGXG3FirmwareKick *firmware_kick;
    uint32_t interval_seconds;
    uint32_t channel_count;
    int32_t *channel_contexts;
    AGXG3ContextTask *owners[8];
    AGXG3ContextWaitList waits[8];
    uint32_t ages[8];
    uint32_t groups[8];
    int32_t free_ids[7];
    int32_t free_top;
    uint32_t generation;
    bool is_running;
};

#endif
