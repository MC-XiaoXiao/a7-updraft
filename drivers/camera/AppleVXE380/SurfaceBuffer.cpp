#include "SurfaceBuffer.h"
#include "NativeProviders.h"
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>
#include <libkern/c++/OSNumber.h>
#include <libkern/c++/OSDictionary.h>

extern "C" IOReturn n51_vxe_complete_fence(OSObject *, IOReturn);

// 16H88 0xfffffff0086ee960. The first 16 bytes are deliberately untouched.
H264IOSurfaceBuf::H264IOSurfaceBuf() {
    bzero(reinterpret_cast<UInt8 *>(this) + 16, 72);
    lockOptions = 0;
    deviceLock = 0;
}

// 16H88 0xfffffff0086ee990.
IOReturn H264IOSurfaceBuf::createBufferFromIOSurface(IOSurface *inputSurface,
    IOSurfaceRoot *, IOService *, IOCommandGate *gate, UInt32 mapKernel,
    UInt8 options, UInt8 useDeviceLock, UInt8 waitFence, UInt32 flags, const char *label) {
    IOReturn result = kIOReturnError;
    UInt32 immediate;
    UInt32 iterations;
    IOByteCount segmentLength;
    if (descriptor) {
        printf("H264IOSurfaceBuf ERROR: m_Buffer.pDiscreteDescriptor already in use\n");
        goto done;
    }
    debugFlags = flags;
    lockOptions = options;
    deviceLock = useDeviceLock;
    commandGate = gate;
    readFence = nullptr;
    surface = inputSurface;
    if (!surface) {
        printf("H264IOSurfaceBuf ERROR: lookupSurface failed ID %s\n", label);
        goto done;
    }
    if (surface->getProtectionFlags()) {
        printf("H264IOSurfaceBuf ERROR: IOSurface protected (ID = %s)\n", label);
        goto done;
    }
    if (waitFence) {
        fenceCalledBack = 0;
        immediate = surface->createWriteFence(&readFence, 1, 0, fenceCallback, this, 0, 0);
        if (debugFlags & 0x04000000)
            printf("VXE380 IOFence: createFence done %d readFence %p\n", immediate, readFence);
        if (!readFence) {
            printf("H264IOSurfaceBuf ERROR: m_Buffer.readFence == NULL\n");
            goto done;
        }
        if (!(immediate & 1)) {
            iterations = 0;
            if (!fenceCalledBack) {
                do {
                    ++iterations;
                    IOSleep(2);
                } while (iterations <= 99 && !fenceCalledBack);
            }
            if (fenceCalledBack != 1) {
                printf("VXE380 ERROR IOFence: m_FenceCalledBack = %d and HowManyTimes = %d\n",
                       fenceCalledBack, iterations);
                if (readFence) {
                    n51_vxe_complete_fence(readFence, kIOReturnError);
                    readFence->release();
                    readFence = nullptr;
                }
            }
            if (fenceCalledBack != 1) {
                printf("H264IOSurfaceBuf ERROR: m_FenceCalledBack = false\n");
                goto done;
            }
        }
    }
    if (deviceLock) {
        if (surface->deviceLockSurface(lockOptions)) {
            printf("H264IOSurfaceBuf ERROR: deviceLockSurface failed.\n");
            goto done;
        }
    } else if (surface->lockSurface(lockOptions, nullptr)) {
        printf("H264IOSurfaceBuf ERROR: lockSurface failed.\n");
        goto done;
    }
    descriptor = surface->getMemoryDescriptor(nullptr);
    if (!descriptor) {
        printf("H264IOSurfaceBuf ERROR: getMemoryDescriptor API failed.\n");
        goto done;
    }
    descriptor->retain();
    if (descriptor->prepare(kIODirectionInOut)) {
        printf("H264IOSurfaceBuf ERROR: pDiscreteDescriptor->prepare failed.\n");
        goto done;
    }
    physical = descriptor->getPhysicalSegment(0, &segmentLength, 0);
    if (!physical) {
        printf("  H264IOSurfaceBuf: m_Buffer.pDiscreteDescriptorPhysical NULL\n");
        goto done;
    }
    if (mapKernel) {
        mapping = descriptor->map(kIOMapAnywhere);
        if (!mapping) {
            printf("  H264IOSurfaceBuf: map failed\n");
            goto done;
        }
        kernelAddress = mapping->getVirtualAddress();
        if (!kernelAddress) {
            printf("  H264IOSurfaceBuf: m_Buffer.pDiscreteDescriptorKernelAddress NULL\n");
            goto done;
        }
    }
    length = descriptor->getLength();
    result = kIOReturnSuccess;
done:
    if (debugFlags & 0x40)
        printf("VXE380 CreateBufferFromCSID (%s)\t surf %p desc %p ph %p k %p\n",
               label, surface, descriptor, reinterpret_cast<void *>(physical),
               reinterpret_cast<void *>(kernelAddress));
    return result;
}

// 16H88 0xfffffff0086eecd0. 17H35 dispatches the same four callback arguments.
void H264IOSurfaceBuf::fenceCallback(void *target, UInt64 ref, IOSurface *inputSurface, IOReturn status) {
    auto buffer = static_cast<H264IOSurfaceBuf *>(target);
    if (!buffer || !inputSurface || status) {
        printf("VXE380D ERROR: io_fence_callback failed: target: %p ref: %p surf: %p ret: %d\n",
               target, reinterpret_cast<void *>(ref), inputSurface, status);
        return;
    }
    if (buffer->debugFlags & 0x04000000)
        printf("VXE380 IOFence: callback: target: %p ref: %p surf: %p ret: %d\n",
               target, reinterpret_cast<void *>(ref), inputSurface, 0);
    buffer->fenceCalledBack = 1;
}

