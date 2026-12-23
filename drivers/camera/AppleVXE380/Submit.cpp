#include "AppleVXE380.h"
#include "NativeProviders.h"
#include "RestoredTypes.h"
#include <libkern/libkern.h>
#include <kern/clock.h>
#include <sys/kdebug_kernel.h>

static UInt32 activeClients(AppleVXE380Driver *driver) {
    UInt32 count = 0;
    for (void *client = VXEField<void *>(driver, 288); client; client = VXEField<void *>(client, 11104))
        count += VXEField<UInt8>(client, 11056);
    return count;
}

static void recordSubmit(AppleVXE380Driver *driver, const void *user, UInt32 identifier,
                         void *client, UInt64 marker, UInt32 passengers, UInt32 frame, UInt32 priority) {
    SInt32 sequence = VXEField<SInt32>(driver, 18664);
    UInt8 *entry = reinterpret_cast<UInt8 *>(driver) + 4328 + 56 * (sequence % 256);
    VXEField<const void *>(entry, 0) = user;
    VXEField<UInt32>(entry, 8) = identifier;
    VXEField<void *>(entry, 16) = client;
    VXEField<UInt64>(entry, 24) = marker;
    VXEField<UInt32>(entry, 32) = passengers;
    VXEField<UInt32>(entry, 36) = frame;
    VXEField<UInt32>(entry, 40) = priority;
    VXEField<UInt32>(entry, 44) = activeClients(driver);
    VXEField<UInt32>(entry, 48) = 9;
    VXEField<UInt32>(driver, 18664) = UInt32(sequence) + 1;
}

static void copySession(void *client, const void *input, bool preinitialize) {
    auto *source = static_cast<const UInt8 *>(input);
    auto *destination = static_cast<UInt8 *>(client);
    memcpy(destination + 9304, source + (preinitialize ? 4 : 536), 480);
    memcpy(destination + 8776, source + (preinitialize ? 488 : 8), 152);
    memcpy(destination + 8928, source + (preinitialize ? 640 : 160), 376);
    memcpy(destination + 9784, source + 1016, 120);
    memcpy(destination + 9904, source + 1136, 140);
    VXEField<UInt64>(client, 10044) = VXEField<UInt64>(input, 1276);
    VXEField<UInt16>(client, 10052) = VXEField<UInt16>(input, 1284);
}

// 16H88 0xfffffff0086f1d28
UInt32 AppleVXE380Driver::countPendingB(void *client) {
    if (!client) return 0;
    UInt32 count = 0;
    for (void *frame = VXEField<void *>(client, 10056); frame; frame = VXEField<void *>(frame, 16)) {
        if (++count == 4) break;
    }
    return count;
}

