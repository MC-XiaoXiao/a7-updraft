/* Reconstructed N51 controller startup over the selected iOS 13 parent.
 * The parent establishes the workloop/gate and source A7 profile first.
 */
#include "MobileDisplayPipe.h"
#include "NativeControllerStartup.h"
#include "NativeFramebufferPower.h"

bool N51MobileDisplayPipe::start(IOService *provider)
{
    if (N51NativeDisplayPipe::start(provider)) return true;
    // An owned backend implies the native gate exists. Also unwind parent
    // failures that occur after successful hardware startup.
    if (controller.timingBackend()) stop(provider);
    return false;
}

#if VERSION_MAJOR >= 20
bool N51MobileDisplayPipe::startHardware()
{
    IOService *provider=getProvider();
#else
bool N51MobileDisplayPipe::startHardware(IOService *provider)
{
#endif
    N51DisplayInterrupts::Callbacks callbacks;
    callbacks.event=controllerInterruptEvent;
    callbacks.counter=controllerInterruptCounter;
    callbacks.underflow=controllerUnderflow;
    const bool started=startMobileControllerHardware(provider,callbacks);
    if (!started) {
        const IOReturn startupError=hardwareError();
        PMstop();
        stopHardware();
        hardwareFailure(startupError);
    }
    return started;
}

void N51MobileDisplayPipe::initializeControllerDefaults()
{
    using namespace N51ControllerRuntimeABI;
    initializeRuntimeBlock(EnableDarkEnhancer,false);
    initializeRuntimeBlock(RequestPixelBacklightModulation,false);
    initializeRuntimeBlock(EnableADBEColorManager,false);
    initializeRuntimeBlock(EnableDither,false);
    initializeRuntimeBlock(EnableGammaCorrection,false);
    publishRuntimeProperty(EnableAmbientLightSensorStatistics,0);
    publishRuntimeProperty(EnableSubPixelLayoutCompensation,0);
    N51DisplayABI::NativePowerFields power(this);
    power.hard=1;power.soft=1;power.controller=1;power.display=1;
    N51DisplayABI::setControllerBootDefaults(this);
    publishRuntimeProperty(EnablePLCMode,0);
}

IOReturn N51MobileDisplayPipe::prepareControllerGated(OSObject *owner,void *context,void *,void *,void *)
{
    auto *driver=static_cast<N51MobileDisplayPipe *>(owner);
    auto *provider=static_cast<IOService *>(context);
    IOReturn result=n51_controller_set_provider(driver,provider);
    if (result) return result;
    driver->readControllerPanelDepth(provider);
    driver->initializeControllerDefaults();
    driver->initializeControllerIOAV(provider);
    driver->readControllerBootArguments();
    result=driver->controller.start(provider,driver->getWorkLoop());
    if (result) return result;
    result=driver->controller.bindFramebuffer(driver);
    if (result) return result;
    const auto &timings=driver->controller.timings();
    N51DisplayABI::setControllerInitialGeometry(driver,timings.width(),timings.height(),
        driver->controller.timingsFromIBoot());
    N51DisplayABI::NativePowerFields power(driver);
    power.mode=driver->controller.timingBackend()->outputMode();
    driver->registerAccess(true);
    if (!driver->initializeControllerObjects(provider)) return kIOReturnNotReady;
    return driver->hardwareError();
}

bool N51MobileDisplayPipe::startMobileControllerHardware(IOService *provider,
    const N51DisplayInterrupts::Callbacks &callbacks)
{
    const IOReturn result=N51DisplayABI::framebufferCommandGate(this)->runAction(prepareControllerGated,provider);
    hardwareFailure(result);
    if (result) return false;
    return startMobileH4Hardware(provider,callbacks);
}
