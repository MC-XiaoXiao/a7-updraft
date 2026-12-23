#ifndef A7_GPU_AGXG3_MMU_H
#define A7_GPU_AGXG3_MMU_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* G3 table geometry shared by 16H88, 17H35 and 18H17. */
typedef struct __attribute__((packed)) {
    uint8_t entry_bytes;
    uint8_t entry_address_shift;
    uint8_t physical_address_shift;
    uint8_t virtual_address_shift;
    uint16_t entry_count;
    uint16_t alignment;
    uint64_t valid_mask;
    uint64_t physical_mask; /* Encoded entry bits, applied after address shifting. */
    uint64_t virtual_mask;
} AGXG3MMULevel;

typedef struct __attribute__((packed)) {
    uint16_t page_bytes;
    uint8_t page_shift;
    uint8_t level_count;
    AGXG3MMULevel level[3];
} AGXG3MMUProfile;

typedef struct {
    uint32_t updates[3];       /* Catalog, directory, leaf table. */
    uint32_t published[3];     /* Snapshot taken by the last publication. */
    uint32_t generation;
} AGXG3MMUState;

void agxg3_mmu_profile(AGXG3MMUProfile *profile, uint8_t page_shift);
uint64_t agxg3_mmu_flags(uint32_t flags);
uint64_t agxg3_mmu_entry(const AGXG3MMULevel *level, uint64_t physical_address, uint64_t flags);
uint32_t agxg3_mmu_index(const AGXG3MMULevel *level, uint64_t virtual_address);
uint32_t agxg3_mmu_generation(const AGXG3MMUState *state);
int agxg3_mmu_publish(AGXG3MMUState *state, uint32_t *token);
int agxg3_mmu_publish_contexts(AGXG3MMUState *state, const int32_t context_ids[4], uint32_t *context_tokens);
int agxg3_mmu_publish_task_contexts(AGXG3MMUState *device, const int32_t device_ids[4],
                                   AGXG3MMUState *task, const int32_t task_ids[4], uint32_t *context_tokens);

#ifdef __cplusplus
}
#endif
#endif
