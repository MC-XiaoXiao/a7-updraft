#ifndef A7_GPU_AGXG3_ADDRESS_SPACE_H
#define A7_GPU_AGXG3_ADDRESS_SPACE_H

#include "AGXG3MMU.h"
#include <IOKit/IOBufferMemoryDescriptor.h>

class AGXG3SharedPageTables;

/* Native iOS 13 backing for a G3 hardware page-table tree. The accelerator
 * serializes updates and performs hardware invalidation before submitting work.
 * This owns table storage; mapped resource pages remain owned by the resource.
 */
class AGXG3AddressSpace {
public:
    bool init(IOOptionBits cacheMode, uint8_t pageShift);
    /* Attach once after init, before mapping the shared range. */
    bool attachSharedTables(AGXG3SharedPageTables *shared);
    /* Resource VA ownership precedes physical-page mapping. Overlapping ranges
     * hold their own directory/leaf references. As in native LegacyGart,
     * backing allocation failure panics. Unmap/fence/invalidate before release.
     * Existing implicit mapPage storage and the attached shared range stay
     * owned until free(), independently of these explicit range references.
     */
    bool retainRange(uint64_t virtualAddress, uint64_t bytes);
    void releaseRange(uint64_t virtualAddress, uint64_t bytes);
    void free();
    bool mapPage(uint64_t virtualAddress, uint64_t physicalAddress, uint32_t flags, bool skipUnchanged);
    void unmapPage(uint64_t virtualAddress);
    uint64_t pageEntry(uint64_t virtualAddress) const;
    IOPhysicalAddress catalogPhysicalAddress() const;
    uint8_t pageShift() const;
    bool isDummyPage(uint64_t virtualAddress, IOPhysicalAddress dummy) const;
    uint32_t leafUpdates() const;
    uint32_t generationToken() const;
    bool publish(uint32_t *token);
    /* Device publication runs first; the return value describes this task only. */
    bool publishContextTags(AGXG3AddressSpace *device, const int32_t deviceContextIds[4],
                            const int32_t contextIds[4], uint32_t *contextTokens);

private:
    struct Directory {
        IOBufferMemoryDescriptor *memory;
        IOBufferMemoryDescriptor *tables[512];
        AGXG3SharedPageTables *shared;
        uint32_t references;
        uint32_t table_references[512];
        bool pinned;
        bool table_pinned[512];
    };
    Directory *directoryFor(uint64_t virtualAddress);
    IOBufferMemoryDescriptor *tableFor(Directory *directory, unsigned index);
    IOBufferMemoryDescriptor *allocateTable(unsigned level);
    static void releaseTable(IOBufferMemoryDescriptor *memory);
    uint64_t *leaf(uint64_t virtualAddress) const;

    AGXG3MMUProfile profile;
    IOOptionBits cache_mode;
    IOBufferMemoryDescriptor *catalog;
    Directory *directories[1024];
    AGXG3MMUState mmu_state;
};

#endif
