/* Reference selection for AppleVXE380 445.6.0 software rate control. */
#ifndef A7_VXE_DPB_SOFTWARE_RC_H
#define A7_VXE_DPB_SOFTWARE_RC_H
#include "RestoredTypes.h"

UInt32 VXESoftwareRCPrimarySlot(const void *, UInt32 *width, UInt32 *height);
UInt32 VXESoftwareRCSecondarySlot(const void *);
UInt32 VXESoftwareRCPrimaryReference(const void *);
UInt32 VXESoftwareRCSecondaryReference(const void *);
bool VXESoftwareRCReplaceLongTerm(const void *, UInt32 *index);

#endif
