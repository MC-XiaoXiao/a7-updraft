#include "AGXG3MemoryLayout.h"

static uint32_t subtract_level(uint32_t value, uint32_t level)
{
    return value >= level ? value - level : 0;
}

static uint32_t ceil_log(uint32_t value)
{
    return value >= 2 ? 32 - __builtin_clz(value - 1) : 0;
}

static uint64_t align_bytes(uint64_t value, uint64_t alignment)
{
    return (value + alignment - 1) & -alignment;
}

void agxg3_layout_create(AGXG3TextureLayout *layout, const AGXG3TextureParameters *p)
{
    layout->width = (uint16_t)p->width;
    layout->height = (uint16_t)p->height;
    layout->slices = p->slices;
    layout->unit_bytes = (uint16_t)p->unit_bytes;
    layout->levels = p->levels;
    layout->factor14 = p->block_bytes;
    layout->alignment_log = p->alignment_log;
    layout->mode = p->mode;
    layout->block_width = p->block_width;
    layout->block_height = p->block_height;
    layout->reserved[0] = 0;
    /* These are the original producer's partial-write branches. Callers that
     * build a new pair of records zero them before calling, as native code does.
     */
    if (p->levels >= 2 && p->slices >= 2 && p->unit_bytes > 4096 && p->mode == 0)
        return;
    uint32_t x = (p->width + p->block_width - 1) / p->block_width;
    uint32_t y = (p->height + p->block_height - 1) / p->block_height;
    uint32_t packed_bytes = x * p->block_bytes * y;
    if (packed_bytes < p->cpu_page_bytes ||
        (int32_t)p->cpu_page_bytes < (int32_t)(uint16_t)p->unit_bytes)
        return;
    layout->dimension = p->dimension_flag ? (p->dimension2_flag ? 2 : 1) : 0;
    uint32_t numerator = (uint16_t)p->unit_bytes;
    if (p->block_bytes % 3 == 0)
        numerator *= 3;
    uint32_t bits = ceil_log(numerator / p->block_bytes);
    uint32_t tile_x = bits >> 1;
    uint32_t tile_y = bits - tile_x;
    if (p->dimension_flag) {
        if (tile_x <= 5) tile_x = 5;
        if (tile_y <= 5) tile_y = 5;
    }
    layout->tile_log_width = (uint8_t)tile_x;
    layout->tile_log_height = (uint8_t)tile_y;
    layout->factor9 = (uint8_t)((int32_t)((uint32_t)p->block_bytes << ((tile_x + tile_y) & 31))
                             / (int32_t)(uint16_t)p->unit_bytes);
    /* The native second ceil-log uses a 32-bit shift: a result of 32 wraps to 0. */
    layout->log_width = (uint8_t)(ceil_log(x) & 31);
    layout->log_height = (uint8_t)(ceil_log(y) & 31);
}

uint64_t agxg3_layout_mip(const AGXG3TextureLayout *layout, uint32_t level, AGXG3MipLayout *out)
{
    uint32_t log_x = subtract_level(layout->log_width, level);
    uint32_t log_y = subtract_level(layout->log_height, level);
    uint32_t width = layout->width >> (level & 31);
    uint32_t height = layout->height >> (level & 31);
    uint32_t logical_x, logical_y, blocks_x, blocks_y, padded_x, padded_y;
    if (layout->dimension == 1 || layout->dimension == 2) {
        blocks_x = (width + layout->block_width - 1) / layout->block_width;
        blocks_y = (height + layout->block_height - 1) / layout->block_height;
        if (blocks_x <= 1) blocks_x = 1;
        if (blocks_y <= 1) blocks_y = 1;
        logical_x = 1u << log_x;
        logical_y = 1u << log_y;
        padded_x = log_x;
        padded_y = log_y;
    } else {
        if (width <= 1) width = 1;
        if (height <= 1) height = 1;
        blocks_x = (width + layout->block_width - 1) / layout->block_width;
        blocks_y = (height + layout->block_height - 1) / layout->block_height;
        uint32_t alignment = 1u << layout->alignment_log;
        if (layout->alignment_log && blocks_x >= alignment && blocks_y >= alignment) {
            blocks_x = (blocks_x + alignment - 1) & -alignment;
            blocks_y = (blocks_y + alignment - 1) & -alignment;
        }
        logical_x = blocks_x;
        logical_y = blocks_y;
        padded_x = ceil_log(blocks_x);
        padded_y = ceil_log(blocks_y);
    }
    uint32_t tile_x = layout->tile_log_width;
    uint32_t tile_y = layout->tile_log_height;
    if ((logical_x >> tile_x) == 0 && (1u << tile_y) < logical_y) {
        uint32_t bits = ceil_log(logical_x);
        tile_y = tile_x + tile_y - bits;
        tile_x = bits;
    } else if ((1u << tile_x) < logical_x && (logical_y >> tile_y) == 0) {
        uint32_t bits = ceil_log(logical_y);
        tile_x = tile_x + tile_y - bits;
        tile_y = bits;
    }
    out->log_width = subtract_level(padded_x, tile_x);
    out->log_height = subtract_level(padded_y, tile_y);
    out->tiles_x = (blocks_x + ((1u << tile_x) - 1)) >> tile_x;
    out->tiles_y = (blocks_y + ((1u << tile_y) - 1)) >> tile_y;
    uint64_t bytes = (UINT64_C(1) << log_y)
                   << (layout->dimension == 2 && layout->mode == 0 ? log_y : log_x);
    bytes *= layout->factor14;
    if (layout->mode == 2 || layout->mode == 3)
        bytes = align_bytes(bytes, 128);
    return bytes;
}

