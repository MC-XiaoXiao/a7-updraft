/* Apple IOSurface metadata uses the selected provider's typed ABI. */
#include "Surface.h"
#include "SurfaceLayout.h"
#include "NativeSurfaceABI.h"
#if N51_SURFACE_PROPERTY_RETAINED
#include <libkern/c++/OSSharedPtr.h>
#endif
#include "NativeDisplayMemory.h"
#include <IOKit/IOLib.h>
#include <libkern/c++/OSArray.h>
#include <libkern/c++/OSDictionary.h>
#include <libkern/c++/OSNumber.h>
#include <libkern/c++/OSSymbol.h>

void N51Display::readVideoDither(OSObject *surface,N51H4::VideoDither &state)
{
    state.defaults=true;
    UInt32 seed=0;
    auto *key=OSSymbol::withCString("IOSurfaceDisplayDitherThresholds");
    auto *property=N51DisplayABI::surfaceProperty<OSObject>(surface,key,&seed);
    if (key) key->release();
    if (!property) return;
#if N51_SURFACE_PROPERTY_RETAINED
    OSSharedPtr<OSObject> owner(property, OSNoRetain);
#endif
    auto *dictionary=OSDynamicCast(OSDictionary,property);
    if (!dictionary) {
        IOLog("N51 display: invalid video dither dictionary\n");return;
    }
    const char *names[]={"IOSurfaceDisplayDitherYThresholds",
        "IOSurfaceDisplayDitherCrThresholds","IOSurfaceDisplayDitherCbThresholds"};
    OSArray *arrays[3];
    for (unsigned channel=0;channel<3;++channel)
        arrays[channel]=OSDynamicCast(OSArray,dictionary->getObject(names[channel]));
    if (!arrays[0] || !arrays[1] || !arrays[2]
        || arrays[0]->getCount()!=6 || arrays[1]->getCount()!=6 || arrays[2]->getCount()!=6) {
        IOLog("N51 display: invalid video dither threshold arrays\n");return;
    }
    UInt32 *channels[]={state.y,state.cr,state.cb};
    for (unsigned i=0;i<6;++i) for (unsigned channel=0;channel<3;++channel) {
        auto *number=OSDynamicCast(OSNumber,arrays[channel]->getObject(i));
        channels[channel][i]=number ? number->unsigned32BitValue() : 0;
    }
    state.defaults=false;
}

IOReturn N51Display::readSurfacePlane(OSObject *surface, UInt32 plane, SurfacePlane &output)
{
    using namespace N51DisplayABI;
    if (!surface || !surface->metaCast("IOSurface")) return kIOReturnBadArgument;
    const UInt32 planes = surfacePlaneCount(surface);
    if (plane >= (planes ? planes : 1U)) return kIOReturnBadArgument;
    SurfacePlane value;
    value.memory = surfaceDescriptor<IOMemoryDescriptor>(surface);
    if (!value.memory) return kIOReturnNotReady;
    value.offset = surfaceOffset(surface,plane);
    value.bytes = surfaceSize(surface,plane);
    value.rowBytes = surfaceStride(surface,plane);
    value.width = surfaceWidth(surface,plane);
    value.height = surfaceHeight(surface,plane);
    value.format = surfaceFormat(surface);
    value.strideInQuads = surfaceStrideInQuads(surface);
    const UInt64 length = value.memory->getLength();
    if (!value.bytes || !value.rowBytes || !value.width || !value.height
        || value.offset > length || value.bytes > length-value.offset
        || !validPlaneLayout(value.offset,value.bytes,value.rowBytes,value.height,value.strideInQuads))
        return kIOReturnBadArgument;
    output = value;
    return kIOReturnSuccess;
}

IOReturn N51Display::readUISurface(OSObject *surface, N51H4::UILayer &layer, SurfacePlane &output)
{
    SurfacePlane value;
    const IOReturn result=readSurfacePlane(surface,0,value);
    if (result) return result;
    if (!N51H4::uiFormat(value.format)) return kIOReturnUnsupported;
    // These six UI formats store a single packed plane. Multi-plane video
    // formats are handled by the video path, not interpreted as a UI buffer.
    if (N51DisplayABI::surfacePlaneCount(surface)>1) return kIOReturnUnsupported;
    N51H4::UILayer input=layer;
    input.present=true;input.format=value.format;
    input.offset=value.offset;input.stride=value.rowBytes;
    input.strideInQuads=value.strideInQuads;
    if (input.source.x<0 || input.source.y<0 || input.source.width<=0 || input.source.height<=0
        || UInt64(input.source.x)+UInt32(input.source.width)>value.width
        || UInt64(input.source.y)+UInt32(input.source.height)>value.height) return kIOReturnBadArgument;
    layer=input;output=value;
    return kIOReturnSuccess;
}

IOReturn N51Display::readVideoSurface(OSObject *surface,const N51H4::VideoRequest &request,
    N51H4::VideoLayer &output,SurfacePlane (&planes)[2])
{
    SurfacePlane values[2];
    IOReturn result=readSurfacePlane(surface,0,values[0]);
    if (result) return result;
    const unsigned count=N51H4::videoPlanes(values[0].format);
    if (!count) return kIOReturnUnsupported;
    const UInt32 actual=N51DisplayABI::surfacePlaneCount(surface);
    if ((count==2 && actual!=2) || (count==1 && actual>1)) return kIOReturnBadArgument;
    if (count==2) {
        result=readSurfacePlane(surface,1,values[1]);
        if (result) return result;
    }
    const auto &source=request.geometry.source;
    if (source.x<0 || source.y<0 || source.width<=0 || source.height<=0
        || UInt64(source.x)+UInt32(source.width)>values[0].width
        || UInt64(source.y)+UInt32(source.height)>values[0].height) return kIOReturnBadArgument;
    if (count==2) {
        const UInt64 right=(UInt64(source.x)+UInt32(source.width)+1)/2;
        UInt64 bottom=UInt64(source.y)+UInt32(source.height);
        if (values[0].format==0x34323066 || values[0].format==0x34323076) bottom=(bottom+1)/2;
        if (right>values[1].width || bottom>values[1].height) return kIOReturnBadArgument;
    }
    N51H4::VideoLayer value;
    value.present=true;value.source=source;value.destination=request.geometry.destination;
    value.format=values[0].format;value.tiled=values[0].strideInQuads;
    value.matrix=N51H4::videoMatrix(value.format,N51DisplayABI::surfaceConversionHint(surface),request.expandedRange);
    for (unsigned i=0;i<count;++i) { value.offsets[i]=values[i].offset;value.strides[i]=values[i].rowBytes; }
    for (unsigned i=0;i<4;++i) value.components[i]=request.components[i];
    result=N51H4::validateVideo(value);
    if (result) return result;
    output=value;planes[0]=values[0];planes[1]=values[1];
    return kIOReturnSuccess;
}
