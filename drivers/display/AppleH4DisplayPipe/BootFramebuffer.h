/* Apple Inc., N51/16H88 H4 startup framebuffer register capture.
 * Base values are kept as raw register values; no physical-address or MMU
 * interpretation is invented here. The native IOMFB boot consumer owns that.
 */
#pragma once
#include "Registers.h"

namespace N51H4 {
struct BootFramebuffer {
    uint32_t descriptor[12]={}; // format, plane count, bpp, strides and base/flags.
    uint32_t width=0,height=0,layer=UINT32_MAX;
    bool present() const { return layer<2; }
};
static_assert(sizeof(BootFramebuffer::descriptor)==48,"native default framebuffer descriptor extent");

template<class Bus> int32_t captureBootFramebuffer(Bus &bus,bool powered,BootFramebuffer &output) {
    if (!powered) return NotReady;
    BootFramebuffer next;
    const uint32_t control=bus.read(PipeControl);
    if (control&0x100) next.layer=0;
    else if (control&0x200) next.layer=1;
    else { output=next;return Success; }
    const uint32_t bank=0x4000+next.layer*0x1000;
    next.descriptor[4]=bus.read(bank+0x48)&~63U;
    const uint32_t format=(bus.read(bank+0x40)>>8)&7U;
    next.descriptor[0]=format==0 ? 0x42475241U : (format==1 ? 0x52474241U : 0x4c353635U);
    next.descriptor[1]=1;next.descriptor[2]=format<2 ? 4 : 2;
    next.descriptor[8]=bus.read(bank+0x44);
    const uint32_t begin=bus.read(bank+0x60),end=bus.read(bank+0x70);
    // Keep the original 14-bit window masks and unsigned subtraction. The
    // runtime validates the result before publishing it to the parent.
    next.width=((end>>16)&0x3fffU)-((begin>>16)&0x3fffU);
    next.height=(end&0x3fffU)-(begin&0x3fffU);
    output=next;return Success;
}

inline bool validBootFramebuffer(const BootFramebuffer &value) {
    if (!value.present() || !value.width || !value.height || value.width>4095 || value.height>4095
        || value.descriptor[1]!=1) return false;
    const unsigned bytes=value.descriptor[0]==0x4c353635U ? 2 : 4;
    if (value.descriptor[0]!=0x4c353635U && value.descriptor[0]!=0x42475241U && value.descriptor[0]!=0x52474241U)
        return false;
    if (value.descriptor[2]!=bytes || (value.descriptor[4]&63U)
        || value.descriptor[4]<value.width*bytes) return false;
    const unsigned unused[]={3,5,6,7,9,10,11};
    for (unsigned i:unused) if (value.descriptor[i]) return false;
    return true;
}
}
