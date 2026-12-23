#include "AGXG3FastRenderTarget.h"
#include <IOKit/IOLib.h>

OSDefineMetaClassAndStructors(AGXG3FastRenderTarget, OSObject)

bool AGXG3FastRenderTarget::validateRegion(const AGXG3FastRenderTargetParameters *p)
{
    return UInt32(p->x+p->width) <= 0x4000 && UInt32(p->y+p->height) <= 0x4000;
}

bool AGXG3FastRenderTarget::load(const AGXG3FastRenderTargetParameters *p)
{
    memcpy(&parameters, p, sizeof(parameters));
    if (!validateRegion(&parameters))
        return false;
    update();
    return true;
}

UInt32 AGXG3FastRenderTarget::update()
{
    UInt32 x = parameters.x >> 5;
    UInt32 y = parameters.y >> 5;
    UInt32 width = ((parameters.x+parameters.width+31) >> 5)-x;
    UInt32 height = ((parameters.y+parameters.height+31) >> 5)-y;
    UInt32 samples = parameters.samples;
    UInt32 xScale = 1;
    UInt32 yScale = 1;
    if (samples >= 2) {
        xScale = samples == 8 ? 4 : 2;
        yScale = samples == 4 || samples == 8 ? 2 : 1;
        if (samples == 8)
            x *= 2;
        if (samples == 4 || samples == 8)
            y *= 2;
    }
    encoded.words120[8] = y | (x << 16);
    if (yScale == 2) {
        height *= 2;
        if (xScale == 4)
            width *= 2;
    }
    encoded.words120[1] = (width ? (width & 0x3ff) << 16 : 0x10000)
                       | (height ? height & 0x3ff : 1);
    UInt32 count = 0;
    switch (samples) {
    case 1: count = 2; break;
    case 2: count = 4; break;
    case 4: count = 8; break;
    case 8: count = 16; break;
    }
    UInt64 positions = 0;
    for (UInt32 i = 0; i < count; ++i)
        positions |= UInt64(parameters.positions[i]) << (4*i);
    encoded.word112 = positions;
    static const UInt32 sampleModes[4] = {0,1,2,3};
    UInt32 modeIndex = UInt32(31)-UInt32(__builtin_clz(samples));
    encoded.words120[0] = sampleModes[modeIndex];
    for (UInt32 i = 2; i < 8; ++i)
        encoded.words120[i] = 0;
    return width;
}
