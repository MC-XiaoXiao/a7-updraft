#ifndef A7_GPU_AGXG3_TA_FIRMWARE_WORK_H
#define A7_GPU_AGXG3_TA_FIRMWARE_WORK_H
#include "AGXG3Work.h"
#include "AGXG3Packets.h"
#ifdef __cplusplus
extern "C" {
#endif

/* Caller owns mapped record storage and serializes its channel. These are A7
 * firmware data, independent of the iOS13 FIFO object's private layout.
 */
typedef struct {
    uint64_t stamp_table_a_gpu;
    uint64_t stamp_table_b_gpu;
    uint32_t channel_index;
    uint32_t channel_type;
    uint8_t first_submit;
    uint8_t force_address_bit31;
    uint8_t cross_context_stamps;
} AGXG3TAFirmwareState;

typedef struct {
    uint64_t parameters_gpu;
    uint64_t channel_metadata_gpu;
    uint64_t stream_gpu;
    uint8_t controller_active;
    uint8_t controller_mode;
} AGXG3TAStreamState;

/* record:1384 bytes; auxiliary:28 bytes. Returns0 for the original empty-work
 * path, otherwise1. Only native-written bytes are changed. completionCPU+8
 * is incremented on a nonempty work, as in the original submission method.
 */
int agxg3_ta_firmware_build(void *record, void *auxiliary, uint32_t *auxiliary_bytes,
                           const AGXG3TAWork *, AGXG3TAFirmwareState *);
void agxg3_ta_firmware_registers(void *record, const AGXG3TAWork *);
/* Opcode4 barrier records precede main/auxiliary records. channel_contexts
 * is the accelerator's current context-id table; output entries are16 bytes.
 */
uint32_t agxg3_ta_firmware_barriers(void *records, const AGXG3TAWork *,
                                  const AGXG3TAFirmwareState *, const uint32_t *channel_contexts);
void agxg3_ta_firmware_barrier(void *record, const AGXG3TAWork *,
                              const AGXG3TAFirmwareState *, const uint32_t *channel_contexts,
                              uint32_t index);
/* A begun stream slot supplies writer.base/next and stream_gpu. Emits native
 * builder49, terminator and its record backpatches. Record storage is already
 * populated by build(); record_gpu is its device address.
 */
void agxg3_ta_firmware_stream(AGXG3PacketWriter *, void *record, uint64_t record_gpu,
                             const AGXG3TAWork *, const AGXG3TAFirmwareState *,
                             const AGXG3TAStreamState *);
/* Same builder49 words before stream finish; the mapped stream owner commits
 * writer.next, emits the terminator and supplies its native mapping address.
 */
void agxg3_ta_firmware_emit(AGXG3PacketWriter *, void *record, uint64_t record_gpu,
                           const AGXG3TAWork *, const AGXG3TAFirmwareState *,
                           const AGXG3TAStreamState *);
/* G3_B0 TA virtual51 emits this short register program into caller storage. */
void agxg3_ta_firmware_program(AGXG3PacketWriter *, uint64_t first,
                              uint64_t second, uint64_t third);
#ifdef __cplusplus
}
#endif
#endif
