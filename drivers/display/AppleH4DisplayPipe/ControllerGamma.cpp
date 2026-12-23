/* Reconstructed from Apple Inc., N51/16H88 CLCD/mobile Gamma table APIs.
 * The public table ABI and backend methods use the selected iOS 13 provider.
 */
#include "MobileDisplayPipe.h"
#include "ColorDriver.h"
#include "NativeControllerObjects.h"
#include "NativeFramebufferPower.h"

IOReturn N51MobileDisplayPipe::GammaInterface::getTable(N51H4::GammaTable *table)
{
    return dpb ? n51_controller_dpb_get_gamma_table(reinterpret_cast<UInt8 *>(owner)
        +N51ControllerObjectsABI::DPB_gamma_interface_field,table)
        : n51_controller_color_get_gamma_table(reinterpret_cast<UInt8 *>(owner)
            +N51ControllerRuntimeABI::ColorGammaInterfaceField,table);
}

IOReturn N51MobileDisplayPipe::GammaInterface::setTable(const N51H4::GammaTable *table)
{
    return dpb ? n51_controller_dpb_set_gamma_table(reinterpret_cast<UInt8 *>(owner)
        +N51ControllerObjectsABI::DPB_gamma_interface_field,table)
        : n51_controller_color_set_gamma_table(reinterpret_cast<UInt8 *>(owner)
            +N51ControllerRuntimeABI::ColorGammaInterfaceField,table);
}

IOReturn N51MobileDisplayPipe::readHardwareGamma(N51H4::GammaTable *table)
{
    auto gamma=gammaInterface();
    if (!gamma.owner) return kIOReturnUnsupported;
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    if (gamma.dpb && gamma.owner==dpb) controller.timingBackend()->forceBlock(11);
    return gamma.getTable(table);
}

IOReturn N51MobileDisplayPipe::applyGammaTable()
{
    auto gamma=gammaInterface();
    if (!gamma.owner) return kIOReturnUnsupported;
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller) return kIOReturnNoPower;
    if (!runtime.gammaCorrection) return kIOReturnSuccess;
    if (gamma.dpb && gamma.owner==dpb) controller.timingBackend()->forceBlock(11);
    const IOReturn result=gamma.setTable(&runtime.gamma);
    if (!result && !gamma.dpb && gamma.owner==controller.colorBackend())
        N51ControllerRuntimeABI::markColorStateChanged(this);
    return result;
}

IOReturn N51MobileDisplayPipe::getGammaGated(OSObject *owner,void *argument,void *,void *,void *)
{
    auto *driver=static_cast<N51MobileDisplayPipe *>(owner);
    if (!driver->gammaInterface().owner) return kIOReturnUnsupported;
    *static_cast<N51H4::GammaTable *>(argument)=driver->runtime.gamma;
    return kIOReturnSuccess;
}

IOReturn N51MobileDisplayPipe::setGammaGated(OSObject *owner,void *argument,void *,void *,void *)
{
    auto *driver=static_cast<N51MobileDisplayPipe *>(owner);
    driver->runtime.gamma=*static_cast<const N51H4::GammaTable *>(argument);
    return driver->applyGammaTable();
}

IOReturn N51MobileDisplayPipe::getGammaTable(N51H4::GammaTable *table)
{
    if (!table) return kIOReturnBadArgument;
    return N51DisplayABI::framebufferCommandGate(this)->runAction(getGammaGated,table);
}

IOReturn N51MobileDisplayPipe::setGammaTable(const N51H4::GammaTable *table)
{
    if (!table) return kIOReturnBadArgument;
    return N51DisplayABI::framebufferCommandGate(this)->runAction(setGammaGated,
        const_cast<N51H4::GammaTable *>(table));
}

void N51MobileDisplayPipe::restoreControllerColorState()
{
    if (runtime.gammaCorrection) (void)readHardwareGamma(&runtime.gamma);
    (void)setBrightnessCorrectionGated(0x10000);
}
