/* Apple Inc. N51 mobile color entry points, using iOS 13 common color state. */
#include "MobileDisplayPipe.h"
#include "ColorDriver.h"
#include <libkern/c++/OSNumber.h>

IOReturn N51MobileDisplayPipe::applyColorState()
{
    return n51_controller_apply_color_state(this);
}

IOReturn N51MobileDisplayPipe::clearColorStateChange()
{
    return n51_controller_clear_color_state(this);
}

IOReturn N51MobileDisplayPipe::setColorControl2(SInt32 value)
{
    auto *color=controller.colorBackend();
    return color ? color->setColorControl(value,2) : kIOReturnUnsupported;
}

IOReturn N51MobileDisplayPipe::setColorControl3(SInt32 value)
{
    auto *color=controller.colorBackend();
    return color ? color->setColorControl(value,3) : kIOReturnUnsupported;
}

IOReturn N51MobileDisplayPipe::setDisplayBrightness(UInt32 value)
{
    if (!controller.colorBackend()) return kIOReturnUnsupported;
    auto *number=OSNumber::withNumber(value,32);
    if (!number) return kIOReturnError;
    (void)setProperty("IOMFBBrightnessLevel",number);number->release();
    if (auto *color=controller.colorBackend())
        n51_controller_color_update_brightness(reinterpret_cast<UInt8 *>(color)
            +N51ControllerRuntimeABI::ColorBrightnessInterfaceField,value,false);
    if (controller.colorBackend()) N51ControllerRuntimeABI::markColorStateChanged(this);
    return kIOReturnSuccess;
}

IOReturn N51MobileDisplayPipe::setColorOptions(const UInt64 *options,UInt32 count)
{
    auto *color=controller.colorBackend();
    for (UInt32 i=0;i<count;++i) {
        const UInt32 operation=UInt32(options[i]>>32),value=UInt32(options[i]);
        IOReturn result;
        switch (operation) {
        case 0:
            if (!color) return kIOReturnUnsupported;
            result=color->setTransformFlag(0,value!=0);break;
        case 1:case 2:
            // The A7 profile has neither of these auxiliary color drivers.
            return kIOReturnUnsupported;
        case 3:result=setDisplayProperty(N51ControllerRuntimeABI::BrightnessCompensationEnable,value);break;
        case 4:result=setDisplayProperty(N51ControllerRuntimeABI::TemperatureCompensationEnable,value);break;
        case 5:
            if (!color) return kIOReturnBadArgument;
            result=color->setTransformFlag(1,value!=0);break;
        default:return kIOReturnBadArgument;
        }
        if (result) return result;
    }
    return kIOReturnSuccess;
}

IOReturn N51MobileDisplayPipe::setColorBypass(UInt32 value)
{
    if (auto *color=controller.colorBackend()) (void)color->setColorBypass(value);
    return kIOReturnSuccess;
}
