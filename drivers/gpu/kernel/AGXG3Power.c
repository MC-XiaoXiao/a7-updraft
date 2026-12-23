#include "AGXG3Power.h"

static uint32_t property(const AGXG3PropertyReader *reader, const char *name, uint32_t fallback)
{
    uint32_t value;
    return reader->read_u32(reader->context, name, &value) ? value : fallback;
}

void agxg3_read_power_config(const AGXG3PropertyReader *reader,
                             AGXG3PowerConfig *config, AGXG3PowerModel *model)
{
    config->state_count = property(reader, "gpu-num-perf-states", 3);
    config->minimum_duty = property(reader, "gpu-pwr-min-duty-cycle", 40);
    if (!reader->read_u32(reader->context, "gpu-device-max-power", &config->maximum_power))
        config->maximum_power = property(reader, "gpu-max-power", 4070);

    static const char *const coefficients[5] = {
        "gpu-pwr-calc-coeff0", "gpu-pwr-calc-coeff1", "gpu-pwr-calc-coeff2",
        "gpu-pwr-calc-coeff3", "gpu-pwr-calc-coeff4"
    };
    static const uint32_t coefficient_defaults[5] = {1104634824,1086501948,1126740653,0,0};
    for (unsigned i = 0; i < 5; ++i)
        model->coefficient_bits[i] = property(reader, coefficients[i], coefficient_defaults[i]);
    model->static_bits = property(reader, "gpu-pwr-calc-static", 1107651553);
    static const char *const scales[5] = {
        "gpu-pwr-perf-scale0", "gpu-pwr-perf-scale1", "gpu-pwr-perf-scale2",
        "gpu-pwr-perf-scale3", "gpu-pwr-perf-scale4"
    };
    static const uint32_t scale_defaults[5] = {0,1065353216,1066263057,1068222120,1068222120};
    for (unsigned i = 0; i < 5; ++i)
        model->performance_scale_bits[i] = property(reader, scales[i], scale_defaults[i]);

    config->power_filter = property(reader, "gpu-pwr-filter-time-constant", 313);
    config->power_period = 625;
    config->power_integral_gain_bits = property(reader, "gpu-pwr-integral-gain", 1017484678);
    config->power_integral_min = (int32_t)property(reader, "gpu-pwr-integral-min-clamp", 0);
    config->power_integral_max = (int32_t)config->maximum_power;
    config->power_proportional_gain_bits = property(reader, "gpu-pwr-proportional-gain", 1084821467);
    uint32_t scaled = 100u * config->state_count;
    config->power_scale = -((float)scaled / (float)config->maximum_power);
    config->power_lower = (int32_t)(config->minimum_duty - scaled);
    config->power_upper = scaled;

    config->performance_scale = (float)(scaled - 100u) / 95.0f;
    config->performance_target = property(reader, "gpu-perf-tgt-utilization", 95);
    config->performance_period = 6;
    config->performance_filter[0] = property(reader, "gpu-perf-filter-time-constant", 5);
    config->performance_filter[1] = property(reader, "gpu-perf-filter-time-constant2", 50);
    config->performance_drop = property(reader, "gpu-perf-filter-drop-threshold", 0);
    config->performance_integral_gain_bits[0] = UINT32_C(0x40fca970);
    config->performance_integral_gain_bits[1] = property(reader, "gpu-perf-integral-gain2", UINT32_C(0x3e4a2121));
    config->performance_integral_min = (int32_t)property(reader, "gpu-perf-integral-min-clamp", 0);
    config->performance_integral_max = 95;
    config->performance_proportional_gain_bits[0] = UINT32_C(0x416b53d1);
    config->performance_proportional_gain_bits[1] = property(reader, "gpu-perf-proportional-gain2", UINT32_C(0x40db53d0));
    config->performance_range = scaled - 100u;
    config->performance_lower = 100;
    config->limiter_filter = property(reader, "gpu-perf-limiter-filter-time-constant", 5);
    config->power_target = (AGXG3PowerInterface){1,config->maximum_power,config->maximum_power};
    config->cltm_limit = (AGXG3PowerInterface){1,65536,65536};
    config->ppm_limit = (AGXG3PowerInterface){1,65536,65536};
}

static void write32(uint8_t *base, unsigned offset, uint32_t value)
{
    __builtin_memcpy(base + offset, &value, sizeof(value));
}

static void write64(uint8_t *base, unsigned offset, uint64_t value)
{
    __builtin_memcpy(base + offset, &value, sizeof(value));
}

static void write_float(uint8_t *base, unsigned offset, float value)
{
    __builtin_memcpy(base + offset, &value, sizeof(value));
}

static float filter_a(uint32_t period)
{
    float time = (float)period;
    return (time - 1.0f) / time;
}

static float filter_b(uint32_t period)
{
    return 1.0f / (float)period;
}

