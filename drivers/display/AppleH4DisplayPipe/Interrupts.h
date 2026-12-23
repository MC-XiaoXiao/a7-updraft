/* Apple Inc., IOMobileFramebuffer-166.6.1 / N51 H4 interrupt restoration.
 * Bus callbacks separate the hard IRQ from gated framebuffer operations.
 */
#pragma once
#include "Registers.h"

namespace N51H4 {
enum Interrupt : uint32_t {
    Vblank = 1, Underflow = 2, PacketMiss = 8, PacketAlignment = 0x40,
    PacketDone = 0x100, ParameterOverflow = 0x200, MasterError = 0x800,
    UI0Fault = 0x1000, UI1Fault = 0x2000, Video0Fault = 0x4000,
    Video1Fault = 0x8000, Video2Fault = 0x10000,
    MmuFaultBits = 0x1f000, DefaultInterruptMask = 0x1fa42
};

enum class IrqEvent : uint32_t {
    FrameStart, CacheUpdate, PipeFrameEvent, Schedule, SwapDoneTrace,
    SwapComplete, RecoverPacket, PowerUpdate, FrameActiveTrace, ProgramFrame,
    Completion, IdleUpdate, FrameInfo, FaultReport, Fatal
};
enum class Counter : uint32_t { Underflows, PacketMisses, BadPackets, Overflows, MasterErrors };
enum class FatalReason : uint32_t { None, ParameterPacket, Memory, Underflow, Unexpected };

template<class View> bool copyFaultTables(View &view, unsigned layer, unsigned plane, unsigned count,
                                         uint32_t *destination, size_t words) {
    if (!destination || count>64 || words<size_t(count)*1024) return false;
    for (unsigned i=0; i<count; ++i) {
        const uint32_t *source=view.currentTable(layer,plane,i);
        for (unsigned j=0; j<1024; ++j) destination[i*1024+j]=source ? source[j] : 0;
    }
    return true;
}

struct MmuFaultSnapshot {
    uint32_t words[12] = {};
    template<class Bus> void capture(Bus &bus, unsigned layer, unsigned plane) {
        words[0]=layer; words[1]=plane;
        if (layer < 2) {
            const uint32_t bank=layer*0x1000;
            words[2]=bus.read(0x4094+bank); words[3]=bus.read(0x4044+bank);
            const uint32_t dimensions=bus.read(0x4050+bank);
            words[5]=(dimensions>>16)&0xfff; words[6]=dimensions&0xfff;
            words[7]=bus.read(0x4048+bank);
            const uint32_t source=bus.read(0x404c+bank);
            words[8]=(source>>16)&0x1fff; words[9]=source&0x1fff;
            words[4]=bus.read(0x4040+bank);
        } else {
            words[2]=bus.read(0x3d64+plane*4); words[3]=bus.read(0x307c+plane*4);
            const uint32_t dimensions=bus.read(plane ? 0x3098 : 0x3094);
            words[5]=(dimensions>>16)&0xfff; words[6]=dimensions&0xfff;
            words[7]=bus.read(0x3088+plane*4);
            const uint32_t source=bus.read(plane ? 0x3078 : 0x3074);
            words[8]=(source>>16)&0x1fff; words[9]=source&0x1fff;
            words[4]=bus.read(0x3070);
        }
        // Native fault dumps capture 64 UI tables, but only 8/4/2 video
        // tables. These diagnostic limits differ from mapping capacities.
        bus.copyTables(layer,plane,layer<2 ? 64U : 8U>>plane);
    }
};

struct UnderflowSnapshot {
    uint32_t words[57] = {};
    template<class Bus> void capture(Bus &bus, uint32_t pending) {
        words[0]=pending; words[1]=bus.read(PipeControl);
        for (unsigned layer=0; layer<2; ++layer) {
            const uint32_t bank=0x4000+layer*0x1000;
            words[2+layer]=bus.read(bank+0x44);
            uint32_t value=bus.read(bank+0x50);
            words[12+layer]=(value>>16)&0xfff; words[17+layer]=value&0xfff;
            value=bus.read(bank+0x4c);
            words[27+layer]=(value>>16)&0x1fff; words[32+layer]=value&0x1fff;
            words[22+layer]=bus.read(bank+0x48); words[7+layer]=bus.read(bank+0x40);
            value=bus.read(bank+0x58);
            words[37+layer]=(value>>16)&0xfff; words[42+layer]=value&0xfff;
            value=bus.read(bank+0x54);
            words[47+layer]=(value>>16)&0x7ff; words[52+layer]=value&0x7ff;
        }
        for (unsigned plane=0; plane<2; ++plane) {
            words[4+plane]=bus.read(0x307c+plane*4);
            uint32_t value=bus.read(plane ? 0x3098 : 0x3094);
            words[14+plane]=(value>>16)&0xfff; words[19+plane]=value&0xfff;
            value=bus.read(plane ? 0x3078 : 0x3074);
            words[29+plane]=(value>>16)&0x1fff; words[34+plane]=value&0x1fff;
            words[24+plane]=bus.read(0x3088+plane*4); words[9+plane]=bus.read(0x3070);
            value=bus.read(0x309c);
            words[39+plane]=(value>>16)&0xfff; words[44+plane]=value&0xfff;
            value=bus.read(0x30a0);
            words[49+plane]=(value>>16)&0x7ff; words[54+plane]=value&0x7ff;
        }
    }
};

struct InterruptState {
    bool stopped=true, powered=false, controllerPower=false, controllerState=false;
    bool specialMode=false, panicOnUnderflow=false, fatalMasterError=false;
    bool frameNotifications=false, completionArmed=false, suppressUnderflowLogs=false;
    uint32_t mask=DefaultInterruptMask, notificationCount=0, nextNotificationCount=0;
    uint32_t vblankCount=0, counters[5]={};
    uint16_t expectedFrame=0;
    // Gated callback context, not an independently queued completion. Keep
    // the hardware sample across trace/client callbacks that may change the
    // next expected frame. Only valid during the matched completion event.
    uint16_t completedFrame=0;
    bool completionMatched=false;
    uint64_t filterTime=0, vblankTime=0;
    FatalReason fatal=FatalReason::None;
    MmuFaultSnapshot faults[5];
    UnderflowSnapshot underflow;

