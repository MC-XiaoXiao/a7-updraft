#include "AppleVXE380.h"
#include <libkern/libkern.h>
#include <sys/kdebug_kernel.h>

// Exact 16H88 dispatch sizes from 0xfffffff00757c5f0.
const IOExternalMethodDispatch AppleVXE380UserClient::methods[9] = {
    {dispatchOpen, 0, 4, 0, 4},
    {dispatchClose, 0, 4, 0, 4},
    {dispatchCallback, 0, 16, 0, 4},
    {dispatchSettings, 0, 1288, 0, 4},
    {dispatchStop, 0, 4, 0, 4},
    {dispatchComplete, 0, 4, 0, 4},
    {dispatchEncode, 0, 24, 0, 4},
    {dispatchPreinitialize, 0, 1288, 0, 4},
    {dispatchReset, 0, 4, 0, 4}
};

// 16H88 0xfffffff0086ecd20: out-of-table selectors preserve caller dispatch/target.
IOReturn AppleVXE380UserClient::externalMethod(UInt32 selector, IOExternalMethodArguments *arguments,
        IOExternalMethodDispatch *dispatch, OSObject *target, void *reference) {
    if (selector <= 8) {
        dispatch = const_cast<IOExternalMethodDispatch *>(&methods[selector]);
        target = target ? target : this;
    }
    return IOUserClient::externalMethod(selector, arguments, dispatch, target, reference);
}

IOReturn AppleVXE380UserClient::dispatchOpen(OSObject *target, void *, IOExternalMethodArguments *args) {
    return static_cast<AppleVXE380UserClient *>(target)->openEncoder(
        static_cast<const UInt32 *>(args->structureInput), static_cast<UInt32 *>(args->structureOutput));
}
IOReturn AppleVXE380UserClient::dispatchClose(OSObject *target, void *, IOExternalMethodArguments *) {
    return static_cast<AppleVXE380UserClient *>(target)->closeEncoder();
}
// 16H88 0xfffffff0086ed288 alone checks the argument pointer before unpacking it.
IOReturn AppleVXE380UserClient::dispatchCallback(OSObject *target, void *, IOExternalMethodArguments *args) {
    if (!args) return kIOReturnError;
    return static_cast<AppleVXE380UserClient *>(target)->setCallback(
        static_cast<const UInt64 *>(args->structureInput), static_cast<UInt32 *>(args->structureOutput),
        args->asyncWakePort, args->asyncReference, args->asyncReferenceCount);
}
IOReturn AppleVXE380UserClient::dispatchSettings(OSObject *target, void *, IOExternalMethodArguments *args) {
    return static_cast<AppleVXE380UserClient *>(target)->setSessionSettings(
        const_cast<void *>(args->structureInput), static_cast<UInt32 *>(args->structureOutput));
}
IOReturn AppleVXE380UserClient::dispatchStop(OSObject *target, void *, IOExternalMethodArguments *args) {
    return static_cast<AppleVXE380UserClient *>(target)->stopSession(
        static_cast<const UInt32 *>(args->structureInput), static_cast<UInt32 *>(args->structureOutput));
}
IOReturn AppleVXE380UserClient::dispatchComplete(OSObject *target, void *, IOExternalMethodArguments *args) {
    return static_cast<AppleVXE380UserClient *>(target)->completeFrames(
        static_cast<const UInt32 *>(args->structureInput), static_cast<UInt32 *>(args->structureOutput));
}
IOReturn AppleVXE380UserClient::dispatchEncode(OSObject *target, void *, IOExternalMethodArguments *args) {
    return static_cast<AppleVXE380UserClient *>(target)->encodeFrame(
        const_cast<void *>(args->structureInput), static_cast<UInt32 *>(args->structureOutput));
}
IOReturn AppleVXE380UserClient::dispatchPreinitialize(OSObject *target, void *, IOExternalMethodArguments *args) {
    return static_cast<AppleVXE380UserClient *>(target)->preinitialize(
        const_cast<void *>(args->structureInput), static_cast<UInt32 *>(args->structureOutput));
}
IOReturn AppleVXE380UserClient::dispatchReset(OSObject *target, void *, IOExternalMethodArguments *args) {
    return static_cast<AppleVXE380UserClient *>(target)->resetBetweenPasses(
        static_cast<const UInt32 *>(args->structureInput), static_cast<UInt32 *>(args->structureOutput));
}

