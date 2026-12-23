/* Recovered from iPhone6,1 16H88 AGXG3, with an ABI-independent writer.
 * Sources and instruction addresses: abi/16H88/firmware-packets.json.
 * This emits A7 firmware words; submission is owned by the iOS 13 queue.
 */
#include "AGXG3Packets.h"

static void pair(AGXG3PacketWriter *w, uint32_t a, uint32_t b)
{
    *w->next++ = a;
    *w->next++ = b;
}

static void triple(AGXG3PacketWriter *w, uint32_t a, uint64_t b)
{
    *w->next++ = a;
    *w->next++ = (uint32_t)b;
    *w->next++ = (uint32_t)(b >> 32);
}

static uint32_t *length_marker(AGXG3PacketWriter *w, uint32_t header, uint32_t tag)
{
    *w->next++ = header;
    uint32_t *marker = w->next++;
    uint32_t bytes = (uint32_t)((uintptr_t)w->next - (uintptr_t)w->base);
    *marker = (UINT32_C(0x400) - (bytes << 8)) | tag;
    return marker;
}

static void complete_marker(AGXG3PacketWriter *w, uint32_t *marker)
{
    uint32_t bytes = (uint32_t)((uintptr_t)w->next - (uintptr_t)w->base);
    *marker += bytes << 8;
}

static void begin_length(AGXG3PacketWriter *w, uint32_t header)
{
    w->length_word = length_marker(w, header, 0x9f);
}

void agxg3_packet225(AGXG3PacketWriter *w)
{
    pair(w, 0x388204, 0);
}

void agxg3_packet226(AGXG3PacketWriter *w)
{
    pair(w, 0x388204, 1);
    pair(w, 0x298204, 0);
    pair(w, 0x1c8204, 0);
    pair(w, 0x380204, 1);
}

void agxg3_packet229(AGXG3PacketWriter *w, uint32_t value)
{
    pair(w, 0x1d, value);
}

void agxg3_packet232(AGXG3PacketWriter *w, uint32_t value, uint32_t bit, uint32_t enabled)
{
    if (enabled) {
        uint32_t mask = UINT32_C(1) << (bit & 31);
        pair(w, 0x1730204, 1);
        pair(w, 0x0f, value);
        triple(w, 0x10080015, (uint64_t)(int64_t)(int32_t)mask);
        pair(w, 0x0d, value);
    }
}

void agxg3_packet233(AGXG3PacketWriter *w, uint32_t value, uint32_t bit, uint32_t enabled)
{
    if (enabled) {
        uint32_t mask = ~(UINT32_C(1) << (bit & 31));
        pair(w, 0x0f, value);
        triple(w, 0x10000015, (uint64_t)(int64_t)(int32_t)mask);
        pair(w, 0x0d, value);
        /* This length marker is completed in this operation, unlike slot 250. */
        uint32_t *saved = w->length_word;
        begin_length(w, 0x80000014);
        pair(w, 0x1730204, 0);
        agxg3_packet251(w);
        w->length_word = saved;
    }
}

void agxg3_packet240(AGXG3PacketWriter *w, uint32_t value)
{
    *w->next++ = UINT32_C(0x80000029) | (value << 29);
}

static void packet234_or_235(AGXG3PacketWriter *w, uint32_t address, uint32_t command)
{
    pair(w, 0x0f, address + UINT32_C(0x734));
    uint32_t *marker = length_marker(w, 0x80000014, 0x9f);
    *w->next++ = UINT32_C(0x80fe001a);
    *w->next++ = command;
    *w->next++ = UINT32_C(0x1241003);
    complete_marker(w, marker);
}

void agxg3_packet234(AGXG3PacketWriter *w, uint32_t address)
{
    packet234_or_235(w, address, 0x1240007);
}

void agxg3_packet235(AGXG3PacketWriter *w, uint32_t address)
{
    packet234_or_235(w, address, 0x1242007);
}

void agxg3_packet236(AGXG3PacketWriter *w, uint32_t first_address, uint32_t second_address)
{
    pair(w, 0x0f, first_address + UINT32_C(0x734));
    uint32_t *outer = length_marker(w, 0x80000014, 0x9f);
    pair(w, 0x0f, second_address + UINT32_C(0x728));
    uint32_t *inner = length_marker(w, 0x14, 0x9f);
    *w->next++ = UINT32_C(0x1242007);
    *w->next++ = UINT32_C(0x1241003);
    complete_marker(w, inner);
    complete_marker(w, outer);
}

void agxg3_packet237(AGXG3PacketWriter *w, uint32_t first_address, uint32_t second_address)
{
    pair(w, 0x0f, first_address + UINT32_C(0x728));
    uint32_t *first = length_marker(w, 0x14, 0x9f);
    *w->next++ = UINT32_C(0x80fe001a);
    *w->next++ = UINT32_C(0x1240007);
    *w->next++ = UINT32_C(0x1241003);
    uint32_t *branch = w->next++;
    uint32_t bytes = (uint32_t)((uintptr_t)w->next - (uintptr_t)w->base);
    *branch = (UINT32_C(0x400) - (bytes << 8)) | UINT32_C(0x1f);
    complete_marker(w, first);
    pair(w, 0x0f, second_address + UINT32_C(0x728));
    uint32_t *second = length_marker(w, 0x14, 0x9f);
    *w->next++ = UINT32_C(0x80fe001a);
    *w->next++ = UINT32_C(0x1242007);
    *w->next++ = UINT32_C(0x1241003);
    complete_marker(w, second);
    complete_marker(w, branch);
}

void agxg3_packet238(AGXG3PacketWriter *w, uint32_t first_address, uint32_t second_address)
{
    pair(w, 0x0f, second_address + UINT32_C(0x734));
    uint32_t *outer = length_marker(w, 0x80000014, 0x9f);
    pair(w, 0x0f, first_address + UINT32_C(0x728));
    uint32_t *inner = length_marker(w, 0x14, 0x9f);
    *w->next++ = UINT32_C(0x1240007);
    *w->next++ = UINT32_C(0x1241003);
    complete_marker(w, inner);
    complete_marker(w, outer);
}

void agxg3_packet241(AGXG3PacketWriter *w, uint32_t value)
{
    *w->next++ = UINT32_C(0x29) | ((value & 3) << 29);
}

void agxg3_packet250(AGXG3PacketWriter *w, uint64_t address, uint64_t mask, uint32_t field)
{
    uint32_t bits = (field & 0xff) << 6;
    triple(w, UINT32_C(0x50020011) | bits, address);
    pair(w, 0xa0000013, 0);
    triple(w, UINT32_C(0x40020011) | bits, address);
    triple(w, 0x10000015, UINT64_C(0x000000fffffffffc));
    if (mask)
        triple(w, 0x10100015, mask);
    begin_length(w, 0x14);
}

void agxg3_packet251(AGXG3PacketWriter *w)
{
    complete_marker(w, w->length_word);
    w->length_word = 0;
}

void agxg3_packet252(AGXG3PacketWriter *w)
{
    triple(w, 0x0104000a, UINT64_C(0x0000000800000008));
}

void agxg3_packet256(AGXG3PacketWriter *w)
{
    triple(w, 0x00100205, 0x8000);
    *w->next++ = 0x0010000b;
    *w->next++ = 0x8000;
    *w->next++ = 0;
    *w->next++ = 0x8000;
    *w->next++ = 0;
    triple(w, 0x00100205, 0);
    *w->next++ = 0x0010000b;
    *w->next++ = 0x8000;
    *w->next++ = 0;
    *w->next++ = 0;
    *w->next++ = 0;
}
