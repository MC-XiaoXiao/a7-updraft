/* Recovered16H88 TA submit31, G3_B0 register50 and program51.
 * abi/17H35/g3-ta-firmware-work-abi.json records exact binary provenance.
 */
#include "AGXG3TAFirmwareWork.h"
#include "AGXG3FirmwareImage.h"
#include <string.h>

static uint32_t read32(const void *p, unsigned offset)
{
    uint32_t v;
    memcpy(&v, (const uint8_t *)p+offset, 4);
    return v;
}
static uint64_t read64(const void *p, unsigned offset)
{
    uint64_t v;
    memcpy(&v, (const uint8_t *)p+offset, 8);
    return v;
}
static void write32(void *p, unsigned offset, uint32_t v)
{
    memcpy((uint8_t *)p+offset, &v, 4);
}
static void write64(void *p, unsigned offset, uint64_t v)
{
    memcpy((uint8_t *)p+offset, &v, 8);
}
static void copy(void *out, unsigned target, const void *in, unsigned source, unsigned bytes)
{
    memcpy((uint8_t *)out+target, (const uint8_t *)in+source, bytes);
}
static uint32_t meta(uint64_t gpu, const AGXG3TAFirmwareState *state)
{
    return agxg3_firmware_meta_address(gpu, 0, state->force_address_bit31);
}

void agxg3_ta_firmware_registers(void *record, const AGXG3TAWork *work)
{
    const uint8_t *w = (const uint8_t *)work;
    write64(record, 40, UINT64_C(0x1e3ce5081e3ce508));
    copy(record, 48, work, 456, 8);
    copy(record, 56, work, 440, 8);
    copy(record, 64, work, 496, 16);
    copy(record, 80, work, 312, 16);
    copy(record, 96, work, 264, 48);
    write64(record, 144, read64(work, 168)&~UINT64_C(15));
    write64(record, 152, read64(work, 256)&~UINT64_C(7));
    write64(record, 160, read64(work, 160)&~UINT64_C(3));
    write32(record, 940, 136);
    write32(record, 944, w[439] | (8u*w[434]) | 2u);
    copy(record, 948, work, 512, 16);
    copy(record, 964, work, 528, 4);
    write32(record, 968, 0x20000);
}

int agxg3_ta_firmware_build(void *record, void *auxiliary, uint32_t *auxiliary_bytes,
                           const AGXG3TAWork *work, AGXG3TAFirmwareState *state)
{
    const uint8_t *w = (const uint8_t *)work;
    *auxiliary_bytes = 0;
    if (read32(work, 48) == 0)
        return 0;
    uint32_t first = state->first_submit;
    state->first_submit = 0;
    if (w[596] == 1 || w[596] == 2) {
        write32(auxiliary, 0, w[596] == 1 ? 6 : 5);
        copy(auxiliary, 4, work, 636, 4);
        copy(auxiliary, 8, work, 536, 4);
        write32(auxiliary, 12, meta(read64(work, 544), state));
        copy(auxiliary, 16, work, w[596] == 1 ? 584 : 588, w[596] == 1 ? 12 : 8);
        *auxiliary_bytes = w[596] == 1 ? 28 : 24;
    }
    write32(record, 0, 0);
    copy(record, 4, work, 636, 4);
    write32(record, 8, 0);
    copy(record, 16, work, 536, 4);
    write32(record, 20, meta(read64(work, 544), state));
    write32(record, 24, meta(read64(work, 552), state));
    write32(record, 1360, read32(work, 632));
    write32(record, 1364, w[640] == 2);
    void *completion = (void *)(uintptr_t)read64(work, 608);
    write32(completion, 8, read32(completion, 8)+1);
    write32(record, 12, meta(read64(work, 600), state));
    write64(record, 28, 0);
    copy(record, 1100, work, 440, 8);
    copy(record, 1108, work, 472, 4);
    copy(record, 1124, work, 644, 8);
    write32(record, 1132, 0);
    copy(record, 1136, work, 176, 16);
    copy(record, 1152, work, 192, 16);
    copy(record, 1168, work, 312, 8);
    memset((uint8_t *)record+1176, 0, 24);
    memset((uint8_t *)record+1272, 0, 32);
    write32(record, 1304, w[408]);
    copy(record, 1308, work, 412, 4);
    uint64_t query = read64(work, 416);
    write32(record, 1376, query ? meta(query, state) : 0);
    query = read64(work, 424);
    write32(record, 1380, query ? meta(query, state) : 0);
    write32(record, 1312, w[432]);
    write32(record, 1316, w[433]);
    write32(record, 1320, w[435]);
    write32(record, 1324, w[436]);
    write32(record, 1328, w[437]);
    write32(record, 1332, meta(state->stamp_table_a_gpu, state)+4u*read32(work, 84));
    write32(record, 1336, meta(state->stamp_table_b_gpu, state)+4u*read32(work, 84));
    copy(record, 1340, work, 80, 4);
    write32(record, 1344, state->channel_index);
    write32(record, 1348, state->channel_type);
    write32(record, 1352, first);
    copy(record, 1356, work, 64, 4);
    write64(record, 1368, 0);
    agxg3_ta_firmware_registers(record, work);
    return 1;
}

static void address_packet(AGXG3PacketWriter *writer, uint32_t opcode, uint64_t address)
{
    *writer->next++ = opcode;
    *writer->next++ = (uint32_t)address&~UINT32_C(15);
    *writer->next++ = (uint32_t)(address>>32);
}

