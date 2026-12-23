/* ApplePinotLCD-46.200.1 panel class 1/2 power sequence. */
#pragma once
#include <stdint.h>
namespace N51Pinot {
struct State {
    bool enabled = true;
    unsigned panelClass = 1;
    uint32_t traceLevel = 0;
    template<class Bus> int32_t setPower(Bus &bus, bool enable, uint64_t *completionDeadline) {
        if (enable == enabled) return 0;
        int32_t result;
        uint64_t deadline = 0;
        if (enable) {
            result = bus.ldo(true); if (result) return result;
            result = bus.trace(traceLevel = !traceLevel); if (result) return result;
            deadline = bus.deadlineMS(10);
            result = bus.dsiPower(true); if (result) return result;
            bus.waitUntil(deadline);
            result = bus.reset(false); if (result) return result;
            result = bus.trace(traceLevel = !traceLevel); if (result) return result;
            bus.sleepMS(7);
            result = bus.command(0x11); if (result) return result;
            result = bus.trace(traceLevel = !traceLevel); if (result) return result;
            if (panelClass >= 2) {
                bus.delayUS(12);
                result = bus.highSpeed(true); if (result) return result;
                deadline = bus.deadlineMS(100);
                result = bus.trace(traceLevel = !traceLevel); if (result) return result;
                bus.completion(true);
                result = bus.trace(traceLevel = !traceLevel); if (result) return result;
                bus.waitUntil(deadline);
                result = bus.command(0x29); if (result) return result;
                result = bus.trace(traceLevel = !traceLevel); if (result) return result;
                deadline = bus.deadlineMS(84);
                result = bus.video(true); if (result) return result;
            } else {
                deadline = bus.deadlineMS(134);
                bus.sleepMS(5);
                result = bus.highSpeed(true); if (result) return result;
                result = bus.trace(traceLevel = !traceLevel); if (result) return result;
                result = bus.video(true); if (result) return result;
                bus.completion(true);
                result = bus.trace(traceLevel = !traceLevel); if (result) return result;
                bus.waitUntil(deadline);
                result = bus.command(0x29); if (result) return result;
                result = bus.trace(traceLevel = !traceLevel); if (result) return result;
                deadline = bus.deadlineMS(101);
            }
            if (completionDeadline) *completionDeadline = deadline;
            else bus.waitUntil(deadline);
            result = bus.trace(traceLevel = !traceLevel); if (result) return result;
            bus.interrupt(true);
        } else {
            bus.interrupt(false);
            result = bus.command(0x28); if (result) return result;
            result = bus.command(0x10); if (result) return result;
            bus.sleepMS(100);
            if (panelClass >= 2) bus.sleepMS(34);
            result = bus.highSpeed(false); if (result) return result;
            result = bus.dsiPower(false); if (result) return result;
            result = bus.reset(true); if (result) return result;
            result = bus.ldo(false); if (result) return result;
            bus.completion(false);
            result = bus.trace(traceLevel = 0); if (result) return result;
        }
        enabled = enable;
        return 0;
    }
};
}