// 16H88 0xfffffff0086ecddc. Preserve the donor's unlock on invalid input/output.
IOReturn AppleVXE380UserClient::openEncoder(const UInt32 *input, UInt32 *output) {
    IOReturn result = kIOReturnError;
    if (!input) {
        printf("  VXE380UC: VXE380_Open_UserKernel_In_Info NULL\n");
        state.driver->unlock();
        return result;
    }
    if (!output) {
        printf("  VXE380UC: VXE380_Open_UserKernel_Out_Info NULL\n");
        state.driver->unlock();
        return result;
    }
    if (!state.driver || isInactive()) {
        printf("VXE380UC ERROR: no provider available\n");
        return kIOReturnNotAttached;
    }
    state.driver->lock();
    if (!state.driver->state.powered) {
        kernel_debug(834666584, reinterpret_cast<uintptr_t>(this), 0, 0, 0, 0);
        if (state.driver->state.automaticPower) {
            state.driver->requestPrivatePower(1);
            while (!state.driver->state.powered) IOSleep(2);
        }
        kernel_debug(834666588, reinterpret_cast<uintptr_t>(this), 0, 0, 0, 0);
    }
    result = state.driver->openClient(this) ? kIOReturnSuccess : kIOReturnNoResources;
    state.deviceType = state.driver->state.deviceInfo->getDeviceType(
        state.driver->state.powered, state.driver->state.clocked);
    *output = state.deviceType;
    state.driver->unlock();
    return result;
}

// 16H88 0xfffffff0086ecf28
IOReturn AppleVXE380UserClient::closeEncoder() {
    if (!state.driver) {
        printf("  VXE380UC ERROR: no provider attached. fail\n");
        return kIOReturnNotAttached;
    }
    state.driver->lock();
    state.driver->closeClient(this);
    if (!state.driver->state.clients) {
        kernel_debug(834666592, reinterpret_cast<uintptr_t>(this), 0, 0, 0, 0);
        if (state.driver->state.automaticPower) {
            state.driver->requestPrivatePower(0);
            while (state.driver->state.powered) IOSleep(2);
        }
        kernel_debug(834666596, reinterpret_cast<uintptr_t>(this), 0, 0, 0, 0);
    }
    state.driver->unlock();
    return kIOReturnSuccess;
}

// 16H88 0xfffffff0086ed2b0
IOReturn AppleVXE380UserClient::setCallback(const UInt64 *input, UInt32 *output, mach_port_t port,
        const io_user_reference_t *reference, UInt32 count) {
    if (!state.driver) { printf("VXE380UC ERROR: m_Driver NULL.\n"); return kIOReturnNotAttached; }
    if (!input) { printf("  VXE380UC: VXE380_KernelCallback_UserKernel_In_Info NULL\n"); return kIOReturnError; }
    if (!output) { printf("  VXE380UC: VXE380_KernelCallback_UserKernel_Out_Info NULL\n"); return kIOReturnError; }
    if (!input[0]) { printf("  VXE380UC: completionCallback NULL\n"); return kIOReturnError; }
    if (!input[1]) { printf("  VXE380UC: completionRefCon NULL\n"); return kIOReturnError; }
    state.completionCallback = input[0];
    state.completionRefcon = input[1];
    if (!reference) { printf("  VXE380UC: asyncReference NULL\n"); return kIOReturnError; }
    if (count >= 9) { printf("  VXE380UC: asyncReferenceCount > kOSAsyncRef64Count\n"); return kIOReturnError; }
    bzero(state.asyncReference, 64);
    memcpy(state.asyncReference, reference, 8 * count);
    if (!port) { printf("  VXE380UC: asyncWakePort NULL\n"); return kIOReturnError; }
    state.notificationPort = port;
    return kIOReturnSuccess;
}

