/* Complete16H88 G3_B0 render record/dependency/register/stream stages; retained13 logging API.
 * Exact native ranges and hashes: abi/17H35/g3-render-firmware-work-abi.json.
 */
#include "AGXG3RenderFirmwareWork.h"
#include "AGXG3FirmwareImage.h"
#include <IOKit/IOLib.h>
#include <string.h>

static uint32_t read32(const void *p, unsigned offset)
{
    uint32_t v;
    memcpy(&v, static_cast<const uint8_t *>(p)+offset, 4);
    return v;
}
static uint64_t read64(const void *p, unsigned offset)
{
    uint64_t v;
    memcpy(&v, static_cast<const uint8_t *>(p)+offset, 8);
    return v;
}
template <typename T> static void write(void *p, unsigned offset, T value)
{
    memcpy(static_cast<uint8_t *>(p)+offset, &value, sizeof(value));
}
static void copy(void *out, unsigned target, const void *in, unsigned source, unsigned bytes)
{
    memcpy(static_cast<uint8_t *>(out)+target, static_cast<const uint8_t *>(in)+source, bytes);
}
static uint32_t partitions(uint32_t pixelWidth, uint32_t word1008)
{
    uint32_t shift, bit;
    if (pixelWidth == 2) {
        shift = 6;
        bit = 0;
    } else if (pixelWidth == 4) {
        shift = (word1008 & 3) ? 2 : 6;
        bit = 1;
    } else {
        IOLog("AGXk: getNumberOfPartitions: *** Unknown pixel width!\n");
        shift = bit = 0;
    }
    return ((UINT32_C(0xfffffff8) << shift) | bit) ^ UINT32_C(0xfffffffc);
}

void agxg3_render_firmware_registers(void *record, const AGXG3RenderWork *work)
{
    auto w = reinterpret_cast<const uint8_t *>(work);
    copy(record, 96, work, 992, 8);
    write(record, 104, read64(work, 176)&~UINT64_C(3));
    write(record, 112, read64(work, 168)&~UINT64_C(3));
    write(record, 120, read64(work, 184)&~UINT64_C(15));
    copy(record, 128, work, 568, 8);
    copy(record, 136, work, 584, 16);
    copy(record, 152, work, 608, 16);
    write(record, 168, read64(work, 1000)>>2);
    copy(record, 176, work, 472, 8);
    copy(record, 184, work, 528, 8);
    copy(record, 192, work, 488, 16);
    uint32_t word1008 = read32(work, 1008);
    write(record, 208, uint64_t(word1008));
    copy(record, 936, work, 1016, 4);
    copy(record, 940, work, 800, 8);
    write(record, 952, uint32_t(31));
    copy(record, 956, work, 764, 4);
    copy(record, 960, work, 760, 4);
    copy(record, 964, work, 768, 4);
    write(record, 968, read32(work, 952) | (uint32_t(w[957])<<17) |
          (uint32_t(w[964])<<18) | (uint32_t(w[956] == 0)<<12) | UINT32_C(0x10000));
    write(record, 972, partitions(read32(work, 156), word1008));
    copy(record, 216, work, 216, 128);
}

void agxg3_render_firmware_standalone_registers(void *record, const AGXG3RenderWork *work)
{
    auto w = reinterpret_cast<const uint8_t *>(work);
    uint64_t word848 = read64(work, 848);
    write(record, 24, word848&~UINT64_C(3));
    copy(record, 32, work, 992, 8);
    write(record, 40, read64(work, 176)&~UINT64_C(3));
    write(record, 48, read64(work, 168)&~UINT64_C(3));
    write(record, 56, uint64_t(0));
    copy(record, 64, work, 568, 8);
    copy(record, 72, work, 584, 16);
    copy(record, 88, work, 608, 16);
    copy(record, 104, work, 472, 8);
    copy(record, 112, work, 528, 8);
    copy(record, 120, work, 488, 16);
    uint32_t word1008 = read32(work, 1008);
    write(record, 136, uint64_t(word1008));
    write(record, 864, uint32_t(word848 ? 2 : 3));
    copy(record, 868, work, 1012, 8);
    copy(record, 876, work, 800, 8);
    write(record, 884, uint32_t(31));
    copy(record, 888, work, 764, 4);
    copy(record, 892, work, 760, 4);
    copy(record, 896, work, 768, 4);
    write(record, 900, read32(work, 952) | (uint32_t(w[964])<<18) |
          (uint32_t(w[956] == 0)<<12) | UINT32_C(0x30000));
    write(record, 904, partitions(read32(work, 156), word1008));
    copy(record, 144, work, 216, 128);
}

