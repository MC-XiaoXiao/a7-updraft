/* Interrupt and timeout paths restored from AppleVXE380 445.6.0 (16H88).
 * Private record offsets below belong to that binary, not the IOKit ABI.
 */
#include "RestoredTypes.h"
#include "InterruptInternal.h"
#include <kern/clock.h>
#include <libkern/libkern.h>
#include <sys/kdebug_kernel.h>

namespace {
constexpr uintptr_t invalidFrame = 0xbaaaaaad;
constexpr char commandNames[15][32] = {
    "MTX_CMDID_NULL", "MTX_CMDID_SHUTDOWN", "MTX_CMDID_DO_HEADER",
    "MTX_CMDID_ENCODE_PIC", "MTX_CMDID_SETVIDEO", "MTX_CMDID_GETVIDEO",
    "MTX_CMDID_PICMGMT", "MTX_CMDID_PROVIDE_BUFFER", "MTX_CMDID_ABORT",
    "MTX_CMDID_SETQUANT", "MTX_CMDID_RESET_ENCODE", "MTX_CMDID_ISSUEBUFF",
    "MTX_CMDID_SETUP", "MTX_CMDID_CHECKSTART", "MTX_CMDID_CLIENT_DIED"
};

inline void *at(void *p, UInt32 offset) {
    return static_cast<UInt8 *>(p) + offset;
}
inline UInt64 nanoseconds() {
    UInt64 result;
    absolutetime_to_nanoseconds(mach_absolute_time(), &result);
    return result;
}
inline UInt32 currentSlot(void *driver) {
    return VXEField<UInt32>(driver, 616) & 1;
}

// The donor uses signed remainder, including when the history counter wraps.
void recordHistory(void *driver, void *client, void *frame, UInt64 tag, UInt32 frameType) {
    SInt32 index = VXEField<SInt32>(driver, 18664);
    auto *entry = static_cast<UInt8 *>(driver) + 4328 + 56 * (index % 256);
    VXEField<void *>(entry, 0) = VXEField<void *>(client, 0);
    VXEField<UInt32>(entry, 8) = VXEField<UInt32>(client, 8);
    VXEField<void *>(entry, 16) = client;
    VXEField<UInt64>(entry, 24) = tag;
    VXEField<UInt32>(entry, 32) = 0;
    VXEField<UInt32>(entry, 36) = VXEField<UInt32>(frame, 24);
    VXEField<UInt32>(entry, 40) = VXEField<UInt32>(frame, 32);
    UInt32 active = 0;
    for (void *p = VXEField<void *>(driver, 288); p; p = VXEField<void *>(p, 11104))
        active += VXEField<UInt8>(p, 11056);
    VXEField<UInt32>(entry, 44) = active;
    VXEField<UInt32>(entry, 48) = frameType;
    VXEField<UInt32>(driver, 18664) = static_cast<UInt32>(index) + 1;
}

// 0xfffffff0086fe4bc: roll the DPB back to its saved pre-encode context.
void signalFrameDropped(void *dpb) {
    UInt32 count = VXEField<UInt32>(dpb, 1716);
    if (count + 1 > 1)
        memcpy(at(dpb, 40), at(dpb, 1728), 1688);
    else
        printf("H264 DPB SignalFrameHasBeenDropped ERROR (%d): m_ctx.m_num_ref_frame (%d) < 2\n",
            VXEField<UInt32>(dpb, 20), count);
}

// 0xfffffff0087092a4: rebuild ERC's reference-list snapshot after DPB rollback.
void dropERCFrame(void *erc, void *dpb, void *frame, UInt8 longTerm, UInt32 usage) {
    UInt32 count = VXEField<UInt32>(dpb, 1676);
    UInt32 shortLimit = ((usage != 0) & longTerm) ? 2 : 1;
    UInt32 shortCount = count >= shortLimit ? shortLimit : count;
    void *reference = at(dpb, 384 + 80 * VXEField<UInt32>(dpb, 1668));
    VXEField<UInt32>(erc, 640) = count;
    VXEField<UInt32>(erc, 644) = shortCount;
    VXEField<UInt32>(erc, 652) = shortCount;
    VXEField<UInt32>(erc, 648) = count > shortLimit ? count - shortCount : 0;
    UInt32 releases = VXEField<UInt32>(frame, 1088);
    if (releases) {
        UInt32 limit = releases >= 16 ? 16 : releases;
        for (UInt32 i = 0; i < limit; ++i) {
            void *p = reference;
            for (UInt32 j = 0; j < count; ++j) {
                if (VXEField<UInt32>(p, 28) == 2 && !VXEField<UInt8>(p, 52)
                        && VXEField<UInt32>(p, 24) == VXEField<UInt32>(frame, 1092 + 4 * i)) {
                    VXEField<UInt8>(p, 52) = 1;
                    break;
                }
                p = VXEField<void *>(p, 0);
            }
        }
    }
    UInt32 quality = VXEField<UInt32>(frame, 1156);
    VXEField<UInt32>(erc, 660) = quality ? quality + 50 : 100;
    UInt8 force = VXEField<UInt8>(frame, 1057);
    VXEField<UInt8>(erc, 664) = force;
    UInt32 number = VXEField<UInt32>(frame, 24);
    if (force) VXEField<UInt32>(erc, 704) = number;
    VXEField<UInt32>(erc, 668) = number;
    UInt64 timestamp = VXEField<UInt64>(frame, 896);
    VXEField<UInt64>(erc, 672) = timestamp;
    VXEField<SInt64>(erc, 680) = VXEField<SInt32>(frame, 912);
    VXEField<UInt32>(erc, 688) = 255;
    if (!number) {
        VXEField<UInt64>(erc, 696) = timestamp;
        VXEField<UInt32>(erc, 704) = 0;
    }
    bzero(erc, 512);
    VXEField<UInt64>(erc, 712) = 0;
    UInt32 longCount = 0;
    UInt32 intraCount = 0;
    for (UInt32 i = 0; i < count; ++i) {
        void *item = at(erc, i * 32);
        VXEField<UInt32>(item, 0) = VXEField<UInt32>(reference, 24);
        UInt32 type = VXEField<UInt32>(reference, 28);
        VXEField<UInt32>(item, 4) = type;
        VXEField<UInt64>(item, 8) = VXEField<UInt64>(reference, 32);
        VXEField<UInt64>(item, 16) = VXEField<UInt32>(reference, 40);
        VXEField<UInt8>(item, 24) = VXEField<UInt8>(reference, 60);
        VXEField<UInt8>(item, 25) = VXEField<UInt8>(reference, 52);
        if (type == 1) VXEField<UInt32>(erc, 712) = ++intraCount;
        else if (type == 2) VXEField<UInt32>(erc, 716) = ++longCount;
        reference = VXEField<void *>(reference, 0);
    }
    if (count && longCount > VXEField<UInt32>(erc, 648)) {
        printf("VXE380 ERROR: ERCEncRLM now has %d LTRs, but the maximum allowed is %d.\n",
            longCount, VXEField<UInt32>(erc, 648));
        return;
    }
    VXEField<UInt32>(erc, 708) = 0;
}

// 0xfffffff008709280.
void notifyRateControlDrop(void *controller, void *dpb, void *frame) {
    if (VXEField<UInt8>(controller, 124))
        dropERCFrame(at(controller, 32144), dpb, frame,
            VXEField<UInt8>(controller, 201), VXEField<UInt32>(controller, 204));
}

// 0xfffffff0086ef634: H264IOSurfaceBuf wraps the IOSurface at offset32.
UInt32 surfaceID(void *buffer) {
    void *surface = VXEField<void *>(buffer, 32);
    if (surface) return VXEField<UInt32>(surface, 12);
    printf("H264IOSurfaceBuf: GetSurfaceID failed: m_Buffer.pIOSurface = NULL\n");
    return 0;
}

// 0xfffffff0086fdda8. Each DPB snapshot entry is48 bytes; only the first absent
// entry is zeroed by the donor. The four trailing context words are at768.
void snapshotDPB(void *dpb, void *snapshot, UInt32 frameNumber, const char *) {
    if (!snapshot) { printf("DPBBuffer ERROR: GetDPBSnapShot with s == NULL\n"); return; }
    UInt32 referenceCount = VXEField<UInt32>(dpb, 1716);
    if (referenceCount + 1 <= 1) {
        printf("H264 DPB GetDPBSnapShot ERROR (%d): F %d m_ctx.m_num_ref_frame (%d) < 2\n",
            VXEField<UInt32>(dpb, 20), frameNumber, referenceCount); return;
    }
    void *reference = at(dpb, 424 + 80 * VXEField<UInt32>(dpb, 1708));
    VXEField<UInt32>(snapshot, 768) = VXEField<UInt32>(dpb, 1704);
    VXEField<UInt32>(snapshot, 772) = VXEField<UInt32>(dpb, 1712);
    VXEField<UInt32>(snapshot, 776) = referenceCount;
    VXEField<UInt32>(snapshot, 780) = VXEField<UInt32>(dpb, 1720);
    for (UInt32 i = 0; i < 16; ++i) {
        if (!reference) { bzero(snapshot, 48); return; }
        VXEField<UInt32>(snapshot, 0) = surfaceID(VXEField<void *>(VXEField<void *>(reference, 64), 0));
        VXEField<UInt16>(snapshot, 32) = VXEField<UInt16>(reference, 44);
        VXEField<UInt16>(snapshot, 36) = VXEField<UInt16>(reference, 48);
        void *second = VXEField<void *>(reference, 72);
        if (second) {
            VXEField<UInt32>(snapshot, 4) = surfaceID(VXEField<void *>(second, 0));
            VXEField<UInt16>(snapshot, 34) = VXEField<UInt16>(reference, 46);
            VXEField<UInt16>(snapshot, 38) = VXEField<UInt16>(reference, 50);
        } else {
            VXEField<UInt32>(snapshot, 4) = 0;
            VXEField<UInt16>(snapshot, 34) = 0;
            VXEField<UInt16>(snapshot, 38) = 0;
        }
        VXEField<UInt32>(snapshot, 8) = VXEField<UInt32>(reference, 28);
        VXEField<UInt32>(snapshot, 12) = VXEField<UInt32>(reference, 24);
        VXEField<UInt32>(snapshot, 16) = VXEField<UInt32>(reference, 20);
        VXEField<UInt64>(snapshot, 24) = VXEField<UInt64>(reference, 32);
        VXEField<UInt32>(snapshot, 20) = VXEField<UInt32>(reference, 40);
        memcpy(at(snapshot, 40), at(reference, 52), 8);
        reference = VXEField<void *>(reference, 0);
        snapshot = at(snapshot, 48);
    }
}

// 0xfffffff008709dd8. The result is diagnostic only in BaggageClaim.
UInt32 quantizerFromScale(double scale) {
    static constexpr double table[] = {
        0.2125, 0.238523, 0.267733, 0.30052, 0.337323, 0.378632, 0.425,
        0.477046, 0.535466, 0.601041, 0.674645, 0.757264, 0.85, 0.954093,
        1.070933, 1.202082, 1.349291, 1.514528, 1.7, 1.908185, 2.141866,
        2.404163, 2.698582, 3.029056, 3.4, 3.816371, 4.283732, 4.808326,
        5.397164, 6.058111, 6.8, 7.632742, 8.567463, 9.616652, 10.794327,
        12.116223, 13.6, 15.265484, 17.134926, 19.233304, 21.588654,
        24.232445, 27.2, 30.530968, 34.269853, 38.466609, 43.177309,
        48.46489, 54.4, 61.061935, 68.539705, 76.933218
    };
    if (scale == 0.0 || !(scale >= 0.2125)) return 0;
    for (UInt32 i = 0; i < 51; ++i) {
        if (table[i] <= scale && table[i + 1] >= scale)
            return scale / table[i] <= table[i + 1] / scale ? i : i + 1;
    }
    return 51;
}
} // namespace

