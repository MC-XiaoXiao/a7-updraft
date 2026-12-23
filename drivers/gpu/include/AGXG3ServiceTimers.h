#ifndef A7_GPU_SERVICE_TIMERS_H
#define A7_GPU_SERVICE_TIMERS_H
#include "AGXG3ChannelDispatch.h"

struct AGXG3CommandDrainState {
    bool pending;
    bool busy;
};

struct AGXG3ServiceTimerInputs {
    AGXG3Accelerator *accelerator;
    AGXG3FirmwareRuntime *runtime;
    const AGXG3Bus *bus;
    AGXG3ChannelDispatchState *state;
    AGXG3CommandDrainState *drain;
    IOWorkLoop *work_loop;
    // Original G3 normal configuration writes the high byte of 0x0528 here.
    UInt8 idle_delay_ms = 5;
};

/* Derived service timers. Idle/drain use the runtime work loop; statistics
 * uses the accelerator's family work loop and visits its live manager queue.
 * DrainCommandTimer remains independent of statistics and firmware busy.
 * The service keeps inputs live, serializes callbacks with firmware/dispatch,
 * and stops producers before free(). Failed init may leave the first timer
 * owned; free handles that state.
 * Creation does not arm a timeout or manufacture pending/busy state.
 */
class AGXG3ServiceTimers {
    AGXG3ServiceTimerInputs inputs;
    IOTimerEventSource *idle_timer = nullptr;
    IOTimerEventSource *drain_timer = nullptr;
    IOTimerEventSource *statistics_timer = nullptr;
    static void idleAction(OSObject *, IOTimerEventSource *);
    static void drainAction(OSObject *, IOTimerEventSource *);
    static void statisticsAction(OSObject *, IOTimerEventSource *);
    void idleFired();
    void drainFired();
    void statisticsFired();
public:
    bool init(const AGXG3ServiceTimerInputs *);
    /* The original start creates this later, on the family work loop. */
    bool initStatistics();
    void free();
    IOTimerEventSource *idleTimer() const { return idle_timer; }
    IOTimerEventSource *drainTimer() const { return drain_timer; }
    IOTimerEventSource *statisticsTimer() const { return statistics_timer; }
};
static_assert(sizeof(AGXG3CommandDrainState) == 2, "independent command drain state");
static_assert(sizeof(AGXG3ServiceTimerInputs) == 56, "borrowed service timer inputs");
static_assert(sizeof(AGXG3ServiceTimers) == 80, "owned idle, drain and statistics timers");
#endif
