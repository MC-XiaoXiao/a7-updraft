/* A7 identity reader8769164, match table717c410, normal configureDevice
 * 8742ab0/8766710 and firmware controller87560dc/87572d4. */
#include "AGXG3StartupConfiguration.h"
#include "AGXG3NativeProperties.h"

bool AGXG3StartupConfiguration::readHardwareInformation(const AGXG3Bus *bus, void *output)
{
    UInt32 revision = bus->read32(bus->context, 32);
    UInt32 core = bus->read32(bus->context, 24);
    UInt32 family;
    if ((revision & 0xff0000) != 0x10000)
        return false;
    switch ((revision >> 8) & 0xff) {
    case 50: case 65: family = 3; break;
    case 70: family = 4; break;
    default: return false;
    }
    UInt32 cores = (core >> 8) & 0xff;
    if (!cores)
        return false;
    UInt32 words[20] = {};
    // Probe7522d8 defaults717afe0 and reader8769164. A7 has one MGPU,
    // one GTP/FRG/CDM slot; fragments are four-core groups rounded upwards.
    words[0] = 1;
    words[1] = family;
    words[3] = cores;
    words[8] = (cores+3)>>2;
    words[9] = words[10] = words[11] = words[12] = 1;
    __builtin_memcpy(output, words, sizeof(words));
    return true;
}

bool AGXG3StartupConfiguration::readIdentity(const AGXG3Bus *bus, UInt64 *identification, UInt32 *coreCount)
{
    UInt32 words[20];
    if (!readHardwareInformation(bus, words)) return false;
    __builtin_memcpy(identification, words, sizeof(*identification));
    *coreCount = words[3];
    return true;
}

bool AGXG3StartupConfiguration::init(IOService *provider,
    const AGXG3PlatformDevice *device, const AGXG3Bus *bus)
{
    platform = {};
    if (!readHardwareInformation(bus, hardware_information))
        return false;
    __builtin_memcpy(&platform.identification, hardware_information, 8);
    __builtin_memcpy(&platform.identification_word3, hardware_information+12, 4);
    // Common configureDevice43 plus B0 bit100. B0 adds alias tracking80
    // only after common start, after this controller has been initialized.
    platform.firmware_flags = 0x143;
    // start873fe94 clears firmware-mode/debug bits0/1/3 and sets bit2.
    platform.runtime_flags = 4;
    device->bindPlatform(&platform);
    AGXG3PropertyReader reader;
    agxg3_native_property_reader(provider, &reader);
    agxg3_read_platform_properties(&reader, &platform);
    agxg3_read_power_config(&reader, &power, &model);
    AGXG3StartupPerformance tables;
    if (!tables.init(provider))
        return false;
    performance = {};
    tables.bind(&performance);
    performance.firmware_flags = platform.firmware_flags;
    // configureDevice explicitly clears owner3564/3568. Normal start also
    // clears CL timeout5768; those are shared+3190/+3286, +32 and +28.
    performance.shared_word32 = 0;
    performance.shared_optional_word = 0;
    platform.shared_word28 = 0;
    return true;
}
