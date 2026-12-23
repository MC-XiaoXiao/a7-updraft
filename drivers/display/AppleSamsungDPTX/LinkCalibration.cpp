/* Reconstructed from AppleSamsungDPTX-332.200.4, Apple Inc.
 * 16H88 __text offsets d98c..ddf4; calibration format is not changed.
 */
#include "LinkCalibration.h"

OSDefineMetaClassAndStructors(AppleSamsungDPTXLinkCalibration, OSObject)

AppleSamsungDPTXLinkCalibration *AppleSamsungDPTXLinkCalibration::withData(OSData *data,
                                                                        UInt32 extended)
{
    if (!data) return nullptr;
    auto *calibration = new AppleSamsungDPTXLinkCalibration;
    if (!calibration->init()) {
        calibration->release();
        return nullptr;
    }
    calibration->extended = extended;
    calibration->table = static_cast<const UInt32 *>(data->getBytesNoCopy());
    UInt32 length = data->getLength();
    calibration->count = length / 0x300;
    if (length < 0x300) {
        calibration->release();
        return nullptr;
    }
    calibration->data = data;
    data->retain();
    return calibration;
}

void AppleSamsungDPTXLinkCalibration::free()
{
    if (data) data->release();
    OSObject::free();
}

UInt32 AppleSamsungDPTXLinkCalibration::getCount() { return count; }
IOReturn AppleSamsungDPTXLinkCalibration::setVoltageSwing(UInt32 value)
{
    voltageSwing = value;
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXLinkCalibration::setPreEmphasis(UInt32 value)
{
    preEmphasis = value;
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXLinkCalibration::setLinkRate(UInt32 value)
{
    if (value == 6) rate = 0;
    else if (value == 10) rate = 1;
    else return kIOReturnBadArgument;
    return kIOReturnSuccess;
}
IOReturn AppleSamsungDPTXLinkCalibration::setProfile(UInt32 value)
{
    if (count <= value) return kIOReturnBadArgument;
    profile = value;
    return kIOReturnSuccess;
}

const UInt32 *AppleSamsungDPTXLinkCalibration::entry() const
{
    UInt32 words = extended ? 7 : 6;
    return table + (UInt64(profile) * 32 + UInt64(rate) * 16 +
                    UInt64(voltageSwing) * 4 + UInt64(preEmphasis)) * words;
}
UInt32 AppleSamsungDPTXLinkCalibration::getValue0() { return entry()[0]; }
bool AppleSamsungDPTXLinkCalibration::getFlag0() { return entry()[1] != 0; }
UInt32 AppleSamsungDPTXLinkCalibration::getExtendedValue()
{
    return extended ? entry()[6] : 0;
}
UInt32 AppleSamsungDPTXLinkCalibration::getValue1() { return entry()[2]; }
UInt32 AppleSamsungDPTXLinkCalibration::getValue2() { return entry()[4]; }
bool AppleSamsungDPTXLinkCalibration::getFlag1() { return entry()[3] != 0; }
bool AppleSamsungDPTXLinkCalibration::getFlag2() { return entry()[5] != 0; }