// 0xfffffff0086e6b38.
bool AppleVXE380Driver::interruptFilter(OSObject *owner, IOFilterInterruptEventSource *) {
    auto *driver = static_cast<AppleVXE380Driver *>(owner);
    bool debug = (driver->state.debugFlags & 2) != 0;
    if (debug)
        printf("### VXE380 FILTERED INTERRUPT! (%d) ###\n", VXEField<UInt32>(driver, 628));
    UInt32 status;
    if (VXEField<UInt8>(driver, 201) != 1) {
        printf("VXE380 WARNING: device not powered. FilterInterrupt invalid.\n");
        goto rejected;
    }
    if (VXEField<UInt8>(driver, 202) != 1) {
        printf("VXE380 WARNING: device not clocked. FilterInterrupt invalid.\n");
        goto rejected;
    }
    driver->readRegister(0, 4, &status);
    if (status & 1) {
        driver->writeRegister(0, 16, 1);
        if (debug) printf("FilterInt 0x%x (%d)\n", status, VXEField<UInt32>(driver, 628));
        return false;
    }
    if (status & 2) {
        driver->writeRegister(0, 16, 2);
        if (!VXEField<UInt32>(driver, 624)) {
            printf("VXE ERROR: BoardedPassengers == 0. FilterInterrupt invalid.\n");
            goto rejected;
        }
        void *frame = VXEField<void *>(driver, 560 + 8 * currentSlot(driver));
        if (!frame) {
            printf("VXE380 ERROR: FInt: FrameInfo = NULL (Landed %d TakeOff %d). int %d fint %d\n\n",
                VXEField<UInt32>(driver, 616), VXEField<UInt32>(driver, 620),
                VXEField<UInt32>(driver, 632), VXEField<UInt32>(driver, 628));
            goto rejected;
        }
        ++VXEField<UInt32>(driver, 628);
        UInt32 number = reinterpret_cast<uintptr_t>(frame) == invalidFrame
            ? static_cast<UInt32>(invalidFrame) : VXEField<UInt32>(frame, 24);
        if (debug) printf("FilterInt 0x%08x (%d) (%d)\n", status, VXEField<UInt32>(driver, 628), number);
        void *client = VXEField<void *>(driver, 576 + 8 * currentSlot(driver));
        if (client && VXEField<UInt8>(client, 9752) == 1)
            VXEField<UInt64>(driver, 4320) = nanoseconds();
        kernel_debug(0x31c00004, number, VXEField<UInt32>(driver, 592 + 4 * currentSlot(driver)),
            VXEField<UInt32>(driver, 620), VXEField<UInt32>(driver, 616), 0);
        if (driver->state.debugFlags & 0x200) VXEField<UInt64>(driver, 4312) = nanoseconds();
        if (VXEField<UInt32>(driver, 616) == VXEField<UInt32>(driver, 620) && debug)
            printf("VXE380 WARNING: FInt: Landed (%d) == TakeOff (%d). f %d, int %d fint %d\n",
                VXEField<UInt32>(driver, 616), VXEField<UInt32>(driver, 620), number,
                VXEField<UInt32>(driver, 632), VXEField<UInt32>(driver, 628));
        return true;
    }
    if (status & 8) {
        UInt32 address;
        driver->readRegister(0, 28, &address);
        driver->writeRegister(0, 16, 8);
        printf("VXE380 ERROR: MMU_FAULT 0x%08x (%d) address 0x%08x\n",
            status, VXEField<UInt32>(driver, 628), address);
        return false;
    }
    printf("VXE380 ERROR: interrupt not recognized (0x%08x)\n", status);
rejected:
    if (debug) {
        driver->dumpInterruptRegisters();
        driver->dumpInterruptFlags();
    }
    return false;
}

// 0xfffffff0086e62fc.
void AppleVXE380Driver::interruptAction(OSObject *owner, IOInterruptEventSource *, int) {
    auto *driver = static_cast<AppleVXE380Driver *>(owner);
    if (VXEField<UInt8>(driver, 201) != 1) {
        printf("VXE380 WARNING: device not powered. Interrupt invalid.\n"); return;
    }
    if (VXEField<UInt8>(driver, 202) != 1) {
        printf("VXE380 WARNING: device not clocked. Interrupt invalid.\n"); return;
    }
    if (driver->state.timer) driver->state.timer->cancelTimeout();
    if (++VXEField<UInt32>(driver, 632) != VXEField<UInt32>(driver, 628))
        printf("VXE380 WARNING: InterruptCounter (%d) != FilterInterruptCounter (%d)\n",
            VXEField<UInt32>(driver, 632), VXEField<UInt32>(driver, 628));
    if (VXEField<UInt32>(driver, 636) == VXEField<UInt32>(driver, 632)) {
        printf("VXE380 WARNING: m_DEBUG_InterruptCounter %d = m_DEBUG_TimerError %d -> recovered\n",
            VXEField<UInt32>(driver, 636), VXEField<UInt32>(driver, 632));
        VXEField<UInt32>(driver, 636) = 0;
    }
    if (VXEField<UInt32>(driver, 616) == VXEField<UInt32>(driver, 620)) {
        printf("VXE380 WARNING: Interrupt -> Landed (%d) == TakeOff (%d). This should happen only if the client has died.\n",
            VXEField<UInt32>(driver, 616), VXEField<UInt32>(driver, 620)); return;
    }
    void *frame = VXEField<void *>(driver, 560 + 8 * currentSlot(driver));
    if (!frame) {
        printf("VXE380 ERROR: InterruptOccurred FrameInfo = NULL (TakeOff %d Landed %d)\n",
            VXEField<UInt32>(driver, 620), VXEField<UInt32>(driver, 616)); return;
    }
    bool clientDied = VXEField<UInt32>(driver, 592 + 4 * currentSlot(driver)) == 14;
    if (clientDied) printf("VXE380 WARNING: bClientDiedDuringFlight = true\n");
    else {
        kernel_debug(0x31c00020, VXEField<UInt32>(frame, 24),
            VXEField<UInt32>(driver, 592 + 4 * currentSlot(driver)),
            VXEField<UInt32>(driver, 620), VXEField<UInt32>(driver, 616), 0);
        if (driver->state.debugFlags & 0x200) {
            UInt64 delta = VXEField<UInt64>(driver, 4312) - VXEField<UInt64>(driver, 4304);
            printf("VXE: %6d ns (%d)\n", static_cast<UInt32>(delta / 1000), static_cast<UInt32>(delta / 1000000));
        }
    }
    void *client = VXEField<void *>(driver, 576 + 8 * currentSlot(driver));
    if (!client) { printf("VXE380 ERROR: InterruptOccurred CurrentClient = NULL\n"); return; }
    UInt32 command = VXEField<UInt32>(driver, 592 + 4 * currentSlot(driver));
    if (!clientDied) {
        if (driver->state.debugFlags & 0x10)
            printf("VXE380 INT: (%d): f %d t %d %s c %p\n", VXEField<UInt32>(driver, 632) - 1,
                VXEField<UInt32>(frame, 24), VXEField<UInt32>(frame, 20),
                command <= 14 ? commandNames[command] : "INVALID CMDID", client);
        recordHistory(driver, client, frame, 0xffffff, command == 3 ? VXEField<UInt32>(frame, 3492) : 9);
    }
    UInt32 trace;
    UInt32 last;
    bool schedule = clientDied;
    switch (command) {
        case 3:
            VXEField<UInt32>(driver, 640) = 0;
            if (VXEField<UInt8>(client, 9752) == 1) {
                VXEField<UInt64>(frame, 1008) = VXEField<UInt64>(driver, 4320);
                VXEField<UInt64>(frame, 1016) = nanoseconds();
            }
            if (driver->state.debugFlags & 0x100000) {
                printf("VXE: interrupt F %d\n", VXEField<UInt32>(frame, 24));
                UInt32 a, b, c;
                driver->readRegister(0x1000, 512, &a);
                driver->readRegister(0x2000, 512, &b);
                driver->readRegister(0x3000, 512, &c);
                printf("VXE: TOPAZHP_CR_IPE_CONTROL 0 - %08x 1 - %08x 2 - %08x \n", a, b, c);
                driver->readRegister(driver->state.firmwareOffsets[0], 148, &a);
                printf("VXE: TOPAZHP_TOP_CR_TOPAZHP_LIMITED_THROUGHPUT %08x\n", a);
            }
            last = 0;
            if (driver->waitForSync(client, 0, VXEField<UInt32>(driver, 608 + 4 * currentSlot(driver)), &last, false))
                goto syncMissing;
            if (driver->reclaimEncodedFrame(client, frame)) {
                printf("VXE380 ERROR: BaggageClaim failed\n"); return;
            }
            if (driver->state.supportsH4) driver->clockOffHardware(1, "ENCODE");
            trace = 0x31c0001c;
            break;
        case 4:
            if (driver->state.deviceInfo->getDeviceType(driver->state.powered, driver->state.clocked) != 244) {
                last = 0;
                if (driver->waitForSync(client, 0, VXEField<UInt32>(driver, 608 + 4 * currentSlot(driver)), &last, false))
                    goto syncMissing;
            }
            if (driver->state.supportsH4) driver->clockOffHardware(1, "SETVIDEO");
            if (VXEField<UInt8>(client, 11060)) {
                VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
                VXEField<UInt8>(client, 11060) = 0;
            }
            trace = 0x31c00090;
            break;
        case 5:
            if (driver->state.deviceInfo->getDeviceType(driver->state.powered, driver->state.clocked) == 244) {
                driver->readRegister(0, 264, &VXEField<UInt32>(client, 8464));
                driver->readRegister(0, 260, &VXEField<UInt32>(client, 8468));
            } else {
                last = 0;
                if (driver->waitForSync(client, 0, VXEField<UInt32>(driver, 608 + 4 * currentSlot(driver)), &last, false))
                    goto syncMissing;
            }
            if (driver->state.supportsH4) driver->clockOffHardware(1, "GETVIDEO");
            trace = 0x31c00094;
            break;
        case 13:
            kernel_debug(0x31c00068, 0, 0, 0, 0, 0);
            if (driver->state.supportsH4) driver->clockOffHardware(1, "CHECKSTART");
            goto landed;
        case 14:
            schedule = true;
            goto landed;
        default:
            printf("VXE380 ERROR: Interrupt FlightPlanIMG not recognized (0x%08x).\n", command); return;
    }
    kernel_debug(trace, VXEField<UInt32>(frame, 24), VXEField<UInt32>(driver, 592 + 4 * currentSlot(driver)),
        VXEField<UInt32>(driver, 620), VXEField<UInt32>(driver, 616), 0);
landed:
    VXEField<void *>(driver, 560 + 8 * currentSlot(driver)) = nullptr;
    VXEField<void *>(driver, 576 + 8 * currentSlot(driver)) = nullptr;
    VXEField<UInt32>(driver, 592 + 4 * currentSlot(driver)) = 0;
    VXEField<UInt32>(driver, 600 + 4 * currentSlot(driver)) = 0;
    VXEField<UInt32>(driver, 608 + 4 * currentSlot(driver)) = 0;
    ++VXEField<UInt32>(driver, 616);
    --VXEField<UInt32>(driver, 624);
    if (VXEField<UInt32>(driver, 616) != VXEField<UInt32>(driver, 620)) {
        printf("VXE380 ERROR: Landed (%d) == TakeOff (%d).\n", VXEField<UInt32>(driver, 616), VXEField<UInt32>(driver, 620)); return;
    }
    if (VXEField<UInt32>(driver, 624)) {
        printf("VXE380 ERROR: BoardedPassengers (%d) != 0.\n", VXEField<UInt32>(driver, 624)); return;
    }
    if (!schedule) {
        IOReturn result = driver->encodeAndSendB(client, false);
        if (!result) return;
        if (result == 10) {
            result = driver->encodeAndSendIntraWasInter(client);
            if (!result) return;
            if (result == 11) goto board;
        }
        printf("VXE380 ERROR: IMG_V_EncodeAndSendB failed\n"); return;
    }
board:
    if (driver->scheduleCommands()) printf("VXE380 ERROR: Board failed\n");
    return;
syncMissing:
    printf("VXE380 WARNING: INT: req sync not found (0x%08x - read 0x%08x), l %d, t %d f %d int %d fint %d\n",
        VXEField<UInt32>(driver, 608 + 4 * currentSlot(driver)), last,
        VXEField<UInt32>(driver, 616), VXEField<UInt32>(driver, 620), VXEField<UInt32>(frame, 24),
        VXEField<UInt32>(driver, 632), VXEField<UInt32>(driver, 628));
}

