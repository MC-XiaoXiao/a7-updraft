/* Replay the selected native parent's current frame after a hardware reset.
 * The caller holds the framebuffer swap gate and owns its surface references.
 */
#pragma once
#include "Swap.h"
#include "NativeCurrentFrameABI.h"

namespace N51Display {
inline int32_t decodeCurrentLayer(const void *owner,unsigned layer,SwapView &next) {
    using namespace N51DisplayABI;
    if (!owner || layer>2) return N51H4::BadArgument;
    next.surfaces[layer]=uintptr_t(swapField<uint64_t>(owner,Current_surface_field+layer*8));
    auto &value=next.layers[layer];value.present=next.surfaces[layer]!=0;
    if (!value.present) return N51H4::Success; // Native clear leaves old geometry behind.
    value.source=swapField<N51H4::Rectangle>(owner,Current_source_field+layer*16);
    value.destination=swapField<N51H4::Rectangle>(owner,Current_destination_field+layer*16);
    value.windowOption=swapField<uint32_t>(owner,Current_window_option_field+layer*4);
    value.samplePhase=swapField<float>(owner,Current_sample_phase_field+layer*4);
    value.transform=swapField<uint32_t>(owner,Current_transform_field+layer*4);
    value.clipCount=swapField<uint32_t>(owner,Current_clip_count_field+layer*4);
    if (value.clipCount>4) return N51H4::BadArgument;
    for (unsigned clip=0;clip<value.clipCount;++clip)
        value.clips[clip]=swapField<N51H4::Rectangle>(owner,Current_clips_field+layer*64+clip*16);
    return N51H4::Success;
}

inline int32_t decodeCurrentFrame(const void *owner,size_t bytes,SwapView &output) {
    using namespace N51DisplayABI;
    if (!owner || bytes<Current_minimum_bytes) return N51H4::BadArgument;
    SwapView next;
    // Restore all three fetch paths, including null surfaces that disable a
    // layer. There is no native request to complete for this transaction.
    next.enabled=0x80000007U;
    next.width=swapField<uint32_t>(owner,Current_frame_size_field);
    next.height=swapField<uint32_t>(owner,Current_frame_size_field+4);
    next.background=swapField<uint32_t>(owner,Current_background_field);
    if (!next.width || !next.height || next.width>4095 || next.height>4095) return N51H4::BadArgument;
    for (unsigned layer=0;layer<3;++layer) {
        const int32_t result=decodeCurrentLayer(owner,layer,next);
        if (result) return result;
    }
    if (next.surfaces[2]) for (unsigned i=0;i<4;++i)
        next.videoComponents[i]=swapField<uint16_t>(owner,Current_video_components_field+i*2);
    output=next;return N51H4::Success;
}

// Original H4 selects pending geometry only for changed layers, and current
// geometry for the others. It programs all three fetch paths on every frame.
inline int32_t decodeNativeFrame(const void *owner,size_t ownerBytes,const void *request,size_t requestBytes,
                                SwapView &output) {
    using namespace N51DisplayABI;
    if (!owner || ownerBytes<Current_minimum_bytes) return N51H4::BadArgument;
    SwapView next;
    const int32_t decoded=decodeSwap(request,requestBytes,next);
    if (decoded) return decoded;
    const uint32_t changed=next.changedLayers();
    for (unsigned layer=0;layer<3;++layer) if (!(changed&(1U<<layer))) {
        const int32_t result=decodeCurrentLayer(owner,layer,next);
        if (result) return result;
    }
    if (!next.backgroundChanged()) next.background=swapField<uint32_t>(owner,Current_background_field);
    // Original 81dceb8 selects pending components only for a changed video
    // layer with tag zero. Otherwise use the parent's saved components, even
    // when its old video surface is null and a new surface is being enabled.
    if (next.surfaces[2] && (!(changed&4U) || next.tag!=0)) for (unsigned i=0;i<4;++i)
        next.videoComponents[i]=swapField<uint16_t>(owner,Current_video_components_field+i*2);
    if (!next.surfaces[2]) for (auto &component:next.videoComponents) component=0;
    // This is the resolved hardware frame, not a replacement native request.
    // The real request retains its original changed mask and reference count.
    next.enabled=0x80000007U;next.tag=0;
    output=next;return N51H4::Success;
}
}
