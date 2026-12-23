/* Reconstructed from Apple Inc., N51/16H88 do_power_state_change_gated.
 * The matching provider is the stock internal adbe0,s5l8960x display.
 */
#include "MobileDisplayPipe.h"
#include "NativePower.h"
#include "NativeControllerPower.h"
#include "NativeControllerObjects.h"
#include "NativeFramebufferBackends.h"
#include <IOKit/IOLib.h>
#include <sys/kdebug_kernel.h>

struct N51MobileDisplayPipe::PowerBus {
    N51MobileDisplayPipe &driver;
    void leaveReplay() { driver.setReplayState(0); }
    bool idleConditionActive() { return driver.idleConditionActive(); }
    void updateIdleCondition() { driver.updateIdleCondition(4,0); }
    bool deferPowerDown() { return driver.deferPowerDown(); }
    void quiescePending(bool enabled) { driver.quiescePending(enabled); }
    void traceController(bool enabled) { kernel_debug(0x31800105U,1,enabled,0,0,0); }
    void gates(bool enabled) {
        if (!enabled) driver.registerAccess(false);
        const IOReturn result=driver.controller.setPowered(enabled);
        if (enabled) driver.registerAccess(driver.controller.accessible());
        driver.hardwareFailure(result);
    }
    void restoreHardware() { driver.resetPipe(); }
    void interrupts(bool enabled) { driver.setInterrupts(enabled); }
    void prepareNext() { driver.recoverMissedPacket(); }
    void beginSwap() { driver.beginSwap(); }
    bool hasMappings() { return driver.hasMappings(); }
    void programHardware(bool flag) { driver.programHardware(flag); }
    void stopDPB() { if (driver.dpb) (void)n51_controller_dpb_stop(driver.dpb); }
    void deactivateAAP() { if (driver.aap) (void)n51_controller_aap_stop(driver.aap); }
    void auxiliaryClock(bool enabled) { driver.auxiliaryClock(enabled); }
    void sleepMS(unsigned value) { IOSleep(value); }
    void backlight(bool enabled) { (void)driver.enableBacklight(enabled); }
    void ioavShutdown() { (void)n51_controller_ioav_shutdown(driver.ioav); }
    void abortSwaps() { driver.abortSwaps(); }
    void deactivatePlatformFunctions() { driver.deactivatePlatformFunctions(); }
    void panel(bool enabled,bool notify,bool deadline) {
        driver.powerPanel(enabled,notify,deadline ? &driver.powerLocal.panelDeadline : nullptr);
    }
    void timings(bool enabled) { driver.setTimings(enabled); }
    void powerDownRegisters() { driver.powerDownRegisters(); }
    void resetIdleAccounting() { driver.resetControllerIdleAccounting(); }
    void notifyPower(bool controller,bool display) { driver.notifyPower(controller,display); }
};

void N51MobileDisplayPipe::deactivatePlatformFunctions()
{
    // N51 saves every present block before the controller domain is dropped.
    for (UInt32 block=0;block<19;++block)
        if (auto *driver=getBlockDriver(block)) N51ControllerObjectsABI::saveBlock(driver);
}

void N51MobileDisplayPipe::resetPipe()
{
    N51H4DisplayPipe::resetPipe();
    if (hardwareError()) return;
    auto *timing=controller.timingBackend();
    // The original asserts that timings are stopped before restoring H6.
    if (timing->timingsActive()) { hardwareFailure(kIOReturnNotReady);return; }
    N51ControllerObjectsABI::restoreBlock(timing);
    for (UInt32 block=0;block<19;++block) {
        auto *driver=getBlockDriver(block);
        if (driver && driver!=timing) N51ControllerObjectsABI::restoreBlock(driver);
    }
    (void)setGammaTable(&runtime.gamma);
    (void)setGammaCorrection(runtime.gammaCorrection,true);
    if (runtime.darkEnhancer) (void)setDarkEnhancer(true,0,1);
}

void N51MobileDisplayPipe::auxiliaryClock(bool enabled)
{
    resetIdleCondition(4);
    N51DisplayABI::NativePowerFields power(this);
    if (power.controller) {
        auto *provider=static_cast<IOService *>(const_cast<void *>(N51DisplayABI::backendPointer(
            this,N51DisplayABI::Backend_provider_field)));
        (void)n51_display_clock_gate(provider,enabled,1);
    }
}

void N51MobileDisplayPipe::powerPanel(bool enabled,bool notify,UInt64 *deadline)
{
    N51DisplayABI::NativePowerFields power(this);
    // Stock N51 has neither KSF_version nor esd-workaround. Command-mode
    // CRC gating still brackets the actual platform function as in N51.
    auto *timing=controller.timingBackend();
    if (!enabled && power.mode==1) timing->enableCRC(false);
    (void)panelPower(enabled,notify,deadline);
    if (enabled && power.mode==1) timing->enableCRC(true);
}

void N51MobileDisplayPipe::updateControllerPower()
{
    powerLocal.panelAvailable=panelFunctionAvailable();
    N51H4::NativeControllerPowerView state(this,powerLocal);
    PowerBus bus{*this};
    (void)N51H4::transitionPower<true>(state,bus);
    synchronizeInterruptPower();
}