// 16H88 0xfffffff0086eb4f0
IOReturn AppleVXE380Driver::gatedSubmitCommand(OSObject *owner, void *user, void *counterValue, void *input, void *) {
    auto *driver = static_cast<AppleVXE380Driver *>(owner);
    auto *security = VXEField<VXE380SecurityCheck *>(driver, 304);
    UInt32 counter = UInt32(reinterpret_cast<uintptr_t>(counterValue));
    if (!security) {
        printf("VXE380D ERROR: m_ClientsSecurityCheck == NULL\n");
        return kIOReturnError;
    }
    void *client = reinterpret_cast<void *>(driver->state.clients);
    while (client && VXEField<void *>(client, 0) != user) client = VXEField<void *>(client, 11104);
    if (!client) {
        printf("VXE380D ERROR: FindUserClientInfo EnqueueGated failed\n");
        return kIOReturnError;
    }
    if (input && !VXEField<UInt8>(client, 11056)) {
        if (counter == 0xcdcdcdcd) {
            copySession(client, input, true);
            if (VXEField<void *>(client, 10096)) {
                printf("VXE380D ERROR: CurrentClient->FrameQueue != NULL at preInit... something wrong...\n");
                return kIOReturnError;
            }
            kernel_debug(834666632, 0xcdcdcdcd, 0xcdcdcdcd, 0xcdcdcdcd, 0xcdcdcdcd, 0);
            if (VXEField<UInt32>(driver, 240) & 0x80) {
                printf("VXE380: PreInit: ui16Width %d ui16FrameHeight %d b16Hierarchical %d pipes %d\n",
                    VXEField<UInt16>(input, 20), VXEField<UInt16>(input, 22),
                    VXEField<UInt16>(input, 542), VXEField<UInt32>(input, 428));
                printf("VXE380: PreInit: bWeightedPrediction %d ui8VPWeightedImplicitBiPred %d bEnableInpCtrl %d bEnableStats %d ui8EnableSelStatsFlags %d\n",
                    VXEField<UInt8>(input, 232), VXEField<UInt8>(input, 233), VXEField<UInt8>(input, 110),
                    VXEField<UInt8>(input, 109), VXEField<UInt8>(input, 108));
            }
            if (driver->preinitializeContext(client, VXEField<UInt16>(input, 20), VXEField<UInt16>(input, 22),
                VXEField<UInt16>(input, 542), VXEField<UInt32>(input, 428), VXEField<UInt8>(input, 232),
                VXEField<UInt8>(input, 233), VXEField<UInt8>(input, 110), VXEField<UInt8>(input, 109), VXEField<UInt8>(input, 108))) {
                printf("VXE380D ERROR: IMG_V_PreInitCreateContext failed\n");
                return kIOReturnError;
            }
            kernel_debug(834666636, 0xcdcdcdcd, 0xcdcdcdcd, 0xcdcdcdcd, 0xcdcdcdcd, 0);
            return kIOReturnSuccess;
        }
        auto *queue = new VXE380FrameQueue;
        VXEField<VXE380FrameQueue *>(client, 10096) = queue;
        if (!queue) { printf("VXE380D ERROR: new KernelFrameQueue failed\n"); return kIOReturnError; }
        if (queue->mapSurface(VXEField<IOSurface *>(user, 336), driver->state.surfaceRoot, driver,
                             driver->state.commandGate, VXEField<UInt32>(driver, 240))) {
            printf("VXE380D ERROR: FrameQueue->Init failed\n");
            return kIOReturnError;
        }
        copySession(client, input, false);
    }
    if (!VXEField<void *>(client, 10096)) {
        printf("VXE380D ERROR: CurrentClient->FrameQueue == NULL\n");
        return kIOReturnError;
    }
    void *frame = VXEFrameAt(VXEField<void *>(client, 10096), counter);
    if (!frame) { printf("VXE380D ERROR: FrameInfo == NULL (counter %d forClient %p)\n", counter, user); return kIOReturnError; }
    if (VXEField<UInt32>(frame, 0) != 3680) {
        printf("VXE380D ERROR: FrameInfo->StructureSize (%d) != sizeof(H264VideoEncoderFrameInfo) (%d)\n", VXEField<UInt32>(frame, 0), 3680);
        return kIOReturnError;
    }
    if (VXEField<UInt32>(frame, 8) != counter) {
        printf("VXE380D ERROR: FrameInfo->counter (%d) != counter (%d)\n", VXEField<UInt32>(frame, 8), counter);
        return kIOReturnError;
    }
    UInt32 type = VXEField<UInt32>(frame, 20);
    IOReturn result = kIOReturnSuccess;
    if (VXEField<UInt8>(client, 11057)) {
        switch (type) {
            case 0x4567:
            case 0x4568:
            case 0x4569:
                if (driver->state.powered == 1) {
                    if (type == 0x4569) VXEField<IOSurface *>(input, 8)->release();
                    VXEField<UInt8>(client, 11057) = 0;
                    printf("VXE380 WARNING: m_PoweredDownWithClientsStillRegistered = true - ask to reset, the HW is in a bad state (InfoType %p) client %p\n", reinterpret_cast<void *>(UInt64(type)), user);
                    result = IOReturn(0xe00002ee);
                    goto schedule;
                }
                break;
            case 0x456a:
                if (driver->state.powered == 1) {
                    printf("VXE380 WARNING: m_PoweredDownWithClientsStillRegistered = true - (InfoType %p will fly) client %p\n", reinterpret_cast<void *>(0x456a), user);
                    VXEField<UInt8>(client, 11057) = 0;
                }
                break;
            case 0x456b:
                printf("VXE380 WARNING: m_PoweredDownWithClientsStillRegistered = true - report error, the HW is in a bad state (InfoType %p) client %p\n", reinterpret_cast<void *>(0x456b), user);
                result = IOReturn(0xe00002eb);
                goto schedule;
            default:
                printf("VXE380D ERROR: FrameInfo->InfoType not recognized bPoweredDownWithClientsStillRegistered (%p)\n", reinterpret_cast<void *>(UInt64(type)));
                return kIOReturnError;
        }
    }
    {
    UInt32 passengers = 0;
    UInt64 marker = 0;
    switch (type) {
        case 0x4567:
            VXEField<UInt8>(client, 11056) = 1;
            if (activeClients(driver) == 2 && security->checkClient(VXEField<void *>(driver, 536), VXEField<UInt32>(driver, 552), "EnqueueGated", true)) {
                if (security->enqueuePacket(VXEField<void *>(driver, 536), VXEField<UInt32>(driver, 552), VXEField<UInt32>(driver, 544), 11, VXEField<UInt32>(driver, 548)) == UInt32(-1)) goto invalidPassengers;
                recordSubmit(driver, VXEField<void *>(driver, 536), VXEField<UInt32>(driver, 552), client,
                             0x0000456700aaaaaaULL, 11, 0, VXEField<UInt32>(driver, 548));
            }
            if (security->changeEverybodysPriority(user, VXEField<UInt32>(client, 8), 0x7fffffff)) {
                printf("VXE380D ERROR: ChangeEverybodysPriorityTo failed\n"); return kIOReturnError;
            }
            passengers = activeClients(driver) <= 1 ? 564 : 35;
            marker = 0x456700bbbbbbULL;
            break;
        case 0x4569: {
            if (!driver->countPendingB(client)) VXEField<UInt32>(client, 11064) = 0;
            if (driver->acquireSourceSlot(static_cast<UInt8 *>(client) + 16,
                &VXEField<VXE380MemoryInfo *>(frame, 3664), &VXEField<UInt8>(frame, 3656))) {
                printf("VXE380D ERROR: IMG_V_GetSourceBufferAndSlotNumber failed\n"); return kIOReturnError;
            }
            if (VXEField<UInt8>(client, 9752) == 1)
                absolutetime_to_nanoseconds(mach_absolute_time(), &VXEField<UInt64>(frame, 960));
            UInt32 command = activeClients(driver) >= 2 || VXEField<UInt8>(driver, 556) ? 4 : 0;
            VXEField<UInt8>(driver, 556) = 0;
            UInt32 standard = VXEField<UInt32>(client, 8844);
            UInt32 mode = VXEField<UInt32>(client, 9076);
            if ((standard == 6 || (standard == 3 && (mode == 20 || mode == 333332 || mode == 37))) && activeClients(driver) == 1)
                command = (16 * (command & 7)) | 5;
            passengers = (16 * (command & 0x7f)) | 6;
            if (activeClients(driver) >= 2) passengers = (16 * (passengers & 0x7ff)) | 5;
            VXEField<IOSurface *>(frame, 40) = VXEField<IOSurface *>(input, 8);
            UInt32 number = VXEField<UInt32>(frame, 24);
            VXEField<UInt16>(client, 11120 + 2 * (number & 1)) = 0;
            kernel_debug(834666648, number, (UInt64(VXEField<UInt16>(client, 9320)) << 16) | VXEField<UInt16>(client, 9322), VXEField<UInt32>(frame, 36), 0, 0);
            if (VXEField<UInt8>(client, 9752) == 1)
                absolutetime_to_nanoseconds(mach_absolute_time(), &VXEField<UInt64>(frame, 976));
            bool mapped = driver->mapYUVInput(client, VXEField<VXE380MemoryInfo *>(frame, 3664), VXEField<IOSurface *>(frame, 40), "inputYUV", number, 0, 0) == 0;
            UInt32 previous = 11120 + 2 * ((number & 1) == 0);
            bool ordered = true;
            if (mapped) ordered = VXEField<UInt32>(client, 9076) == 1 || !number || VXEField<UInt8>(client, previous) || VXEField<UInt8>(client, previous + 1);
            if (!mapped || !ordered) {
                driver->releaseSourceSlot(static_cast<UInt8 *>(client) + 16, VXEField<UInt8>(frame, 3656));
                driver->completeFrameMemoryInfo(client, VXEField<VXE380MemoryInfo *>(frame, 3664), 0);
                VXEField<VXE380MemoryInfo *>(frame, 3664) = nullptr;
                VXEField<UInt32>(frame, 3492) = 4;
                VXESnapshotDPB(VXEField<void *>(client, 10112), static_cast<UInt8 *>(frame) + 104, number, "SKIP_NOMAP");
                VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(VXEField<UInt32>(frame, 8), type, 0);
                ++VXEField<UInt32>(client, 5816 + 4 * VXEField<UInt32>(frame, 16));
                VXEField<UInt8>(client, 11120 + 2 * (number & 1)) = 1;
                if (driver->countPendingB(client)) ++VXEField<UInt32>(client, 11064);
                if (!mapped) { printf("VXE380 ERROR: MapYUVInputFromCSID failed\n"); return 0; }
                printf("VXE380 ERROR: Enqueue Order Check failed. InputYUVDropped %d, InputYUVMappedAndEnqueued %d\n", VXEField<UInt8>(client, previous), VXEField<UInt8>(client, previous + 1));
                return kIOReturnError;
            }
            if (VXEField<UInt8>(client, 9752) == 1)
                absolutetime_to_nanoseconds(mach_absolute_time(), &VXEField<UInt64>(frame, 984));
            if (security->enqueuePacket(user, VXEField<UInt32>(client, 8), counter, passengers, VXEField<UInt32>(frame, 32)) == UInt32(-1)) goto invalidPassengers;
            VXEField<UInt8>(client, 11121 + 2 * (number & 1)) = 1;
            recordSubmit(driver, user, VXEField<UInt32>(client, 8), client, 0x456900ccccccULL, passengers, number, VXEField<UInt32>(frame, 32));
            goto recorded;
        }
        case 0x456a:
            passengers = ((activeClients(driver) >= 2 || VXEField<UInt8>(driver, 556)) && VXEField<UInt16>(client, 8828)) ? 1145 : 121;
            if (activeClients(driver) >= 2 && VXEField<UInt16>(client, 8828)) passengers = (16 * (passengers & 0x7ff)) | 5;
            marker = 0x456a00ddddddULL;
            break;
        case 0x456b: passengers = 8; marker = 0x456b00eeeeeeULL; break;
        case 0x456c: passengers = 12; marker = 0x456c00123456ULL; break;
        default:
            printf("VXE380D ERROR: FrameInfo->InfoType not recognized (%p)\n", reinterpret_cast<void *>(UInt64(type)));
            return kIOReturnError;
    }
    if (security->enqueuePacket(user, VXEField<UInt32>(client, 8), counter, passengers, VXEField<UInt32>(frame, 32)) == UInt32(-1)) goto invalidPassengers;
    recordSubmit(driver, user, VXEField<UInt32>(client, 8), client, marker, passengers, VXEField<UInt32>(frame, 24), VXEField<UInt32>(frame, 32));
recorded:
    if (VXEField<UInt32>(driver, 240) & 0x400)
        printf("VXE: EnqueueGated cl %d packets %d boarded %d\n", security->clientCount, security->extraPacketCount + security->packetCount, VXEField<UInt32>(driver, 624));
    if ((type | 2) == 0x456b) {
        VXEField<void *>(driver, 536) = user;
        VXEField<UInt32>(driver, 544) = counter;
        VXEField<UInt32>(driver, 548) = VXEField<UInt32>(frame, 32);
        VXEField<UInt32>(driver, 552) = VXEField<UInt32>(client, 8);
        recordSubmit(driver, user, VXEField<UInt32>(client, 8), client,
                     (UInt64(type) << 32) | 0x444444, 0, VXEField<UInt32>(frame, 24), VXEField<UInt32>(frame, 32));
    }
    }
schedule:
    if (driver->scheduleCommands()) { printf("VXE380D ERROR: Board failed\n"); return kIOReturnError; }
    return result;
invalidPassengers:
    printf("VXE380 ERROR: H264VIDEOENCODER_SECURITYCHECK_INVALID_NUMER_OF_PASSENGERS\n");
    return kIOReturnError;
}
