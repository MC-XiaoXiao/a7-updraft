/* AppleSamsungDPTX-332.200.4: A7 training and alternate scrambler registers. */
#pragma once
#include <stdint.h>

namespace SamsungDPTX {
template<class Bus> void programTrainingPattern(Bus &bus, uint32_t pattern, bool scrambled) {
    const uint32_t value = bus.readReg(0x688, false);
    bus.writeReg(0x688, (value & 0xffffffdcU) | pattern | (scrambled ? 0U : 0x20U));
}
template<class Bus> void programQualityPattern(Bus &bus, uint32_t pattern, bool scrambled) {
    bus.writeReg(0x688, (pattern << 2) | (scrambled ? 0U : 0x20U));
}
template<class Bus> void setASSREnabled(Bus &bus, bool enabled) {
    const uint32_t value = bus.readReg(0x688, false);
    bus.writeReg(0x688, enabled ? value | 0x200U : value & 0xfffffdffU);
}
template<class Bus> bool getASSREnabled(Bus &bus) {
    return bus.powered() && (bus.readReg(0x688, false) & 0x200U) != 0;
}
template<class Bus> void finishVideoStop(Bus &bus) {
    bus.writeReg(0x18, bus.readReg(0x18, false) | 0xa0U);
}
}
