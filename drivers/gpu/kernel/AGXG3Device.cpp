/* A7 agxk_device.cpp on the retained13 IOAccelDevice2 lifecycle.
 * Start is lazy under the family lock; the parent owns all map/list state.
 */
#include "AGXG3Device.h"
#include "AGXG3Service.h"
#include "IOAccelDeviceLayout.h"
#include <IOKit/IOPlatformExpert.h>
#include <IOKit/IOLib.h>
#include <sys/kdebug_kernel.h>
#include <string.h>

OSDefineMetaClassAndStructors(AGXG3Device, IOAccelDevice2)

namespace {
constexpr UInt32 donorFirstSelector = 9;
constexpr UInt32 donorLegacyInfoBytes = 56;
constexpr UInt32 donorHardwareInfoBytes = 64;
}

bool AGXG3Device::start(IOService *provider)
{
    if (!IOService::start(provider)) return false;
    initializeDeviceProvider(provider);
    device_ready = false;
    tryDeviceStart();
    return true;
}

bool AGXG3Device::tryDeviceStart()
{
    auto owner = deviceAccelerator();
    if (!owner->tryLockFamilyAccess()) {
        if (agx13_family_trace_flags)
            kernel_debug(0x8512001c, owner->getRegistryEntryID(), 0, 0, 0, 0);
        return false;
    }
    if (!device_ready) {
        device_ready = deviceStart();
        if (!device_ready) IOLog("AGXG3Device: Could not start device (tryDeviceStart)\n");
    }
    owner->unlockFamilyAccess();
    // Original tryDeviceStart reports acquisition, even if parent186 failed.
    return true;
}

bool AGXG3Device::waitDeviceStart()
{
    auto owner = deviceAccelerator();
    owner->lockFamilyAccess();
    if (!device_ready) {
        device_ready = deviceStart();
        if (!device_ready) IOLog("AGXG3Device: Could not start device (waitDeviceStart)\n");
    }
    bool ready = device_ready;
    owner->unlockFamilyAccess();
    return ready;
}

void AGXG3Device::deviceStop()
{
    if (device_ready) {
        IOAccelDevice2::deviceStop();
        device_ready = false;
    }
}

IOReturn AGXG3Device::clientClose()
{
    if (device_ready) return IOAccelDevice2::clientClose();
    detach(deviceAccelerator());
    release();
    return kIOReturnSuccess;
}

IOExternalMethod *AGXG3Device::methods()
{
    static IOExternalMethod table[5] = {
        {nullptr, static_cast<IOMethod>(&AGXG3Device::getLegacyInformation), kIOUCStructIStructO, 0,
            AGX_BRIDGE_DONOR_DEVICE_SELECTORS ? AGX_DEVICE_NATIVE_LEGACY_INFO_BYTES : donorLegacyInfoBytes},
        {nullptr, static_cast<IOMethod>(&AGXG3Device::getHardwareInformation), kIOUCStructIStructO, 0, 88},
        {nullptr, static_cast<IOMethod>(&AGXG3Device::getDriverInformation), kIOUCStructIStructO, 0, 456},
        {nullptr, static_cast<IOMethod>(&AGXG3Device::getExtraInformation), kIOUCStructIStructO, 0, 32},
        {nullptr, static_cast<IOMethod>(&AGXG3Device::getMemoryRegions), kIOUCStructIStructO, 0, 176}
    };
    return table;
}

IOExternalMethod *AGXG3Device::getTargetAndMethodForIndex(IOService **target, UInt32 index)
{
    *target = this;
    UInt32 method = index - AGX_DEVICE_PRIVATE_SELECTOR;
    if (method < 5) return &methods()[method];
    return waitDeviceStart() ? IOAccelDevice2::getTargetAndMethodForIndex(target, index) : nullptr;
}

static const UInt8 *hardwareInformation(AGXG3Accelerator *owner)
{
    return static_cast<const UInt8 *>(
        static_cast<AGXAcceleratorG3_B0 *>(owner)->hardwareInformation());
}

static void copyHardwareInformation(void *output, AGXG3Accelerator *owner, bool legacy)
{
    auto bytes = static_cast<UInt8 *>(output);
    UInt32 copied = legacy ? 56 : 78;
    memcpy(bytes, hardwareInformation(owner), copied);
    UInt32 pageKB = owner->gpuPageBytes() >> 10;
    UInt32 tail = legacy ? 56 : 80;
    memcpy(bytes+tail, &pageKB, sizeof(pageKB));
    // Original normal ProbeConfig flags are zero in these debug-only bits.
    bytes[tail+4] = bytes[tail+5] = bytes[tail+7] = 0;
}

