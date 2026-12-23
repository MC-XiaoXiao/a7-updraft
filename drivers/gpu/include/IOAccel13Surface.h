#ifndef A7_GPU_IOACCEL13_SURFACE_H
#define A7_GPU_IOACCEL13_SURFACE_H
#include <libkern/c++/OSObject.h>
#include <IOKit/IOTypes.h>
#if __has_include("IOAccelSurfaceLayout.h")
#include "IOAccelSurfaceLayout.h"
#else
#define AGX_SURFACE_BYTES 984
#define AGX_SURFACE_HAS_DIRECT_WRITE_FENCE 0
#endif

/* Borrowed IOSurface interface for fence registration. */
class IOSurface : public OSObject {
    UInt64 nativeState[(AGX_SURFACE_BYTES - sizeof(OSObject)) / sizeof(UInt64)];
public:
    using FenceCallback = void (*)(void *, UInt64 generation, void *);
    virtual void retainedSurfaceMethod15();
#if AGX_SURFACE_HAS_DIRECT_WRITE_FENCE
    UInt32 createWriteFence(OSObject **result, UInt32 operation, UInt32 stream,
                            FenceCallback, void *context, UInt64 generation, UInt8 flags)
        asm("_agx_iosurface_create_write_fence");
#else
    virtual void retainedSurfaceMethod16();
    virtual void retainedSurfaceMethod17();
    virtual void retainedSurfaceMethod18();
    virtual void retainedSurfaceMethod19();
    virtual void retainedSurfaceMethod20();
    virtual void retainedSurfaceMethod21();
    virtual void retainedSurfaceMethod22();
    virtual void retainedSurfaceMethod23();
    virtual void retainedSurfaceMethod24();
    virtual void retainedSurfaceMethod25();
    virtual void retainedSurfaceMethod26();
    virtual void retainedSurfaceMethod27();
    virtual void retainedSurfaceMethod28();
    virtual void retainedSurfaceMethod29();
    virtual void retainedSurfaceMethod30();
    virtual void retainedSurfaceMethod31();
    virtual void retainedSurfaceMethod32();
    virtual void retainedSurfaceMethod33();
    virtual void retainedSurfaceMethod34();
    virtual void retainedSurfaceMethod35();
    virtual void retainedSurfaceMethod36();
    virtual void retainedSurfaceMethod37();
    virtual void retainedSurfaceMethod38();
    virtual void retainedSurfaceMethod39();
    virtual void retainedSurfaceMethod40();
    virtual void retainedSurfaceMethod41();
    virtual void retainedSurfaceMethod42();
    virtual void retainedSurfaceMethod43();
    virtual void retainedSurfaceMethod44();
    virtual void retainedSurfaceMethod45();
    virtual void retainedSurfaceMethod46();
    virtual void retainedSurfaceMethod47();
    virtual void retainedSurfaceMethod48();
    virtual void retainedSurfaceMethod49();
    virtual void retainedSurfaceMethod50();
    virtual void retainedSurfaceMethod51();
    virtual void retainedSurfaceMethod52();
    virtual void retainedSurfaceMethod53();
    virtual void retainedSurfaceMethod54();
    virtual void retainedSurfaceMethod55();
    virtual void retainedSurfaceMethod56();
    virtual void retainedSurfaceMethod57();
    virtual void retainedSurfaceMethod58();
    virtual void retainedSurfaceMethod59();
    virtual void retainedSurfaceMethod60();
    virtual void retainedSurfaceMethod61();
    virtual void retainedSurfaceMethod62();
    virtual void retainedSurfaceMethod63();
    virtual void retainedSurfaceMethod64();
    virtual void retainedSurfaceMethod65();
    virtual void retainedSurfaceMethod66();
    virtual void retainedSurfaceMethod67();
    virtual void retainedSurfaceMethod68();
    virtual void retainedSurfaceMethod69();
    virtual void retainedSurfaceMethod70();
    virtual void retainedSurfaceMethod71();
    virtual void retainedSurfaceMethod72();
    virtual void retainedSurfaceMethod73();
    virtual void retainedSurfaceMethod74();
    virtual void retainedSurfaceMethod75();
    virtual void retainedSurfaceMethod76();
    virtual OSObject *createFence(UInt32 operation, UInt32 stream);
    virtual UInt32 createWriteFence(OSObject **result, UInt32 operation, UInt32 stream,
                                    FenceCallback, void *context, UInt64 generation, UInt8 flags);
    virtual void retainedSurfaceMethod79();
    virtual void retainedSurfaceMethod80();
    virtual void retainedSurfaceMethod81();
    virtual void retainedSurfaceMethod82();
    virtual void retainedSurfaceMethod83();
    virtual void retainedSurfaceMethod84();
    virtual void retainedSurfaceMethod85();
    virtual void retainedSurfaceMethod86();
    virtual void retainedSurfaceMethod87();
    virtual void retainedSurfaceMethod88();
    virtual void retainedSurfaceMethod89();
    virtual void retainedSurfaceMethod90();
    virtual void retainedSurfaceMethod91();
    virtual void retainedSurfaceMethod92();
    virtual void retainedSurfaceMethod93();
    virtual void retainedSurfaceMethod94();
    virtual void retainedSurfaceMethod95();
    virtual void retainedSurfaceMethod96();
    virtual void retainedSurfaceMethod97();
    virtual void retainedSurfaceMethod98();
    virtual void retainedSurfaceMethod99();
    virtual void retainedSurfaceMethod100();
    virtual void retainedSurfaceMethod101();
    virtual void retainedSurfaceMethod102();
    virtual void retainedSurfaceMethod103();
#endif
};
static_assert(sizeof(IOSurface) == AGX_SURFACE_BYTES, "borrowed IOSurface size");
#endif