// 16H88 0xfffffff0086ed6f8 / 0xfffffff0086ed790
IOReturn AppleVXE380UserClient::stopSession(const UInt32 *input, UInt32 *output) {
    if (!input) { printf("  VXE380UC: VXE380_StopSession_UserKernel_In_Info NULL\n"); return kIOReturnError; }
    if (!output) { printf("  VXE380UC: VXE380_StopSession_UserKernel_Out_Info NULL\n"); return kIOReturnError; }
    if (!state.driver) { printf("VXE380UC ERROR: m_Driver NULL.\n"); return kIOReturnNotAttached; }
    return state.driver->submitCommand(this, *input, nullptr);
}
IOReturn AppleVXE380UserClient::completeFrames(const UInt32 *input, UInt32 *output) {
    if (!input) { printf("  VXE380UC: VXE380_CompleteFrames_UserKernel_In_Info NULL\n"); return kIOReturnError; }
    if (!output) { printf("  VXE380UC: VXE380_CompleteFrames_UserKernel_Out_Info NULL\n"); return kIOReturnError; }
    if (!state.driver) { printf("VXE380UC ERROR: m_Driver NULL.\n"); return kIOReturnNotAttached; }
    return state.driver->submitCommand(this, *input, nullptr);
}

// 16H88 0xfffffff0086ed828. The input record's surface pointer is modified in place.
IOReturn AppleVXE380UserClient::encodeFrame(void *input, UInt32 *output) {
    if (!input) { printf("  VXE380UC: VXE380_EncodeFrame_UserKernel_In_Info NULL\n"); return kIOReturnError; }
    if (!output) { printf("  VXE380UC: VXE380_EncodeFrame_UserKernel_Out_Info NULL\n"); return kIOReturnError; }
    if (!state.driver) { printf("VXE380UC ERROR: m_Driver NULL.\n"); return kIOReturnNotAttached; }
    auto *record = static_cast<UInt64 *>(input);
    auto *words = static_cast<UInt32 *>(input);
    IOSurface *surface = state.driver->lookupSurface(words[0], state.task);
    record[1] = reinterpret_cast<UInt64>(surface);
    if (!surface) { printf("VXE380UC ERROR: in->inputSurfaceBuffer NULL.\n"); return kIOReturnError; }
    return state.driver->submitCommand(this, words[4], input);
}

// 16H88 0xfffffff0086edb48 returns Error, including its missing-driver path.
IOReturn AppleVXE380UserClient::resetBetweenPasses(const UInt32 *input, UInt32 *output) {
    if (!input) { printf("  VXE380UC: VXE380_ResetBetweenPasses_UserKernel_In_Info NULL\n"); return kIOReturnError; }
    if (!output) { printf("  VXE380UC: VXE380_ResetBetweenPasses_UserKernel_Out_Info NULL\n"); return kIOReturnError; }
    if (!state.driver) { printf("VXE380UC ERROR: m_Driver NULL.\n"); return kIOReturnError; }
    return state.driver->submitCommand(this, *input, nullptr);
}

