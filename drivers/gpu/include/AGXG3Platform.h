#ifndef A7_GPU_AGXG3_PLATFORM_H
#define A7_GPU_AGXG3_PLATFORM_H

#include "AGXG3Power.h"

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    uint64_t address;
    uint32_t length;
} AGXG3RegisterRegion;

typedef struct {
    uint64_t words[3];
} AGXG3MappingDescriptor;

/* Driver-owned platform inputs. Mapping addresses are already resolved;
 * register-region addresses retain the original platform values.
 * Names containing a META/shared offset describe the firmware wire field;
 * they do not represent an old AGXAccelerator object layout.
 */
typedef struct {
    uint64_t identification;
    uint64_t meta_mapping48;
    uint64_t meta_mapping392;
    uint64_t hardware_gpu_address;
    AGXG3RegisterRegion register_regions[12];
    AGXG3MappingDescriptor mappings[2][7];
    uint32_t firmware_flags;
    uint32_t identification_word3;
    uint32_t variant;
    uint32_t meta_parameter1216;
    uint32_t mcache_writes;
    uint32_t pixel_dsid;
    uint32_t meta_parameter672;
    uint32_t meta_feature676;
    uint32_t meta_feature704;
    uint32_t shared_word28;
    uint32_t register_offset_source;
    uint32_t meta_word1176, meta_word1180;
    uint32_t use_gpc, model_slow;
    uint32_t pmp_sw_interrupt;
    uint16_t qos_stall_default;
    uint8_t runtime_flags;
} AGXG3PlatformConfig;

void agxg3_read_platform_properties(const AGXG3PropertyReader *reader, AGXG3PlatformConfig *config);
/* Normal G3 controller initialization, without debug boot-arg overrides.
 * Other shared regions are initialized by AGXG3FirmwareSharedMemory. These
 * writes preserve fields untouched by the original normal path.
 */
void agxg3_initialize_platform(void *meta_parameters, void *shared_parameters,
                               void *hardware_parameters, AGXG3PlatformConfig *config);
/* Original platform override following power/performance initialization. */
void agxg3_finish_platform(void *meta_parameters, const AGXG3PlatformConfig *config);

#ifdef __cplusplus
}
#endif
#endif
