/* Original G3 idle/drain/statistics callbacks, on13 event APIs. */
#include "AGXG3ServiceTimers.h"
#include "AGXG3Accelerator.h"
#include <kern/debug.h>
#include <mach/mach_time.h>

bool AGXG3ServiceTimers::init(const AGXG3ServiceTimerInputs *value)
{
    inputs = *value;
    if ((inputs.state->debug_flags & 0x12) != 0x10) {
        idle_timer = IOTimerEventSource::timerEventSource(inputs.accelerator, idleAction);
        if (!idle_timer)
            return false;
        idle_timer->setRefcon(this);
        if (inputs.work_loop->addEventSource(idle_timer)) {
            idle_timer->release();
            idle_timer = nullptr;
            return false;
        }
        inputs.state->idle_timer_pending = false;
    }
    drain_timer = IOTimerEventSource::timerEventSource(inputs.accelerator, drainAction);
    if (!drain_timer)
        return false;
    drain_timer->setRefcon(this);
    if (inputs.work_loop->addEventSource(drain_timer)) {
        drain_timer->release();
        drain_timer = nullptr;
        return false;
    }
    inputs.drain->pending = false;
    return true;
}

void AGXG3ServiceTimers::idleAction(OSObject *, IOTimerEventSource *sender)
{
    static_cast<AGXG3ServiceTimers *>(sender->getRefcon())->idleFired();
}

void AGXG3ServiceTimers::drainAction(OSObject *, IOTimerEventSource *sender)
{
    static_cast<AGXG3ServiceTimers *>(sender->getRefcon())->drainFired();
}

bool AGXG3ServiceTimers::initStatistics()
{
    inputs.state->statistics_timer_pending = false;
    statistics_timer = IOTimerEventSource::timerEventSource(inputs.accelerator, statisticsAction);
    if (!statistics_timer)
        return false;
    statistics_timer->setRefcon(this);
    if (inputs.accelerator->getWorkLoop()->addEventSource(statistics_timer)) {
        statistics_timer->release();
        statistics_timer = nullptr;
        return false;
    }
    return true;
}

void AGXG3ServiceTimers::statisticsAction(OSObject *, IOTimerEventSource *sender)
{
    static_cast<AGXG3ServiceTimers *>(sender->getRefcon())->statisticsFired();
}

void AGXG3ServiceTimers::statisticsFired()
{
    inputs.accelerator->lockFamilyAccess();
    UInt64 now = mach_absolute_time();
    if (inputs.accelerator->parameterRegistry()->shrink(now))
        statistics_timer->setTimeoutMS(1000);
    else
        inputs.state->statistics_timer_pending = false;
    inputs.accelerator->unlockFamilyAccess();
}

void AGXG3ServiceTimers::idleFired()
{
    if (!inputs.state->idle_timer_pending)
        return;
    if (inputs.accelerator->eventMachine()->allEventsComplete()) {
        if (inputs.accelerator->idlePowerOff()) {
            if (!inputs.runtime->hardwareIdle(inputs.bus)) {
                idle_timer->setTimeoutMS(inputs.idle_delay_ms);
                return;
            }
            inputs.accelerator->stopForIdle();
        } else {
            panic("AGXMetaFirmware::setGFXDeviceBusy(bool): Unimplemented");
        }
    }
    inputs.state->idle_timer_pending = false;
}

void AGXG3ServiceTimers::drainFired()
{
    if (!inputs.drain->pending)
        return;
    if (!inputs.runtime->hasPendingFirmwareEvents()
        && inputs.accelerator->eventMachine()->allEventsComplete()) {
        inputs.drain->busy = false;
        inputs.runtime->commandGate()->commandWakeup(&inputs.drain->busy, false);
    }
    inputs.drain->pending = false;
}

void AGXG3ServiceTimers::free()
{
    if (statistics_timer) {
        inputs.state->statistics_timer_pending = false;
        statistics_timer->disable();
        inputs.accelerator->getWorkLoop()->removeEventSource(statistics_timer);
        statistics_timer->release();
        statistics_timer = nullptr;
    }
    if (idle_timer) {
        inputs.state->idle_timer_pending = false;
        idle_timer->disable();
        inputs.work_loop->removeEventSource(idle_timer);
        idle_timer->release();
        idle_timer = nullptr;
    }
    if (drain_timer) {
        inputs.drain->pending = false;
        drain_timer->disable();
        inputs.work_loop->removeEventSource(drain_timer);
        drain_timer->release();
        drain_timer = nullptr;
    }
}