void agxg3_ta_firmware_program(AGXG3PacketWriter *writer, uint64_t first,
                              uint64_t second, uint64_t third)
{
    *writer->next++ = 0x3d0205;
    *writer->next++ = 0x100;
    *writer->next++ = 1;
    address_packet(writer, 2359813, first);
    address_packet(writer, 2392581, third);
    address_packet(writer, 2982405, second);
    const uint32_t registers[] = {0x290000, 0x198000, 0x258000};
    for (unsigned i = 0; i < 3; ++i) {
        *writer->next++ = registers[i]+0x204;
        *writer->next++ = 1;
        *writer->next++ = registers[i]+0xa;
        *writer->next++ = 1;
        *writer->next++ = 0;
    }
}

static void trace_packet(AGXG3PacketWriter *writer, uint32_t opcode,
                          uint32_t identifier, uint32_t trace, uint32_t record)
{
    *writer->next++ = opcode;
    *writer->next++ = identifier;
    *writer->next++ = trace;
    *writer->next++ = record;
}

void agxg3_ta_firmware_emit(AGXG3PacketWriter *writer, void *record, uint64_t record_gpu,
                             const AGXG3TAWork *work, const AGXG3TAFirmwareState *state,
                             const AGXG3TAStreamState *stream)
{
    const uint8_t *w = (const uint8_t *)work;
    uint32_t parameter = meta(stream->parameters_gpu, state)+1828u;
    uint32_t metadata = meta(stream->channel_metadata_gpu, state);
    uint32_t auxiliary = meta(read64(work, 552), state);
    uint32_t address = meta(record_gpu, state);
    uint32_t trace = read32(record, 1356);
    int traced = stream->controller_active && (w[408] || stream->controller_mode != 1);
    if (traced)
        trace_packet(writer, 0x80000020, read32(work, 412), trace, address);
    *writer->next++ = 35;
    *writer->next++ = address+940;
    *writer->next++ = address+40;
    *writer->next++ = auxiliary;
    *writer->next++ = parameter;
    *writer->next++ = metadata;
    *writer->next++ = read32(record, 4);
    const void *completion = (const void *)(uintptr_t)read64(work, 608);
    *writer->next++ = read32(completion, 0);
    *writer->next++ = read32(work, 536);
    *writer->next++ = w[432];
    *writer->next++ = read32(work, 632);
    *writer->next++ = read32(record, 1348);
    *writer->next++ = address+1132;
    *writer->next++ = w[433];
    *writer->next++ = w[435];
    *writer->next++ = w[640] == 2;
    *writer->next++ = trace;
    *writer->next++ = 0x80000018;
    *writer->next++ = address+1368;
    *writer->next++ = address+1376;
    *writer->next++ = address+1376;
    *writer->next++ = trace;
    *writer->next++ = 2049;
    if (traced)
        trace_packet(writer, 32, read32(work, 412), trace, address);
    *writer->next++ = 24;
    *writer->next++ = address+1368;
    *writer->next++ = address+1376;
    *writer->next++ = address+1380;
    *writer->next++ = trace;
    uint32_t *start = writer->next;
    *writer->next++ = 36;
    *writer->next++ = auxiliary;
    *writer->next++ = read32(record, 20);
    *writer->next++ = parameter;
    *writer->next++ = metadata;
    *writer->next++ = read32(record, 4);
    *writer->next++ = w[432];
    *writer->next++ = address+1132;
    *writer->next++ = w[433];
    *writer->next++ = w[435];
    *writer->next++ = trace;
    *writer->next++ = read32(record, 1336);
    *writer->next++ = read32(record, 1340);
    *writer->next++ = (uint32_t)((uintptr_t)writer->base-(uintptr_t)start);
}

void agxg3_ta_firmware_stream(AGXG3PacketWriter *writer, void *record, uint64_t record_gpu,
                             const AGXG3TAWork *work, const AGXG3TAFirmwareState *state,
                             const AGXG3TAStreamState *stream)
{
    agxg3_ta_firmware_emit(writer, record, record_gpu, work, state, stream);
    *writer->next++ = 0x40000017;
    uint32_t bytes = (uint32_t)((uintptr_t)writer->next-(uintptr_t)writer->base);
    write32(record, 1120, (bytes+63u)&~UINT32_C(63));
    write32(record, 1116, meta(stream->stream_gpu, state));
}

uint32_t agxg3_ta_firmware_barriers(void *records, const AGXG3TAWork *work,
                                  const AGXG3TAFirmwareState *state, const uint32_t *contexts)
{
    if (read32(work, 48) == 0)
        return 0;
    uint32_t count = read32(work, 88);
    for (uint32_t i = 0; i < count; ++i)
        agxg3_ta_firmware_barrier((uint8_t *)records+16*i, work, state, contexts, i);
    return count;
}

void agxg3_ta_firmware_barrier(void *record, const AGXG3TAWork *work,
                              const AGXG3TAFirmwareState *state, const uint32_t *contexts, uint32_t i)
{
    uint32_t stamp = read32(work, 92+8*i);
    uint32_t channel = read32(work, 96+8*i);
    uint64_t table = contexts[channel] == read32(work, 636) || !state->cross_context_stamps
                   ? state->stamp_table_b_gpu : state->stamp_table_a_gpu;
    write32(record, 0, 4);
    write32(record, 4, meta(table, state)+4u*channel);
    write32(record, 8, stamp);
    write32(record, 12, read32(work, 64)&0x7fffffff);
}
