#ifndef A7_GPU_TIMESTAMP_EVENT_H
#define A7_GPU_TIMESTAMP_EVENT_H
#include "AGXG3ChannelDispatch.h"

struct AGXG3TimestampEventInputs {
    AGXG3Accelerator *accelerator;
    AGXG3FirmwareRuntime *runtime;
    const AGXG3EventMachineState *event_state;
    AGXG3ChannelDispatchState *dispatch_state;
    IOTimerEventSource *idle_timer;
    // Low byte of the original normal startup configuration 0x0528.
    UInt8 idle_delay_ms = 40;
};

/* TimestampEvent is a provider-less interrupt source on the family loop.
 * Completion IRQs signal it; delivery takes the family lock before entering
 * the runtime gate. The service stops those producers before free().
 */
class AGXG3TimestampEvent {
    AGXG3TimestampEventInputs inputs;
    IOInterruptEventSource *source = nullptr;
    static void action(OSObject *, IOInterruptEventSource *, int);
    static IOReturn idleAction(OSObject *, void *, void *, void *, void *);
    void completed();
    void scheduleIdle();
public:
    bool init(const AGXG3TimestampEventInputs *);
    void free();
    IOInterruptEventSource *eventSource() const { return source; }
};
static_assert(sizeof(AGXG3TimestampEventInputs) == 48, "borrowed timestamp-event inputs");
static_assert(sizeof(AGXG3TimestampEvent) == 56, "owned timestamp completion event");
#endif
