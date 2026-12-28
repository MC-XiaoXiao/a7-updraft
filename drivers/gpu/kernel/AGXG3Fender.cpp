// 16H88 AGXFenderG3, vtable 0758d290. Writes are flushed at the same register.
#include "AGXG3Fender.h"
#include <IOKit/IOLib.h>
#include <kern/debug.h>

void AGXG3Fender::write(uint32_t offset, uint32_t value)
{
    bus->write32(bus->context, offset, value);
    (void)read(offset);
}

void AGXG3Fender::init(const AGXG3Bus *registers)
{
    bus = registers;
    powered = false;
    requested_state = 0;
    resetScript();
}

void AGXG3Fender::requestPerformanceState(uint32_t state)
{
    uint32_t elapsed = 0;
    while (read(0x1000) & 0x10) {
        bus->delay_us(bus->context, 10);
        elapsed += 10;
        if (elapsed >= 30000001) {
            IOLog("AGXG3: GPC transition timed out (%#x)\n", read(0x1000));
            panic("Unable to change GPC performance state!");
        }
    }
    write(0x1000, state | 0x10);
    requested_state = state;
}

uint32_t AGXG3Fender::performanceState() const
{
    return powered ? read(0x1000) & 0xf : 0;
}

void AGXG3Fender::setPowerInterruptEnable(uint32_t mode)
{
    uint32_t old = read(0x10);
    write(0x10, mode == 3 ? 0 : old | (1u << mode));
}

void AGXG3Fender::ackPowerInterrupt()
{
    if (powered) {
        uint32_t status = interruptStatus();
        if (status)
            write(0x14, status & 7);
    }
}

void AGXG3Fender::setPowered(bool state)
{
    if (powered != state)
        powered = state;
}

void AGXG3Fender::setPerformanceOverride(uint32_t value)
{
    write(0x20000, value << 5);
    if (!value)
        return;
    uint32_t elapsed = 0;
    while (!(read(0x20000) & 0x20)) {
        bus->delay_us(bus->context, 10);
        elapsed += 10;
        if (elapsed > 30000000) {
            IOLog("AGXG3: GPC override timed out (%#x)\n", read(0x20000));
            return;
        }
    }
    elapsed = 0;
    while (read(0x1000) & 0x10) {
        bus->delay_us(bus->context, 10);
        elapsed += 10;
        if (elapsed > 30000000) {
            IOLog("AGXG3: GPC override transition timed out (%#x)\n", read(0x1000));
            return;
        }
    }
}

bool AGXG3Fender::hardwareIdle() const
{
    __asm__ volatile("dmb ish" ::: "memory");
    if ((sleepControl() & 0x60000000) != 0x60000000)
        return false;
    uint32_t elapsed = 0;
    while (read(0x1000) & 0x10) {
        bus->delay_us(bus->context, 10);
        elapsed += 10;
        if (elapsed > 30000000) {
            IOLog("AGXG3: GPC transition timed out (%#x)\n", read(0x1000));
            panic("GPC state transition is stuck!");
        }
    }
    return !performanceState() && read(8) == 0;
}

bool AGXG3Fender::isStableOff() const
{
    return hardwareIdle() || (!performanceState() && (sleepControl() >> 30) == 1);
}

void AGXG3Fender::emit32(uint32_t value)
{
    write(script_offset, value);
    script_offset += 4;
}

void AGXG3Fender::emitWrite32(uint32_t reg, uint32_t value, uint8_t tag)
{
    emit32((reg & 0xff00ffff) | (uint32_t(tag) << 16));
    emit32(value);
}

void AGXG3Fender::emitWrite64(uint32_t reg, uint64_t value, uint8_t tag)
{
    emit32(reg + 4);
    emit32(uint32_t(value >> 32));
    emitWrite32(reg, uint32_t(value), tag);
}
