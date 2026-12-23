/* Original private encoder context helpers, N51 AppleVXE380 445.6.0. */
#ifndef A7_VXE_CONTEXT_H
#define A7_VXE_CONTEXT_H
#include "RestoredTypes.h"

class VXE380DPB {
public:
    UInt32 deviceType;
    UInt32 maximumFrames;
    UInt32 width;
    UInt32 height;
    UInt32 pixels;
    UInt32 clientIndex;
    UInt32 profile;
    UInt32 level;
    UInt8 records[3440 - 32];
    VXE380DPB(UInt32 width, UInt32 height, UInt32 profile, UInt32 level, UInt32 clientIndex, UInt32 deviceType);
    static void *operator new(size_t);
    static void operator delete(void *);
    IOReturn createReferenceFrames(UInt32 count, VXE380MemoryInfo *pictures, UInt32 paired);
    void reset();
};
static_assert(sizeof(VXE380DPB) == 3440, "Donor DPB allocation size");
static_assert(__builtin_offsetof(VXE380DPB, records) == 32, "Donor DPB profile header");
UInt32 VXE380ResetDefaultERC(void *controller);
void VXE380RestoreDPBSnapshot(void *dpb, const void *snapshot, UInt32 frameNumber);
#endif
