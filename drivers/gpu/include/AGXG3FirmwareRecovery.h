#ifndef A7_GPU_G3_FIRMWARE_RECOVERY_H
#define A7_GPU_G3_FIRMWARE_RECOVERY_H
#include "AGXG3FirmwareKick.h"
#include "AGXG3FirmwareRuntime.h"
#include "AGXG3EventMachine.h"
#include "AGXG3ChannelDispatch.h"
class AGXG3B0Accelerator;

struct AGXG3FirmwareRecoveryInputs {
    AGXG3B0Accelerator *accelerator;
    AGXG3FirmwareRuntime *runtime;
    const AGXG3Bus *bus;
    AGXG3EventMachineState *events;
    AGXG3ChannelDispatchState *dispatch;
    UInt32 interval_seconds;
    void *controller_context;
    void (*reset_controller)(void *);
};

// Complete A7 uninitialized-kick recovery. The service owns this backend and
// its bound kick through all producers. Called under the existing runtime gate;
// firmware diagnostics, native family sources and wake backend must be live.
class AGXG3FirmwareRecovery {
    AGXG3FirmwareRecoveryInputs inputs = {};
    bool recovering = false;
    static void restart(void *context);
public:
    void configure(const AGXG3FirmwareRecoveryInputs *, AGXG3FirmwareKick *);
    bool inProgress() const { return recovering; }
    void restartUninitialized();
};
#endif