static uint32_t meta(uint64_t gpu, const AGXG3RenderStreamState *state)
{
    return agxg3_firmware_meta_address(gpu, 0, state->force_address_bit31);
}
template <size_t N> static void packet(AGXG3PacketWriter *writer, const uint32_t (&words)[N])
{
    for (auto word : words)
        *writer->next++ = word;
}

static void interlude(AGXG3PacketWriter *writer, uint32_t parameters)
{
    packet(writer, {513, 0x138204, 16, 15, parameters+1828, 20, 0x109f,
                    0x104000a, 31, 31, 16023560, 0x10000015, 4, 0, 20, 0x109f,
                    0x13000a, 0x4000, 0x4000, 0x138204, 0x4000});
    agxg3_packet252(writer);
}
static bool traced(const AGXG3RenderWork *work, const AGXG3RenderStreamState *state)
{
    return state->controller_active &&
        (reinterpret_cast<const uint8_t *>(work)[928] || state->controller_mode != 1);
}
static void trace(AGXG3PacketWriter *writer, uint32_t opcode, const AGXG3RenderWork *work,
                   uint32_t identifier, uint32_t record)
{
    packet(writer, {opcode, read32(work, 932), identifier, record});
}

void agxg3_render_firmware_emit(AGXG3PacketWriter *writer, void *record, uint64_t recordGPU,
    const AGXG3RenderWork *work, const AGXG3RenderStreamState *state)
{
    auto w = reinterpret_cast<const uint8_t *>(work);
    uint32_t parameters = meta(state->parameters_gpu, state);
    uint32_t metadata = meta(state->channel_metadata_gpu, state);
    uint32_t auxiliary = meta(read64(work, 1072), state);
    uint32_t object = meta(read64(work, 1064), state);
    uint32_t address = meta(recordGPU, state);
    uint32_t identifier = read32(record, 2184);
    if (traced(work, state))
        trace(writer, 0xa0000020, work, identifier, address);
    uint32_t completion = read32(reinterpret_cast<const void *>(read64(work, 1120)), 0);
    packet(writer, {37, address+936, address+96, auxiliary, parameters+1828,
                    address+2008, address+2012, address+2144, metadata, address,
                    read32(record, 4), completion, read32(work, 1056), w[965],
                    read32(work, 1148), read32(record, 2176), address+1728, address+2196,
                    w[961], w[963], w[966], w[967], uint32_t(w[1144] == 2), identifier});
    packet(writer, {0x80000018, address+2208, address+2216, address+2216, identifier});
    interlude(writer, parameters);
    if (traced(work, state))
        trace(writer, 0x20000020, work, identifier, address);
    packet(writer, {24, address+2208, address+2216, address+2220, identifier});
    uint32_t enabled = w[921] ? 0 : uint32_t(w[923]^1);
    uint64_t value = read64(record, 2164);
    uint32_t *start = writer->next;
    packet(writer, {38, identifier, uint32_t(value), uint32_t(value>>32), auxiliary, object,
                    enabled, parameters+1828, address+2144, address+2008, metadata, address,
                    read32(record, 4), address+1728, uint32_t(read64(work, 184) != 0),
                    w[961], w[963], uint32_t(reinterpret_cast<uintptr_t>(writer->base)-reinterpret_cast<uintptr_t>(start))});
}

void agxg3_render_firmware_standalone_emit(AGXG3PacketWriter *writer, void *record, uint64_t recordGPU,
    const AGXG3RenderWork *work, const AGXG3RenderStreamState *state)
{
    auto w = reinterpret_cast<const uint8_t *>(work);
    uint32_t parameters = meta(state->parameters_gpu, state);
    uint32_t metadata = meta(state->channel_metadata_gpu, state);
    uint32_t address = meta(recordGPU, state);
    uint32_t identifier = read32(record, 1488);
    if (traced(work, state))
        trace(writer, 0xa0000020, work, identifier, address);
    uint32_t completion = read32(reinterpret_cast<const void *>(read64(work, 1120)), 0);
    packet(writer, {39, address+864, address+24, 0, parameters+1828, metadata,
                    read32(record, 4), completion, w[960], read32(work, 1148),
                    read32(record, 1480), address+1184, address+1500, identifier});
    packet(writer, {0x80000018, address+1520, address+1532, address+1532, identifier});
    interlude(writer, parameters);
    if (traced(work, state))
        trace(writer, 0x20000020, work, identifier, address);
    packet(writer, {24, address+1520, address+1532, address+1536, identifier});
    uint64_t value = read64(record, 1468);
    uint32_t *start = writer->next;
    packet(writer, {40, parameters+1828, metadata, read32(record, 4), w[960], address+1184,
                    w[961], identifier, uint32_t(value), uint32_t(value>>32),
                    uint32_t(reinterpret_cast<uintptr_t>(writer->base)-reinterpret_cast<uintptr_t>(start))});
}

