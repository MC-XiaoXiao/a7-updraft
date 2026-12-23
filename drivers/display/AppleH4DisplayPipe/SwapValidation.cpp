/* Apple Inc. N51 H4 verify_swap and its hardware-specific validation rules. */
#include "H4DisplayPipe.h"
#include "Swap.h"
#include "NativeSwapValidation.h"

namespace {
using N51H4::Rectangle;
using N51Display::swapField;
using namespace N51DisplayABI;

SInt32 add(SInt32 a,SInt32 b) { return SInt32(UInt32(a)+UInt32(b)); }
SInt32 subtract(SInt32 a,SInt32 b) { return SInt32(UInt32(a)-UInt32(b)); }

bool normalizeRegions(void *request,const Rectangle &source,UInt32 layer,OSObject *surface)
{
    const unsigned countField=Swap_clip_count_field+layer*4;
    if (!swapField<UInt32>(request,countField)) return true;
    if (!n51_display_surface_is_rgb(surface)) return false;
    for (UInt32 i=0;i<swapField<UInt32>(request,countField);++i) {
        const unsigned offset=Swap_clips_field+layer*64+i*16;
        auto clip=swapField<Rectangle>(request,offset);
        if (add(clip.x,clip.width)>8192 || clip.width<1 || clip.height<1
            || add(clip.y,clip.height)>8192) return false;
        SInt32 width=add(clip.width,clip.x<source.x ? subtract(clip.x,source.x) : 0);
        if (clip.x<source.x) clip.x=source.x;
        if (add(width,clip.x)>add(source.width,source.x))
            width=subtract(add(source.width,source.x),clip.x);
        SInt32 height=add(clip.height,clip.y<source.y ? subtract(clip.y,source.y) : 0);
        if (clip.y<source.y) clip.y=source.y;
        if (add(height,clip.y)>add(source.height,source.y))
            height=subtract(add(source.height,source.y),clip.y);
        if (width<1 || height<1) clip={};
        else { clip.width=width;clip.height=height; }
        __builtin_memcpy(static_cast<UInt8 *>(request)+offset,&clip,sizeof(clip));
    }
    return true;
}
}

bool N51H4DisplayPipe::verifySwap(void *request)
{
    if (!N51NativeDisplayPipe::verifySwap(request)) return false;
    for (UInt32 layer=0;layer<3;++layer) {
        auto *surface=reinterpret_cast<OSObject *>(swapField<UInt64>(request,Swap_surface_field+layer*8));
        if (!n51_display_swap_layer_active(this,request,layer)) continue;
        const auto source=swapField<Rectangle>(request,Swap_source_field+layer*16);
        const auto destination=swapField<Rectangle>(request,Swap_destination_field+layer*16);
        if (!normalizeRegions(request,source,layer,surface)) return false;
        if (!n51_display_surface_layer_format(this,surface,layer)) return false;
        if (layer==2) {
            if (source.width<32 || source.height<16) return false;
        } else if (source.width>destination.width || source.height>destination.height) return false;
    }
    if (!verifyBandwidth(request)) return false;
    bool valid=true;
    for (UInt32 layer=0;layer<3;++layer) {
        if (!swapField<UInt64>(request,Swap_surface_field+layer*8)) continue;
        const UInt32 transform=swapField<UInt32>(request,Swap_transform_field+layer*4);
        if (transform && (layer==2 || transform!=4)) valid=false;
    }
    return valid;
}
