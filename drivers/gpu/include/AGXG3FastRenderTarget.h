#ifndef A7_GPU_FAST_RENDER_TARGET_H
#define A7_GPU_FAST_RENDER_TARGET_H
#include "AGXG3WorkBindings.h"
#include <libkern/c++/OSObject.h>

struct AGXG3FastRenderTargetParameters {
    UInt32 x;
    UInt32 y;
    UInt32 width;
    UInt32 height;
    UInt32 samples;
    UInt32 positions[16];
    UInt32 reserved84[3];
};
static_assert(sizeof(AGXG3FastRenderTargetParameters) == 96, "A7 standalone render payload+560 parameters");

/* On13 OSObject, the first u32 reuses its tail padding at+12, as both native
 * classes do. Parameters occupy12..107; padding108..111 and156..159 is not
 * changed by load/update. Caller serializes state and keeps it through use.
 */
class AGXG3FastRenderTarget : public OSObject {
    OSDeclareDefaultStructors(AGXG3FastRenderTarget)
    AGXG3FastRenderTargetParameters parameters;
    AGXG3RenderRegisterBinding encoded;
public:
    using OSObject::init;
    virtual bool validateRegion(const AGXG3FastRenderTargetParameters *);
    virtual UInt32 update();
    bool load(const AGXG3FastRenderTargetParameters *);
    const AGXG3RenderRegisterBinding *registerBinding() const { return &encoded; }
};
static_assert(sizeof(AGXG3FastRenderTarget) == 160, "source13 fast render target");
#endif
