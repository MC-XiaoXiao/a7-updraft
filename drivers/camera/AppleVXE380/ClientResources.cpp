/* AppleVXE380 445.6.0 session teardown, recovered from N51 16H88. */
#include "AppleVXE380.h"
#include "RestoredTypes.h"
#include "SurfaceBuffer.h"
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>

#include "VXEAllocator.h"

namespace {
inline UInt8 *at(void *object, UInt32 offset) {
    return static_cast<UInt8 *>(object) + offset;
}

UInt32 activeClientCount(UInt64 clients) {
    UInt32 count = 0;
    for (void *client = reinterpret_cast<void *>(clients); client; client = VXEField<void *>(client, 11104))
        count += VXEField<UInt8>(client, 11056);
    return count;
}

// 16H88 0xfffffff008708be0. The source record starts at an unaligned offset.
void snapshotStreamingStatistics(const void *streaming, void *output) {
    if (output) memcpy(output, static_cast<const UInt8 *>(streaming) + 31748, 32);
}

struct WaitingFrame {
    UInt32 slot;
    UInt32 reserved4;
    void *frame;
    WaitingFrame *next;
    WaitingFrame *previous;
};
static_assert(sizeof(WaitingFrame) == 32, "Donor waiting-frame node");
}

// 16H88 0xfffffff0086e7b50
IOReturn AppleVXE380Driver::cleanYUVCache(void *client) {
    if (!client) { printf("VXE380 ERROR: CleanYUVCache CurrentClient NULL\n"); return kIOReturnError; }
    auto *record = at(client, 10160);
    for (UInt32 index = 0; index != 16; ++index, record += 56) {
        if (*record) {
            UInt32 offset = VXEField<UInt32>(record, 40);
            if (offset) state.mmu->removeMemoryDescFromGart(offset, VXEField<UInt64>(record, 48), state.debugFlags);
            else printf("VXE380 WARNING: CleanYUVCache with invalid pGartAddress (pGartAddress 0x%08x)\n", 0);
        }
        memset(record, 0, 56);
        *record = 0;
    }
    return 0;
}

