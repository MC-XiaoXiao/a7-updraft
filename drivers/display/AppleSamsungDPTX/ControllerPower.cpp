/* A7 hardware quiesce inside the retained native IOAV PM state machine. */
#include "AppleSamsungDPTX.h"
#include "Power.h"

void AppleSamsungDPTXControllerS5L8960X::quiesceHardware()
{
    // Native [336] also ends the stream and updates the IOAV stream state.
    disableVideoStream();
    struct Bus {
        AppleANXDPTXController *owner;
        UInt32 readReg(UInt32 offset, bool) { return dptx_controller_read_register(owner, offset); }
        void writeReg(UInt32 offset, UInt32 value) { dptx_controller_write_register(owner, offset, value); }
    } bus{this};
    SamsungDPTX::quiesceControllerS5L8960X(bus);
}
