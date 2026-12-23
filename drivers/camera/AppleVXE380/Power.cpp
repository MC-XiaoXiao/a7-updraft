#include "AppleVXE380.h"
#include "NativeProviders.h"
#include "RestoredTypes.h"
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>
#include <sys/kdebug_kernel.h>

// 16H88 0xfffffff0086e35c0
IOReturn AppleVXE380Driver::gatedSetPowerState(OSObject *owner, void *ordinal, void *, void *, void *) {
    auto *driver = static_cast<AppleVXE380Driver *>(owner);
    if (reinterpret_cast<uintptr_t>(ordinal) == 1) {
        if (!driver->state.powered) driver->powerOnHardware(0);
    } else if (driver->state.powered) {
        driver->powerOffHardware(0);
    }
    return 0;
}

// 16H88 0xfffffff0086e35fc
void AppleVXE380Driver::powerOnHardware(UInt32 fromTimer) {
    UInt32 pipeCount = 0;
    if (state.debugFlags & 0x80000) printf("VXE380: power_on_hardware %d\n", fromTimer);
    state.clockMode = 15;
    state.highSpeedClockCount = 0;
    clockOnHardware(0, 0, "POWER_UP");
    state.powerProvider->clockGate(true, &state.clockRate, 0);
    state.powered = true;
    enableInterrupt(true);
    enableTimer(true);
    kernel_debug(834666548, 1, 0, 0, 0, 0);
    initializeHardware(&pipeCount);
    enableHardwareInterrupts();
    kernel_debug(834666552, 1, 0, 0, 0, 0);
    auto *security = VXEField<VXE380SecurityCheck *>(this, 304);
    if (security && security->clientCount) {
        printf("VXE380 WARNING: power_on_hardware with %d clients; FromTimer? %d\n", security->clientCount, fromTimer);
        if (fromTimer != 1) scheduleCommands();
    }
}

// 16H88 0xfffffff0086e3bbc
void AppleVXE380Driver::clockOnHardware(UInt32 workaround, UInt32 overrideClock, const char *reason) {
    UInt32 packets = 0;
    if (!state.clocked) {
        state.clockMode = 15;
        if (state.supportsH5) {
            auto *security = VXEField<VXE380SecurityCheck *>(this, 304);
            if (security) {
                packets = security->packetsOfType(6);
                if (overrideClock || packets >= state.schedulingLimit) state.clockMode = 2;
            }
        }
    }
    if (state.debugFlags & 0x20000)
        printf("VXE380: clock_on  wa %d - HSpeedEnH5 %s  ##- %s -##  %s - clocked on? %s  (packets = %d ov %s) - \n",
               workaround, state.supportsH5 ? "ON " : "OFF", state.clockMode == 2 ? "ON " : "OFF",
               reason, state.clocked ? "ON " : "OFF", packets, overrideClock ? "ON " : "OFF");
    state.powerProvider->powerGate(true, 0);
    if (state.supportsH5 && state.clockMode == 2) {
        state.powerProvider->powerGate(true, 1);
        ++state.highSpeedClockCount;
    }
    if (workaround && state.deviceInfo->preH6) {
        if (state.powered != 1) {
            printf("VXE380 ERROR: clock_on_hardware with driver not powered\n");
            return;
        }
        writeRegister(0, 20, 0);
    }
    state.clocked = true;
}

// 16H88 0xfffffff0086e464c
void AppleVXE380Driver::clockOffHardware(UInt32 workaround, const char *reason) {
    if (state.debugFlags & 0x20000)
        printf("VXE380: clock_off wa %d - HSpeedEnH5 %s  ##- %s -##  %s - clocked on? %s\n",
               workaround, state.supportsH5 ? "ON " : "OFF", state.clockMode == 2 ? "ON " : "OFF",
               reason, state.clocked ? "ON " : "OFF");
    if (workaround && state.deviceInfo->preH6) {
        if (state.powered != 1) {
            printf("VXE380 ERROR: clock_off_hardware with driver not powered\n");
            return;
        }
        writeRegister(0, 20, 2);
    }
    state.powerProvider->powerGate(false, 0);
    if (state.supportsH5 && state.clockMode == 2) {
        state.powerProvider->powerGate(false, 1);
        state.clockMode = 15;
    }
    state.clocked = false;
}

// 16H88 0xfffffff0086e3d34
void AppleVXE380Driver::enableInterrupt(bool enable) {
    if (!state.interrupt) {
        printf("VXE380D ERROR: m_H264FilterInterruptEventSource NULL\n");
        return;
    }
    if (enable) state.interrupt->enable(); else state.interrupt->disable();
    if (state.debugFlags & 0x10)
        printf(enable ? "VXE380: m_H264FilterInterruptEventSource enable\n" : "VXE380: m_H264FilterInterruptEventSource disable\n");
}

// 16H88 0xfffffff0086e3da4
void AppleVXE380Driver::enableTimer(bool enable) {
    if (!state.timer) {
        printf("VXE380D ERROR: timer even source already null\n");
        return;
    }
    if (enable) state.timer->enable(); else state.timer->disable();
    if (state.debugFlags & 0x10)
        printf(enable ? "VXE380: m_H264TimerEventSource enable\n" : "VXE380: m_H264TimerEventSource disable\n");
}