// 0xfffffff0086e5300.
void AppleVXE380Driver::timerAction(OSObject *owner, IOTimerEventSource *source) {
    auto *driver = static_cast<AppleVXE380Driver *>(owner);
    if (driver->state.timer != source) { printf("VXE380 ERROR: timer event not for us\n"); return; }
    if (VXEField<UInt8>(driver, 201) != 1) { printf("VXE380 WARNING: device not powered. Timer invalid.\n"); return; }
    printf("VXE380: ########## TIMER ############ (%d)\n", VXEField<UInt32>(driver, 640));
    if (VXEField<UInt32>(driver, 628) == VXEField<UInt32>(driver, 632) + 1) {
        printf("VXE380 WARNING: m_DEBUG_FilterInterruptCounter %d m_DEBUG_InterruptCounter %d\n",
            VXEField<UInt32>(driver, 628), VXEField<UInt32>(driver, 632));
        printf("VXE380 WARNING: seems the timer fired when it should not have... diregard and see if we recover...\n");
        VXEField<UInt32>(driver, 636) = VXEField<UInt32>(driver, 628);
        return;
    }
    ++VXEField<UInt32>(driver, 640);
    UInt32 type = driver->state.deviceInfo->getDeviceType(driver->state.powered, driver->state.clocked);
    driver->debugSnapshot(nullptr);
    void *frame = VXEField<void *>(driver, 560 + 8 * currentSlot(driver));
    if (!frame) {
        printf("VXE380 ERROR: TimerOccurred FrameInfo = NULL (Landed %d)\n", VXEField<UInt32>(driver, 616)); return;
    }
    if (reinterpret_cast<uintptr_t>(frame) == invalidFrame) {
        printf("VXE380 ERROR: TimerOccurred FrameInfo = H264VIDEOENCODER_INVALID_VALUE (Landed %d)\n", VXEField<UInt32>(driver, 616)); return;
    }
    void *client;
    VXE380MemoryInfo *sourceBuffer;
    if (type - 245 > 1) {
        printf("VXE380: Frame from UserSpace = %d, counter %d\n", VXEField<UInt32>(frame, 24), VXEField<UInt32>(frame, 8));
        printf("VXE380: Sinc requested = Ticket = 0x%x\n", VXEField<UInt32>(driver, 608 + 4 * currentSlot(driver)));
        sourceBuffer = VXEField<VXE380MemoryInfo *>(frame, 1512);
        if (!sourceBuffer) { printf("VXE380 WARNING: psSrcBuffer == NULL\n"); return; }
        client = VXEField<void *>(driver, 576 + 8 * currentSlot(driver));
        if (!client) { printf("VXE380 ERROR: TimerOccurred CurrentClient = NULL\n"); return; }
        goto reclaimSource;
    }
    client = VXEField<void *>(driver, 576 + 8 * currentSlot(driver));
    if (!client) {
        printf("VXE380 ERROR: TimerOccurred CurrentClient = NULL (Landed %d)\n", VXEField<UInt32>(driver, 616)); return;
    }
    if (VXEField<UInt32>(driver, 640) > 1
            || VXEField<UInt32>(driver, 592 + 4 * currentSlot(driver)) != 3) {
        driver->debugSnapshot(nullptr);
        printf("VXE380: Frame from UserSpace = %d, counter %d\n", VXEField<UInt32>(frame, 24), VXEField<UInt32>(frame, 8));
        printf("VXE380: Sinc requested = Ticket = 0x%x\n", VXEField<UInt32>(driver, 608 + 4 * currentSlot(driver)));
        sourceBuffer = VXEField<VXE380MemoryInfo *>(frame, 1512);
        if (!sourceBuffer) { printf("VXE380 WARNING: psSrcBuffer == NULL\n"); return; }
        goto reclaimSource;
    }
    recordHistory(driver, client, frame, 0x333333, 9);
    if (VXEField<UInt32>(client, 11096) == VXEField<UInt32>(frame, 24)
            && (VXEField<UInt32>(client, 8844) == 6
                || (VXEField<UInt32>(client, 8844) == 3
                    && (VXEField<UInt32>(client, 9076) == 20 || VXEField<UInt32>(client, 9076) == 333332
                        || VXEField<UInt32>(client, 9076) == 37)))) {
        driver->powerOffHardware(1);
        driver->powerOnHardware(1);
        UInt32 pipelines = VXEField<UInt32>(client, 9728);
        for (UInt32 i = 0; i < 2 * pipelines; ++i) {
            if (VXEField<UInt32>(frame, 76 + 4 * i)) {
                void *coded = VXEField<void *>(client, 6296 + 40 * i);
                if (coded) {
                    VXEField<UInt64>(coded, 0) = 0;
                    VXEField<UInt32>(coded, 8) = 0;
                }
                VXEField<UInt32>(frame, 76 + 4 * i) = 0;
            }
        }
        VXEField<UInt32>(client, 5908) = VXEField<UInt32>(client, 5912);
        --VXEField<UInt32>(client, 5808 + 4 * VXEField<UInt32>(frame, 16));
        signalFrameDropped(VXEField<void *>(client, 10112));
        if (VXEField<UInt32>(client, 8844) == 3) {
            UInt32 usage = VXEField<UInt32>(client, 9076);
            if (usage == 20 || usage == 333332 || usage == 37)
                notifyRateControlDrop(VXEField<void *>(client, 10144), at(VXEField<void *>(client, 10112), 40), frame);
        }
        UInt32 passengers;
        switch (VXEField<UInt32>(frame, 3492)) {
            case 0:
            case 3:
                ++VXEField<UInt32>(client, 5864 + 4 * VXEField<UInt32>(frame, 16));
                passengers = 582;
                break;
            case 5:
            case 6:
                VXEField<UInt32>(frame, 3492) = VXEField<UInt32>(frame, 3492) == 5 ? 7 : 8;
                if (VXEField<void *>(client, 10064)) {
                    printf("VXE380D ERROR: IntraWasInterFrame.psSrcBuffer not NULL F %d\n", VXEField<UInt32>(frame, 24)); return;
                }
                if (VXEField<void *>(client, 10072)) {
                    printf("VXE380D ERROR: IntraWasInterFrame.FrameInfo not NULL F %d\n", VXEField<UInt32>(frame, 24)); return;
                }
                if (VXEField<void *>(client, 10080)) {
                    printf("VXE380D ERROR: IntraWasInterFrame.rec not NULL F %d\n", VXEField<UInt32>(frame, 24)); return;
                }
                VXEField<void *>(client, 10064) = nullptr;
                VXEField<void *>(client, 10072) = frame;
                VXEField<void *>(client, 10080) = VXEField<void *>(frame, 1504);
                if (!VXEField<void *>(frame, 1504)) {
                    printf("VXE380D ERROR: FrameInfo->CurrentRecon NULL F %d\n", VXEField<UInt32>(frame, 24)); return;
                }
                passengers = 36;
                break;
            default:
                ++VXEField<UInt32>(client, 5872 + 4 * VXEField<UInt32>(frame, 16));
                passengers = 582;
                break;
        }
        if (VXEField<VXE380SecurityCheck *>(driver, 304)->enqueueExtra(VXEField<void *>(client, 0),
                VXEField<UInt32>(client, 8), VXEField<UInt32>(frame, 8), passengers, VXEField<UInt32>(frame, 32)) == ~0U) {
            printf("VXE380 ERROR: H264VIDEOENCODER_SECURITYCHECK_INVALID_NUMER_OF_PASSENGERS\n"); return;
        }
        sourceBuffer = VXEField<VXE380MemoryInfo *>(frame, 1512);
        if (!sourceBuffer) { printf("VXE380 WARNING: psSrcBuffer == NULL\n"); return; }
        driver->releaseSourceSlot(at(client, 16), driver->findSourceSlot(at(client, 16), sourceBuffer));
        if (VXEField<UInt8>(frame, 3672)) {
            VXEField<UInt8>(frame, 3672) = 0;
            bzero(sourceBuffer, 40);
        } else driver->completeFrameMemoryInfo(client, sourceBuffer, 0);
        while (driver->dequeueHighCommand(at(client, 24), nullptr, nullptr, nullptr, nullptr)) {}
        driver->scheduleCommands();
        return;
    }
    driver->powerOffHardware(2);
    driver->powerOnHardware(2);
    return;
reclaimSource:
    if (VXEField<UInt8>(frame, 3672)) {
        VXEField<UInt8>(frame, 3672) = 0;
        bzero(sourceBuffer, 40);
    } else driver->completeFrameMemoryInfo(client, sourceBuffer, 0);
}

