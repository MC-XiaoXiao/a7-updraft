/* Reconstructed from Apple Inc., IOMobileFramebuffer-166.6.1, N51/16H88.
 * Typed H4 page-table ownership. No legacy IOSurface/object/vtable offsets.
 * The caller serializes preparation, submission and swap completion.
 */
#pragma once
#include "Registers.h"

namespace N51H4 {
constexpr size_t MmuTableCount = 448, MmuListCount = 41, MmuEntries = 1024;
constexpr uint64_t MmuPageBytes = 4096, MmuTableBytes = MmuPageBytes * MmuEntries;

struct SurfaceMemory {
    uintptr_t descriptor = 0;
    uint64_t length = 0, offset = 0, size = 0, generation = 0;
};

struct PageTable {
    uint32_t *entries = nullptr;
    uint64_t physical = 0;
    bool used = false;
};

struct PageList {
    bool active = false, valid = false;
    // J85m 16H88 82a3568 / 82a3828 / 82a3c20: cache the descriptor
    // identity and preparation ID. Never dereference a cached identity.
    SurfaceMemory memory;
    uint32_t layer = 0, plane = 0, age = 0;
    PageTable *tables[64] = {};
};

struct Mmu {
    explicit Mmu(PageTable (&storage)[MmuTableCount]) : pages(storage) {}
    Mmu(const Mmu &) = delete;
    Mmu &operator=(const Mmu &) = delete;
    PageTable *const pages;
    PageList lists[MmuListCount];
    PageList *pending[3][3] = {}, *current[3][3] = {};
    // Driver-owned scratch avoids placing a 4 KiB staging page on the kernel
    // stack. Failed translations leave the DMA table unchanged.
    uint32_t scratch[MmuEntries];

    static bool validMemory(const SurfaceMemory &m) {
        return m.descriptor && m.offset < (UINT64_C(1) << 32)
            && m.offset <= m.length && m.size <= m.length - m.offset;
    }

    PageList *find(const SurfaceMemory &memory, uint32_t layer, uint32_t plane) {
        for (auto &list : lists) {
            const auto &m = list.memory;
            if (list.valid && list.layer == layer && list.plane == plane
                && m.descriptor == memory.descriptor && m.length == memory.length
                && m.offset == memory.offset && m.size == memory.size
                && m.generation == memory.generation) return &list;
        }
        return nullptr;
    }

    // The cache owns only the H4 page tables. An inactive entry can outlive
    // the IOSurface whose pages it described.
    template<class Bus> void clear(PageList &list, Bus &bus) {
        for (auto &page : list.tables) {
            if (!page) continue;
            for (size_t i=0; i<MmuEntries; ++i) page->entries[i] = 0;
            bus.sync(*page);
            page->used = false;
            page = nullptr;
        }
        list.active = false;
        list.valid = false;
        list.memory = {};
        list.age = 0;
    }

    template<class Bus> PageList *freeList(Bus &bus, bool reclaimOnly) {
        PageList *unused = nullptr, *oldest = nullptr;
        for (auto &list : lists) {
            if (!unused && !reclaimOnly && !list.valid && !list.active) unused = &list;
            if (!unused && !list.active && (!reclaimOnly || list.valid)) {
                if (!oldest) oldest = &list;
                // Preserve the native comparison order: earlier entries have
                // already aged once when a later candidate is compared.
                if (oldest->age < list.age) oldest = &list;
            }
            ++list.age;
        }
        PageList *result = unused ? unused : oldest;
        if (result) clear(*result,bus);
        return result;
    }

    template<class Bus> PageTable *freePage(Bus &bus) {
        // Each reclamation invalidates one inactive list. Bound the retry even
        // if it held no tables; exhaustion must not become the native spin.
        for (size_t attempt=0; attempt<=MmuListCount; ++attempt) {
            for (size_t i=0; i<MmuTableCount; ++i)
                if (!pages[i].used && pages[i].entries) return &pages[i];
            if (attempt == MmuListCount || !freeList(bus,true)) break;
        }
        return nullptr;
    }

