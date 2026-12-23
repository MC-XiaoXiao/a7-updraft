#include "AGXG3Control.h"

void agxg3_bind_catalog(const AGXG3Bus *bus, uint16_t context, uint64_t physical_address)
{
    uint32_t offset = (uint16_t)(8u * context + 0x1200u) & 0xfff8u;
    bus->write64(bus->context, offset, physical_address);
}

/* Normal MMIO path from 16H88 0xfffffff00875eba8, also present in
 * 17H35 0xfffffff006894c40. Debug capture and host timestamp are not MMIO.
 */
void agxg3_reset_firmware(const AGXG3Bus *bus, uint64_t device_catalog_physical_address)
{
    bus->write64(bus->context, 0x100, UINT64_C(0xe7fffffffffc1d));
    bus->write64(bus->context, 0x100, UINT64_C(0xe7fe071ffffc1d));
    bus->write64(bus->context, 0x100, UINT64_C(0x100000000));
    bus->write32(bus->context, 0xbf8, 1);
    agxg3_bind_catalog(bus, 0, device_catalog_physical_address);
}

void agxg3_release_firmware_reset(const AGXG3Bus *bus)
{
    bus->write64(bus->context, 0x100, 0);
}

/* 16H88 AGXAcceleratorG3_B0 slot 272. Preserve read/write/delay order;
 * omit only the donor's filename and diagnostic formatting code.
 */
static int poll_slc(const AGXG3Bus *bus)
{
    uint32_t elapsed = 0;
    for (;;) {
        if ((bus->read32(bus->context, 0x3898) & 0xff) == 0xff)
            return 1;
        bus->delay_us(bus->context, 10);
        elapsed += 10;
        if (elapsed > 3000000)
            return 0;
    }
}

static int poll_bif(const AGXG3Bus *bus, uint32_t offset, uint32_t mask)
{
    if ((bus->read32(bus->context, offset) & mask) == 0)
        return 1;
    uint32_t elapsed = 10;
    for (;;) {
        bus->delay_us(bus->context, 10);
        if (elapsed > 3000000)
            return 0;
        elapsed += 10;
        if ((bus->read32(bus->context, offset) & mask) == 0)
            return 1;
    }
}

int agxg3_halt_firmware(const AGXG3Bus *bus, uint32_t flags)
{
    if ((flags & 3) == 0) {
        bus->write32(bus->context, 0x1340, 1);
        bus->write32(bus->context, 0x12a8, 8);
    }
    bus->delay_us(bus->context, 1);
    if (!poll_slc(bus))
        return 0;
    if (!poll_bif(bus, 0x1350, 0xff))
        return 0;
    if (!poll_bif(bus, 0x1338, 0xffff))
        return 0;
    if (!poll_bif(bus, 0x1358, 0xff))
        return 0;
    if (!poll_bif(bus, 0x1320, 0x7fffff))
        return 0;
    bus->delay_us(bus->context, 1);
    return poll_slc(bus);
}

/* 16H88 AGXMetaFirmware 0xfffffff0087616e8 / 0xfffffff00876193c. */
static void wait_meta_before(const AGXG3Bus *bus)
{
    uint32_t elapsed = 0;
    while ((bus->read32(bus->context, 0xa18) & 0x5000000) != 0x5000000) {
        bus->delay_us(bus->context, 10);
        elapsed += 10;
        if (elapsed > 100000)
            return;
    }
}

static void wait_meta_after(const AGXG3Bus *bus)
{
    if ((bus->read32(bus->context, 0xa18) & 0x5000000) == 0x5000000)
        return;
    uint32_t elapsed = 10;
    for (;;) {
        bus->delay_us(bus->context, 10);
        if (elapsed > 100000)
            return;
        elapsed += 10;
        if ((bus->read32(bus->context, 0xa18) & 0x5000000) == 0x5000000)
            return;
    }
}

void agxg3_meta_write(const AGXG3Bus *bus, uint32_t address, uint32_t value)
{
    wait_meta_before(bus);
    bus->write32(bus->context, 0xa10, address);
    bus->write32(bus->context, 0xa08, value);
}

uint32_t agxg3_meta_read(const AGXG3Bus *bus, uint32_t address)
{
    wait_meta_before(bus);
    bus->write32(bus->context, 0xa10, address | 1);
    wait_meta_after(bus);
    return bus->read32(bus->context, 0xa00);
}
