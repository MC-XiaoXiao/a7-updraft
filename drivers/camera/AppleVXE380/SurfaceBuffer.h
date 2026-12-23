/* H264IOSurfaceBuf from AppleVXE380 445.6.0, N51 16H88.
 * Native 17H35 IOSurface instances are accessed through NativeProviders.h.
 */
#ifndef A7_VXE_SURFACE_BUFFER_H
#define A7_VXE_SURFACE_BUFFER_H
#include <IOKit/IOMemoryDescriptor.h>
#include <IOKit/IOCommandGate.h>

class IOSurface;
class IOSurfaceRoot;

class H264IOSurfaceBuf {
public:
    volatile UInt8 fenceCalledBack;              // 0
    UInt8 retained1[7];
    IOCommandGate *commandGate;                  // 8
    UInt64 length;                              // 16
    UInt8 lockOptions;                          // 24
    UInt8 deviceLock;                           // 25
    UInt8 retained26[6];
    IOSurface *surface;                         // 32
    IOMemoryDescriptor *descriptor;              // 40
    IOMemoryMap *mapping;                        // 48
    IOPhysicalAddress64 physical;                // 56
    IOVirtualAddress kernelAddress;              // 64
    OSObject *readFence;                         // 72
    UInt32 surfaceID;                            // 80
    UInt32 debugFlags;                           // 84

    H264IOSurfaceBuf();
    ~H264IOSurfaceBuf();
    static void *operator new(size_t);
    static void operator delete(void *);
    IOReturn createBufferFromIOSurface(IOSurface *, IOSurfaceRoot *, IOService *,
        IOCommandGate *, UInt32 mapKernel, UInt8 options, UInt8 useDeviceLock,
        UInt8 waitFence, UInt32 flags, const char *label);
    IOReturn createBuffer(UInt32 size, IOSurfaceRoot *, IOService *, UInt32 cacheMode,
        UInt64 pixelFormat, UInt32 mapKernel, UInt8 options, UInt8 useDeviceLock,
        UInt32 flags, const char *label);
    void removeBuffer();
    void completeReadFence();
    UInt32 getSurfaceID();
    static void fenceCallback(void *, UInt64 ref, IOSurface *, IOReturn);
};
static_assert(sizeof(H264IOSurfaceBuf) == 88, "16H88 surface-buffer layout");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, commandGate) == 8, "16H88 command gate");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, length) == 16, "16H88 zeroed buffer state");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, lockOptions) == 24, "16H88 lock options");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, surface) == 32, "16H88 surface pointer");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, descriptor) == 40, "16H88 descriptor");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, mapping) == 48, "16H88 mapping");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, physical) == 56, "16H88 physical address");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, kernelAddress) == 64, "16H88 kernel address");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, readFence) == 72, "16H88 read fence");
static_assert(__builtin_offsetof(H264IOSurfaceBuf, debugFlags) == 84, "16H88 debug flags");
#endif
