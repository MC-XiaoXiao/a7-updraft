/* Reconstructed from AppleSamsungDPTX-332.200.4, Apple Inc. */
#include "AppleSamsungDPTX.h"
#include "LinkHardware.h"

struct SamsungDPTXLinkBus {
    AppleSamsungDPTXControllerS5L8960X *owner;
    bool powered() { return owner->nativeField<UInt8>(DPTXNativeLayout::enabled) != 0; }
    UInt32 readReg(UInt32 reg, bool) { return dptx_controller_read_register(owner, reg); }
    void writeReg(UInt32 reg, UInt32 value) { dptx_controller_write_register(owner, reg, value); }
};

IOReturn AppleSamsungDPTXControllerS5L8960X::programTrainingPattern(IOService *, UInt32 pattern, bool scrambled) {
    SamsungDPTXLinkBus bus{this};
    SamsungDPTX::programTrainingPattern(bus, pattern, scrambled);
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXControllerS5L8960X::programQualityPattern(IOService *, UInt32 pattern, bool scrambled) {
    SamsungDPTXLinkBus bus{this};
    SamsungDPTX::programQualityPattern(bus, pattern, scrambled);
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXControllerS5L8960X::setASSREnabledGated(IOService *device, const UInt8 *enabled) {
    if (!device || nativeField<IOService *>(DPTXNativeLayout::device) != device) return kIOReturnNoDevice;
    if (!nativeField<UInt8>(DPTXNativeLayout::enabled)) return kIOReturnNotReady;
    if (supportsASSR()) {
        SamsungDPTXLinkBus bus{this};
        SamsungDPTX::setASSREnabled(bus, *enabled != 0);
        return kIOReturnSuccess;
    }
    return *enabled ? kIOReturnUnsupported : kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXControllerS5L8960X::getASSREnabledGated(IOService *, UInt8 *enabled) {
    SamsungDPTXLinkBus bus{this};
    *enabled = SamsungDPTX::getASSREnabled(bus);
    return kIOReturnSuccess;
}

IOReturn AppleSamsungDPTXControllerS5L8960X::setLaneCountGated(
    OSObject *object, void *device, void *value, void *, void *)
{
    auto *controller = static_cast<AppleSamsungDPTXControllerS5L8960X *>(object);
    auto *service = static_cast<IOService *>(device);
    if (service) {
        IOReturn result = dptx_controller_wait_aux_available(controller, service);
        if (result) return result;
    } else if (!controller->nativeField<UInt8>(DPTXNativeLayout::enabled)) {
        return kIOReturnNotReady;
    }
    const UInt32 count = *static_cast<const UInt32 *>(value);
    // A7 completes PLL/lane power immediately. The native 342..344 split
    // defers the first power-up to a later PHY callback absent on this SoC.
    controller->sourcePHY->setLaneCount(count);
    controller->setNativeField<UInt32>(DPTXNativeLayout::laneCount, count);
    controller->setNativeField<UInt8>(DPTXNativeLayout::laneChangePending, 0);
    if (service) dptx_controller_signal_aux_available(controller, service);
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXControllerS5L8960X::setLaneCount(IOService *device, UInt32 count) {
    return nativeField<IOCommandGate *>(DPTXNativeLayout::gate)->runAction(setLaneCountGated, device, &count);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::finishVideoStop(IOService *, const void *) {
    SamsungDPTXLinkBus bus{this};
    SamsungDPTX::finishVideoStop(bus);
    return kIOReturnSuccess;
}
