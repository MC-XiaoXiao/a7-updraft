/* Reconstructed from AppleSamsungDPTX-332.200.4, Apple Inc. */
#pragma once
#include <stdint.h>
#include "Transport.h"

namespace SamsungDPTX {
// Original __text+22d0. Input is shifted without a second mask.
template<class Bus> void writeField(Bus &bus, uint32_t offset, uint32_t shift,
                                    uint32_t mask, uint32_t value)
{
    bus.writeReg(offset, (bus.readReg(offset, false) & ~mask) | (value << shift));
}

// S5L8960X retains the S5L8940X PHY control registers.
template<class Bus> uint32_t getPHYStatus(Bus &bus)
{
    return (bus.readReg(0x834, false) >> 16) & 255;
}
template<class Bus> void setPHYControl(Bus &bus, uint32_t value)
{
    writeField(bus, 0x8c0, 16, 0x7f0000, value);
    writeField(bus, 0x8c0, 0, 0x7f, value);
}
template<class Bus> void setPHYMode(Bus &bus, uint32_t value)
{
    writeField(bus, 0x834, 2, 0x1c, value);
}

// Original S5L8960X __text+e224/+e2a4/+e348.
template<class Bus> void initAnalogLevels(Bus &bus, uint32_t lane)
{
    bus.writeReg(0x68c + 4 * lane, 0x50);
}
template<class Bus> int32_t setNominalVoltageLevel(Bus &bus, uint32_t lane, uint32_t value)
{
    if (!bus.powered()) return notReady;
    writeField(bus, 0x68c + 4 * lane, 0, 0xff, value);
    return 0;
}
template<class Bus> int32_t setNominalEQLevel(Bus &bus, uint32_t lane, uint32_t value)
{
    if (!bus.powered()) return notReady;
    writeField(bus, 0x68c + 4 * lane, 8, 0xff00, value);
    return 0;
}
}
