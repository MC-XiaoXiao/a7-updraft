/* AppleVXE380 445.6.0 MTX context, recovered from N51 16H88. */
#ifndef A7_VXE_FIRMWARE_H
#define A7_VXE_FIRMWARE_H
#include "RestoredTypes.h"

struct VXE380FirmwareContext {
    UInt16 initialized;
    UInt16 reserved2;
    UInt32 loadMethod;
    UInt32 hardwareConfig;
    UInt32 ramSize;
    UInt32 bankSize;
    UInt32 mtxBank;
    UInt32 pipeBanks[3];
    UInt32 targetBank;
    UInt16 busAcquired;
    UInt16 reserved42;
    UInt32 savedRAMControl;
    UInt32 dataSizeWords;
    UInt32 dataDmaOffset;
    VXE380MemoryInfo writeback;
    VXE380MemoryInfo dataCopy;
    VXE380MemoryInfo registerCopy;
    UInt32 textWords;
    UInt32 reserved180;
    const UInt32 *text;
    UInt32 dataWords;
    UInt32 reserved196;
    const UInt32 *data;
    UInt32 dataOrigin;
    UInt32 reserved212;
};
static_assert(sizeof(VXE380FirmwareContext) == 216, "Donor MTX context size");
static_assert(__builtin_offsetof(VXE380FirmwareContext, mtxBank) == 20, "Donor MTX bank");
static_assert(__builtin_offsetof(VXE380FirmwareContext, targetBank) == 36, "Donor target bank");
static_assert(__builtin_offsetof(VXE380FirmwareContext, savedRAMControl) == 44, "Donor RAM control");
static_assert(__builtin_offsetof(VXE380FirmwareContext, writeback) == 56, "Donor writeback record");
static_assert(__builtin_offsetof(VXE380FirmwareContext, dataCopy) == 96, "Donor data record");
static_assert(__builtin_offsetof(VXE380FirmwareContext, registerCopy) == 136, "Donor register record");
static_assert(__builtin_offsetof(VXE380FirmwareContext, textWords) == 176, "Donor text length");
static_assert(__builtin_offsetof(VXE380FirmwareContext, text) == 184, "Donor text pointer");
static_assert(__builtin_offsetof(VXE380FirmwareContext, dataWords) == 192, "Donor data length");
static_assert(__builtin_offsetof(VXE380FirmwareContext, data) == 200, "Donor data pointer");
static_assert(__builtin_offsetof(VXE380FirmwareContext, dataOrigin) == 208, "Donor data origin");
#endif
