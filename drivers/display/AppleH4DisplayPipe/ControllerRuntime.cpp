/* Reconstructed from Apple Inc., N51/16H88 initBlockState/setInitialBlockStates.
 * Runtime property identifiers come from the selected iOS 13 name table.
 */
#include "MobileDisplayPipe.h"
#include "ColorDriver.h"
#include "NativeControllerObjects.h"
#include "NativeFramebufferPower.h"
#include "NativeCurrentFrameABI.h"

N51MobileDisplayPipe::GammaInterface N51MobileDisplayPipe::gammaInterface()
{
    if (dpb) return {dpb,true};
    auto *color=controller.colorBackend();
    return color && color->gammaCorrectionEnabled() ? GammaInterface{color,false} : GammaInterface{};
}

bool N51MobileDisplayPipe::GammaInterface::enabled()
{
    return dpb ? n51_controller_dpb_gamma_enabled(reinterpret_cast<UInt8 *>(owner)
        +N51ControllerObjectsABI::DPB_gamma_interface_field)
        : static_cast<N51H6ColorManager *>(owner)->gammaCorrectionEnabled();
}

IOReturn N51MobileDisplayPipe::GammaInterface::setEnabled(bool enabled)
{
    return dpb ? n51_controller_dpb_set_gamma(reinterpret_cast<UInt8 *>(owner)
        +N51ControllerObjectsABI::DPB_gamma_interface_field,enabled)
        : n51_controller_color_set_gamma(reinterpret_cast<UInt8 *>(owner)
            +N51ControllerRuntimeABI::ColorGammaInterfaceField,enabled);
}

void N51MobileDisplayPipe::initializeRuntimeBlock(N51ControllerRuntimeABI::Property property,bool enabled)
{
    using namespace N51ControllerRuntimeABI;
    switch (property) {
    case RequestPixelBacklightModulation:runtime.requestPixelBacklightModulation=enabled;break;
    case EnableGammaCorrection:runtime.gammaCorrection=enabled;break;
    case EnableDither:runtime.dither=enabled;break;
    case EnableDarkEnhancer:runtime.darkEnhancer=enabled;break;
    case EnableADBEColorManager:case Enable2DTemperatureCorrection:break;
    }
    publishRuntimeProperty(property,enabled);
}

void N51MobileDisplayPipe::initializeControllerRuntime()
{
    using namespace N51ControllerRuntimeABI;
    auto *timing=controller.timingBackend();
    // Select the borrowed gamma interface before property callbacks, as in
    // N51. Its enabled value is read later, after the PWM publication.
    auto gamma=gammaInterface();
    if (timing->blockEnabled(11)) initializeRuntimeBlock(RequestPixelBacklightModulation,boot.dpbPWM);
    initializeRuntimeBlock(EnableGammaCorrection,gamma.owner && gamma.enabled());
    initializeRuntimeBlock(EnableADBEColorManager,timing->blockEnabled(13));
    initializeRuntimeBlock(EnableDarkEnhancer,false);
    initializeRuntimeBlock(Enable2DTemperatureCorrection,false);
    if (timing->blockEnabled(8)) initializeRuntimeBlock(EnableDither,boot.ditherMatchesPanel);
    // A7 profile has neither ALSS nor SPLC, so their original conditional
    // startup publications do not run for the stock N51 provider.
}

IOReturn N51MobileDisplayPipe::setGammaCorrection(bool enabled,bool force)
{
    auto gamma=gammaInterface();
    if (!gamma.owner) return kIOReturnUnsupported;
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    if (!force && runtime.gammaCorrection==enabled) return kIOReturnSuccess;
    bool wasEnabled=true;
    if (gamma.dpb && gamma.owner==dpb) {
        auto *timing=controller.timingBackend();
        wasEnabled=timing->blockEnabled(11);
        timing->forceBlock(11);
    }
    const IOReturn result=gamma.setEnabled(enabled);
    if (result) return result;
    // Stock N51 is internal. Original external-display power conditions do
    // not apply; a newly unbypassed DPB needs the original power transition.
    if (!wasEnabled && !force) {
        (void)setPowerState(0,this);
        (void)setPowerState(1,this);
    }
    if (!gamma.dpb && gamma.owner==controller.colorBackend())
        N51ControllerRuntimeABI::markColorStateChanged(this);
    initializeRuntimeBlock(N51ControllerRuntimeABI::EnableGammaCorrection,enabled);
    return kIOReturnSuccess;
}

IOReturn N51MobileDisplayPipe::setDither(bool enabled)
{
    if (!dither) return kIOReturnNoDevice;
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    const UInt32 depth=enabled ? boot.panelDepth : N51ControllerObjectsABI::Dither_bypass_depth;
    controller.timingBackend()->forceBlock(8);
    initializeRuntimeBlock(N51ControllerRuntimeABI::EnableDither,enabled);
    if (n51_controller_dither_depth(dither)!=depth) {
        n51_controller_dither_set_depth(dither,depth);
        (void)setPowerState(0,this);
        (void)setPowerState(1,this);
    }
    return kIOReturnSuccess;
}

IOReturn N51MobileDisplayPipe::setDarkEnhancer(bool enabled,UInt32 sync,UInt32 wait)
{
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    IOReturn result=kIOReturnNoDevice;
    if (aap) {
        runtime.darkEnhancer=enabled;
        controller.timingBackend()->forceBlock(6);
        UInt32 size[2];
        __builtin_memcpy(size,reinterpret_cast<const UInt8 *>(this)+N51DisplayABI::Current_frame_size_field,sizeof(size));
        (void)n51_controller_aap_configure(aap,size[0],size[1],sync,wait);
        (void)n51_controller_aap_enable(aap,enabled);
        result=kIOReturnSuccess;
    } else runtime.darkEnhancer=false;
    publishRuntimeProperty(N51ControllerRuntimeABI::EnableDarkEnhancer,runtime.darkEnhancer);
    return result;
}

