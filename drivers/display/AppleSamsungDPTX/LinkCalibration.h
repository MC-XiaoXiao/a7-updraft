/* Reconstructed from AppleSamsungDPTX-332.200.4, Apple Inc. */
#pragma once
#include <libkern/c++/OSObject.h>
#include <libkern/c++/OSData.h>
#include <IOKit/IOReturn.h>
#include <IOKit/IOTypes.h>

class AppleSamsungDPTXLinkCalibration : public OSObject {
    OSDeclareDefaultStructors(AppleSamsungDPTXLinkCalibration)
    OSData *data;
    UInt32 extended;
    const UInt32 *table;
    UInt32 count;
    UInt32 profile;
    UInt32 voltageSwing;
    UInt32 preEmphasis;
    UInt32 rate;

    const UInt32 *entry() const;
public:
    static AppleSamsungDPTXLinkCalibration *withData(OSData *, UInt32);
    void free() override;
    virtual UInt32 getCount();
    virtual IOReturn setVoltageSwing(UInt32);
    virtual IOReturn setPreEmphasis(UInt32);
    virtual IOReturn setLinkRate(UInt32);
    virtual IOReturn setProfile(UInt32);
    virtual UInt32 getValue0();
    virtual bool getFlag0();
    virtual UInt32 getExtendedValue();
    virtual UInt32 getValue1();
    virtual UInt32 getValue2();
    virtual bool getFlag1();
    virtual bool getFlag2();
};
static_assert(sizeof(AppleSamsungDPTXLinkCalibration) == 64, "Samsung calibration instance");
