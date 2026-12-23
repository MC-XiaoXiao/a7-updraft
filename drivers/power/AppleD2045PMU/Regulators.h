/* Apple Inc. 16H88 _setLDO and its table at 0xfffffff0070aa494. */
#pragma once
#include <stdint.h>

namespace D2045Regulators {
struct LDO {
    uint16_t minimum;
    uint8_t step, maximumCode, voltageMask, sleepMask;
    uint16_t voltageRegister, enableRegister;
    uint8_t enableMask, reserved;
};
static_assert(sizeof(LDO) == 12, "original D2045 LDO table stride");
constexpr LDO Rails[] = {
    {600,25,127,127,0,0x308,0x82,2,0},
    {1200,5,255,255,4,0x310,0x82,4,0},
    {600,25,127,127,0,0x318,0x82,8,0},
    {600,25,127,127,0,0x320,0x82,16,0},
    {600,25,127,127,0,0x328,0x82,32,0},
    {1200,25,127,127,64,0x330,0x82,64,0},
    {600,25,127,127,0,0x338,0x82,128,0},
    {600,25,127,127,0,0x340,0x83,1,0},
    {600,25,127,127,0,0x348,0x83,2,0},
    {600,12,255,255,0,0x350,0x83,4,0},
    {600,25,127,127,0,0x358,0x83,8,0},
    {0,0,0,0,0,0,0x83,0,0},
    {600,25,127,127,0,0x368,0x83,32,0},
    {0,0,0,0,0,0,0x85,1,0},
    {0,0,0,0,0,0,0x85,2,0},
    {0,0,0,0,0,0,0x85,4,0},
    {0,0,0,0,0,0,0x85,16,0},
    {0,0,0,0,0,0,0x85,32,0},
    {0,0,0,0,0,0,0x92,64,0},
};

template<class Bus> int setLDO(Bus &bus, unsigned index, unsigned voltage,
                              unsigned options, bool enabled)
{
    if (index >= 19) return int32_t(0xe00002c2);
    const auto &rail = Rails[index];
    bool setVoltage = voltage && ((0x17ffU >> index) & 1);
    if (setVoltage && (voltage < rail.minimum ||
                       voltage > rail.minimum + unsigned(rail.step) * rail.maximumCode))
        return int32_t(0xe00002c2);
    uint8_t value;
    int result;
    if ((index | 4) == 5 && (options & 1)) {
        result = bus.read(0x380, &value, 1);
        if (result) return result;
        value = (value & ~rail.sleepMask) | (enabled ? rail.sleepMask : 0);
        result = bus.write(0x380, &value, 1);
        if (result) return result;
    }
    if (setVoltage) {
        result = bus.read(rail.voltageRegister, &value, 1);
        if (result) return result;
        value = (value & ~rail.voltageMask) |
                (((voltage - rail.minimum) / rail.step) & rail.voltageMask);
        result = bus.write(rail.voltageRegister, &value, 1);
        if (result) return result;
    }
    if (options & 1) return 0;
    result = bus.read(rail.enableRegister, &value, 1);
    if (result) return result;
    value = (value & ~rail.enableMask) | (enabled ? rail.enableMask : 0);
    return bus.write(rail.enableRegister, &value, 1);
}
}
