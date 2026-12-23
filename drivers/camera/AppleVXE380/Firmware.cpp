/* AppleVXE380 445.6.0 MTX firmware interface restored from N51 16H88.
 * FirmwareData.inc contains original MTX instruction/data words, not ARM code.
 */
#include "Firmware.h"
#include <IOKit/IOLib.h>
#include <kern/clock.h>
#include <libkern/libkern.h>
#include <mach/mach_time.h>
#include <sys/kdebug_kernel.h>

namespace {
#include "FirmwareData.inc"

constexpr const char *mtxSource =
    "/BuildRoot/Library/Caches/com.apple.xbs/Sources/AppleVXE380/AppleVXE380-445.6/"
    "topazhp_v2/firmware/topaz_hp/fwlib/libraries/common/code/MTX_FwIF.c";

// 16H88 86ef7ec, 86ef7fc, 86ef810, 86ef824, 86ef838, 86ef84c.
bool pollEqual(UInt64, UInt64 value, UInt64 expected, UInt64 mask) {
    return ((UInt32(value) ^ UInt32(expected)) & UInt32(mask)) == 0;
}
bool pollLess(UInt64, UInt64 value, UInt64 expected, UInt64 mask) {
    return (UInt32(value) & UInt32(mask)) < (UInt32(expected) & UInt32(mask));
}
bool pollLessEqual(UInt64, UInt64 value, UInt64 expected, UInt64 mask) {
    return (UInt32(value) & UInt32(mask)) <= (UInt32(expected) & UInt32(mask));
}
bool pollGreater(UInt64, UInt64 value, UInt64 expected, UInt64 mask) {
    return (UInt32(value) & UInt32(mask)) > (UInt32(expected) & UInt32(mask));
}
bool pollGreaterEqual(UInt64, UInt64 value, UInt64 expected, UInt64 mask) {
    return (UInt32(value) & UInt32(mask)) >= (UInt32(expected) & UInt32(mask));
}
bool pollNotEqual(UInt64, UInt64 value, UInt64 expected, UInt64 mask) {
    return ((UInt32(value) ^ UInt32(expected)) & UInt32(mask)) != 0;
}
using PollComparator = bool (*)(UInt64, UInt64, UInt64, UInt64);
const PollComparator pollComparators[] = {
    pollEqual, pollLess, pollLessEqual, pollGreater, pollGreaterEqual, pollNotEqual
};

UInt64 firmwareNanoseconds() {
    UInt64 value;
    absolutetime_to_nanoseconds(mach_absolute_time(), &value);
    return value;
}
}

// 16H88 0xfffffff0086ef6c4
IOReturn AppleVXE380Driver::pollRegister(UInt32 bank, UInt32 offset, SInt32 check,
                                        UInt64 expected, UInt64 mask, UInt32 count,
                                        UInt64 delay, UInt8 useDelay) {
    UInt32 index = UInt32(check) + 0x10000;
    if (index >= 6) {
        printf("VXE380D ERROR: ui32CheckFuncIdExt not recognized\n");
        return kIOReturnError;
    }
    if (count) {
        PollComparator compare = pollComparators[index];
        UInt64 registerOffset = UInt64(bank) + offset;
        UInt32 value;
        do {
            value = *reinterpret_cast<volatile UInt32 *>(
                reinterpret_cast<volatile UInt8 *>(state.registers) + registerOffset);
            if (compare(0, value, expected, mask)) return 0;
            if (useDelay == 1) IODelay(UInt32(delay)); else IOSleep(UInt32(delay));
        } while (--count);
        printf("TAL_Poll GET %x + %x -> %x (ui32PollCount %d)\n", bank, offset, value, 0);
    }
    printf("VXE380D ERROR: ui32PollCount == 0\n");
    return kIOReturnError;
}

// 16H88 0xfffffff0086f20bc
bool AppleVXE380Driver::compareFirmwareSync(void *client, UInt32 required, UInt32 writeback) {
    if (client) {
        if (UInt16(required >> 8) == UInt16(writeback >> 8)) return true;
        printf("TOPAZ WARNING: ui32ReqdSync 0x%08x - writeBackValue 0x%08x (req 0x%08x - read 0x%08x) (0x%08x - 0x%08x) (0x%08x - 0x%08x)\n",
               required, writeback, UInt32(UInt16(required >> 8)), UInt32(UInt16(writeback >> 8)),
               required >> 24, writeback >> 24, required & 0xff, writeback & 0xff);
    } else printf("VXE380D ERROR: CurrentClient == NULL\n");
    return false;
}

