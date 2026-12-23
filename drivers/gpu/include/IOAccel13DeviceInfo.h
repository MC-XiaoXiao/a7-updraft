#ifndef A7_GPU_IOACCEL13_DEVICE_INFO_H
#define A7_GPU_IOACCEL13_DEVICE_INFO_H
#include <IOKit/IOTypes.h>

/* Family device information. The timeout is relative to this block;
 * its containing accelerator has a different size on the two providers.
 */
struct IOAccelDeviceInfo13 {
    const char *name;
    UInt64 word8;
    UInt32 word16;
    UInt32 preserved20;
    UInt32 event_channels;
    UInt32 preserved28;
    UInt64 word32;
    UInt64 word40;
    UInt32 word48;
    UInt32 word52;
    UInt32 word56;
    UInt32 preserved60;
    UInt8 preserved64[5];
    UInt8 byte69;
    UInt8 preserved70[2];
    UInt32 word72;
    UInt32 cpu_page_mask;
    UInt64 word80;
    UInt32 word88;
    UInt32 word92;
    UInt32 word96;
    UInt32 preserved100;
    UInt32 timeout_seconds;
    UInt32 word108;
};
static_assert(sizeof(IOAccelDeviceInfo13) == 112, "17H35 device information");
static_assert(__builtin_offsetof(IOAccelDeviceInfo13, timeout_seconds) == 104, "native timeout field");
void agxg3_device_info(IOAccelDeviceInfo13 *, UInt64 configurationFlags, bool modelSlow);
#endif
