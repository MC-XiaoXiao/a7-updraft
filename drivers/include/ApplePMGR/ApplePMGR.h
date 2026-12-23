/* Native ApplePMGR declaration, sized and ordered by the shared ABI extractor.
 * Unreconstructed private methods are declarations linked to stock bodies.
 * No generic PMGR implementation is provided by this project.
 */
#pragma once
#include "NativePMGR.h"

extern "C" {
#if NATIVE_PMGR_INDEXED_IO
void n51_pmgr_map_registers(ApplePMGR *, UInt32, UInt32, UInt32 = 0, UInt32 = 0);
UInt32 n51_pmgr_read32(ApplePMGR *, UInt32, UInt32 = 0);
UInt32 n51_pmgr_read_mapped32(ApplePMGR *, UInt32, UInt32, UInt32 = 0);
void n51_pmgr_write32(ApplePMGR *, UInt32, UInt32, UInt32 = 0);
UInt64 n51_pmgr_read64(ApplePMGR *, UInt32, UInt32, UInt32 = 0);
void n51_pmgr_write64(ApplePMGR *, UInt32, UInt32, UInt64, UInt32 = 0);
#else
void n51_pmgr_map_registers(ApplePMGR *, UInt32, UInt32);
UInt32 n51_pmgr_read32(ApplePMGR *, UInt32);
UInt32 n51_pmgr_read_mapped32(ApplePMGR *, UInt32, UInt32);
void n51_pmgr_write32(ApplePMGR *, UInt32, UInt32);
UInt64 n51_pmgr_read64(ApplePMGR *, UInt32, UInt32);
void n51_pmgr_write64(ApplePMGR *, UInt32, UInt32, UInt64);
#endif
void n51_pmgr_map_offsets(ApplePMGR *, UInt32, UInt32, UInt32);
UInt32 n51_pmgr_feature(ApplePMGR *, UInt32);
UInt64 n51_pmgr_clock(IOService *, UInt32);
}