// 16H88 0xfffffff0086f2130
void AppleVXE380Driver::acquireMTXBus(void *context) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    UInt32 value = 0;
    if (fw.busAcquired) printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 58);
    value = 6;
    writeRegister(fw.targetBank, 0x44, 6);
    do { readRegister(fw.targetBank, 0x44, &value); } while (value & 0x18);
    value = 7;
    writeRegister(fw.targetBank, 0x44, 7);
    readRegister(fw.mtxBank, 0x108, &fw.savedRAMControl);
    fw.busAcquired = 1;
}

// 16H88 0xfffffff0086f21f4
void AppleVXE380Driver::releaseMTXBus(void *context) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    UInt32 value = 0;
    if (!fw.busAcquired) printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 108);
    writeRegister(fw.mtxBank, 0x108, fw.savedRAMControl);
    readRegister(fw.targetBank, 0x44, &value);
    value = 4;
    writeRegister(fw.targetBank, 0x44, 4);
    readRegister(fw.targetBank, 0x44, &value);
    fw.busAcquired = 0;
}

// 16H88 0xfffffff0086f22a0
UInt32 AppleVXE380Driver::readMTXRegister(void *context, UInt32 reg) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    UInt32 value = 0;
    acquireMTXBus(context);
    writeRegister(fw.mtxBank, 0xfc, (reg & 0x7ffeffff) | 0x10000);
    pollRegister(fw.mtxBank, 0xfc, -65536, 0x80000000, 0x80000000, 1000, 500, 1);
    readRegister(fw.mtxBank, 0xf8, &value);
    releaseMTXBus(context);
    return value;
}

// 16H88 0xfffffff0086f2344
void AppleVXE380Driver::writeMTXRegister(void *context, UInt32 reg, UInt32 value) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    acquireMTXBus(context);
    writeRegister(fw.mtxBank, 0xf8, value);
    writeRegister(fw.mtxBank, 0xfc, reg & 0x7fffffff);
    pollRegister(fw.mtxBank, 0xfc, -65536, 0x80000000, 0x80000000, 1000, 500, 1);
    releaseMTXBus(context);
}

// 16H88 0xfffffff0086f23dc
UInt32 AppleVXE380Driver::selectFirmwareBuild(void *context, UInt32 build, UInt32 select) {
    if (!context) { printf("VXE ERROR: psFwCtxt == NULL\n"); return 9; }
    if (!select) return 0;
    if (build != 15) { printf("VXE ERROR: FW selected not recognized.\n"); return 9; }
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    switch (state.deviceInfo->getDeviceType(state.powered, state.clocked)) {
    case 244:
        fw.textWords = firmware244TextWords;
        fw.dataWords = firmware244DataWords;
        fw.text = firmware244Text;
        fw.data = firmware244Data;
        fw.dataOrigin = firmware244DataOrigin;
        if (firmware244TextBytes != fw.textWords * 4) {
            printf("VXE ERROR: ui32MTXTOPAZFWTextSize incorrect.\n"); return 9;
        }
        if (firmware244DataBytes != fw.dataWords * 4) {
            printf("VXE ERROR: ui32MTXTOPAZFWDataSize incorrect.\n"); return 9;
        }
        return 0;
    case 245:
        fw.textWords = firmware245TextWords;
        fw.dataWords = firmware245DataWords;
        fw.text = firmware245Text;
        fw.data = firmware245Data;
        fw.dataOrigin = firmware245DataOrigin;
        return 0;
    case 246:
        fw.textWords = firmware246TextWords;
        fw.dataWords = firmware246DataWords;
        fw.text = firmware246Text;
        fw.data = firmware246Data;
        fw.dataOrigin = firmware246DataOrigin;
        return 0;
    default:
        printf("VXE ERROR: getDeviceType not recognized. cannot load the FW. FAIL.\n");
        return 9;
    }
}

