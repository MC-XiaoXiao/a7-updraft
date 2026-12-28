#include "AGXG3Platform.h"

static void write16(uint8_t *base, unsigned offset, uint16_t value)
{
    __builtin_memcpy(base + offset, &value, sizeof(value));
}

static void write32(uint8_t *base, unsigned offset, uint32_t value)
{
    __builtin_memcpy(base + offset, &value, sizeof(value));
}

static void write64(uint8_t *base, unsigned offset, uint64_t value)
{
    __builtin_memcpy(base + offset, &value, sizeof(value));
}

void agxg3_read_platform_properties(const AGXG3PropertyReader *reader, AGXG3PlatformConfig *config)
{
    config->pmp_sw_interrupt = 0;
    reader->read_u32(reader->context, "pmp-sw-interrupt", &config->pmp_sw_interrupt);
}

void agxg3_initialize_platform(void *meta_parameters, void *shared_parameters,
                               void *hardware_parameters, AGXG3PlatformConfig *config)
{
    uint8_t *meta = meta_parameters;
    uint8_t *shared = shared_parameters;
    uint8_t *hardware = hardware_parameters;
    uint32_t flags = config->firmware_flags;
    write32(meta, 616, 0);
    write32(meta, 628, 1);
    if (config->meta_feature676)
        write32(meta, 676, 1);
    write32(shared, 4, 0);
    write32(shared, 8, 0);
    write32(shared, 20, 0);
    write32(shared, 24, 0);
    write32(meta, 596, (flags >> 6) & 1);
    write32(meta, 696, 0);
    config->runtime_flags &= (uint8_t)~32u;
    write32(meta, 700, (flags >> 17) & 1);
    write32(meta, 736, (flags >> 20) & 1);
    write32(meta, 608, 0);
    write32(meta, 612, 0);
    write32(shared, 56, 0);
    write32(shared, 60, 0);
    write32(meta, 712, 0);
    write32(shared, 70, 0);
    write32(shared, 12, 0);
    write32(shared, 16, 0);
    /* Original code repeatedly writes +64. It does not populate +66/+68. */
    write16(shared, 64, config->qos_stall_default);
    write32(meta, 620, (flags >> 9) & 1);
    write32(meta, 624, (flags >> 10) & 1);
    write32(meta, 636, 1);
    write32(meta, 640, 24000);
    write32(meta, 1220, 0);
    write32(meta, 1224, 65535);
    write32(meta, 1228, 7);
    write32(meta, 1232, 7);
    write32(meta, 1216, config->meta_parameter1216);
    write32(meta, 708, 0);
    write32(meta, 656, 1);
    write32(meta, 660, 1);
    write32(meta, 668, 1);
    write32(meta, 672, config->meta_parameter672);
    write32(meta, 692, 31);
    write32(meta, 728, 0);
    write32(meta, 732, 1);
    write32(meta, 644, 16); /* Actual G3 HAL getter. */
    write32(meta, 716, 0);
    write32(shared, 52, 120);
    write32(meta, 684, 0);
    write32(meta, 740, 0);
    write32(meta, 744, 0);
    write32(meta, 748, 0);
    write32(meta, 752, 0);
    if (config->pmp_sw_interrupt)
        write32(meta, 688, 1);
    write32(meta, 720, config->mcache_writes);
    write32(meta, 724, config->pixel_dsid);
    write32(meta, 704, config->meta_feature704 != 0);
    write64(hardware, 0, config->hardware_gpu_address);
    static const uint64_t limits[6] = {
        UINT64_C(0x500000000), UINT64_C(0x600000000),
        UINT64_C(0x100000000), UINT64_C(0x100000000),
        UINT64_C(0x300000000), UINT64_C(0x300000000)
    };
    for (unsigned i = 0; i < 6; ++i)
        write64(meta, 8*i, limits[i]);
    write64(meta, 1192, 0); /* G3 HAL slot 325. */
    /* G3 HAL slot 284 always returns 1. Each wire record leaves +8 intact. */
    for (unsigned i = 0; i < 12; ++i) {
        write64(meta, 400 + 16*i, config->register_regions[i].address);
        write32(meta, 412 + 16*i, config->register_regions[i].length);
    }
    write32(meta, 1172, config->register_offset_source - (uint32_t)config->register_regions[2].address);
    write32(meta, 1176, config->meta_word1176);
    write32(meta, 1180, config->meta_word1180);
    write64(meta, 48, config->meta_mapping48);
    for (unsigned group = 0; group < 2; ++group)
        for (unsigned i = 0; i < 7; ++i)
            for (unsigned word = 0; word < 3; ++word)
                write64(meta, 56 + 168*group + 24*i + 8*word, config->mappings[group][i].words[word]);
    write64(meta, 392, config->meta_mapping392);
    write32(meta, 592, config->use_gpc);
    write32(meta, 604, config->model_slow);
    write32(meta, 600, 1); /* G3 HAL slot 284. */
    write64(meta, 768, config->identification);
    write32(meta, 776, config->identification_word3);
    write64(meta, 756, 0); /* G3 HAL slot 322. */
    write32(meta, 764, (flags >> 19) & 1);
    write32(shared, 0, 0);
    write32(shared, 36, 0);
    write32(shared, 74, (config->runtime_flags & 3) == 0);
    write32(shared, 28, config->shared_word28);
}

void agxg3_finish_platform(void *meta_parameters, const AGXG3PlatformConfig *config)
{
    if ((uint32_t)config->identification == 7) {
        uint8_t *meta = meta_parameters;
        write32(meta, 680, config->variant);
        if (config->variant != 2)
            write32(meta, 596, 0);
    }
}
