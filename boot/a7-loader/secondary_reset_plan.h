/* SPDX-License-Identifier: MIT */
#ifndef A7_SECONDARY_RESET_PLAN_H
#define A7_SECONDARY_RESET_PLAN_H
#include <stddef.h>
#include <stdint.h>

struct a7_secondary_reset_plan {
    uint64_t reset_virtual;
    uint64_t reset_physical;
    uint64_t reset_register;
    uint32_t cpu_id;
};

/* This planner reads files/DeviceTree only. It never accesses CPU registers. */
int a7_plan_secondary_reset(const void *image, size_t image_size,
    const void *tree, size_t tree_size, uint64_t image_base,
    uint64_t image_end, uint64_t physical_base, uint32_t boot_cpu,
    struct a7_secondary_reset_plan *plan);

int a7_plan_cpu_reset(const void *image, size_t image_size,
    const void *tree, size_t tree_size, uint64_t image_base,
    uint64_t image_end, uint64_t physical_base, uint32_t boot_cpu,
    struct a7_secondary_reset_plan *plan, uint64_t *boot_reset_register);
#endif
