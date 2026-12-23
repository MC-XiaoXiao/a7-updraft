#include "AGXG3HardwareMemory.h"
#include "AGXG3AddressSpace.h"
#include <IOKit/IOLib.h>
#include <mach/vm_param.h>

/* AppleEmbeddedGPUDrivers 133.6, G3_B0 HAL slot 340. Five 24-byte matrices;
 * the two final entries in each platform group are left untouched by stock.
 */
static const AGXG3MappingDescriptor yuv_defaults[5] = {
    {{UINT64_C(0x0000020000000000), UINT64_C(0x0000000000000200), UINT64_C(0x0000000002000000)}},
    {{UINT64_C(0x1e42033100000254), UINT64_C(0x010f0e600f370254), UINT64_C(0x1dd6000004090254)}},
    {{UINT64_C(0x1e10039600000254), UINT64_C(0x009a0eef0f930254), UINT64_C(0x1dbe000004390254)}},
    {{UINT64_C(0x1e9902ce00000200), UINT64_C(0x010f0e920f500200), UINT64_C(0x1e3a0000038b0200)}},
    {{UINT64_C(0x1e74031900000200), UINT64_C(0x00a80f100fa00200), UINT64_C(0x1e25000003b60200)}}
};

static void initializeYUV(void *buffer)
{
    /* HAL slot 341 packs twelve u16 coefficients into six u32 words in each
     * 64-byte row. The allocation has already been zeroed in full.
     */
    static const unsigned order[12] = {0, 4, 8, 1, 5, 9, 2, 6, 10, 3, 7, 11};
    for (unsigned row = 0; row < 5; ++row) {
        uint16_t source[12];
        __builtin_memcpy(source, &yuv_defaults[row], sizeof(source));
        auto *destination = static_cast<uint32_t *>(buffer) + row * 16;
        for (unsigned word = 0; word < 6; ++word)
            destination[word] = source[order[2 * word]] | (uint32_t(source[order[2 * word + 1]]) << 16);
    }
}

/* Sparse reconstruction of clamp_to_zero_border_color_table_noastc from
 * AppleEmbeddedGPUDrivers 133.6, 16H88 G3_B0, 0xfffffff00881df10 (2048 bytes).
 * ABI evidence records its full SHA-256; unlisted words are zero.
 */
static void initializeBorderColor(void *buffer)
{
    static const struct { unsigned index; uint32_t value; } words[] = {
        {272, UINT32_C(0x02040000)}, {276, UINT32_C(0x49921d00)},
        {277, UINT32_C(0x24499224)}, {278, UINT32_C(0x02040000)},
        {280, UINT32_C(0x00f8f8f8)}, {281, UINT32_C(0x0000ffff)},
        {284, UINT32_C(0x92240300)}, {285, UINT32_C(0x49922449)},
        {288, UINT32_C(0x49920d00)}, {289, UINT32_C(0x24499224)},
        {292, UINT32_C(0x92240300)}, {293, UINT32_C(0x49922449)},
        {294, UINT32_C(0x92240300)}, {295, UINT32_C(0x49922449)},
        {296, UINT32_C(0x49920d00)}, {297, UINT32_C(0x24499224)},
        {298, UINT32_C(0x49920d00)}, {299, UINT32_C(0x24499224)}
    };
    for (const auto &word : words)
        static_cast<uint32_t *>(buffer)[word.index] = word.value;
}

bool AGXG3HardwareMemory::init(AGXG3AddressSpace *space, AGXG3VirtualAddressAllocator *allocator,
                               IOOptionBits cacheMode, uint8_t gpuPageShift)
{
    address_space = space;
    virtual_allocator = allocator;
    page_shift = gpuPageShift;
    for (unsigned i = 0; i < 3; ++i) {
        memory[i] = nullptr;
        ranges[i] = {};
        mapped_bytes[i] = 0;
        prepared[i] = false;
    }
    IOByteCount pageBytes = UINT64_C(1) << page_shift;
    const IOByteCount sizes[3] = {page_size, 0x4000, page_size};
    /* AGXAccelerator::start creates YUV CSC before G3_B0 hardware mappings. */
    const unsigned allocationOrder[3] = {YUVColorSpace, BRN44455, BorderColor};
    for (unsigned i : allocationOrder) {
        if (!virtual_allocator->allocate(AGXG3VirtualAddressAllocator::SharedHeap, sizes[i], 0x4000, &ranges[i])) {
            free();
            return false;
        }
        memory[i] = IOBufferMemoryDescriptor::withOptions(cacheMode | kIODirectionInOut,
                                                          sizes[i], pageBytes);
        if (!memory[i]) {
            free();
            return false;
        }
        void *bytes = memory[i]->getBytesNoCopy();
        bzero(bytes, sizes[i]);
        if (i == BorderColor)
            initializeBorderColor(bytes);
        else if (i == YUVColorSpace)
            initializeYUV(bytes);
        if (memory[i]->prepare(kIODirectionInOut) != kIOReturnSuccess) {
            free();
            return false;
        }
        prepared[i] = true;
        IOByteCount offset = 0;
        while (offset < sizes[i]) {
            IOByteCount segmentBytes;
            IOPhysicalAddress physical = memory[i]->getPhysicalSegment(offset, &segmentBytes);
            for (IOByteCount page = 0; page < (segmentBytes >> page_shift); ++page) {
                if (!address_space->mapPage(ranges[i].address + offset + page * pageBytes,
                                            physical + page * pageBytes, 0, false)) {
                    free();
                    return false;
                }
                mapped_bytes[i] = offset + (page + 1) * pageBytes;
            }
            offset += segmentBytes;
        }
    }
    return true;
}

void AGXG3HardwareMemory::free()
{
    for (unsigned i = 0; i < 3; ++i) {
        for (IOByteCount offset = 0; offset < mapped_bytes[i]; offset += UINT64_C(1) << page_shift)
            address_space->unmapPage(ranges[i].address + offset);
        mapped_bytes[i] = 0;
        if (prepared[i]) {
            memory[i]->complete(kIODirectionNone);
            prepared[i] = false;
        }
        if (memory[i]) {
            memory[i]->release();
            memory[i] = nullptr;
        }
        if (ranges[i].reserved_bytes) {
            virtual_allocator->deallocate(&ranges[i]);
            ranges[i] = {};
        }
    }
}

uint64_t AGXG3HardwareMemory::gpuAddress(unsigned region) const { return ranges[region].address; }
void *AGXG3HardwareMemory::cpuAddress(unsigned region) const { return memory[region]->getBytesNoCopy(); }

void AGXG3HardwareMemory::bindPlatform(AGXG3PlatformConfig *platform) const
{
    platform->hardware_gpu_address = gpuAddress(BRN44455);
    platform->meta_mapping392 = gpuAddress(BorderColor);
    platform->meta_mapping48 = gpuAddress(YUVColorSpace);
    __builtin_memcpy(platform->mappings[0], yuv_defaults, sizeof(yuv_defaults));
    bzero(platform->mappings[1], sizeof(yuv_defaults));
}
