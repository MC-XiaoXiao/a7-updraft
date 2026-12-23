#include "AppleVXE380.h"
#include "NativeProviders.h"
#include "RestoredTypes.h"
#include "SurfaceBuffer.h"
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>
#include <kern/clock.h>

// 16H88 0xfffffff0086f40f4
IOReturn AppleVXE380Driver::setLowCommandFIFO(UInt8 index) {
    UInt32 value;
    readRegister(state.firmwareOffsets[0], 260, &value);
    return writeRegister(state.firmwareOffsets[0], 260, (value & 0xffffffe0) | (index & 31));
}

// 16H88 0xfffffff0086f3900
IOReturn AppleVXE380Driver::setHighCommandFIFO(void *context, UInt32 index) {
    if (context) VXEField<UInt32>(context, 1560) = index;
    UInt32 value;
    readRegister(state.firmwareOffsets[0], 264, &value);
    return writeRegister(state.firmwareOffsets[0], 264, (value & 0xffffffe0) | (index & 31));
}

// 16H88 0xfffffff0086f4148
void AppleVXE380Driver::resetHighCommandFIFO(void *context) {
    VXEField<UInt64>(context, 1560) = 0;
}

// 16H88 0xfffffff0086e6e7c
IOReturn AppleVXE380Driver::gatedOpenClient(OSObject *owner, void *client, void *, void *, void *) {
    auto *driver = static_cast<AppleVXE380Driver *>(owner);
    auto &state = driver->state;
    if (state.powered != 1) {
        printf("VXE380 ERROR: device not powered. openGated failed.\n");
        return 0;
    }
    auto *&security = VXEField<VXE380SecurityCheck *>(driver, 304);
    if (!security) security = new VXE380SecurityCheck(state.debugFlags);
    if (!security) { printf("VXE380D ERROR: H264SecurityCheck new failed\n"); return 0; }
    if (security->addClient(client, state.pending)) {
        printf("VXE380 WARNING: m_ClientsSecurityCheck->AddClient failed\n");
        return 0;
    }
    UInt8 *current = static_cast<UInt8 *>(IOMalloc(11128));
    bzero(current, 11128);
    VXEField<void *>(current, 0) = client;
    VXEField<UInt32>(current, 8) = state.pending++;
    VXEField<UInt64>(current, 10064) = 0;
    VXEField<UInt64>(current, 10072) = 0;
    VXEField<UInt64>(current, 10080) = 0;
    VXEField<UInt32>(current, 11056) = 0;
    VXEField<UInt16>(current, 11060) = 0;
    VXEField<UInt8>(current, 11068) = 0;
    if (current) {
        for (UInt32 offset = 0; offset != 896; offset += 56) current[10160 + offset] = 0;
    } else printf("VXE380 ERROR: InitYUVCache CurrentClient NULL\n");
    VXEField<UInt16>(current, 11120) = 0;
    VXEField<UInt16>(current, 11122) = 0;
    VXEField<UInt64>(current, 11104) = state.clients;
    if (state.clients) VXEField<void *>(reinterpret_cast<void *>(state.clients), 11112) = current;
    state.clients = reinterpret_cast<UInt64>(current);
    if (state.debugFlags & 0x200000) {
        UInt32 count = 0;
        for (void *entry = reinterpret_cast<void *>(state.clients); entry; entry = VXEField<void *>(entry, 11104)) ++count;
        printf("VXE380: openGated (%p current %p ID %d dev %x (force %x)) cl registered = %d (clock %d H5speed %d H5f %d)\n",
               client, current, state.pending, state.deviceInfo->getDeviceType(state.powered, state.clocked),
               state.deviceInfo->deviceTypeOverride, count, state.supportsH4, state.supportsH5, state.schedulingLimit);
    }
    if (!driver->isOpen(nullptr)) {
        if (!driver->IOService::open(driver, 0, nullptr)) {
            printf("VXE380D ERROR: could not open the super\n");
            return 0;
        }
        VXEField<UInt64>(driver, 640) = 0;
        VXEField<UInt32>(driver, 632) = 0;
        VXEField<UInt32>(driver, 628) = 0;
        VXEField<UInt32>(driver, 636) = 0;
        VXEField<UInt32>(driver, 616) = 0;
        VXEField<UInt32>(driver, 620) = 0;
        VXEField<UInt32>(driver, 624) = 0;
        for (UInt32 index = 0; index != 2; ++index) {
            VXEField<UInt64>(driver, 560 + 8 * index) = 0;
            VXEField<UInt64>(driver, 576 + 8 * index) = 0;
            VXEField<UInt32>(driver, 592 + 4 * index) = 0;
            VXEField<UInt32>(driver, 600 + 4 * index) = 0;
            VXEField<UInt32>(driver, 608 + 4 * index) = 0;
        }
        VXEField<UInt32>(driver, 312) = 1;
        VXEField<UInt32>(driver, 18664) = 0;
        VXEField<UInt64>(driver, 536) = 0;
        VXEField<UInt64>(driver, 544) = 0;
        VXEField<UInt32>(driver, 552) = 0;
        VXEField<UInt8>(driver, 556) = 0;
        if (state.deviceInfo->getDeviceType(state.powered, state.clocked) != 244) {
            auto *memory = reinterpret_cast<VXE380MemoryInfo *>(reinterpret_cast<UInt8 *>(driver) + 664);
            if (driver->createMemoryInfo(memory, 4096, 1, 1, "WBDataFifo")) {
                printf("VXE380D ERROR: CreateAndFillMemoryInfo g_apsWBDataInfo[%d] failed\n", 0);
                return 0;
            }
            for (UInt32 index = 1; index != 32; ++index) {
                auto &view = memory[index];
                view.buffer = nullptr;
                view.physical = memory->physical + 64 * index;
                view.virtualAddress = memory->virtualAddress + 64 * index;
                view.gartOffset = memory->gartOffset + 64 * index;
                view.length = memory->length;
            }
        }
        auto *high = reinterpret_cast<VXE380MemoryInfo *>(reinterpret_cast<UInt8 *>(driver) + 1952);
        if (driver->createMemoryInfo(high, 4096, 1, 1, "aui32HighCmdFifo")) {
            printf("VXE380D ERROR: CreateAndFillMemoryInfo aui32HighCmdFifo[%d] failed\n", 0);
            return 0;
        }
        for (UInt32 index = 1; index != 16; ++index) {
            UInt8 *view = reinterpret_cast<UInt8 *>(driver) + 2000 + 48 * (index - 1);
            VXEField<UInt64>(view, 0) = 0;
            VXEField<UInt64>(view, 8) = high->physical + 256 * index;
            VXEField<UInt64>(view, 16) = high->virtualAddress + 256 * index;
            VXEField<UInt32>(view, 24) = high->gartOffset + 256 * index;
            VXEField<UInt64>(view, 32) = high->length;
        }
        if (state.debugFlags & 0x10000) {
            if (state.deviceInfo->getDeviceType(state.powered, state.clocked) != 244) {
                for (UInt32 index = 0; index != 32; ++index) {
                    auto *memory = reinterpret_cast<VXE380MemoryInfo *>(reinterpret_cast<UInt8 *>(driver) + 664 + 40 * index);
                    printf("VXE: WBDataInfo (%d) ph %p v %x\n", index, reinterpret_cast<void *>(memory->physical), memory->gartOffset);
                }
            }
            for (UInt32 index = 0; index != 16; ++index) {
                UInt8 *memory = reinterpret_cast<UInt8 *>(driver) + 1952 + 48 * index;
                printf("VXE: HighCmdFifo (%d) ph %p v %x\n", index,
                       reinterpret_cast<void *>(VXEField<UInt64>(memory, 8)), VXEField<UInt32>(memory, 24));
            }
        }
        void *fifo = reinterpret_cast<UInt8 *>(driver) + 2712;
        memset(fifo, 0, 0x630);
        driver->setLowCommandFIFO(0);
        driver->setHighCommandFIFO(fifo, 0);
        VXEField<UInt8>(fifo, 0) = 0;
        VXEField<UInt64>(driver, 4280) = 0;
        driver->resetHighCommandFIFO(fifo);
        VXEField<UInt64>(driver, 2716) = 1445;
        VXEField<UInt32>(driver, 2724) = 0;
        if (state.supportsH4) driver->clockOffHardware(1, "OPEN");
    }
    return 1;
}

