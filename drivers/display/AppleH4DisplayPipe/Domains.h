/* N51 register-domain acquisition order, from Apple Inc. 16H88/81f48e4.
 * The native clock/power operations are reference counted. Failed partial
 * transitions retain the exact holds needed for a retry or shutdown.
 */
#pragma once
#include "Registers.h"

namespace N51H4 {
struct DomainState {
    bool clockHeld=false,powerHeld=false,accessible=false,transitioning=false;
    int32_t cleanupError=Success;
};

template<class Bus> int32_t setDomains(DomainState &state,Bus &bus,bool enable) {
    if (state.transitioning || (state.powerHeld && !state.clockHeld)) return NotReady;
    state.transitioning=true;state.cleanupError=Success;
    auto finish=[&](int32_t result) { state.transitioning=false;return result; };
    if (enable) {
        if (!state.clockHeld) {
            const int32_t result=bus.clock(true);
            if (result) return finish(result);
            state.clockHeld=true;
        }
        if (!state.powerHeld) {
            const int32_t result=bus.power(true);
            if (result) {
                state.cleanupError=bus.clock(false);
                if (!state.cleanupError) state.clockHeld=false;
                return finish(result);
            }
            state.powerHeld=true;
        }
        if (!state.accessible) { state.accessible=true;bus.registerAccess(true); }
    } else {
        // All MMIO clients lose permission before the provider loses power.
        if (state.accessible) { state.accessible=false;bus.registerAccess(false); }
        if (state.powerHeld) {
            const int32_t result=bus.power(false);
            if (result) return finish(result); // Keep its supplying clock held.
            state.powerHeld=false;
        }
        if (state.clockHeld) {
            const int32_t result=bus.clock(false);
            if (result) return finish(result);
            state.clockHeld=false;
        }
    }
    return finish(Success);
}
}
