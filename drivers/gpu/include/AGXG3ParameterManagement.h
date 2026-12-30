#ifndef A7_GPU_PARAMETER_MANAGEMENT_H
#define A7_GPU_PARAMETER_MANAGEMENT_H
#include "AGXG3WorkTypes.h"
#include "AGXG3ParameterBufferResources.h"
#include "AGXG3ParameterBufferPool.h"
#include "AGXG3ParameterBufferMapping.h"
#include "AGXG3ParameterIDManager.h"
#include "AGXG3Work.h"
#include <libkern/c++/OSObject.h>
#include <IOKit/IOLocks.h>
#include <sys/queue.h>

#if !AGX_IOGPU_FAMILY
class IOAccelTask;
class IOAccelEventMachine2;
class IOAccelChannel2;
#endif

struct AGXG3ParameterStatistics {
    IOLock *lock;
    UInt32 peak_bytes, current_bytes;
};
static_assert(sizeof(AGXG3ParameterStatistics) == 16, "borrowed parameter statistics");

struct AGXG3ParameterManagementConfiguration {
    AGXG3ParameterBufferResourceConfiguration resources;
    UInt32 minimum_blocks, maximum_blocks, never_memless_blocks;
    bool adaptive_memless;
    AGXG3ParameterStatistics *statistics;
};
static_assert(sizeof(AGXG3ParameterManagementConfiguration) == 40, "resolved parameter-manager inputs");

/* Concrete source-owned IOKit object. Family resources, mappings and blocks
 * use13 ABI; firmware records remain A7. This implements initial physical
 * backing,13 resize/prepare and frame-event bookkeeping. The GL context owns
 * owner/shared/task/events and serializes operations and GPU retirement.
 */
class AGXG3ParameterManagement : public OSObject {
    OSDeclareDefaultStructors(AGXG3ParameterManagement)
    IOGraphicsAccelerator2 *owner;
    IOAccelShared2 *shared;
    IOAccelTask *task;
    IOAccelEventMachine2 *events;
    AGXG3ParameterBufferResources resources;
    AGXG3ParameterBufferPool pool;
    AGXG3ParameterBufferMapping mapping;
    AGXG3ParameterBufferBlock *first = nullptr;
    AGXG3ParameterBufferBlock **last = &first;
    AGXG3ContextWaitList pending;
    UInt32 active_bytes = 0;
    UInt32 minimum_blocks, capacity, maximum_blocks, never_memless_blocks;
    UInt8 dirty = 1;
    IOLock *mutex = nullptr;
    AGXG3ParameterBufferBlockPhysical **prepared_blocks = nullptr;
    AGXG3ParameterBufferBlockPhysical *first_immediate = nullptr;
    UInt32 prepared_count = 0;
    UInt32 previous_tail_meta = 0;
    AGXG3ParameterBufferBlock *growing_first = nullptr;
    AGXG3ParameterBufferBlock **growing_last = &growing_first;
    AGXG3ParameterBufferBlock *retired_first = nullptr;
    AGXG3ParameterBufferBlock **retired_last = &retired_first;
    AGXG3ParameterStatistics *statistics;
    UInt64 last_sample_time = 0, resize_time, last_submit_time;
    UInt64 recent_peak = 0, smoothed_peak = 0;
    UInt32 ever_memless_blocks, adaptive_blocks = 0;
    UInt32 decrease_count = 0, adaptive_bytes = 0;
    UInt32 growth_meta = 0, shrink_meta = 0, old_tail_meta = 0;
    bool adaptive_memless, deferred_reset = false, purged = false;
    AGXG3ContextWaitList *frame_waits = nullptr;
    UInt32 frame_count, frame_index = 0;
    AGXG3ParameterIDBinding hardware_binding;
    TAILQ_ENTRY(AGXG3ParameterManagement) service_link = {};
    friend class AGXG3ParameterRegistry;
    static void appendTo(AGXG3ParameterBufferBlock *, AGXG3ParameterBufferBlock **&);
    static void removeFrom(AGXG3ParameterBufferBlock *, AGXG3ParameterBufferBlock **&);
    void append(AGXG3ParameterBufferBlock *);
    void remove(AGXG3ParameterBufferBlock *);
    void mergeGrowing();
    void releaseRetired();
    void updateCurrentStatistics();
public:
    using OSObject::init;
    static AGXG3ParameterManagement *fromHardwareBinding(AGXG3ParameterIDBinding *);
    static AGXG3ParameterManagement *withConfiguration(IOGraphicsAccelerator2 *, IOAccelShared2 *,
        IOAccelTask *, IOAccelEventMachine2 *, const AGXG3ParameterManagementConfiguration *);
    bool init(IOGraphicsAccelerator2 *, IOAccelShared2 *, IOAccelTask *, IOAccelEventMachine2 *,
        const AGXG3ParameterManagementConfiguration *);
    void free() override;
    bool prepare();
    UInt32 growImmediately();
    bool update(UInt32 requestedBytes);
    virtual bool shrink(UInt64 now);
    UInt8 changes(UInt32 *shrinkMETA, UInt32 *growthMETA, UInt32 *oldTailMETA) const;
    void didSubmit();
    void advanceFrame();
    void captureFrameEvents(AGXG3ContextWaitList *) const;
    void captureLookupEvents(AGXG3ContextWaitList *) const;
    void beginChannelUse(IOAccelChannel2 *, bool write);
    void endChannelUse(IOAccelChannel2 *);
    void bindTAWork(AGXG3TAWork *) const;
    void bindRenderWork(AGXG3RenderWork *) const;
#if !AGX_IOGPU_FAMILY
    void reportMemory(void *report, UInt32 processID);
#endif
    void recordFrameEvents(IOAccelChannel2 *);
    void releaseRetiredIndices() { releaseRetired(); }
    UInt32 currentFrameIndex() const { return frame_index; }
    UInt32 acquireHardwareID(UInt32 channel);
    AGXG3ParameterFrame *currentFrame() const { return frame(frame_index); }
    UInt64 currentFrameGPU() const { return frameGPU(frame_index); }
    void resetParameterState();
    UInt32 immediateHeadMETA() const;
    UInt32 immediatePreviousTailMETA() const { return previous_tail_meta; }
    /* The caller balances the three per-submission resource preparations
     * and the aggregate mapping after recording their original event waits.
     * FrameState remains prepared until native resource teardown.
     */
    void completeMapping() { mapping.complete(); }
    void completeSubmission();
    void buildLookup() { resources.buildLookup(first, active_bytes); }
    AGXG3WorkResource *resource(AGXG3ParameterBufferResources::Kind kind) const { return resources.resource(kind); }
    AGXG3ParameterFrame *frame(UInt32 index) const { return resources.frame(index); }
    UInt64 frameGPU(UInt32 index) const { return resources.frameGPU(index); }
    AGXG3ParameterBufferBlock *firstBlock() const { return first; }
    IOAccelMemoryMap *memoryMap() const { return mapping.memoryMap(); }
    UInt32 activeBytes() const { return active_bytes; }
    UInt8 dirtyState() const { return dirty; }
};
static_assert(sizeof(AGXG3ParameterManagement) == 528, "source parameter manager with service queue linkage");
#endif
