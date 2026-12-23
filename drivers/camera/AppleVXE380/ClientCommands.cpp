/* Session commands from AppleVXE380 445.6.0, N51 16H88. */
#include "CommandInternal.h"
#include "Context.h"
#include "EncodeInternal.h"
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>
#include <sys/kdebug_kernel.h>

namespace {
void *findClient(void *driver, const void *user) {
    void *client = VXEField<void *>(driver, 288);
    while (client && VXEField<const void *>(client, 0) != user)
        client = VXEField<void *>(client, 11104);
    return client;
}

void boardFrame(void *driver, void *client, void *frame) {
    UInt32 index = VXEField<UInt32>(driver, 620) & 1;
    VXEField<void *>(driver, 560 + 8 * index) = frame;
    VXEField<void *>(driver, 576 + 8 * index) = client;
    ++VXEField<UInt32>(driver, 624);
}

// These three callers record a zero client-ID in the donor history.
void recordHistory(void *driver, const void *user, void *client, const void *frame, UInt64 tag) {
    SInt32 counter = VXEField<SInt32>(driver, 18664);
    UInt8 *entry = static_cast<UInt8 *>(driver) + 4328 + 56 * (counter % 256);
    VXEField<const void *>(entry, 0) = user;
    VXEField<UInt32>(entry, 8) = 0;
    VXEField<void *>(entry, 16) = client;
    VXEField<UInt64>(entry, 24) = tag;
    VXEField<UInt32>(entry, 32) = 0;
    VXEField<UInt32>(entry, 36) = frame ? VXEField<UInt32>(frame, 24) : ~0U;
    VXEField<UInt32>(entry, 40) = frame ? VXEField<UInt32>(frame, 32) : ~0U;
    UInt32 active = 0;
    for (void *p = VXEField<void *>(driver, 288); p; p = VXEField<void *>(p, 11104))
        active += VXEField<UInt8>(p, 11056);
    VXEField<UInt32>(entry, 44) = active;
    VXEField<UInt32>(entry, 48) = 9;
    VXEField<UInt32>(driver, 18664) = UInt32(counter) + 1;
}

void consumeStorePacket(void *driver) {
    void *user = nullptr;
    UInt32 clientID = 0, frameID = 0, type = 0;
    auto *security = VXEField<VXE380SecurityCheck *>(driver, 304);
    security->peek(&user, &clientID, &frameID, &type);
    if (type == 5) {
        security->dequeuePacket(&user, &clientID, &frameID, &type);
        if (type != 5) printf("VXE380D ERROR: passengerType != passenger_storeContext F %d\n", frameID);
    }
}
}

// 16H88 0xfffffff0086ef664 / 0xfffffff0086ef694. Both retain x0.
UInt64 AppleVXE380Driver::readRegister(UInt32 bank, UInt32 offset, UInt32 *value) {
    *value = *reinterpret_cast<volatile UInt32 *>(reinterpret_cast<UInt64>(state.registers) + UInt64(bank) + offset);
    return reinterpret_cast<UInt64>(this);
}

UInt64 AppleVXE380Driver::writeRegister(UInt32 bank, UInt32 offset, UInt32 value) {
    *reinterpret_cast<volatile UInt32 *>(reinterpret_cast<UInt64>(state.registers) + UInt64(bank) + offset) = value;
    return reinterpret_cast<UInt64>(this);
}

// 16H88 0xfffffff0086ea138.
IOReturn AppleVXE380Driver::loadFirmwareForClient(const void *user, void *frame) {
    if (state.powered != 1) {
        printf("VXE380D ERROR: LoadFW with driver not powered\n");
        return kIOReturnError;
    }
    void *client = findClient(this, user);
    if (!client) {
        printf("VXE380D ERROR: FindUserClientInfo LoadFW failed\n");
        return kIOReturnError;
    }
    UInt32 mode = VXEField<UInt32>(client, 8844);
    if (mode != 6 && mode != 3) {
        printf("IMG ERROR: psRCParams->eRCMode not recognized\n");
        return kIOReturnError;
    }
    VXEField<UInt32>(client, 16) = 15;
    if (VXEField<UInt16>(this, 320) == 1) {
        recordHistory(this, user, client, frame, 0x555555);
        return 0;
    }
    if (state.supportsH4) clockOnHardware(1, 0, "LOAD_FW");
    if (state.deviceInfo->getDeviceType(state.powered, state.clocked) == 244) boardFrame(this, client, frame);
    kernel_debug(834666556, reinterpret_cast<UInt64>(VXEField<void *>(client, 0)),
        VXEField<UInt16>(client, 9320), VXEField<UInt16>(client, 9322), mode, 0);
    recordHistory(this, user, client, frame, 0x666666);
    if (VXE380SetupFirmware(this, static_cast<UInt8 *>(client) + 16, state.debugFlags & 0x1000 ? 2 : 3)) {
        printf("VXE380D ERROR: TOPAZ_SetupFirmware failed\n");
        return kIOReturnError;
    }
    return 0;
}

