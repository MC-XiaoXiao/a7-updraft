#include "AGXG3AddressSpace.h"
#include <IOKit/IOLib.h>

bool AGXG3AddressSpace::retainRange(uint64_t virtualAddress, uint64_t bytes)
{
    uint64_t end = virtualAddress + bytes - 1;
    unsigned first = agxg3_mmu_index(&profile.level[0], virtualAddress);
    unsigned last = agxg3_mmu_index(&profile.level[0], end);
    for (unsigned pc = first; pc <= last; ++pc) {
        Directory *directory = directoryFor((uint64_t)pc << profile.level[0].virtual_address_shift);
        if (!directory)
            panic("Unable to create page directory or page table descriptor");
        ++directory->references;
        unsigned begin = pc == first ? agxg3_mmu_index(&profile.level[1], virtualAddress) : 0;
        unsigned finish = pc == last ? agxg3_mmu_index(&profile.level[1], end)
                                     : profile.level[1].entry_count - 1;
        for (unsigned pd = begin; pd <= finish; ++pd) {
            if (!tableFor(directory, pd))
                panic("Unable to create page directory or page table descriptor");
            ++directory->table_references[pd];
        }
    }
    return true;
}

void AGXG3AddressSpace::releaseRange(uint64_t virtualAddress, uint64_t bytes)
{
    uint64_t end = virtualAddress + bytes - 1;
    unsigned first = agxg3_mmu_index(&profile.level[0], virtualAddress);
    unsigned last = agxg3_mmu_index(&profile.level[0], end);
    for (unsigned pc = first; pc <= last; ++pc) {
        Directory *directory = directories[pc];
        unsigned begin = pc == first ? agxg3_mmu_index(&profile.level[1], virtualAddress) : 0;
        unsigned finish = pc == last ? agxg3_mmu_index(&profile.level[1], end)
                                     : profile.level[1].entry_count - 1;
        for (unsigned pd = begin; pd <= finish; ++pd) {
            if (--directory->table_references[pd] == 0 && !directory->table_pinned[pd]) {
                releaseTable(directory->tables[pd]);
                directory->tables[pd] = nullptr;
                static_cast<uint64_t *>(directory->memory->getBytesNoCopy())[pd] = 0;
                ++mmu_state.updates[1];
            }
        }
        if (--directory->references == 0 && !directory->pinned) {
            releaseTable(directory->memory);
            static_cast<uint32_t *>(catalog->getBytesNoCopy())[pc] = 0;
            IOFree(directory, sizeof(Directory));
            directories[pc] = nullptr;
            ++mmu_state.updates[0];
        }
    }
}