    template<class Bus> bool filter(Bus &bus) {
        filterTime=bus.time(); bus.timestamp(filterTime);
        if (stopped) return true;
        if (fatal!=FatalReason::None) return true;
        // Power transitions disable/drain the source before unmapping MMIO.
        // A late filter never probes an unpowered block.
        if (!powered) return false;
        const uint32_t pending=bus.latch(bus.read(InterruptAck));
        bus.write(InterruptAck,pending);
        const uint32_t enabled=pending&mask;
        if (enabled & ~uint32_t(Vblank)) {
            if (enabled&Underflow) underflow.capture(bus,pending);
            for (unsigned i=0; i<5; ++i) if (enabled&(UI0Fault<<i))
                faults[i].capture(bus,i<2 ? i : 2,i<2 ? 0 : i-2);
            if (enabled&(PacketAlignment|ParameterOverflow)) fatal=FatalReason::ParameterPacket;
            else if ((enabled&Underflow)&&panicOnUnderflow) fatal=FatalReason::Underflow;
            else if ((enabled&MmuFaultBits) || ((enabled&MasterError)&&fatalMasterError)) fatal=FatalReason::Memory;
            if (fatal!=FatalReason::None) {
                bus.write(Flush,1); bus.fatal(fatal,pending);
            }
            return true;
        }
        if (enabled&Vblank) {
            ++vblankCount; vblankTime=bus.time(); bus.fastVblank(vblankTime);
            return !specialMode || !(bus.read(PipeStatus)&0x10000000);
        }
        if (pending) { fatal=FatalReason::Unexpected; bus.fatal(fatal,pending); }
        return false;
    }

