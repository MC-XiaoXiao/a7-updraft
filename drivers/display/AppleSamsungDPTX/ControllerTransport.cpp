/* Original A7 AUX/I2C/DPCD protocol on the native 19 command gate and IRQ state. */
#include "AppleSamsungDPTX.h"
#include "I2C.h"
#include <IOKit/IOLib.h>
#include <kern/clock.h>

struct SamsungDPTXTransportBus {
    AppleSamsungDPTXControllerS5L8960X &owner;
    bool powered() { return owner.nativeField<UInt8>(DPTXNativeLayout::enabled) != 0; }
    void *device() { return owner.nativeField<IOService *>(DPTXNativeLayout::device); }
    IOCommandGate *gate() { return owner.nativeField<IOCommandGate *>(DPTXNativeLayout::gate); }
    void *event(UInt32 offset) { return reinterpret_cast<UInt8 *>(&owner) + offset; }
    UInt32 readReg(UInt32 offset, bool) { return dptx_controller_read_register(&owner, offset); }
    void writeReg(UInt32 offset, UInt32 value) { dptx_controller_write_register(&owner, offset, value); }
    void delayUS(UInt32 value) { IODelay(value); }
    void sleepMS(UInt32 value) { IOSleep(value); }
    UInt64 deadlineMS(UInt32 milliseconds) {
        UInt64 deadline;
        clock_interval_to_deadline(milliseconds, kMillisecondScale, &deadline);
        return deadline;
    }
    int32_t waitAuxAvailability(void *requestDevice) {
        return dptx_controller_wait_aux_available(&owner, static_cast<IOService *>(requestDevice));
    }
    void signalAuxAvailability(void *requestDevice) {
        dptx_controller_signal_aux_available(&owner, static_cast<IOService *>(requestDevice));
    }
    int32_t waitAuxStatus(UInt32 milliseconds) {
        return gate()->commandSleep(event(DPTXNativeLayout::auxStatus), deadlineMS(milliseconds), 0);
    }
    int32_t takeAuxStatus() {
        int32_t value = owner.nativeField<int32_t>(DPTXNativeLayout::auxStatus);
        owner.setNativeField<UInt32>(DPTXNativeLayout::auxStatus, 0);
        return value;
    }
    [[noreturn]] void panicAuxWait(int32_t wait, UInt32 interrupts, UInt32 channel, UInt32 reply) {
        const char *reason = wait == 1 ? "timeout" :
                             wait == int32_t(0xe00002e2) ? "permission error" : "wait result";
        panic("Unexpected %s (0x%08x) while waiting for AUX interrupt: INT_STA=0x%08x "
              "AUX_CH_STA=0x%08x AUX_RX_COMM=0x%08x\n", reason, wait, interrupts, channel, reply);
    }
};

struct SamsungDPTXAUXRequest {
    UInt32 address;
    UInt32 offset;
    const void *data;
    UInt32 length;
    UInt32 milliseconds;
};

IOReturn AppleSamsungDPTXControllerS5L8960X::readI2CGated(
    OSObject *object, void *device, void *value, void *, void *)
{
    auto *controller = static_cast<AppleSamsungDPTXControllerS5L8960X *>(object);
    auto &request = *static_cast<SamsungDPTXAUXRequest *>(value);
    SamsungDPTXTransportBus bus{*controller};
    return SamsungDPTX::readI2C(bus, device, request.address, request.offset,
        const_cast<UInt8 *>(static_cast<const UInt8 *>(request.data)), request.length);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::readI2C(
    IOService *device, UInt32 address, UInt32 offset, UInt8 *data, UInt32 length)
{
    SamsungDPTXAUXRequest request{address, offset, data, length, 0};
    return nativeField<IOCommandGate *>(DPTXNativeLayout::gate)->runAction(readI2CGated, device, &request);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::writeI2CGated(
    OSObject *object, void *device, void *value, void *, void *)
{
    auto *controller = static_cast<AppleSamsungDPTXControllerS5L8960X *>(object);
    auto &request = *static_cast<SamsungDPTXAUXRequest *>(value);
    SamsungDPTXTransportBus bus{*controller};
    return SamsungDPTX::writeI2C(bus, device, request.address, request.offset,
        static_cast<const UInt8 *>(request.data), request.length);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::writeI2C(
    IOService *device, UInt32 address, UInt32 offset, const UInt8 *data, UInt32 length)
{
    SamsungDPTXAUXRequest request{address, offset, data, length, 0};
    return nativeField<IOCommandGate *>(DPTXNativeLayout::gate)->runAction(writeI2CGated, device, &request);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::readDPCDGated(
    OSObject *object, void *device, void *value, void *, void *)
{
    auto *controller = static_cast<AppleSamsungDPTXControllerS5L8960X *>(object);
    auto &request = *static_cast<SamsungDPTXAUXRequest *>(value);
    SamsungDPTXTransportBus bus{*controller};
    return SamsungDPTX::readDPCD(bus, device, request.address,
        const_cast<UInt8 *>(static_cast<const UInt8 *>(request.data)), request.length, request.milliseconds);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::readDPCD(
    IOService *device, UInt32 address, UInt8 *data, UInt32 length, UInt32 milliseconds)
{
    SamsungDPTXAUXRequest request{address, 0, data, length, milliseconds};
    return nativeField<IOCommandGate *>(DPTXNativeLayout::gate)->runAction(readDPCDGated, device, &request);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::writeDPCDGated(
    OSObject *object, void *device, void *value, void *, void *)
{
    auto *controller = static_cast<AppleSamsungDPTXControllerS5L8960X *>(object);
    auto &request = *static_cast<SamsungDPTXAUXRequest *>(value);
    SamsungDPTXTransportBus bus{*controller};
    return SamsungDPTX::writeDPCD(bus, device, request.address,
        static_cast<const UInt8 *>(request.data), request.length, request.milliseconds);
}
IOReturn AppleSamsungDPTXControllerS5L8960X::writeDPCD(
    IOService *device, UInt32 address, const UInt8 *data, UInt32 length, UInt32 milliseconds)
{
    SamsungDPTXAUXRequest request{address, 0, data, length, milliseconds};
    return nativeField<IOCommandGate *>(DPTXNativeLayout::gate)->runAction(writeDPCDGated, device, &request);
}
