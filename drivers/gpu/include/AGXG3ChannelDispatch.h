#ifndef A7_GPU_AGXG3_CHANNEL_DISPATCH_H
#define A7_GPU_AGXG3_CHANNEL_DISPATCH_H
#include "AGXG3Fence.h"
#include "AGXG3FirmwareRuntime.h"
#include "AGXG3EventMachine.h"
#include <IOKit/IOTimerEventSource.h>

class AGXG3Accelerator;
class AGXG3Channel;
class AGXG3Wake;

struct AGXG3ChannelDispatchState {
    UInt8 debug_flags;
    bool idle_timer_pending;
    bool statistics_timer_pending;
    bool firmware_busy;
};

/* All objects remain live until channel/fence producers and callbacks stop.
 * The wake object performs the normal power/reset/boot/event-source sequence.
 */
struct AGXG3ChannelDispatchInputs {
    AGXG3Accelerator *accelerator;
    AGXG3FirmwareRuntime *runtime;
    const AGXG3FirmwareKick *kick;
    AGXG3ChannelDispatchState *state;
    const AGXG3EventMachineState *event_state;
    IOTimerEventSource *idle_timer;
    IOTimerEventSource *statistics_timer;
    AGXG3Wake *wake;
    UInt32 interval_seconds;
};

/* Common A7 TA/3D/CL dispatch wrappers on13 timers and firmware transport.
 * configure copies the inputs and installs this production fence endpoint.
 * submit runs inside the runtime's gate, as do the original wrappers.
 */
class AGXG3ChannelDispatch {
    AGXG3ChannelDispatchInputs inputs;
    static void dispatch(void *, AGXG3FenceChannel *, UInt32 write);
public:
    void configure(const AGXG3ChannelDispatchInputs *, UInt32 stream, UInt32 fenceMode);
    void prepareSubmission();
    IOReturn submit(AGXG3Channel *, UInt32 write);
};
static_assert(sizeof(AGXG3ChannelDispatchState) == 4, "source dispatch flags");
static_assert(sizeof(AGXG3ChannelDispatchInputs) == 72, "borrowed native dispatch inputs");
static_assert(sizeof(AGXG3ChannelDispatch) == 72, "source dispatch endpoint");
#endif
