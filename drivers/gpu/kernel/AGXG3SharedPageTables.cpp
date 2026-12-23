#include "AGXG3SharedPageTables.h"
#include <IOKit/IOLib.h>

void AGXG3SharedPageTables::init(IOOptionBits cacheMode, uint8_t pageShift)
{
    cache_mode = cacheMode;
    agxg3_mmu_profile(&profile, pageShift);
    bzero(tables, sizeof(tables));
    bzero(references, sizeof(references));
}

IOBufferMemoryDescriptor *AGXG3SharedPageTables::acquire(unsigned directoryEntry)
{
    IOBufferMemoryDescriptor *memory = tables[directoryEntry];
    if (!memory) {
        const AGXG3MMULevel *level = &profile.level[2];
        IOByteCount bytes = level->entry_bytes * level->entry_count;
        memory = IOBufferMemoryDescriptor::withOptions(cache_mode | kIODirectionInOut,
                                                      bytes, level->alignment);
        if (!memory)
            return nullptr;
        bzero(memory->getBytesNoCopy(), bytes);
        if (memory->prepare(kIODirectionInOut) != kIOReturnSuccess) {
            memory->release();
            return nullptr;
        }
        tables[directoryEntry] = memory;
    }
    ++references[directoryEntry];
    return memory;
}

void AGXG3SharedPageTables::release(unsigned directoryEntry)
{
    if (--references[directoryEntry] == 0) {
        IOBufferMemoryDescriptor *memory = tables[directoryEntry];
        memory->complete(kIODirectionNone);
        memory->release();
        tables[directoryEntry] = nullptr;
    }
}
