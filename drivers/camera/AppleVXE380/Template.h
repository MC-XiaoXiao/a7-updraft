/* N51 AppleVXE380 445.6.0 firmware template and H.264 element interfaces. */
#ifndef A7_VXE_TEMPLATE_H
#define A7_VXE_TEMPLATE_H
#include "RestoredTypes.h"

UInt32 VXE380PrepareTemplates(AppleVXE380Driver *, void *client, UInt32 sliceSize);
UInt32 VXE380PrepareSequenceHeader(AppleVXE380Driver *, void *video,
    UInt32 widthMB, UInt32 heightMB, UInt8 value9918,
    void *sequenceParams, void *crop, void *profile, UInt8 special);
UInt32 VXE380PreparePictureHeader(AppleVXE380Driver *, void *video,
    void *rate, void *parameters, SInt32 qp, UInt8 special);

class VXE380Bitstream {
    AppleVXE380Driver *driver;
    UInt32 *count;
    UInt8 **records;
public:
    VXE380Bitstream(AppleVXE380Driver *d, UInt32 *c, UInt8 **r)
        : driver(d), count(c), records(r) {}
    void addElement(UInt32 command);
    UInt32 writeBits(UInt32 value, UInt32 bits);
    UInt32 writeUpTo32Bits(UInt32 value, UInt32 bits);
    UInt32 writeUE(UInt32 value);
    UInt32 writeStartCode(UInt32 length);
    UInt32 writeVUI(const void *params);
    void writeScalingLists(const void *params, UInt32 eightByEight);
    UInt32 writeSPS(const void *params, const void *crop, const void *scaling, UInt32 special);
    UInt32 writePPS(const void *rate, const UInt8 *params, UInt32 special);
    UInt32 writeMVCPrefix(const void *params);
    UInt32 writeMVCSlice(UInt8 *dynamic, const void *params, UInt32 cabac, UInt32 idr);
    UInt32 writeSlice(UInt8 *dynamic, const void *params, UInt32 cabac, UInt32 idr,
                      const void *frame, UInt32 log2Frame, UInt32 log2POC, UInt8 pps);
};
#endif
