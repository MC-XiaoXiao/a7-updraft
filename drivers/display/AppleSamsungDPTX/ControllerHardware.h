/* Reconstructed from AppleSamsungDPTX-332.200.4, Apple Inc. */
#pragma once
#include "PHYHardware.h"

namespace SamsungDPTX {
// Original S5L8960X __text+d4d0 -> +3794. The bus owns native IOAV state,
// event sources, and the source PHY; no old object offsets are used here.
template<class Bus> void initializeControllerS5L8960X(Bus &bus, bool externalNCO, bool embedded)
{
    bus.writeReg(0x14, 1);
    bus.resetAuxStatus();
    bus.resetLinkInterruptState();
    bus.writeReg(0x2c, bus.readReg(0x2c, false) & 0xfffffff7);
    bus.writeReg(0x20, bus.readReg(0x20, false) & 0xffffff9f);
    if (bus.outstandingAudioDMA()) bus.panicAudioDMA();
    bus.writeReg(0x18, 29);
    bus.writeReg(0x18, bus.readReg(0x18, false) | 0xa2);
    bus.writeReg(0x1c, 135);
    bus.sleepMS(1);
    bus.writeReg(0x600, 0);
    bus.writeReg(0x604, 64);
    bus.writeReg(0x608, 0);
    bus.writeReg(0x60c, 0);
    bus.writeReg(0x640, 0);
    bus.writeReg(0x648, 0);
    bus.writeReg(0x6c4, 94);
    bus.writeReg(0x6c8, 26);
    bus.writeReg(0x6e0, 16);
    bus.writeReg(0x724, 0);
    bus.writeReg(0x730, 0);
    bus.writeReg(0x73c, 32);
    bus.writeReg(0x764, 4);
    bus.writeReg(0x778, 2);
    bus.writeReg(0x800, 257);
    bus.writeReg(0x800, bus.readReg(0x800, false) | 8);
    uint32_t clock = bus.readReg(0x800, false);
    bus.writeReg(0x800, externalNCO ? clock | 4 : clock & 0xfffffffb);
    bus.initializePHY();
    // S5L8960X has neither HDCP interrupt capability in the original table.
    bus.writeReg(0x3fc, 0);
    bus.writeReg(0x3c4, 255);
    bus.writeReg(0x3d0, 39);
    bus.writeReg(0x3dc, 99);
    bus.writeReg(0x3e0, 0);
    bus.writeReg(0x3ec, 0);
    bus.writeReg(0x3f8, 64);
    bus.writeReg(0x3fc, 1);
    bus.writeReg(0x904, 0);
    bus.writeReg(0x18, bus.readReg(0x18, false) & 0xfffffffe);
    bus.writeReg(0x3ec, 7);
    bus.writeReg(0x720, 0);
    bus.delayUS(100);
    bus.setPHYLaneCount(0);
    bus.writeReg(0x3dc, 3);
    bus.writeReg(0x1c, bus.readReg(0x1c, false) | 4);
    bus.writeReg(0x788, 128);
    bus.writeReg(0x390, 1280);
    if (embedded) bus.writeReg(0x390, bus.readReg(0x390, false) | 7);
    bus.writeReg(0x1c, bus.readReg(0x1c, false) & 0xfffffffb);
    bus.writeReg(0x7a4, 0);
    bus.writeReg(0x794, 0);
    // The legacy private HDCP byte has no counterpart in the native 19 object.
    // S5L8960X has neither HDCP hardware branch enabled.
    if (bus.forceDeviceAddition() || (bus.readReg(0x608, false) & 0x40)) bus.scheduleDeviceAddition();
}
}