// 16H88 0xfffffff0086ea444.
IOReturn AppleVXE380Driver::loadClientContext(const void *user, void *frame) {
    if (state.powered != 1) {
        printf("VXE380 ERROR: LoadContext with driver not powered\n");
        return kIOReturnError;
    }
    if (!frame) { printf("VXE380 ERROR: FrameInfo == NULL\n"); return kIOReturnError; }
    void *client = findClient(this, user);
    if (!client) { printf("VXE380 ERROR: FindUserClientInfo LoadContext failed\n"); return kIOReturnError; }
    if (!VXEField<UInt8>(client, 11061)) {
        printf("VXE380 ERROR: LoadContext with bContextIsCreated = false\n");
        return kIOReturnNoResources;
    }
    boardFrame(this, client, frame);
    if (state.supportsH4) clockOnHardware(1, 0, "LOAD_CONTEXT");
    if (VXE380LoadContext(this, static_cast<UInt8 *>(client) + 16, 0)) {
        printf("VXE380 ERROR: IMG_C_LoadContext failed\n");
        return kIOReturnError;
    }
    return 0;
}

// 16H88 0xfffffff0086ea570.
IOReturn AppleVXE380Driver::storeClientContext(const void *user, void *frame) {
    if (state.powered != 1) {
        printf("VXE380D ERROR: StoreContext with driver not powered\n");
        return kIOReturnError;
    }
    if (reinterpret_cast<uintptr_t>(frame) == 0xbaaaaaad)
        printf("VXE380: StoreContext with FrameInfo = H264VIDEOENCODER_INVALID_VALUE. Power down unespected... execute save context\n");
    void *client = findClient(this, user);
    if (!client) { printf("VXE380D ERROR: FindUserClientInfo StoreContext failed\n"); return kIOReturnError; }
    boardFrame(this, client, frame);
    VXEField<UInt32>(client, 11096) = VXEField<UInt32>(frame, 24);
    if (state.supportsH4) clockOnHardware(1, 0, "STORE_CONTEXT");
    if (VXE380StoreContext(this, static_cast<UInt8 *>(client) + 16)) {
        printf("VXE380D ERROR: IMG_C_StoreContext failed\n");
        return kIOReturnError;
    }
    return 0;
}

// 16H88 0xfffffff0086eb158.
IOReturn AppleVXE380Driver::completeClientFrames(const void *user, void *frame) {
    if (!frame) { printf("VXE380D ERROR: FrameInfo == NULL\n"); return kIOReturnError; }
    void *client = findClient(this, user);
    if (!client) { printf("VXE380D ERROR: FindUserClientInfo CompleteFrames failed\n"); return kIOReturnError; }
    if (state.powered != 1 && !VXEField<UInt8>(client, 11058)) {
        printf("VXE380 ERROR: CompleteFrames with driver not powered\n");
        return 0;
    }
    recordHistory(this, user, client, frame, 0x999999);
    if (!VXEField<void *>(client, 10056)) { consumeStorePacket(this); return 0; }
    if (VXEField<UInt8>(client, 11058)) return 0;
    if (state.supportsH4) clockOnHardware(1, 0, "END_OF_STREAM");
    flushMMUCache();
    UInt32 number = VXEField<UInt32>(frame, 24);
    if (state.deviceInfo->getDeviceType(state.powered, state.clocked) == 244) {
        if (VXE380EndOfStream(this, static_cast<UInt8 *>(client) + 16, number)) {
            printf("VXE380D ERROR: IMG_V_EndOfStream failed\n"); return kIOReturnError;
        }
    } else if (VXE380FlushStream(this, static_cast<UInt8 *>(client) + 16, number)) {
        printf("VXE380D ERROR: IMG_V_FlushStream failed\n"); return kIOReturnError;
    }
    VXEField<UInt8>(client, 10088) = 1;
    IOReturn status = encodeAndSendB(client, true);
    if (status && status != 10) printf("VXE380 ERROR: IMG_V_EncodeAndSendB failed\n");
    return 0;
}

