/* 17H35 AGXSharedGartTableBackingG3ThruG9 slot 22 initializes the profile;
 * AGXGartG3ThruG9 slot 48 translates leaf permission flags.
 * 18H17 G3ThruG5 uses the same slots, geometry and flag encoding.
 * 16H88 uses slots 21 and 39.
 */
#include "AGXG3MMU.h"

void agxg3_mmu_profile(AGXG3MMUProfile *profile, uint8_t page_shift)
{
    profile->page_bytes = (uint16_t)(UINT32_C(1) << page_shift);
    profile->page_shift = page_shift;
    profile->level_count = 3;
    profile->level[0] = (AGXG3MMULevel){4, 4, 12, 30, 1024, 4096, 1,
                                      UINT64_C(0xfffffff0), UINT64_C(0xffc0000000)};
    profile->level[1] = (AGXG3MMULevel){8, 5, 5, 21, 512, 4096, 1,
                                      UINT64_C(0xffffffffe0), UINT64_C(0x3fe00000)};
    profile->level[2] = (AGXG3MMULevel){8, 12, 12, page_shift,
                                      (uint16_t)(512 >> (page_shift - 12)), 4096, 1,
                                      UINT64_C(0xfffffff000), UINT64_C(0x1ff000)};
}

uint64_t agxg3_mmu_flags(uint32_t flags)
{
    return (flags & 0xc) | ((flags & 1) << 1) | ((uint64_t)((flags & 0x10) != 0) << 62) | 1;
}

uint64_t agxg3_mmu_entry(const AGXG3MMULevel *level, uint64_t physical_address, uint64_t flags)
{
    return (((physical_address >> level->physical_address_shift)
             << level->entry_address_shift) & level->physical_mask) | flags;
}

uint32_t agxg3_mmu_index(const AGXG3MMULevel *level, uint64_t virtual_address)
{
    return (uint32_t)((virtual_address & level->virtual_mask) >> level->virtual_address_shift);
}

/* 17H35 AGXLegacyGart 0xfffffff00688a400 / 0xfffffff00688a4b8.
 * One publication advances only the highest changed level, then snapshots all
 * three counters. The returned token follows the iOS 13 field order.
 */
uint32_t agxg3_mmu_generation(const AGXG3MMUState *state)
{
    uint32_t generation = state->generation;
    return (generation >> 20) | (generation << 22) | (((generation >> 10) & 0x3ff) << 12);
}

int agxg3_mmu_publish(AGXG3MMUState *state, uint32_t *token)
{
    if (state->updates[0] != state->published[0]) {
        state->generation = (state->generation & UINT32_C(0xfffffc00))
                          | ((state->generation + 1) & 0x3ff);
    } else if (state->updates[1] != state->published[1]) {
        state->generation = (state->generation & UINT32_C(0xfff003ff))
                          | ((((state->generation + 0x400) >> 10) & 0x3ff) << 10);
    } else if (state->updates[2] != state->published[2]) {
        state->generation += UINT32_C(0x100000);
    } else {
        return 0;
    }
    for (unsigned i = 0; i < 3; ++i)
        state->published[i] = state->updates[i];
    *token = agxg3_mmu_generation(state);
    return 1;
}

/* The single-GART part of 17H35 AGXFirmware 0xfffffff00688fcb0. */
int agxg3_mmu_publish_contexts(AGXG3MMUState *state, const int32_t context_ids[4], uint32_t *context_tokens)
{
    uint32_t token;
    if (!agxg3_mmu_publish(state, &token))
        return 0;
    for (unsigned i = 0; i < 4; ++i)
        if (context_ids[i] != -1)
            context_tokens[context_ids[i]] = token;
    return 1;
}

int agxg3_mmu_publish_task_contexts(AGXG3MMUState *device, const int32_t device_ids[4],
                                   AGXG3MMUState *task, const int32_t task_ids[4], uint32_t *context_tokens)
{
    if (device != task)
        agxg3_mmu_publish_contexts(device, device_ids, context_tokens);
    return agxg3_mmu_publish_contexts(task, task_ids, context_tokens);
}
