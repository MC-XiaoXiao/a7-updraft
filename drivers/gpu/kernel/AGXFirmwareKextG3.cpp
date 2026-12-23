#include "AGXFirmwareKextG3.h"
#include <mach/kmod.h>

OSDefineMetaClassAndStructors(AGXFirmwareKextG3, IOService)

static const unsigned char firmware[] = {
#include "AGXG3Firmware.inc"
};

static_assert(sizeof(AGXFirmwareKextG3) == 136, "iOS 13 IOService layout");
static_assert(sizeof(firmware) == 0x1cc18, "16H88 G3 firmware image");

bool AGXFirmwareKextG3::start(IOService *provider)
{
    bool result = IOService::start(provider);
    registerService();
    return result;
}

bool AGXFirmwareKextG3::getFirmware(const void **image, uint64_t *length)
{
    *image = firmware;
    *length = sizeof(firmware);
    return true;
}

/* OSKext initializes C++ and registers the metaclass before invoking start. */
extern "C" kern_return_t a7_firmware_start(kmod_info_t *, void *) { return KERN_SUCCESS; }
extern "C" kern_return_t a7_firmware_stop(kmod_info_t *, void *) { return KERN_SUCCESS; }
extern "C" {
KMOD_EXPLICIT_DECL(com.apple.AGXFirmwareKextG3, "1.0.0", a7_firmware_start, a7_firmware_stop)
}
