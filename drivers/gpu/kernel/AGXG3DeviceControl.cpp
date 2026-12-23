/* AppleEmbeddedGPUDrivers 133.6 ring format, with the 158.9.8 slot result. */
#include "AGXG3DeviceControl.h"
#include <IOKit/IOLib.h>

void AGXG3DeviceControl::init(const AGXG3DeviceControlRing *storage)
{
    ring = *storage;
}

uint32_t AGXG3DeviceControl::readIndex() const
{
    return ring.indices->read;
}

IOReturn AGXG3DeviceControl::enqueueRecord(const AGXG3DeviceControlRecord *record, uint32_t *submittedSlot)
{
    while (static_cast<uint8_t>(ring.indices->write + 1) == ring.indices->read)
        IODelay(10);
    ring.records[ring.indices->write] = *record;
    *submittedSlot = ring.indices->write;
    __asm__ volatile("dmb ish" ::: "memory");
    ring.indices->write = static_cast<uint8_t>(ring.indices->write + 1);
    return kIOReturnSuccess;
}
