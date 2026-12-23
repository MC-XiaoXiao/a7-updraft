#include "IOAccel13DeviceInfo.h"
#include <pexpert/pexpert.h>
#include <mach/vm_param.h>

void agxg3_device_info(IOAccelDeviceInfo13 *info, UInt64 flags, bool modelSlow)
{
    info->word8 = 4735808;
    info->word16 = 0;
    info->byte69 = 0;
    info->event_channels = 128;
    info->word32 = info->word40 = 0;
    info->word52 = info->word56 = 0x8000;
    info->word88 = info->word92 = 8;
    info->word96 = 0;
    info->word108 = 2;
    info->timeout_seconds = modelSlow ? 180 : 5;
    if (flags & UINT64_C(0x2000000))
        info->timeout_seconds = 360;
    SInt32 timeout = 0;
    if (!PE_parse_boot_argn("gpu_timeout_seconds", &timeout, sizeof(timeout)))
        PE_parse_boot_argn("gpu_timeout", &timeout, sizeof(timeout));
    if (timeout)
        info->timeout_seconds = timeout;
    info->name = "AGXG3_B0";
    info->word48 = 0x20002000;
    info->word72 = 13;
    info->cpu_page_mask = (UInt32)PAGE_MASK;
    info->word80 = UINT64_C(0x800000000007);
}
