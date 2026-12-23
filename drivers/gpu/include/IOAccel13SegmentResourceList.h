#ifndef A7_GPU_IOACCEL13_SEGMENT_RESOURCE_LIST_H
#define A7_GPU_IOACCEL13_SEGMENT_RESOURCE_LIST_H
#include "IOAccel13Resource.h"

/* Native Metal resource-group packet; the middle48 bytes are preserved data
 * not consumed by the recovered list initializer. This is not GL's8-byte
 * allocation token format.
 */
struct IOAccelResourceGroup13 {
    UInt32 handles[6];
    UInt8 preserved[48];
    UInt16 access[6];
    UInt16 preserved84, count;
};
struct IOAccelResourceGroupList13 {
    UInt32 preserved[4], resource_count, group_count;
    IOAccelResourceGroup13 groups[0];
};
static_assert(sizeof(IOAccelResourceGroup13)==88,"native Metal resource group");
static_assert(sizeof(IOAccelResourceGroupList13)==24,"native group-list prefix");

/* Borrowed native packet-memory object. Its identity/lifetime is supplied by
 * the family queue caller; the retained initializer consumes its unlock.
 */
class IOAccelSegmentListMemory13;
class IOAccelSegmentResourceList : public OSObject {
    OSDeclareAbstractStructors(IOAccelSegmentResourceList)
    UInt64 nativeState[9];
public:
    void free() override;
    virtual void retainedNativeMethod_15();
    virtual bool prepare();
    virtual void complete();
    virtual bool initWithSharedResourceList(IOAccelShared2 *, const IOAccelResourceGroupList13 *,
                                             IOAccelSegmentListMemory13 *);
};
static_assert(sizeof(IOAccelSegmentResourceList)==88,"17H35 segment-list prefix");

#endif