// 16H88 0xfffffff0086f3658
IOReturn AppleVXE380Driver::getHardwarePipeCount(UInt32 *count) {
    UInt32 value;
    IOReturn result = readRegister(state.firmwareOffsets[0], 0x58, &value);
    *count = value & 0x1f;
    return result;
}

// 16H88 0xfffffff0086f41dc
IOReturn AppleVXE380Driver::initializeHardware(UInt32 *pipeCount) {
    getHardwarePipeCount(pipeCount);
    flushMMUCache();
    writeRegister(state.firmwareOffsets[0], 0, 7);
    writeRegister(state.firmwareOffsets[0], 0, 0);
    configureMMU(state.firmwareOffsets[0]);
    if (*pipeCount) {
        UInt32 index = 1;
        do {
            writeRegister(state.firmwareOffsets[index], 0, 511);
            writeRegister(state.firmwareOffsets[index], 0, 0);
        } while (index++ < *pipeCount);
    }
    return 0;
}

// 16H88 0xfffffff0086f1d58
void AppleVXE380Driver::enableHardwareInterrupts() {
    if (state.started) state.registers[3] = 0x8000000e;
}

// 16H88 0xfffffff0086f924c
void AppleVXE380Driver::flushMMUCache() {
    if (state.powered == 1) {
        if (state.clocked == 1) {
            UInt32 control, status;
            readRegister(0, 0x24, &control);
            control |= 2;
            writeRegister(0, 0x24, control);
            IODelay(1);
            readRegister(0, 0x20, &status);
            if (status) {
                UInt32 count = 1;
                do {
                    IODelay(1);
                    readRegister(0, 0x20, &status);
                    if (count > 0x31) break;
                    ++count;
                } while (status);
            }
            control |= 4;
            writeRegister(0, 0x24, control);
            control ^= 4;
            writeRegister(0, 0x24, control);
            control ^= 2;
            writeRegister(0, 0x24, control);
        } else printf("VXE380D ERROR: TopazSc_MMU_FlushCache with driver not clocked\n");
    } else printf("VXE380D ERROR: TopazSc_MMU_FlushCache with driver not powered\n");
}

// 16H88 0xfffffff0086f9148
bool AppleVXE380Driver::configureMMU(UInt32 bank) {
    if (!state.mmu) {
        printf("VXE380 ERROR: m_CoreData.m_MMUManager = NULL\n");
        return false;
    }
    UInt32 value;
    writeRegister(bank, 0x24, 0x10000);
    readRegister(bank, 0x3d0, &value);
    writeRegister(0, 0x30, state.mmu->getDirectoryAddress());
    readRegister(bank, 0x30, &value);
    if (state.deviceInfo->getDeviceType(state.powered, state.clocked) == 244) writeRegister(bank, 0x40, 0);
    writeRegister(bank, 0x24, 0);
    writeRegister(bank, 0x2c, state.mmu->extendedMMU);
    return true;
}

// 16H88 0xfffffff0086f2e08
IOReturn AppleVXE380Driver::deinitializeFirmware(void *context) {
    if (!context) {
        printf("VXE ERROR: psFwCtxt == NULL\n");
        return 0;
    }
    if (VXEField<UInt16>(context, 0) != 1) {
        printf("VXE380: psFwCtxt->bInitialized != IMG_TRUE -> nothing to MTX_Deinitialize\n");
        return 0;
    }
    releaseMemoryInfo(reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(context) + 96));
    releaseMemoryInfo(reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(context) + 136));
    IOReturn result = releaseMemoryInfo(reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(context) + 56));
    VXEField<UInt16>(context, 0) = 0;
    return result;
}