// 16H88 0xfffffff0086ef16c.
IOReturn H264IOSurfaceBuf::createBuffer(UInt32 size, IOSurfaceRoot *root, IOService *,
    UInt32 cacheMode, UInt64 pixelFormat, UInt32 mapKernel, UInt8 options,
    UInt8 useDeviceLock, UInt32 flags, const char *label) {
    IOReturn result = kIOReturnError;
    OSDictionary *properties;
    OSNumber *number;
    IOByteCount segmentLength;
    if (descriptor) {
        printf("  H264IOSurfaceBuf: m_Buffer.pDiscreteDescriptor already in use\n");
        goto done;
    }
    debugFlags = flags;
    lockOptions = options;
    deviceLock = useDeviceLock;
    readFence = nullptr;
    properties = OSDictionary::withCapacity(4);
    if (!properties) {
        printf("  H264IOSurfaceBuf: couldn't allocate properties.\n");
        goto done;
    }
    number = OSNumber::withNumber(static_cast<UInt64>((size + 4095) & 0xfffff000), 32);
    if (!number) goto propertyFailed;
    properties->setObject("IOSurfaceAllocSize", number);
    number->release();
    number = OSNumber::withNumber(pixelFormat, 32);
    if (!number) goto propertyFailed;
    properties->setObject("IOSurfacePixelFormat", number);
    number->release();
    number = OSNumber::withNumber(static_cast<UInt64>(cacheMode), 32);
    if (!number) goto propertyFailed;
    properties->setObject("IOSurfaceCacheMode", number);
    number->release();
    surface = root->createSurface(kernel_task, properties);
    properties->release();
    if (!surface) {
        printf("  H264IOSurfaceBuf: createSurface API failed.\n");
        goto done;
    }
    if (deviceLock) {
        if (surface->deviceLockSurface(lockOptions)) {
            printf("H264IOSurfaceBuf ERROR: deviceLockSurface failed.\n");
            goto done;
        }
    } else if (surface->lockSurface(lockOptions, nullptr)) {
        printf("H264IOSurfaceBuf ERROR: lockSurface failed.\n");
        goto done;
    }
    descriptor = surface->getMemoryDescriptor(nullptr);
    if (!descriptor) {
        printf("  H264IOSurfaceBuf: getMemoryDescriptor API failed.\n");
        goto done;
    }
    descriptor->retain();
    if (descriptor->prepare(kIODirectionInOut)) {
        printf("H264IOSurfaceBuf ERROR: pDiscreteDescriptor->prepare failed.\n");
        goto done;
    }
    physical = descriptor->getPhysicalSegment(0, &segmentLength, 0);
    if (!physical) {
        printf("  H264IOSurfaceBuf: m_Buffer.pDiscreteDescriptorPhysical NULL\n");
        goto done;
    }
    if (mapKernel) {
        mapping = descriptor->map(kIOMapAnywhere);
        if (!mapping) {
            printf("  H264IOSurfaceBuf: map failed for EncodeDiscreteBufferDetails\n");
            goto done;
        }
        kernelAddress = mapping->getVirtualAddress();
        if (!kernelAddress) {
            printf("  H264IOSurfaceBuf: m_Buffer.pDiscreteDescriptorKernelAddress NULL\n");
            goto done;
        }
    }
    length = descriptor->getLength();
    result = kIOReturnSuccess;
    goto done;
propertyFailed:
    printf("  H264IOSurfaceBuf: couldn't allocate prop.\n");
done:
    if (debugFlags & 0x40)
        printf("VXE380 CreateBuffer (%s)\t surf %p desc %p ph %p k %p\n",
               label, surface, descriptor, reinterpret_cast<void *>(physical),
               reinterpret_cast<void *>(kernelAddress));
    return result;
}

// 16H88 0xfffffff0086ef4ec.
void H264IOSurfaceBuf::removeBuffer() {
    if (debugFlags & 0x40)
        printf("VXE380 RemoveBuffer ID %d surf %p desc %p ph %p k %p \n",
               surfaceID, surface, descriptor, reinterpret_cast<void *>(physical),
               reinterpret_cast<void *>(kernelAddress));
    completeReadFence();
    if (mapping) {
        mapping->release();
        mapping = nullptr;
    }
    if (descriptor) {
        descriptor->complete(kIODirectionNone);
        descriptor->release();
        descriptor = nullptr;
    }
    if (surface) {
        if (deviceLock) surface->deviceUnlockSurface(lockOptions);
        else surface->unlockSurface(lockOptions, nullptr);
        surface->releaseSurface();
        surface = nullptr;
    }
}

// 16H88 0xfffffff0086ef5d0.
H264IOSurfaceBuf::~H264IOSurfaceBuf() {
    removeBuffer();
}

// 16H88 0xfffffff0086ef5f4.
void H264IOSurfaceBuf::completeReadFence() {
    if (readFence) {
        n51_vxe_complete_fence(readFence, kIOReturnSuccess);
        readFence->release();
        readFence = nullptr;
    }
}

// 16H88 0xfffffff0086ef634. getID reads the separately verified 17H35 ID field.
UInt32 H264IOSurfaceBuf::getSurfaceID() {
    if (surface) return surface->getID();
    printf("H264IOSurfaceBuf: GetSurfaceID failed: m_Buffer.pIOSurface = NULL\n");
    return 0;
}
