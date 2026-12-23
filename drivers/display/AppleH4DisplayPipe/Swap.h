/* Decode the kernel-owned swap prefix produced by the selected framebuffer. */
#pragma once
#include "Scanout.h"
#include "NativeSwapABI.h"

namespace N51Display {
struct SwapView {
    uintptr_t surfaces[3]={}; // Borrowed from the native request or framebuffer under its swap gate.
    N51H4::UILayer layers[3]; // Geometry/style only; surface adapter fills format/pitch.
    uint32_t enabled=0,width=0,height=0,background=0;
    uint16_t videoComponents[4]={};
    uint32_t tag=0;
    uint32_t changedLayers() const { return enabled&7U; }
    bool backgroundChanged() const { return enabled&0x80000000U; }
};

template<class T> inline T swapField(const void *request,size_t offset) {
    T value;__builtin_memcpy(&value,static_cast<const uint8_t *>(request)+offset,sizeof(value));
    return value;
}

inline int32_t decodeSwap(const void *request,size_t bytes,SwapView &output) {
    using namespace N51DisplayABI;
    static_assert(sizeof(N51H4::Rectangle)==16,"native four-int rectangle copy");
    if (!request || bytes<Swap_minimum_bytes) return N51H4::BadArgument;
    SwapView next;
    next.enabled=swapField<uint32_t>(request,Swap_enabled_field);
    next.background=swapField<uint32_t>(request,Swap_background_field);
    next.width=swapField<uint32_t>(request,Swap_frame_size_field);
    next.height=swapField<uint32_t>(request,Swap_frame_size_field+4);
    next.tag=swapField<uint32_t>(request,Swap_tag_field);
    if (next.changedLayers()&4U) for (unsigned i=0;i<4;++i)
        next.videoComponents[i]=swapField<uint16_t>(request,Swap_video_components_field+i*2);
    if (!next.width || !next.height || next.width>4095 || next.height>4095) return N51H4::BadArgument;
    for (unsigned layer=0;layer<3;++layer) {
        // The producer initializes geometry/clips only for changed layers.
        // Reading unchanged slots would interpret stale request-pool bytes.
        if (!(next.changedLayers()&(1U<<layer))) continue;
        next.surfaces[layer]=uintptr_t(swapField<uint64_t>(request,Swap_surface_field+layer*8));
        auto &value=next.layers[layer];value.present=next.surfaces[layer]!=0;
        if (!value.present) continue; // Null surface disables this layer.
        value.source=swapField<N51H4::Rectangle>(request,Swap_source_field+layer*16);
        value.destination=swapField<N51H4::Rectangle>(request,Swap_destination_field+layer*16);
        value.windowOption=swapField<uint32_t>(request,Swap_window_option_field+layer*4);
        value.samplePhase=swapField<float>(request,Swap_sample_phase_field+layer*4);
        value.transform=swapField<uint32_t>(request,Swap_transform_field+layer*4);
        value.clipCount=swapField<uint32_t>(request,Swap_clip_count_field+layer*4);
        if (value.clipCount>4) return N51H4::BadArgument;
        for (unsigned clip=0;clip<value.clipCount;++clip)
            value.clips[clip]=swapField<N51H4::Rectangle>(request,Swap_clips_field+layer*64+clip*16);
    }
    output=next;return N51H4::Success;
}
}
