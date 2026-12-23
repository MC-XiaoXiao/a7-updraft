/* Full16H88 compute submit31/register50/stream49 on caller-owned storage.
 * Binary provenance: abi/17H35/g3-cl-firmware-work-abi.json.
 */
#include "AGXG3CLFirmwareWork.h"
#include "AGXG3FirmwareImage.h"
#include <string.h>

static uint32_t read32(const void *p, unsigned off)
{
    uint32_t value;
    memcpy(&value, (const uint8_t *)p + off, sizeof(value));
    return value;
}
static uint64_t read64(const void *p, unsigned off)
{
    uint64_t value;
    memcpy(&value, (const uint8_t *)p + off, sizeof(value));
    return value;
}
static void write32(void *p, unsigned off, uint32_t value)
{
    memcpy((uint8_t *)p + off, &value, sizeof(value));
}
static void write64(void *p, unsigned off, uint64_t value)
{
    memcpy((uint8_t *)p + off, &value, sizeof(value));
}
static void copy(void *out, unsigned target, const void *in, unsigned source, unsigned bytes)
{
    memcpy((uint8_t *)out + target, (const uint8_t *)in + source, bytes);
}
static uint32_t meta(uint64_t gpu, const AGXG3CLFirmwareState *state)
{
    return agxg3_firmware_meta_address(gpu, 0, state->force_address_bit31);
}

int agxg3_cl_firmware_build(void *record, const AGXG3CLWork *work, AGXG3CLFirmwareState *state)
{
    if (!read32(work, 48))
        return 0;
    uint32_t first = state->first_submit;
    state->first_submit = 0;
    write64(record, 0, 3);
    copy(record, 8, work, 344, 4);
    copy(record, 636, work, 340, 4);
    void *completion = (void *)(uintptr_t)read64(work, 312);
    write32(completion, 8, read32(completion, 8) + 1);
    write32(record, 12, meta(read64(work, 304), state));
    write64(record, 16, 0);
    copy(record, 464, work, 288, 8);
    copy(record, 472, work, 296, 4);
    copy(record, 480, work, 300, 4);
    copy(record, 500, work, 168, 8);
    copy(record, 508, work, 176, 8);
    copy(record, 548, work, 200, 8);
    write32(record, 556, (uint32_t)read64(work, 208));
    copy(record, 564, work, 216, 8);
    write32(record, 572, (uint32_t)read64(work, 224));
    copy(record, 580, work, 232, 8);
    write32(record, 588, (uint32_t)read64(work, 240));
    copy(record, 532, work, 248, 16);
    copy(record, 516, work, 184, 16);
    write32(record, 496, 0);
    copy(record, 596, work, 264, 8);
    uint64_t query = read64(work, 272);
    write32(record, 648, query ? meta(query, state) : 0);
    query = read64(work, 280);
    write32(record, 652, query ? meta(query, state) : 0);
    copy(record, 604, work, 336, 3);
    write64(record, 640, 0);
    write32(record, 608, meta(state->stamp_table_a_gpu, state) + 4u*read32(work, 84));
    write32(record, 612, meta(state->stamp_table_b_gpu, state) + 4u*read32(work, 84));
    copy(record, 616, work, 80, 4);
    write32(record, 620, state->channel_index);
    write32(record, 624, state->channel_type);
    write32(record, 628, first);
    copy(record, 632, work, 64, 4);
    // Exact G3_B0 virtual50 register subset; all other bytes are preserved.
    copy(record, 104, work, 248, 8);
    copy(record, 112, work, 216, 8);
    copy(record, 120, work, 160, 8);
    write32(record, 24, (uint32_t)read64(work, 224));
    return 1;
}

