#ifndef A7_GPU_FIRMWARE_INTERRUPT_DISPATCH_H
#define A7_GPU_FIRMWARE_INTERRUPT_DISPATCH_H
#include "AGXG3FirmwareRuntime.h"
#if AGX_IOGPU_FAMILY
class AGXG3FirmwareInterruptDispatch {
public:
    static void action(OSObject *, IOInterruptEventSource *, int);
};
#else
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

class AGXG3FirmwareInterruptDispatch {
    AGXG3FirmwareInterruptInputs inputs;
    struct Messages {
        AGXG3FirmwareInterruptDispatch *dispatcher;
        bool completion_seen;
    };
    static void message(void *, const AGXG3FirmwareEvent *);
    void completedChannels(const AGXG3FirmwareEvent *);
public:
    static void action(OSObject *, IOInterruptEventSource *, int);
    void configure(const AGXG3FirmwareInterruptInputs *);
    void processInterrupt(int index);
};
static_assert(sizeof(AGXG3FirmwareInterruptInputs) == 72, "borrowed normal IRQ inputs");
static_assert(sizeof(AGXG3FirmwareInterruptDispatch) == 72, "source normal IRQ dispatcher");
#endif
#endif
