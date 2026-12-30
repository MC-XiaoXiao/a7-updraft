/* Borrowed objects from the selected platform and IOSurface providers. */
#ifndef A7_VXE_NATIVE_PROVIDERS_H
#define A7_VXE_NATIVE_PROVIDERS_H
#include <IOKit/IOService.h>
#include <IOKit/IOMemoryDescriptor.h>
#include "VXESurfaceLayout.h"
class IOSurface : public OSObject {
public:
#ifdef VXE_SURFACE_ID_OFFSET
    UInt32 reserved12;
#endif
    UInt32 nativeSurfaceID;
    UInt32 getID() const { return nativeSurfaceID; }
    using FenceCallback = void (*)(void *, UInt64, IOSurface *, IOReturn);
#if VXE_DIRECT_SURFACE_CALLS
    void releaseSurface() { release(); }
    IOReturn lockSurface(UInt32, UInt32 *) asm("_n51_vxe_surface_lock");
    IOReturn unlockSurface(UInt32, UInt32 *) asm("_n51_vxe_surface_unlock");
#ifdef VXE_SURFACE_ID_OFFSET
    using PlaneValue = UInt64;
#else
    using PlaneValue = UInt32;
#endif
    PlaneValue getPlaneOffset(UInt32) asm("_n51_vxe_surface_plane_offset");
    PlaneValue getPlaneBytesPerRow(UInt32) asm("_n51_vxe_surface_bytes_per_row");
    IOReturn deviceLockSurface(UInt32) asm("_n51_vxe_surface_device_lock");
    IOReturn deviceUnlockSurface(UInt32) asm("_n51_vxe_surface_device_unlock");
    UInt32 createWriteFence(OSObject **, UInt32, UInt32, FenceCallback, void *, UInt64, UInt8)
        asm("_n51_vxe_surface_create_fence");
    UInt64 getProtectionFlags() asm("_n51_vxe_surface_protection_flags");
    IOMemoryDescriptor *getMemoryDescriptor(task_t) { return memoryDescriptor(); }
private:
    IOMemoryDescriptor *memoryDescriptor() asm("_n51_vxe_surface_descriptor");
#else
private:
    UInt64 retainedNativeState[121];
public:
    virtual void retainedSurfaceMethod15();
    virtual void releaseSurface();
    virtual void retainedSurfaceMethod17();
    virtual void retainedSurfaceMethod18();
    virtual void retainedSurfaceMethod19();
    virtual IOReturn lockSurface(UInt32, UInt32 *);
    virtual IOReturn unlockSurface(UInt32, UInt32 *);
    virtual void retainedSurfaceMethod22();
    virtual void retainedSurfaceMethod23();
    virtual void retainedSurfaceMethod24();
    virtual void retainedSurfaceMethod25();
    virtual IOMemoryDescriptor *getMemoryDescriptor(task_t);
    virtual void retainedSurfaceMethod27();
    virtual UInt32 getPlaneOffset(UInt32);
    virtual UInt32 getPlaneBytesPerRow(UInt32);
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
    virtual IOReturn deviceLockSurface(UInt32);
    virtual IOReturn deviceUnlockSurface(UInt32);
    virtual void retainedSurfaceMethod71();
    virtual void retainedSurfaceMethod72();
    virtual void retainedSurfaceMethod73();
    virtual void retainedSurfaceMethod74();
    virtual void retainedSurfaceMethod75();
    virtual void retainedSurfaceMethod76();
    virtual void retainedSurfaceMethod77();
    virtual UInt32 createWriteFence(OSObject **, UInt32, UInt32, FenceCallback, void *, UInt64, UInt8);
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
    virtual UInt64 getProtectionFlags();
    virtual void retainedSurfaceMethod97();
    virtual void retainedSurfaceMethod98();
    virtual void retainedSurfaceMethod99();
    virtual void retainedSurfaceMethod100();
    virtual void retainedSurfaceMethod101();
    virtual void retainedSurfaceMethod102();
    virtual void retainedSurfaceMethod103();
#endif
};
#if !VXE_DIRECT_SURFACE_CALLS
static_assert(sizeof(IOSurface) == 984, "17H35 borrowed surface");
#endif
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#ifdef VXE_SURFACE_ID_OFFSET
static_assert(__builtin_offsetof(IOSurface, nativeSurfaceID) == VXE_SURFACE_ID_OFFSET, "AVE surface ID");
#else
static_assert(__builtin_offsetof(IOSurface, nativeSurfaceID) == 12, "AVE surface ID");
#endif
#pragma clang diagnostic pop
class AppleARMIODevice : public IOService {
    OSDeclareDefaultStructors(AppleARMIODevice)
    UInt8 retainedNativeState[216 - 136];
public:
    virtual void retainedMethod168();
    virtual void retainedMethod169();
    virtual void retainedMethod170();
    virtual void retainedMethod171();
    virtual void retainedMethod172();
    virtual IOReturn powerGate(bool enable, UInt32 index);
    virtual IOReturn clockGate(bool enable, UInt32 *rate, UInt32 index);
    virtual void retainedMethod175();
    virtual void retainedMethod176();
    virtual void retainedMethod177();
};
static_assert(sizeof(AppleARMIODevice) == 216, "17H35 platform device");
class IOSurfaceRoot : public IOService {
#if VXE_DIRECT_SURFACE_CALLS
public:
    IOSurface *createSurface(task_t, OSDictionary *) asm("_n51_vxe_surface_create_surface");
    IOSurface *lookupSurface(UInt32, task_t) asm("_n51_vxe_surface_lookup_surface");
#else
    UInt8 retainedNativeState[480 - 136];
public:
    virtual void retainedMethod168();
    virtual void retainedMethod169();
    virtual void retainedMethod170();
    virtual IOSurface *createSurface(task_t, OSDictionary *);
    virtual IOSurface *lookupSurface(UInt32 surfaceID, task_t);
#endif
};
#if !VXE_DIRECT_SURFACE_CALLS
static_assert(sizeof(IOSurfaceRoot) == 480, "17H35 surface root");
#endif
#endif
