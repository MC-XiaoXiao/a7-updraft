/* AppleSamsungDPTX-332.200.4 A7 interrupt sequence (Apple Inc., 16H88).
 * The S5L8960X HDCP interrupt capability is false. Its three status registers,
 * AUX reply mapping and HPD debounce ordering are retained here.
 */
#pragma once
#include <stdint.h>

namespace SamsungDPTX {
template<class Bus> void handleInterrupt(Bus &bus)
{
    const auto device = bus.currentDevice();
    const uint32_t common4 = bus.read(0x3d0);
    bus.write(0x3d0, common4);
    const uint32_t common1 = bus.read(0x3c4);
    bus.write(0x3c4, common1);
    const uint32_t status = bus.read(0x3dc);
    bus.write(0x3dc, status);
    bus.logInterrupt(common4, common1, status);
    if (bus.pendingDevice() == device && !(bus.read(0x7a4) & 1)) {
        if (status & 2) {
            bus.setAuxStatus(0);
            bus.wakeAux();
        }
        if (status & 1) {
            const uint8_t channel = bus.read(0x780);
            const uint8_t reply = bus.read(0x78c);
            bus.logAux(channel & 15, reply);
            uint32_t result;
            switch (channel & 15) {
                case 0: result = 0; break;
                case 1:
                case 7: result = 0xe0114100; break;
                case 2:
                    result = 0xe00002ed;
                    bus.incrementAuxTimeouts();
                    break;
                case 4: result = reply == 8 ? 0xe0114001 : 0xe0114101; break;
                case 5: result = 0xe0114102; break;
                case 6: result = 0xe0114103; break;
                case 8: result = 0xe0114000; break;
                default: result = 0xe00002ca; break;
            }
            bus.setAuxStatus(result);
            bus.wakeAux();
        }
    }
    if (device && (status & 0x40)) bus.serviceIRQ(device);
    if (common4 & 4) bus.logHPD();
    if (common4 & 2) {
        bus.cancelAddition();
        bool immediate = true;
        if (!(bus.read(0x608) & 0x40) && !bus.immediateHPD()) {
            if (bus.timerMode() == 1) bus.signalHPD();
            else bus.delayHPD();
            immediate = false;
        }
        bus.wakeHPD(false, immediate);
    }
    if (common4 & 1) {
        bool immediate = true;
        if (bus.read(0x608) & 0x40) {
            bus.cancelHPD();
            if (!bus.immediateHPD()) {
                bus.delayAddition();
                immediate = false;
            }
        }
        bus.wakeHPD(true, immediate);
    }
}
}
