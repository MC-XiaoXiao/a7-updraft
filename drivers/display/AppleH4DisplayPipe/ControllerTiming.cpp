/* Apple Inc. N51 frame-timing query over the iOS 13 framebuffer ABI. */
#include "MobileDisplayPipe.h"
#include "NativeControllerTiming.h"
#include "NativeFramebufferIO.h"
#include "NativeCurrentFrameABI.h"
#include "IOAV.h"

void N51MobileDisplayPipe::programRefreshRate()
{
    using namespace N51ControllerTimingABI;
    auto *request=const_cast<void *>(N51DisplayABI::framebufferPendingSwap(this));
    if (request) {
        if (!idleOverride(this) && !n51_controller_idle_detector_enabled(this,1)
            && !n51_controller_idle_detector_active(this,1)) setRequestMode(request,1);
        else if (n51_controller_idle_detector_active(this,1) && requestTag(request)!=3)
            setRequestMode(request,2);
    }
    const UInt32 mode=n51_controller_refresh_mode(this,request);
    const UInt32 ratio=n51_controller_refresh_ratio(this,request);
    if (mode==currentMode(this) && ratio==currentRatio(this)) return;
    const auto &timings=controller.timings().words;
    const UInt32 height=field<UInt32>(this,N51DisplayABI::Current_frame_size_field+4);
    const UInt32 total=timings[5]+height+timings[6]+timings[7];
    UInt32 extra=0;
    if (mode && SInt32(ratio)>65536)
        extra=UInt32(UInt64(SInt64(SInt32(total))*SInt32(ratio-65536U))>>16);
    UInt32 frequency=0;
    const IOReturn result=controller.timingBackend()->updateFrameTiming(
        timings[6],extra,total,mode==1,&frequency);
    // Stock asserts on a failed timing update. Preserve the failure without
    // consuming an uninitialized output or notifying IOAV after an error.
    if (result) { hardwareFailure(result);return; }
    if (ioav) {
        const IOReturn notified=static_cast<N51DisplayIOAV *>(ioav)->setFrameFrequency(frequency);
        if (notified) IOLog("N51 display: IOAV frame frequency update failed: 0x%x\n",notified);
    }
}

bool N51MobileDisplayPipe::getFrameTiming(UInt64 *output,bool hardware)
{
    if (!hardware) return N51NativeDisplayPipe::getFrameTiming(output,false);
    const bool idle=n51_controller_idle_detector_enabled(this,1);
    const auto &words=controller.timings().words;
    const UInt64 pixels=UInt32((words[0]+words[1]+words[2]+words[3])
        *(words[4]+words[5]+words[6]+words[7]));
    output[0]=n51_controller_fixed_divide(&pixels,N51DisplayABI::framebufferPixelClock(this));
    output[2]=output[0]*(idle ? 2 : 1);
#if N51_DISPLAY_TEMPORARY_TICKS
    UInt64 ticks=0;
    nanosecondsToTicks(output[0]*1000000000ULL,&ticks);
    output[1]=ticks;
    nanosecondsToTicks(output[2]*1000000000ULL,&ticks);
    output[4]=0;output[5]=0;
    output[3]=ticks;
#else
    nanosecondsToTicks(output[0]*1000000000ULL,output+1);
    nanosecondsToTicks(output[2]*1000000000ULL,output+3);
    output[4]=0;output[5]=0;
#endif
    return true;
}
