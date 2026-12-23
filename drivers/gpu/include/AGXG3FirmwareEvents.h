#ifndef A7_GPU_AGXG3_FIRMWARE_EVENTS_H
#define A7_GPU_AGXG3_FIRMWARE_EVENTS_H

#include <IOKit/IOCommandGate.h>
#include <stdint.h>
#include "AGXG3Control.h"

/* GPU shared ring: read/write indices are 16 bytes apart; 256 records.
 * The remaining words are shared ABI storage, not host-private state.
 */
struct AGXG3FirmwareEventIndices {
    volatile uint32_t read;
    uint32_t reserved0[3];
    volatile uint32_t write;
    uint32_t reserved1[7];
};

struct AGXG3FirmwareEvent {
    uint32_t type;
    uint32_t words[10];
};

struct AGXG3FirmwareEventRing {
    AGXG3FirmwareEventIndices *indices;
    const AGXG3FirmwareEvent *records;
};

struct AGXG3FirmwareEventSink {
    void *context;
    void (*message)(void *context, const AGXG3FirmwareEvent *event);
};

struct AGXG3FirmwareAliveState {
    uint8_t ready;
    uint8_t alive;
    uint8_t waiting;
    uint32_t background_pc;
};

/* The owning accelerator supplies mapped shared storage and retains commandGate.
 * processMessages(), noteAlive() and waitUntilAlive() run under its work-loop
 * gate. The IOAccel backend handles every message other than the boot event.
 */
class AGXG3FirmwareEvents {
public:
    void init(IOCommandGate *commandGate, const AGXG3FirmwareEventRing *ring,
              const AGXG3FirmwareEventSink *sink);
    uint32_t processMessages();
    uint32_t processMessages(const AGXG3FirmwareEventSink *);
    bool hasPending() const {
        uint32_t write = ring.indices->write;
        return write != ring.indices->read;
    }
    void noteAlive(const AGXG3FirmwareEvent *event);
    bool waitUntilAlive(uint32_t intervalSeconds);
    /* Follows resetHardware and preparation of shared parameters. Releases
     * reset and succeeds only after the first firmware alive message arrives.
     */
    bool bootFirmware(const AGXG3Bus *bus, uint32_t intervalSeconds);
    const AGXG3FirmwareAliveState *aliveState() const;
    /* Final marker update after the caller has actually stopped firmware. */
    void clearAlive() { state.alive = 0; }

private:
    IOCommandGate *command_gate;
    AGXG3FirmwareEventRing ring;
    AGXG3FirmwareEventSink sink;
    AGXG3FirmwareAliveState state;
};

#endif
