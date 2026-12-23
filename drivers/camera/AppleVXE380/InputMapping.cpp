#include "AppleVXE380.h"
#include "RestoredTypes.h"
#include "SurfaceBuffer.h"
#include <libkern/libkern.h>

// 16H88 0xfffffff0086e7c00
IOReturn AppleVXE380Driver::mapYUVInput(void *client, VXE380MemoryInfo *memory,
        IOSurface *surface, const char *label, UInt32 frame, UInt32 cache, UInt32 mapKernel) {
    if (!memory) { printf("VXE380 ERROR: MapYUVInputFromCSID MEMORY_INFO* mem NULL\n"); return kIOReturnError; }
    if (!client) { printf("VXE380 ERROR: MapYUVInputFromCSID CurrentClient NULL\n"); return kIOReturnError; }
    IOReturn result = kIOReturnError;
    if (!state.mmu) { printf("VXE380 ERROR: MapYUVInputFromCSID m_CoreData.m_MMUManager NULL\n"); goto failed; }
    if (memory->buffer) {
        printf("VXE380 ERROR: MapYUVInputFromCSID called with mem->IOSurfaceBuffer != NULL\n");
        result = kIOReturnNoMemory;
        goto failed;
    }
    memory->buffer = new H264IOSurfaceBuf;
    if (!memory->buffer) {
        printf("VXE380 ERROR: new IOSurfaceBufferMngr failed\n"); result = kIOReturnNoMemory; goto failed;
    }
    if (memory->buffer->createBufferFromIOSurface(surface, state.surfaceRoot, this, state.commandGate,
            mapKernel, 1, 1, VXEField<UInt8>(this, 282), VXEField<UInt32>(this, 240), label)) {
        printf("VXE380 ERROR: IOSurfaceBuffer->CreateBufferFromCSID failed b\n"); result = kIOReturnNoMemory; goto failed;
    }
    memory->physical = memory->buffer->physical;
    memory->virtualAddress = memory->buffer->kernelAddress;
    memory->length = memory->buffer->length;
    if (cache) {
        for (UInt32 index = 0; index != 16; ++index) {
            UInt8 *entry = static_cast<UInt8 *>(client) + 10160 + 56 * index;
            if (VXEField<UInt8>(entry, 0) && memory->physical == VXEField<UInt64>(entry, 16)
                && memory->buffer->surface == VXEField<IOSurface *>(entry, 24)
                && memory->buffer->descriptor == VXEField<IOMemoryDescriptor *>(entry, 32)
                && memory->length == VXEField<UInt64>(entry, 48)) {
                if (VXEField<UInt32>(this, 240) & 0x40)
                    printf("VXE380 BUFFER MAP FOUND IN CACHE (%s)\t desc %p ph %p\n", label,
                        memory->buffer->descriptor, reinterpret_cast<void *>(memory->physical));
                VXEField<UInt32>(entry, 4) = frame;
                memory->gartOffset = VXEField<UInt32>(entry, 40);
                if (!memory->gartOffset) { printf("VXE380D ERROR: mem->pGartAddress == NULL.\n"); goto failed; }
                return 0;
            }
        }
        if (VXEField<UInt32>(this, 240) & 0x40)
            printf("VXE380 BUFFER MAP NOT FOUND IN CACHE (%s)\t desc %p ph %p\n", label,
                memory->buffer->descriptor, reinterpret_cast<void *>(memory->physical));
    }
    if (state.mmu->addMemoryDescToGart(memory->buffer->descriptor, &memory->gartOffset, VXEField<UInt32>(this, 240))) {
        printf("VXE380D ERROR: addMemoryDescToGart failed.\n"); goto failed;
    }
    if (!memory->gartOffset) { printf("VXE380D ERROR: m_Buffer.GartOffset == NULL.\n"); goto failed; }
    if (!cache) return 0;
    {
        UInt32 index = 0;
        for (; index != 16; ++index) {
            UInt8 *entry = static_cast<UInt8 *>(client) + 10160 + 56 * index;
            if (!VXEField<UInt8>(entry, 0)) {
                if (VXEField<UInt32>(this, 240) & 0x40)
                    printf("VXE380 BUFFER MAP FREE SLOT IN CACHE (%s)\t desc %p ph %p\n", label,
                        memory->buffer->descriptor, reinterpret_cast<void *>(memory->buffer->physical));
                VXEField<UInt8>(entry, 0) = 1;
                VXEField<UInt32>(entry, 4) = frame;
                VXEField<UInt32>(entry, 8) = memory->buffer->getSurfaceID();
                VXEField<UInt64>(entry, 16) = memory->buffer->physical;
                VXEField<IOSurface *>(entry, 24) = memory->buffer->surface;
                VXEField<IOMemoryDescriptor *>(entry, 32) = memory->buffer->descriptor;
                VXEField<UInt32>(entry, 40) = memory->gartOffset;
                VXEField<UInt64>(entry, 48) = memory->buffer->length;
                return 0;
            }
        }
        UInt32 oldest = UInt32(-1);
        UInt32 slot = 16;
        for (index = 0; index != 16; ++index) {
            UInt32 sequence = VXEField<UInt32>(client, 10164 + 56 * index);
            if (sequence < oldest) { oldest = sequence; slot = index; }
        }
        if (slot == 16 || oldest == UInt32(-1)) {
            printf("VXE380 ERROR: could not find oldest entry in MMU cache\n"); goto failed;
        }
        UInt8 *entry = static_cast<UInt8 *>(client) + 10160 + 56 * slot;
        if (VXEField<UInt32>(this, 240) & 0x40)
            printf("VXE380 BUFFER MAP CACHE FULL REMOVE OLD CACHE (%s)\t ID %d desc %p ph %p -> position %d\n",
                label, VXEField<UInt32>(entry, 8), VXEField<void *>(entry, 32),
                reinterpret_cast<void *>(VXEField<UInt64>(entry, 16)), slot);
        if (VXEField<UInt32>(entry, 40))
            state.mmu->removeMemoryDescFromGart(VXEField<UInt32>(entry, 40), VXEField<UInt64>(entry, 48), VXEField<UInt32>(this, 240));
        else printf("VXE380 WARNING: MapYUVInputFromCSID remove pGartAddress with invalid pGartAddress (YUVCache Entry %d)\n", slot);
        bzero(entry, 56);
        VXEField<UInt8>(entry, 0) = 0;
        if (VXEField<UInt32>(this, 240) & 0x40)
            printf("VXE380 BUFFER MAP ADD NEW ONE CACHE (%s)\t desc %p ph %p -> position %d\n", label,
                memory->buffer->descriptor, reinterpret_cast<void *>(memory->buffer->physical), slot);
        VXEField<UInt8>(entry, 0) = 1;
        VXEField<UInt32>(entry, 4) = frame;
        VXEField<UInt32>(entry, 8) = memory->buffer->getSurfaceID();
        VXEField<UInt64>(entry, 16) = memory->buffer->physical;
        VXEField<IOSurface *>(entry, 24) = memory->buffer->surface;
        VXEField<IOMemoryDescriptor *>(entry, 32) = memory->buffer->descriptor;
        VXEField<UInt32>(entry, 40) = memory->gartOffset;
        VXEField<UInt64>(entry, 48) = memory->buffer->length;
        return 0;
    }
failed:
    if (memory->buffer) completeFrameMemoryInfo(client, memory, 0);
    return result;
}
