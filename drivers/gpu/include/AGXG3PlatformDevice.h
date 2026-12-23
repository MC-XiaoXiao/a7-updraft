#ifndef A7_GPU_AGXG3_PLATFORM_DEVICE_H
#define A7_GPU_AGXG3_PLATFORM_DEVICE_H

#include "AGXG3Platform.h"
#include <IOKit/IOService.h>
#include <IOKit/IOMemoryDescriptor.h>

struct AGXG3SoftwareInterrupt {
    uint64_t address;
    uint64_t word8;
    uint32_t word16;
};

/* Normal G3 provider-resource acquisition, without debug boot-arg overrides.
 * The provider supplies the original supported 1..4 device-memory layouts.
 * Its descriptors remain provider-owned; this object owns only CPU mappings.
 * Keep it alive through MMIO/firmware use, then stop users before free().
 */
class AGXG3PlatformDevice {
public:
    bool init(IOService *provider);
    void free();
    IOMemoryMap *gpuMapping() const;
    IOMemoryMap *fenderMapping() const;
    const AGXG3RegisterRegion *registerRegions() const;
    uint8_t configurationFlags() const;
    const AGXG3SoftwareInterrupt *softwareInterrupt() const;
    void bindPlatform(AGXG3PlatformConfig *platform) const;

private:
    IOMemoryMap *gpu_mapping;
    IOMemoryMap *fender_mapping;
    AGXG3RegisterRegion register_regions[12];
    AGXG3SoftwareInterrupt software_interrupt;
    uint8_t configuration_flags;
};

#endif
