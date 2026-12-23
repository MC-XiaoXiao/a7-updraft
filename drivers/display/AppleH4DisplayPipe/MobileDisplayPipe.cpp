/* Reconstructed from Apple Inc., N51/16H88 AppleMobileADBE0.
 * N51's stock disp0 tree has no KSF_version or partial-frame functions.
 */
#include "MobileDisplayPipe.h"
#include "NativeMobileController.h"
#include "NativeFramebufferPower.h"
#include <libkern/c++/OSDictionary.h>
#include <libkern/c++/OSIterator.h>
#include <kern/clock.h>

OSDefineMetaClassAndStructors(N51MobileDisplayPipe,N51H4DisplayPipe)

bool N51MobileDisplayPipe::init(OSDictionary *dictionary)
{
    runtime.brightnessCorrection=65536;
    return N51H4DisplayPipe::init(dictionary);
}

UInt32 N51MobileDisplayPipe::nominalFrameInterval()
{
    return 16666666; // N51 nominal 60 Hz interval, in nanoseconds.
}

void N51MobileDisplayPipe::ticksToNanoseconds(UInt64 ticks,UInt64 *nanoseconds)
{
    absolutetime_to_nanoseconds(ticks,nanoseconds);
}

void N51MobileDisplayPipe::nanosecondsToTicks(UInt64 nanoseconds,UInt64 *ticks)
{
    nanoseconds_to_absolutetime(nanoseconds,ticks);
}

IOService *N51MobileDisplayPipe::backlightService()
{
    if (!backlight) {
        OSObject *property=copyProperty("BacklightMatching");
        auto *matching=OSDynamicCast(OSDictionary,property);
        if (matching) {
            OSIterator *iterator=IOService::getMatchingServices(matching);
            if (iterator) {
                backlight=static_cast<IOService *>(iterator->getNextObject());
                if (backlight) backlight->retain();
                iterator->release();
            }
        }
        if (property) property->release();
    }
    return backlight;
}

void N51MobileDisplayPipe::beginSwap()
{
    N51DisplayABI::NativePowerFields power(this);
    if (!power.controller && !N51DisplayABI::forceFrameProgram(this)) return;
    N51NativeDisplayPipe::beginSwap();
    // Completion of the first visible frame makes the original H4 current
    // mapping query true. Until then, keep the deferred backlight request.
    if (powerLocal.panelJustEnabled) (void)enableBacklight(true);
}

bool N51MobileDisplayPipe::idleConditionActive()
{
    return N51DisplayABI::forceFrameProgram(this);
}

void N51MobileDisplayPipe::setTimings(bool enabled)
{
    applyControllerTimings(enabled);
}

IOReturn N51MobileDisplayPipe::enableBacklight(bool enabled)
{
    IOService *light=backlightService();
    if (!enabled) powerLocal.panelJustEnabled=false;
    if (!light) return kIOReturnNotFound;
    if (isDarkBoot()) return kIOReturnSuccess;
    if (enabled) {
        if (!hasMappings()) return kIOReturnSuccess;
        clock_delay_until(powerLocal.panelDeadline);
        (void)light->message(0xe0014001U,this,reinterpret_cast<void *>(uintptr_t(1)));
        powerLocal.panelJustEnabled=false;
        (void)messageClients(0xe0014100U,nullptr,0);
    } else {
        (void)light->message(0xe0014001U,this,nullptr);
        (void)messageClients(0xe0014101U,nullptr,0);
    }
    return kIOReturnSuccess;
}

void N51MobileDisplayPipe::free()
{
    releaseControllerPowerInterest();
    disconnectPanelFunction();
    if (backlight) { backlight->release();backlight=nullptr; }
    releaseControllerObjects();
    N51H4DisplayPipe::free();
}