// 0xfffffff0086f1090.
UInt32 AppleVXE380Driver::findSourceSlot(void *context, VXE380MemoryInfo *source) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 255; }
    if (!source) { printf("VXE380D ERROR: psSrcBuffer == NULL\n"); return 255; }
    UInt8 slot = 0;
    while (at(context, 5904 + 40 * slot) != source) {
        ++slot;
        if (slot >= VXEField<UInt8>(context, 5788)) break;
    }
    UInt32 count = VXEField<UInt8>(context, 5788);
    if (slot == count) {
        slot = 255;
        printf("VXE380D ERROR: ui8SlotNumber (%d) == psVideo->ui8SlotsInUse (%d)\n", 255, count);
    }
    return slot;
}

// 0xfffffff0086f4354.
IOReturn AppleVXE380Driver::releaseSourceSlot(void *context, UInt32 slot) {
    if (!context) printf("VXE380D ERROR: IMG_V_ReleaseSourceBuffer psEnc == NULL\n");
    else if (slot >= 9) printf("VXE380D ERROR: IMG_V_ReleaseSourceBuffer ui8SrcSlotNum = %d\n", slot);
    else if (!VXEField<void *>(context, 5680 + 8 * slot))
        printf("VXE380D ERROR: psVideo->apSlotBuff[%d] already IMG_NULL\n", slot);
    else { VXEField<void *>(context, 5680 + 8 * slot) = nullptr; return 0; }
    return 9;
}

// 0xfffffff0086f4058.
UInt32 AppleVXE380Driver::dequeueHighCommand(void *fifo, UInt8 *command, UInt32 *value, const UInt32 *length, void *data) {
    UInt8 &read = VXEField<UInt8>(fifo, 8435);
    if (VXEField<UInt8>(fifo, 8434) == read) return 0;
    if (data) {
        void *entry = at(this, 1944 + 48 * read);
        *command = VXEField<UInt8>(entry, 0);
        *value = VXEField<UInt32>(entry, 4);
        void *source = VXEField<void *>(entry, 24);
        if (!source) { printf("TOPAZ ERROR: aui32HighCmdFifo bad\n"); return 0; }
        memcpy(data, source, *length);
    }
    read = (read + 1) & 15;
    return 1;
}

// 0xfffffff0086f358c.
void AppleVXE380Driver::dumpInterruptFlags() {
    if (VXEField<UInt8>(this, 201) != 1) { printf("VXE380D ERROR: MTX_DEBUG_PrintInterruptStatus with driver not powered\n"); return; }
    if (VXEField<UInt8>(this, 202) != 1) { printf("VXE380D ERROR: MTX_DEBUG_PrintInterruptStatus with driver not ClockedOn\n"); return; }
    UInt32 status;
    readRegister(0, 4, &status);
    printf("VXE380 INTERRUPT status = 0x%08x\n", status);
    if (status & 1) printf("VXE380 INTERRUPT MASK_TOPAZHP_TOP_CR_INT_STAT_DMAC\n");
    if (status & 2) printf("VXE380 INTERRUPT MASK_TOPAZHP_TOP_CR_INT_STAT_MTX\n");
    if (status & 4) printf("VXE380 INTERRUPT MASK_TOPAZHP_TOP_CR_INT_STAT_MTX_HALT\n");
    if (status & 8) printf("VXE380 INTERRUPT MASK_TOPAZHP_TOP_CR_INT_STAT_MMU_FAULT\n");
}

// 0xfffffff0086f8eec.
void AppleVXE380Driver::dumpInterruptRegisters() {
    printf("--- IMG_V: IMG_V_DEBUG_PrintMtxInterruptRegisters --- \n");
    const char *const names[] = {"MULTICORE_SRST", "MULTICORE_INT_STAT", "MULTICORE_MTX_INT_ENAB", "MULTICORE_HOST_INT_ENAB", "MULTICORE_INT_CLEAR"};
    UInt32 value;
    for (UInt32 i = 0; i < 5; ++i) {
        readRegister(0, 4 * i, &value);
        printf("IMG_V: TOPAZHP_TOP_CR_%s 0x%x\n", names[i], value);
    }
}

// 0xfffffff0086f369c. Both legacy writeback memory and the MTX FIFO are native paths.
IOReturn AppleVXE380Driver::waitForSync(void *client, UInt32, UInt32 required, UInt32 *last, bool preserveCoded) {
    if (!client) printf("TOPAZ ERROR: TOPAZ_WaitOnReqdSync CurrentClient == NULL\n");
    else if (!state.started)
        printf("TOPAZ ERROR: m_CoreData.m_MTXEnableInterrupts not enabled ????? what is this ?????\n");
    else if (state.deviceInfo->getDeviceType(state.powered, state.clocked) == 244) {
        void *writeback = VXEField<void *>(this, 392);
        if (!writeback) printf("TOPAZ ERROR: TOPAZ_WaitOnReqdSync w == NULL\n");
        else {
            bool found = false;
            UInt32 waits = 0;
            // 0xfffffff0086f20bc: sync comparison is the middle 16 bits only.
            for (;;) {
                UInt32 read = VXEField<UInt32>(writeback, 4);
                if (compareFirmwareSync(at(client, 16), required, read)) {
                    found = true;
                    break;
                }
                IOSleep(1);
                if (++waits >= 60) break;
            }
            if (last) *last = VXEField<UInt32>(writeback, 4);
            if (found) return 0;
            printf("TOPAZ WARNING: IMG_V_CheckWriteBackMemory failed: req 0x%x read 0x%x\n", required, VXEField<UInt32>(writeback, 4));
        }
    } else {
        UInt32 consumer, producer;
        readRegister(state.firmwareOffsets[0], 264, &consumer);
        consumer &= 31;
        readRegister(state.firmwareOffsets[0], 260, &producer);
        producer &= 31;
        VXEField<UInt32>(this, 4276) = producer;
        bool found = false;
        while (consumer != producer) {
            void *message = VXEField<void *>(this, 680 + 40 * consumer);
            if (!message) {
                printf("TOPAZ ERROR: g_apsWBDataInfo[%d].pvLinAddress == NULL\n", consumer); goto failed;
            }
            UInt8 command = VXEField<UInt8>(message, 0);
            if (command == 1) {
                UInt32 coded = VXEField<UInt32>(message, 8);
                if (coded >= 6) {
                    printf("TOPAZ ERROR: sNewMsg.ui8CodedBufIdx (%d) >= MAX_CODED_BUFFERS (%d)\n", coded, 6); goto failed;
                }
                if (VXEField<UInt8>(this, 4288 + coded) == 1) {
                    printf("TOPAZ ERROR: psEncCtxt->psVideo.psSocket.LastMsgCODED[psWritebackMsg->ui32CodedBufferConsumed (%d)] = IMG_TRUE\n", coded); goto failed;
                }
                if (!preserveCoded) VXEField<UInt8>(this, 4288 + coded) = 1;
            } else if (command != 0) {
                printf("TOPAZ ERROR: sNewMsg.eCmdId (%x) not understood\n", command); goto failed;
            }
            found |= (VXEField<UInt32>(message, 8) & 0xffff00) == required;
            VXEField<UInt64>(message, 0) = 0;
            VXEField<UInt64>(message, 8) = 0;
            consumer = consumer == 31 ? 0 : consumer + 1;
            // 0xfffffff0086f3900: publish the consumer after clearing its message.
            VXEField<UInt32>(this, 2712 + 1560) = consumer;
            UInt32 value;
            readRegister(state.firmwareOffsets[0], 264, &value);
            writeRegister(state.firmwareOffsets[0], 264, (value & 0xffffffe0) | (consumer & 31));
        }
        if (found) return 0;
        printf("TOPAZ WARNING: bFoundSyncValue FALSE\n");
    }
failed:
    printFirmwareEndPC(at(this, 320));
    return 8;
}

// 0xfffffff0086f4290.
IOReturn AppleVXE380Driver::acquireSourceSlot(void *context, VXE380MemoryInfo **source, UInt8 *slot) {
    if (!context) printf("VXE380D ERROR: psEnc == NULL\n");
    else {
        SInt8 index = -1;
        void **entry;
        for (;;) {
            ++index;
            entry = &VXEField<void *>(context, 5680 + 8 * index);
            if (!*entry || index >= VXEField<UInt8>(context, 5788)) break;
        }
        if (index == VXEField<UInt8>(context, 5788))
            printf("VXE380D ERROR: IMG_V_GetSourceBufferAndSlotNumber i16Index (%d) == psVideo->ui8SlotsInUse (%d)\n", index, VXEField<UInt8>(context, 5788));
        else {
            auto *buffer = static_cast<VXE380MemoryInfo *>(at(context, 5904 + 40 * index));
            if (buffer->buffer)
                printf("VXE380D ERROR: pIMG_V_GetSourceBufferAndSlotNumber sFrames[%d]IOSurfaceBuffer != NULL\n", index);
            else {
                *source = buffer;
                *slot = index;
                *entry = buffer;
                return 0;
            }
        }
    }
    return 9;
}

