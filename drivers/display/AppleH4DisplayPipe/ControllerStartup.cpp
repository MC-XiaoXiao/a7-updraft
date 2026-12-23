/* Reconstructed from Apple Inc., N51/16H88 startWithIBoot power registration.
 * Standard IOKit PM calls use the iOS 13 SDK and selected common notification.
 */
#include "MobileDisplayPipe.h"
#include "NativeControllerStartup.h"
#include <IOKit/pwr_mgt/RootDomain.h>
#include <IOKit/pwr_mgt/IOPMpowerState.h>

namespace {
IOPMPowerState controllerPowerStates[]={
    {1,0,0,0,0,0,0,0,0,0,0,0},
    {1,kIOPMDeviceUsable,kIOPMPowerOn,kIOPMPowerOn,0,0,0,0,0,0,0,0}
};
static_assert(sizeof(IOPMPowerState)==96,"selected arm64 IOKit PM state ABI");
}

void N51MobileDisplayPipe::registerControllerPowerManagement(IOService *provider)
{
    auto *notifier=registerPrioritySleepWakeInterest(n51_controller_power_interest,this,nullptr);
    N51DisplayABI::setControllerPowerInterest(this,notifier);
    N51DisplayABI::setControllerPMReady(this);
    PMinit();
    provider->joinPMtree(this);
    (void)registerPowerDriver(this,controllerPowerStates,2);
}

void N51MobileDisplayPipe::releaseControllerPowerInterest()
{
    auto *notifier=N51DisplayABI::controllerPowerInterest(this);
    N51DisplayABI::setControllerPowerInterest(this,nullptr);
    // IONotifier::remove() consumes the caller reference after waiting.
    if (notifier) notifier->remove();
}

void N51MobileDisplayPipe::completeControllerStartup()
{
    auto *timing=controller.timingBackend();
    if (timing->blockEnabled(6)) (void)setDarkEnhancer(true,0,1);
    timing->finishBlockStartup();
    // The original boot query sets both the timing-configured and running
    // flags to the same hardware sample before an EDT timing write.
    if (!controller.timingsFromIBoot()) {
        setInterrupts(true);
        powerUpRegisters();
        setTimings(true);
    }
    timing->finishScanoutStartup();
    // Stock N51 has no esd-workaround or partial-frame platform functions.
    publishRuntimeProperty(N51ControllerRuntimeABI::ESDThresholdMS,0);
}
