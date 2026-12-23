#include "AGXG3AddressSpace.h"
#include "AGXG3SharedPageTables.h"
#include <IOKit/IOLib.h>

IOBufferMemoryDescriptor *AGXG3AddressSpace::allocateTable(unsigned level)
{
    const AGXG3MMULevel *geometry = &profile.level[level];
    IOByteCount bytes = geometry->entry_bytes * geometry->entry_count;
    IOBufferMemoryDescriptor *memory = IOBufferMemoryDescriptor::withOptions(
        cache_mode | kIODirectionInOut, bytes, geometry->alignment);
    if (!memory)
        return nullptr;
    if (memory->prepare(kIODirectionInOut) != kIOReturnSuccess) {
        memory->release();
        return nullptr;
    }
    bzero(memory->getBytesNoCopy(), bytes);
    return memory;
}

void AGXG3AddressSpace::releaseTable(IOBufferMemoryDescriptor *memory)
{
    memory->complete(kIODirectionNone);
    memory->release();
}

bool AGXG3AddressSpace::init(IOOptionBits cacheMode, uint8_t pageShift)
{
    agxg3_mmu_profile(&profile, pageShift);
    cache_mode = cacheMode;
    mmu_state = {};
    bzero(directories, sizeof(directories));
    catalog = allocateTable(0);
    return catalog != nullptr;
}

AGXG3AddressSpace::Directory *AGXG3AddressSpace::directoryFor(uint64_t virtualAddress)
{
    unsigned pc = agxg3_mmu_index(&profile.level[0], virtualAddress);
    Directory *directory = directories[pc];
    if (!directory) {
        directory = static_cast<Directory *>(IOMalloc(sizeof(Directory)));
        if (!directory)
            return nullptr;
        bzero(directory, sizeof(Directory));
        directory->memory = allocateTable(1);
        if (!directory->memory) {
            IOFree(directory, sizeof(Directory));
            return nullptr;
        }
        directories[pc] = directory;
        auto *entries = static_cast<uint32_t *>(catalog->getBytesNoCopy());
        entries[pc] = (uint32_t)agxg3_mmu_entry(&profile.level[0],
                                               directory->memory->getPhysicalAddress(), 1);
        ++mmu_state.updates[0];
    }
    return directory;
}

bool AGXG3AddressSpace::attachSharedTables(AGXG3SharedPageTables *shared)
{
    Directory *directory = directoryFor(UINT64_C(0x800000000));
    if (!directory)
        return false;
    directory->shared = shared;
    directory->pinned = true;
    for (unsigned pd = 0; pd < 2; ++pd) {
        IOBufferMemoryDescriptor *table = shared->acquire(pd);
        if (!table)
            return false;
        directory->tables[pd] = table;
        directory->table_pinned[pd] = true;
        auto *entries = static_cast<uint64_t *>(directory->memory->getBytesNoCopy());
        entries[pd] = agxg3_mmu_entry(&profile.level[1], table->getPhysicalAddress(),
                                     (profile.page_shift - 12) | UINT64_C(1));
        ++mmu_state.updates[1];
    }
    return true;
}

IOBufferMemoryDescriptor *AGXG3AddressSpace::tableFor(Directory *directory, unsigned pd)
{
    IOBufferMemoryDescriptor *table = directory->tables[pd];
    if (!table) {
        table = allocateTable(2);
        if (!table)
            return nullptr;
        directory->tables[pd] = table;
        auto *entries = static_cast<uint64_t *>(directory->memory->getBytesNoCopy());
        entries[pd] = agxg3_mmu_entry(&profile.level[1], table->getPhysicalAddress(),
                                     (profile.page_shift - 12) | UINT64_C(1));
        ++mmu_state.updates[1];
    }
    return table;
}

bool AGXG3AddressSpace::mapPage(uint64_t virtualAddress, uint64_t physicalAddress,
                              uint32_t flags, bool skipUnchanged)
{
    unsigned pd = agxg3_mmu_index(&profile.level[1], virtualAddress);
    unsigned pt = agxg3_mmu_index(&profile.level[2], virtualAddress);
    Directory *directory = directoryFor(virtualAddress);
    if (!directory)
        return false;
    bool implicit = directory->tables[pd] == nullptr;
    IOBufferMemoryDescriptor *table = tableFor(directory, pd);
    if (!table)
        return false;
    if (implicit) {
        directory->pinned = true;
        directory->table_pinned[pd] = true;
    }
    auto *entries = static_cast<uint64_t *>(table->getBytesNoCopy());
    uint64_t value = agxg3_mmu_entry(&profile.level[2], physicalAddress, agxg3_mmu_flags(flags));
    if (!skipUnchanged || entries[pt] != value) {
        entries[pt] = value;
        ++mmu_state.updates[2];
    }
    return true;
}

uint64_t *AGXG3AddressSpace::leaf(uint64_t virtualAddress) const
{
    unsigned pc = agxg3_mmu_index(&profile.level[0], virtualAddress);
    unsigned pd = agxg3_mmu_index(&profile.level[1], virtualAddress);
    unsigned pt = agxg3_mmu_index(&profile.level[2], virtualAddress);
    auto *entries = static_cast<uint64_t *>(directories[pc]->tables[pd]->getBytesNoCopy());
    return entries + pt;
}

void AGXG3AddressSpace::unmapPage(uint64_t virtualAddress)
{
    *leaf(virtualAddress) = 0;
    ++mmu_state.updates[2];
}

uint64_t AGXG3AddressSpace::pageEntry(uint64_t virtualAddress) const
{
    return *leaf(virtualAddress);
}

IOPhysicalAddress AGXG3AddressSpace::catalogPhysicalAddress() const
{
    return catalog->getPhysicalAddress();
}

uint8_t AGXG3AddressSpace::pageShift() const { return profile.page_shift; }

bool AGXG3AddressSpace::isDummyPage(uint64_t virtualAddress, IOPhysicalAddress dummy) const
{
    return ((pageEntry(virtualAddress) ^ dummy) & profile.level[2].physical_mask) == 0;
}

uint32_t AGXG3AddressSpace::leafUpdates() const
{
    return mmu_state.updates[2];
}

uint32_t AGXG3AddressSpace::generationToken() const
{
    return agxg3_mmu_generation(&mmu_state);
}

bool AGXG3AddressSpace::publish(uint32_t *token)
{
    return agxg3_mmu_publish(&mmu_state, token);
}

bool AGXG3AddressSpace::publishContextTags(AGXG3AddressSpace *device, const int32_t deviceContextIds[4],
                                         const int32_t contextIds[4], uint32_t *contextTokens)
{
    return agxg3_mmu_publish_task_contexts(&device->mmu_state, deviceContextIds,
                                          &mmu_state, contextIds, contextTokens);
}

void AGXG3AddressSpace::free()
{
    for (Directory *directory : directories) {
        if (!directory)
            continue;
        for (unsigned pd = 0; pd < 512; ++pd) {
            IOBufferMemoryDescriptor *table = directory->tables[pd];
            if (table) {
                if (directory->shared && pd < 2)
                    directory->shared->release(pd);
                else
                    releaseTable(table);
            }
        }
        releaseTable(directory->memory);
        IOFree(directory, sizeof(Directory));
    }
    if (catalog)
        releaseTable(catalog);
}