// 0xfffffff0086f1d88.
IOReturn AppleVXE380Driver::encodeAndSendB(void *client, bool convertToP) {
    if (!client) { printf("VXE380 ERROR: IMG_V_EncodeAndSendB CurrentClient == NULL\n"); return 9; }
    if (!VXEField<UInt8>(client, 10088)) return 10;
    void *item = VXEField<void *>(client, 10056);
    if (!item) return 10;
    IOReturn result;
    if (!convertToP) {
        void *tail;
        do { tail = item; item = VXEField<void *>(item, 16); } while (item);
        item = tail;
        void *frame = VXEField<void *>(item, 8);
        if (VXEField<UInt32>(frame, 3492) != 2) {
            printf("VXE380 ERROR: B->FrameInfo->FrameType != IMG_INTER_B\n"); return 9;
        }
        result = encodeAndSendFrame(client, frame, at(frame, 3664), false, false);
        void *next = VXEField<void *>(item, 24);
        if (next) VXEField<void *>(next, 16) = nullptr;
        else if (item != VXEField<void *>(client, 10056)) {
            printf("VXE380 ERROR: B != CurrentClient->bFrameList\n"); return 9;
        } else VXEField<void *>(client, 10056) = nullptr;
    } else {
        if (VXEField<void *>(item, 24)) { printf("VXE380 ERROR: B->next != NULL\n"); return 9; }
        void *frame = VXEField<void *>(item, 8);
        if (!frame) { printf("VXE380 ERROR: B->FrameInfo == NULL\n"); return 9; }
        if (VXEField<UInt32>(frame, 3492) != 2) {
            printf("VXE380 ERROR: B->FrameInfo->FrameType != IMG_INTER_B\n"); return 9;
        }
        VXEField<UInt32>(frame, 3492) = 1;
        if (VXEField<UInt32>(client, 8844) == 3 && VXEField<UInt32>(client, 9076) == 0) {
            // 0xfffffff008704dc4: notify the native default ERC that B became P.
            void *erc = VXEField<void *>(client, 10136);
            void *history = at(erc, 120 * (VXEField<UInt32>(frame, 24) & 511));
            if (VXEField<UInt32>(history, 1728) != 2)
                printf("RC2 WARNING: FrameTypeChangedFromOutside - F %d, newFrameType %d type %d... dont know what to do yet!\n",
                    VXEField<UInt32>(frame, 24), 1, VXEField<UInt32>(history, 1728));
            else {
                VXEField<UInt32>(erc, 316) = 1;
                VXEField<UInt8>(erc, 800) = 0;
                VXEField<UInt32>(erc, 796) = VXEField<UInt32>(erc, 44);
                VXEField<UInt32>(erc, 340) = VXEField<UInt32>(erc, 336);
                VXEField<UInt32>(erc, 336) = 0;
                VXEField<UInt32>(history, 1728) = 1;
            }
            frame = VXEField<void *>(item, 8);
        }
        result = encodeAndSendFrame(client, frame, at(frame, 3664), false, true);
        void *previous = VXEField<void *>(item, 16);
        VXEField<void *>(client, 10056) = previous;
        if (previous) VXEField<void *>(previous, 24) = nullptr;
    }
    IOFree(item, 32);
    if (result) printf("VXE380 ERROR: IMG_V_EncodeAndSendFrame failed\n");
    return result;
}

// 0xfffffff0086f1f24.
IOReturn AppleVXE380Driver::encodeAndSendIntraWasInter(void *client) {
    if (!client) { printf("VXE380 ERROR: IMG_V_EncodeAndSendIntraWasInter CurrentClient == NULL\n"); return 9; }
    void *frame = VXEField<void *>(client, 10072);
    if (!frame) return 11;
    UInt32 type = VXEField<UInt32>(frame, 3492);
    if (type - 7 < 2) {
        void *nextClient = nullptr;
        UInt32 nextClientID = 0, nextCounter = 0, nextType = 0;
        VXEField<VXE380SecurityCheck *>(this, 304)->peek(&nextClient, &nextClientID, &nextCounter, &nextType);
        if (nextType == 4) return 11;
        frame = VXEField<void *>(client, 10072);
        if (acquireSourceSlot(at(client, 16), &VXEField<VXE380MemoryInfo *>(frame, 3664), &VXEField<UInt8>(frame, 3656))) {
            printf("VXE380D ERROR: IMG_V_GetSourceBuffer failed\n"); return 9;
        }
        frame = VXEField<void *>(client, 10072);
        IOReturn result = encodeAndSendFrame(client, frame, at(frame, 3664), false, false);
        if (result) { printf("VXE380 ERROR: IMG_V_EncodeAndSendFrame failed\n"); return result; }
        bzero(at(client, 10064), 24);
    } else if (type - 5 <= 1) {
        IOReturn result = encodeAndSendFrame(client, frame, at(client, 10064), false, false);
        if (result) { printf("VXE380 ERROR: IMG_V_EncodeAndSendFrame failed\n"); return result; }
        bzero(at(client, 10064), 24);
    }
    return 0;
}

// 0xfffffff0086f5714: decode six native coded-buffer feedback records.
IOReturn AppleVXE380Driver::processCodedBuffers(void *context, void *frame, void *feedback) {
    if (!context) { printf("psEnc == NULL\n"); return 9; }
    if (!frame) { printf("IMG_V ERROR: FrameInfo == NULL\n"); return 9; }
    if (!feedback) { printf("IMG_V ERROR: pFeedbackStruct == NULL\n"); return 9; }
    UInt32 flight = VXEField<UInt32>(this, 600 + 4 * currentSlot(this));
    if (flight > 1) { printf("IMG_V ERROR: FlightNumber unrecognized\n"); return 9; }
    for (UInt32 i = 0; i < 6; ++i) bzero(at(feedback, 88 * i), 88);
    if (state.deviceInfo->getDeviceType(state.powered, state.clocked) == 244) {
        UInt32 producer, consumer;
        readRegister(state.firmwareOffsets[0], 264, &consumer);
        readRegister(state.firmwareOffsets[0], 260, &producer);
        UInt32 mask = flight ? 0x2a000000 : 0x15000000;
        UInt32 changed = (producer ^ consumer) & mask;
        UInt32 saved = VXEField<UInt32>(context, 5892);
        VXEField<UInt32>(context, 5896) = saved;
        UInt32 pending = changed & ~saved;
        if (!pending) { printf("IMG_V ERROR: ui32Result = 0\n"); return 9; }
        UInt32 consumed = 0;
        UInt8 slot = 0;
        do {
            for (UInt32 i = 0; i < 6; ++i) {
                UInt32 bit = 0x1000000U << i;
                if (!(consumed & bit) && (pending & bit)) { consumed |= bit; slot = i; break; }
            }
            void *coded = VXEField<void *>(context, 6280 + 40 * slot);
            if (!coded) { printf("IMG ERROR: pui32CodedData == NULL\n"); return 9; }
            UInt32 info = VXEField<UInt32>(coded, 4);
            UInt32 extra = VXEField<UInt32>(coded, 8);
            void *entry = at(feedback, 88 * slot);
            VXEField<UInt8>(entry, 72) = slot;
            VXEField<UInt8>(entry, 8) = (info >> 2) & 15;
            VXEField<UInt32>(entry, 4) = info & 3;
            VXEField<UInt32>(entry, 76) = VXEField<UInt32>(context, 5752 + 4 * ((info >> 2) & 15));
            VXEField<UInt8>(entry, 81) = extra;
            void *buffer = VXEField<void *>(context, 6264 + 40 * slot);
            if (!buffer) { printf("IMG ERROR: psVideo->apsCoded[%d].IOSurfaceBuffer = NULL\n", slot); return 9; }
            VXEField<UInt32>(frame, 76 + 4 * slot) = surfaceID(buffer);
            VXEField<UInt32>(context, 5892) |= consumed;
        } while (pending != consumed);
        return 0;
    }
    bool found = false;
    for (UInt32 i = 0; i < 6; ++i) {
        if (VXEField<UInt8>(this, 4288 + i) != 1) continue;
        void *memoryInfo = at(context, 6264 + 40 * i);
        void *coded = VXEField<void *>(memoryInfo, 16);
        if (!coded) { printf("IMG ERROR: psCodedData = NULL\n"); return 9; }
        UInt32 info = VXEField<UInt32>(coded, 4);
        UInt32 extra = VXEField<UInt32>(coded, 8);
        void *entry = at(feedback, 88 * i);
        VXEField<UInt8>(entry, 72) = i;
        VXEField<void *>(entry, 40) = memoryInfo;
        VXEField<UInt32>(entry, 60) = info >> 24;
        VXEField<UInt32>(entry, 64) = (info >> 16) & 255;
        VXEField<UInt8>(entry, 68) = static_cast<UInt16>(info) >> 14;
        VXEField<UInt8>(entry, 2) = (info & 0x1000) != 0;
        VXEField<UInt8>(entry, 1) = (info & 0x800) != 0;
        VXEField<UInt8>(entry, 0) = (info & 0x400) != 0;
        VXEField<UInt8>(entry, 9) = (info >> 6) & 15;
        VXEField<UInt8>(entry, 8) = (info >> 2) & 15;
        VXEField<UInt32>(entry, 4) = info & 3;
        VXEField<UInt32>(entry, 56) = VXEField<UInt32>(coded, 0);
        // The donor intentionally uses feedback[0].slot for all six entries.
        VXEField<UInt32>(entry, 76) = VXEField<UInt32>(context, 5752 + 4 * VXEField<UInt8>(feedback, 8));
        VXEField<UInt8>(entry, 81) = extra >> 16;
        VXEField<UInt8>(entry, 71) = (extra & 2) != 0;
        VXEField<UInt8>(entry, 80) = extra & 1;
        void *buffer = VXEField<void *>(memoryInfo, 0);
        if (!buffer) { printf("IMG ERROR: psVideo->apsCoded[%d].IOSurfaceBuffer = NULL\n", i); return 9; }
        VXEField<UInt32>(frame, 76 + 4 * i) = surfaceID(buffer);
        VXEField<UInt8>(this, 4288 + i) = 0;
        found = true;
    }
    if (found) return 0;
    printf("IMG_V ERROR: no buffer found! psVideo->psSocket.LastMsgCODED[0] = %d [1] = %d [2] = %d [3] = %d\n",
        VXEField<UInt8>(this, 4288), VXEField<UInt8>(this, 4289), VXEField<UInt8>(this, 4290), VXEField<UInt8>(this, 4291));
    return 9;
}