// 16H88 0xfffffff0086e78ec
IOReturn AppleVXE380Driver::releaseClientMappings(const void *client) {
    struct Mapping {
        IOMemoryDescriptor *descriptor;
        IOMemoryMap *map;
        UInt64 retained16[4];
        Mapping *next;
        UInt64 retained56;
    };
    static_assert(sizeof(Mapping) == 64, "Donor client-mapping entry");
    void *current = reinterpret_cast<void *>(state.clients);
    while (current && VXEField<const void *>(current, 0) != client) current = VXEField<void *>(current, 11104);
    if (!current) { printf("VXE380D ERROR: CurrentClient NULL\n"); return kIOReturnError; }
    auto *mapping = VXEField<Mapping *>(current, 10104);
    while (mapping) {
        if (!mapping->map) { printf("VXD390D ERROR: MemInfoCurrent->map NULL\n"); return kIOReturnError; }
        if (!mapping->descriptor) { printf("VXD390D ERROR: MemInfoCurrent->descriptor NULL\n"); return kIOReturnError; }
        mapping->map->unmap();
        mapping->map->release();
        mapping->descriptor->complete(kIODirectionNone);
        mapping->descriptor->release();
        Mapping *next = mapping->next;
        IOFree(mapping, 64);
        mapping = next;
    }
    VXEField<Mapping *>(current, 10104) = nullptr;
    return 0;
}

