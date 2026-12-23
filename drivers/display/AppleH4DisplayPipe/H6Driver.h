/* Reconstructed A7 timing block. Common IOKit state uses the iOS 13 base. */
#pragma once
#include "H6.h"
#include "NativeADBE0Base.h"

class N51ADBE0H6Driver final : public N51NativeADBE0 {
    OSDeclareDefaultStructors(N51ADBE0H6Driver)
    N51H6::SavedState saved;
    struct Bus;
protected:
    void saveRegisters() override;
    void restoreRegisters() override;
    UInt32 hardwareEntry27() override { return 0; } // Original H6 zero entry.
    void setOutputMode(UInt32) override;
    void hardwareEntry29() override {} // Original H6 no-op entry.
    void setChannels(UInt32,UInt32,UInt32) override;
    UInt32 hardwareEntry33() override { return 0; }
    void enableInterrupt() override;
    void setControl23(bool) override;
    void setControl19(bool) override;
    void setControl18(bool) override;
    void hardwareEntry38() override {}
    IOReturn setFrameTiming(UInt32,UInt32,UInt32,bool,UInt32 *) override { return kIOReturnUnsupported; }
    bool timingsEnabled() override;
    UInt32 hardwareEntry41() override { return 0; }
    UInt32 hardwareEntry42() override { return 0; }
    bool hardwareCondition43() override;
    IOReturn hardwareEntry44() override { return kIOReturnUnsupported; }
    IOReturn setBlockState(UInt32,bool,bool *) override;
    void setCRCEnabled(bool) override;
    UInt32 readCRC() override;
    UInt32 acknowledgeInterrupt() override;
    void readBlockStates() override;
    void setControl31(bool) override;
};
static_assert(sizeof(N51ADBE0H6Driver)==144,"source H6 driver private state");
