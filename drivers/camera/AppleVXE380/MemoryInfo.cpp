#include "AppleVXE380.h"
#include "NativeProviders.h"
#include "RestoredTypes.h"
#include "SurfaceBuffer.h"
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>
#include "VXEAllocator.h"

void *H264IOSurfaceBuf::operator new(size_t size) { return vxeAllocate(size); }
void H264IOSurfaceBuf::operator delete(void *memory) { vxeFree(memory); }

// 16H88 0xfffffff0086e7308
IOReturn AppleVXE380Driver::createMemoryInfo(VXE380MemoryInfo *memory, UInt32 size, UInt32 clear, UInt32 map, const char *label) {
    if (!memory) { printf("VXE380 ERROR: MEMORY_INFO* mem NULL\n"); return kIOReturnError; }
    if (!state.mmu) { printf("VXE380 ERROR: m_CoreData.m_MMUManager NULL\n"); return kIOReturnError; }
    if (size >= 0x1800001) {
        printf("VXE380 ERROR: CreateAndFillMemoryInfo with size (%d) > max (%d) frame size... please check! (%s)\n", size, 0x1800000, label);
        return kIOReturnError;
    }
    memory->buffer = new H264IOSurfaceBuf;
    if (!memory->buffer) { printf("VXE380D ERROR: new IOSurfaceBufferMngr failed\n"); return kIOReturnNoMemory; }
    UInt32 mapKernel = clear | map;
    if (memory->buffer->createBuffer(size, state.surfaceRoot, this, 0x400, 1748121140, mapKernel, 0, 0, state.debugFlags, label)) {
        printf("VXE380D ERROR: IOSurfaceBuffer->CreateBuffer failed\n");
        return kIOReturnNoMemory;
    }
    memory->physical = memory->buffer->physical;
    memory->virtualAddress = memory->buffer->kernelAddress;
    memory->length = memory->buffer->length;
    if (state.mmu->addMemoryDescToGart(memory->buffer->descriptor, &memory->gartOffset, state.debugFlags)) {
        printf("VXE380D ERROR: addMemoryDescToGart failed.\n");
        return kIOReturnError;
    }
    if (!memory->gartOffset) { printf("VXE380D ERROR: m_Buffer.GartOffset == NULL.\n"); return kIOReturnError; }
    if (mapKernel && !memory->virtualAddress) { printf("VXE380D ERROR: mem->pvLinAddress == NULL\n"); return kIOReturnNoMemory; }
    if (clear) memset(reinterpret_cast<void *>(memory->virtualAddress), 0, size);
    return 0;
}

// 16H88 0xfffffff0086e7878
IOReturn AppleVXE380Driver::releaseMemoryInfo(VXE380MemoryInfo *memory) {
    if (!memory) { printf("VXE380D ERROR: MEMORY_INFO* mem NULL\n"); return kIOReturnError; }
    if (memory->buffer) delete memory->buffer;
    if (memory->gartOffset) state.mmu->removeMemoryDescFromGart(memory->gartOffset, memory->length, state.debugFlags);
    bzero(memory, 40);
    return 0;
}