// 16H88 0xfffffff0086f5d48
UInt32 AppleVXE380Driver::destroyEncoderContext(void *client) {
    if (!client) { printf("IMG ERROR: CurrentClient == NULL\n"); return 6; }
    auto *user = VXEField<AppleVXE380UserClient *>(client, 0);
    while (void *node = VXEField<void *>(client, 10056)) {
        VXEField<void *>(client, 10056) = VXEField<void *>(node, 16);
        void *frame = VXEField<void *>(node, 8);
        auto *memory = VXEField<VXE380MemoryInfo *>(frame, 3664);
        if (memory) {
            completeFrameMemoryInfo(client, memory, 0);
            VXEField<VXE380MemoryInfo *>(frame, 3664) = nullptr;
        }
        IOFree(node, 32);
    }
    auto *queue = VXEField<VXE380FrameQueue *>(client, 10096);
    if (queue && queue->capacity) {
        UInt32 last = queue->capacity - 1;
        UInt32 index = 0;
        do {
            void *frame = VXEFrameAt(queue, index);
            auto *memory = VXEField<VXE380MemoryInfo *>(frame, 3664);
            if (memory && memory->buffer) {
                completeFrameMemoryInfo(client, memory, 0);
                VXEField<VXE380MemoryInfo *>(frame, 3664) = nullptr;
            }
            if (last == index) break;
            ++index;
            queue = VXEField<VXE380FrameQueue *>(client, 10096);
        } while (true);
    }
    for (UInt32 index = 0; index != 9; ++index) {
        auto *memory = reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(client) + 5920 + 40 * index);
        if (memory->buffer) completeFrameMemoryInfo(client, memory, 0);
    }
    auto releaseRange = [&](UInt32 offset, UInt32 count) {
        for (UInt32 index = 0; index != count; ++index)
            releaseMemoryInfo(reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(client) + offset + 40 * index));
    };
    releaseRange(3200, 9);
    releaseRange(160, 3);
    releaseRange(1560, 8);
    for (UInt32 index = 0; index != 16; ++index) releaseRange(280 + 80 * index, 2);
    releaseRange(1880, 16);
    releaseRange(2600, 1);
    releaseRange(8488, 1);
    releaseRange(8528, 1);
    releaseRange(2760, 1);
    releaseRange(2800, 1);
    releaseRange(5616, 1);
    releaseRange(5656, 1);
    releaseRange(2640, 1);
    releaseRange(2680, 1);
    releaseRange(2720, 1);
    releaseRange(2840, 4);
    releaseRange(3648, 9);
    releaseRange(3000, 5);
    releaseRange(4008, 9);
    releaseRange(3568, 1);
    releaseRange(3608, 1);
    releaseRange(4368, 9);
    releaseRange(4728, 9);
    releaseRange(5088, 9);
    for (UInt32 index = 0; index != 6; ++index) {
        auto *memory = reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(client) + 6280 + 40 * index);
        auto *buffer = memory->buffer;
        releaseMemoryInfo(memory);
        auto *&surface = VXEField<IOSurface *>(user, 360 + 8 * index);
        if (!buffer && surface) surface->releaseSurface();
        if (buffer || surface) surface = nullptr;
    }
    auto *memory = reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(client) + 6520);
    auto *buffer = memory->buffer;
    releaseMemoryInfo(memory);
    auto *&surface = VXEField<IOSurface *>(user, 352);
    if (!buffer && !surface) return 0;
    if (!buffer) surface->releaseSurface();
    surface = nullptr;
    return 0;
}

