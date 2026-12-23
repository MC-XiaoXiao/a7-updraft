/* Apple Inc., N51/16H88 H4 program_hardware_gated output tail and
 * 81e7c44 prefetch programming. Policy is supplied by the gated controller;
 * no legacy framebuffer offsets or H7 register layouts belong here.
 */
#pragma once
#include "Video.h"

namespace N51H4 {
struct PrefetchPolicy {
    bool skip=false,memoryCacheActive=false;
    int32_t activeLayer=-1;
    bool earlyChipRevision=false;
};

struct FrameOutputPolicy {
    uint32_t width=0,colorMethod=0;
    PrefetchPolicy prefetch;
};

template<class Packet> inline int32_t stagePrefetch(Packet &registers,uint32_t width,const PrefetchPolicy &policy) {
    if (policy.skip) return Success;
    if (!registers.reserve(5)) return NoSpace;
    for (unsigned layer=0;layer<3;++layer) {
        const uint32_t mode=policy.memoryCacheActive && policy.activeLayer==int32_t(layer) ? 0xe00U : 0x100U;
        const bool early=policy.earlyChipRevision;
        if (layer<2) {
            const uint32_t value=width<=640 ? (early ? 12U : 24U) : (early ? 86U : 115U);
            registers.stage(0x403c+layer*0x1000,value|mode);
        } else {
            const uint32_t value=width<=640 ? (early ? 1U : 6U) : (early ? 8U : 57U);
            for (unsigned index=0;index<3;++index) registers.stage(0x3050+4*index,value|mode);
        }
    }
    return Success;
}
}
