/* Original A7 disableInterrupts hardware sequence, AppleSamsungDPTX-332.200.4. */
#pragma once
#include <stdint.h>

namespace SamsungDPTX {
template<class Bus> void quiesceControllerS5L8960X(Bus &bus)
{
    bus.writeReg(0x18, 29);
    bus.writeReg(0x18, bus.readReg(0x18, false) | 0xa2);
    bus.writeReg(0x1c, 135);
}
}
