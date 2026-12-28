#include "AGXG3FirmwareInterrupt.h"
#include "AGXG3FirmwareInterruptDispatch.h"
#include <libkern/c++/OSData.h>
#include <IOKit/IOService.h>

bool AGXG3FirmwareInterrupt::filter(OSObject *, IOFilterInterruptEventSource *)
{
    /* 16H88 AGXAccelerator G3 slot 305 accepts the interrupt unconditionally. */
    return true;
}

bool AGXG3FirmwareInterrupt::init(OSObject *owner, IOService *provider, IOWorkLoop *workLoop,
                                  AGXG3FirmwareInterruptDispatch *dispatcher)
{
    work_loop = workLoop;
    auto interrupts = OSDynamicCast(OSData, provider->getProperty("interrupts"));
    if (!interrupts)
        return false;
    unsigned total = interrupts->getLength() >> 2;
    // 16H88 08742f7c selects layouts 1, 4 and 5 for these five slots.
    if (total != 1 && total != 4 && total != 5)
        return false;
    for (source_count = 0; source_count < total; ++source_count) {
        auto source = IOFilterInterruptEventSource::filterInterruptEventSource(
            owner, AGXG3FirmwareInterruptDispatch::action, filter, provider, source_count);
        if (!source) {
            free();
            return false;
        }
        source->setRefcon(dispatcher);
        source->disable();
        if (work_loop->addEventSource(source) != kIOReturnSuccess) {
            source->release();
            free();
            return false;
        }
        sources[source_count] = source;
    }
    return true;
}

void AGXG3FirmwareInterrupt::quiesce()
{
    if (work_loop) {
        for (unsigned i = 0; i < source_count; ++i) {
            sources[i]->disable();
            work_loop->removeEventSource(sources[i]);
        }
        work_loop = nullptr;
    }
}

void AGXG3FirmwareInterrupt::free()
{
    quiesce();
    while (source_count)
        sources[--source_count]->release();
}
