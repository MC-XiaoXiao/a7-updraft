/* Native encoder records and algorithm interfaces, AppleVXE380 445.6.0. */
#ifndef A7_VXE_ENCODE_INTERNAL_H
#define A7_VXE_ENCODE_INTERNAL_H
#include "RestoredTypes.h"

struct VXE380PictureManagement {
    UInt32 words[13];
};
static_assert(sizeof(VXE380PictureManagement) == 52, "Donor picture management command");

UInt32 VXE380DefaultFrameType(void *, void *frame, UInt8 *drain);
UInt32 VXE380DefaultIntraWasInter(void *, void *frame);
bool VXE380DefaultNonReference(void *, void *frame);
void VXE380StreamingForcedFrames(void *, void *frame);
UInt32 VXE380StreamingFrameType(void *, void *frame, UInt8 *drain);
UInt32 VXE380CaptureFrameType(void *, void *frame);
void AppleVXE380UpdateStreamingDPB(void *, void *dpb, void *frame);

UInt32 VXE380EncodeDefaultERC(void *, void *videoParameters, void *futureFrame,
    void *frame, VXE380PictureManagement *, VXE380PictureManagement *, UInt32 *);
UInt32 VXE380EncodeStreamingERC(void *, void *videoParameters, void *frame,
    VXE380PictureManagement *, VXE380PictureManagement *, UInt32 *);
UInt32 VXE380EncodeCaptureERC(void *, void *videoParameters, void *frame,
    VXE380PictureManagement *, VXE380PictureManagement *, UInt32 *);
void VXE380StreamingEncoded(void *, void *frame);
void VXE380DefaultFrameSkipped(void *, void *frame);
UInt32 VXE380ManageDPB(void *, UInt32 mode, UInt32 usage, void *controller, void *frame);

IOReturn VXE380FillSliceMap(void *context, VXE380MemoryInfo *, void *frame,
    UInt32 randomSlices, UInt32 overrideSlices, UInt8 fixedSlices);
IOReturn VXE380CreateLongTermHeader(AppleVXE380Driver *, void *client, UInt32 slot,
    UInt32 intra, UInt32, UInt32, UInt32 idr, void *frame);
void VXE380DetileLuma(void *source, void *destination, UInt32 width, UInt32 height, UInt32 stride);
void VXE380DetileChroma(void *source, void *destination, UInt32 width, UInt32 height, UInt32 stride);
#endif
