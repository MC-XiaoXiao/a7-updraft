/* Register contract reconstructed from Apple Inc.'s N51 16H88 D2045 driver. */
#pragma once
#include <stdint.h>

namespace D2045BootState {
constexpr uint16_t Debug = 0x4000, Stage = 0x4001, Errors = 0x4002;
constexpr uint16_t ErrorStage = 0x4003, AppName = 0x4008;
constexpr uint16_t Options = 0x400f, UPOState = 0x4018;
constexpr uint16_t UPOCounter = 0x4019, BatteryHealth = 0x401d, Posm = 0x4020;
constexpr uint8_t Config[10] = {2, 0, 0, 0, 1, 0, 0, 0, 4, 1};

template<class Bus> int clearErrors(Bus &bus, uint8_t mask) {
    uint8_t value = 0;
    if (mask != 0xff) {
        int status = bus.read(Errors, &value, 1);
        if (status) return status;
        value &= uint8_t(~mask);
    }
    return bus.write(Errors, &value, 1);
}

template<class Bus> int updateBits(Bus &bus, uint16_t address, uint8_t bits, bool set) {
    uint8_t value;
    int status = bus.read(address, &value, 1);
    if (status) return status;
    value = set ? value | bits : value & uint8_t(~bits);
    return bus.write(address, &value, 1);
}
}
