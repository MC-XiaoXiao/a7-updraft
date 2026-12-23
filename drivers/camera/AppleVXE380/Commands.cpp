#include "CommandInternal.h"
#include <libkern/libkern.h>
#include <sys/kdebug_kernel.h>

static UInt32 device(AppleVXE380Driver *driver) {
    return VXEField<VXE380DeviceInfo *>(driver, 256)->getDeviceType(VXEField<UInt8>(driver, 201), VXEField<UInt8>(driver, 202));
}

// 16H88 0xfffffff0086f3960
void VXE380LowCommand(AppleVXE380Driver *driver, void *context, UInt32 command, UInt32 *sync, const VXE380MemoryInfo *memory) {
    if (!context) { printf("TOPAZ ERROR: psEncCtxt == NULL\n"); return; }
    UInt32 bank = VXEField<UInt32>(driver, 648);
    driver->pollRegister(bank, 0x64, -65532, 4, 255, 500, 1, 0);
    UInt32 identifier = command <= 14 ? UInt8(command) : 0;
    driver->writeRegister(bank, 0x60, UInt8(identifier) | (UInt32(UInt8(VXEField<UInt32>(driver, 2724))) << 24)
        | (UInt32(UInt8(VXEField<UInt32>(driver, 2716))) << 16) | (UInt32(VXEField<UInt8>(driver, 2712)) << 8));
    driver->writeRegister(bank, 0x60, memory ? memory->gartOffset : 0);
    driver->writeRegister(bank, 0x60, VXEField<UInt32>(driver, 400));
    UInt32 word = (VXEField<UInt32>(driver, 2724) << 24) | (UInt32(UInt16(VXEField<UInt32>(driver, 2716))) << 8);
    driver->writeRegister(bank, 0x60, word);
    if (sync) *sync = word;
    VXEField<UInt32>(driver, 2728) = word;
    VXEField<UInt32>(driver, 608 + 4 * (VXEField<UInt32>(driver, 620) & 1)) = word;
    ++VXEField<UInt32>(driver, 2716);
    if (device(driver) != 244) {
        UInt32 next = VXEField<UInt32>(driver, 2716) & 0xfff;
        VXEField<UInt32>(driver, 2716) = next ? next : 1445;
    }
    ++VXEField<UInt32>(driver, 4280);
    VXEField<UInt32>(driver, 592 + 4 * (VXEField<UInt32>(driver, 620) & 1)) = command;
    driver->kickFirmware(context, 1, identifier != 2);
}

// 16H88 0xfffffff0086f3ce4
static UInt32 addHighCommand(AppleVXE380Driver *driver, void *fifo, UInt8 sequence, UInt32 command,
                             UInt32 size, const void *data, VXE380MemoryInfo **memory) {
    UInt8 current = VXEField<UInt8>(fifo, 8434);
    if (((current + 1) & 15) == VXEField<UInt8>(fifo, 8435))
        printf("TOPAZ ERROR: HighCmdFifo_IsFull is true... BAAAAAAAAAAAAAAD\n");
    else if (size < 257) {
        UInt8 *entry = reinterpret_cast<UInt8 *>(driver) + 1944 + 48 * current;
        VXEField<UInt8>(entry, 0) = sequence;
        VXEField<UInt32>(entry, 4) = command;
        void *destination = VXEField<void *>(entry, 24);
        if (destination) {
            memcpy(destination, data, size);
            *memory = reinterpret_cast<VXE380MemoryInfo *>(reinterpret_cast<UInt8 *>(driver) + 1952 + 48 * VXEField<UInt8>(fifo, 8434));
            VXEField<UInt8>(fifo, 8434) = (VXEField<UInt8>(fifo, 8434) + 1) & 15;
            return 1;
        }
        printf("TOPAZ ERROR: aui32HighCmdFifo bad\n");
    } else printf("TOPAZ ERROR: ui32DataSize (%d) > MAX_HIGHCMD_DATASIZE (%d)\n", size, 256);
    return 0;
}

