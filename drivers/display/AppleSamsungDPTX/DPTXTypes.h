/* Native 19H422 AppleDPTXPHY request records, recovered from original callers. */
#pragma once
#include <IOKit/IOTypes.h>

struct DPTXDriveLevel {
    UInt32 voltage;
    UInt32 preEmphasis;
};
struct DPTXDriveSettings {
    DPTXDriveLevel *levels;
    UInt32 count;
};
struct DPTXDriveSettingsUpdate {
    const DPTXDriveLevel *levels;
    UInt32 count;
    UInt8 *maximumVoltage;
    UInt8 *maximumPreEmphasis;
};
static_assert(sizeof(DPTXDriveLevel) == 8, "DPTX per-lane drive request");
static_assert(sizeof(DPTXDriveSettings) == 16, "DPTX drive read request");
static_assert(sizeof(DPTXDriveSettingsUpdate) == 32, "DPTX drive update request");
