/* Original A7 register layout, with native IOAV video payloads and scheduling. */
#include "AppleSamsungDPTX.h"
#include "Video.h"
#include <IOKit/IOLib.h>
#include <kern/clock.h>

struct SamsungDPTXVideoBus {
    AppleSamsungDPTXControllerS5L8960X *controller;
    UInt32 readReg(UInt32 offset, bool) { return dptx_controller_read_register(controller, offset); }
    void writeReg(UInt32 offset, UInt32 value) { dptx_controller_write_register(controller, offset, value); }
    UInt64 now() { UInt64 value; clock_get_uptime(&value); return value; }
    UInt64 deadlineMS(UInt32 value) {
        UInt64 deadline; clock_interval_to_deadline(value, kMillisecondScale, &deadline); return deadline;
    }
    void sleepMS(UInt32 value) { IOSleep(value); }
    [[noreturn]] void panicPLLLock(UInt32 milliseconds, UInt32 status, UInt32 power) {
        panic("DP PLL failed to lock after %u ms: DP_DEBUG_CTL=0x%02x DP_PHY_PD=0x%02x\n",
              milliseconds, status, power);
    }
};

void AppleSamsungDPTXControllerS5L8960X::disableVideoStream()
{
    SamsungDPTXVideoBus bus{this};
    SamsungDPTX::disableVideoStream(bus);
    setNativeField<bool>(DPTXNativeLayout::videoEnabled, false);
}
void AppleSamsungDPTXControllerS5L8960X::enableVideoStream()
{
    SamsungDPTXVideoBus bus{this};
    SamsungDPTX::enableVideoStream(bus);
    setNativeField<bool>(DPTXNativeLayout::videoEnabled, true);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::resetVideo(IOService *, const void *)
{
    SamsungDPTXVideoBus bus{this};
    return SamsungDPTX::resetVideo(bus);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::configureVideoTiming(IOService *, const void *data)
{
    // Native prepareVideoLink validates the payload and link bandwidth first.
    SamsungDPTXVideoBus bus{this};
    return SamsungDPTX::configureVideoTiming(bus, data);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::configureVideoClock(IOService *, const void *, UInt32)
{
    SamsungDPTXVideoBus bus{this};
    return SamsungDPTX::configureVideoClock(bus);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::configureVideoColor(IOService *, const void *data)
{
    SamsungDPTXVideoBus bus{this};
    return SamsungDPTX::configureVideoColor(bus, data);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::configureVideoBIST(IOService *, const void *data)
{
    SamsungDPTXVideoBus bus{this};
    return SamsungDPTX::configureVideoBIST(bus, data);
}
