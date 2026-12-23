/* A7 slave-video register operations from AppleSamsungDPTX-332.200.4. */
#pragma once
#include "PHYHardware.h"

namespace SamsungDPTX {
inline uint32_t videoWord(const void *data, uint32_t offset)
{
    uint32_t value;
    __builtin_memcpy(&value, static_cast<const uint8_t *>(data) + offset, sizeof(value));
    return value;
}
template<class Bus> int32_t resetVideo(Bus &bus)
{
    bus.writeReg(0x600, 0);
    bus.writeReg(0x3c, 32);
    bus.writeReg(0x44, 0);
    bus.writeReg(0x604, 240);
    bus.writeReg(0x608, bus.readReg(0x608, false) & 0xfffffffc);
    // S5L8960X supportsSlaveVideo is the original constant true method.
    bus.writeReg(0x18, bus.readReg(0x18, false) & 0xffffffdf);
    bus.writeReg(0x18, bus.readReg(0x18, false) | 0x80);
    return 0;
}
template<class Bus> int32_t configureVideoTiming(Bus &bus, const void *data)
{
    uint32_t value = bus.readReg(0x44, false);
    bus.writeReg(0x44, videoWord(data, 100) ? value & 0xfffffffd : value | 2);
    value = bus.readReg(0x44, false);
    bus.writeReg(0x44, videoWord(data, 68) ? value & 0xfffffffe : value | 1);
    const auto *bytes = static_cast<const uint8_t *>(data);
    bus.writeReg(0x48, bytes[76]);
    bus.writeReg(0x4c, bytes[77]);
    bus.writeReg(0x50, bytes[80]);
    bus.writeReg(0x54, bytes[81]);
    bus.writeReg(0x58, videoWord(data, 92));
    bus.writeReg(0x5c, videoWord(data, 84));
    bus.writeReg(0x60, videoWord(data, 88));
    bus.writeReg(0x64, bytes[44]);
    bus.writeReg(0x68, bytes[45]);
    bus.writeReg(0x6c, bytes[48]);
    bus.writeReg(0x70, bytes[49]);
    bus.writeReg(0x74, bytes[60]);
    bus.writeReg(0x78, bytes[61]);
    bus.writeReg(0x7c, bytes[52]);
    bus.writeReg(0x80, bytes[53]);
    bus.writeReg(0x84, bytes[56]);
    bus.writeReg(0x88, bytes[57]);
    return 0;
}
template<class Bus> int32_t configureVideoColor(Bus &bus, const void *data)
{
    uint32_t space = videoWord(data, 12);
    uint64_t coefficients = space ? 0x800010008000ULL : 0;
    bus.writeReg(0x30, (coefficients >> 36) & 0xfff);
    bus.writeReg(0x34, static_cast<uint32_t>(coefficients) >> 20);
    bus.writeReg(0x38, static_cast<uint16_t>(coefficients) >> 4);
    uint32_t depth = videoWord(data, 8);
    uint32_t encoded = (depth >> 1) | (depth << 31);
    uint32_t bits;
    switch (encoded) {
        case 0: return 0;
        case 3: bits = 0; break;
        case 4: bits = 16; break;
        case 5: bits = 32; break;
        case 6: bits = 48; break;
        default: return static_cast<int32_t>(0xe00002c2);
    }
    uint32_t color = space == 3 ? 2 : space == 2;
    bus.writeReg(0x24, bits | (videoWord(data, 16) << 7) | color);
    uint32_t range = videoWord(data, 20) == 1;
    bus.writeReg(0x28, (bus.readReg(0x28, false) & 0xffffff7f) | (range << 7));
    return 0;
}
template<class Bus> int32_t configureVideoBIST(Bus &bus, const void *data)
{
    uint32_t bits;
    switch (videoWord(data, 4)) {
        case 0:
            bus.writeReg(0x2c, bus.readReg(0x2c, false) & 0xfffffff7);
            return 0;
        case 5: bits = 8; break;
        case 7: bits = 9; break;
        case 9: bits = 10; break;
        default: return static_cast<int32_t>(0xe00002c7);
    }
    bus.writeReg(0x44, bus.readReg(0x44, false) & 0xffffffef);
    bus.writeReg(0x2c, bits);
    return 0;
}
template<class Bus> int32_t configureVideoClock(Bus &bus)
{
    waitPLLLock(bus);
    bus.writeReg(0x60c, bus.readReg(0x60c, false) & 0xfffffffb);
    bus.writeReg(0x70c, 0);
    bus.writeReg(0x710, 128);
    bus.writeReg(0x714, 0);
    bus.writeReg(0x800, bus.readReg(0x800, false) | 1);
    return 0;
}
template<class Bus> void enableVideoStream(Bus &bus)
{
    bus.writeReg(0x20, bus.readReg(0x20, false) | 0x80);
}
template<class Bus> void disableVideoStream(Bus &bus)
{
    bus.writeReg(0x20, bus.readReg(0x20, false) & 0xffffff7f);
}
}
