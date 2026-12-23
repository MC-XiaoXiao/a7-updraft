#ifndef A7_GPU_AGXG3_MEMORY_LAYOUT_H
#define A7_GPU_AGXG3_MEMORY_LAYOUT_H
#include <stdint.h>
#include <stdbool.h>

/* 17H35 layout records are 22 bytes. The builder writes byte 20 as zero and
 * preserves byte 21; the outer resource producer starts with zeroed records.
 * Their other semantics are not assigned by the recovered address helpers.
 */
typedef struct {
    uint16_t width, height, slices, unit_bytes;
    uint8_t levels, factor9, log_width, log_height;
    uint8_t tile_log_width, tile_log_height, factor14, alignment_log;
    uint8_t dimension, mode, block_width, block_height;
    uint8_t reserved[2];
} AGXG3TextureLayout;

typedef struct {
    uint32_t log_width, log_height, tiles_x, tiles_y;
} AGXG3MipLayout;

typedef struct {
    uint32_t mode;
    uint32_t stride_pages, mapped_pages;
    bool second_plane;
    AGXG3TextureLayout plane[2];
} AGXG3MemoryLayout;

typedef struct {
    uint32_t width, height, unit_bytes, cpu_page_bytes;
    uint16_t slices;
    uint8_t block_width, block_height, block_bytes, levels;
    uint8_t alignment_log, mode;
    bool dimension_flag, dimension2_flag;
} AGXG3TextureParameters;

#ifdef __cplusplus
extern "C" {
#endif
void agxg3_layout_create(AGXG3TextureLayout *, const AGXG3TextureParameters *);
uint64_t agxg3_layout_mip(const AGXG3TextureLayout *, uint32_t level, AGXG3MipLayout *);
uint64_t agxg3_layout_size(const AGXG3TextureLayout *, uint32_t levels);
uint64_t agxg3_layout_stride(const AGXG3TextureLayout *);
uint64_t agxg3_layout_offset(const AGXG3TextureLayout *, uint64_t offset);
bool agxg3_layout_hole(const AGXG3TextureLayout *, uint64_t offset);
uint64_t agxg3_memory_address(const AGXG3MemoryLayout *, uint64_t base, uint64_t offset);
bool agxg3_memory_hole(const AGXG3MemoryLayout *, uint64_t offset);
uint64_t agxg3_memory_length(const AGXG3MemoryLayout *, uint64_t allocation_bytes, uint64_t trailing_bytes);
#ifdef __cplusplus
}
static_assert(sizeof(AGXG3TextureLayout) == 22, "17H35 texture layout");
static_assert(sizeof(AGXG3TextureParameters) == 28, "texture builder inputs");
#else
_Static_assert(sizeof(AGXG3TextureLayout) == 22, "17H35 texture layout");
_Static_assert(sizeof(AGXG3TextureParameters) == 28, "texture builder inputs");
#endif
#endif
