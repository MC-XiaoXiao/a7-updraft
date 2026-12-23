/* AppleEmbeddedGPUDrivers 133.6 AGXMetaFirmware/G3_B0 Fender kick protocol. */
#include "AGXG3FirmwareKick.h"
#include <IOKit/IOLib.h>

void agxg3_kick_firmware(const AGXG3FirmwareKick *kick)
{
    __asm__ volatile("dmb ish" ::: "memory");
    const AGXG3Bus *fender = kick->fender;
    if (fender) {
        fender->write32(fender->context, 0x14, 7);
        fender->read32(fender->context, 0x14);
        uint32_t performance_state = kick->gpc_enabled
            ? fender->read32(fender->context, 0x1000) & 0xf : 0;
        if (performance_state == 0) {
            uint32_t status = fender->read32(fender->context, 0);
            if (status != 0 || (kick->idle_poweroff & 1)) {
                /* The original method calls the status getter again here. */
                if (!(fender->read32(fender->context, 0) & UINT32_C(0x20000000)) &&
                    !(fender->read32(fender->context, 0x14) & 2)) {
                    uint32_t snoop = fender->read32(fender->context, 0x14);
                    IOLog("Warning!! About to write MTS_SCHEDULE without SNOOP set! (%#x) (%#x)\n",
                          status, snoop);
                }
            } else {
                kick->restart_uninitialized(kick->accelerator);
            }
        }
    }
    kick->gpu->write32(kick->gpu->context, 0xb00, 16);
}
