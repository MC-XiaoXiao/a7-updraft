/* Apple Inc., N51/16H88 H4 powerUpRegisters (81e30fc).
 * The caller owns powered register access and has halted scanout/timings.
 * Common framebuffer and color operations are supplied by the iOS 13 owner.
 */
#pragma once
#include "Registers.h"

namespace N51H4 {
struct RestoreTraits {
    bool earlyChipRevision=false,skipBusTuning=false;
};

template<class Bus> int32_t restoreRegisters(Bus &bus,uint32_t width,uint32_t height,
                                            const RestoreTraits &traits) {
    int32_t result=bus.registerPower(true);
    if (result) return result;
    bus.write(FrameSize,((width&0xfff)<<16)|(height&0xfff));bus.write(PipeControl,1);
    bus.write(0x2040,0);bus.write(0x2044,0);bus.write(0x2048,0);bus.write(Background,0);
    result=bus.underrun(0x3ff);
    if (result) return result;
    bus.write(Flush,1);
    // Stock only diagnoses a nonempty FIFO. Retain software ownership on
    // failure rather than discard mappings while hardware still has packets.
    if (bus.read(ParameterCount)) return int32_t(0xe00002d5U);
    bus.write(0x104c,1);
    result=Registers::programBusLimits(bus,width,traits.earlyChipRevision,traits.skipBusTuning);
    if (result) return result;
    result=bus.discardAfterHalt();
    if (result) return result;
    bus.restoreNotifications();
    result=bus.restoreColor();
    if (result) return result;
    bus.invalidateMemoryCache();bus.resetIdleDetectors();
    return Success;
}
}
