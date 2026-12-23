/* Reconstructed Apple Samsung S5L8960X register initialization. */
#include "AppleSamsungDPTX.h"
#include "ControllerHardware.h"
#include <IOKit/IOLib.h>
#include <IOKit/IOTimerEventSource.h>

struct SamsungDPTXControllerBus {
    AppleSamsungDPTXControllerS5L8960X &owner;
    UInt32 readReg(UInt32 offset, bool) { return dptx_controller_read_register(&owner, offset); }
    void writeReg(UInt32 offset, UInt32 value) { dptx_controller_write_register(&owner, offset, value); }
    void sleepMS(UInt32 value) { IOSleep(value); }
    void delayUS(UInt32 value) { IODelay(value); }
    void resetAuxStatus() { owner.setNativeField<UInt32>(DPTXNativeLayout::auxStatus, 0); }
    void resetLinkInterruptState() { owner.setNativeField<UInt32>(DPTXNativeLayout::linkInterruptState, 0); }
    bool outstandingAudioDMA() {
        // The original S5L8960X [323]->[322] is false. Its handleStart does not
        // allocate the audio DMA descriptor/event source. A7 eDP has no delegate.
        return false;
    }
    [[noreturn]] void panicAudioDMA() {
        panic("Disabling audio FIFO with DMA in progress!\n");
    }
    void initializePHY() { owner.sourcePHY->initPHY(); }
    void setPHYLaneCount(UInt32 value) { owner.sourcePHY->setLaneCount(value); }
    bool forceDeviceAddition() { return owner.nativeField<UInt8>(DPTXNativeLayout::immediateHPD) != 0; }
    void scheduleDeviceAddition() {
        owner.nativeField<IOTimerEventSource *>(DPTXNativeLayout::addition)->setTimeoutMS(owner.nativeField<UInt32>(DPTXNativeLayout::additionDelay));
    }
};

void AppleSamsungDPTXControllerS5L8960X::initializeHardware()
{
    SamsungDPTXControllerBus bus{*this};
    SamsungDPTX::initializeControllerS5L8960X(bus, externalNCO, embeddedDisplay);
}

UInt32 AppleSamsungDPTXControllerS5L8960X::getRegisterSpan() { return 0x900; }
UInt32 AppleSamsungDPTXControllerS5L8960X::getMaximumTrainingPattern() { return 2; }
UInt32 AppleSamsungDPTXControllerS5L8960X::getMaximumPixelClock()
{
    OSData *embedded = OSDynamicCast(OSData, hardwareProvider->getProperty("embedded"));
    bool enabled = embedded && *static_cast<const UInt32 *>(embedded->getBytesNoCopy()) != 0;
    return enabled ? 0xffffffff : 155000000;
}
bool AppleSamsungDPTXControllerS5L8960X::supportsSlaveVideo() { return true; }

IOReturn AppleSamsungDPTXControllerS5L8960X::updateLinkRateDependentParameters(
    IOService *, IOService *, const void *, const void *)
{
    // Native ANX [379] rejects the absent param FIFO before dispatching [312].
    // The alternate caller is installed only by T8011 and its descendants.
    return kIOReturnUnsupported;
}
