/* Common semantics of A7 dispatch wrappers8747814/8747924/8747a34.
 */
#include "AGXG3ChannelDispatch.h"
#include "AGXG3Accelerator.h"
#include "AGXG3Channel.h"
#include "AGXG3Wake.h"
#include <kern/debug.h>

void AGXG3ChannelDispatch::configure(const AGXG3ChannelDispatchInputs *configuration,
    UInt32 stream, UInt32 fenceMode)
{
    inputs = *configuration;
    AGXG3FenceEnvironment environment = {nullptr, inputs.runtime->commandGate(), stream, this, dispatch};
    inputs.accelerator->configureFences(&environment, fenceMode);
}

// 16H88: control (08747b44) and channel submissions share this gated power sequence.
void AGXG3ChannelDispatch::prepareSubmission()
{
    auto state = inputs.state;
    if ((state->debug_flags & 0x12) != 0x10) {
        if (state->idle_timer_pending) {
            state->idle_timer_pending = false;
            inputs.idle_timer->cancelTimeout();
        } else if (inputs.event_state->power_state == 2 && inputs.accelerator->idlePowerOff()) {
            inputs.wake->wake();
        }
        if (!inputs.accelerator->idlePowerOff() && !state->firmware_busy)
            panic("AGXMetaFirmware::setGFXDeviceBusy(bool): Unimplemented");
    }
}

IOReturn AGXG3ChannelDispatch::submit(AGXG3Channel *channel, UInt32 write)
{
    prepareSubmission();
    auto state = inputs.state;
    auto submission = channel->firmwareSubmission(write);
    IOReturn result = inputs.runtime->submitWorkChannel(inputs.kick, &submission, inputs.interval_seconds);
    if (!state->statistics_timer_pending) {
        state->statistics_timer_pending = true;
        return inputs.statistics_timer->setTimeoutMS(1000);
    }
    return result;
}

void AGXG3ChannelDispatch::dispatch(void *context, AGXG3FenceChannel *channel, UInt32 write)
{
    static_cast<AGXG3ChannelDispatch *>(context)->submit(static_cast<AGXG3Channel *>(channel->channel), write);
}
