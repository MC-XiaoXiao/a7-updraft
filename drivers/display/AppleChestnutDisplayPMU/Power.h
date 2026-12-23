/* N51 Chestnut register 5 LDO dependencies, AppleDisplayPMU-19.20.1. */
#pragma once
#include <stdint.h>
namespace N51Chestnut {
struct State {
    uint8_t sageLDO = 0, sageUsers = 0, boostUsers = 0;
    bool initialize(uint8_t reg, unsigned sage) {
        if (sage > 3) return false;
        sageLDO = uint8_t(sage);
        sageUsers = (reg & (4U << sage)) != 0;
        boostUsers = (reg & 3) != 0;
        return true;
    }
    bool transition(uint8_t reg, unsigned ldo, unsigned options, bool enable,
                    uint8_t &next, State &state) const {
        if (ldo > 3) return false;
        next = reg; state = *this;
        const uint8_t bit = uint8_t(4U << ldo);
        if (enable && !(reg & bit)) {
            next |= bit;
            if (options & 1) { if (!state.boostUsers) next |= 3; ++state.boostUsers; }
            if (options & 2) { if (!state.sageUsers) next |= uint8_t(4U << sageLDO); ++state.sageUsers; }
        } else if (!enable && (reg & bit)) {
            next &= uint8_t(~bit);
            if ((options & 1) && state.boostUsers && !--state.boostUsers) next &= 0xfc;
            if ((options & 2) && state.sageUsers && !--state.sageUsers) next &= uint8_t(~(4U << sageLDO));
        }
        return true;
    }
};
}
