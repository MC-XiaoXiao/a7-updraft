#ifndef A7_GPU_AGXG3_FIRMWARE_IMAGE_H
#define A7_GPU_AGXG3_FIRMWARE_IMAGE_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Firmware format shared by 16H88 AGXMetaFirmware and 17H35 AGXMetaFirmware.
 * These are image fields, independent of either version's C++ object layout.
 */
typedef struct {
    uint32_t size;
    uint32_t start;
    uint32_t end;
    uint32_t offset;
} AGXG3FirmwareRegion;

typedef struct {
    AGXG3FirmwareRegion regions[4];
    uint32_t trailer_size;
    uint32_t trailer_offset;
    uint32_t loader_size;
    uint32_t loader_start;
    uint32_t loader_end;
    uint32_t loader_offset;
    uint64_t total_size;
} AGXG3FirmwareLayout;

typedef struct {
    AGXG3FirmwareLayout layout;
    uint8_t *memory;
    uint64_t *script_next;
    uint32_t entry_words[2];
} AGXG3FirmwareImage;

typedef struct {
    uint32_t loader_meta_address;
    uint64_t loader_gpu_address;
    uint32_t loader_size;
} AGXG3FirmwareBootInfo;

/* Segment packing uses CPU pages; GPU page-table geometry is independent. */
void agxg3_firmware_plan(const void *payload, AGXG3FirmwareLayout *layout, uint8_t cpu_page_shift);
/* Caller supplies zeroed mapped storage and initializes script_next to memory + 512.
 * Bind the four regions before processing records. finish() appends the script
 * terminator and writes the translated trailer/address metadata afterward.
 */
int agxg3_firmware_load_records(const void *payload, AGXG3FirmwareImage *image);
uint32_t agxg3_firmware_meta_address(uint64_t gpu_address, uint32_t mode, uint8_t force_address_bit31);
void agxg3_firmware_bind_region(AGXG3FirmwareImage *image, uint64_t gpu_address,
                               uint32_t region, uint32_t mmu_context);
void agxg3_firmware_finish(AGXG3FirmwareImage *image, uint64_t gpu_base,
                          const uint64_t parameter_gpu_addresses[2], uint8_t force_address_bit31,
                          AGXG3FirmwareBootInfo *boot);

#ifdef __cplusplus
}
#endif
#endif