// 16H88 0xfffffff0086f3b18
void VXE380HighCommand(AppleVXE380Driver *driver, void *context, UInt32 command, UInt32 *sync, const void *data, UInt32 size) {
    if (!context) { printf("TOPAZ ERROR: psEncCtxt == NULL\n"); return; }
    if (command >= 15) { printf("TOPAZ ERROR: eCmdId >= MTX_CMDID_ENDMARKER\n"); return; }
    if (!data) { printf("TOPAZ ERROR: pData == NULL\n"); return; }
    UInt32 bank = VXEField<UInt32>(driver, 648);
    driver->pollRegister(bank, 0x64, -65532, 4, 255, 500, 1, 0);
    UInt32 sequence = ++VXEField<UInt32>(driver, 2720);
    UInt32 word = (command & 0x7f) | (UInt32(UInt8(sequence)) << 24)
        | (((VXEField<UInt32>(driver, 2716) << 16) + 0xff0000) & 0xff0000)
        | (UInt32(VXEField<UInt8>(driver, 2712)) << 8) | 0x80;
    driver->writeRegister(bank, 0x60, word);
    VXE380MemoryInfo *memory;
    if (addHighCommand(driver, static_cast<UInt8 *>(context) + 8, VXEField<UInt8>(driver, 2720), word, size, data, &memory) != 1) {
        printf("TOPAZ ERROR: HighCmdFifo_Add failed\n"); return;
    }
    if (!memory) { printf("TOPAZ ERROR: pMemInfoDataSection == NULL\n"); return; }
    if (!memory->gartOffset) { printf("TOPAZ ERROR: pMemInfoDataSection->pGartAddress == NULL\n"); return; }
    driver->writeRegister(bank, 0x60, memory->gartOffset);
    driver->writeRegister(bank, 0x60, VXEField<UInt32>(driver, 400));
    word = VXEField<UInt32>(driver, 2720) << 24;
    driver->writeRegister(bank, 0x60, word);
    if (sync) *sync = word;
    VXEField<UInt32>(driver, 2728) = word;
    ++VXEField<UInt32>(driver, 4280);
    VXEField<UInt32>(driver, 592 + 4 * (VXEField<UInt32>(driver, 620) & 1)) = command;
    driver->kickFirmware(context, 1, 0);
}

// 16H88 0xfffffff0086f3dc0
static IOReturn enableManualClockGating(AppleVXE380Driver *driver, UInt32 bank) {
    UInt32 value;
    driver->readRegister(bank, 0x28, &value);
    return driver->writeRegister(bank, 0x28, value | 0x4000);
}

// 16H88 0xfffffff0086f3e10
IOReturn VXE380SetupFirmware(AppleVXE380Driver *driver, void *context, UInt32 method) {
    if (!context) { printf("TOPAZ ERROR: psEncCtxt == NULL\n"); return 9; }
    if (VXEField<UInt16>(driver, 320)) { printf("TOPAZ ERROR: TOPAZ_SetupFirmware -> sFwCtxt.bInitialized != IMG_FALSE\n"); return 9; }
    driver->writeRegister(VXEField<UInt32>(driver, 648), 0, 5);
    driver->writeRegister(VXEField<UInt32>(driver, 648), 0, 0);
    if (driver->initializeFirmware(reinterpret_cast<UInt8 *>(driver) + 320, VXEField<UInt32>(context, 0))) {
        printf("TOPAZ ERROR: MTX_Initialize failed\n"); return 9;
    }
    kernel_debug(834666560, 0, 0, 0, 0, 0);
    if (device(driver) != 244) {
        auto *info = VXEField<VXE380DeviceInfo *>(driver, 256);
        for (UInt64 index = 0; index < VXEField<UInt32>(info, 32); ++index) {
            driver->writeRegister(VXEField<UInt32>(driver, 344 + 4 * UInt8(index)), 0x24, 16127);
            enableManualClockGating(driver, VXEField<UInt32>(driver, 344 + 4 * index));
        }
    }
    if (driver->loadFirmware(reinterpret_cast<UInt8 *>(driver) + 320, method)) {
        printf("TOPAZ ERROR: MTX_Load failed\n"); return 9;
    }
    kernel_debug(834666564, 0, 0, 0, 0, 0);
    if (device(driver) == 244)
        for (UInt32 offset = 344; offset != 356; offset += 4)
            driver->writeRegister(VXEField<UInt32>(driver, offset), 0x24, 16127);
    driver->writeRegister(VXEField<UInt32>(driver, 648), 0x78, 1);
    driver->startFirmware(reinterpret_cast<UInt8 *>(driver) + 320);
    driver->kickFirmware(context, 1, 0);
    if (device(driver) == 244) {
        UInt32 result;
        VXE380LowCommand(driver, context, 13, &result, nullptr);
    } else VXEField<UInt8>(driver, 281) = 1;
    return 0;
}

