/* A7 hardware interrupt handling on the selected native IOAV/DP framework. */
#include "AppleSamsungDPTX.h"
#include "Interrupt.h"
#include <IOKit/IOLib.h>

struct SamsungDPTXInterruptBus {
    AppleSamsungDPTXControllerS5L8960X *controller;
    UInt32 read(UInt32 address) { return dptx_controller_read_register(controller, address); }
    void write(UInt32 address, UInt32 value) { dptx_controller_write_register(controller, address, value); }
    IODPDevice *currentDevice() { return controller->nativeField<IODPDevice *>(DPTXNativeLayout::device); }
    IODPDevice *pendingDevice() { return controller->nativeField<IODPDevice *>(DPTXNativeLayout::pendingDevice); }
    void setAuxStatus(UInt32 value) { controller->setNativeField(DPTXNativeLayout::auxStatus, value); }
    void incrementAuxTimeouts() {
        controller->setNativeField(DPTXNativeLayout::auxTimeouts, controller->nativeField<UInt32>(DPTXNativeLayout::auxTimeouts) + 1);
    }
    void wakeAux() {
        controller->nativeField<IOCommandGate *>(DPTXNativeLayout::gate)->commandWakeup(
            reinterpret_cast<UInt8 *>(controller) + DPTXNativeLayout::auxStatus, false);
    }
    void serviceIRQ(IODPDevice *device) { device->handleServiceIRQ(0); }
    bool immediateHPD() { return controller->nativeField<bool>(DPTXNativeLayout::immediateHPD); }
    UInt32 timerMode() {
#if VERSION_MAJOR == 19
        return controller->nativeSlot194();
#else
        return controller->nativeSlot193();
#endif
    }
    IOAVAsyncEventSource *hpd() { return controller->nativeField<IOAVAsyncEventSource *>(DPTXNativeLayout::hpd); }
    IOAVAsyncEventSource *addition() { return controller->nativeField<IOAVAsyncEventSource *>(DPTXNativeLayout::addition); }
    void cancelAddition() { addition()->cancelPending(); }
    void cancelHPD() { hpd()->cancelPending(); }
    void signalHPD() { hpd()->signal(); }
    void delayHPD() { hpd()->setTimeoutMS(controller->nativeField<UInt32>(DPTXNativeLayout::hpdDelay)); }
    void delayAddition() { addition()->setTimeoutMS(controller->nativeField<UInt32>(DPTXNativeLayout::additionDelay)); }
    void wakeHPD(bool attached, bool immediate) {
        controller->nativeField<IOCommandGate *>(DPTXNativeLayout::workLoopGate)->commandWakeup(
            reinterpret_cast<void *>(static_cast<uintptr_t>(attached)), immediate);
    }
    bool tracing() { return controller->nativeField<UInt8>(DPTXNativeLayout::traceFlags) & 0x20; }
    void logInterrupt(UInt32 common4, UInt32 common1, UInt32 status) {
        if (tracing()) IOLog("AppleSamsungDPTX: interrupt %08x %08x %08x\n", common4, common1, status);
    }
    void logAux(UInt32 channel, UInt32 reply) {
        if (tracing()) IOLog("AppleSamsungDPTX: AUX_CH_STA=%08x AUX_ERR_NUM=%08x AUX_RX_COMM=%08x\n",
                             channel, read(0x784), reply);
    }
    void logHPD() {
        if (tracing()) IOLog("AppleSamsungDPTX: DPTX_SYS_CTL_3=%u\n", read(0x608));
    }
};

void AppleSamsungDPTXControllerS5L8960X::handleInterrupt(IOInterruptEventSource *)
{
    // The retained IOAV interrupt callback has already checked event-source
    // enablement and the controller's native enabled state before dispatch.
    SamsungDPTXInterruptBus bus{this};
    SamsungDPTX::handleInterrupt(bus);
}
