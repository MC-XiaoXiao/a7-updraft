/* TimestampEvent8745680 and gated idle scheduling8745b14, on13 APIs. */
#include "AGXG3TimestampEvent.h"
#include "AGXG3Accelerator.h"

bool AGXG3TimestampEvent::init(const AGXG3TimestampEventInputs *value)
{
    inputs = *value;
    source = IOInterruptEventSource::interruptEventSource(inputs.accelerator, action, nullptr, 0);
    if (!source)
        return false;
    source->setRefcon(this);
    if (inputs.accelerator->getWorkLoop()->addEventSource(source)) {
        source->release();
        source = nullptr;
        return false;
    }
    return true;
}

void AGXG3TimestampEvent::action(OSObject *, IOInterruptEventSource *sender, int)
{
    static_cast<AGXG3TimestampEvent *>(sender->getRefcon())->completed();
}

void AGXG3TimestampEvent::completed()
{
    inputs.accelerator->lockFamilyAccess();
    if ((inputs.dispatch_state->debug_flags & 0x12) != 0x10
        && inputs.accelerator->eventMachine()->allEventsComplete())
        inputs.runtime->commandGate()->runAction(idleAction, this);
    inputs.accelerator->unlockFamilyAccess();
}

IOReturn AGXG3TimestampEvent::idleAction(OSObject *, void *event, void *, void *, void *)
{
    static_cast<AGXG3TimestampEvent *>(event)->scheduleIdle();
    return 0;
}

void AGXG3TimestampEvent::scheduleIdle()
{
    const auto live = inputs.runtime->aliveState();
    if (((inputs.event_state->power_state == 1 && live->alive && !live->waiting)
         || !inputs.accelerator->idlePowerOff())
        && !inputs.dispatch_state->idle_timer_pending
        && (inputs.dispatch_state->debug_flags & 0x12) != 0x10) {
        inputs.dispatch_state->idle_timer_pending = true;
        inputs.idle_timer->setTimeoutMS(inputs.idle_delay_ms);
    }
}

void AGXG3TimestampEvent::free()
{
    if (source) {
        source->disable();
        inputs.accelerator->getWorkLoop()->removeEventSource(source);
        source->release();
        source = nullptr;
    }
}
