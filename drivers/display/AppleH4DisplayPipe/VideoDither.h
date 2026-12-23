/* Apple Inc., N51/16H88 H4 video dither (81e5680, 81e6fb4).
 * These registers are direct MMIO, separate from the parameter FIFO and
 * from the H6 output dither block. The caller holds powered register access.
 */
#pragma once
#include <stdint.h>

namespace N51H4 {
struct VideoDither {
    bool enabled=false,defaults=true;
    uint32_t y[6]={},cb[6]={},cr[6]={};

    template<class Bus> void program(Bus &bus) const {
        if (!enabled) return;
        for (unsigned i=0;i<6;++i) {
            const uint32_t value=defaults ? (i<3 ? 0U : 0xffffffU)
                : (y[i]&255U)|((cb[i]&255U)<<8)|((cr[i]&255U)<<16);
            bus.write(0x30dc+4*i,value);
        }
        bus.write(0x30d8,7);
    }

    template<class Bus> void setEnabled(Bus &bus,uint32_t value) {
        enabled=value!=0;
        if (enabled) {
            bus.write(0x3d04,0);
            for (unsigned i=0;i<12;++i) bus.write(0x3d08+4*i,i);
            bus.write(0x3d00,0x15);
            program(bus);
        } else {
            bus.write(0x30d8,0);
            bus.write(0x3d00,0);
        }
    }
};
}
