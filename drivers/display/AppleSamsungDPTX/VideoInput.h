/* Original A7 slave-input capture, AppleSamsungDPTX-332.200.4 __text+0x3efc. */
#pragma once
#include <stdint.h>

namespace SamsungDPTX {
inline uint32_t videoInputWord(const void *data, unsigned offset)
{
    uint32_t value;
    __builtin_memcpy(&value, static_cast<const uint8_t *>(data) + offset, sizeof(value));
    return value;
}
inline void setVideoInputWord(void *data, unsigned offset, uint32_t value)
{
    __builtin_memcpy(static_cast<uint8_t *>(data) + offset, &value, sizeof(value));
}
inline uint64_t inputPixelClock(uint8_t rate, uint32_t mvid, uint32_t nvid)
{
    if (!nvid) return 0; // The original IOAV helper begins with CBZ W2.
    uint64_t clock = rate == 0x15 ? 560000000ULL : uint64_t(rate) * 27000000;
    return (clock * mvid) / nvid;
}

template<class Bus> int32_t captureSlaveVideoS5L8960X(Bus &bus, void *data)
{
    if (!bus.supportsSlaveVideo()) return int32_t(0xe00002c2u);
    bool valid = false;
    for (unsigned attempt = 0; attempt != 100; ++attempt) {
        bus.sleepMS(1);
        bus.writeReg(0x600, bus.readReg(0x600, false));
        if (bus.readReg(0x600, false) & 4) {
            bus.writeReg(0x604, bus.readReg(0x604, false));
            if (!(bus.readReg(0x604, false) & 4)) {
                valid = true;
                break;
            }
        }
    }
    if (!valid) return int32_t(0xe0000001u);
    valid = false;
    unsigned stable = 0;
    for (unsigned attempt = 0; attempt != 100; ++attempt) {
        bus.sleepMS(1);
        bus.writeReg(0x608, bus.readReg(0x608, false));
        if (bus.readReg(0x608, false) & 4) {
            if (stable++ >= 10) {
                valid = true;
                break;
            }
        } else stable = 0;
    }
    if (!valid) return int32_t(0xe0000001u);

    uint32_t color = (bus.readReg(0x610, false) >> 1) & 3;
    if (color != 3) setVideoInputWord(data, 12, color == 2 ? 3 : color == 1 ? 2 : 0);
    uint32_t space = videoInputWord(data, 12), coefficient;
    if (space == 0) coefficient = 16;
    else if (space == 2 || space == 3) coefficient = (bus.readReg(0x610, false) & 0x10) != 0;
    else return int32_t(0xe00002c9u);
    setVideoInputWord(data, 20, coefficient);
    setVideoInputWord(data, 16, (bus.readReg(0x610, false) & 8) != 0);
    uint8_t encodedDepth = uint8_t(bus.readReg(0x610, false)) >> 5;
    const uint32_t depths[] = {6, 8, 10, 12, 16};
    setVideoInputWord(data, 8, encodedDepth <= 4 ? depths[encodedDepth] : 0);

    uint32_t high = bus.readReg(0x94, false);
    setVideoInputWord(data, 76, bus.readReg(0x90, false) | (high << 8));
    high = bus.readReg(0x9c, false);
    setVideoInputWord(data, 80, bus.readReg(0x98, false) | (high << 8));
    setVideoInputWord(data, 84, bus.readReg(0xa4, false));
    setVideoInputWord(data, 88, bus.readReg(0xa8, false));
    setVideoInputWord(data, 92, bus.readReg(0xa0, false));
    setVideoInputWord(data, 100, (bus.readReg(0x8c, false) & 2) == 0);
    high = bus.readReg(0xb0, false);
    setVideoInputWord(data, 44, bus.readReg(0xac, false) | (high << 8));
    high = bus.readReg(0xb8, false);
    setVideoInputWord(data, 48, bus.readReg(0xb4, false) | (high << 8));
    high = bus.readReg(0xc8, false);
    setVideoInputWord(data, 52, bus.readReg(0xc4, false) | (high << 8));
    high = bus.readReg(0xd0, false);
    setVideoInputWord(data, 56, bus.readReg(0xcc, false) | (high << 8));
    high = bus.readReg(0xc0, false);
    setVideoInputWord(data, 60, bus.readReg(0xbc, false) | (high << 8));
    setVideoInputWord(data, 68, (bus.readReg(0x8c, false) & 1) == 0);
    static_cast<uint8_t *>(data)[40] = (bus.readReg(0x8c, false) & 4) != 0;
    setVideoInputWord(data, 112, bus.aspectRatio(videoInputWord(data, 48), videoInputWord(data, 80)));
    uint32_t mvid = bus.readReg(0x718, false);
    high = bus.readReg(0x714, false);
    uint32_t middle = bus.readReg(0x710, false);
    uint32_t low = bus.readReg(0x70c, false);
    uint8_t rate;
    int32_t result = bus.getLinkRate(&rate);
    if (result) return result;
    return bus.setPixelClock(static_cast<uint8_t *>(data) + 40,
                            inputPixelClock(rate, mvid, (middle << 8) | (high << 16) | low));
}
}