// 16H88 0xfffffff0086f4538
static IOReturn programContextTables(AppleVXE380Driver *driver, UInt32 *table, UInt32 pictureType) {
    static const UInt32 fixedTable[12] = {175, 0xffffd84a, 163244, 16, 0xffffff14, 8693,
                                         198, 0xffffd030, 198865, 12, 0xffffff50, 1402};
    UInt32 bank = VXEField<UInt32>(driver, 648);
    if ((device(driver) & ~1U) == 244) {
        for (SInt32 index = 0; index != -52; --index) driver->writeRegister(bank, 0x120, table[index + 1725]);
    } else {
        for (UInt32 index = 0; index != 12; index += 3) {
            UInt32 value = UInt8(fixedTable[index]) | ((fixedTable[index + 1] & 0x7fff) << 8);
            driver->writeRegister(bank, 0x148, value);
            driver->writeRegister(bank, 0x154, value);
            driver->writeRegister(bank, 0x160, value);
            value = fixedTable[index + 2] & 0x3ffff;
            driver->writeRegister(bank, 0x14c, value);
            driver->writeRegister(bank, 0x158, value);
            driver->writeRegister(bank, 0x164, value);
        }
        driver->writeRegister(bank, 0x150, 1885);
        driver->writeRegister(bank, 0x15c, 1885);
        driver->writeRegister(bank, 0x168, 1885);
    }
    IOReturn result;
    UInt32 *entry = table + 1779;
    for (SInt32 count = 52; count >= 0; count -= 2, entry -= 2) {
        driver->writeRegister(bank, 0x12c, entry[pictureType == 2 ? 318 : 212]);
        driver->writeRegister(bank, 0x124, entry[pictureType == 2 ? 265 : 159]);
        driver->writeRegister(bank, 0x128, entry[0]);
        result = driver->writeRegister(bank, 0x130, entry[53]);
    }
    if (*table) {
        UInt64 index = 163;
        UInt64 count;
        do {
            driver->writeRegister(VXEField<UInt32>(driver, 4 * index), 0x344, table[2098]);
            result = driver->writeRegister(VXEField<UInt32>(driver, 4 * index), 0x184, table[2099]);
            count = index - 162;
            ++index;
        } while (count < *table);
    }
    return result;
}

// 16H88 0xfffffff0086f4778
static IOReturn setMTXContext(AppleVXE380Driver *driver, void *context, UInt32 multipass) {
    if (!context) return 6;
    if (multipass) memcpy(VXEField<void *>(context, 8488), VXEField<void *>(context, 8528), 1304);
    VXE380LowCommand(driver, context, 4, nullptr, reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(context) + 8472));
    return 0;
}

// 16H88 0xfffffff0086f43cc
IOReturn VXE380LoadContext(AppleVXE380Driver *driver, void *context, UInt32 multipass) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 9; }
    if (device(driver) == 244) {
        driver->writeRegister(VXEField<UInt32>(driver, 648), 0x108, VXEField<UInt32>(context, 8448));
        driver->writeRegister(VXEField<UInt32>(driver, 648), 0x104, VXEField<UInt32>(context, 8452));
    }
    if (device(driver) != 244) {
        void *slice = VXEField<void *>(context, 3000);
        if (!slice) { printf("VXE380D ERROR: psIdrSliceParams == NULL\n"); return 9; }
        VXEField<UInt32>(context, 8420) = VXEField<UInt32>(slice, 12);
        driver->writeRegister(VXEField<UInt32>(driver, 652), 0x154, VXEField<UInt32>(slice, 12));
        for (UInt32 offset = 656; offset != 664; offset += 4)
            driver->writeRegister(VXEField<UInt32>(driver, offset), 0x154, VXEField<UInt32>(context, 8420));
    }
    UInt32 value = (UInt32(UInt8(VXEField<UInt32>(context, 8556))) << 16)
        | (UInt32(UInt8(VXEField<UInt32>(context, 8560))) << 8)
        | UInt8(VXEField<UInt8>(context, 8560) - VXEField<UInt32>(context, 8564));
    VXEField<UInt32>(context, 8416) = value;
    driver->writeRegister(VXEField<UInt32>(driver, 652), 0x50, value);
    for (UInt32 offset = 656; offset != 664; offset += 4)
        driver->writeRegister(VXEField<UInt32>(driver, offset), 0x50, VXEField<UInt32>(context, 8416));
    programContextTables(driver, reinterpret_cast<UInt32 *>(static_cast<UInt8 *>(context) + 8), 1);
    IOReturn result = setMTXContext(driver, context, multipass);
    if (result) { printf("VXE380D ERROR: IMG_V_SetMtxContext failed\n"); return 9; }
    return result;
}

// 16H88 0xfffffff0086f47d8
IOReturn VXE380StoreContext(AppleVXE380Driver *driver, void *context) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 9; }
    if (VXEField<UInt32>(context, 0) >= 2)
        VXE380LowCommand(driver, context, 5, nullptr, reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(context) + 8472));
    return 0;
}

// 16H88 0xfffffff0086f5b68
IOReturn VXE380EndOfStream(AppleVXE380Driver *driver, void *context, UInt32 frame) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 9; }
    if (frame && VXEField<UInt8>(context, 5788) > frame) VXEField<UInt8>(context, 5788) = frame;
    UInt32 data[13];
    data[0] = 3;
    data[1] = frame;
    VXE380HighCommand(driver, context, 6, nullptr, data, 52);
    return 0;
}

// 16H88 0xfffffff0086f5bd4
IOReturn VXE380FlushStream(AppleVXE380Driver *driver, void *context, UInt32 frame) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 9; }
    UInt32 data[13];
    data[0] = 5;
    data[1] = frame;
    VXE380HighCommand(driver, context, 6, nullptr, data, 52);
    return 0;
}
