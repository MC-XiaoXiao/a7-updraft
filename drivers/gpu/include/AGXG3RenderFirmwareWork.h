#ifndef A7_GPU_AGXG3_RENDER_FIRMWARE_WORK_H
#define A7_GPU_AGXG3_RENDER_FIRMWARE_WORK_H
#include "AGXG3Work.h"
#include "AGXG3Packets.h"
#ifdef __cplusplus
extern "C" {
#endif
/* A7 G3_B0 render register stages51/52. The caller owns record/work storage.
 * Normal stage writes through byte975; standalone stage through byte907. Other
 * record bytes are preserved. Base record assembly and storage ownership are
 * separate; these stages do not submit work or report GPU completion.
 */
void agxg3_render_firmware_registers(void *record, const AGXG3RenderWork *);
void agxg3_render_firmware_standalone_registers(void *record, const AGXG3RenderWork *);
typedef struct {
    uint64_t parameters_gpu;
    uint64_t channel_metadata_gpu;
    uint64_t stream_gpu;
    uint8_t force_address_bit31;
    uint8_t controller_active;
    uint8_t controller_mode;
} AGXG3RenderStreamState;
/* Writer points to an already begun stream slot. Emit preserves its owner;
 * stream also writes the terminator, address and rounded byte backpatches.
 */
void agxg3_render_firmware_emit(AGXG3PacketWriter *, void *record, uint64_t record_gpu,
                               const AGXG3RenderWork *, const AGXG3RenderStreamState *);
void agxg3_render_firmware_standalone_emit(AGXG3PacketWriter *, void *record, uint64_t record_gpu,
                                          const AGXG3RenderWork *, const AGXG3RenderStreamState *);
void agxg3_render_firmware_stream(AGXG3PacketWriter *, void *record, uint64_t record_gpu,
                                 const AGXG3RenderWork *, const AGXG3RenderStreamState *);
void agxg3_render_firmware_standalone_stream(AGXG3PacketWriter *, void *record, uint64_t record_gpu,
                                            const AGXG3RenderWork *, const AGXG3RenderStreamState *);
typedef struct {
    uint64_t stamp_table_a_gpu;
    uint64_t stamp_table_b_gpu;
    uint32_t channel_index;
    uint32_t channel_type;
    uint32_t preferred_dependency_channel;
    uint32_t first_barrier_write;
    uint32_t folded_address;
    uint32_t folded_value;
    uint32_t folded_enabled;
    uint8_t first_submit;
    uint8_t force_address_bit31;
    uint8_t cross_context_stamps;
} AGXG3RenderFirmwareState;
/* Prepare reorders normal dependencies and initializes standalone/fold state.
 * The caller takes one barrier slot for every dependency, including suppressed
 * ones. dependency returns1 only when its record is to be appended. After a
 * normal index0 append the caller saves actual ring.write in first_barrier_write.
 * G3_B0 native slot53 returns0; preserve address/value writes without inventing
 * an enabled hardware fold policy.
 */
void agxg3_render_firmware_prepare_dependencies(AGXG3RenderWork *, AGXG3RenderFirmwareState *, uint32_t ring_write);
int agxg3_render_firmware_dependency(void *record, const AGXG3RenderWork *, AGXG3RenderFirmwareState *,
                                     const uint32_t *channel_contexts, uint32_t index);
/* Nonempty work: assemble complete base record plus B0 register stage. Normal
 * storage needs2224 bytes, standalone1540; stream generation is separate.
 * Increment completionCPU+8 in both branches and work1104's CPU counter only
 * for normal3D. Empty work returns0 without changing counters/state/storage.
 */
int agxg3_render_firmware_build(void *record, const AGXG3RenderWork *, AGXG3RenderFirmwareState *);
#ifdef __cplusplus
}
static_assert(sizeof(AGXG3RenderStreamState) == 32, "source render stream inputs");
static_assert(sizeof(AGXG3RenderFirmwareState) == 48, "source render record/dependency state");
#endif
#endif
