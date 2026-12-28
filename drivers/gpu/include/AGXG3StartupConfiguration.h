#ifndef A7_GPU_G3_STARTUP_CONFIGURATION_H
#define A7_GPU_G3_STARTUP_CONFIGURATION_H
#include "AGXG3PlatformDevice.h"
#include "AGXG3StartupPerformance.h"
#include "AGXG3Control.h"

/* Normal A7/B0 configuration. Registers and performance states come from the
 * live device. Debug boot-argument overrides remain separate from this path. */
class AGXG3StartupConfiguration {
    AGXG3PlatformConfig platform = {};
    AGXG3PowerConfig power = {};
    AGXG3PowerModel model = {};
    AGXG3PerformanceConfig performance = {};
    UInt8 hardware_information[80] = {};
public:
    static bool readHardwareInformation(const AGXG3Bus *, void *);
    bool init(IOService *, const AGXG3PlatformDevice *, const UInt32 *);
    AGXG3PlatformConfig *platformConfiguration() { return &platform; }
    AGXG3PowerConfig *powerConfiguration() { return &power; }
    const AGXG3PowerConfig *powerConfiguration() const { return &power; }
    const AGXG3PowerModel *powerModel() const { return &model; }
    const AGXG3PerformanceConfig *performanceConfiguration() const { return &performance; }
    const void *hardwareInformation() const { return hardware_information; }
};
#endif
