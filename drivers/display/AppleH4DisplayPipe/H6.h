/* Reconstructed from Apple Inc., N51/16H88 ADBE0H6Driver.
 * Register offsets are relative to the timing block, not the H4 pipe.
 * The iOS 13 adapter supplies register access and common driver state.
 */
#pragma once
#include <stdint.h>

namespace N51H6 {
constexpr int32_t Unsupported=int32_t(0xe00002c7U);
enum Register : uint32_t {
    Control=4,Horizontal=12,Vertical=16,Sync=20,Porch=24,
    Timing28=28,Timing32=32,Timing36=36,CRC=44,Interrupt=48
};

// The original private tail is 48 bytes. Bytes 12,13,17..19 are untouched
// by save/restore. Keep them so offline comparisons catch accidental writes.
struct SavedState {
    uint8_t flags[20]={};
    uint32_t timing[7]={};
};
static_assert(sizeof(SavedState)==48,"H6 saved register state");

template<class Bus> void save(SavedState &s,Bus &bus) {
    const uint32_t control=bus.read(Control);
    const unsigned shifts[]={8,10,12,16,18,19,20,21,22,23,24,25};
    for(unsigned i=0;i<12;++i)s.flags[i]=uint8_t((control>>shifts[i])&(i<4 ? 3U : 1U));
    s.flags[14]=uint8_t((control>>28)&1);
    s.flags[15]=uint8_t((control>>29)&1);
    s.flags[16]=uint8_t((control>>30)&1);
    const unsigned order[]={0,1,3,2,4,5,6};
    const uint32_t registers[]={Horizontal,Vertical,Sync,Porch,Timing28,Timing32,Timing36};
    for(unsigned i=0;i<7;++i)s.timing[order[i]]=bus.read(registers[order[i]]);
}

template<class Bus> void restore(const SavedState &s,Bus &bus) {
    bus.timings(false);
    const unsigned order[]={0,1,3,2,4,5,6};
    const uint32_t registers[]={Horizontal,Vertical,Sync,Porch,Timing28,Timing32,Timing36};
    for(unsigned i=0;i<7;++i)bus.write(registers[order[i]],s.timing[order[i]]);
    uint32_t control=0x0c00c000U;
    const unsigned shifts[]={8,10,12,16,18,19,20,21,22,23,24,25};
    for(unsigned i=0;i<12;++i)control|=uint32_t(s.flags[i]&(i<4 ? 3U : 255U))<<shifts[i];
    control|=uint32_t(s.flags[14])<<28;
    control|=uint32_t(s.flags[15])<<29;
    control|=uint32_t(s.flags[16])<<30;
    bus.write(Control,control);
}

template<class Bus> void setOutputMode(Bus &bus,uint32_t mode) {
    bus.write(Control,(bus.read(Control)&0xffff3fffU)|(uint32_t(mode==1)<<14)|0x8000U);
}

template<class Bus> void setChannels(Bus &bus,uint32_t a,uint32_t b,uint32_t c) {
    auto channel=[](uint32_t value) { return value==0 ? 0U : (value==1 ? 1U : 2U); };
    bus.write(Control,(bus.read(Control)&0xffffc0ffU)|(channel(a)<<8)|(channel(b)<<10)|(channel(c)<<12));
}

template<unsigned Bit,class Bus> void setFlag(Bus &bus,bool enabled) {
    static_assert(Bit<32,"H6 control bit");
    bus.write(Control,(bus.read(Control)&~(uint32_t(1)<<Bit))|(uint32_t(enabled)<<Bit));
}

// Changing a bypass while timings run requires a stop/write/start sequence.
// Both the condition and the write are live bus operations, as in the donor.
template<class Bus> void writeControl(Bus &bus,uint32_t value) {
    if(bus.timingsEnabled()) {
        bus.timings(false);bus.write(Control,value);bus.timings(true);
    } else bus.write(Control,value);
}

// The common iOS 13 driver updates its software mask first. Preserve that
// ordering, including the unsupported changed-block case. On error the
// caller's changed pointer is untouched.
template<class Bus> int32_t setBlockState(Bus &bus,uint32_t block,bool on,bool *changed) {
    bool update=false;
    const int32_t result=bus.updateBlockState(block,on,&update);
    if(result)return result;
    if(update) {
        uint32_t control=bus.read(Control);
        switch(block) {
        case 6: control=(control&0xf7ffffffU)|(uint32_t(on)<<27);break;
        case 8: control=(control&0xfcffffffU)|(uint32_t(on)<<24)|(uint32_t(on)<<25);break;
        case 11:control=(control&0xfbffffffU)|(uint32_t(on)<<26);break;
        case 13:control=(control&0x8fffffffU)|(uint32_t(on)<<28)|(uint32_t(on)<<29)|(uint32_t(on)<<30);break;
        default:return Unsupported;
        }
        writeControl(bus,control);
    }
    if(changed)*changed=update;
    return 0;
}

template<class Bus> void readBlockStates(Bus &bus) {
    const uint32_t control=bus.read(Control);
    for(unsigned block=0;block<19;++block) {
        if(!bus.blockSupported(block))continue;
        bool enabled=false;
        switch(block) {
        case 6:enabled=control&0x08000000U;break;
        case 8:enabled=control&0x03000000U;break;
        case 11:enabled=control&0x04000000U;break;
        case 13:enabled=(control&0x70000000U)==0x70000000U;break;
        }
        // Original initialization ORs the detected bits into the native
        // mask; it does not clear a previous software value.
        if(enabled)bus.markBlockEnabled(block);
    }
}

template<class Bus> void enableInterrupt(Bus &bus) { bus.write(Interrupt,1); }
template<class Bus> uint32_t acknowledgeInterrupt(Bus &bus) {
    const uint32_t status=bus.read(Interrupt);
    bus.write(Interrupt,status);
    bus.recordInterrupt(status);
    return status;
}
template<class Bus> uint32_t readCRC(Bus &bus) {
    return bus.read(Control)&0x80U ? bus.read(CRC) : 0;
}
}