// 16H88 0xfffffff0086f2584
void AppleVXE380Driver::uploadFirmwareRegisters(void *context, UInt32 memoryID, UInt32 destination,
                                               UInt32 words, const UInt32 *source) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    acquireMTXBus(context);
    pollRegister(fw.mtxBank, 0x10c, -65536, 1, 1, 1000, 500, 1);
    UInt32 previousBank = 0xffffffff;
    UInt64 position = 0;
    for (UInt64 index = 0; index < words; ++index, position += 4) {
        UInt32 address = destination + UInt32(position);
        UInt32 bank = address / fw.bankSize + memoryID;
        if (bank != previousBank) {
            writeRegister(fw.mtxBank, 0x108, (address & 0xffffc) | (UInt32(UInt8(bank)) << 20) | 2);
            previousBank = bank;
        }
        if (UInt32(position) > 0x6000) break;
        writeRegister(fw.mtxBank, 0x104, source[index]);
        pollRegister(fw.mtxBank, 0x10c, -65536, 1, 1, 1000, 500, 1);
    }
    releaseMTXBus(context);
}

// 16H88 0xfffffff0086f26bc
void AppleVXE380Driver::transferFirmwareDMA(void *context, UInt32 channel, UInt32 sourceGart,
                                           UInt32 sourceOffset, UInt32 destination,
                                           UInt16 words, UInt32 direction) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    UInt32 control, status;
    if (words & 7) printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 482);
    if (channel) printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 485);
    UInt32 base = 32 * channel;
    readRegister(0x400, base | 4, &control);
    if (control & 0x50000) printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 490);
    writeRegister(0x400, base | 0xc, 0);
    readRegister(0x400, base | 0xc, &status);
    if (status) printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 500);
    writeRegister(fw.mtxBank, 0x344, destination);
    writeRegister(fw.mtxBank, 0x340, words | (UInt32(direction != 0) << 17) | 0x4010000);
    writeRegister(0x400, base | 0x18, 16);
    writeRegister(0x400, base, sourceGart + sourceOffset);
    control = words | ((direction & 1) << 26) | 0x20000000;
    writeRegister(0x400, base | 4, control);
    writeRegister(0x400, base | 8, 0x2000000);
    writeRegister(0x400, base | 0x14, 2896);
    writeRegister(0x400, base | 4, control | 0x10000);
    pollRegister(0x400, base | 0xc, -65536, 0x20000, 0x20000, 1000, 500, 1);
    writeRegister(0x400, base | 0xc, 0);
}

// 16H88 0xfffffff0086f2904
void AppleVXE380Driver::setFirmwareTarget(void *context) {
    if (context) writeRegister(static_cast<VXE380FirmwareContext *>(context)->targetBank, 0x50, 0);
    else printf("VXE380 ERROR: mtx_setTarget called with NULL FW\n");
}

// 16H88 0xfffffff0086f2934
void AppleVXE380Driver::uploadFirmwareDMA(void *context) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    UInt32 dataWords = fw.dataSizeWords;
    UInt32 textBytes = fw.textWords * 4;
    VXE380MemoryInfo text;
    if (createMemoryInfo(&text, textBytes + 32, 1, 1, "pText")) {
        printf("VXE380D ERROR: CreateAndFillMemoryInfo failed\n"); return;
    }
    if (!fw.text) { printf("VXE380D ERROR: psFwCtxt->pui32MTXTOPAZFWText NULL\n"); return; }
    memcpy(reinterpret_cast<void *>(text.virtualAddress), fw.text, textBytes);
    UInt32 alignedDataWords = ((dataWords * 4 + 31) >> 2) & 0x3ffffff8;
    if (fw.ramSize < UInt32(fw.dataDmaOffset + alignedDataWords * 4 + 0x7d780000)) {
        printf("VXE ERROR: psFwCtxt->ui32MtxRamSize (%d) >= (psFwCtxt->ui32FwDataSectionDmaOfffset (%d) + (ui32DataSize (%d) * 4) - MTX_DMA_MEMORY_BASE (%d))\n",
               fw.ramSize, fw.dataDmaOffset, alignedDataWords, UInt32(0x82880000));
        return;
    }
    transferFirmwareDMA(context, 0, text.gartOffset, 0, 0x82880000,
                        UInt16(((textBytes + 31) >> 2) & 0x3ffffff8), 0);
    transferFirmwareDMA(context, 0, fw.dataCopy.gartOffset, 0, fw.dataDmaOffset, UInt16(alignedDataWords), 0);
    if (releaseMemoryInfo(&text)) printf("VXE380D ERROR: DeleteMemoryInfo failed\n");
}