uint64_t agxg3_layout_size(const AGXG3TextureLayout *layout, uint32_t levels)
{
    uint64_t bytes = 0;
    uint32_t level = 0;
    for (; level < levels; ++level) {
        AGXG3MipLayout mip;
        uint64_t physical = agxg3_layout_mip(layout, level, &mip);
        uint32_t packed = mip.tiles_x * mip.tiles_y * layout->factor9 * layout->unit_bytes;
        if (4 * physical / 3 <= packed)
            break;
        bytes += packed;
    }
    uint32_t x = subtract_level(layout->log_width, level);
    uint32_t y = subtract_level(layout->log_height, level);
    for (; level < levels; ++level) {
        uint64_t size = (UINT64_C(1) << y)
                      << (layout->dimension == 2 && layout->mode == 0 ? y : x);
        size *= layout->factor14;
        if (layout->mode == 2 || layout->mode == 3)
            size = align_bytes(size, 128);
        bytes += size;
        x = subtract_level(x, 1);
        y = subtract_level(y, 1);
    }
    return bytes;
}

uint64_t agxg3_layout_stride(const AGXG3TextureLayout *layout)
{
    uint64_t bytes = 0;
    uint32_t x = layout->log_width, y = layout->log_height;
    for (uint32_t level = 0; level < layout->levels; ++level) {
        uint64_t size = (UINT64_C(1) << y)
                      << (layout->dimension == 2 && layout->mode == 0 ? y : x);
        size *= layout->factor14;
        if (layout->mode == 2 || layout->mode == 3)
            size = align_bytes(size, 128);
        bytes += size;
        x = subtract_level(x, 1);
        y = subtract_level(y, 1);
    }
    bytes = align_bytes(bytes, layout->unit_bytes);
    switch (layout->mode) {
    case 0: return align_bytes(bytes, 4096);
    case 1: return align_bytes(bytes, bytes > 0x4000 ? 0x4000 : 64);
    case 2: case 3: return align_bytes(bytes, bytes > 0x4000 ? 0x4000 : 128);
    default: return 0;
    }
}

uint64_t agxg3_memory_length(const AGXG3MemoryLayout *layout, uint64_t bytes, uint64_t trailing_bytes)
{
    switch (layout->mode) {
    case 1: {
        uint64_t packed_bytes = (uint32_t)(layout->mapped_pages << 12);
        return (bytes / packed_bytes * packed_bytes * layout->stride_pages) / layout->mapped_pages;
    }
    case 2: {
        uint64_t total = agxg3_layout_stride(&layout->plane[0]) * layout->plane[0].slices;
        if (layout->second_plane)
            total += agxg3_layout_stride(&layout->plane[1]) * layout->plane[1].slices;
        return total + trailing_bytes;
    }
    case 3: return bytes << 1;
    default: return bytes;
    }
}

static uint64_t interleave(uint32_t x, uint32_t y, uint32_t log_x, uint32_t log_y, bool x_first)
{
    uint64_t result = 0;
    unsigned input = 0, output = 0;
    while (log_x || log_y) {
        if (x_first && log_x) {
            result |= (uint64_t)((x >> input) & 1) << output++;
            --log_x;
        }
        if (log_y) {
            result |= (uint64_t)((y >> input) & 1) << output++;
            --log_y;
        }
        if (!x_first && log_x) {
            result |= (uint64_t)((x >> input) & 1) << output++;
            --log_x;
        }
        ++input;
    }
    return result;
}