// 16H88 0xfffffff0086e7518. Its return register is not used by closeClient.
IOReturn AppleVXE380Driver::gatedCloseClient(OSObject *owner, void *client, void *, void *, void *) {
    auto *driver = static_cast<AppleVXE380Driver *>(owner);
    auto &state = driver->state;
    void *current = reinterpret_cast<void *>(state.clients);
    while (current && VXEField<void *>(current, 0) != client) current = VXEField<void *>(current, 11104);
    if (!current) { printf("VXE380 ERROR: closeGated CurrentClient NULL\n"); return 0; }
    if (driver->destroyEncoderContext(current)) printf("VXE380 WARNING: IMG_V_DestroyContext failed\n");
    auto *&security = VXEField<VXE380SecurityCheck *>(driver, 304);
    if (security->checkClient(client, VXEField<UInt32>(current, 8), "closeGated", false) &&
        security->removeClient(client, VXEField<UInt32>(current, 8)))
        printf("VXE380 WARNING: m_ClientsSecurityCheck->RemoveClient %p failed\n", client);
    UInt32 count = 0;
    for (void *entry = reinterpret_cast<void *>(state.clients); entry; entry = VXEField<void *>(entry, 11104)) ++count;
    UInt64 time;
    if (count == 1) {
        if (security) {
            if (security->clientCount) printf("VXE380 WARNING: deleting m_ClientsSecurityCheck with %d clients...\n", security->clientCount);
            if (security->extraPacketCount + security->packetCount)
                printf("VXE380 WARNING: deleting m_ClientsSecurityCheck with %d packets...\n", security->extraPacketCount + security->packetCount);
            delete security;
            security = nullptr;
        }
        driver->releaseMemoryInfo(reinterpret_cast<VXE380MemoryInfo *>(reinterpret_cast<UInt8 *>(driver) + 664));
        for (UInt32 offset = 664; offset != 1944; offset += 40) memset(reinterpret_cast<UInt8 *>(driver) + offset, 0, 40);
        driver->releaseMemoryInfo(reinterpret_cast<VXE380MemoryInfo *>(reinterpret_cast<UInt8 *>(driver) + 1952));
        for (UInt32 offset = 0; offset != 768; offset += 48) memset(reinterpret_cast<UInt8 *>(driver) + 1944 + offset, 0, 48);
        if (state.debugFlags & 0x200) {
            absolutetime_to_nanoseconds(mach_absolute_time(), &time);
            VXEField<UInt64>(driver, 4304) = time;
        }
        if (state.reserved250[0]) {
            UInt32 remaining = 0;
            if (!state.mmu->checkAllMappingsReleased(&remaining))
                printf("VXE380 WARNING: m_CoreData.m_MMUManager not cleaned properly - %d tables not free\n", remaining);
        }
        driver->IOService::close(driver, 0);
        if (state.debugFlags & 0x200) {
            absolutetime_to_nanoseconds(mach_absolute_time(), &time);
            VXEField<UInt64>(driver, 4312) = time;
            printf("VXE: close %6d ns (%d)\n", static_cast<UInt32>((time - VXEField<UInt64>(driver, 4304)) / 1000),
                   static_cast<UInt32>((time - VXEField<UInt64>(driver, 4304)) / 1000000));
        }
    }
    if (state.debugFlags & 0x200) {
        absolutetime_to_nanoseconds(mach_absolute_time(), &time);
        VXEField<UInt64>(driver, 4304) = time;
    }
    driver->releaseClientMappings(client);
    void *next = VXEField<void *>(current, 11104);
    void *previous = VXEField<void *>(current, 11112);
    if (next) VXEField<void *>(next, 11112) = previous;
    if (previous) VXEField<void *>(previous, 11104) = next;
    else state.clients = reinterpret_cast<UInt64>(next);
    IOFree(current, 11128);
    if (state.debugFlags & 0x200) {
        absolutetime_to_nanoseconds(mach_absolute_time(), &time);
        VXEField<UInt64>(driver, 4312) = time;
        printf("VXE: close clean %6d ns (%d)\n", static_cast<UInt32>((time - VXEField<UInt64>(driver, 4304)) / 1000),
               static_cast<UInt32>((time - VXEField<UInt64>(driver, 4304)) / 1000000));
    }
    if (state.debugFlags & 0x200000) {
        UInt32 remaining = 0;
        for (void *entry = reinterpret_cast<void *>(state.clients); entry; entry = VXEField<void *>(entry, 11104)) ++remaining;
        printf("VXE380: closeGated (%p) cl left: %d\n", client, remaining);
    }
    return 0;
}
