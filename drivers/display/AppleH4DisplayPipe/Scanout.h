/* Apple Inc., IOMobileFramebuffer-166.6.1 / N51 H4 UI scanout restoration.
 * Inputs are typed values obtained by the iOS 13 surface/swap adapter. No
 * IOSurface or framebuffer object offsets from the source kernel are reused.
 */
#pragma once
#include "Registers.h"

namespace N51H4 {
struct Rectangle { int32_t x=0,y=0,width=0,height=0; };
struct UILayer {
    bool present=false;
    Rectangle source,destination,clips[4];
    uint32_t clipCount=0,transform=0,windowOption=0;
    float samplePhase=0;
    uint32_t format=0x42475241,offset=0,stride=0;
    // Original IOSurface flag at +504 selects stride-in-quads and clears
    // source-format bit zero. Its higher-level storage semantics are left to
    // the native surface adapter; this is the observed hardware contract.
    bool strideInQuads=false;
};

struct RegisterValue { uint32_t offset=0,value=0; };
struct UIProgram {
    RegisterValue writes[32];
    size_t count=0,mappingIndex=0;
    bool needsMapping=false;
    void add(uint32_t offset,uint32_t value) { writes[count++]={offset,value}; }
    template<class Mapper> int32_t stage(Registers &registers,Mapper &mapper,unsigned layer) const {
        if (layer>1 || count>32 || mappingIndex>count) return BadArgument;
        const size_t mappingCommands=mapper.commandCount(layer,needsMapping);
        if (mappingCommands>499 || !registers.reserve(count+mappingCommands)) return NoSpace;
        for (size_t i=0;i<count;++i)
            if (!registers.shadow(writes[i].offset)) return BadArgument;
        // Mapper must fail before staging anything (Mmu::prepare contract).
        // Prepare first so a failed translation cannot mutate UI shadow state.
        const size_t start=registers.count;
        if (needsMapping) {
            const int32_t result=mapper.stage(registers,layer);
            if (result) return result;
        }
        for (size_t i=0;i<count;++i) {
            registers.stage(writes[i].offset,writes[i].value);
            if (needsMapping && i<mappingIndex) {
                // Keep the native FIFO order: UI prefix, MMU addresses, tail.
                // Move entries only; pointers still refer to shared shadows.
                const Command command=registers.commands[registers.count-1];
                for (size_t j=registers.count-1;j>start+i;--j)
                    registers.commands[j]=registers.commands[j-1];
                registers.commands[start+i]=command;
            }
        }
        return Success;
    }
};

inline bool uiFormat(uint32_t format) {
    return format==0x41524742 || format==0x42475241 || format==0x52474241
        || format==0x34343434 || format==0x35353531 || format==0x4c353635;
}

inline bool validRectangle(const Rectangle &r,unsigned coordinateBits,unsigned sizeBits) {
    return r.x>=0 && r.y>=0 && r.width>0 && r.height>0
        && uint32_t(r.x)<(1U<<coordinateBits) && uint32_t(r.y)<(1U<<coordinateBits)
        && uint32_t(r.width)<(1U<<sizeBits) && uint32_t(r.height)<(1U<<sizeBits);
}

// Original float_to_fixed: round away from zero at halves, clamp only the
// positive signed limit, then retain the requested total number of bits.
inline uint32_t fixedPoint(double value,unsigned integerBits,unsigned fractionalBits) {
    const unsigned total=integerBits+fractionalBits;
    const double scale=double(UINT64_C(1)<<fractionalBits);
    double scaled=value*scale+(value<0 ? -0.5 : 0.5);
    const double maximum=double((UINT64_C(1)<<(total-1))-1);
    if (scaled>maximum) scaled=maximum;
    return uint32_t(uint64_t(int64_t(scaled)) & ((UINT64_C(1)<<total)-1));
}

inline int32_t buildUI(unsigned layer,const UILayer &input,UIProgram &output) {
    if (layer>1) return BadArgument;
    UIProgram plan;
    const uint32_t bank=0x4000+layer*0x1000;
    const uint32_t blend=0x2040+layer*8;
    if (!input.present) {
        plan.add(bank+0x44,0);plan.add(bank+0x48,0);
        plan.add(bank+0x60,0);plan.add(bank+0x70,0);
        plan.add(blend,0xff0002U+layer);
        output=plan;return Success;
    }
    if (!uiFormat(input.format) || input.clipCount>4 || (input.transform!=0 && input.transform!=4)
        || !validRectangle(input.source,13,12) || !validRectangle(input.destination,11,12)
        || !(input.samplePhase>=-1 && input.samplePhase<=1)) return BadArgument;
    for (unsigned i=0;i<input.clipCount;++i) {
        const Rectangle &r=input.clips[i];
        if (r.width<0 || r.height<0 || r.x<0 || r.y<0 || r.x>16383 || r.y>16383
            || int64_t(r.x)+r.width>16383 || int64_t(r.y)+r.height>16383) return BadArgument;
    }
    uint32_t starts[4]={},ends[4]={},enabled=0;
    const unsigned windows=input.clipCount ? input.clipCount : 1;
    for (unsigned i=0;i<windows;++i) {
        const Rectangle &r=input.clipCount ? input.clips[i] : input.source;
        if (!r.width || !r.height) continue;
        starts[i]=(uint32_t(r.x)<<16)|uint32_t(r.y);
        ends[i]=(uint32_t(r.x+r.width)<<16)|uint32_t(r.y+r.height);
        enabled|=1U<<i;
    }
    const auto &src=input.source;const auto &dst=input.destination;
    const uint32_t width=src.width<32 ? 32U : uint32_t(src.width);
    const uint32_t height=src.height<16 ? 16U : uint32_t(src.height);
    const int32_t paddedX=src.width<32 ? src.x+src.width-32 : src.x;
    const int32_t paddedY=src.height<16 ? src.y+src.height-16 : src.y;
    const uint32_t x=paddedX<0 ? 0U : uint32_t(paddedX);
    const uint32_t y=paddedY<0 ? 0U : uint32_t(paddedY);
    const uint32_t sourcePosition=((x&0x1fff)<<16)|(y&0x1fff);
    const uint32_t sourceSize=((width&0xfff)<<16)|(height&0xfff);
    const float phaseX=float(input.samplePhase+float(x));
    const float phaseY=float(input.samplePhase+float(y));
    if (input.transform==4) {
        const uint32_t mirror=2*y+height;
        for (unsigned i=0;i<4;++i) if (enabled&(1U<<i)) {
            const uint32_t begin=starts[i],end=ends[i];
            starts[i]=(begin&0xffffc000U)|((mirror-end)&0x3fffU);
            ends[i]=(end&0xffffc000U)|((mirror-begin)&0x3fffU);
        }
    }
    plan.add(bank+0x4c,sourcePosition);plan.add(bank+0x50,sourceSize);
    for (unsigned i=0;i<4;++i) if (enabled&(1U<<i)) {
        plan.add(bank+0x60+i*4,starts[i]);plan.add(bank+0x70+i*4,ends[i]);
    }
    plan.add(bank+0x88,fixedPoint(double(src.width)/dst.width,12,20));
    plan.add(bank+0x8c,fixedPoint(double(src.height)/dst.height,12,20));
    plan.add(bank+0x80,fixedPoint(phaseX,16,16));plan.add(bank+0x84,fixedPoint(phaseY,16,16));
    plan.add(bank+0x54,((uint32_t(dst.x)&0x7ff)<<16)|(uint32_t(dst.y)&0x7ff));
    plan.add(bank+0x58,((uint32_t(dst.width)&0xfff)<<16)|(uint32_t(dst.height)&0xfff));
    uint32_t format=0x1000U|uint32_t(!input.strideInQuads)|(input.transform==4 ? 2U : 0);
    if (input.format==0x52474241) format|=0x100;
    else if (input.format==0x34343434) format|=0x200;
    else if (input.format==0x35353531) format|=0x300;
    else if (input.format!=0x41524742 && input.format!=0x42475241) format|=0x400;
    plan.add(bank+0x40,format);
    plan.needsMapping=true;plan.mappingIndex=plan.count;
    plan.add(bank+0x90,1);plan.add(bank+0x44,input.offset);
    const unsigned shift=input.strideInQuads ? 2 : 6;
    plan.add(bank+0x48,((input.stride>>shift)<<6)|2U);
    plan.add(bank+0x5c,enabled|(input.windowOption ? 0x100U : 0));
    plan.add(blend,0xff0202U+layer);
    output=plan;return Success;
}
}