// 0xfffffff0086efb80: append the final slice's RC counters for every coded buffer.
UInt32 AppleVXE380Driver::getRateControlStats(void *context, const void *feedback, void *statistics) {
    if (!context) { printf("TOPAZ ERROR: psEnc == NULL\n"); return 0; }
    if (!feedback) { printf("TOPAZ ERROR: pFeedbackStruct == NULL\n"); return 0; }
    auto *stats = static_cast<UInt32 *>(statistics);
    UInt32 total = 0;
    for (UInt32 i = 0; i < 6; ++i) {
        if (!VXEField<UInt8>(feedback, 88 * i + 81)) continue;
        void *header = VXEField<void *>(context, 6280 + 40 * i);
        if (!header) { printf("IMG ERROR: buf == NULL\n"); return 0; }
        UInt32 type = state.deviceInfo->getDeviceType(state.powered, state.clocked);
        UInt32 extra = VXEField<UInt32>(header, 8);
        UInt32 slices = type == 244 ? extra >> 16 : (extra >> 16) & 255;
        if (slices > 8) { printf("IMG ERROR: too many TotalSlices... (%d)\n", slices); return 0; }
        UInt32 previousExtra = 0;
        UInt32 slice = 0;
        do {
            if (!header) { printf("IMG ERROR: codedHeader == NULL\n"); return 0; }
            UInt32 written = VXEField<UInt32>(header, 0);
            if (!written) {
                printf("VXE380: ui32BytesWritten == 0. Try to recover...\n");
                printf("VXE380: ui32FeedBackExtra 0x%08x - should be 0x%08x\n", VXEField<UInt32>(header, 72), previousExtra + 1);
                if (VXEField<UInt32>(header, 72) != previousExtra + 1) {
                    printf("IMG ERROR: cannot recover...\n"); return 0;
                }
                header = at(header, 64);
                written = VXEField<UInt32>(header, 0);
                if (!written) {
                    printf("IMG ERROR: GetStatistics codedHeader->sRCDataLog.ui32BytesWritten == 0\n"); return 0;
                }
            }
            if (VXEField<UInt64>(context, 6296 + 40 * i) < written) {
                printf("IMG ERROR: codedHeader->sRCDataLog.ui32BytesWritten > psVideo->apsCoded[u].size\n"); return 0;
            }
            total += written;
            ++stats[1];
            stats[0] += written;
            if (slices - 1 == slice) {
                stats[3] += VXEField<UInt16>(header, 16);
                stats[5] += VXEField<UInt16>(header, 18);
                stats[6] += VXEField<UInt16>(header, 20);
                stats[4] += VXEField<UInt16>(header, 22);
                stats[7] += VXEField<UInt16>(header, 24);
                stats[8] += VXEField<UInt32>(header, 52);
                stats[9] += VXEField<UInt32>(header, 56);
                stats[10] += VXEField<UInt8>(header, 26);
                stats[11] += VXEField<UInt8>(header, 27);
                stats[20] += VXEField<UInt32>(header, 44);
                stats[21] += VXEField<UInt32>(header, 48);
                stats[22] += VXEField<UInt32>(header, 28);
                stats[23] += VXEField<UInt32>(header, 32);
                stats[24] += VXEField<UInt32>(header, 36);
                stats[25] += VXEField<UInt32>(header, 40);
            }
            previousExtra = VXEField<UInt32>(header, 8);
            header = at(header, (written + 127) & 0xffffffc0);
            ++slice;
        } while (slice < slices);
    }
    return total;
}

// 0xfffffff0086f1140..0xfffffff0086f1d08. The original IDA frame was invalid;
// these local record offsets were recovered from the actual SP-relative loads.
IOReturn AppleVXE380Driver::reclaimEncodedFrame(void *client, void *frame) {
    VXE380MemoryInfo *source = nullptr;
    UInt32 frameSize = 0;
    enum Outcome { failed, complete, drain };
    Outcome outcome = [&]() -> Outcome {
        if (!client) { printf("VXE380 ERROR: BaggageClaim CurrentClient == NULL\n"); return failed; }
        if (!frame) { printf("VXE380 ERROR: BaggageClaim FrameInfo == NULL\n"); return failed; }
        if (VXEField<UInt8>(this, 202) != 1) {
            printf("VXE380D ERROR: BaggageClaim with driver not clocked\n"); return failed;
        }
        source = VXEField<VXE380MemoryInfo *>(frame, 1512);
        if (!source) { printf("VXE380 ERROR: BaggageClaim psSrcBuffer == NULL\n"); return failed; }
        alignas(8) UInt8 feedback[6 * 88];
        if (processCodedBuffers(at(client, 16), frame, feedback)) {
            printf("VXE380 ERROR: ProcessCodedBuffers failed\n"); return failed;
        }
        UInt32 hardwareCounter = state.registers[4800 / 4];
        UInt32 stats[27];
        bzero(stats, 108);
        frameSize = getRateControlStats(at(client, 16), feedback, stats);
        if (frameSize != stats[0]) {
            printf("VXE380 ERROR: frameSize != RCStat.ThisFrameSize (%d %d)\n", frameSize, stats[0]); return failed;
        }
        if (!frameSize) { printf("VXE380 ERROR: frameSize == 0\n"); return failed; }
        stats[2] = VXEField<UInt32>(frame, 3492);
        stats[17] = state.registers[4804 / 4];
        stats[16] = state.registers[4808 / 4];
        stats[13] = state.registers[4812 / 4];
        stats[12] = state.registers[4816 / 4];
        UInt32 counters = state.registers[4820 / 4];
        stats[18] = (counters >> 16) & 255;
        stats[19] = counters >> 24;
        stats[14] = counters & 255;
        stats[15] = (counters >> 8) & 255;
        if (VXEField<UInt16>(client, 9490)) {
            UInt32 total = state.registers[4928 / 4];
            UInt32 type = state.deviceInfo->getDeviceType(state.powered, state.clocked);
            if (type - 244 < 2) {
                if (VXEField<SInt32>(client, 9728) >= 2) total += state.registers[9024 / 4];
            } else if (type == 246) {
                SInt32 pipelines = VXEField<SInt32>(client, 9728);
                if (pipelines >= 2) {
                    total += state.registers[9024 / 4];
                    if (pipelines != 2) total += state.registers[13120 / 4];
                }
            } else {
                printf("VXE380 ERROR: getDeviceType not recognized (%x))\n",
                    state.deviceInfo->getDeviceType(state.powered, state.clocked)); return failed;
            }
            UInt32 macroblocks = (VXEField<UInt16>(client, 9322) >> 4) * (VXEField<UInt16>(client, 9320) >> 4);
            stats[26] = total / macroblocks;
        }
        // The read is retained even though only the firmware's side effect is used.
        volatile UInt32 diagnosticRegister = state.registers[4736 / 4];
        (void)diagnosticRegister;
        if (VXEField<UInt8>(client, 8892)) {
            UInt32 macroblocks = (VXEField<UInt16>(client, 9322) >> 4) * (VXEField<UInt16>(client, 9320) >> 4);
            UInt32 group = VXEField<UInt32>(client, 8788);
            UInt32 groups = macroblocks / group;
            UInt32 type = state.deviceInfo->getDeviceType(state.powered, state.clocked);
            void *debugBuffer = VXEField<void *>(client, 2616);
            if (debugBuffer && group <= macroblocks) {
                UInt32 scaleOffset = type == 244 ? 1200 : 1920;
                UInt32 i = 0;
                do {
                    (void)quantizerFromScale(static_cast<double>(VXEField<UInt32>(debugBuffer, scaleOffset)) * 0x1p-16);
                } while (++i < groups);
                if (group <= macroblocks) {
                    i = 0;
                    do {
                        if (!VXEField<UInt32>(debugBuffer, 4 * i)) {
                            if (type == 244)
                                printf("VXE380 ERROR: F %d DEBUG_buff->cplxr[%d] == 0\n", VXEField<UInt32>(frame, 24), i);
                            else
                                printf("VXE380 ERROR: F %d DEBUG_buff->cplxr[%d] == 0 - totBits %d countqscale %d qscale %d bits %d\n",
                                    VXEField<UInt32>(frame, 24), i, VXEField<UInt32>(debugBuffer, 1920 + 12 * i),
                                    VXEField<UInt32>(debugBuffer, 1924 + 12 * i), VXEField<UInt32>(debugBuffer, 1928 + 12 * i),
                                    VXEField<UInt32>(debugBuffer, 1932 + 12 * i));
                            return failed;
                        }
                    } while (++i < groups);
                    if (type != 244 && group <= macroblocks) {
                        i = 0;
                        do {
                            if (VXEField<UInt32>(frame, 24) && !VXEField<UInt32>(debugBuffer, 1972 + 12 * i)) {
                                printf("VXE380 ERROR: F %d DEBUG_buff->DEBUG_predicted_size[%d][0] == 0 -> totBits %d predictedSize %d cplxr %d\n",
                                    VXEField<UInt32>(frame, 24), i, VXEField<UInt32>(debugBuffer, 1920 + 12 * i),
                                    VXEField<UInt32>(debugBuffer, 1972 + 12 * i), VXEField<UInt32>(debugBuffer, 4 * i));
                                return failed;
                            }
                        } while (++i < groups);
                    }
                }
            }
        }
        UInt8 reencode = 0;
        bool drop = false;
        UInt32 mode = VXEField<UInt32>(client, 8844);
        if (mode == 6 || mode == 3) {
            if (mode == 6) {
                void *softwareRC = VXEField<void *>(client, 10120);
                if (!softwareRC) {
                    printf("VXE380 ERROR: CurrentClient->SoftwareRC == NULL but IMG_RCMODE_SWRC\n"); return failed;
                }
                VXEField<UInt32>(frame, 3648) = stats[3];
                VXEField<UInt32>(frame, 3636) = stats[4];
                VXEField<UInt32>(frame, 1728) = stats[25];
                // 0xfffffff0086ff47c: four32-bit counters become two64-bit lanes.
                VXEField<UInt32>(softwareRC, 128) = stats[8];
                VXEField<UInt32>(softwareRC, 132) = stats[10];
                VXEField<UInt32>(softwareRC, 136) = stats[9];
                VXEField<UInt32>(softwareRC, 140) = stats[11];
            } else {
                VXEField<UInt32>(frame, 3636) = stats[4];
                VXEField<UInt32>(frame, 3640) = stats[5];
                VXEField<UInt32>(frame, 3644) = stats[6];
                VXEField<UInt32>(frame, 3648) = stats[3];
                memcpy(at(frame, 1724), &stats[24], 8);
                memcpy(at(frame, 1716), &stats[20], 8);
            }
            VXE380AccumulateStats accumulation;
            if (mode == 3) {
                bzero(&accumulation, 96);
                accumulation.bits = 8 * frameSize;
                memcpy(at(&accumulation, 4), &stats[8], 16);
                memcpy(at(&accumulation, 20), &stats[12], 16);
                memcpy(at(&accumulation, 36), &stats[16], 16);
                memcpy(at(&accumulation, 52), &stats[3], 16);
                VXEField<UInt32>(&accumulation, 68) = stats[7];
                memcpy(at(&accumulation, 72), &stats[20], 8);
            }
            if (VXEField<UInt8>(client, 8473) == 1) {
                UInt32 slot = findSourceSlot(at(client, 16), source);
                if (slot == 255) { printf("VXE380 ERROR: slot == 0xFF\n"); return failed; }
                void *buffer = VXEField<void *>(client, 4368 + 40 * slot);
                if (!buffer) {
                    printf("VXE380 ERROR: psVideo->sFirstPassOutParamBuf[%d].IOSurfaceBuffer = NULL\n", slot); return failed;
                }
                VXEField<UInt32>(frame, 888) = surfaceID(buffer);
            } else VXEField<UInt32>(frame, 888) = 0;
            if (state.deviceInfo->getDeviceType(state.powered, state.clocked) == 246) {
                if (VXEField<UInt8>(client, 8472) & 6) {
                    UInt32 slot = findSourceSlot(at(client, 16), source);
                    if (slot == 255) { printf("VXE380 ERROR: slot == 0xFF\n"); return failed; }
                    void *buffer = VXEField<void *>(client, 4728 + 40 * slot);
                    if (!buffer) {
                        printf("VXE380 ERROR: psVideo->sFirstPassOutBestMultipassParamBuf[%d].IOSurfaceBuffer = NULL\n", slot); return failed;
                    }
                    VXEField<UInt32>(frame, 892) = surfaceID(buffer);
                } else VXEField<UInt32>(frame, 892) = 0;
            }
            if (mode == 3) {
                if (VXEField<UInt8>(client, 8473) == 1 && VXEField<UInt32>(frame, 3492) == 1
                        && VXEField<UInt16>(client, 8828) && VXEField<UInt8>(client, 9572) == 1) {
                    VXEField<UInt8>(client, 11068) = 1;
                    VXEField<UInt32>(client, 11072) = hardwareCounter;
                    void *p = VXEField<void *>(client, 10056);
                    UInt32 count = 0;
                    if (p) do { ++count; p = VXEField<void *>(p, 16); } while (count <= 3 && p);
                    VXEField<UInt32>(client, 11076) = count;
                } else VXEField<UInt8>(client, 11068) = 0;
                memcpy(at(&accumulation, 80), at(client, 11080), 16);
                SInt32 usage = VXEField<SInt32>(client, 9076);
                if (!usage)
                    AppleVXE380AccumulateDefaultRateControl(VXEField<void *>(client, 10136), frame, &accumulation, &reencode);
                else if (usage == 20 || usage == 37 || usage == 333332) {
                    UInt8 requestedDrop;
                    AppleVXE380AccumulateStreamingRateControl(VXEField<void *>(client, 10144), frame, &accumulation, &reencode, &requestedDrop);
                    drop = VXEField<UInt8>(client, 9154) && requestedDrop;
                    if (!VXEField<UInt8>(client, 9154) && requestedDrop) {
                        drop = false;
                        ++VXEField<UInt32>(client, 5856 + 4 * VXEField<UInt32>(frame, 16));
                    }
                } else if (usage == 333333) {
                    // 0xfffffff0087097a0: the donor reports this unsupported operation.
                    printf("VXE_ERC_CAPTURE ERROR: Accumulate not available\n");
                } else {
                    printf("VXE380D ERROR: CurrentClient->IMG_RCSettings.ui32RCUsage not supported (%d)\n", usage); return failed;
                }
            }
        }
        if (!reencode && !drop) {
            VXEField<UInt64>(client, 8752) = VXEField<UInt64>(client, 8760);
            snapshotDPB(VXEField<void *>(client, 10112), at(frame, 104), VXEField<UInt32>(frame, 24), "SEND");
            if (VXEField<UInt8>(client, 9752) == 1) VXEField<UInt64>(frame, 1024) = nanoseconds();
            UInt32 type = VXEField<UInt32>(frame, 3492);
            if (type == 7) VXEField<UInt32>(frame, 3492) = 0;
            else if (type == 8) VXEField<UInt32>(frame, 3492) = 3;
            VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
            return drain;
        }
        UInt32 pipelines = VXEField<UInt32>(client, 9728);
        for (UInt32 i = 0; i < 2 * pipelines; ++i) {
            if (!VXEField<UInt32>(frame, 76 + 4 * i)) continue;
            void *header = VXEField<void *>(client, 6296 + 40 * i);
            if (!header) {
                printf("VXE380D ERROR: (CODED_DATA_HDR*)psVideo->apsCoded[%d].pvLinAddress = NULL\n", i); return failed;
            }
            VXEField<UInt64>(header, 0) = 0;
            VXEField<UInt32>(header, 8) = 0;
            VXEField<UInt32>(frame, 76 + 4 * i) = 0;
        }
        VXEField<UInt32>(client, 5908) = VXEField<UInt32>(client, 5912);
        --VXEField<UInt32>(client, 5808 + 4 * VXEField<UInt32>(frame, 16));
        signalFrameDropped(VXEField<void *>(client, 10112));
        if (VXEField<UInt32>(client, 8844) == 3) {
            UInt32 usage = VXEField<UInt32>(client, 9076);
            if (usage == 20 || usage == 333332 || usage == 37)
                notifyRateControlDrop(VXEField<void *>(client, 10144), at(VXEField<void *>(client, 10112), 40), frame);
        }
        UInt32 passengers;
        if (drop) {
            VXEField<UInt32>(frame, 3492) = 4;
            ++VXEField<UInt32>(client, 5816 + 4 * VXEField<UInt32>(frame, 16));
            snapshotDPB(VXEField<void *>(client, 10112), at(frame, 104), VXEField<UInt32>(frame, 24), "DROP");
            if (VXEField<UInt8>(client, 9752) == 1) VXEField<UInt64>(frame, 1024) = nanoseconds();
            VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
            passengers = 4;
        } else {
            UInt32 type = VXEField<UInt32>(frame, 3492);
            switch (type) {
                case 0:
                case 3:
                    ++VXEField<UInt32>(client, 5864 + 4 * VXEField<UInt32>(frame, 16));
                    passengers = 70;
                    break;
                case 5:
                case 6:
                    VXEField<UInt32>(frame, 3492) = type == 5 ? 7 : 8;
                    if (VXEField<void *>(client, 10064)) {
                        printf("VXE380D ERROR: IntraWasInterFrame.psSrcBuffer not NULL F %d\n", VXEField<UInt32>(frame, 24)); return complete;
                    }
                    if (VXEField<void *>(client, 10072)) {
                        printf("VXE380D ERROR: IntraWasInterFrame.FrameInfo not NULL F %d\n", VXEField<UInt32>(frame, 24)); return complete;
                    }
                    if (VXEField<void *>(client, 10080)) {
                        printf("VXE380D ERROR: IntraWasInterFrame.rec not NULL F %d\n", VXEField<UInt32>(frame, 24)); return complete;
                    }
                    VXEField<void *>(client, 10064) = nullptr;
                    VXEField<void *>(client, 10072) = frame;
                    VXEField<void *>(client, 10080) = VXEField<void *>(frame, 1504);
                    if (!VXEField<void *>(frame, 1504)) {
                        printf("VXE380D ERROR: FrameInfo->CurrentRecon NULL F %d\n", VXEField<UInt32>(frame, 24)); return complete;
                    }
                    passengers = 4;
                    break;
                default:
                    ++VXEField<UInt32>(client, 5872 + 4 * VXEField<UInt32>(frame, 16));
                    passengers = 70;
                    break;
            }
        }
        if (VXEField<VXE380SecurityCheck *>(this, 304)->enqueueExtra(VXEField<void *>(client, 0),
                VXEField<UInt32>(client, 8), VXEField<UInt32>(frame, 8), passengers, VXEField<UInt32>(frame, 32)) == ~0U) {
            printf("VXE380 ERROR: H264VIDEOENCODER_SECURITYCHECK_INVALID_NUMER_OF_PASSENGERS\n"); return failed;
        }
        return drain;
    }();
    if (outcome == drain) while (dequeueHighCommand(at(client, 24), nullptr, nullptr, nullptr, nullptr)) {}
    // The donor performs this cleanup even after the initial NULL diagnostics.
    releaseSourceSlot(at(client, 16), findSourceSlot(at(client, 16), source));
    if (VXEField<UInt8>(frame, 3672)) {
        VXEField<UInt8>(frame, 3672) = 0;
        bzero(source, 40);
    } else completeFrameMemoryInfo(client, source, 0);
    kernel_debug(0x31c0009c, VXEField<UInt32>(frame, 24), frameSize, VXEField<UInt32>(frame, 36), 0, 0);
    return outcome == failed ? 9 : 0;
}

