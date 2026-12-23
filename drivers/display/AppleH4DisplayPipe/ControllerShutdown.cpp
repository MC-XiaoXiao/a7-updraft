/* N51 shutdown using the restored power sequence and H6 timing handshake.
 * Source DMA mappings outlive scanout and are released before native stop.
 */
#include "MobileDisplayPipe.h"
#include "IOAV.h"
#include "NativeControllerStartup.h"
#include "NativeControllerPower.h"
#include "NativeFramebufferPower.h"

IOReturn N51MobileDisplayPipe::stopControllerGated(OSObject *owner,void *,void *,void *,void *)
{
    auto *driver=static_cast<N51MobileDisplayPipe *>(owner);
    N51DisplayABI::setControllerPMReady(driver,false);
    driver->releaseControllerPowerInterest();
    N51DisplayABI::NativePowerFields power(driver);
    power.hard=0;power.soft=0;
    // A fully started internal display follows the original panel/backlight
    // and two-packet power-down path before its register domains are dropped.
    if (driver->pipeline.hasComponents() && driver->panelFunctionAvailable())
        driver->updateControllerPower();
    power.controller=0;power.display=0;
    // Partial startup can own a timing backend without H4 resources or a
    // panel function. Stop its live clients before relinquishing its domain.
    if (driver->controller.accessible()) {
        if (driver->dpb) (void)n51_controller_dpb_stop(driver->dpb);
        if (driver->aap) (void)n51_controller_aap_stop(driver->aap);
        if (driver->ioav) (void)static_cast<N51DisplayIOAV *>(driver->ioav)->stop();
        if (driver->pipeline.hasComponents()) {
            driver->setInterrupts(false);
            driver->abortSwaps();
        }
        auto *timing=driver->controller.timingBackend();
        if (timing) timing->stopTimings(); // Native helper waits for H6 inactive status.
        driver->registerAccess(false);
    }
    N51DisplayABI::clearControllerScanoutState(driver);
    driver->synchronizeInterruptPower();
    driver->disconnectPanelFunction();
    const IOReturn stopped=driver->controller.stopAfterHalt();
    if (stopped) return stopped;
    const IOReturn detached=driver->detachH4ResourcesAfterHalt();
    if (detached) return detached;
    driver->releaseControllerObjects();
    return kIOReturnSuccess;
}

void N51MobileDisplayPipe::stopHardware()
{
    const IOReturn result=N51DisplayABI::framebufferCommandGate(this)->runAction(stopControllerGated);
    hardwareFailure(result);
    if (!result) N51NativeDisplayPipe::stopHardware();
}

void N51MobileDisplayPipe::stop(IOService *provider)
{
    PMstop();
    const IOReturn result=N51DisplayABI::framebufferCommandGate(this)->runAction(stopControllerGated);
    hardwareFailure(result);
    if (result) return;
    // IOMFB::stop releases its current surfaces before virtual stopHardware.
    // Halt and release H4 page tables while those parent surfaces live.
    N51NativeDisplayPipe::stop(provider);
}
