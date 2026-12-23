/* 16H88: 0xfffffff00876232c / 0xfffffff008762564.
 * 17H35: equivalent planning and record loop in 0xfffffff006893d74.
 * Keep the native image format; replace private C++ field offsets and memory
 * descriptor calls with caller-owned storage.
 */
#include "AGXG3FirmwareImage.h"

uint32_t agxg3_firmware_meta_address(uint64_t gpu_address, uint32_t mode, uint8_t force_address_bit31)
{
    uint32_t address = (uint32_t)gpu_address + UINT32_C(0x40000000);
    if (gpu_address >= UINT64_C(0xe1c3200000)) {
        if (gpu_address >= UINT64_C(0xe1c4200000) && !(mode & 1))
            return address | UINT32_C(0xc0000000);
    } else if (mode == 0) {
        return address | UINT32_C(0xc0000000);
    }
    return address | (force_address_bit31 ? UINT32_C(0xc0000000) : UINT32_C(0x40000000));
}

/* 17H35 AGXMetaFirmware slot 144; 16H88 slot 114. */
void agxg3_firmware_bind_region(AGXG3FirmwareImage *image, uint64_t gpu_address,
                               uint32_t region, uint32_t mmu_context)
{
    if (region != 2) {
        uint32_t reg = UINT32_C(0x4850000) + 16 * region;
        uint32_t *words = (uint32_t *)image->script_next;
        uint32_t size = image->layout.regions[region].size;
        words[0] = reg;
        words[1] = image->layout.regions[region].start | UINT32_C(0xf02);
        words[2] = reg | 4;
        words[3] = size > 4096 ? size - 1 : 4095;
        words[4] = reg | 8;
        words[5] = (uint32_t)gpu_address;
        words[6] = reg | 12;
        words[7] = ((mmu_context & 15) << 8) | (uint32_t)(gpu_address >> 32);
        image->script_next += 4;
    }
}

/* Common end of the original load routines, after record processing. */
void agxg3_firmware_finish(AGXG3FirmwareImage *image, uint64_t gpu_base,
                          const uint64_t parameter_gpu_addresses[2], uint8_t force_address_bit31,
                          AGXG3FirmwareBootInfo *boot)
{
    *image->script_next++ = 0;
    uint32_t *trailer = (uint32_t *)(image->memory + image->layout.trailer_offset);
    trailer[0] = agxg3_firmware_meta_address(parameter_gpu_addresses[0], 0, force_address_bit31);
    trailer[1] = agxg3_firmware_meta_address(parameter_gpu_addresses[1], 0, force_address_bit31);
    boot->loader_gpu_address = gpu_base + image->layout.loader_offset;
    boot->loader_meta_address = agxg3_firmware_meta_address(boot->loader_gpu_address, 1, force_address_bit31);
    boot->loader_size = image->layout.loader_size;
    *(uint32_t *)image->script_next = agxg3_firmware_meta_address(
        gpu_base + image->layout.trailer_offset, 0, force_address_bit31);
}

static uint16_t u16(const uint8_t *p)
{
    return (uint16_t)p[0] | (uint16_t)p[1] << 8;
}

static uint32_t u32(const uint8_t *p)
{
    return (uint32_t)u16(p) | (uint32_t)u16(p + 2) << 16;
}

static uint64_t u64(const uint8_t *p)
{
    return (uint64_t)u32(p) | (uint64_t)u32(p + 4) << 32;
}

static int loader_address(uint32_t address)
{
    return ((address + UINT32_C(0x7fffff80)) >> 7) < 0x17f;
}

