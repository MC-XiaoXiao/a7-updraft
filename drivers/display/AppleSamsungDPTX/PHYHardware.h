/* Reconstructed from AppleSamsungDPTX-332.200.4, Apple Inc.
 * S5L8960X retains the original Samsung DP/PHY register window.
 */
#pragma once
#include "Analog.h"

namespace SamsungDPTX {
struct PHYConfiguration {
    uint32_t analog[3] = {0x30, 0x0c, 0x80};
    uint32_t pll = 0x1d;
    bool downspread = false;
    bool lowPower = false;
};

template<class Bus> int32_t setVoltageBoost(Bus &bus, uint32_t value)
{
    if (!bus.powered()) return notReady;
    uint32_t current = bus.readReg(0x370, false);
    bus.writeReg(0x370, value ? current | 8 : current & 0xfffffff7);
    return 0;
}

// Original __text+3a78, including the controller's lane-count query per iteration.
template<class Bus> void initializeAnalog(Bus &bus, const PHYConfiguration &configuration)
{
    bus.writeReg(0x370, configuration.analog[0]);
    bus.writeReg(0x374, configuration.analog[1]);
    bus.writeReg(0x378, configuration.analog[2]);
    bus.writeReg(0x37c, 123);
    setVoltageBoost(bus, 0);
    for (uint32_t lane = 0; lane < bus.maximumLaneCount(); ++lane) initAnalogLevels(bus, lane);
}

// Original __text+4bf4. The original fatal PLL timeout is retained.
template<class Bus> void waitPLLLock(Bus &bus)
{
    uint64_t deadline = bus.deadlineMS(5000);
    while (!(bus.readReg(0x6c0, false) & 0x10)) {
        if (bus.now() > deadline) {
            uint32_t status = bus.readReg(0x6c0, false);
            uint32_t power = bus.readReg(0x720, false);
            bus.panicPLLLock(5000, status, power);
        }
        bus.sleepMS(1);
    }
}

// Original __text+4900. PHY power and main-link lane count change together.
template<class Bus> int32_t setLaneCount(Bus &bus, const PHYConfiguration &configuration,
                                       uint32_t count)
{
    if (!bus.powered()) return notReady;
    uint32_t reset = configuration.downspread ? 0x83 : 3;
    if (count) {
        if (bus.readReg(0x720, false) & 0x20) {
            bus.writeReg(0x720, bus.readReg(0x720, false) & 0xffffffdf);
            bus.delayUS(100);
        }
        bus.writeReg(0x3c4, 64);
        bus.writeReg(0x6c0, bus.readReg(0x6c0, false) & 0xfffffff3);
        if (!(bus.readReg(0x6c0, false) & 0x10)) {
            bus.writeReg(0x71c, configuration.pll);
            waitPLLLock(bus);
        }
        bus.writeReg(0x1c, bus.readReg(0x1c, false) | reset);
        bus.writeReg(0x724, bus.readReg(0x724, false) | 0x20);
        bus.writeReg(0x720, (bus.readReg(0x720, false) & 0xffffffbf) |
                              (configuration.lowPower ? 0x40 : 0));
    }
    bus.writeReg(0x720, (bus.readReg(0x720, false) & 0xfffffff0) |
                           ((0xffffffffu << (count & 31)) & 15));
    bus.writeReg(0x684, count);
    bus.publishLaneCount(count);
    if (count) {
        bus.delayUS(100);
        bus.writeReg(0x724, bus.readReg(0x724, false) & 0xffffffdf);
        bus.writeReg(0x1c, bus.readReg(0x1c, false) & ~reset);
    }
    return 0;
}

// Original S5L8960X __text+aae4 with the two original fine-adjust no-ops.
// Calibration is the restored OSObject class, not a guessed register table.
template<class Bus, class Calibration> int32_t setDriveLevel(Bus &bus, Calibration *calibration,
    uint32_t lane, uint32_t voltage, uint32_t preEmphasis,
    bool *maximumVoltage, bool *maximumPreEmphasis)
{
    if (!bus.powered()) return notReady;
    uint32_t count = bus.readReg(0x684, false);
    uint8_t rate = bus.readReg(0x680, false);
    if (lane >= count) return badArgument;
    uint32_t nominalVoltage = voltage, nominalEQ = preEmphasis;
    if (calibration) {
        int32_t result = calibration->setLinkRate(rate);
        if (result) return result;
        result = calibration->setVoltageSwing(voltage);
        if (result) return result;
        result = calibration->setPreEmphasis(preEmphasis);
        if (result) return result;
        nominalVoltage = calibration->getValue1();
        nominalEQ = calibration->getValue2();
        bool boost = calibration->getFlag0();
        calibration->getValue0();
        calibration->getExtendedValue();
        bool maxVoltage = calibration->getFlag1();
        bool maxEQ = calibration->getFlag2();
        setVoltageBoost(bus, boost);
        if (maximumPreEmphasis) *maximumPreEmphasis = maxEQ;
        if (maximumVoltage) *maximumVoltage = maxVoltage;
    } else {
        if (maximumPreEmphasis) *maximumPreEmphasis = preEmphasis == 3;
        if (maximumVoltage) *maximumVoltage = voltage == 3;
    }
    bus.storeRequestedDriveLevel(lane, voltage, preEmphasis);
    setNominalEQLevel(bus, lane, nominalEQ);
    setNominalVoltageLevel(bus, lane, nominalVoltage);
    return 0;
}
}
