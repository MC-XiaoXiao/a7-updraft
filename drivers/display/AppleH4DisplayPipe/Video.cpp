#include "Video.h"
#include "ColorTables.h"

unsigned N51H4::videoPlanes(uint32_t format)
{
    switch(format) {
    case 0x34323066:case 0x34323076:case 0x34323266:case 0x34323276:return 2;
    case 0x79757666:case 0x79757673:return 1;
    default:return 0;
    }
}

uint32_t N51H4::videoMatrix(uint32_t format,uint32_t hint,bool expanded)
{
    if (!videoPlanes(format)) return 19;
    const bool range=format==0x34323076 || format==0x34323276 || format==0x79757673;
    if (hint==1 || hint==7) return range ? 15 : 14;
    return range ? (expanded ? 17 : 13) : 12;
}

const uint32_t (&N51H4::colorMatrix(uint32_t method))[15]
{
    return ColorMatrices[method<19 ? method : 19];
}

int32_t N51H4::validateVideo(const VideoLayer &input)
{
    if (!input.present) return Success;
    if (!videoPlanes(input.format) || !validRectangle(input.source,13,12)
        || !validRectangle(input.destination,12,12)) return BadArgument;
    for (unsigned plane=0;plane<videoPlanes(input.format);++plane) {
        if (!input.strides[plane] || (input.strides[plane]&(input.tiled ? 255U : 63U))) return BadArgument;
        if (!input.tiled && (input.offsets[plane]&63U)) return BadArgument;
    }
    return Success;
}

size_t N51H4::videoCommands(const VideoLayer &input,const Registers &registers)
{
    if (validateVideo(input)) return 0;
    if (!input.present) return 13;
    // Color/format/coordinates (8), plane ctrl/base/pitch (3 each), sizes and
    // destination (4), pre-blend CSC (12), blend control (1), scale/filter pairs.
    size_t count=25+3*videoPlanes(input.format);
    const auto &s=input.source;const auto &d=input.destination;
    const double ratios[4]={double(s.width)/d.width,double(s.height)/d.height,
                           double(s.width)*.5/d.width,
                           (input.format|0x10U)==0x34323276U ? double(s.height)/d.height
                                                           : double(s.height)*.5/d.height};
    for (unsigned i=0;i<4;++i) if (registers.videoRatios[i]!=ratios[i]) count+=2;
    return count;
}

unsigned N51H4::uiBytesPerPixel(uint32_t format)
{
    switch(format) {
    case 0x41524742:case 0x42475241:case 0x52474241:return 4;
    case 0x34343434:case 0x35353531:case 0x4c353635:return 2;
    default:return 0;
    }
}

bool N51H4::admitVideo(const VideoLayer &video,const uint32_t (&widths)[2],
    const uint32_t (&heights)[2],const VideoBudget &budget)
{
    if (!video.present) return true;
    if (validateVideo(video)) return false;
    return evaluateVideoBudget(video.source,video.destination,videoPlanes(video.format)==2,widths,heights,budget).allowed;
}

N51H4::VideoAdmission N51H4::evaluateVideoBudget(const Rectangle &s,const Rectangle &d,bool planar,
    const uint32_t (&widths)[2],const uint32_t (&heights)[2],const VideoBudget &budget)
{
    if (s.width<=0 || s.height<=0 || d.width<=0 || d.height<=0) return {};
    if (s.width<=d.width && s.height<=d.height) return {true,false};
    if (!budget.panelWidth) return {};
    const bool widthAllowed=uint32_t(s.width)<=budget.sourceWidthLimit;
    if (budget.uiBytesPerPixel>10) return {false,true};
    const uint64_t rows=uint64_t(heights[0])+uint32_t(d.height)-1;
    const uint64_t factor=widths[0]/budget.panelWidth;
    if (factor && rows>UINT64_MAX/factor) return {false,true};
    const uint64_t luma=rows*factor/uint32_t(d.height);
    if (luma>10) return {false,true};
    uint64_t chroma=luma;
    if (planar) {
        const uint64_t cr=uint64_t(heights[1])+uint32_t(d.height)-1;
        // UDIV precedes the multiply-by-two in the source instructions.
        // Moving the factor ahead of that truncating division changes admission.
        const uint64_t cf=(uint64_t(widths[1])/budget.panelWidth)*2;
        if (cf && cr>UINT64_MAX/cf) return {false,true};
        chroma=cr*cf/uint32_t(d.height);
        if (chroma>10) return {false,true};
    }
    const bool bandwidthExceeded=budget.uiBytesPerPixel+luma+chroma>=11;
    return {widthAllowed && !bandwidthExceeded,bandwidthExceeded};
}