uint64_t agxg3_layout_offset(const AGXG3TextureLayout *layout, uint64_t offset)
{
    uint64_t packed_stride = align_bytes(agxg3_layout_size(layout, layout->levels), layout->unit_bytes);
    uint64_t slice = offset / packed_stride;
    uint64_t index = slice < layout->slices ? slice : layout->slices;
    uint64_t result = agxg3_layout_stride(layout) * index;
    uint64_t remaining = offset - index * packed_stride;
    if (slice >= layout->slices)
        return result + remaining;
    uint64_t units = remaining / layout->unit_bytes;
    for (uint32_t level = 0; level < layout->levels; ++level) {
        AGXG3MipLayout mip;
        uint64_t bytes = agxg3_layout_mip(layout, level, &mip);
        uint32_t count = mip.tiles_x * mip.tiles_y * layout->factor9;
        if (units < count) {
            uint64_t tile = units / layout->factor9;
            bool x_first = (layout->tile_log_height > layout->tile_log_width) ^ (layout->mode == 3);
            uint64_t swizzled = interleave((uint32_t)(tile % mip.tiles_x), (uint32_t)(tile / mip.tiles_x),
                                          mip.log_width, mip.log_height, x_first);
            return result + (units + (swizzled - tile) * layout->factor9) * layout->unit_bytes;
        }
        units -= count;
        result += bytes;
    }
    return result;
}

bool agxg3_layout_hole(const AGXG3TextureLayout *layout, uint64_t offset)
{
    uint64_t stride = agxg3_layout_stride(layout);
    uint64_t slice = offset / stride;
    if (slice >= layout->slices)
        return false;
    uint64_t remaining = offset - slice * stride;
    bool x_first = (layout->tile_log_height > layout->tile_log_width) ^ (layout->mode == 3);
    for (uint32_t level = 0; level < layout->levels; ++level) {
        AGXG3MipLayout mip;
        uint64_t bytes = agxg3_layout_mip(layout, level, &mip);
        if (remaining < bytes) {
            uint64_t tile = remaining / layout->unit_bytes / layout->factor9;
            if (tile >= (UINT64_C(1) << mip.log_width << mip.log_height))
                return true;
            uint32_t x = 0, y = 0, in = 0, bit_x = 0, bit_y = 0;
            while (bit_x < mip.log_width || bit_y < mip.log_height) {
                if (x_first && bit_x < mip.log_width)
                    x |= (uint32_t)((tile >> in++) & 1) << bit_x++;
                if (bit_y < mip.log_height)
                    y |= (uint32_t)((tile >> in++) & 1) << bit_y++;
                if (!x_first && bit_x < mip.log_width)
                    x |= (uint32_t)((tile >> in++) & 1) << bit_x++;
            }
            return x >= mip.tiles_x || y >= mip.tiles_y;
        }
        remaining -= bytes;
    }
    return true;
}

uint64_t agxg3_memory_address(const AGXG3MemoryLayout *layout, uint64_t base, uint64_t offset)
{
    if (layout->mode == 1)
        return base + offset + offset / (uint32_t)(layout->mapped_pages << 12)
             * (uint32_t)((layout->stride_pages - layout->mapped_pages) << 12);
    if (layout->mode != 2)
        return base + offset;
    const AGXG3TextureLayout *first = &layout->plane[0];
    uint64_t packed = align_bytes(agxg3_layout_size(first, first->levels), first->unit_bytes) * first->slices;
    if (!layout->second_plane || offset < packed)
        return base + agxg3_layout_offset(first, offset);
    return base + agxg3_layout_stride(first) * first->slices
         + agxg3_layout_offset(&layout->plane[1], offset - packed);
}

bool agxg3_memory_hole(const AGXG3MemoryLayout *layout, uint64_t offset)
{
    if (layout->mode == 1)
        return (offset >> 12) % layout->stride_pages >= layout->mapped_pages;
    if (layout->mode != 2)
        return false;
    const AGXG3TextureLayout *first = &layout->plane[0];
    uint64_t physical = agxg3_layout_stride(first) * first->slices;
    if (!layout->second_plane || offset < physical)
        return agxg3_layout_hole(first, offset);
    return agxg3_layout_hole(&layout->plane[1], offset - physical);
}