    // Original populateMMUTable returns false for a completely filled table,
    // even when the surface ends at exactly 4 MiB. More is separate from an
    // error here; callers never treat a translation failure as another chunk.
    template<class Bus> int32_t populate(PageTable &table, const SurfaceMemory &memory,
                                        uint32_t skip, Bus &bus, bool &more, size_t &filled) {
        more = false; filled = 0;
        if (!table.entries || table.used || !validMemory(memory)) return BadArgument;
        const uint64_t extent = (memory.offset & 4095) + memory.size;
        const uint64_t remaining = skip < extent ? extent - skip : 0;
        size_t count = size_t((remaining + 4095) / 4096);
        if (count > MmuEntries) count = MmuEntries;
        for (size_t i=0; i<count; ++i) {
            const uint64_t offset = memory.offset + skip + i * MmuPageBytes;
            uint64_t physical = 0;
            if (offset >= memory.length || !bus.translate(memory.descriptor,offset,physical)
                || physical >= (UINT64_C(1) << 36)
                || (physical & 4095)!=(offset & 4095)) return BadArgument;
            scratch[i] = uint32_t((physical >> 12) << 8) | (table.entries[i] & 255U) | 1U;
        }
        for (size_t i=0; i<count; ++i) table.entries[i] = scratch[i];
        if (count) {
            bus.sync(table);
            table.used = true;
        }
        more = count == MmuEntries;
        filled = count;
        return Success;
    }

    template<class Bus> int32_t prepare(const SurfaceMemory &memory, uint32_t layer,
                                       uint32_t plane, Registers &registers, Bus &bus,bool replay=false) {
        if (layer > 2 || plane > 2 || (layer < 2 && plane) || !validMemory(memory)) return BadArgument;
        const size_t maximum = layer < 2 ? 64 : size_t(32) >> plane;
        const uint64_t extent = (memory.offset & 4095) + memory.size;
        if (extent > maximum * MmuTableBytes) return BadArgument;
        const size_t count = size_t((extent + MmuTableBytes - 1) / MmuTableBytes);
        if (!registers.reserve(count)) return NoSpace;
        PageList *list = find(memory,layer,plane);
        // Original 81e38a0/81e3c98 look up the cached list again when a missed
        // packet is reprogrammed. Restage that same pending mapping; it is
        // still active and must not be replaced.
        if (replay) {
            if (!list || pending[layer][plane]!=list) return NotReady;
        } else if (pending[layer][plane]) return NotReady;
        if (!list) {
            list = freeList(bus,false);
            if (!list) return NoSpace;
            list->memory = memory;
            list->layer = layer; list->plane = plane;
            list->valid = true; list->active = true;
            for (size_t i=0; i<count; ++i) {
                PageTable *page = freePage(bus);
                if (!page || (page->physical & 4095) || page->physical >= (UINT64_C(1) << 36)) {
                    clear(*list,bus); return NoSpace;
                }
                bool more; size_t filled;
                int32_t result = populate(*page,memory,uint32_t(i*MmuTableBytes),bus,more,filled);
                if (result) { clear(*list,bus); return result; }
                list->tables[i] = page;
            }
        }
        list->active = true;
        pending[layer][plane] = list;
        const uint32_t base = layer < 2 ? 0x4098 + layer*0x1000 : 0x3d70 + (plane ? (plane == 1 ? 128 : 192) : 0);
        for (size_t i=0; i<count; ++i)
            registers.stage(base+uint32_t(i)*4,uint32_t(list->tables[i]->physical >> 4));
        return Success;
    }

    void complete(uint32_t changed, const bool (&present)[3]) {
        for (unsigned layer=0; layer<3; ++layer) {
            if (!(changed & (1U<<layer))) continue;
            for (unsigned plane=0; plane<3; ++plane) {
                PageList *&old = current[layer][plane], *&next = pending[layer][plane];
                if (old && (old != next || !present[layer])) old->active = false;
                old = next; next = nullptr;
            }
        }
    }

    void abort(uint32_t changed) {
        for (unsigned layer=0; layer<3; ++layer) {
            if (!(changed & (1U<<layer))) continue;
            for (unsigned plane=0; plane<3; ++plane) {
                PageList *&next = pending[layer][plane];
                if (next && next != current[layer][plane]) next->active = false;
                next = nullptr;
            }
        }
    }
};
}
