/* N51/16H88 H4 IRQ diagnostics over the selected iOS 13 common framework.
 * Hardware IRQ filtering and frame completion remain in the source H4 layer.
 */
#include "MobileDisplayPipe.h"
#include "NativeInterruptABI.h"
#include <IOKit/IOLib.h>
#include <libkern/c++/OSNumber.h>
#include <sys/systm.h>

#ifdef N51_DISPLAY_NATIVE_TRACE_PRESERVE_X24
// The 19H422 common helper can leave x24 changed when three surfaces are
// present. Preserve the IRQ caller's register while keeping native tracing.
__attribute__((naked)) void N51NativeDisplayPipe::traceActiveFrame()
{
    __asm__ volatile(
        "stp x29, x30, [sp, #-32]!\n"
        "mov x29, sp\n"
        "str x24, [sp, #16]\n"
        "bl _n51_h4_native_trace_active_frame\n"
        "ldr x24, [sp, #16]\n"
        "ldp x29, x30, [sp], #32\n"
        "ret\n");
}
#endif

void N51MobileDisplayPipe::controllerInterruptCounter(OSObject *owner,N51H4::Counter counter,UInt32 value)
{
    static const char *const names[]={"Num of Underruns","Num of Packet Miss","Num of Bad Packets",
        "Param Fifo Overrun Interrupt","DisplayAXIErrors"};
    auto *driver=static_cast<N51MobileDisplayPipe *>(owner);
    auto *number=OSNumber::withNumber(UInt64(value),32);
    if (number) {
        driver->setProperty(names[unsigned(counter)],number);
        number->release();
    } else IOLog("N51 display: cannot allocate counter property %s\n",names[unsigned(counter)]);
}

void N51MobileDisplayPipe::controllerUnderflow(OSObject *owner,const N51H4::UnderflowSnapshot &snapshot)
{
    auto *driver=static_cast<N51MobileDisplayPipe *>(owner);
    const auto *w=snapshot.words;
    IOLog("%s, intStatus=0x%x, dcEnab=0x%x\n",driver->getName(),w[0],w[1]);
    for (unsigned layer=0;layer<5;++layer)
        IOLog(" layer(%u) base=0x%x,format=0x%x, w=%u, h=%u, stride=0x%x,SrcX=%u, SrcY=%u, dstW=%u, dstH=%u, dstX=%u, dstY=%u\n",
            layer,w[2+layer],w[7+layer],w[12+layer],w[17+layer],w[22+layer],w[27+layer],
            w[32+layer],w[37+layer],w[42+layer],w[47+layer],w[52+layer]);
}

void N51MobileDisplayPipe::reportControllerFault(UInt32 index)
{
    const auto *w=pipeline.events()->fault(index)->words;
    IOLog("%s MMU fault info - fault layer=%u, plane=%u, fault=0x%x, base=0x%x, width=%u, height=%u, stride=0x%x, xOffset=%u, yOffset=%u, format=0x%x\n",
        getName(),w[0],w[1],w[2],w[3],w[5],w[6],w[7],w[8],w[9],w[4]);
}

void N51MobileDisplayPipe::controllerInterruptEvent(OSObject *owner,N51H4::IrqEvent event,UInt64 a,UInt64 b,UInt64)
{
    auto *driver=static_cast<N51MobileDisplayPipe *>(owner);
    switch (event) {
    case N51H4::IrqEvent::FrameActiveTrace:driver->traceActiveFrame();break;
    case N51H4::IrqEvent::SwapDoneTrace:driver->traceCompletedSwap();break;
    case N51H4::IrqEvent::FaultReport:driver->reportControllerFault(UInt32(a));break;
    case N51H4::IrqEvent::Fatal:
        if (N51H4::FatalReason(a)==N51H4::FatalReason::Memory)
            for (unsigned index=0;index<5;++index)
                if (UInt32(b)&(N51H4::UI0Fault<<index)) driver->reportControllerFault(index);
        panic("N51 display interrupt failure: reason=%u status=0x%x",UInt32(a),UInt32(b));
    default:break; // H4 consumes frame/power events before forwarding here.
    }
}
