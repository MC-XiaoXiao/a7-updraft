#include "AGXG3FirmwareRecovery.h"
#include "AGXG3B0Accelerator.h"
#include <IOKit/IOLib.h>
#include <kern/debug.h>

void AGXG3FirmwareRecovery::configure(const AGXG3FirmwareRecoveryInputs *state,
    AGXG3FirmwareKick *kick)
{
    inputs = *state;
    recovering = false;
    kick->accelerator = this;
    kick->restart_uninitialized = restart;
}

void AGXG3FirmwareRecovery::restart(void *context)
{
    static_cast<AGXG3FirmwareRecovery *>(context)->restartUninitialized();
}

void AGXG3FirmwareRecovery::restartUninitialized()
{
    IOLog("Warning!! About to kick uninitialized GPU with idle poweroff disabled! Has sleep/wake yanked GPU power?\n");
    recovering = true;
    auto owner = inputs.accelerator;
    owner->prepareForFirmwareRestart(static_cast<IOAccelChannel2 *>(inputs.events->special_object));
    inputs.runtime->stopFirmware(inputs.bus,inputs.events->power_state,inputs.dispatch->debug_flags);
    owner->cyclePowerForFirmwareRestart();
    owner->resetForFirmwareRestart();
    inputs.reset_controller(inputs.controller_context);
    inputs.runtime->resetHardware(inputs.bus);
    if (!inputs.runtime->startFirmware(inputs.bus,inputs.interval_seconds))
        panic("AGXG3: Failed to restart the firmware");
    owner->signalFirmwareRestartComplete();
    recovering = false;
}