void AppleVXE380UpdateStreamingDPB(void *controller, void *dpb, void *frame) {
    notifyRateControlDrop(controller, dpb, frame);
}

// 16H88 0xfffffff0086e87cc.
void AppleVXE380Driver::dumpDriverInfo() {
    printf("VXE380: Clocking enabled? %s\n", VXEField<UInt8>(this, 248) ? "TRUE" : "FALSE");
    printf("VXE380: Power enabled? %s\n", VXEField<UInt8>(this, 249) ? "TRUE" : "FALSE");
    printf("VXE380: m_Provider %p\n", state.provider);
    printf("VXE380: m_RegisterBase %p\n", const_cast<UInt32 *>(state.registers));
    printf("VXE380: m_RegisterBase Ph %p\n", state.registerMap
        ? reinterpret_cast<void *>(state.registerMap->getPhysicalAddress()) : nullptr);
    printf("VXE380: m_IntHappened %s\n", VXEField<UInt8>(this, 200) ? "TRUE" : "FALSE");
    printf("VXE380: m_PoweredUp %s\n", VXEField<UInt8>(this, 201) ? "TRUE" : "FALSE");
    printf("VXE380: m_ClockedOn %s\n", VXEField<UInt8>(this, 202) ? "TRUE" : "FALSE");
    printf("VXE380: m_wasDisabled %d\n", VXEField<UInt32>(this, 204));
    printf("VXE380: m_MTXEnableInterrupts %s\n", VXEField<UInt8>(this, 224) ? "TRUE" : "FALSE");
    printf("VXE380: m_Verbose 0x%x\n", VXEField<UInt32>(this, 240));
    printf("VXE380: m_Features 0x%x\n", VXEField<UInt32>(this, 244));
    printf("VXE380: m_ClockingEnabled %s\n", VXEField<UInt8>(this, 248) ? "TRUE" : "FALSE");
    printf("VXE380: m_PowerEnabled %s\n", VXEField<UInt8>(this, 249) ? "TRUE" : "FALSE");
    printf("VXE380: m_MMUVerify %s\n", VXEField<UInt8>(this, 250) ? "TRUE" : "FALSE");
    printf("VXE380: m_DeviceType %x\n", state.deviceInfo->getDeviceType(state.powered, state.clocked));
    printf("VXE380: m_bHighSpeedEnabledH5 %s\n", VXEField<UInt8>(this, 264) ? "TRUE" : "FALSE");
    printf("VXE380: m_HSH5 0x%x\n", VXEField<UInt32>(this, 268));
    printf("VXE380: m_HSH5counter %d\n", VXEField<UInt32>(this, 272));
    printf("VXE380: m_HSH5frames %d\n", VXEField<UInt32>(this, 276));
    printf("VXE380: m_WeNeedToCheckIfFWIsOk_H5 %s\n", VXEField<UInt8>(this, 281) ? "TRUE" : "FALSE");
    printf("VXE380: m_H6Enable_TOPAZHP_LIMITED_THROUGHPUT %s\n", VXEField<UInt8>(this, 280) ? "TRUE" : "FALSE");
    printf("VXE380: m_DEBUG_ForceDeviceType %x\n", state.deviceInfo->deviceTypeOverride);
    printf("VXE380: m_UseIOFence %s\n", VXEField<UInt8>(this, 282) ? "TRUE" : "FALSE");
}

