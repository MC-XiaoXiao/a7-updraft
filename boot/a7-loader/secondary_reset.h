/* SPDX-License-Identifier: MIT */
#ifndef A7_SECONDARY_RESET_H
#define A7_SECONDARY_RESET_H
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
int a7_install_secondary_reset(const void *image,size_t image_size,
    const void *tree,size_t tree_size,uint64_t image_base,
    uint64_t image_end,uint64_t physical_base,bool program_boot_cpu,
    uint64_t *reserved_page);
#endif
