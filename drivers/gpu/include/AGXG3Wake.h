#ifndef A7_GPU_AGXG3_WAKE_H
#define A7_GPU_AGXG3_WAKE_H
#include "AGXG3EventMachine.h"
#include "AGXG3FirmwareRuntime.h"
#include <IOKit/IOTimerEventSource.h>

class AGXG3Accelerator;
struct AGXG3ChannelDispatchState;

/* The service owns these objects, initializes its timers/event
 * sources, and keeps all inputs live until GPU/fence users stop.
 */
struct AGXG3WakeInputs {
    AGXG3Accelerator *accelerator;
    IOService *provider;
    AGXG3FirmwareRuntime *runtime;
    const AGXG3Bus *bus;
    AGXG3EventMachineState *event_state;
    AGXG3ChannelDispatchState *dispatch_state;
    IOTimerEventSource *idle_timer;
    IOEventSource *driver_source;
    IOEventSource *family_source; // Original owner3224 firmware-fault worker, not a fence source.
    IOEventSource *interrupt_sources[5];
    UInt8 interrupt_kind;
    UInt8 enable_flagged_source;
    UInt32 interval_seconds;
};

/* Normal G3 wake/idle actions, event-source transition309 and power65 on13 APIs.
 * All operations run in the runtime's gate. wake follows a completed firmware
 * stop. stopFirmware clears the live marker.
 * The ready marker persists, exactly as in the donor. PM acknowledgement is
 * the native IOService operation, including the no-reboot branches.
 */
class AGXG3Wake {
    AGXG3WakeInputs inputs;
    UInt32 power_balance;
    UInt32 clock_failures;
    UInt32 power_failures;
    bool sources_enabled;
    UInt8 logged_transitions;
public:
    void configure(const AGXG3WakeInputs *);
    void resetPowerCounters() { power_balance = clock_failures = power_failures = 0; }
    void setPowerState(UInt32 state, bool forced = false);
    void setEventSources(bool enabled);
    IOReturn wake();
    /* IOService setPowerState155: byte request storage, native gate actions,
     * original acknowledgement and U32 microsecond response semantics.
     * Unlike wake/stopIfIdle this entry is called outside the runtime gate.
     */
    IOReturn requestPowerState(unsigned long, UInt8 *requestedPower);
    void completePowerOff(UInt8 *requestedPower);
    /* Normal gated idle/system-power action87449f0. requestedPower is the
     * service's live PM request byte, distinct from the actual power policy.
     * No stop or acknowledgement occurs until the original conditions pass.
     */
    void stopIfIdle(UInt32 idleRequest, UInt8 *requestedPower);
};
static_assert(sizeof(AGXG3WakeInputs) == 120, "borrowed source wake inputs");
static_assert(sizeof(AGXG3Wake) == 136, "source normal wake state");
#endif