    template<class Bus> void count(Bus &bus, Counter counter) {
        const unsigned index=unsigned(counter);
        bus.counter(counter,++counters[index]);
    }

    // Called on the owning workloop/command gate. latch/take/restore are atomic
    // in the runtime adapter; events arriving during handling remain pending.
    template<class Bus> void handle(Bus &bus) {
        completionMatched=false;
        uint32_t remaining=bus.take();
        if (fatal!=FatalReason::None) {
            bus.event(IrqEvent::Fatal,uint32_t(fatal),remaining);
            notificationCount=0;
            return;
        }
        if (stopped) { notificationCount=0; bus.restore(remaining); return; }
        if (!powered) {
            bus.event(IrqEvent::SwapComplete);
            if (bus.completionReady(completionArmed)) bus.event(IrqEvent::Completion);
            notificationCount=0; bus.restore(remaining); return;
        }
        if (remaining&Vblank) {
            bus.event(IrqEvent::FrameStart);
            bus.event(IrqEvent::CacheUpdate);
            bus.event(IrqEvent::PipeFrameEvent);
            if (bus.allowSchedule()) bus.event(IrqEvent::Schedule,0);
            const uint32_t original=remaining;
            remaining &= ~uint32_t(Vblank);
            if (original&PacketDone) {
                remaining &= ~uint32_t(PacketDone);
                const uint16_t observed=uint16_t(bus.read(0x1048));
                if (expectedFrame==observed) {
                    completedFrame=observed;completionMatched=true;
                    bus.event(IrqEvent::SwapDoneTrace);
                    bus.event(IrqEvent::SwapComplete);
                    completionMatched=false;
                    if (!controllerPower || !powered) {
                        notificationCount=0; bus.restore(remaining); return;
                    }
                    if (frameNotifications && notificationCount) {
                        const uint32_t crc=bus.read(0x2054);
                        const uint64_t display=bus.displayCRC();
                        bus.event(IrqEvent::FrameInfo,notificationCount,crc,display);
                    }
                } else if (original&PacketMiss) bus.event(IrqEvent::RecoverPacket);
            } else {
                if (!controllerState) {
                    if (!controllerPower) { notificationCount=0; bus.restore(remaining); return; }
                    if (bus.canPrepare()) bus.event(IrqEvent::PowerUpdate);
                }
                if (!controllerPower || !powered) {
                    notificationCount=0; bus.restore(remaining); return;
                }
            }
            bus.event(IrqEvent::FrameActiveTrace);
            bus.event(IrqEvent::ProgramFrame);
            if (bus.completionReady(completionArmed)) bus.event(IrqEvent::Completion);
            bus.event(IrqEvent::IdleUpdate);
        }
        if (remaining&Underflow) {
            if (!suppressUnderflowLogs) bus.reportUnderflow(underflow);
            count(bus,Counter::Underflows); remaining &= ~uint32_t(Underflow);
        }
        if (remaining&PacketMiss) { count(bus,Counter::PacketMisses); remaining &= ~uint32_t(PacketMiss); }
        if (remaining&PacketAlignment) { count(bus,Counter::BadPackets); remaining &= ~uint32_t(PacketAlignment); }
        if (remaining&ParameterOverflow) { count(bus,Counter::Overflows); remaining &= ~uint32_t(ParameterOverflow); }
        if (remaining&MasterError) { count(bus,Counter::MasterErrors); remaining &= ~uint32_t(MasterError); }
        for (unsigned i=0; i<5; ++i) if (remaining&(UI0Fault<<i)) bus.event(IrqEvent::FaultReport,i);
        notificationCount=bus.frameSequence(nextNotificationCount);
        bus.restore(remaining);
    }
};
}
