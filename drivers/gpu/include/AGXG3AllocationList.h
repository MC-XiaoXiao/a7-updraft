#ifndef A7_GPU_AGXG3_ALLOCATION_LIST_H
#define A7_GPU_AGXG3_ALLOCATION_LIST_H
#include "IOAccel13Resource.h"
class IOAccelEventMachine2;
struct AGXG3ContextWaitList;

struct AGXG3AllocationReference {
    UInt32 handle;
    UInt16 access;
    UInt16 preserved;
};

/* Higher18-slot/184-byte allocation-list ABI. GL uses buckets0/1 for TA
 * reads/writes,2/3 for render. Bucket membership keeps original duplicates. */
class AGXG3AllocationList : public OSObject {
    OSDeclareDefaultStructors(AGXG3AllocationList)
public:
    struct Bucket {
        IOAccelResource2 **resources;
        UInt64 count;
        UInt64 capacity;
    };
private:
    Bucket access_lists[6];
    Bucket retained;
public:
    static AGXG3AllocationList *create();
    void free() override;
    virtual void initWithAllocationList(IOAccelShared2 *, const AGXG3AllocationReference *,
                                        UInt32 count, SInt32 *error, UInt32 *detail);
    virtual bool prepare();
    virtual void complete();
    /* GL uses readBit0 for TA, readBit2 for render. The matching write bucket
     * is readBit+1. The context owns initialized wait snapshots.
     */
    void beginChannelUse(IOAccelChannel2 *, UInt32 readBit, IOAccelEventMachine2 *,
                         AGXG3ContextWaitList *commandWaits);
    void collectBackingDependencies(UInt32 readBit, IOAccelEventMachine2 *, AGXG3ContextWaitList *);
    void collectRenderDependencies(IOAccelChannel2 *, IOAccelEventMachine2 *,
                                   AGXG3ContextWaitList *commandWaits,
                                   AGXG3ContextWaitList *backingWaits);
    void endChannelUse(IOAccelChannel2 *, UInt32 readBit);
    void recordRenderEvents(IOAccelChannel2 *render, IOAccelChannel2 *tiler);
    void mergeRenderEvents(IOAccelChannel2 *render, IOAccelEventMachine2 *,
                           const AGXG3ContextWaitList *backingWaits);
    const Bucket &accessList(unsigned bit) const { return access_lists[bit]; }
    const Bucket &resources() const { return retained; }
};
static_assert(sizeof(AGXG3AllocationReference) == 8, "native allocation token entry");
static_assert(sizeof(AGXG3AllocationList) == 184, "13 allocation-list layout");
#endif