// 16H88 0xfffffff0086ea6dc. The third argument is a frame for normal STOP;
// the release wrapper passes nullptr when its user client dies.
IOReturn AppleVXE380Driver::gatedReleaseClientResources(OSObject *owner, void *user,
                                                       void *frameObject, void *, void *) {
    auto *driver = static_cast<AppleVXE380Driver *>(owner);
    auto &state = driver->state;
    auto *frame = static_cast<UInt32 *>(frameObject);
    volatile UInt32 scratch[8]; // Original wait result and streaming-statistics stack record.
    if (!frame && (state.debugFlags & 0x200000))
        printf("VXE380: StopSession with FrameInfo = NULL. Client has died...\n");
    void *client = reinterpret_cast<void *>(state.clients);
    while (client && VXEField<void *>(client, 0) != user) client = VXEField<void *>(client, 11104);
    if (!client) {
        printf("VXE380 WARNING: StopSession FindUserClientInfo failed\n"); return kIOReturnError;
    }
    if (state.powered != 1 && !VXEField<UInt8>(client, 11058)) {
        printf("VXE380 ERROR: StopSession with driver not powered\n"); return 0;
    }
    SInt32 historyIndex = VXEField<SInt32>(driver, 18664);
    auto *history = reinterpret_cast<UInt8 *>(driver) + 4328 + SInt64(historyIndex % 256) * 56;
    VXEField<void *>(history, 16) = client;
    VXEField<void *>(history, 0) = user;
    VXEField<UInt32>(history, 8) = 0;
    VXEField<UInt64>(history, 24) = 0x456b00888888ULL;
    VXEField<UInt32>(history, 32) = 0;
    VXEField<UInt32>(history, 36) = frame ? frame[6] : 0xffffffff;
    VXEField<UInt32>(history, 40) = frame ? frame[8] : 0xffffffff;
    VXEField<UInt32>(history, 44) = activeClientCount(state.clients);
    VXEField<UInt32>(history, 48) = 9;
    VXEField<UInt32>(driver, 18664) = UInt32(historyIndex) + 1;

    bool keepClock = false;
    if (!frame && VXEField<UInt32>(driver, 616) != VXEField<UInt32>(driver, 620)) {
        if (state.debugFlags & 0x200000) {
            printf("VXE380: Boarded %d landed %d takeoff %d -> get the flying passenger to safety (int %d fInt %d HowManyEncodingClientsHaveStartedEncoding %d)\n",
                   VXEField<UInt32>(driver, 624), VXEField<UInt32>(driver, 616),
                   VXEField<UInt32>(driver, 620), VXEField<UInt32>(driver, 632),
                   VXEField<UInt32>(driver, 628), activeClientCount(state.clients));
            printf("VXE380: CurrentClient %p m_AirTrafficControlTower.CurrentUserClientInfo[%d] %p\n",
                   client, VXEField<UInt32>(driver, 616),
                   VXEField<void *>(driver, 576 + 8 * (VXEField<UInt32>(driver, 616) & 1)));
        }
        void *flyingFrame = VXEField<void *>(driver, 560 + 8 * (VXEField<UInt32>(driver, 616) & 1));
        if (flyingFrame && client == VXEField<void *>(driver, 576 + 8 * (VXEField<UInt32>(driver, 616) & 1))) {
            UInt32 attempt = 0;
            for (; attempt < 17; ++attempt) {
                scratch[0] = 0;
                if (!driver->waitForSync(client, 0,
                        VXEField<UInt32>(driver, 608 + 4 * (VXEField<UInt32>(driver, 616) & 1)),
                        const_cast<UInt32 *>(scratch), true)) break;
                if (state.debugFlags & 0x200000)
                    printf("VXE380: req sync not found yet (0x%x - read 0x%x), l %d, t %d f %d int %d fint %d -> sleep 5ms\n",
                           VXEField<UInt32>(driver, 608 + 4 * (VXEField<UInt32>(driver, 616) & 1)), scratch[0],
                           VXEField<UInt32>(driver, 616), VXEField<UInt32>(driver, 620),
                           VXEField<UInt32>(flyingFrame, 24), VXEField<UInt32>(driver, 632),
                           VXEField<UInt32>(driver, 628));
                IOSleep(3);
            }
            if (attempt != 17) {
                if (activeClientCount(state.clients) == 1) {
                    VXEField<void *>(driver, 560 + 8 * (VXEField<UInt32>(driver, 620) & 1)) = nullptr;
                    VXEField<void *>(driver, 576 + 8 * (VXEField<UInt32>(driver, 620) & 1)) = nullptr;
                    --VXEField<UInt32>(driver, 624);
                    ++VXEField<UInt32>(driver, 616);
                } else VXEField<UInt32>(driver, 592 + 4 * (VXEField<UInt32>(driver, 616) & 1)) = 14;
            } else {
                if (state.debugFlags & 0x200000)
                    printf("VXE380 ERROR: this client is stuck... very bad... it will not receive an interrupt... clean everything...\n");
                VXEField<void *>(driver, 560 + 8 * (VXEField<UInt32>(driver, 616) & 1)) = nullptr;
                VXEField<void *>(driver, 576 + 8 * (VXEField<UInt32>(driver, 616) & 1)) = nullptr;
                VXEField<UInt32>(driver, 592 + 4 * (VXEField<UInt32>(driver, 616) & 1)) = 0;
                VXEField<UInt32>(driver, 600 + 4 * (VXEField<UInt32>(driver, 616) & 1)) = 0;
                UInt32 landed = VXEField<UInt32>(driver, 616)++;
                VXEField<UInt32>(driver, 608 + 4 * (landed & 1)) = 0;
                --VXEField<UInt32>(driver, 624);
            }
            if (!VXEField<void *>(client, 10056) || VXEField<UInt32>(flyingFrame, 3492) != 2) {
                if (VXEField<UInt8>(flyingFrame, 3672)) {
                    VXEField<UInt8>(flyingFrame, 3672) = 0;
                    bzero(VXEField<void *>(flyingFrame, 1512), 40);
                } else driver->completeFrameMemoryInfo(client, VXEField<VXE380MemoryInfo *>(flyingFrame, 1512), 0);
            }
            if (state.timer) state.timer->cancelTimeout();
        } else if (client != VXEField<void *>(driver, 576 + 8 * (VXEField<UInt32>(driver, 616) & 1))) {
            if (state.debugFlags & 0x200000)
                printf("VXE380: CurrentClient = %p, CurrentClient inFlight %p FlightPlanIMG 0x%x -> this frame belongs to another client. let it fly!\n",
                       client, VXEField<void *>(driver, 576 + 8 * (VXEField<UInt32>(driver, 616) & 1)),
                       VXEField<UInt32>(driver, 592 + 4 * (VXEField<UInt32>(driver, 616) & 1)));
            keepClock = true;
        } else if (state.debugFlags & 0x200000) printf("VXE380: FrameInfoTemp == NULL\n");
    }

    if (VXEField<UInt32>(client, 8844) == 3) {
        SInt32 mode = VXEField<SInt32>(client, 9076);
        if (mode == 20 || mode == 37 || mode == 333332) {
            void *streaming = VXEField<void *>(client, 10144);
            if (streaming) snapshotStreamingStatistics(streaming, const_cast<UInt32 *>(scratch));
            if (state.debugFlags & 0x200000) {
                if (frame) {
                    printf("VXE380: STOP sent %d enc %d dropped %d I %d P %d P->I %d B %d re-encI %d re-encP %d should-be-dropped %d CannotFly %d \n",
                           frame[6], VXEField<UInt32>(client, 5808), VXEField<UInt32>(client, 5816),
                           VXEField<UInt32>(client, 5824), VXEField<UInt32>(client, 5832),
                           VXEField<UInt32>(client, 5840), VXEField<UInt32>(client, 5848),
                           VXEField<UInt32>(client, 5864), VXEField<UInt32>(client, 5872),
                           VXEField<UInt32>(client, 5856), VXEField<UInt32>(client, 5880));
                    printf("VXE380: HSH5 %d (stats %d %d %d %d %d %d %d %d)\n", state.highSpeedClockCount,
                           scratch[0], scratch[1], scratch[2], scratch[3],
                           scratch[4], scratch[5], scratch[6], scratch[7]);
                } else printf("VXE380: STOP sent FrameInfo == NULL\n");
            }
        } else if (!mode && (state.debugFlags & 0x200000)) {
            if (frame) {
                UInt64 pass = 0;
                auto *counter = at(client, 5808);
                do {
                    printf("VXE380: STOP sent %d HSH5 %d pass %d enc %d dropped %d I %d P %d P->I %d B %d re-encI %d re-encP %d should-be-dropped %d CannotFly %d\n",
                           frame[6], state.highSpeedClockCount, UInt32(pass),
                           VXEField<UInt32>(counter, 0), VXEField<UInt32>(counter, 8),
                           VXEField<UInt32>(counter, 16), VXEField<UInt32>(counter, 24),
                           VXEField<UInt32>(counter, 32), VXEField<UInt32>(counter, 40),
                           VXEField<UInt32>(counter, 56), VXEField<UInt32>(counter, 64),
                           VXEField<UInt32>(counter, 48), VXEField<UInt32>(counter, 72));
                    counter += 4;
                } while (pass++ < frame[4]);
            } else printf("VXE380: STOP sent FrameInfo == NULL\n");
        }
    }

    while (auto *head = VXEField<WaitingFrame *>(client, 10056)) {
        auto *last = head;
        do {
            auto *next = last->next;
            if (!next) break;
            last = next;
        } while (true);
        if (last->previous) last->previous->next = nullptr;
        else {
            if (last != head) { printf("VXE380 ERROR: B != CurrentClient->bFrameList\n"); return kIOReturnError; }
            VXEField<WaitingFrame *>(client, 10056) = nullptr;
        }
        driver->completeFrameMemoryInfo(client, VXEField<VXE380MemoryInfo *>(last->frame, 3664), 0);
        VXEField<void *>(last->frame, 3664) = nullptr;
        IOFree(last, 32);
    }
    if (!VXEField<UInt8>(client, 11058) && state.supportsH4) driver->clockOnHardware(1, 0, "STOP");
    if (driver->destroyEncoderContext(client)) printf("VXE380 WARNING: IMG_V_DestroyContext failed\n");
    if (!VXEField<UInt8>(client, 11058)) {
        driver->flushMMUCache();
        if (!keepClock && state.supportsH4) driver->clockOffHardware(1, "STOP");
    }
    if (VXEField<void *>(client, 10056)) printf("VXE380 WARNING: CurrentClient->bFrameList != NULL\n");
    if (frame) VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(frame[2], frame[5], 0);
    if (driver->cleanYUVCache(client)) printf("VXE380 WARNING: CleanYUVCache\n");

    // Donor destructors fdba4/ff30c/ff764/705360/709728 are each a single RET.
    const UInt32 resourceOffsets[] = {10112, 10120, 10136, 10144, 10152};
    for (UInt32 offset : resourceOffsets) {
        void *object = VXEField<void *>(client, offset);
        if (object) { vxeFree(object); VXEField<void *>(client, offset) = nullptr; }
    }
    auto *surface = VXEField<H264IOSurfaceBuf *>(client, 10128);
    if (surface) { delete surface; VXEField<void *>(client, 10128) = nullptr; }
    auto *queue = VXEField<VXE380FrameQueue *>(client, 10096);
    if (queue) { delete queue; VXEField<void *>(client, 10096) = nullptr; }
    IOReturn result = VXEField<VXE380SecurityCheck *>(driver, 304)->removeClient(user, VXEField<UInt32>(client, 8));
    if (result) printf("VXE380 WARNING: m_ClientsSecurityCheck->RemoveClient %p failed\n", user);
    if (VXEField<UInt8>(client, 11056)) {
        VXEField<UInt8>(client, 11056) = 0;
        if (activeClientCount(state.clients) == 1) VXEField<UInt8>(driver, 556) = 1;
    } else if (state.debugFlags & 0x200000)
        printf("VXE380 WARNING: bClientSentSessionSettings == false HowManyEncodingClientsHaveStartedEncoding %d forClient %p \n",
               activeClientCount(state.clients), user);
    return result;
}
