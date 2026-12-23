#ifndef A7_GPU_G3_SEGMENT_RESOURCE_LIST_H
#define A7_GPU_G3_SEGMENT_RESOURCE_LIST_H
#include "IOAccel13SegmentResourceList.h"
class IOAccelChannel2;
class IOAccelEventMachine2;
struct AGXG3ContextWaitList;

/* A7 grouped resource semantics on the native13 family prefix. The new
 * driver registers this class; no G4P driver metaclass/factory is required.
 * Entries borrow Shared-owned resources. The caller prepares/completes the
 * list before releasing it, including duplicate resource entries.
 */
class AGXG3SegmentResourceList : public IOAccelSegmentResourceList {
    OSDeclareDefaultStructors(AGXG3SegmentResourceList)
public:
    struct Bucket { IOAccelResource2 **resources; UInt64 count, capacity; };
private:
    Bucket access_lists[6] = {}, prepared = {};
public:
    static AGXG3SegmentResourceList *withSharedResourceList(IOAccelShared2 *,
        const IOAccelResourceGroupList13 *, IOAccelSegmentListMemory13 *);
    void free() override;
    bool prepare() override;
    void complete() override;
    bool initWithSharedResourceList(IOAccelShared2 *, const IOAccelResourceGroupList13 *,
                                    IOAccelSegmentListMemory13 *) override;
    const Bucket &accessList(unsigned bit) const { return access_lists[bit]; }
    const Bucket &preparedResources() const { return prepared; }
    void collectComputeDependencies(IOAccelEventMachine2 *, AGXG3ContextWaitList *commands,
                                    AGXG3ContextWaitList *backing);
    void recordComputeEvents(IOAccelChannel2 *, IOAccelEventMachine2 *,
                             const AGXG3ContextWaitList *backing, bool serializeResources);
    void collectTADependencies(IOAccelEventMachine2 *, AGXG3ContextWaitList *);
    void collectRenderAliases(IOAccelEventMachine2 *, AGXG3ContextWaitList *);
    void recordTAEvents(IOAccelChannel2 *);
    void collectRenderDependencies(IOAccelEventMachine2 *, AGXG3ContextWaitList *,
                                   AGXG3ContextWaitList *backing, bool standalone);
    void recordCombinedRenderEvents(IOAccelChannel2 *render, IOAccelChannel2 *tiler);
    void recordStandaloneRenderEvents(IOAccelChannel2 *, IOAccelEventMachine2 *,
        const AGXG3ContextWaitList *backing, const AGXG3ContextWaitList *tiler);
};
static_assert(sizeof(AGXG3SegmentResourceList)==256,"A7 Metal allocation list on13");
#endif
