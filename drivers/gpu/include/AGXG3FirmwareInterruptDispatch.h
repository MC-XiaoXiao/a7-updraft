#ifndef A7_GPU_FIRMWARE_INTERRUPT_DISPATCH_H
#define A7_GPU_FIRMWARE_INTERRUPT_DISPATCH_H
#include "AGXG3FirmwareRuntime.h"
#include "AGXG3EventMachine.h"

class AGXG3Accelerator;

struct AGXG3FirmwareInterruptInputs {
    AGXG3Accelerator *accelerator;
    AGXG3FirmwareRuntime *runtime;
    const AGXG3Bus *bus;
    AGXG3EventMachineState *event_state;
    IOInterruptEventSource *completion_sources[3];
    AGXG3FirmwareEventSink other_messages;
};

/* Normal physical interrupt0 (or equivalent software index4), with optional
 * firmware interface, flagged source and debug capture absent. The service
 * owns all inputs, initializes diagnostics/PM first and installs this action
 * under the runtime gate. Other control-message types retain the supplied
 * backend; this class restores completion type1, not fault recovery.
 */
class AGXG3FirmwareInterruptDispatch {
    AGXG3FirmwareInterruptInputs inputs;
    struct Messages {
        AGXG3FirmwareInterruptDispatch *dispatcher;
        bool completion_seen;
    };
    static void action(OSObject *, IOInterruptEventSource *, int);
    static void message(void *, const AGXG3FirmwareEvent *);
    void completedChannels(const AGXG3FirmwareEvent *);
public:
    void configure(const AGXG3FirmwareInterruptInputs *);
    void processInterrupt();
};
static_assert(sizeof(AGXG3FirmwareInterruptInputs) == 72, "borrowed normal IRQ inputs");
static_assert(sizeof(AGXG3FirmwareInterruptDispatch) == 72, "source normal IRQ dispatcher");
#endif