static void finish(AGXG3PacketWriter *writer, void *record, const AGXG3RenderStreamState *state,
                     unsigned addressOffset, unsigned bytesOffset)
{
    *writer->next++ = 0x40000017;
    uint32_t bytes = uint32_t(reinterpret_cast<uintptr_t>(writer->next)-reinterpret_cast<uintptr_t>(writer->base));
    write(record, bytesOffset, (bytes+63u)&~UINT32_C(63));
    write(record, addressOffset, meta(state->stream_gpu, state));
}
void agxg3_render_firmware_stream(AGXG3PacketWriter *writer, void *record, uint64_t recordGPU,
    const AGXG3RenderWork *work, const AGXG3RenderStreamState *state)
{
    agxg3_render_firmware_emit(writer, record, recordGPU, work, state);
    finish(writer, record, state, 12, 16);
}
void agxg3_render_firmware_standalone_stream(AGXG3PacketWriter *writer, void *record, uint64_t recordGPU,
    const AGXG3RenderWork *work, const AGXG3RenderStreamState *state)
{
    agxg3_render_firmware_standalone_emit(writer, record, recordGPU, work, state);
    finish(writer, record, state, 1176, 1180);
}

static uint32_t meta(uint64_t gpu, const AGXG3RenderFirmwareState *state)
{
    return agxg3_firmware_meta_address(gpu, 0, state->force_address_bit31);
}
void agxg3_render_firmware_prepare_dependencies(AGXG3RenderWork *work,
    AGXG3RenderFirmwareState *state, uint32_t ringWrite)
{
    if (!read32(work, 48))
        return;
    state->folded_address = state->folded_value = state->folded_enabled = 0;
    auto w = reinterpret_cast<uint8_t *>(work);
    if (w[840]) {
        state->first_barrier_write = ringWrite;
        if (w[856]) {
            state->folded_value = read32(work, 80)-1u;
            state->folded_address = meta(state->stamp_table_b_gpu, state)+4u*read32(work, 84);
        }
    } else {
        uint32_t count = read32(work, 88);
        for (uint32_t i = 0; i < count; ++i) {
            if (read32(work, 96+8*i) != state->preferred_dependency_channel)
                continue;
            if (i) {
                uint64_t first = read64(work, 92);
                write(work, 92, read64(work, 92+8*i));
                write(work, 92+8*i, first);
            }
            break;
        }
    }
}

int agxg3_render_firmware_dependency(void *record, const AGXG3RenderWork *work,
    AGXG3RenderFirmwareState *state, const uint32_t *contexts, uint32_t index)
{
    uint32_t stamp = read32(work, 92+8*index);
    uint32_t channel = read32(work, 96+8*index);
    if (state->folded_enabled || state->channel_index != channel) {
        uint64_t table = contexts[channel] == read32(work, 1152) || !state->cross_context_stamps
                       ? state->stamp_table_b_gpu : state->stamp_table_a_gpu;
        write(record, 0, uint32_t(4));
        write(record, 4, meta(table, state)+4u*channel);
        write(record, 8, stamp);
        write(record, 12, read32(work, 64)&UINT32_C(0x7fffffff));
        return 1;
    }
    if (read32(work, 80) == stamp+1u) {
        state->folded_address = meta(state->stamp_table_b_gpu, state)+4u*channel;
        state->folded_value = stamp;
    }
    state->folded_enabled = 0;
    return 0;
}