// 0xfffffff0086e5a14, including its original diagnostic call sequence.
void AppleVXE380Driver::debugSnapshot(const void *requestedClient) {
    void *diagnosticClients = VXEField<void *>(this, 288);
    printf("\nVXE380: KERNEL (client %p)\n", requestedClient);
    UInt32 clients = 0;
    for (void *p = VXEField<void *>(this, 288); p; p = VXEField<void *>(p, 11104)) ++clients;
    printf("VXE380: total clients: %d\n", clients);
    auto *security = VXEField<VXE380SecurityCheck *>(this, 304);
    printf("VXE380: clients in security: %d\n", security ? security->clientCount : 0);
    printf("VXE380: packets in security: %d\n", security ? security->extraPacketCount + security->packetCount : 0);
    printf("VXE380: InterruptCounter: %d\n", VXEField<UInt32>(this, 632));
    printf("VXE380: FilterInterruptCounter: %d\n", VXEField<UInt32>(this, 628));
    printf("VXE380: BoardedPassengers: %d\n", VXEField<UInt32>(this, 624));
    printf("VXE380: Landed: %d\n", VXEField<UInt32>(this, 616));
    printf("VXE380: TakeOff: %d\n", VXEField<UInt32>(this, 620));
    printf("VXE380: TIMER FIRED? %d\n", VXEField<UInt32>(this, 640));
    printf("VXE380: FilterInterruptErrorCounter %d\n", VXEField<UInt32>(this, 644));
    printf("\n");
    dumpDriverInfo();
    printf("\n");
    // 0xfffffff0086e8a68. The first two bits intentionally share a donor label.
    static constexpr const char *featureNames[] = {
        "GENERATE_PERFORMANCE_STORE", "GENERATE_PERFORMANCE_STORE", "H264_LOSSLESS_SUPPORTED",
        "H264_CUSTOM_QUANT_SUPPORTED", "MPEG2_SUPPORTED", "SIGNATURES_SUPPORTED_SUBSET",
        "SIGNATURES_SUPPORTED_ALL", "H264_WEIGHTED_PRED_ME_SUPPORTED", "H264_WEIGHTED_PRED_SUPPORTED",
        "H264_2_REF_ON_P_PIC_SUPPORTED", "H264_SPATIAL_DIRECT_SUPPORTED", "H264_MULTIPASS_SUPPORTED",
        "H264_DEFAULT_TABLES_SUPPORTED", "H264_8X8_TRANSFORM_SUPPORTED", "H264_INTERLACED_SUPPORTED",
        "H264_B_PIC_SUPPORTED", "H264_16X8_8X16_SUPPORTED", "H264_CABAC_SUPPORTED",
        "SLAVE_JPEG_SUPPORTED", "JPEG_SUPPORTED", "H263_SUPPORTED", "MPEG4_SUPPORTED",
        "H264_SUPPORTED", "DMAC_SUPPORTED", "MMU_SUPPORTED"
    };
    for (UInt32 i = 0; i < 25; ++i)
        if (state.deviceInfo->hardwareConfig2 & (0x80U << i)) printf("VXE: %s\n", featureNames[i]);
    printf("\n");
    printf("VXE380: m_ClientsSecurityCheck:\n");
    security = VXEField<VXE380SecurityCheck *>(this, 304);
    if (security) {
        security->verifyQueue("DEBUGPrintWhereIAmGated");
        VXEField<VXE380SecurityCheck *>(this, 304)->dumpQueue("DEBUGPrintWhereIAmGated");
    }
    printf("\n");
    if (state.deviceInfo->getDeviceType(state.powered, state.clocked) != 244) {
        // 0xfffffff0086f4154.
        printf("TOPAZ: FIFO ui32IncomingFifo_Producer %d ui32IncomingFifo_Consumer %d\n",
            VXEField<UInt32>(this, 4276), VXEField<UInt32>(this, 4272));
        for (UInt32 i = 0; i < 32; ++i) {
            void *entry = VXEField<void *>(this, 680 + 40 * i);
            if (entry)
                printf("TOPAZ: FIFO %02d ui32CmdWord %d ui32CmdBufferAddr %08x ui32WritebackVal %08x ui32InpCmdWord %08x\n",
                    i, VXEField<UInt32>(entry, 0), VXEField<UInt32>(entry, 4), VXEField<UInt32>(entry, 8), VXEField<UInt32>(entry, 12));
        }
        printf("\n");
    }
    for (void *client = diagnosticClients; client; client = VXEField<void *>(client, 11104)) {
        printf("VXE380: CurrentClient %p\n", client);
        printf("VXE380: CLIENT forClient %p\n", VXEField<void *>(client, 0));
        for (UInt32 pass = 0; pass < 2; ++pass) {
            printf("VXE380: ui32EncodeSent          [%d] %d\n", pass, VXEField<UInt32>(client, 5808 + 4 * pass));
            printf("VXE380: EncodeDropped           [%d] %d\n", pass, VXEField<UInt32>(client, 5816 + 4 * pass));
            printf("VXE380: ui32EncodeI             [%d] %d\n", pass, VXEField<UInt32>(client, 5824 + 4 * pass));
            printf("VXE380: ui32EncodeP             [%d] %d\n", pass, VXEField<UInt32>(client, 5832 + 4 * pass));
            printf("VXE380: ui32EncodePwillbeI      [%d] %d\n", pass, VXEField<UInt32>(client, 5840 + 4 * pass));
            printf("VXE380: ui32EncodeB             [%d] %d\n", pass, VXEField<UInt32>(client, 5848 + 4 * pass));
            printf("VXE380: EncodeReEncodedIntra    [%d] %d\n", pass, VXEField<UInt32>(client, 5864 + 4 * pass));
            printf("VXE380: EncodeReEncodedInter    [%d] %d\n", pass, VXEField<UInt32>(client, 5872 + 4 * pass));
            printf("VXE380: ui32EncodeCannotFly    [%d] %d\n", pass, VXEField<UInt32>(client, 5880 + 4 * pass));
        }
        printf("VXE380: bClientSentSessionSettings %s\n", VXEField<UInt8>(client, 11056) ? "TRUE" : "FALSE");
        printf("VXE380: bPoweredDownWithClientsStillRegistered %s\n", VXEField<UInt8>(client, 11057) ? "TRUE" : "FALSE");
        printf("VXE380: bSkipAll %s\n", VXEField<UInt8>(client, 11058) ? "TRUE" : "FALSE");
        printf("VXE380: bPreviousWasB %s\n", VXEField<UInt8>(client, 11059) ? "TRUE" : "FALSE");
        printf("VXE380: bMultiPassReset %s\n", VXEField<UInt8>(client, 11060) ? "TRUE" : "FALSE");
        printf("VXE380: bContextIsCreated %s\n", VXEField<UInt8>(client, 11061) ? "TRUE" : "FALSE");
        printf("\n");
        AppleVXE380DumpClientInfo(client, false, false);
        printf("\n");
    }
    printf("VXE380: Exchange registers:\n");
    AppleVXE380DumpExchangeRegisters(this);
    printf("\n");
    printFirmwareEndPC(at(this, 320));
    if (state.deviceInfo->getDeviceType(state.powered, state.clocked) == 244) dumpFirmwareWriteback(at(this, 320));
    printf("\n");
    printf("VXE380: History:\n");
    SInt32 index = VXEField<SInt32>(this, 18664);
    SInt32 end = (index - 257) & ~((index - 257) >> 31);
    while (index > end) {
        --index;
        void *entry = static_cast<UInt8 *>(static_cast<void *>(this)) + 4328 + 56 * (index % 256);
        UInt32 tag = VXEField<UInt32>(entry, 24);
        const char *name = "UNKNOWN ";
        switch (tag) {
            case 0: name = "MTX_NULL "; break;
            case 1: name = "MTX_SHUT "; break;
            case 2: name = "MTX_DO_HE"; break;
            case 3: name = "MTX_ENC  "; break;
            case 4: name = "MTX_SET_V"; break;
            case 5: name = "MTX_GET_V"; break;
            case 6: name = "MTX_PICMG"; break;
            case 7: name = "MTX_PR_BF"; break;
            case 13: name = "MTX_START"; break;
            case 14: name = "MTX_DIED "; break;
            case 0x123456: name = "MULTI_RES"; break;
            case 0x333333: name = "TIMER    "; break;
            case 0x444444: name = "SAVE LAST"; break;
            case 0x555555: name = "MTX_LDFWF"; break;
            case 0x666666: name = "MTX_LDFW "; break;
            case 0x777777: name = "MTX_INIT "; break;
            case 0x888888: name = "MTX_STOP "; break;
            case 0x999999: name = "MTX_COMPL"; break;
            case 0xaaaaaa: name = "INITSTORE"; break;
            case 0xbbbbbb: name = "INIT     "; break;
            case 0xcccccc: name = "YUV      "; break;
            case 0xdddddd: name = "COMPLETE "; break;
            case 0xeeeeee: name = "STOP     "; break;
            case 0xffffff: name = "INTERRUPT"; break;
        }
        const char *type = "UND";
        switch (VXEField<UInt32>(entry, 48)) {
            case 0: type = tag == 4 ? "SET" : tag == 5 ? "GET" : "I  "; break;
            case 1: type = "P  "; break;
            case 2: type = "B  "; break;
            case 3: type = "IDR"; break;
            case 4: type = "SKI"; break;
            case 5: type = "P-I"; break;
            case 6: type = "P-IDR"; break;
            case 7: type = "I-P"; break;
            case 8: type = "IDR-P"; break;
        }
        printf("VXE380: %4d cl %8p ID %8d FlightPlanIMG %s FlightNumber 0x%08x Ticket 0x%08x Pry %3d NumCl %2d Ftype %s F %4d\n",
            index, VXEField<void *>(entry, 0), VXEField<UInt32>(entry, 8), name,
            VXEField<UInt32>(entry, 28), VXEField<UInt32>(entry, 32), VXEField<UInt32>(entry, 40),
            VXEField<UInt32>(entry, 44), type, VXEField<UInt32>(entry, 36));
        SInt32 current = VXEField<SInt32>(this, 18664);
        end = (current - 257) & ~((current - 257) >> 31);
    }
}
