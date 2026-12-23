#ifndef A7_GPU_AGXG3_POWER_H
#define A7_GPU_AGXG3_POWER_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    void *context;
    int (*read_u32)(void *context, const char *name, uint32_t *value);
} AGXG3PropertyReader;

typedef struct {
    uint32_t coefficient_bits[5];
    uint32_t static_bits;
    uint32_t performance_scale_bits[5];
} AGXG3PowerModel;

typedef struct {
    uint32_t enabled;
    uint32_t current;
    uint32_t initial;
} AGXG3PowerInterface;

/* Host configuration, independent of private AGXFirmware object offsets.
 * Gain fields retain the device-tree float bit patterns. No debug boot-arg
 * overrides are applied by the normal device-tree configuration path.
 */
typedef struct {
    uint32_t state_count;
    uint32_t minimum_duty;
    uint32_t maximum_power;
    uint32_t power_filter;
    uint32_t power_period;
    uint32_t power_integral_gain_bits;
    int32_t power_integral_min;
    int32_t power_integral_max;
    uint32_t power_proportional_gain_bits;
    float power_scale;
    int32_t power_lower;
    uint32_t power_upper;
    uint32_t performance_target;
    uint32_t performance_period;
    uint32_t performance_filter[2];
    uint32_t performance_drop;
    uint32_t performance_integral_gain_bits[2];
    int32_t performance_integral_min;
    int32_t performance_integral_max;
    uint32_t performance_proportional_gain_bits[2];
    float performance_scale;
    uint32_t performance_range;
    uint32_t performance_lower;
    uint32_t limiter_filter;
    AGXG3PowerInterface power_target;
    AGXG3PowerInterface cltm_limit;
    AGXG3PowerInterface ppm_limit;
} AGXG3PowerConfig;

typedef struct {
    uint32_t frequency_hz;
    uint32_t voltage;
} AGXG3PerformanceState;

/* Values supplied by the runtime platform, not the restore tree's zero table.
 * All 16 entries are copied, as in the G3 initialization method. The two shared
 * words and flags retain their wire meanings without adopting old host offsets.
 */
typedef struct {
    AGXG3PerformanceState states[16];
    uint32_t sram_voltage[16];
    uint32_t registry_state_count;
    uint32_t firmware_flags;
    uint32_t shared_word32;
    uint32_t shared_optional_word;
} AGXG3PerformanceConfig;

void agxg3_read_power_config(const AGXG3PropertyReader *reader,
                             AGXG3PowerConfig *config, AGXG3PowerModel *model);
/* Initial filter/model portion of the 4184-byte G3 controller region.
 * Runtime pstate arrays, interface targets and other controller setup remain
 * separate. Timestamp uses the native mach_absolute_time timebase.
 */
void agxg3_initialize_power_filters(void *controller, const AGXG3PowerConfig *config,
                                   const AGXG3PowerModel *model, uint64_t timestamp);
unsigned agxg3_apply_power_target(void *, const AGXG3PowerConfig *);
void agxg3_apply_performance_limit(void *, const void *, const AGXG3PowerConfig *,
                                   const AGXG3PowerInterface *);
uint32_t agxg3_max_utilization(const AGXG3PowerConfig *);

/* Table/target tail of G3 power initialization. Returns the stock 0..10 power
 * histogram bucket for the caller's native iOS 13 reporter update.
 */
unsigned agxg3_initialize_performance(void *controller, void *meta_parameters,
                                     void *shared_parameters, const AGXG3PowerConfig *config,
                                     const AGXG3PerformanceConfig *platform);

#ifdef __cplusplus
}
#endif
#endif