// 16H88 0xfffffff0086ed400. Offsets refer to the original 1288-byte wire record.
IOReturn AppleVXE380UserClient::setSessionSettings(void *record, UInt32 *output) {
    if (!record) { printf("  VXE380UC: VXE380_SessionSettings_UserKernel_In_Info NULL\n"); return kIOReturnError; }
    if (!output) { printf("  VXE380UC: VXE380_SessionSettings_UserKernel_Out_Info NULL\n"); return kIOReturnError; }
    if (!state.driver) { printf("VXE380UC ERROR: m_Driver NULL.\n"); return kIOReturnError; }
    auto *input = static_cast<UInt32 *>(record);
    auto *bytes = static_cast<UInt8 *>(record);
    UInt32 width = reinterpret_cast<UInt16 *>(record)[276];
    UInt32 height = reinterpret_cast<UInt16 *>(record)[277];
    if (width <= 127) {
        printf("VXE380UC ERROR: VideoParams->ui16Width = %d.\n", width);
        return kIOReturnError;
    }
    if (height <= 63) {
        printf("VXE380UC ERROR: VideoParams->ui16FrameHeight = %d.\n", height);
        return kIOReturnError;
    }
    if (state.deviceType == 246) {
        if (width >= 0xff1) {
            printf("VXE380UC ERROR: VideoParams->ui16Width = %d.\n", width);
            return kIOReturnError;
        }
        if (height >= 0xff1) {
            printf("VXE380UC ERROR: VideoParams->ui16FrameHeight = %d.\n", height);
            return kIOReturnError;
        }
        if ((((height >> 4) * (width >> 4)) >> 7) >= 0xff) {
            printf("VXE380UC ERROR: nmb %d > H264VIDEOENCODER_MAX_NUMER_OF_TOTAL_MACROBLOCKS_H6 %d.\n",
                   (height >> 4) * (width >> 4), 32640);
            return kIOReturnError;
        }
    } else if (state.deviceType == 245) {
        if (width >= 0x801) {
            printf("VXE380UC ERROR: VideoParams->ui16Width = %d.\n", width);
            return kIOReturnError;
        }
        if (height >= 0x7f1) {
            printf("VXE380UC ERROR: VideoParams->ui16FrameHeight = %d.\n", height);
            return kIOReturnError;
        }
        if ((((height >> 4) * (width >> 4)) >> 7) >= 0x7f) {
            printf("VXE380UC ERROR: nmb %d > H264VIDEOENCODER_MAX_NUMER_OF_TOTAL_MACROBLOCKS_H4_H5 %d.\n",
                   (height >> 4) * (width >> 4), 16256);
            return kIOReturnError;
        }
    } else if (state.deviceType == 244) {
        if (width >= 0x7f1) {
            printf("VXE380UC ERROR: VideoParams->ui16Width = %d.\n", width);
            return kIOReturnError;
        }
        if (height >= 0x7f1) {
            printf("VXE380UC ERROR: VideoParams->ui16FrameHeight = %d.\n", height);
            return kIOReturnError;
        }
    } else {
        printf("VXE380UC ERROR: m_DeviceType (%x) not recognized. cannot SetSessionSettings\n", state.deviceType);
        return kIOReturnError;
    }
    if (bytes[544] >= 9 || !bytes[544]) {
        printf("VXE380UC ERROR: VideoParams->ui8SlicesPerField  = %d.\n", bytes[544]);
        return kIOReturnError;
    }
    if (input[1] && !state.frameQueue)
        state.frameQueue = state.driver->lookupSurface(input[1], state.task);
    if (!state.frameQueue) {
        printf("VXE380UC ERROR: FrameQueueBuffer NULL.\n");
        return kIOReturnError;
    }
    if (input[82] && !state.complexityMap) {
        state.complexityMap = state.driver->lookupSurface(input[82], state.task);
        if (!state.complexityMap) {
            printf("VXE380UC ERROR: mbComplexityMapBuffer NULL.\n");
            return kIOReturnError;
        }
    }
    for (UInt32 index = 0; index < 6; ++index) {
        if (input[84 + index] && !state.codedOutput[index]) {
            state.codedOutput[index] = state.driver->lookupSurface(input[84 + index], state.task);
            if (!state.codedOutput[index]) {
                printf("VXE380UC ERROR: codedOutputBuffer[%d] NULL.\n", index);
                return kIOReturnError;
            }
        }
    }
    for (UInt32 index = 0; index < 16; ++index) {
        for (UInt32 field = 0; field < 2; ++field) {
            UInt32 id = input[100 + 2 * index + field];
            if (id && !state.decodedPictures[index][field]) {
                state.decodedPictures[index][field] = state.driver->lookupSurface(id, state.task);
                if (!state.decodedPictures[index][field]) {
                    printf("VXE380UC ERROR: userDPBBuffer[%d][%d] NULL.\n", index, field);
                    return kIOReturnError;
                }
            }
        }
    }
    if (input[92] && !state.intraWasInter) {
        state.intraWasInter = state.driver->lookupSurface(input[92], state.task);
        if (!state.intraWasInter) {
            printf("VXE380UC ERROR: IntraWasInterSurfaceBuffer NULL.\n");
            return kIOReturnError;
        }
    }
    return state.driver->submitCommand(this, input[0], record);
}

