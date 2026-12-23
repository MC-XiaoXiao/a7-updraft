#ifndef A7_GPU_AGXG3_SHARED_PAGE_TABLES_H
#define A7_GPU_AGXG3_SHARED_PAGE_TABLES_H

#include "AGXG3MMU.h"
#include <IOKit/IOBufferMemoryDescriptor.h>

/* Native shared range: [0x800000000, 0x800400000), two directory entries.
 * Each attached address space has its own catalog/directory and references the
 * same two leaf tables. The accelerator serializes pool and page-table updates
 * and keeps the pool alive until all address spaces have detached.
 */
class AGXG3SharedPageTables {
public:
    void init(IOOptionBits cacheMode, uint8_t pageShift);
    IOBufferMemoryDescriptor *acquire(unsigned directoryEntry);
    void release(unsigned directoryEntry);

private:
    IOOptionBits cache_mode;
    AGXG3MMUProfile profile;
    IOBufferMemoryDescriptor *tables[2];
    uint32_t references[2];
};

#endif
