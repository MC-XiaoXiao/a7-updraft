#include "AGXG3IOGPU.h"
#include <IOKit/IOPlatformExpert.h>
#include <string.h>

OSDefineMetaClassAndStructors(AGXG3DeviceUserClient, IOGPUDeviceUserClient)

IOGPUDeviceUserClient *AGXAcceleratorG3_B0::newDeviceUserClient() { return new AGXG3DeviceUserClient; }

AGXAcceleratorG3_B0 *AGXG3DeviceUserClient::accelerator()
{
    return gpuField<AGXAcceleratorG3_B0 *>(this, AGX_CLIENT_GPU);
}

IOExternalMethod *AGXG3DeviceUserClient::getTargetAndMethodForIndex(IOService **target, UInt32 index)
{
    // AGXDeviceUserClient[182] indexes the virtual queries starting at slot 189.
#if AGX_IOGPU_DARWIN23
    constexpr UInt32 legacyBytes = AGX_PRIVATE_0_OUTPUT_BYTES;
    constexpr UInt32 hardwareBytes = AGX_PRIVATE_1_OUTPUT_BYTES;
#else
    constexpr UInt32 legacyBytes = 120, hardwareBytes = 128;
#endif
    static IOExternalMethod queries[] = {
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::getLegacyInformation), kIOUCStructIStructO, 0, legacyBytes},
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::getHardwareInformation), kIOUCStructIStructO, 0, hardwareBytes},
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::getDriverInformation), kIOUCStructIStructO, 0, 456},
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::getExtraInformation), kIOUCStructIStructO, 0, 32},
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::getInformation4), kIOUCStructIStructO, 0, 16},
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::getInformation6), kIOUCStructIStructO, 0, 8},
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::getInformation10), kIOUCStructIStructO, 0, 16},
#if AGX_IOGPU_DARWIN23
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::unsupportedRequest), kIOUCStructIStructO,
         AGX_PRIVATE_11_INPUT_BYTES, AGX_PRIVATE_11_OUTPUT_BYTES},
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::unsupportedRequest), kIOUCStructIStructO,
         AGX_PRIVATE_12_INPUT_BYTES, AGX_PRIVATE_12_OUTPUT_BYTES},
        {nullptr, static_cast<IOMethod>(&AGXG3DeviceUserClient::getInformation15), kIOUCStructIStructO, 0, AGX_PRIVATE_15_OUTPUT_BYTES},
#endif
    };
    *target = this;
    UInt32 selector = index - AGX_DEVICE_PRIVATE_SELECTOR;
    if (selector < 5) return queries + selector;
    if (selector == 6) return queries + 5;
    if (selector == 10) return queries + 6;
#if AGX_IOGPU_DARWIN23
    if (selector == 11 || selector == 12) return queries + (selector - 4);
    if (selector == 15) return queries + 9;
#endif
    return IOUserClient::getTargetAndMethodForIndex(target, index);
}

IOReturn AGXG3DeviceUserClient::getLegacyInformation(void *output, void *, void *, void *, void *, void *)
{
    memcpy(output, accelerator()->hardware, sizeof(accelerator()->hardware));
    return kIOReturnSuccess;
}

IOReturn AGXG3DeviceUserClient::getHardwareInformation(void *output, void *, void *, void *, void *, void *)
{
    auto owner = accelerator();
    auto bytes = static_cast<UInt8 *>(output);
#if AGX_IOGPU_DARWIN23
    memcpy(bytes, owner->hardware, AGX_HARDWARE_LAST_WORD + sizeof(UInt32));
    gpuField<UInt32>(bytes, AGX_HARDWARE_PAGE_KB) = (1u << AGXG3FirmwareResources::normalOptions()->gpu_page_shift) >> 10;
    bytes[AGX_HARDWARE_MODE] = 0;
    bytes[AGX_HARDWARE_CONFIG_1] = (owner->device.configurationFlags() >> 1) & 1;
    bytes[AGX_HARDWARE_CONFIG_3] = (owner->device.configurationFlags() >> 3) & 1;
#else
    memcpy(bytes, owner->hardware, 115);
    gpuField<UInt32>(bytes, 120) = (1u << AGXG3FirmwareResources::normalOptions()->gpu_page_shift) >> 10;
    bytes[124] = 0;
    bytes[125] = (owner->device.configurationFlags() >> 1) & 1;
    bytes[127] = (owner->device.configurationFlags() >> 3) & 1;
#endif
    return kIOReturnSuccess;
}

IOReturn AGXG3DeviceUserClient::getDriverInformation(void *output, void *, void *, void *, void *, void *)
{
    auto bytes = static_cast<char *>(output);
    gpuField<UInt64>(bytes, 0) = 0;
    strlcpy(bytes + 40, "", 96);
    strlcpy(bytes + 8, "", 32);
    strlcpy(bytes + 136, "", 32);
    strlcpy(bytes + 168, "", 32);
    strlcpy(bytes + 200, __DATE__ " " __TIME__, 32);
    memcpy(bytes + 232, "release", 8);
    auto platform = IOService::getPlatform();
    auto entry = platform ? OSDynamicCast(IORegistryEntry, platform->getProvider()) : nullptr;
    strlcpy(bytes + 424, entry ? entry->getName() : "Unknown", 32);
    return kIOReturnSuccess;
}

// AGXDeviceUserClient[192..194] all return zero without writing the output.
IOReturn AGXG3DeviceUserClient::getExtraInformation(void *, void *, void *, void *, void *, void *)
{
    return kIOReturnSuccess;
}

IOReturn AGXG3DeviceUserClient::getInformation4(void *, void *, void *, void *, void *, void *)
{
    return kIOReturnSuccess;
}

IOReturn AGXG3DeviceUserClient::getInformation6(void *, void *, void *, void *, void *, void *)
{
    return kIOReturnSuccess;
}

IOReturn AGXG3DeviceUserClient::getInformation10(void *output, void *, void *, void *, void *, void *)
{
    gpuField<UInt64>(output, 0) = gpuField<UInt64>(output, 8) = UINT64_C(0x100000000);
    return kIOReturnSuccess;
}

#if AGX_IOGPU_DARWIN23
static_assert(sizeof(AGXG3DeviceUserClient) == AGX_AGXDeviceUserClient_BYTES);

// 282.14 direct methods 11/12 and virtual slot 196 return 0xe00002c7.
IOReturn AGXG3DeviceUserClient::unsupportedRequest(void *, void *, void *, void *, void *, void *)
{
    return kIOReturnUnsupported;
}

IOReturn AGXG3DeviceUserClient::getInformation15(void *, void *, void *, void *, void *, void *)
{
    return kIOReturnUnsupported;
}
#endif