IOReturn N51MobileDisplayPipe::setColorManager(bool enabled)
{
    auto *color=controller.colorBackend();
    if (!color || !color->supportsColorManager()) return kIOReturnUnsupported;
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    auto *timing=controller.timingBackend();
    if (enabled && !timing->blockEnabled(13)) {
        const IOReturn result=timing->setBlockEnabled(13,true);
        if (result) return result;
    }
    auto *gamut=static_cast<N51NativeColorGamut *>(color);
    UInt8 encoding;
    IOReturn result=gamut->getEncoding(0,&encoding);
    if (result) return result;
    if ((encoding!=0)==enabled) return kIOReturnSuccess;
    result=gamut->setEncoding(0,enabled ? 6 : 0);
    if (!result) publishRuntimeProperty(N51ControllerRuntimeABI::EnableADBEColorManager,enabled);
    return result;
}

IOReturn N51MobileDisplayPipe::setRuntimeProperty(UInt32 property,UInt32 value)
{
    using namespace N51ControllerRuntimeABI;
    switch (property) {
    case RequestPixelBacklightModulation:
        initializeRuntimeBlock(RequestPixelBacklightModulation,value!=0);return kIOReturnSuccess;
    case EnableGammaCorrection:return setGammaCorrection(value!=0,false);
    case BrightnessCorrection:return setBrightnessCorrectionGated(value);
    case EnableDither:return setDither(value!=0);
    case EnableDarkEnhancer:return setDarkEnhancer(value!=0,1,0);
    case EnableADBEColorManager:return setColorManager(value!=0);
    case Enable2DTemperatureCorrection:return kIOReturnUnsupported;
    case DisplayBrightness:return setDisplayBrightness(value);
    case ContrastEnhancerStrength:return setContrastEnhancerStrength(value);
    case BrightnessCompensationEnable:case TemperatureCompensationEnable:
        return kIOReturnUnsupported; // Optional auxiliary drivers are absent on A7.
    case ForcePixelBacklightModulation:case OverrideLPFControls:case LPFControlValue:
    case LPFControl2Value:case OverrideDPBMaxSlopes:case DPBLPFMaxSlopeValue:
    case DPBMaxSlopeValue:case OverrideBacklight:case BacklightValue:
        return setPixelBacklightParameter(property,value);
    default:return N51NativeDisplayPipe::setRuntimeProperty(property,value);
    }
}

IOReturn N51MobileDisplayPipe::applyBrightnessCorrection()
{
    auto *color=controller.colorBackend();
    if (!color) return kIOReturnUnsupported;
    auto *gain=reinterpret_cast<UInt8 *>(color)+N51ControllerRuntimeABI::ColorGainInterfaceField;
    if (!n51_controller_color_gain_present(gain)) return kIOReturnUnsupported;
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    const IOReturn result=n51_controller_color_set_gain(gain,runtime.brightnessCorrection);
    if (result) return result;
    if (color==controller.colorBackend()) return signalFrameState(11,nullptr);
    return kIOReturnSuccess;
}

IOReturn N51MobileDisplayPipe::setBrightnessCorrectionGated(UInt32 value)
{
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    if (value>0x10000) return kIOReturnBadArgument;
    if (runtime.brightnessCorrection!=value) {
        runtime.brightnessCorrection=value;
        publishRuntimeProperty(N51ControllerRuntimeABI::BrightnessCorrection,value);
        // The N51 public setter commits the requested value and ignores the
        // color interface's result if applying the value reports an error.
        (void)applyBrightnessCorrection();
    }
    return kIOReturnSuccess;
}

IOReturn N51MobileDisplayPipe::setBrightnessGated(OSObject *owner,void *argument,void *,void *,void *)
{
    return static_cast<N51MobileDisplayPipe *>(owner)->setBrightnessCorrectionGated(
        UInt32(reinterpret_cast<uintptr_t>(argument)));
}

IOReturn N51MobileDisplayPipe::setBrightnessCorrection(UInt32 value)
{
    return N51DisplayABI::framebufferCommandGate(this)->runAction(setBrightnessGated,
        reinterpret_cast<void *>(uintptr_t(value)));
}

IOReturn N51MobileDisplayPipe::initializeRuntimeGated(OSObject *owner,void *context,void *,void *,void *)
{
    auto *driver=static_cast<N51MobileDisplayPipe *>(owner);
    auto *provider=static_cast<IOService *>(context);
    const IOReturn result=driver->connectPanelFunction(provider);
    if (result) return result;
    driver->initializeControllerRuntime();
    driver->restoreControllerColorState();
    driver->registerControllerPowerManagement(provider);
    driver->completeControllerStartup();
    return driver->hardwareError();
}

bool N51MobileDisplayPipe::startMobileH4Hardware(IOService *provider,const N51DisplayInterrupts::Callbacks &callbacks)
{
    if (!initializeControllerFunctions()) { hardwareFailure(kIOReturnNoMemory);return false; }
    initializePixelBacklight();
    if (!startH4Hardware(provider,callbacks)) return false;
    const IOReturn result=N51DisplayABI::framebufferCommandGate(this)->runAction(initializeRuntimeGated,provider);
    hardwareFailure(result);
    return result==kIOReturnSuccess;
}
