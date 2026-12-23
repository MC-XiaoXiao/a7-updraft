#include "AGXG3FirmwareEvents.h"
#include <kern/clock.h>
#include <kern/kern_types.h>
#include <IOKit/IOLib.h>

void AGXG3FirmwareEvents::init(IOCommandGate *commandGate, const AGXG3FirmwareEventRing *eventRing,
                               const AGXG3FirmwareEventSink *eventSink)
{
    command_gate = commandGate;
    ring = *eventRing;
    sink = *eventSink;
    state = {};
}

void AGXG3FirmwareEvents::noteAlive(const AGXG3FirmwareEvent *event)
{
    if (event->type == 0 && !state.alive) {
        state.background_pc = event->words[0];
        state.ready = 1;
        state.alive = 1;
        command_gate->commandWakeup(&state.alive, false);
    }
}

uint32_t AGXG3FirmwareEvents::processMessages()
{
    return processMessages(&sink);
}

uint32_t AGXG3FirmwareEvents::processMessages(const AGXG3FirmwareEventSink *consumer)
{
    uint32_t write = ring.indices->write;
    static bool reported = false;
    if (!reported) {
        reported = true;
        IOLog("AGXG3: First firmware event ring read=%u write=%u type=%u\n",
            ring.indices->read, write, ring.records[0].type);
    }
    uint32_t processed = 0;
    while (ring.indices->read != write) {
        const AGXG3FirmwareEvent *event = &ring.records[ring.indices->read];
        if (event->type == 0)
            noteAlive(event);
        else
            consumer->message(consumer->context, event);
        __asm__ volatile("dmb ish" ::: "memory");
        ring.indices->read = (uint8_t)(ring.indices->read + 1);
        ++processed;
    }
    return processed;
}

bool AGXG3FirmwareEvents::waitUntilAlive(uint32_t intervalSeconds)
{
    if (state.alive)
        return true;
    state.waiting = 1;
    uint32_t timeouts = 0;
    do {
        uint64_t deadline;
        clock_interval_to_deadline(intervalSeconds, 1000000000, &deadline);
        if (!timeouts)
            IOLog("AGXG3: Firmware alive sleep deadline=%llu\n", deadline);
        IOReturn result = command_gate->commandSleep(&state.alive, deadline, THREAD_UNINT);
        IOLog("AGXG3: Firmware alive sleep returned=%d alive=%u timeouts=%u ring=%u/%u type0=%u\n",
            result, state.alive, timeouts, ring.indices->read,
            ring.indices->write, ring.records[0].type);
        if (result != THREAD_AWAKENED) {
            if (result != THREAD_TIMED_OUT)
                return false;
            if (++timeouts >= 10)
                return false;
        }
    } while (!state.alive);
    state.waiting = 0;
    return true;
}

const AGXG3FirmwareAliveState *AGXG3FirmwareEvents::aliveState() const
{
    return &state;
}

bool AGXG3FirmwareEvents::bootFirmware(const AGXG3Bus *bus, uint32_t intervalSeconds)
{
    agxg3_release_firmware_reset(bus);
    IOLog("AGXG3: Firmware reset released\n");
    IOLog("AGXG3: META threads enable=%08x/%08x\n",
        agxg3_meta_read(bus, 0x4800000), agxg3_meta_read(bus, 0x4801000));
    IOLog("AGXG3: Firmware registers reset=%08x/%08x catalog=%08x/%08x meta=%08x irq=%08x idle=%08x\n",
        bus->read32(bus->context, 0x100), bus->read32(bus->context, 0x104),
        bus->read32(bus->context, 0x1200), bus->read32(bus->context, 0x1204),
        bus->read32(bus->context, 0xa18), bus->read32(bus->context, 0xac8),
        bus->read32(bus->context, 0x3c8));
    bool alive = waitUntilAlive(intervalSeconds);
    /* Original G3 BIF fault reader 16H88 0xfffffff008768128. Read while
     * the GPU domain is still on; these registers are not clear-on-read.
     */
    for (unsigned bank = 0; bank < 2; ++bank) {
        uint32_t status = 0x12b0 + bank * 16;
        uint32_t request = status + 8;
        uint32_t pending = 0x1350 + bank * 8;
        IOLog("AGXG3: Boot BIF%u MMU=%08x:%08x request=%08x:%08x pending=%08x:%08x\n",
            bank, bus->read32(bus->context, status + 4), bus->read32(bus->context, status),
            bus->read32(bus->context, request + 4), bus->read32(bus->context, request),
            bus->read32(bus->context, pending + 4), bus->read32(bus->context, pending));
    }
    return alive;
}
