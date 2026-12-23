/* Apple Inc. N51 CLCD per-frame DPB policy over the iOS 13 DPB V1 backend. */
#include "MobileDisplayPipe.h"
#include "ColorDriver.h"
#include "NativeFramebufferPower.h"
#include "NativeCurrentFrameABI.h"
#include <libkern/c++/OSNumber.h>

void N51MobileDisplayPipe::initializePixelBacklight()
{
    pixelBacklight.delay=2;
    pixelBacklight.mode=2;
    publishRuntimeProperty(N51ControllerRuntimeABI::ForcePixelBacklightModulation,2);
}

IOReturn N51MobileDisplayPipe::setPixelBacklightGated(OSObject *owner,void *value,void *,void *,void *)
{
    static_cast<N51MobileDisplayPipe *>(owner)->initializeRuntimeBlock(
        N51ControllerRuntimeABI::RequestPixelBacklightModulation,value!=nullptr);
    return kIOReturnSuccess;
}

IOReturn N51MobileDisplayPipe::setPixelBacklightModulation(bool enabled)
{
    return N51DisplayABI::framebufferCommandGate(this)->runAction(setPixelBacklightGated,
        reinterpret_cast<void *>(uintptr_t(enabled)));
}

bool N51MobileDisplayPipe::pixelBacklightActive() { return pixelBacklight.active; }

IOReturn N51MobileDisplayPipe::setPixelBacklightParameter(UInt32 property,UInt32 value)
{
    using namespace N51ControllerRuntimeABI;
    if (property==ForcePixelBacklightModulation) {
        pixelBacklight.mode=UInt8(value);
        pixelBacklight.params.changed=true;
        publishRuntimeProperty(property,pixelBacklight.mode);
        if (pixelBacklight.mode<=1) (void)applyPixelBacklight(nullptr,nullptr,nullptr,0);
        return kIOReturnSuccess;
    }
    if (!dpb) return kIOReturnUnsupported;
    auto &params=pixelBacklight.params;
    UInt32 previous;
    switch (property) {
    case OverrideLPFControls:previous=params.overrideLPF;params.overrideLPF=value!=0;break;
    case LPFControlValue:previous=params.lpf;params.lpf=value;break;
    case LPFControl2Value:previous=params.lpf2;params.lpf2=value;break;
    case OverrideDPBMaxSlopes:previous=params.overrideSlopes;params.overrideSlopes=value!=0;break;
    case DPBLPFMaxSlopeValue:previous=params.lpfSlope;params.lpfSlope=value;break;
    case DPBMaxSlopeValue:previous=params.slope;params.slope=value;break;
    case OverrideBacklight:previous=params.overrideBacklight;params.overrideBacklight=value!=0;break;
    case BacklightValue:
        if (value-1>4) return kIOReturnBadArgument;
        previous=params.backlight;params.backlight=value;break;
    default:return kIOReturnBadArgument;
    }
    // The original compares with the supplied integer, even for bool fields.
    params.changed|=previous!=value;
    publishRuntimeProperty(property,value);
    return kIOReturnSuccess;
}

void N51MobileDisplayPipe::transitionPixelBacklight(UInt32 state)
{
    if (auto *timing=controller.timingBackend()) timing->forceBlock(11);
    UInt32 messageValue=1;
    auto &local=pixelBacklight;
    switch (state) {
    case 0: {
        if (!N51ControllerRuntimeABI::pixelBacklightPowerTransition(this)) {
            UInt32 size[2];
            __builtin_memcpy(size,reinterpret_cast<const UInt8 *>(this)+N51DisplayABI::Current_frame_size_field,sizeof(size));
            (void)n51_controller_dpb_start(dpb,size[0],size[1]);
            n51_controller_dpb_turn_on(dpb,&local.params);
            local.active=true;
            n51_controller_pixel_control(this,true);
        }
        break;
    }
    case 1:case 2:
        n51_controller_dpb_turn_off(dpb,state==1,&local.params);
        local.stopPending=true;messageValue=0;break;
    }
    (void)messageClients(0xe0014102U,reinterpret_cast<void *>(uintptr_t(messageValue)),0);
}

void N51MobileDisplayPipe::updatePixelBacklight(UInt32 state)
{
    auto &local=pixelBacklight;
    if (state) {
        if (!local.active && !local.params.changed) return;
        if (local.delay) { --local.delay;return; }
        local.enablePending=false;
        transitionPixelBacklight(state);
    } else {
        local.enablePending=true;local.delay=2;
        if (!local.active || local.params.changed) transitionPixelBacklight(0);
    }
}

IOReturn N51MobileDisplayPipe::applyPixelBacklight(OSObject *video,OSObject *ui,const void *regions,UInt32 count)
{
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    if (!dpb) return kIOReturnUnsupported;
    auto &local=pixelBacklight;
    if (local.stopPending && !local.params.changed) return kIOReturnSuccess;
    if (local.mode==1) {
        (void)n51_controller_dpb_regions(dpb,nullptr,0);
        local.enablePending=true;local.delay=2;
        if (!local.active || local.params.changed) transitionPixelBacklight(0);
    } else if (local.mode && runtime.requestPixelBacklightModulation) {
        // A7 DPB V1 reports zero subtitle regions. Preserve the original
        // surface policy and forward the region interface's native result
        // semantics (the caller intentionally ignores Unsupported).
        (void)n51_controller_dpb_regions(dpb,regions,count);
        updatePixelBacklight(ui || count ? 2 : UInt32(video==nullptr));
    } else {
        (void)n51_controller_dpb_regions(dpb,nullptr,0);
        if (local.active) transitionPixelBacklight(1);
    }
    return kIOReturnSuccess;
}

void N51MobileDisplayPipe::processVblankTest()
{
    UInt32 value=0;bool finished=false,changed=false;
    auto &local=pixelBacklight;
    if (dpb) {
        if (local.active) changed=n51_controller_dpb_dim(dpb,&value,&finished);
        else value=65536;
        if (auto *color=controller.colorBackend()) {
            auto *gain=reinterpret_cast<UInt8 *>(color)+N51ControllerRuntimeABI::ColorGainInterfaceField;
            value=UInt32((UInt64(value)*n51_controller_color_get_gain(gain))>>16);
        }
        if (value!=local.lastDim) { local.lastDim=value;changed=true; }
        if (changed) {
            if (!isDarkBoot()) if (auto *light=backlightService())
                (void)light->message(0xe0014003U,this,reinterpret_cast<void *>(uintptr_t(value)));
            if (finished) {
                n51_controller_pixel_control(this,false);
                local.stopPending=false;local.active=false;
            }
        }
    }
    auto *number=OSNumber::withNumber(value,32);
    if (number) { (void)setProperty("IOMFBTestBacklightDimValue",number);number->release(); }
}