// 16H88 0xfffffff0086f2aa8
void AppleVXE380Driver::uploadFirmware(void *context) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    memcpy(reinterpret_cast<void *>(fw.dataCopy.virtualAddress), fw.data, fw.dataWords * 4);
    UInt64 saved = VXEField<UInt64>(context, 48);
    fw.dataSizeWords = fw.dataWords;
    fw.dataDmaOffset = fw.dataOrigin;
    if (fw.dataOrigin < UInt32(fw.textWords * 4 + 0x82880000))
        printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 745);
    uploadFirmwareDMA(context);
    VXEField<UInt64>(context, 48) = saved;
}

// 16H88 0xfffffff0086f2b3c
UInt32 AppleVXE380Driver::loadFirmware(void *context, UInt32 method) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    if (fw.initialized != 1) {
        printf("VXE380: psFwCtxt->bInitialized != IMG_TRUE in MTX_Load\n"); return 0;
    }
    fw.loadMethod = method;
    setFirmwareTarget(context);
    writeRegister(fw.mtxBank, 0x200, 1);
    // Donor 86ef6bc and 86ef6b8 trace hooks return without accessing state.
    switch (method) {
    case 0: return 0;
    case 1:
        printf("MTX ERROR: MTX_LOADMETHOD_BACKDOOR selecgted and not supported\n"); return 9;
    case 2:
        printf("\n################################################\n");
        printf("### FW LOAD METHOD = MTX_LOADMETHOD_REGIF    ###\n");
        printf("################################################\n\n");
        uploadFirmwareRegisters(context, 16, 0, fw.textWords, fw.text);
        uploadFirmwareRegisters(context, 24, fw.dataOrigin + 0x7d780000, fw.dataWords, fw.data);
        break;
    case 3: uploadFirmware(context); break;
    default: printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 850); break;
    }
    for (UInt32 reg = 81; reg != 129; reg += 16) writeMTXRegister(context, reg, 0);
    for (UInt32 reg = 82; reg != 130; reg += 16) writeMTXRegister(context, reg, 0);
    writeMTXRegister(context, 5, 0x80900000);
    if (readMTXRegister(context, 5) != 0x80900000)
        printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 883);
    return 0;
}

// 16H88 0xfffffff0086f2e78
UInt32 AppleVXE380Driver::initializeFirmware(void *context, UInt32 build) {
    if (!context) { printf("VXE ERROR: psFwCtxt == NULL\n"); return 9; }
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    if (fw.initialized) { printf("VXE ERROR: psFwCtxt->bInitialized != IMG_FALSE\n"); return 9; }
    fw.targetBank = 0;
    fw.mtxBank = 0x800;
    fw.pipeBanks[0] = 0x1000;
    fw.pipeBanks[1] = 0x2000;
    fw.pipeBanks[2] = 0x3000;
    readRegister(0, 0x44, &fw.hardwareConfig);
    UInt32 config = fw.hardwareConfig;
    UInt32 bankSize = 4U << ((config >> 16) & 15);
    fw.ramSize = (4U << ((config >> 24) & 15)) + bankSize * (((config >> 8) & 15) - 1);
    fw.bankSize = bankSize;
    fw.busAcquired = 0;
    fw.savedRAMControl = 0;
    if (selectFirmwareBuild(context, build, 1)) {
        printf("VXE ERROR: mtx_selectFirmwareBuild failed.\n"); return 9;
    }
    UInt32 required = fw.dataOrigin + fw.dataWords * 4 + 0x7d780000;
    if (fw.ramSize < required) {
        printf("VXE ERROR: psFwCtxt->ui32MtxRamSize (%d) > ui32Size (%d)\n", fw.ramSize, required);
        return 9;
    }
    fw.dataSizeWords = 0x82880000 - (fw.dataOrigin & 0xffffffe0) + fw.ramSize;
    fw.dataDmaOffset = fw.dataOrigin & 0xffffffe0;
    if (fw.dataSizeWords & 3) printf("IMG_ASSERT - f: %s l: %d\n", mtxSource, 1023);
    fw.dataSizeWords >>= 2;
    if (createMemoryInfo(&fw.writeback, 16, 1, 1, "psWriteBackMem")) {
        printf("VXE380D ERROR: CreateAndFillMemoryInfo psWriteBackMem failed\n"); return 9;
    }
    if (createMemoryInfo(&fw.registerCopy, 136, 1, 1, "psMTXRegCopy")) {
        printf("VXE380D ERROR: CreateAndFillMemoryInfo psMTXRegCopy failed\n"); return 9;
    }
    if (createMemoryInfo(&fw.dataCopy, fw.dataSizeWords * 4, 1, 1, "psMTXDataCopy")) {
        printf("VXE380D ERROR: CreateAndFillMemoryInfo psMTXDataCopy failed\n"); return 9;
    }
    fw.initialized = 1;
    return 0;
}

