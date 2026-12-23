#include "AGXG3VirtualAddressAllocator.h"

const AGXG3VirtualAddressRegion *AGXG3VirtualAddressAllocator::regions()
{
    static const AGXG3VirtualAddressRegion table[10] = {
        {UINT64_C(0x100000000), UINT64_C(0x100000000), 0},
        {UINT64_C(0x300000000), UINT64_C(0x100000000), 0},
        {UINT64_C(0x500000000), UINT64_C(0x100000000), 0},
        {UINT64_C(0x600000000), UINT64_C(0x100000000), 0},
        {UINT64_C(0x800000000), UINT64_C(0x400000), 0},
        {UINT64_C(0xe1c0000000), UINT64_C(0x200000), 0x10},
        {UINT64_C(0xe1c0200000), UINT64_C(0x3000000), 0x14},
        {UINT64_C(0xe1c3200000), UINT64_C(0x1000000), 0x14},
        {UINT64_C(0xe1c4200000), UINT64_C(0x400000), 0x18},
        {UINT64_C(0xe1c4600000), UINT64_C(0x400000), 0}
    };
    return table;
}

bool AGXG3VirtualAddressAllocator::init(uint8_t gpuPageShift)
{
    page_shift = gpuPageShift;
    for (unsigned i = 0; i < 10; ++i)
        allocator[i] = nullptr;
    for (unsigned i = 0; i < 10; ++i) {
        allocator[i] = IORangeAllocator::withRange(0, 1);
        if (!allocator[i]) {
            free();
            return false;
        }
        allocator[i]->deallocate(regions()[i].base >> page_shift, regions()[i].bytes >> page_shift);
    }
    return true;
}

bool AGXG3VirtualAddressAllocator::allocate(unsigned context, uint64_t bytes, AGXG3MapAlignment alignmentBytes,
                                          AGXG3VirtualRange *range)
{
    IORangeScalar pages = bytes >> page_shift;
    IORangeScalar alignment = (uint64_t)alignmentBytes >> page_shift;
    /* Both G3 and the iOS 13 allocator reserve a trailing page, rounding the
     * reservation to the requested page alignment when one is supplied.
     */
    IORangeScalar reserved = alignment ? (pages + alignment) & -alignment : pages + 1;
    IORangeScalar start;
    if (!allocator[context]->allocate(reserved, &start, alignment))
        return false;
    *range = {start << page_shift, bytes, reserved << page_shift, context};
    return true;
}

void AGXG3VirtualAddressAllocator::deallocate(const AGXG3VirtualRange *range)
{
    allocator[range->context]->deallocate(range->address >> page_shift, range->reserved_bytes >> page_shift);
}

void AGXG3VirtualAddressAllocator::free()
{
    for (unsigned i = 0; i < 10; ++i) {
        if (allocator[i]) {
            allocator[i]->release();
            allocator[i] = nullptr;
        }
    }
}
