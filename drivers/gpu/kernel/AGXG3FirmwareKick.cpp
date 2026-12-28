/* AppleEmbeddedGPUDrivers 133.6 AGXMetaFirmware/G3_B0 Fender kick protocol. */
#include "AGXG3FirmwareKick.h"
#include <IOKit/IOLib.h>

void agxg3_kick_firmware(const AGXG3FirmwareKick *kick)
{
    __asm__ volatile("dmb ish" ::: "memory");
    auto fender = kick->fender;
    if (fender) {
        fender->clearInterruptStatus();
        uint32_t performance_state = fender->performanceState();
        if (performance_state == 0) {
            uint32_t status = fender->sleepControl();
            if (status != 0 || (kick->idle_poweroff & 1)) {
                /* The original method calls the status getter again here. */
                if (!fender->sleepControlBit29() && !fender->interruptStatusBit1()) {
                    uint32_t snoop = fender->interruptStatus();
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