// 16H88 0xfffffff0086e3734
void AppleVXE380Driver::powerOffHardware(UInt32 fromTimer) {
    struct WaitingFrame {
        UInt8 slot;
        UInt8 reserved1[7];
        void *frame;
        WaitingFrame *next;
        WaitingFrame *previous;
    };
    static_assert(sizeof(WaitingFrame) == 32, "Donor waiting-frame node");
    if (state.debugFlags & 0x80000) printf("VXE380: power_off_hardware %d\n", fromTimer);
    auto *security = VXEField<VXE380SecurityCheck *>(this, 304);
    if (security && security->clientCount) {
        printf("VXE380 WARNING: power_off_hardware with %d clients; FromTimer? %d\n", security->clientCount, fromTimer);
        if (fromTimer != 1) {
            for (void *client = reinterpret_cast<void *>(state.clients); client; client = VXEField<void *>(client, 11104)) {
                VXEField<UInt16>(client, 11057) = 257;
                printf("VXE380 WARNING: power_off_hardware - client %d setting bSkipAll / bPoweredDownWithClientsStillRegistered = true\n",
                       VXEField<UInt32>(client, 8));
            }
        }
        UInt32 &landed = VXEField<UInt32>(this, 616);
        UInt32 &takeoff = VXEField<UInt32>(this, 620);
        UInt32 &boarded = VXEField<UInt32>(this, 624);
        UInt32 &filterInterrupts = VXEField<UInt32>(this, 628);
        UInt32 &interrupts = VXEField<UInt32>(this, 632);
        if (landed != takeoff) {
            printf("VXE380: power_off_hardware - Boarded %d landed %d takeoff %d -> get the flying passenger to safety (int %d fInt %d)\n",
                   boarded, landed, takeoff, interrupts, filterInterrupts);
            void *frame = VXEField<void *>(this, 560 + 8 * (landed & 1));
            void *client = VXEField<void *>(this, 576 + 8 * (landed & 1));
            if (frame && client) {
                if (fromTimer) {
                    if (VXEField<UInt32>(this, 592 + 4 * (landed & 1)) == 3) {
                        printf("VXE380 WARNING: power_off_hardware setting FrameInfoTemp->FrameType = IMG_SKIPPED and send F %d\n",
                               VXEField<UInt32>(frame, 24));
                        if (VXEField<UInt32>(frame, 3492) != 2) {
                            for (WaitingFrame *node = VXEField<WaitingFrame *>(client, 10056); node;
                                 node = VXEField<WaitingFrame *>(client, 10056)) {
                                do {
                                    while (VXEField<WaitingFrame *volatile>(node, 24)) {}
                                } while (!node->frame || VXEField<UInt32>(node->frame, 3492) != 2);
                                printf("VXE380 WARNING: Will remove B : slot %d (counter %d F # %d)\n", node->slot,
                                       VXEField<UInt32>(node->frame, 8), VXEField<UInt32>(node->frame, 24));
                                VXEField<UInt32>(node->frame, 3492) = 4;
                                VXESnapshotDPB(VXEField<void *>(client, 10112), static_cast<UInt8 *>(node->frame) + 104,
                                               VXEField<UInt32>(node->frame, 24), "SKIP_NOSP");
                                VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(
                                    VXEField<UInt32>(node->frame, 8), VXEField<UInt32>(node->frame, 20), 0);
                                ++VXEField<UInt32>(client, 5816 + 4 * VXEField<UInt32>(node->frame, 16));
                                VXEField<WaitingFrame *>(client, 10056) = node->next;
                                if (node->next) node->next->previous = nullptr;
                                IOFree(node, 32);
                            }
                        }
                        VXEField<UInt32>(frame, 3492) = 4;
                        VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(
                            VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
                        if (VXEField<UInt8>(frame, 3672)) {
                            VXEField<UInt8>(frame, 3672) = 0;
                            bzero(VXEField<void *>(frame, 1512), 40);
                        } else {
                            completeFrameMemoryInfo(client, VXEField<VXE380MemoryInfo *>(frame, 1512), 0);
                        }
                    }
                    ++landed;
                    --boarded;
                } else {
                    for (UInt32 count = 0; count < 17; ++count) {
                        UInt32 last = 0;
                        if (!waitForSync(client, 0, VXEField<UInt32>(this, 608 + 4 * (landed & 1)), &last, true)) break;
                        printf("VXE380: power_off_hardware - req sync not found yet (0x%x - read 0x%x), l %d, t %d f %d int %d fint %d -> sleep 2ms\n",
                               VXEField<UInt32>(this, 608 + 4 * (landed & 1)), last, landed, takeoff,
                               VXEField<UInt32>(frame, 24), interrupts, filterInterrupts);
                        IOSleep(3);
                    }
                    if (VXEField<UInt32>(this, 592 + 4 * (landed & 1)) == 3) {
                        printf("VXE380 WARNING: power_off_hardware setting FrameInfoTemp->FrameType = IMG_SKIPPED and send F %d\n",
                               VXEField<UInt32>(frame, 24));
                        VXEField<UInt32>(frame, 3492) = 4;
                        VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(
                            VXEField<UInt32>(frame, 8), VXEField<UInt32>(frame, 20), 0);
                        if (VXEField<UInt8>(frame, 3672)) {
                            VXEField<UInt8>(frame, 3672) = 0;
                            bzero(VXEField<void *>(frame, 1512), 40);
                        } else {
                            completeFrameMemoryInfo(client, VXEField<VXE380MemoryInfo *>(frame, 1512), 0);
                        }
                    }
                    ++landed;
                    --boarded;
                    ++interrupts;
                }
            }
        }
    }
    if (state.timer) { state.timer->cancelTimeout(); enableTimer(false); }
    if (state.interrupt) enableInterrupt(false);
    state.powerProvider->clockGate(false, &state.clockRate, 0);
    clockOffHardware(0, "POWER_DOWN");
    if (VXEField<UInt16>(this, 320) == 1) deinitializeFirmware(reinterpret_cast<UInt8 *>(this) + 320);
    if (state.reserved250[0]) {
        UInt32 remaining = 0;
        if (!state.mmu->checkAllMappingsReleased(&remaining))
            printf("VXE380 ERROR: m_CoreData.m_MMUManager not cleaned properly - %d tables not free\n", remaining);
    }
    state.powered = false;
    security = VXEField<VXE380SecurityCheck *>(this, 304);
    if (security && fromTimer != 1 && security->clientCount) scheduleCommands();
}