int agxg3_render_firmware_build(void *record, const AGXG3RenderWork *work, AGXG3RenderFirmwareState *state)
{
    auto w = reinterpret_cast<const uint8_t *>(work);
    if (!read32(work, 48))
        return 0;
    uint32_t first = state->first_submit;
    state->first_submit = 0;
    auto completion = reinterpret_cast<void *>(read64(work, 1120));
    write(completion, 8, read32(completion, 8)+1u);
    write(record, 0, uint32_t(w[840] ? 2 : 1));
    copy(record, 4, work, 1152, 4);
    if (w[840]) {
        copy(record, 1492, work, 1148, 4);
        write(record, 1496, uint32_t(0));
        write(record, 1500, state->folded_address);
        write(record, 1504, state->folded_value);
        write(record, 1508, state->folded_enabled);
        write(record, 12, uint64_t(0));
        write(record, 8, meta(read64(work, 1112), state));
        copy(record, 1152, work, 1008, 4);
        copy(record, 1104, work, 472, 48);
        copy(record, 1156, work, 156, 4);
        copy(record, 1160, work, 808, 8);
        copy(record, 1168, work, 824, 4);
        write(record, 1520, uint64_t(0));
        memset(static_cast<uint8_t *>(record)+1184, 0, 280);
        write(record, 1512, uint32_t(w[928]));
        copy(record, 1516, work, 932, 4);
        uint64_t query = read64(work, 936);
        write(record, 1532, query ? meta(query, state) : 0);
        query = read64(work, 944);
        write(record, 1536, query ? meta(query, state) : 0);
        write(record, 1528, uint32_t(w[960]));
        write(record, 1464, meta(state->stamp_table_a_gpu, state)+4u*read32(work, 84));
        write(record, 1468, meta(state->stamp_table_b_gpu, state)+4u*read32(work, 84));
        copy(record, 1472, work, 80, 4);
        write(record, 1476, state->channel_index);
        write(record, 1480, state->channel_type);
        write(record, 1484, first);
        copy(record, 1488, work, 64, 4);
        agxg3_render_firmware_standalone_registers(record, work);
    } else {
        copy(record, 2188, work, 1148, 4);
        write(record, 2192, uint32_t(w[1144] == 2));
        write(record, 2024, uint32_t(w[965]));
        write(record, 2016, uint32_t(0));
        write(record, 2196, state->folded_address);
        write(record, 2200, state->folded_value);
        write(record, 2204, state->folded_enabled);
        write(record, 20, meta(read64(work, 1112), state));
        write(record, 24, meta(read64(work, 1064), state));
        write(record, 28, meta(read64(work, 1072), state));
        auto counter = reinterpret_cast<void *>(read64(work, 1104));
        write(counter, 0, read32(counter, 0)+1u);
        struct Field { uint16_t target, source, bytes; };
        static const Field fields[] = {
            {32,976,8},{56,1000,4},{48,1008,4},{40,992,8},{52,1016,4},{60,1024,24},
            {1192,176,8},{1176,168,8},{1208,184,8},{1216,216,360},{1576,584,24},
            {1600,672,8},{1608,608,16},{1640,752,8},{1648,760,48},{1696,156,4},
            {1624,736,16},{1704,808,8},{1712,824,4},{1720,576,8},
            {2028,864,8},{2044,872,8},{2060,880,8},{2076,888,32},{2128,932,4}
        };
        for (auto field : fields)
            copy(record, field.target, work, field.source, field.bytes);
        write(record, 88, uint64_t(0));
        memset(static_cast<uint8_t *>(record)+1728, 0, 288);
        write(record, 2020, uint32_t(w[956]));
        for (unsigned i = 0; i < 4; ++i)
            write(record, 2108+4*i, uint32_t(w[920+i]));
        write(record, 2124, uint32_t(w[928]));
        uint64_t query = read64(work, 936);
        write(record, 2216, query ? meta(query, state) : 0);
        query = read64(work, 944);
        write(record, 2220, query ? meta(query, state) : 0);
        write(record, 2160, meta(state->stamp_table_a_gpu, state)+4u*read32(work, 84));
        write(record, 2164, meta(state->stamp_table_b_gpu, state)+4u*read32(work, 84));
        copy(record, 2168, work, 80, 4);
        write(record, 2172, state->channel_index);
        write(record, 2176, state->channel_type);
        write(record, 2180, first);
        write(record, 2208, uint64_t(0));
        for (unsigned i = 0; i < 7; ++i)
            write(record, 2132+4*i, uint32_t(w[957+i]));
        copy(record, 2184, work, 64, 4);
        agxg3_render_firmware_registers(record, work);
    }
    return 1;
}
