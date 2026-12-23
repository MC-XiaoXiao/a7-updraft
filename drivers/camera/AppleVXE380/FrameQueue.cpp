#include "RestoredTypes.h"
#include "NativeProviders.h"
#include "SurfaceBuffer.h"
#include <libkern/libkern.h>
#include "VXEAllocator.h"

void *VXE380FrameQueue::operator new(size_t size) { return vxeAllocate(size); }
void VXE380FrameQueue::operator delete(void *memory) { vxeFree(memory); }

// 16H88 0xfffffff0086fc62c
VXE380FrameQueue::VXE380FrameQueue() { capacity = 0; base = 0; buffer = nullptr; }
// 16H88 0xfffffff0086fc63c
VXE380FrameQueue::~VXE380FrameQueue() { if (buffer) delete buffer; }

// 16H88 0xfffffff0086fc66c
IOReturn VXE380FrameQueue::mapSurface(IOSurface *surface, IOSurfaceRoot *root, IOService *driver, IOCommandGate *gate, UInt32 flags) {
    buffer = new H264IOSurfaceBuf;
    if (!buffer) { printf("KernelFrameQueue ERROR: new IOSurfaceBufferMngr failed\n"); return kIOReturnNoMemory; }
    if (buffer->createBufferFromIOSurface(surface, root, driver, gate, 1, 0, 0, 0, flags, "KernelQueue")) {
        printf("KernelFrameQueue ERROR: CreateBufferFromCSID failed\n");
        return kIOReturnNoMemory;
    }
    base = buffer->kernelAddress;
    if (!base) { printf("KernelFrameQueue ERROR: KernelAddress failed\n"); return kIOReturnNoMemory; }
    capacity = 16;
    return 0;
}

// 16H88 0xfffffff0086fc760
void *VXEFrameAt(void *object, UInt32 counter) {
    auto *queue = static_cast<VXE380FrameQueue *>(object);
    if (!queue) printf("KernelFrameQueue ERROR: KernelFrameQueue -> this == NULL\n");
    else if (!queue->base) printf("KernelFrameQueue ERROR: KernelFrameQueue -> m_BaseAddress == NULL\n");
    else return reinterpret_cast<void *>(queue->base + 3680ULL * (counter % queue->capacity));
    return nullptr;
}

// 16H88 0xfffffff0086fdda8
void VXESnapshotDPB(void *dpb, void *snapshot, UInt32 frameNumber, const char *) {
    if (!snapshot) { printf("DPBBuffer ERROR: GetDPBSnapShot with s == NULL\n"); return; }
    UInt32 references = VXEField<UInt32>(dpb, 1716);
    if (references + 1 <= 1) {
        printf("H264 DPB GetDPBSnapShot ERROR (%d): F %d m_ctx.m_num_ref_frame (%d) < 2\n",
               VXEField<UInt32>(dpb, 20), frameNumber, references);
        return;
    }
    UInt8 *output = static_cast<UInt8 *>(snapshot);
    void *entry = static_cast<UInt8 *>(dpb) + 424 + 80 * VXEField<UInt32>(dpb, 1708);
    VXEField<UInt32>(snapshot, 768) = VXEField<UInt32>(dpb, 1704);
    VXEField<UInt32>(snapshot, 772) = VXEField<UInt32>(dpb, 1712);
    VXEField<UInt32>(snapshot, 776) = references;
    VXEField<UInt32>(snapshot, 780) = VXEField<UInt32>(dpb, 1720);
    UInt32 index = 0;
    while (entry) {
        auto *first = VXEField<VXE380MemoryInfo *>(entry, 64);
        VXEField<UInt32>(output, 0) = first->buffer->getSurfaceID();
        VXEField<UInt16>(output, 32) = VXEField<UInt16>(entry, 44);
        VXEField<UInt16>(output, 36) = VXEField<UInt16>(entry, 48);
        auto *second = VXEField<VXE380MemoryInfo *>(entry, 72);
        if (second) {
            VXEField<UInt32>(output, 4) = second->buffer->getSurfaceID();
            VXEField<UInt16>(output, 34) = VXEField<UInt16>(entry, 46);
            VXEField<UInt16>(output, 38) = VXEField<UInt16>(entry, 50);
        } else {
            VXEField<UInt32>(output, 4) = 0;
            VXEField<UInt16>(output, 34) = 0;
            VXEField<UInt16>(output, 38) = 0;
        }
        VXEField<UInt32>(output, 8) = VXEField<UInt32>(entry, 28);
        VXEField<UInt32>(output, 12) = VXEField<UInt32>(entry, 24);
        VXEField<UInt32>(output, 16) = VXEField<UInt32>(entry, 20);
        VXEField<UInt32>(output, 20) = VXEField<UInt32>(entry, 40);
        VXEField<UInt64>(output, 24) = VXEField<UInt64>(entry, 32);
        VXEField<UInt64>(output, 40) = VXEField<UInt64>(entry, 52);
        entry = VXEField<void *>(entry, 0);
        output += 48;
        if (++index >= 16) return;
    }
    bzero(output, 48);
}
