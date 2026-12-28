/* A7 systemDidWake 08743948, event sources 0874418c and power 08760738. */
#include "AGXG3Wake.h"
#include "AGXG3Accelerator.h"
#include "AGXG3ChannelDispatch.h"
#include "AGXG3NativePlatform.h"
#include <kern/debug.h>

static IOReturn powerWakeAction(OSObject *, void *backend, void *, void *, void *)
{
    return static_cast<AGXG3Wake *>(backend)->wake();
}

struct PowerStopArguments {
    AGXG3Wake *wake;
    UInt8 *requested_power;
};

static IOReturn powerStopAction(OSObject *, void *arguments, void *, void *, void *)
{
    const auto args = static_cast<const PowerStopArguments *>(arguments);
    args->wake->completePowerOff(args->requested_power);
    return 0;
}

void AGXG3Wake::configure(const AGXG3WakeInputs *configuration)
{
    inputs = *configuration;
    resetPowerCounters();
    logged_transitions = 0;
    sources_enabled = false;
}

void AGXG3Wake::setPowerState(UInt32 state, bool forced)
{
    power_balance += state ? 1 : UInt32(-1);
    auto fender = inputs.runtime->fenderController();
    if (!(state & 1) && fender && !fender->isStableOff() && !forced)
        panic("Attempt to turn off power whilst GFX is not in a stable off state.");
    UInt32 previous = 0;
    IOReturn clockResult = agxg3_native_clock_gate(inputs.provider, state, 0);
    if (clockResult)
        ++clock_failures;
    IOReturn powerResult = agxg3_native_power_gate(inputs.provider, state, &previous, 0);
    if (powerResult)
        ++power_failures;
    if (fender) {
        fender->setPowered(state != 0);
        if (state)
            fender->setPowerInterruptEnable(3);
    }
    if (logged_transitions < 4) {
        ++logged_transitions;
        IOLog("AGXG3: Power state=%u clock-result=%08x power-result=%08x previous=%u\n",
            state, UInt32(clockResult), UInt32(powerResult), previous);
    }
    inputs.event_state->power_state = state;
}

IOReturn AGXG3Wake::requestPowerState(unsigned long state, UInt8 *requestedPower)
{
    if (*requestedPower == state || !inputs.accelerator->idlePowerOff()) {
        inputs.accelerator->acknowledgeSetPowerState();
        return 0;
    }
    *requestedPower = UInt8(state);
    if (state == 1) {
        inputs.runtime->commandGate()->runAction(powerWakeAction, this);
        inputs.accelerator->setClientAccessEnabled(true);
    } else if (state) {
        IOLog("AGXG3: Unexpected power state requested\n");
    } else {
        if (!inputs.accelerator->idlePowerOffEnabled())
            IOLog("AGXG3: External poweroff request with idle poweroff disabled\n");
        PowerStopArguments args = {this, requestedPower};
        inputs.runtime->commandGate()->runAction(powerStopAction, &args);
        return UInt32(2000000 * inputs.interval_seconds);
    }
    return 0;
}

void AGXG3Wake::completePowerOff(UInt8 *requestedPower)
{
    if ((inputs.dispatch_state->debug_flags & 0x12) != 0x10 && inputs.accelerator->idlePowerOff()
        && *requestedPower == 0)
        stopIfIdle(0, requestedPower);
}

void AGXG3Wake::setEventSources(bool enabled)
{
    if (enabled) {
        if (!sources_enabled) {
            if (inputs.accelerator->idlePowerOff() && (inputs.dispatch_state->debug_flags & 0x12) != 0x10) {
                inputs.dispatch_state->idle_timer_pending = false;
                inputs.idle_timer->enable();
                inputs.driver_source->enable();
                inputs.family_source->enable();
                if (inputs.interrupt_sources[1])
                    inputs.interrupt_sources[1]->enable();
            }
            if (inputs.enable_flagged_source && inputs.interrupt_sources[0])
                inputs.interrupt_sources[0]->enable();
            inputs.interrupt_sources[inputs.interrupt_kind]->enable();
            sources_enabled = true;
        }
    } else if (sources_enabled) {
        if (inputs.accelerator->idlePowerOff() && (inputs.dispatch_state->debug_flags & 0x12) != 0x10) {
            inputs.dispatch_state->idle_timer_pending = false;
            inputs.idle_timer->cancelTimeout();
            inputs.idle_timer->disable();
            if (inputs.interrupt_sources[1])
                inputs.interrupt_sources[1]->disable();
        }
        inputs.driver_source->disable();
        inputs.family_source->disable();
        if (inputs.enable_flagged_source && inputs.interrupt_sources[0])
            inputs.interrupt_sources[0]->disable();
        inputs.interrupt_sources[inputs.interrupt_kind]->disable();
        sources_enabled = false;
    }
}

IOReturn AGXG3Wake::wake()
{
    if (inputs.event_state->power_state != 1 && inputs.runtime->aliveState()->ready) {
        setPowerState(1);
        inputs.runtime->resetHardware(inputs.bus);
        setEventSources(true);
        if (!inputs.runtime->startFirmware(inputs.bus, inputs.interval_seconds))
            panic("AGXG3: Failed to reboot the firmware");
        // G3_B0's post-boot slot289 is an original no-op.
    }
    return inputs.accelerator->acknowledgeSetPowerState();
}

void AGXG3Wake::stopIfIdle(UInt32 idleRequest, UInt8 *requestedPower)
{
    auto &power = inputs.event_state->power_state;
    if (!(idleRequest & 1) && !power && !*requestedPower)
        return;
    if (power == 2 && !*requestedPower) {
        *requestedPower = 0;
        power = 0;
        inputs.accelerator->acknowledgeSetPowerState();
        return;
    }
    auto state = inputs.runtime->aliveState();
    if (!state->ready || !state->alive || state->waiting)
        return;
    auto fender = inputs.runtime->fenderController();
    if (inputs.runtime->hasPendingFirmwareEvents()) {
        if (fender && !fender->hardwareIdle())
            fender->setPowerInterruptEnable(0);
        return;
    }
    if (!inputs.runtime->hardwareIdle(inputs.bus) || !inputs.accelerator->eventMachine()->allEventsComplete()) {
        if (fender)
            fender->setPowerInterruptEnable(0);
        return;
    }
    if (idleRequest && fender && fender->powerInterruptEnabled())
        return;
    if (fender)
        fender->setPowerInterruptEnable(3);
    inputs.runtime->stopFirmware(inputs.bus, power, inputs.dispatch_state->debug_flags);
    setEventSources(false);
    setPowerState(0);
    if (idleRequest)
        power = 2;
    inputs.accelerator->acknowledgeSetPowerState();
}
