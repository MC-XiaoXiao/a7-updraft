#ifndef A7_GPU_CL_FIRMWARE_WORK_H
#define A7_GPU_CL_FIRMWARE_WORK_H
#include "AGXG3Work.h"
#include "AGXG3Packets.h"
#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    uint64_t stamp_table_a_gpu, stamp_table_b_gpu;
    uint32_t channel_index, channel_type;
    uint8_t first_submit, force_address_bit31, cross_context_stamps;
} AGXG3CLFirmwareState;
typedef struct {
    uint64_t parameters_gpu, channel_metadata_gpu, stream_gpu;
    uint8_t controller_active, controller_mode;
} AGXG3CLStreamState;

/* Complete G3 compute record656, dependency16 and builder49. The caller
 * owns/prepares storage and the work's CPU completion record, as for TA/3D.
 * Parameters are the separate CLParameters mapping (old firmware600).
 */
int agxg3_cl_firmware_build(void *record, const AGXG3CLWork *, AGXG3CLFirmwareState *);
void agxg3_cl_firmware_barrier(void *record, const AGXG3CLWork *,
    const AGXG3CLFirmwareState *, const uint32_t *channel_contexts, uint32_t index);
void agxg3_cl_firmware_emit(AGXG3PacketWriter *, void *record, uint64_t record_gpu,
    const AGXG3CLWork *, const AGXG3CLFirmwareState *, const AGXG3CLStreamState *);
void agxg3_cl_firmware_stream(AGXG3PacketWriter *, void *record, uint64_t record_gpu,
    const AGXG3CLWork *, const AGXG3CLFirmwareState *, const AGXG3CLStreamState *);

#ifdef __cplusplus
}
#endif
#endif
