/* N51 controller sequencing over the selected iOS 13 live parent state. */
#pragma once
#include "Power.h"
#include "NativeFramebufferPower.h"

namespace N51H4 {
struct NativeControllerPowerView : N51DisplayABI::NativePowerFields {
    bool &panelAvailable,&resetMarker,&panelJustEnabled,&controllerFlag0,&controllerFlag1;
    uint64_t &panelDeadline;
    NativeControllerPowerView(void *owner,ControllerPowerLocal &local):NativePowerFields(owner),
        panelAvailable(local.panelAvailable),resetMarker(local.resetMarker),
        panelJustEnabled(local.panelJustEnabled),controllerFlag0(local.controllerFlag0),
        controllerFlag1(local.controllerFlag1),panelDeadline(local.panelDeadline) {}
};

template<class Bus> PowerOutcome transitionNativePower(void *owner,ControllerPowerLocal &local,Bus &bus)
{
    if (!owner) return PowerOutcome::Unavailable;
    NativeControllerPowerView state(owner,local);
    return transitionPower(state,bus);
}
}
