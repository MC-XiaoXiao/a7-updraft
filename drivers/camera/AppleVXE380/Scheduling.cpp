#include "AppleVXE380.h"
#include "RestoredTypes.h"
#include <libkern/libkern.h>
#include <kern/clock.h>
#include <sys/kdebug_kernel.h>

// 16H88 0xfffffff0086e3e14
IOReturn AppleVXE380Driver::scheduleCommands() {
    IOReturn status = 0;
    while (VXEField<UInt32>(this, 624) < VXEField<UInt32>(this, 312)) {
        void *user = nullptr;
        UInt32 type = 0xcdcdcdcd, counter = 0, identifier = 0;
        auto *security = VXEField<VXE380SecurityCheck *>(this, 304);
        if (!security) {
            UInt32 clients = 0;
            for (void *entry = reinterpret_cast<void *>(state.clients); entry; entry = VXEField<void *>(entry, 11104)) ++clients;
            printf("VXE380D WARNING: Board with m_ClientsSecurityCheck == NULL -> probably an interrupt with no clients (%d). just exit\n", clients);
            return kIOReturnError;
        }
        security->dequeuePacket(&user, &identifier, &counter, &type);
        if (type == 0xcdcdcdcd) return status;
        void *client = reinterpret_cast<void *>(state.clients);
        while (client && VXEField<void *>(client, 0) != user) client = VXEField<void *>(client, 11104);
        if (!client) { printf("VXE380D ERROR: FindUserClientInfo Board failed\n"); return kIOReturnError; }
        void *frame = VXEFrameAt(VXEField<void *>(client, 10096), counter);
        if (!frame) {
            bool registered = security->checkClient(user, identifier, "board", true);
            printf("VXE380D ERROR: FrameInfo == NULL counterInSecurity %d cl %p passenger 0x%x good client? %d\n",
                   counter, user, type, registered);
            return kIOReturnError;
        }
        if (counter != VXEField<UInt32>(frame, 8)) {
            bool registered = security->checkClient(user, identifier, "board", true);
            printf("VXE380D ERROR: counterInSecurity (%d cl %p passenger 0x%x good client? %d) != FrameInfo->counter (%d)\n",
                   counter, user, type, registered, VXEField<UInt32>(frame, 8));
            return kIOReturnError;
        }
        kernel_debug(834666520, VXEField<UInt32>(frame, 24), type, VXEField<UInt32>(this, 620), VXEField<UInt32>(this, 616), 0);
        bool flush = false;
        if (VXEField<UInt8>(client, 11058)) {
            switch (type) {
                case 3:
                    VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(
                        VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
                    continue;
                case 4:
                    VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(
                        VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), IOReturn(0xe00002eb));
                    continue;
                case 6: {
                    auto *source = VXEField<VXE380MemoryInfo *>(frame, 3664);
                    completeFrameMemoryInfo(client, source, 0);
                    UInt32 slot = findSourceSlot(static_cast<UInt8 *>(client) + 16, source);
                    releaseSourceSlot(static_cast<UInt8 *>(client) + 16, slot);
                    VXEField<VXE380MemoryInfo *>(frame, 3664) = nullptr;
                    VXEField<UInt32>(frame, 3492) = 4;
                    ++VXEField<UInt32>(client, 5880 + 4 * VXEField<UInt32>(frame, 16));
                    VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(
                        VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
                    continue;
                }
                case 7:
                    VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(
                        VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
                    break;
                case 8:
                    status = gatedReleaseClientResources(this, user, frame, nullptr, nullptr);
                    frame = nullptr;
                    break;
                case 9:
                    flush = true;
                    break;
                default:
                    continue;
            }
        }
        if (flush || type == 9) {
            void *current = reinterpret_cast<void *>(state.clients);
            while (current && VXEField<void *>(current, 0) != user) current = VXEField<void *>(current, 11104);
            if (!current) { printf("VXE380D ERROR: FindUserClientInfo passenger_flush failed\n"); return kIOReturnError; }
            if (VXEField<void *>(current, 10112))
                VXESnapshotDPB(VXEField<void *>(current, 10112), static_cast<UInt8 *>(frame) + 104,
                               VXEField<UInt32>(frame, 24), nullptr);
            VXEField<AppleVXE380UserClient *>(current, 0)->sendFrame(
                VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
            continue;
        }
        switch (type) {
            case 2:
                if (!loadFirmwareForClient(user, frame)) { status = 0; break; }
                printf("VXE380D ERROR: LoadFW failed\n");
                return kIOReturnError;
            case 3:
                if (createClientContext(user, frame)) printf("AVE WARNING: CreateContext failed\n");
                status = 0;
                break;
            case 4:
                status = loadClientContext(user, frame);
                if (!status) continue;
                if (status != kIOReturnNoResources) { printf("VXE380 ERROR: LoadContext failed\n"); return kIOReturnError; }
                printf("VXE380 WARNING: LoadContext failed. kIOReturnNoResources\n");
                status = 0;
                break;
            case 5:
            case 11:
                if (!storeClientContext(user, frame)) { status = 0; break; }
                printf("VXE380D ERROR: StoreContext failed\n");
                return kIOReturnError;
            case 6:
                if (VXEField<UInt8>(client, 9752) == 1) {
                    UInt64 time;
                    absolutetime_to_nanoseconds(mach_absolute_time(), &time);
                    VXEField<UInt64>(frame, 968) = time;
                }
                status = encodeClientFrame(user, frame);
                if (!status) continue;
                if (status != kIOReturnNoMemory) { printf("VXE380 ERROR: encodeFrame failed\n"); return kIOReturnError; }
                printf("VXE380 WARNING: EncodeFrame returned kIOReturnNoMemory. go on...\n");
                status = 0;
                break;
            case 7:
                if (!completeClientFrames(user, frame)) { status = 0; break; }
                printf("VXE380D ERROR: CompleteFrames failed\n");
                return kIOReturnError;
            case 8:
                if (!gatedReleaseClientResources(this, user, frame, nullptr, nullptr)) { status = 0; break; }
                printf("VXE380D ERROR: StopSession failed\n");
                return kIOReturnError;
            case 10:
                break;
            case 12:
                if (!resetClientMultipass(user, frame)) { status = 0; break; }
                printf("VXE380D ERROR: ResetMultipass failed\n");
                return kIOReturnError;
            default:
                printf("VXE380D ERROR: passengerType not recognized 0x%x\n", type);
                return kIOReturnError;
        }
    }
    return status;
}
