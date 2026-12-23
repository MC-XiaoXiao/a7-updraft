/* Apple Inc. N51 block lookup and subtitle capability publication. */
#include "MobileDisplayPipe.h"
#include "ColorDriver.h"
#include "NativeControllerObjects.h"
#include <libkern/c++/OSBoolean.h>
#include <libkern/c++/OSDictionary.h>
#include <libkern/c++/OSNumber.h>

// The stock function borrows its controller. The controller owns the factory
// reference; AppleARMFunction's native provider/data/name fields stay empty.
class N51ContrastEnhancerFunction final : public AppleARMFunction {
    OSDeclareDefaultStructors(N51ContrastEnhancerFunction)
    N51MobileDisplayPipe *owner=nullptr;
public:
    static N51ContrastEnhancerFunction *create(N51MobileDisplayPipe *owner) {
        auto *function=new N51ContrastEnhancerFunction;
        if (!function) return nullptr;
        if (!function->OSObject::init()) { function->release();return nullptr; }
        function->owner=owner;
        return function;
    }
    IOReturn callFunction(void *strength,void *,void *) override {
        if (!strength) return kIOReturnBadArgument;
        return owner->setContrastEnhancerStrength(*static_cast<UInt32 *>(strength));
    }
};
OSDefineMetaClassAndStructors(N51ContrastEnhancerFunction,AppleARMFunction)
static_assert(sizeof(N51ContrastEnhancerFunction)==48,"selected AppleARMFunction subclass ABI");

bool N51MobileDisplayPipe::initializeControllerFunctions()
{
    contrastFunction=N51ContrastEnhancerFunction::create(this);
    return contrastFunction!=nullptr;
}

AppleARMFunction *N51MobileDisplayPipe::getFunction(UInt32 tag)
{
    if (tag!=N51ControllerRuntimeABI::ContrastEnhancerFunctionTag)
        return N51NativeDisplayPipe::getFunction(tag);
    if (!contrastFunction) IOLog("N51 display: contrast enhancer function unavailable\n");
    return contrastFunction;
}

IOReturn N51MobileDisplayPipe::setContrastEnhancerStrength(UInt32 strength)
{
    if (!aap) return kIOReturnNoDevice;
    publishRuntimeProperty(N51ControllerRuntimeABI::ContrastEnhancerStrength,strength);
    return n51_controller_aap_strength(aap,strength);
}

void N51MobileDisplayPipe::collectDisplayState(OSDictionary *output)
{
    N51NativeDisplayPipe::collectDisplayState(output);
    auto *state=OSDictionary::withCapacity(2);
    if (!state) return;
    const bool enabled=pixelBacklight.mode &&
        (pixelBacklight.mode==1 || runtime.requestPixelBacklightModulation);
    (void)state->setObject("enabled",OSBoolean::withBoolean(enabled));
    (void)state->setObject("active",OSBoolean::withBoolean(pixelBacklight.active));
    (void)output->setObject("MIE",state);
    state->release();
}

void N51MobileDisplayPipe::publishSubtitleCapacity()
{
    auto *number=OSNumber::withNumber(N51ControllerObjectsABI::MaxSubtitleRegions,32);
    if (number) {
        (void)setProperty("MaxSubtitleRegions",number);
        number->release();
    }
}

OSObject *N51MobileDisplayPipe::getBlockDriver(UInt32 block)
{
    switch (block) {
    case 1:return controller.timingBackend();
    case 6:return aap;
    case 8:return dither;
    case 11:return dpb;
    case 12:return N51ControllerObjectsABI::parameterBuffer(this);
    case 13: {
        auto *color=controller.colorBackend();
        return color && color->supportsColorManager() ? color : nullptr;
    }
    default:return nullptr; // Other factories in the A7 profile are absent.
    }
}