// 16H88 0xfffffff0086ed8f0; preinit overwrites nonzero-ID surface slots.
IOReturn AppleVXE380UserClient::preinitialize(void *record, UInt32 *output) {
    if (!record) { printf("  VXE380UC: VXE380_PreInit_UserKernel_In_Info NULL\n"); return kIOReturnError; }
    if (!output) { printf("  VXE380UC: VXE380_PreInit_UserKernel_Out_Info NULL\n"); return kIOReturnError; }
    if (!state.driver) { printf("VXE380UC ERROR: m_Driver NULL.\n"); return kIOReturnError; }
    auto *input = static_cast<UInt32 *>(record);
    auto *bytes = static_cast<UInt8 *>(record);
    UInt32 width = reinterpret_cast<UInt16 *>(record)[10];
    UInt32 height = reinterpret_cast<UInt16 *>(record)[11];
    if (width <= 127) {
        printf("VXE380UC ERROR: VideoParams->ui16Width = %d.\n", width);
        return kIOReturnError;
    }
    if (height <= 63) {
        printf("VXE380UC ERROR: VideoParams->ui16FrameHeight = %d.\n", height);
        return kIOReturnError;
    }
    switch (state.deviceType) {
    case 246:
        if (width >= 0xff1) {
            printf("VXE380UC ERROR: VideoParams->ui16Width = %d.\n", width);
            return kIOReturnError;
        }
        if (height >= 0xff1) {
            printf("VXE380UC ERROR: VideoParams->ui16FrameHeight = %d.\n", height);
            return kIOReturnError;
        }
        if ((((height >> 4) * (width >> 4)) >> 7) >= 0xff) {
            printf("VXE380UC ERROR: nmb %d > H264VIDEOENCODER_MAX_NUMER_OF_TOTAL_MACROBLOCKS_H6 %d.\n",
                   (height >> 4) * (width >> 4), 32640);
            return kIOReturnError;
        }
        break;
    case 245:
        if (width >= 0x801) {
            printf("VXE380UC ERROR: VideoParams->ui16Width = %d.\n", width);
            return kIOReturnError;
        }
        if (height >= 0x7f1) {
            printf("VXE380UC ERROR: VideoParams->ui16FrameHeight = %d.\n", height);
            return kIOReturnError;
        }
        if ((((height >> 4) * (width >> 4)) >> 7) >= 0x7f) {
            printf("VXE380UC ERROR: nmb %d > H264VIDEOENCODER_MAX_NUMER_OF_TOTAL_MACROBLOCKS_H4_H5 %d.\n",
                   (height >> 4) * (width >> 4), 16256);
            return kIOReturnError;
        }
        break;
    case 244:
        if (width >= 0x7f1) {
            printf("VXE380UC ERROR: VideoParams->ui16Width = %d.\n", width);
            return kIOReturnError;
        }
        if (height >= 0x7f1) {
            printf("VXE380UC ERROR: VideoParams->ui16FrameHeight = %d.\n", height);
            return kIOReturnError;
        }
        break;
    default:
        printf("VXE380UC ERROR: m_DeviceType (%x) not recognized. cannot SetSessionSettings\n", state.deviceType);
        return kIOReturnError;
    }
    if (bytes[12] >= 9 || !bytes[12]) {
        printf("VXE380UC ERROR: VideoParams->ui8SlicesPerField  = %d.\n", bytes[12]);
        return kIOReturnError;
    }
    for (UInt32 index = 0; index < 6; ++index) {
        if (input[204 + index]) {
            state.codedOutput[index] = state.driver->lookupSurface(input[204 + index], state.task);
            if (!state.codedOutput[index]) {
                printf("VXE380UC ERROR: codedOutputBuffer[%d] NULL.\n", index);
                return kIOReturnError;
            }
        }
    }
    for (UInt32 index = 0; index < 16; ++index) {
        for (UInt32 field = 0; field < 2; ++field) {
            UInt32 id = input[220 + index * 2 + field];
            if (id) {
                state.decodedPictures[index][field] = state.driver->lookupSurface(id, state.task);
                if (!state.decodedPictures[index][field]) {
                    printf("VXE380UC ERROR: userDPBBuffer[%d][%d] NULL.\n", index, field);
                    return kIOReturnError;
                }
            }
        }
    }
    return state.driver->submitCommand(this, input[0], record);
}
