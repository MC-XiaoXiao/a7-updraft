#ifndef A7_GPU_AGXG3_PLATFORM_POWER_H
#define A7_GPU_AGXG3_PLATFORM_POWER_H

#include "AGXG3Control.h"
#include <IOKit/IOService.h>

class AGXG3PlatformDevice;

/* Normal G3 firmware-mode ProbeConfig start/stop. Borrows the AppleARMIODevice provider and
 * platform maps. Native provider resolves clock/power index zero through its
 * own device-tree gate arrays. Stop GPU users before stop(), then release
 * platform mappings. No new timeout or gate-result policy is added.
 */
class AGXG3PlatformPower {
public:
    void init(IOService *provider, const AGXG3PlatformDevice *platform);
    void start();
    void stop();
    bool started() const;

private:
    IOService *device;
    AGXG3Bus fender_bus;
    uint8_t configuration_flags;
    bool is_started;
};

#endif
