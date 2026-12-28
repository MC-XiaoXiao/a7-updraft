#include "AGXG3PlatformDevice.h"
#include "AGXG3NativeProperties.h"
#include <IOKit/IODeviceMemory.h>
#include <IOKit/IOLib.h>
#include <libkern/c++/OSData.h>
#include <mach/vm_param.h>

bool AGXG3PlatformDevice::init(IOService *provider)
{
    gpu_mapping = fender_mapping = nullptr;
    AGXG3PropertyReader reader;
    agxg3_native_property_reader(provider, &reader);
    uint32_t modelSlow = 0, noGPC = 0, hasKF = 0;
    reader.read_u32(reader.context, "model-slow", &modelSlow);
    reader.read_u32(reader.context, "no-gpc", &noGPC);
    reader.read_u32(reader.context, "has-kf", &hasKF);
    /* ProbeConfig::readDeviceTree selects these G3 layouts. 255 is the
     * original absent index; count==3 with KF uses the final layout.
     */
    static const uint8_t indices[5][3] = {
        {0, 255, 255}, {0, 1, 255}, {0, 1, 2}, {1, 2, 3}, {1, 2, 255}
    };
    unsigned count = provider->getDeviceMemoryCount();
    if (count < 1 || count > 4)
        return false;
    const uint8_t *selected = indices[count == 3 && hasKF ? 4 : count - 1];
    bool useGPC = !noGPC;
    bool startFender = selected[1] != 255 && (hasKF || useGPC);
    configuration_flags = 1 | (useGPC << 1) | (startFender << 2)
        | ((hasKF != 0) << 3) | ((modelSlow != 0) << 4);
    uint64_t physical[3] = {};
    for (unsigned i = 0; i < 3; ++i) {
        if (selected[i] != 255)
            physical[i] = provider->getDeviceMemoryWithIndex(selected[i])->getPhysicalAddress();
    }
    gpu_mapping = provider->mapDeviceMemoryWithIndex(selected[0], 0);
    if (!gpu_mapping)
        return false;
    if (startFender) {
        fender_mapping = provider->mapDeviceMemoryWithIndex(selected[1], 0);
        if (!fender_mapping) {
            free();
            return false;
        }
    }
    IOLog("AGXG3: Platform registers flags=%02x GPU=%llx/%p Fender=%llx/%p\n",
        configuration_flags, physical[0], reinterpret_cast<void *>(gpu_mapping->getVirtualAddress()),
        physical[1], fender_mapping ? reinterpret_cast<void *>(fender_mapping->getVirtualAddress()) : nullptr);
    /* G3 requires this property. Stock accepts its 20-byte legacy form or
     * selects the second tuple when more than 39 bytes are present.
     */
    auto *data = OSDynamicCast(OSData, provider->getProperty("meta-sw-interrupt"));
    if (!data || data->getLength() < 20) {
        free();
        return false;
    }
    const auto *bytes = static_cast<const uint8_t *>(data->getBytesNoCopy());
    if (data->getLength() > 39)
        bytes += 20;
    __builtin_memcpy(&software_interrupt, bytes, 20);
    uint64_t pageMask = ~(uint64_t(page_size) - 1);
    bzero(register_regions, sizeof(register_regions));
    register_regions[0] = {physical[1], 0x5000};
    register_regions[1] = {UINT64_C(0x20e101000) & pageMask, uint32_t(page_size)};
    register_regions[2] = {software_interrupt.address & pageMask, uint32_t(page_size)};
    register_regions[3] = {physical[0], 0x20000};
    if (physical[2])
        register_regions[4] = {physical[2] & pageMask, uint32_t(page_size)};
    return true;
}

void AGXG3PlatformDevice::free()
{
    if (fender_mapping) {
        fender_mapping->release();
        fender_mapping = nullptr;
    }
    if (gpu_mapping) {
        gpu_mapping->release();
        gpu_mapping = nullptr;
    }
}

IOMemoryMap *AGXG3PlatformDevice::gpuMapping() const { return gpu_mapping; }
IOMemoryMap *AGXG3PlatformDevice::fenderMapping() const { return fender_mapping; }
const AGXG3RegisterRegion *AGXG3PlatformDevice::registerRegions() const { return register_regions; }
uint8_t AGXG3PlatformDevice::configurationFlags() const { return configuration_flags; }
const AGXG3SoftwareInterrupt *AGXG3PlatformDevice::softwareInterrupt() const { return &software_interrupt; }

void AGXG3PlatformDevice::bindPlatform(AGXG3PlatformConfig *platform) const
{
    __builtin_memcpy(platform->register_regions, register_regions, sizeof(register_regions));
    platform->register_offset_source = uint32_t(software_interrupt.address);
    platform->meta_word1176 = software_interrupt.word16;
    platform->meta_word1180 = 0x1020u & uint32_t(page_size - 1);
    platform->use_gpc = (configuration_flags >> 1) & 1;
    platform->model_slow = (configuration_flags >> 4) & 1;
    platform->meta_feature676 = register_regions[4].length != 0;
}