// 16H88 0xfffffff0086eaf70.
IOReturn AppleVXE380Driver::resetClientMultipass(const void *user, void *frame) {
    if (state.powered != 1) { printf("VXE380 ERROR: ResetMultipass with driver not powered\n"); return 0; }
    if (!frame) { printf("VXE380 ERROR: FrameInfo == NULL\n"); return kIOReturnError; }
    void *client = findClient(this, user);
    if (!client) { printf("VXE380 ERROR: FindUserClientInfo ResetMultipass failed\n"); return kIOReturnError; }
    if (!VXEField<UInt32>(frame, 16)) {
        printf("VXE380 ERROR: FrameInfo->multiPassEndPassCounter == 0\n"); return kIOReturnError;
    }
    boardFrame(this, client, frame);
    if (state.supportsH4) clockOnHardware(1, 0, "LOAD_CONTEXT_MULTIPASS");
    if (state.debugFlags & 0x2000000)
        printf("VXE380: multipass: ResetMultipass multiPassEndPassCounter %d\n", VXEField<UInt32>(frame, 16));
    if (state.deviceInfo->getDeviceType(state.powered, state.clocked) == 244) {
        VXEField<UInt64>(client, 8464) = 0;
        VXEField<UInt64>(client, 5908) = 0;
    }
    if (VXEField<UInt32>(client, 8844) != 3) {
        printf("VXE380 ERROR: ResetMultipass called with eRCMode %d. fail.\n", VXEField<UInt32>(client, 8844));
        return kIOReturnError;
    }
    if (VXEField<UInt32>(client, 9076)) {
        printf("VXE380 ERROR: ResetMultipass called with usageMode %d. fail.\n", VXEField<UInt32>(client, 9076));
        return kIOReturnError;
    }
    VXE380ResetDefaultERC(VXEField<void *>(client, 10136));
    VXEField<UInt8>(client, 11060) = 1;
    for (UInt32 offset = 0; offset != 896; offset += 56) VXEField<UInt32>(client, 10164 + offset) = 0;
    if (VXE380LoadContext(this, static_cast<UInt8 *>(client) + 16, 1)) {
        printf("VXE380 ERROR: IMG_C_LoadContext failed\n"); return kIOReturnError;
    }
    return 0;
}

// 16H88 0xfffffff0086eb3d4. The original error path dereferences its cleared client.
IOReturn AppleVXE380Driver::encodeClientFrame(const void *user, void *frame) {
    if (state.powered != 1) { printf("VXE380 ERROR: EncodeFrame with driver not powered\n"); return 0; }
    void *client = nullptr;
    if (!frame) printf("VXE380 ERROR: FrameInfo == NULL\n");
    else {
        client = findClient(this, user);
        if (!client) printf("VXE380 ERROR: FindUserClientInfo EncodeFrame failed\n");
        else if (!VXE380WaitForResults(this, client, frame)) return 0;
        else printf("VXE380 ERROR: IMG_V_WaitForResults failed\n");
    }
    VXEField<UInt32>(frame, 3492) = 4;
    VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
    return kIOReturnError;
}

// 16H88 0xfffffff0086ecba4.
static UInt32 noRateControlFrameType(void *context, void *frame) {
    if (!context) { printf("VXE380D ERROR: NoRcFindFrameType psEnc == NULL\n"); return 3; }
    UInt32 number = VXEField<UInt32>(frame, 24);
    if (number % (UInt32(VXEField<UInt16>(context, 6596)) + 1)) return 2;
    if (number % VXEField<UInt32>(context, 5480)) return 1;
    if (number % VXEField<UInt32>(context, 5476)) return 0;
    return 3;
}

