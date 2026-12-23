#include "AGXG3NativeBus.h"
#include <IOKit/IOLib.h>

static uint32_t read32(void *context, uint32_t offset)
{
    return *reinterpret_cast<volatile uint32_t *>(static_cast<unsigned char *>(context) + offset);
}

static void write32(void *context, uint32_t offset, uint32_t value)
{
    *reinterpret_cast<volatile uint32_t *>(static_cast<unsigned char *>(context) + offset) = value;
}

static void write64(void *context, uint32_t offset, uint64_t value)
{
    *reinterpret_cast<volatile uint64_t *>(static_cast<unsigned char *>(context) + offset) = value;
}

static void delay_us(void *, uint32_t usecs)
{
    IODelay(usecs);
}

AGXG3Bus agxg3_native_bus(IOMemoryMap *mapping)
{
    AGXG3Bus bus = {reinterpret_cast<void *>(mapping->getVirtualAddress()), read32, write32, delay_us, write64};
    return bus;
}
