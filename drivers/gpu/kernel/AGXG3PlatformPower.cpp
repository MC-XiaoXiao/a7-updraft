/* Reconstructed from AppleEmbeddedGPUDrivers 133.6 G3 ProbeConfig phases. */
#include "AGXG3PlatformPower.h"
#include "AGXG3PlatformDevice.h"
#include "AGXG3NativePlatform.h"
#include "AGXG3NativeBus.h"
#include <IOKit/IOLib.h>

void AGXG3PlatformPower::init(IOService *provider, const AGXG3PlatformDevice *platform)
{
    device = provider;
    configuration_flags = platform->configurationFlags();
    fender_bus = configuration_flags & 4 ? agxg3_native_bus(platform->fenderMapping()) : AGXG3Bus{};
    is_started = false;
}

void AGXG3PlatformPower::start()
{
    if (is_started || !(configuration_flags & 1))
        return;
    UInt32 previous = 0;
    /* The original ProbeConfig ignores these native return values. */
    agxg3_native_clock_gate(device, 1, 0);
    agxg3_native_power_gate(device, 1, &previous, 0);
    IOLog("AGXG3: Probe power on flags=%02x previous=%u Fender=%p\n",
        configuration_flags, previous, fender_bus.context);
    if (configuration_flags & 4) {
        if (!(configuration_flags & 8)) {
            fender_bus.write32(fender_bus.context, 0x10000, UINT32_C(0xffff0000));
            fender_bus.write32(fender_bus.context, 0, UINT32_C(0x40000000));
        }
        fender_bus.write32(fender_bus.context, 0x1000, 0x11);
        while (fender_bus.read32(fender_bus.context, 0x1000) & 0x10) {}
    }
    IODelay(10);
    is_started = true;
    IOLog("AGXG3: Probe power start complete\n");
}

void AGXG3PlatformPower::stop()
{
    if (!is_started)
        return;
    if (configuration_flags & 4) {
        fender_bus.write32(fender_bus.context, 0x1000, 0x10);
        while (fender_bus.read32(fender_bus.context, 0x1000) & 0x10) {}
    }
    agxg3_native_power_gate(device, 0, nullptr, 0);
    agxg3_native_clock_gate(device, 0, 0);
    is_started = false;
}

bool AGXG3PlatformPower::started() const { return is_started; }