void agxg3_firmware_plan(const void *payload, AGXG3FirmwareLayout *layout, uint8_t cpu_page_shift)
{
    const uint8_t *blob = payload;
    *layout = (AGXG3FirmwareLayout){0};
    for (unsigned i = 0; i < 4; ++i)
        layout->regions[i].start = UINT32_MAX;
    layout->loader_start = UINT32_MAX;
    uint32_t offset = u32(blob + 8);
    do {
        const uint8_t *record = blob + offset;
        uint32_t tag = u16(record) & 0x1f;
        if (tag == 0 || tag == 4) {
            uint32_t size = tag == 0 ? (uint32_t)u16(blob + u32(record + 12) + 2) - 6 : u32(record + 12);
            uint32_t address = u32(record + 8);
            if (size && address >> 27) {
                if ((address & UINT32_C(0x80000000)) && address < UINT32_C(0x87ffffff)) {
                    if (loader_address(address) && tag == 0) {
                        if (address < layout->loader_start)
                            layout->loader_start = address;
                        if (address + size > layout->loader_end)
                            layout->loader_end = address + size;
                    }
                } else {
                    AGXG3FirmwareRegion *region = &layout->regions[(address >> 29) & 3];
                    address &= UINT32_C(0x7fffffff);
                    if (address < region->start)
                        region->start = address;
                    if (address + size > region->end)
                        region->end = address + size;
                }
            }
        }
        offset = u32(record + 4);
    } while (offset != UINT32_MAX);
    if (layout->loader_start != UINT32_MAX)
        layout->loader_size = layout->loader_end - layout->loader_start;
    /* Native 16H88 0x8762490..0x8762514 rounds every region to the CPU
     * page size, independently of the G3 GPU's fixed 4 KiB page size.
     * In particular, region 2 holds the boot stub and script at +512.
     */
    uint32_t page_mask = (UINT32_C(1) << cpu_page_shift) - 1;
    for (unsigned i = 0; i < 4; ++i)
        layout->regions[i].size = (layout->regions[i].end - layout->regions[i].start
                                  + page_mask) & ~page_mask;
    /* Native order in shared storage is region 2, 0, 1, 3, then loader. */
    layout->regions[2].offset = 0;
    layout->regions[0].offset = layout->regions[2].size;
    layout->regions[1].offset = layout->regions[0].size + layout->regions[2].size;
    layout->regions[3].offset = layout->regions[1].size + layout->regions[1].offset;
    layout->trailer_size = 8;
    layout->trailer_offset = layout->regions[2].size - 8;
    layout->loader_offset = layout->regions[3].size + layout->regions[3].offset;
    layout->total_size = (uint64_t)layout->regions[0].size + layout->regions[1].size
                       + layout->regions[2].size + layout->regions[3].size + layout->loader_size;
}

static uint32_t image_offset(const AGXG3FirmwareLayout *layout, uint32_t address)
{
    if (loader_address(address))
        return address - UINT32_C(0x80000080) + layout->loader_offset;
    const AGXG3FirmwareRegion *region = &layout->regions[(address >> 29) & 3];
    return (address & UINT32_C(0x7fffffff)) - region->start + region->offset;
}

int agxg3_firmware_load_records(const void *payload, AGXG3FirmwareImage *image)
{
    const uint8_t *blob = payload;
    uint32_t offset = u32(blob + 8);
    do {
        const uint8_t *record = blob + offset;
        uint32_t tag = u16(record) & 0x1f;
        switch (tag) {
        case 0: {
            uint32_t address = u32(record + 8);
            const uint8_t *source = blob + u32(record + 12);
            uint32_t size = (uint32_t)u16(source + 2) - 6;
            uint8_t *destination = image->memory + image_offset(&image->layout, address);
            source += 4;
            for (uint32_t i = 0; i < size; ++i)
                destination[i] = source[i];
            for (uint32_t i = 0; i < size; ++i)
                if (destination[i] != source[i])
                    return 0;
            break;
        }
        case 1:
        case 2:
            return 0;
        case 3: {
            const uint8_t *data = blob + u32(record + 8);
            uint32_t size = (uint32_t)u16(data + 2) - 6;
            for (uint32_t i = 0; i < size; i += 16) {
                if (u32(data + 4 + i) == 1) {
                    image->entry_words[0] = u32(data + 12 + i);
                    image->entry_words[1] = u32(data + 8 + i);
                }
            }
            break;
        }
        case 4: {
            uint32_t address = u32(record + 8);
            if (!loader_address(address)) {
                uint8_t *destination = image->memory + image_offset(&image->layout, address);
                uint32_t size = u32(record + 12);
                for (uint32_t i = 0; i < size; ++i)
                    destination[i] = 0;
            }
            break;
        }
        case 5: {
            const uint8_t *data = blob + u32(record + 8);
            uint32_t size = (uint32_t)u16(data + 2) - 6;
            for (uint32_t i = 0; i < size; i += 12) {
                if (u32(data + 4 + i) != 2)
                    return 0;
                *image->script_next++ = u64(data + 8 + i);
            }
            break;
        }
        default:
            if ((tag & 0x10) == 0)
                return 0;
        }
        offset = u32(record + 4);
    } while (offset != UINT32_MAX);
    return 1;
}