// 16H88 0xfffffff0086f305c
void AppleVXE380Driver::startFirmware(void *context) {
    auto &fw = *static_cast<VXE380FirmwareContext *>(context);
    if (fw.initialized != 1) {
        printf("VXE380: psFwCtxt->bInitialized != IMG_TRUE in MTX_Start\n"); return;
    }
    setFirmwareTarget(context);
    writeRegister(fw.mtxBank, 0, 1);
}

// 16H88 0xfffffff0086f30cc
void AppleVXE380Driver::kickFirmware(void *context, UInt32 kickCount, UInt32 track) {
    if (!context) { printf("VXE ERROR: psFwCtxt == NULL\n"); return; }
    if (VXEField<UInt16>(this, 320) != 1) {
        printf("VXE ERROR: psFwCtxt->bInitialized != IMG_TRUE in MTX_Kick\n"); return;
    }
    if (kickCount != 1) { printf("VXE ERROR: ui32KickCount != 1 (%d)\n", kickCount); return; }
    UInt64 timestamp = 0;
    if (track) {
        auto *frame = VXEField<UInt32 *>(this, 560 + 8 * (VXEField<UInt32>(this, 620) & 1));
        void *client = VXEField<void *>(this, 576 + 8 * (VXEField<UInt32>(this, 620) & 1));
        if (VXEField<UInt32>(this, 620) != VXEField<UInt32>(this, 616)) {
            printf("VXE ERROR: MTX_Kick with TakeOff (%d) != Landed (%d)\n",
                   VXEField<UInt32>(this, 620), VXEField<UInt32>(this, 616)); return;
        }
        if (!VXEField<UInt32>(this, 624)) {
            printf("VXE ERROR: MTX_Kick with BoardedPassengers == 0\n"); return;
        }
        if (!client) { printf("VXE ERROR: MTX_Kick with CurrentUserClientInfo == NULL\n"); return; }
        state.timer->setTimeoutMS(VXEField<UInt32>(client, 8844) == 6 ? 100 : 200);
        SInt32 index = VXEField<SInt32>(this, 18664);
        auto *history = reinterpret_cast<UInt8 *>(this) + 4328 + SInt64(index % 256) * 56;
        VXEField<void *>(history, 16) = VXEField<void *>(this, 576 + 8 * (VXEField<UInt32>(this, 620) & 1));
        void *queuedClient = VXEField<void *>(this, 576 + 8 * (VXEField<UInt32>(this, 620) & 1));
        VXEField<void *>(history, 0) = queuedClient ? VXEField<void *>(queuedClient, 0) : nullptr;
        VXEField<UInt32>(history, 8) = 0;
        VXEField<UInt32>(history, 24) = VXEField<UInt32>(this, 592 + 4 * (VXEField<UInt32>(this, 620) & 1));
        VXEField<UInt32>(history, 28) = VXEField<UInt32>(this, 600 + 4 * (VXEField<UInt32>(this, 620) & 1));
        VXEField<UInt32>(history, 32) = VXEField<UInt32>(this, 608 + 4 * (VXEField<UInt32>(this, 620) & 1));
        bool haveFrame = frame && frame != reinterpret_cast<UInt32 *>(0xbaaaaaadULL);
        VXEField<UInt32>(history, 36) = haveFrame ? frame[6] : 0xffffffff;
        VXEField<UInt32>(history, 40) = haveFrame ? frame[8] : 0;
        UInt32 active = 0;
        for (void *entry = reinterpret_cast<void *>(state.clients); entry; entry = VXEField<void *>(entry, 11104))
            active += VXEField<UInt8>(entry, 11056);
        index = VXEField<SInt32>(this, 18664);
        history = reinterpret_cast<UInt8 *>(this) + 4328 + SInt64(index % 256) * 56;
        VXEField<UInt32>(history, 44) = active;
        VXEField<UInt32>(history, 48) = haveFrame ? frame[873] : 9;
        VXEField<UInt32>(this, 18664) = UInt32(index) + 1;
        if (state.debugFlags & 0x8000)
            printf("VXE380 KICK: TakeOff %d Landed %d FlightPlanIMG %x INT = %d\n",
                   VXEField<UInt32>(this, 620), VXEField<UInt32>(this, 616),
                   VXEField<UInt32>(this, 592 + 4 * (VXEField<UInt32>(this, 616) & 1)), 1);
        kernel_debug(834666496, haveFrame ? frame[6] : 0xffffffff,
                     VXEField<UInt32>(this, 592 + 4 * (VXEField<UInt32>(this, 620) & 1)),
                     VXEField<UInt32>(this, 620), VXEField<UInt32>(this, 616), 0);
        ++VXEField<UInt32>(this, 620);
        if (state.debugFlags & 0x100000) {
            UInt32 pipe0, pipe1, pipe2;
            readRegister(0x1000, 0x200, &pipe0);
            readRegister(0x2000, 0x200, &pipe1);
            readRegister(0x3000, 0x200, &pipe2);
            printf("VXE: Kick TOPAZHP_CR_IPE_CONTROL 0 - %08x 1 - %08x 2 - %08x \n", pipe0, pipe1, pipe2);
            readRegister(state.firmwareOffsets[0], 0x94, &pipe0);
            printf("VXE: TOPAZHP_TOP_CR_TOPAZHP_LIMITED_THROUGHPUT %08x\n", pipe0);
        }
        timestamp = firmwareNanoseconds();
    }
    VXEField<UInt64>(this, 4296) = timestamp;
    writeRegister(VXEField<UInt32>(this, 356), 0x50, 0);
    writeRegister(VXEField<UInt32>(this, 340), 0x80, 1);
}