void agxg3_cl_firmware_barrier(void *record, const AGXG3CLWork *work,
    const AGXG3CLFirmwareState *state, const uint32_t *contexts, uint32_t index)
{
    uint32_t channel = read32(work, 96 + 8u*index);
    uint64_t table = contexts[channel] == read32(work, 344) || !state->cross_context_stamps
        ? state->stamp_table_b_gpu : state->stamp_table_a_gpu;
    write32(record, 0, 4);
    write32(record, 4, meta(table, state) + 4u*channel);
    copy(record, 8, work, 92 + 8u*index, 4);
    write32(record, 12, read32(work, 64) & 0x7fffffff);
}

static void trace_packet(AGXG3PacketWriter *writer, uint32_t opcode,
    uint32_t identifier, uint32_t trace, uint32_t address)
{
    *writer->next++ = opcode;
    *writer->next++ = identifier;
    *writer->next++ = trace;
    *writer->next++ = address;
}

void agxg3_cl_firmware_emit(AGXG3PacketWriter *writer, void *record, uint64_t record_gpu,
    const AGXG3CLWork *work, const AGXG3CLFirmwareState *state, const AGXG3CLStreamState *stream)
{
    const uint8_t *w = (const uint8_t *)work;
    uint32_t parameter = meta(stream->parameters_gpu, state) + 1824u;
    uint32_t metadata = meta(stream->channel_metadata_gpu, state);
    uint32_t address = meta(record_gpu, state);
    uint32_t trace = read32(record, 632);
    int traced = stream->controller_active && (read32(work, 264) || stream->controller_mode != 1);
    if (traced)
        trace_packet(writer, 0xc0000020, read32(work, 268), trace, address);
    *writer->next++ = 50;
    *writer->next++ = address + 24;
    *writer->next++ = address + 104;
    *writer->next++ = parameter;
    *writer->next++ = metadata;
    *writer->next++ = read32(record, 8);
    const void *completion = (const void *)(uintptr_t)read64(work, 312);
    *writer->next++ = read32(completion, 0);
    *writer->next++ = read32(work, 340);
    *writer->next++ = read32(record, 624);
    *writer->next++ = address + 496;
    *writer->next++ = w[337];
    *writer->next++ = 0;
    *writer->next++ = trace;
    *writer->next++ = 0x80000018;
    *writer->next++ = address + 640;
    *writer->next++ = address + 648;
    *writer->next++ = address + 648;
    *writer->next++ = trace;
    // G3_B0 virtual54 and literal pair717aeb0.
    *writer->next++ = 0x101;
    *writer->next++ = 0x4a000a;
    *writer->next++ = 1;
    *writer->next++ = 1;
    if (traced)
        trace_packet(writer, 0x40000020, read32(work, 268), trace, address);
    *writer->next++ = 24;
    *writer->next++ = address + 640;
    *writer->next++ = address + 648;
    *writer->next++ = address + 652;
    *writer->next++ = trace;
    uint32_t *start = writer->next;
    *writer->next++ = 51;
    *writer->next++ = parameter;
    *writer->next++ = metadata;
    *writer->next++ = read32(record, 8);
    *writer->next++ = address + 496;
    *writer->next++ = w[337];
    *writer->next++ = 0;
    *writer->next++ = trace;
    *writer->next++ = read32(record, 612);
    *writer->next++ = read32(record, 616);
    *writer->next++ = (uint32_t)((uintptr_t)writer->base - (uintptr_t)start);
}

void agxg3_cl_firmware_stream(AGXG3PacketWriter *writer, void *record, uint64_t record_gpu,
    const AGXG3CLWork *work, const AGXG3CLFirmwareState *state, const AGXG3CLStreamState *stream)
{
    agxg3_cl_firmware_emit(writer, record, record_gpu, work, state, stream);
    *writer->next++ = 0x40000017;
    uint32_t bytes = (uint32_t)((uintptr_t)writer->next - (uintptr_t)writer->base);
    write32(record, 488, meta(stream->stream_gpu, state));
    write32(record, 492, (bytes + 63u) & ~63u);
}
