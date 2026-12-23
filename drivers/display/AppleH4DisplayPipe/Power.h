/* Reconstructed from Apple Inc., IOMobileFramebuffer-166.6.1 / N51.
 * AppleMobileADBE0::do_power_state_change_gated, 0xfffffff0081f63b4.
 * The controller owner supplies live state and performs all Bus operations
 * under its native swap gate. This contains no source-kernel object offsets.
 */
#pragma once
#include <stdint.h>

namespace N51H4 {
struct ControllerPowerLocal {
    bool panelAvailable=false;
    // Adapter names. The two controller flags below preserve the original
    // adjacent bytes cleared on power-down without guessing their meaning.
    bool resetMarker=false, panelJustEnabled=false;
    bool controllerFlag0=false, controllerFlag1=false;
    uint64_t panelDeadline=0;
};

// Standalone state for the original-code oracle. The iOS 13 adapter below
// stores only ControllerPowerLocal and reads common state from native fields.
struct ControllerPowerState : ControllerPowerLocal {
    bool ignore=false, changing=false, external=false, restoring=false;
    bool hard=false, soft=false, controller=false, display=false;
    bool queued=false, pending=false;
    uint32_t mode=1;
};

enum class PowerOutcome : uint8_t { Ignored, Reentrant, Unavailable, Deferred, Unchanged, Changed };

// State can also be a view of the selected provider's recovered native
// fields. Reads after callbacks intentionally observe their current values.
template<bool InternalDisplayOnly=false,class State,class Bus> PowerOutcome transitionPower(State &state,Bus &bus)
{
    if (state.ignore) return PowerOutcome::Ignored;
    if (state.changing) return PowerOutcome::Reentrant;
    state.changing=true;
    auto external=[&]() {
        if constexpr (InternalDisplayOnly) return false;
        else return bool(state.external);
    };
    if (!external() && !state.panelAvailable) {
        state.changing=false;return PowerOutcome::Unavailable;
    }
    bus.leaveReplay();
    const bool hard=state.hard;
    bool controller=hard;
    if (hard && (state.mode==1 || (!state.queued && !state.pending))) controller=state.soft;
    const bool display=hard && controller && state.soft;
    if (bus.idleConditionActive()) bus.updateIdleCondition();
    if (!display && bus.deferPowerDown()) {
        state.changing=false;return PowerOutcome::Deferred;
    }
    const bool oldController=state.controller,oldDisplay=state.display;
    if (state.controller && !display && state.pending) bus.quiescePending(controller);
    state.controller=controller;
    if (oldController!=controller) {
        bus.traceController(controller);
        state.resetMarker=false;
        if (state.controller) {
            state.display=display;
            bus.gates(true);
            if constexpr (!InternalDisplayOnly) { if (external()) bus.externalPowerUp(); }
            state.restoring=true;
            bus.restoreHardware();
            state.restoring=false;
            bus.interrupts(true);
            if (state.pending) bus.prepareNext();
            else bus.beginSwap();
            if (!state.pending && bus.hasMappings()) bus.programHardware(false);
        } else {
            bus.stopDPB();
            bus.deactivateAAP();
            bus.auxiliaryClock(false);
            state.controllerFlag0=false;state.controllerFlag1=false;
            if (state.display) {
                bus.programHardware(false);
                bus.sleepMS(17);
                bus.backlight(false);
                bus.ioavShutdown();
                state.display=display;
                bus.programHardware(false);
                bus.sleepMS(17);
            }
            bus.interrupts(false);
            bus.abortSwaps();
            bus.deactivatePlatformFunctions();
            if (!display && oldDisplay!=display) bus.panel(false,true,false);
            if (external()) {
                if constexpr (!InternalDisplayOnly) bus.externalPowerDown();
            } else {
                bus.timings(false);
                bus.powerDownRegisters();
                bus.gates(false);
            }
            bus.resetIdleAccounting();
        }
    }
    if (oldDisplay==display) {
        if (!display && controller && oldController!=controller) bus.timings(true);
        if (oldController==controller) {
            state.changing=false;return PowerOutcome::Unchanged;
        }
    } else if (display) {
        if constexpr (!InternalDisplayOnly) { if (external()) bus.externalPowerUp(); }
        state.display=display;state.panelDeadline=0;
        bus.panel(true,true,true);
        state.panelJustEnabled=true;
        bus.backlight(true);
    } else if (state.display) {
        state.display=false;
        bus.backlight(false);
        bus.panel(false,false,false);
        if constexpr (!InternalDisplayOnly) { if (external()) bus.externalPowerDown(); }
    }
    bus.notifyPower(controller,display);
    state.changing=false;
    return PowerOutcome::Changed;
}
}
