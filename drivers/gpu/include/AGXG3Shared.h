#ifndef A7_GPU_AGXG3_SHARED_H
#define A7_GPU_AGXG3_SHARED_H
#include "IOAccel13Shared.h"
#include "AGXG3NativeEvents.h"
#include <IOKit/IOLocks.h>
#include <IOKit/IOUserClient.h>
struct AGXG3PerfCounterControl;
class IOAccelMemoryMap;

/* Submission state on the13 shared/task/namespace prefix. The configured wait
 * count and its mask follow the original profile contract. The context owner
 * serializes use and outlives every command buffer borrowing this object.
 * A7 profiling uses source-owned state on this13 prefix.
 */
class AGXG3Shared : public IOAccelShared2 {
    OSDeclareDefaultStructors(AGXG3Shared)
    OSObject *scratch;
    AGXG3ContextWaitList all_events;
    UInt32 sequence;
    UInt32 wait_count;
    AGXG3ContextWaitList *waits;
    IOLock *profile_lock;
    UInt32 profile_state;
    UInt32 reserved340;
    OSObject *pool_a;
    OSObject *pool_b;
    IOAccelMemoryMap *profile_map;
    bool profile_registered;
    UInt8 reserved369[71];
public:
    static AGXG3Shared *create(UInt32 waitCount);
    bool init(IOGraphicsAccelerator2 *, task_t) override;
    void free() override;
    virtual void setPoolA(OSObject *);
    virtual void setPoolB(OSObject *);
    UInt32 reserveSequence();
    bool hasAvailableSequence();
    void waitForAvailableSequence();
    IOReturn performanceCounterControl(const AGXG3PerfCounterControl *, void *output);
    void releaseProfileBuffer();
    IOReturn registerCompletionPort(const io_user_reference_t *);
    UInt32 waitCount() const { return wait_count; }
    AGXG3ContextWaitList *allEvents() { return &all_events; }
    AGXG3ContextWaitList *sequenceEvents(UInt32 value) { return &waits[value & (wait_count-1)]; }
};
static_assert(sizeof(AGXG3Shared) == 440, "higher shared submission layout");
#endif