// 16H88 0xfffffff0086e4334
IOReturn AppleVXE380Driver::completeFrameMemoryInfo(void *client, VXE380MemoryInfo *memory, UInt32 leaveInCache) {
    if (!client) { printf("VXE380D ERROR: CurrentClient NULL\n"); return kIOReturnError; }
    if (!memory) { printf("VXE380D ERROR: UnMapYUVInputFromCSID MEMORY_INFO* mem NULL\n"); return kIOReturnError; }
    if (!memory->buffer) { printf("VXE380D ERROR: UnMapYUVInputFromCSID mem->IOSurfaceBuffer NULL\n"); return kIOReturnError; }
    memory->buffer->completeReadFence();
    UInt32 position;
    bool found = false;
    for (position = 0; position < 16; ++position) {
        UInt8 *entry = static_cast<UInt8 *>(client) + 10160 + 56 * position;
        if (memory->buffer && VXEField<UInt8>(entry, 0) &&
            memory->buffer->getSurfaceID() == VXEField<UInt32>(entry, 8) &&
            memory->physical == VXEField<UInt64>(entry, 16) &&
            memory->buffer->surface == VXEField<IOSurface *>(entry, 24) &&
            memory->buffer->descriptor == VXEField<IOMemoryDescriptor *>(entry, 32) &&
            memory->buffer->length == VXEField<UInt64>(entry, 48)) {
            found = true;
            break;
        }
    }
    if (state.debugFlags & 0x40)
        printf("VXE380 BUFFER UNMAP FOUND IN CACHE = %d\t ID %d desc %p ph %p -> position %d\n", found,
               memory->buffer->getSurfaceID(), memory->buffer->descriptor, reinterpret_cast<void *>(memory->physical), position);
    if (leaveInCache & 1) {
        if (found) {
            if (state.debugFlags & 0x40)
                printf("VXE380 BUFFER UNMAP LEAVE IN CACHE ID %d desc %p ph %p -> position %d leave_it_in_cache %d FoundInCache %d\n",
                       memory->buffer->getSurfaceID(), memory->buffer->descriptor,
                       reinterpret_cast<void *>(memory->buffer->physical), position, leaveInCache, 1);
            if (memory->buffer) delete memory->buffer;
            else printf("VXE380 WARNING: DeleteMemoryInfo with invalid IOSurfaceBuffer (mem %p ioSurf %p)\n", memory, nullptr);
        } else {
            printf("VXE380 ERROR: UNMAP with leave_it_in_cache true but FoundInCache is false. REMOVE it anyway\n");
            if (state.debugFlags & 0x40)
                printf("VXE380 BUFFER UNMAP LEAVE IN CACHE ERROR ID %d desc %p ph %p -> position %d leave_it_in_cache %d FoundInCache %d\n",
                       memory->buffer->getSurfaceID(), memory->buffer->descriptor,
                       reinterpret_cast<void *>(memory->buffer->physical), position, leaveInCache, 0);
            if (memory->buffer) delete memory->buffer;
            else printf("VXE380 WARNING: DeleteMemoryInfo with invalid IOSurfaceBuffer (mem %p ioSurf %p)\n", memory, nullptr);
            if (memory->gartOffset) state.mmu->removeMemoryDescFromGart(memory->gartOffset, memory->length, state.debugFlags);
            else printf("VXE380 WARNING: DeleteMemoryInfo with invalid pGartAddress (mem %p pGartAddress 0x%08x)\n", memory, memory->gartOffset);
        }
        bzero(memory, 40);
        return 0;
    }
    if (state.debugFlags & 0x40)
        printf("VXE380 BUFFER UNMAP REMOVE BUFFER ID %d desc %p ph %p -> position %d leave_it_in_cache %d\n",
               memory->buffer->getSurfaceID(), memory->buffer->descriptor,
               reinterpret_cast<void *>(memory->buffer->physical), position, leaveInCache);
    if (memory->buffer) delete memory->buffer;
    else printf("VXE380 WARNING: DeleteMemoryInfo with invalid IOSurfaceBuffer (mem %p ioSurf %p)\n", memory, nullptr);
    if (memory->gartOffset) state.mmu->removeMemoryDescFromGart(memory->gartOffset, memory->length, state.debugFlags);
    else printf("VXE380 WARNING: UnMapYUVInputFromCSID with invalid pGartAddress (mem %p pGartAddress 0x%08x)\n", memory, 0);
    bzero(memory, 40);
    if (found) {
        UInt8 *entry = static_cast<UInt8 *>(client) + 10160 + 56 * position;
        memset(entry, 0, 56);
        *entry = 0;
    }
    return 0;
}
