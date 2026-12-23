#ifndef A7_GPU_AGXG3_FIRMWARE_KICK_H
#define A7_GPU_AGXG3_FIRMWARE_KICK_H

#include "AGXG3Control.h"

/* Live inputs supplied under the accelerator's work-loop gate. fender is null
 * when the original GPC/Fender helper is absent. gpc_enabled is the helper's
 * runtime state, not the device-tree configuration flag. The owning IOAccel
 * backend must provide its full restart path; a no-op is not a recovery.
 * idle_poweroff carries bit 0 of the accelerator power flags, as in G3.
 */
struct AGXG3FirmwareKick {
    const AGXG3Bus *gpu;
    const AGXG3Bus *fender;
    void *accelerator; // Opaque restart context; the full recovery backend may own it.
    void (*restart_uninitialized)(void *accelerator);
    uint8_t gpc_enabled;
    uint8_t idle_poweroff;
};

/* Follows successful firmware-alive waiting and publication of shared data.
 * Performs the original G3 Fender checks and MTS_SCHEDULE write. It does not
 * wait for command consumption or execution completion.
 */
void agxg3_kick_firmware(const AGXG3FirmwareKick *kick);

#endif
