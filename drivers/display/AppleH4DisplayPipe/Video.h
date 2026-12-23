/* N51 H4 video scanout, expressed independently of native IOSurface layout. */
#pragma once
#include "Scanout.h"
#include "Filter.h"

namespace N51H4 {
struct VideoLayer {
    bool present=false,tiled=false;
    Rectangle source,destination;
    uint32_t format=0,offsets[2]={},strides[2]={},matrix=0;
    uint16_t components[4]={};
};
struct VideoBudget {
    uint32_t panelWidth=0,sourceWidthLimit=2048,uiBytesPerPixel=0;
};
struct VideoAdmission {
    bool allowed=false,bandwidthExceeded=false;
};
struct VideoRequest {
    UILayer geometry;
    uint16_t components[4]={};
    bool replaceComponents=true,expandedRange=false;
    VideoBudget budget;
};

unsigned videoPlanes(uint32_t format);
uint32_t videoMatrix(uint32_t format,uint32_t conversionHint,bool expandedRange);
const uint32_t (&colorMatrix(uint32_t method))[15];
int32_t validateVideo(const VideoLayer &);
size_t videoCommands(const VideoLayer &,const Registers &);
unsigned uiBytesPerPixel(uint32_t format);
bool admitVideo(const VideoLayer &,const uint32_t (&widths)[2],const uint32_t (&heights)[2],const VideoBudget &);
VideoAdmission evaluateVideoBudget(const Rectangle &,const Rectangle &,bool planar,
    const uint32_t (&widths)[2],const uint32_t (&heights)[2],const VideoBudget &);
// Mapper first prepares all planes transactionally, before this function
// changes geometry/filter state. stage(plane) appends only the prepared MMU
// commands at the exact place used by the native FIFO program.
template<class Mapper> int32_t stageVideo(Registers &registers,Mapper &mapper,const VideoLayer &input) {
    const int32_t valid=validateVideo(input);
    if (valid) return valid;
    const size_t mappings=mapper.commandCount();
    if (mappings>48 || !registers.reserve(videoCommands(input,registers)+mappings)) return NoSpace;
    if (!input.present) {
        const uint32_t disabled[]={0x307cU,0x3080U,0x3084U,0x3088U,0x308cU,0x3090U,
                                   0x3074U,0x3078U,0x3094U,0x3098U,0x309cU,0x30a0U};
        for (uint32_t offset : disabled)
            registers.stage(offset,0);
        return registers.stage(0x2044,0xff0001);
    }
    const int32_t prepared=mapper.prepare(registers);
    if (prepared) return prepared;
    const auto &s=input.source;const auto &d=input.destination;
    const bool planar=videoPlanes(input.format)==2;
    const bool halfHeight=input.format==0x34323066 || input.format==0x34323076;
    const uint32_t x=uint32_t(s.x),y=uint32_t(s.y);
    const uint32_t chromaX=x/2,chromaY=halfHeight ? y/2 : y;
    const uint32_t color=(uint32_t(input.components[1])<<6 & 0x3fff00U)
        | (input.components[0]>>2) | (uint32_t(input.components[2])<<14 & 0x3fff0000U)
        | (uint32_t(input.components[3])<<22 & 0xff000000U);
    registers.stage(0x30a4,color);
    registers.stage(0x3070,uint32_t(!input.tiled)|(planar ? 0x100U : 0x200U));
    registers.stage(0x3074,(x<<16)|y);
    registers.stage(0x30b0,fixedPoint(x,16,16));registers.stage(0x30b8,fixedPoint(y,16,16));
    registers.stage(0x3078,(chromaX<<16)|chromaY);
    registers.stage(0x30b4,fixedPoint(chromaX,16,16));registers.stage(0x30bc,fixedPoint(chromaY,16,16));
    const int32_t mapped=mapper.stage(registers,0);
    if (mapped) return mapped;
    registers.stage(0x3d58,1);registers.stage(0x307c,input.offsets[0]);
    if (planar) {
        const int32_t chroma=mapper.stage(registers,1);
        if (chroma) return chroma;
        registers.stage(0x3d5c,1);registers.stage(0x3080,input.offsets[1]);
    }
    for (unsigned plane=0;plane<videoPlanes(input.format);++plane)
        registers.stage(0x3088+plane*4,((input.tiled ? input.strides[plane]<<4 : input.strides[plane])&~63U)|1U);
    const uint32_t width=uint32_t(s.width),height=uint32_t(s.height);
    const uint32_t cw=width/2 ? width/2 : 1U,ch=halfHeight ? (height/2 ? height/2 : 1U) : height;
    registers.stage(0x3094,(width<<16)|height);registers.stage(0x3098,(cw<<16)|ch);
    registers.stage(0x309c,(uint32_t(d.width)<<16)|uint32_t(d.height));
    registers.stage(0x30a0,(uint32_t(d.x)<<16)|uint32_t(d.y));
    registers.preBlendCSC(2,colorMatrix(input.matrix));
    const double ratios[4]={double(s.width)/d.width,double(s.height)/d.height,
                           double(s.width)*.5/d.width,
                           (input.format|0x10U)==0x34323276U ? double(s.height)/d.height
                                                           : double(s.height)*.5/d.height};
    // Native order is luma X, chroma X, luma Y, chroma Y. Tables remain
    // shared per orientation until FIFO submission, including cache hits.
    const unsigned order[]={0,2,1,3};
    const uint32_t ratioRegisters[]={0x30c8,0x30d0,0x30cc,0x30d4};
    for (unsigned index : order) if (registers.videoRatios[index]!=ratios[index]) {
        registers.stage(ratioRegisters[index],fixedPoint(ratios[index],12,20));
        const double scale=ratios[index]>1 ? 1/ratios[index] : 1;
        if (index==0 || index==2) stageHorizontalFilter(registers,index==0 ? 0x3100 : 0x3500,scale);
        else stageVerticalFilter(registers,index==1 ? 0x3900 : 0x3b00,scale);
        registers.videoRatios[index]=ratios[index];
    }
    return registers.stage(0x2044,0xff0101);
}
}
