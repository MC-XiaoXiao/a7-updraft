#include "AGXG3FirmwareInterrupt.h"
#include "AGXG3FirmwareEvents.h"

bool AGXG3FirmwareInterrupt::filter(OSObject *, IOFilterInterruptEventSource *)
{
    /* 16H88 AGXAccelerator G3 slot 305 accepts the interrupt unconditionally. */
    return true;
}

void AGXG3FirmwareInterrupt::action(OSObject *, IOInterruptEventSource *sender, int)
{
    auto *interrupt = static_cast<AGXG3FirmwareInterrupt *>(sender->getRefcon());
    interrupt->firmware_events->processMessages();
}

bool AGXG3FirmwareInterrupt::init(OSObject *owner, IOService *provider, IOWorkLoop *workLoop,
                                  AGXG3FirmwareEvents *events, bool enableImmediately)
{
    work_loop = workLoop;
    firmware_events = events;
    source = IOFilterInterruptEventSource::filterInterruptEventSource(owner, action, filter, provider, 0);
    if (!source)
        return false;
    source->setRefcon(this);
    if (!enableImmediately)
        source->disable();
    if (work_loop->addEventSource(source) != kIOReturnSuccess) {
        source->release();
        source = nullptr;
        return false;
    }
    if (enableImmediately)
        source->enable();
    return true;
}

void AGXG3FirmwareInterrupt::quiesce()
{
    if (source && work_loop) {
        source->disable();
        work_loop->removeEventSource(source);
        work_loop = nullptr;
    }
}

void AGXG3FirmwareInterrupt::free()
{
    quiesce();
    if (source) { source->release(); source = nullptr; }
}

void AGXG3FirmwareInterrupt::setAction(IOInterruptEventSource::Action handler, void *refcon)
{
    source->setRefcon(refcon);
    source->setAction(reinterpret_cast<IOEventSource::Action>(handler));
}
