#ifndef A7_GPU_AGXG3_PACKETS_H
#define A7_GPU_AGXG3_PACKETS_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Internal firmware stream writer. These are not IOUserClient selectors.
 * The numeric suffix records the source AGXAcceleratorG3_B0 virtual slot.
 * Storage belongs to the caller; append operations advance next in words.
 */
typedef struct {
    uint32_t *base;
    uint32_t *next;
    uint32_t *length_word;
} AGXG3PacketWriter;

void agxg3_packet225(AGXG3PacketWriter *writer);
void agxg3_packet226(AGXG3PacketWriter *writer);
void agxg3_packet229(AGXG3PacketWriter *writer, uint32_t value);
void agxg3_packet232(AGXG3PacketWriter *writer, uint32_t value, uint32_t bit, uint32_t enabled);
void agxg3_packet233(AGXG3PacketWriter *writer, uint32_t value, uint32_t bit, uint32_t enabled);
/* Addresses are the outputs of the firmware address translator, rather than
 * pointers to a donor AGXFirmware object. The stream stores their low 32 bits.
 */
void agxg3_packet234(AGXG3PacketWriter *writer, uint32_t address);
void agxg3_packet235(AGXG3PacketWriter *writer, uint32_t address);
void agxg3_packet236(AGXG3PacketWriter *writer, uint32_t first_address, uint32_t second_address);
void agxg3_packet237(AGXG3PacketWriter *writer, uint32_t first_address, uint32_t second_address);
void agxg3_packet238(AGXG3PacketWriter *writer, uint32_t first_address, uint32_t second_address);
void agxg3_packet240(AGXG3PacketWriter *writer, uint32_t value);
void agxg3_packet241(AGXG3PacketWriter *writer, uint32_t value);
void agxg3_packet250(AGXG3PacketWriter *writer, uint64_t address, uint64_t mask, uint32_t field);
void agxg3_packet251(AGXG3PacketWriter *writer);
void agxg3_packet252(AGXG3PacketWriter *writer);
void agxg3_packet256(AGXG3PacketWriter *writer);

#ifdef __cplusplus
}
#endif
#endif
