/* Typed iOS 13 IOSurface metadata for the restored N51 scanout path. */
#pragma once
#include <IOKit/IOMemoryDescriptor.h>
#include <libkern/c++/OSObject.h>
#include "Scanout.h"
#include "Video.h"
#include "VideoDither.h"

namespace N51Display {
struct SurfacePlane {
    // Borrowed from the IOSurface prepared by the native framebuffer.
    IOMemoryDescriptor *memory = nullptr;
    UInt32 offset = 0, bytes = 0, rowBytes = 0, width = 0, height = 0, format = 0;
    bool strideInQuads = false;
};
IOReturn readSurfacePlane(OSObject *, UInt32 plane, SurfacePlane &);
// Source/destination/clip rectangles come from the native swap separately.
// On failure neither the caller's layer nor plane record is changed.
IOReturn readUISurface(OSObject *, N51H4::UILayer &, SurfacePlane &);
IOReturn readVideoSurface(OSObject *,const N51H4::VideoRequest &,N51H4::VideoLayer &,SurfacePlane (&)[2]);
void readVideoDither(OSObject *,N51H4::VideoDither &);
}