IOReturn AGXG3Device::legacyInformation(OSObject *object, void *, IOExternalMethodArguments *arguments)
{
    auto self = static_cast<AGXG3Device *>(object);
    if (AGX_BRIDGE_DONOR_DEVICE_SELECTORS && arguments->structureOutputSize == donorLegacyInfoBytes)
        return self->getLegacyInformation(arguments->structureOutput, nullptr, nullptr, nullptr, nullptr, nullptr);
    copyHardwareInformation(arguments->structureOutput, self->deviceAccelerator(), true);
    return kIOReturnSuccess;
}

IOReturn AGXG3Device::externalMethod(UInt32 selector, IOExternalMethodArguments *arguments,
    IOExternalMethodDispatch *dispatch, OSObject *target, void *reference)
{
    // The donor calls its own selectors directly. Each colliding selector
    // has a different reply size in the moved table.
    static IOExternalMethodDispatch legacy = {legacyInformation, 0, 0, 0, donorHardwareInfoBytes};
    if (selector == donorFirstSelector + 1 && arguments->structureOutputSize == donorHardwareInfoBytes)
        return IOUserClient::externalMethod(selector, arguments, &legacy, this, reference);
    if (AGX_BRIDGE_DONOR_DEVICE_SELECTORS) {
        UInt32 method = selector - donorFirstSelector;
        UInt32 size = arguments->structureOutputSize;
        static IOExternalMethodDispatch legacyShort = {legacyInformation, 0, 0, 0, donorLegacyInfoBytes};
        if (method == 0 && size == donorLegacyInfoBytes)
            return IOUserClient::externalMethod(selector, arguments, &legacyShort, this, reference);
        if (method >= 2 && method < 5 && size == methods()[method].count1)
            selector = AGX_DEVICE_PRIVATE_SELECTOR + method;
    }
    return IOUserClient::externalMethod(selector, arguments, dispatch, target, reference);
}

IOReturn AGXG3Device::getLegacyInformation(void *output, void *, void *, void *, void *, void *)
{
    auto source = hardwareInformation(deviceAccelerator());
    auto bytes = static_cast<UInt8 *>(output);
    // Native write mask preserves bytes8..11 and52..55.
    memcpy(bytes, source, 8);
    memcpy(bytes+12, source+12, 40);
    return kIOReturnSuccess;
}

IOReturn AGXG3Device::getHardwareInformation(void *output, void *, void *, void *, void *, void *)
{
    copyHardwareInformation(output, deviceAccelerator(), false);
    return kIOReturnSuccess;
}

IOReturn AGXG3Device::getDriverInformation(void *output, void *, void *, void *, void *, void *)
{
    auto bytes = static_cast<char *>(output);
    UInt64 zero = 0;
    memcpy(bytes, &zero, sizeof(zero));
    strlcpy(bytes+8, "", 32);
    strlcpy(bytes+40, "", 96);
    strlcpy(bytes+136, "", 32);
    strlcpy(bytes+168, "", 32);
    strlcpy(bytes+200, __DATE__ " " __TIME__, 32);
    memcpy(bytes+232, "release", 8);
    auto platform = IOService::getPlatform();
    auto provider = platform ? platform->getProvider() : nullptr;
    strlcpy(bytes+424, provider ? provider->getName() : "Unknown", 32);
    return kIOReturnSuccess;
}

IOReturn AGXG3Device::getMemoryRegions(void *output, void *, void *, void *, void *, void *)
{
    auto profile = static_cast<AGXG3B0Accelerator *>(deviceAccelerator())->memoryProfile();
    auto bytes = static_cast<UInt8 *>(output);
    for (UInt32 i=0; i<11; ++i) {
        UInt32 pair[2] = {UInt32(profile->words[i][1]), UInt32(profile->words[i][2])};
        UInt16 flags = UInt16(profile->words[i][6]);
        memcpy(bytes+16*i, pair, sizeof(pair));
        memcpy(bytes+16*i+8, &flags, sizeof(flags));
    }
    return kIOReturnSuccess;
}

IOReturn AGXG3Device::getExtraInformation(void *, void *, void *, void *, void *, void *)
{
    // Original A7/13 method193/194 is an unchanged-buffer successful no-op.
    return kIOReturnSuccess;
}