void agxg3_initialize_power_filters(void *controller, const AGXG3PowerConfig *config,
                                   const AGXG3PowerModel *model, uint64_t timestamp)
{
    uint8_t *data = controller;
    for (unsigned i = 0; i < 4184; ++i)
        data[i] = 0;
    for (unsigned i = 0; i < 5; ++i) {
        write32(data, 64 + 4*i, model->coefficient_bits[i]);
        write32(data, 64 + 288 + 4*i, model->performance_scale_bits[i]);
    }
    write32(data, 64 + 160, model->static_bits);
    write32(data, 4, 16); /* G3 HAL slot 334. */
    write64(data, 4104, timestamp);
    write64(data, 16, UINT64_C(0x3f800000));
    write64(data, 40, UINT64_C(0x100000001));
    write32(data, 60, 100);
    write32(data, 1588, config->power_period);
    write_float(data, 1600, filter_a(config->power_filter));
    write_float(data, 1608, filter_b(config->power_filter));
    write32(data, 1616, config->power_integral_gain_bits);
    write_float(data, 1624, (float)config->power_integral_min);
    write_float(data, 1628, (float)config->power_integral_max);
    write32(data, 1632, config->power_proportional_gain_bits);
    write_float(data, 1640, config->power_scale);
    write32(data, 1644, (uint32_t)config->power_lower);
    write32(data, 1652, config->power_upper);
    write32(data, 1660, config->maximum_power);
    write32(data, 1684, config->power_upper);
    write32(data, 1840, config->performance_period);
    write32(data, 1844, 1);
    write32(data, 1848, config->performance_drop);
    for (unsigned i = 0; i < 2; ++i) {
        write_float(data, 1852 + 4*i, filter_a(config->performance_filter[i]));
        write_float(data, 1860 + 4*i, filter_b(config->performance_filter[i]));
        write32(data, 1868 + 4*i, config->performance_integral_gain_bits[i]);
        write32(data, 1884 + 4*i, config->performance_proportional_gain_bits[i]);
    }
    write_float(data, 1876, (float)config->performance_integral_min);
    write_float(data, 1880, (float)config->performance_integral_max);
    write_float(data, 1892, config->performance_scale);
    write32(data, 1900, config->performance_range);
    write32(data, 1904, config->performance_lower);
    write32(data, 1912, config->performance_target);
    write32(data, 1936, config->performance_lower);
    write32(data, 1836, config->performance_target);
    write32(data, 2308, 100u * config->state_count);
    write_float(data, 1960, 100.0f); /* G3 HAL slot 312. */
    write32(data, 1964, 100u * config->state_count);
    write_float(data, 1972, filter_a(config->limiter_filter));
    write_float(data, 1976, filter_b(config->limiter_filter));
}

static uint32_t read32(const uint8_t *base, unsigned offset)
{
    uint32_t value;
    __builtin_memcpy(&value, base + offset, sizeof(value));
    return value;
}

/* The original target interpolation uses AArch64 UDIV, including its defined
 * zero-divisor result for the restore tree's empty runtime table.
 */
static uint32_t divide32(uint32_t numerator, uint32_t denominator)
{
    uint32_t value;
    __asm__("udiv %w0, %w1, %w2" : "=r"(value) : "r"(numerator), "r"(denominator));
    return value;
}

static uint32_t target(const AGXG3PowerInterface *interface)
{
    return interface->enabled == 1 ? interface->current : interface->initial;
}

static uint32_t performance_limit(const uint8_t *meta, uint32_t states,
                                   uint32_t fraction, uint32_t minimum)
{
    /* G3 uses gpu-num-perf-states as this table index, without subtracting 1. */
    uint32_t frequency = (read32(meta, 788 + 4*states) * fraction) >> 16;
    uint32_t upper = states + 1;
    uint32_t step = states;
    uint32_t lower;
    for (;;) {
        --step;
        lower = upper - 2;
        if (lower >= states) {
            upper = states;
            break;
        }
        --upper;
        if (read32(meta, 788 + 4*lower) < frequency)
            break;
    }
    uint32_t value = 0;
    if (lower <= upper) {
        uint32_t low_frequency = read32(meta, 788 + 4*lower);
        value = divide32(100u * (frequency - low_frequency),
                         read32(meta, 788 + 4*upper) - low_frequency) + 100u*step;
    }
    return value > minimum ? value : minimum;
}

unsigned agxg3_apply_power_target(void *shared, const AGXG3PowerConfig *config)
{
    uint32_t power = target(&config->power_target);
    write32(shared, 3174, power);
    uint32_t percent = 100u * divide32(power, config->maximum_power);
    if (percent >= 100)
        percent = 100;
    return percent / 10;
}

void agxg3_apply_performance_limit(void *shared, const void *meta, const AGXG3PowerConfig *config,
                                   const AGXG3PowerInterface *limit)
{
    uint32_t fraction = target(limit);
    if (fraction <= 65536)
        write32(shared, limit == &config->cltm_limit ? 3178 : 3182,
                performance_limit(meta, config->state_count, fraction, config->minimum_duty));
}

uint32_t agxg3_max_utilization(const AGXG3PowerConfig *config)
{
    return divide32(100u * config->power_target.current, config->power_target.initial);
}

unsigned agxg3_initialize_performance(void *controller, void *meta_parameters,
                                     void *shared_parameters, const AGXG3PowerConfig *config,
                                     const AGXG3PerformanceConfig *platform)
{
    uint8_t *data = controller;
    uint8_t *meta = meta_parameters;
    uint8_t *shared = shared_parameters;
    write32(meta, 780, config->state_count);
    write32(meta, 784, platform->registry_state_count);
    for (unsigned i = 0; i < 16; ++i) {
        write32(meta, 788 + 4*i, platform->states[i].frequency_hz / 1000000u);
        write32(meta, 852 + 4*i, platform->states[i].voltage);
        write32(meta, 916 + 4*i, platform->sram_voltage[i]);
        write32(meta, 980 + 4*i, read32(data, 96 + 4*i));
        write32(meta, 1044 + 4*i, read32(data, 160 + 4*i));
    }
    write32(shared, 40, platform->firmware_flags & 1);
    write32(shared, 32, platform->shared_word32);
    if (platform->shared_optional_word) {
        write32(shared, 3190, platform->shared_optional_word);
        write32(shared, 3286, platform->shared_optional_word);
    }
    unsigned bucket = agxg3_apply_power_target(shared, config);
    agxg3_apply_performance_limit(shared, meta, config, &config->cltm_limit);
    agxg3_apply_performance_limit(shared, meta, config, &config->ppm_limit);
    write32(data, 4160, (platform->firmware_flags >> 16) & 1);
    return bucket;
}
