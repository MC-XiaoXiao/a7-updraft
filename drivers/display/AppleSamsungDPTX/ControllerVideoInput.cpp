/* A7 split-byte timing capture with the native IOAV video-timing ABI. */
#include "AppleSamsungDPTX.h"
#include "VideoInput.h"
#include <IOKit/IOLib.h>

IOReturn AppleSamsungDPTXControllerS5L8960X::getSlaveVideoLinkDataFromRegisters(void *data)
{
    struct Bus {
        AppleSamsungDPTXControllerS5L8960X &owner;
        bool supportsSlaveVideo() { return owner.supportsSlaveVideo(); }
        UInt32 readReg(UInt32 offset, bool) { return dptx_controller_read_register(&owner, offset); }
        void writeReg(UInt32 offset, UInt32 value) { dptx_controller_write_register(&owner, offset, value); }
        void sleepMS(UInt32 value) { IOSleep(value); }
        UInt32 aspectRatio(UInt32 width, UInt32 height) { return dptx_video_aspect_ratio(width, height); }
        IOReturn getLinkRate(UInt8 *rate) { return owner.sourcePHY->getLinkRate(rate); }
        IOReturn setPixelClock(void *timing, UInt64 clock) { return dptx_video_timing_set_pixel_clock(timing, clock); }
    } bus{*this};
    return SamsungDPTX::captureSlaveVideoS5L8960X(bus, data);
}