// 16H88 0xfffffff0086f4cf0.
IOReturn VXE380WaitForResults(AppleVXE380Driver *driver, void *client, void *frame) {
    UInt8 reencode = 0;
    if (!client) { printf("VXE380D ERROR: CurrentClient == NULL\n"); return 9; }
    if (!frame) { printf("VXE380D ERROR: FrameInfo == NULL\n"); return 9; }
    UInt32 type;
    UInt32 intraWasInter = 0;
    UInt32 mode = VXEField<UInt32>(client, 8844);
    bool direct = false;
    if (mode == 3) {
        UInt32 usage = VXEField<UInt32>(client, 9076);
        if (!usage) {
            void *controller = VXEField<void *>(client, 10136);
            if (!controller) {
                printf("VXE380 ERROR: CurrentClient->DefaultERC == NULL but IMG_CODEC_H264_ERC\n"); return 9;
            }
            type = VXE380DefaultFrameType(controller, frame, &reencode);
            VXEField<UInt32>(frame, 3492) = type;
            if ((type == 3 || !type) && !reencode)
                intraWasInter = VXE380DefaultIntraWasInter(controller, frame);
        } else if (usage == 20 || usage == 37 || usage == 333332) {
            void *controller = VXEField<void *>(client, 10144);
            if (!controller) {
                printf("VXE380 ERROR: CurrentClient->StreamingERC == NULL but IMG_CODEC_H264_ERC\n"); return 9;
            }
            VXE380StreamingForcedFrames(controller, frame);
            AppleVXE380UpdateStreamingDPB(controller,
                static_cast<UInt8 *>(VXEField<void *>(client, 10112)) + 40, frame);
            type = VXE380StreamingFrameType(controller, frame, &reencode);
            VXEField<UInt32>(frame, 3492) = type;
        } else if (usage == 333333) {
            void *controller = VXEField<void *>(client, 10152);
            if (!controller) {
                printf("VXE380 ERROR: CurrentClient->CaptureERC == NULL but IMG_CODEC_H264_ERC\n"); return 9;
            }
            type = VXE380CaptureFrameType(controller, frame);
            VXEField<UInt32>(frame, 3492) = type;
        } else {
            printf("VXE380D ERROR: CurrentClient->IMG_RCSettings.ui32RCUsage not supported (%d)\n", usage);
            return 9;
        }
    } else if (mode == 6) {
        type = 3;
        VXEField<UInt32>(frame, 3492) = type;
        if (!VXEField<UInt8>(client, 9161)) direct = true;
        else if (VXEField<UInt8>(frame, 1330)) {
            if (!VXEField<UInt32>(frame, 24)) {
                printf("VXE380D ERROR: FrameInfo->frameNumber = 0 and setDPB = true -> VXE has not been primed. -> fail\n");
                return 9;
            }
            VXE380RestoreDPBSnapshot(VXEField<void *>(client, 10112), static_cast<UInt8 *>(frame) + 104,
                VXEField<UInt32>(frame, 24));
        }
    } else {
        type = noRateControlFrameType(static_cast<UInt8 *>(client) + 16, frame);
        VXEField<UInt32>(frame, 3492) = type;
    }
    if (!direct) {
        if (type == 2) {
            auto *entry = static_cast<UInt8 *>(IOMalloc(32));
            VXEField<UInt8>(entry, 0) = VXEField<UInt8>(frame, 3656);
            VXEField<void *>(entry, 8) = frame;
            VXEField<void *>(entry, 24) = nullptr;
            void *previous = VXEField<void *>(client, 10056);
            VXEField<void *>(entry, 16) = previous;
            if (previous) VXEField<void *>(previous, 24) = entry;
            VXEField<void *>(client, 10056) = entry;
            VXEField<UInt8>(client, 10088) = 0;
            consumeStorePacket(driver);
            return 0;
        }
        if (intraWasInter && type <= 8 && ((1U << type) & 0x189)) {
            auto *security = VXEField<VXE380SecurityCheck *>(driver, 304);
            if (security->enqueueExtra(VXEField<void *>(client, 0), VXEField<UInt32>(client, 8),
                    VXEField<UInt32>(frame, 8), 5, VXEField<UInt32>(frame, 32)) == ~0U) {
                printf("VXE380 ERROR: H264VIDEOENCODER_SECURITYCHECK_INVALID_NUMER_OF_PASSENGERS\n"); return 9;
            }
            if (type && type != 3) {
                printf("VXE380D ERROR: F %d - IntraWasInterEnabled but frametype %d not understood\n",
                    VXEField<UInt32>(frame, 24), type);
                return 0;
            }
            VXEField<UInt32>(frame, 3492) = type ? 6 : 5;
            if (VXEField<void *>(client, 10064))
                printf("VXE380D ERROR: IntraWasInterFrame.psSrcBuffer not NULL F %d\n", VXEField<UInt32>(frame, 24));
            else if (VXEField<void *>(client, 10072))
                printf("VXE380D ERROR: IntraWasInterFrame.FrameInfo not NULL F %d\n", VXEField<UInt32>(frame, 24));
            else if (!VXEField<void *>(client, 10080)) {
                VXEField<void *>(client, 10064) = VXEField<void *>(frame, 3664);
                VXEField<void *>(client, 10072) = frame;
                VXEField<void *>(client, 10080) = nullptr;
            } else printf("VXE380D ERROR: IntraWasInterFrame.rec not NULL F %d\n", VXEField<UInt32>(frame, 24));
            return 0;
        }
    }
    IOReturn result = driver->encodeAndSendFrame(client, frame, static_cast<UInt8 *>(frame) + 3664, reencode, false);
    if (result) printf("VXE380 ERROR: IMG_V_EncodeAndSendFrame failed\n");
    else VXEField<UInt8>(client, 10088) = 1;
    return result;
}
