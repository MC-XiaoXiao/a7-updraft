/* AppleVXE380 445.6.0 decoded picture buffer helpers, N51 16H88. */
#ifndef A7_VXE_DPB_COMMON_H
#define A7_VXE_DPB_COMMON_H

#include <IOKit/IOTypes.h>

void VXE380DPBCheckList(void *dpb);
bool VXE380DPBValidateReferences(void *dpb, UInt8 *nonReference, UInt8 *markLongTerm,
                                 UInt32 *list0, UInt32 *list1, UInt32 *replaceLongTerm,
                                 const void *frame);
bool VXE380DPBRemoveEntry(void *dpb, void *entry);
bool VXE380DPBInsertBefore(void *dpb, void *entry, void *anchor);

#endif
