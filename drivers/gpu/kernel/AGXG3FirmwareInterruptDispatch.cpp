/* Normal fw59/service IRQ87440e8 and completion1 helper8747c34.
 * Ring formats remain A7; event notifications use real13 slot49.
 */
#include "AGXG3FirmwareInterruptDispatch.h"
#include "AGXG3Accelerator.h"
#include <mach/mach_time.h>

void AGXG3FirmwareInterruptDispatch::configure(const AGXG3FirmwareInterruptInputs *value)
{
    inputs = *value;
}

void AGXG3FirmwareInterruptDispatch::action(OSObject *, IOInterruptEventSource *sender, int)
{
    static_cast<AGXG3FirmwareInterruptDispatch *>(sender->getRefcon())->processInterrupt(sender->getIntIndex());
}

void AGXG3FirmwareInterruptDispatch::completedChannels(const AGXG3FirmwareEvent *event)
{
    UInt32 masks[4];
    __builtin_memcpy(masks, event->words, sizeof(masks));
    inputs.event_state->last_activity = mach_absolute_time();
    for (UInt32 word = 0; word < 4; ++word) {
        UInt32 mask = masks[word];
        while (mask) {
            UInt32 bit = __builtin_ctz(mask);
            inputs.accelerator->eventMachine()->notifyChannel(SInt32(32*word+bit), 0);
            mask &= mask-1;
        }
    }
}

void AGXG3FirmwareInterruptDispatch::message(void *context, const AGXG3FirmwareEvent *event)
{
    const auto messages = static_cast<Messages *>(context);
    auto self = messages->dispatcher;
    if (event->type == 1) {
        self->completedChannels(event);
        messages->completion_seen = true;
    } else {
        self->inputs.other_messages.message(self->inputs.other_messages.context, event);
    }
}

void AGXG3FirmwareInterruptDispatch::processInterrupt(int index)
{
    auto runtime = inputs.runtime;
    if (index >= 1 && index <= 3) {
        runtime->fenderController()->ackPowerInterrupt();
        inputs.accelerator->completePowerOff();
        return;
    }
    if (index == 0) {
        if (runtime->interruptCount() == 5 && runtime->isPoweredForInterrupt(inputs.event_state->power_state)
            && (inputs.bus->read32(inputs.bus->context, 0x1290) & 1))
            IOLog("AGXG3: GPU fault interrupt (0x1290 bit 0)\n");
        if (runtime->useGPC()) {
            inputs.accelerator->completePowerOff();
            return;
        }
    }
    static bool reported = false;
    bool first = !reported;
    reported = true;
    if (first) IOLog("AGXG3: First firmware IRQ power=%u\n", inputs.event_state->power_state);
    inputs.runtime->acknowledgeInterrupt(inputs.bus, inputs.event_state->power_state);
    Messages messages = {this, false};
    AGXG3FirmwareEventSink sink = {&messages, message};
    inputs.runtime->processFirmwareEvents(&sink);
    if (first) IOLog("AGXG3: First firmware IRQ events drained\n");
    if (messages.completion_seen) {
        for (UInt32 i = 0; i < 3; ++i)
            inputs.completion_sources[i]->interruptOccurred(nullptr, nullptr, 0);
    }
    inputs.runtime->processDiagnostics();
    if (first) IOLog("AGXG3: First firmware IRQ diagnostics drained\n");
    inputs.accelerator->completePowerOff();
}