// 16H88 0xfffffff0086f3488
void AppleVXE380Driver::dumpFirmwareWriteback(void *context) {
    if (!context) { printf("MTX ERROR: psFwCtxt == NULL\n"); return; }
    auto *words = reinterpret_cast<UInt32 *>(static_cast<VXE380FirmwareContext *>(context)->writeback.virtualAddress);
    if (!words) { printf("MTX ERROR: w == NULL\n"); return; }
    printf("VXE380: MTX_WRITEBACK_CMDWORD     0x%08x (%d)\n", words[0], words[0]);
    printf("VXE380: MTX_WRITEBACK_VALUE       0x%08x (%d)\n", words[1], words[1]);
    printf("VXE380: MTX_WRITEBACK_FLAGSWORD_0 0x%08x (%d)\n", words[2], words[2]);
    printf("VXE380: MTX_WRITEBACK_BITSWRITTEN 0x%08x (%d)\n", words[3], words[3]);
}

// 16H88 0xfffffff0086f351c
void AppleVXE380Driver::printFirmwareEndPC(void *context) {
    if (!context) { printf("MTX ERROR: psFwCtxt == NULL\n"); return; }
    if (state.powered != 1) {
        printf("VXE380D ERROR: MTX_DEBUG_PrintEndPCValue with driver not powered\n"); return;
    }
    if (state.clocked != 1) {
        printf("VXE380D ERROR: MTX_DEBUG_PrintEndPCValue with driver not ClockedOn\n"); return;
    }
    printf("VXE380: PC_END_ADDRESS = 0x%08X\n", readMTXRegister(context, 5));
}
