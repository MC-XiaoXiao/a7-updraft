#ifndef A7_GPU_STARTUP_PERFORMANCE_H
#define A7_GPU_STARTUP_PERFORMANCE_H
#include "AGXG3Power.h"
#include <IOKit/IORegistryEntry.h>

/* Runtime provider tables, copied during normal service start. The restore
 * tree is not a source of live frequencies. Missing optional SRAM data keeps
 * its zeroed table; the G3_B0 SRAM-default hook is an original no-op.
 */
class AGXG3StartupPerformance {
    AGXG3PerformanceState gpu[16];
    AGXG3PerformanceState sram[16];
    UInt32 count = 0;
public:
    bool init(IORegistryEntry *provider);
    /* Fill the table portion only. Firmware flags and other runtime words
     * belong to their own startup policy and remain unchanged here.
     */
    void bind(AGXG3PerformanceConfig *) const;
};
static_assert(sizeof(AGXG3StartupPerformance) == 260, "runtime GPU/SRAM tables and count");
#endif
