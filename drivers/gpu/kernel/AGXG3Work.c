/* A7 work-image reconstruction. Binary provenance and exact write ranges:
 * abi/17H35/g3-work-abi.json. Public IOKit objects remain on the iOS13 ABI.
 */
#include "AGXG3Work.h"
#include <string.h>

typedef struct { uint16_t target, source, bytes; } Field;
static void copy_fields(void *target, const void *source, const Field *fields, unsigned count)
{
    for (unsigned i = 0; i < count; ++i)
        memcpy((uint8_t *)target + fields[i].target,
               (const uint8_t *)source + fields[i].source, fields[i].bytes);
}
#define COPY_FIELDS(t, s, fields) copy_fields(t, s, fields, sizeof(fields) / sizeof(fields[0]))

static void initialize_prefix(void *work)
{
    uint8_t *p = work;
    memset(p + 8, 0, 44);
    memset(p + 56, 0, 100);
}

void agxg3_ta_work_initialize(AGXG3TAWork *work)
{
    uint8_t *p = (uint8_t *)work;
    initialize_prefix(work);
    memset(p + 160, 0, 256);
    memset(p + 432, 0, 168);
}

void agxg3_render_work_initialize(AGXG3RenderWork *work)
{
    uint8_t *p = (uint8_t *)work;
    initialize_prefix(work);
    memset(p + 168, 0, 768);
    memset(p + 952, 0, 20);
    memset(p + 976, 0, 136);
}

void agxg3_cl_work_initialize(AGXG3CLWork *work)
{
    initialize_prefix(work);
    memset((uint8_t *)work + 160, 0, 104);
}

int agxg3_cl_work_load(AGXG3CLWork *work, const void *payload)
{
    static const Field fields[] = {
        {160,0,8}, {168,8,8}, {176,16,8}, {200,40,8}, {208,48,8},
        {216,56,8}, {224,64,8}, {232,72,8}, {240,80,8}, {248,88,16},
        {184,24,16}, {268,124,4}, {288,136,16}, {336,129,1},
        {337,152,1}, {338,153,1}, {320,112,8}, {328,120,4}
    };
    COPY_FIELDS(work, payload, fields);
    uint32_t flag = ((const uint8_t *)payload)[128];
    memcpy((uint8_t *)work + 264, &flag, sizeof(flag));
    return 1;
}

void agxg3_cl_work_set_completion(AGXG3CLWork *work, uint64_t gpu, const void *cpu)
{
    memcpy((uint8_t *)work + 304, &gpu, sizeof(gpu));
    uintptr_t pointer = (uintptr_t)cpu;
    memcpy((uint8_t *)work + 312, &pointer, sizeof(pointer));
}

static const Field ta_header[] = {
    {412, 0, 4},
    {408, 4, 1},
    {438, 6, 1},
    {640, 7, 1},
    {641, 5, 1},
    {616, 24, 8},
    {624, 32, 4},
};

static const Field ta_registers[] = {
    {160, 0, 16},
    {176, 16, 8},
    {184, 24, 8},
    {264, 48, 8},
    {272, 56, 8},
    {280, 64, 8},
    {288, 72, 8},
    {296, 80, 8},
    {304, 88, 8},
    {312, 96, 16},
    {192, 32, 16},
    {208, 192, 16},
    {224, 208, 16},
    {240, 224, 16},
    {256, 240, 8},
    {328, 112, 8},
    {336, 120, 8},
    {344, 128, 8},
    {352, 136, 8},
    {360, 144, 8},
    {368, 152, 8},
    {376, 160, 8},
    {384, 168, 8},
    {392, 176, 4},
    {396, 180, 4},
    {400, 184, 4},
    {432, 248, 1},
    {433, 249, 1},
    {439, 254, 1},
    {434, 250, 1},
    {435, 251, 1},
    {436, 252, 1},
    {437, 253, 1},
};

static const Field render_header[] = {
    {928, 4, 1},
    {932, 0, 4},
    {957, 6, 1},
    {1146, 5, 1},
    {1144, 7, 1},
    {1145, 8, 1},
    {1128, 24, 8},
    {1136, 32, 4},
};

static const Field render_combined_registers[] = {
    {156, 76, 8},
    {164, 84, 4},
};

static const Field render_only_registers[] = {
    {156, 84, 8},
    {164, 92, 4},
};

static const Field render_base[] = {
    {216, 0, 8},
    {224, 8, 8},
    {232, 16, 8},
    {240, 24, 8},
    {248, 32, 8},
    {256, 40, 8},
    {264, 48, 8},
    {272, 56, 8},
    {280, 64, 8},
    {288, 72, 8},
    {296, 80, 8},
    {304, 88, 8},
    {312, 96, 8},
    {320, 104, 8},
    {328, 112, 8},
    {336, 120, 8},
    {472, 128, 16},
    {488, 144, 16},
    {504, 160, 16},
    {568, 216, 16},
    {584, 232, 8},
    {624, 240, 8},
    {656, 248, 8},
    {680, 256, 8},
    {592, 264, 8},
    {632, 272, 8},
    {664, 280, 8},
    {688, 288, 8},
    {608, 296, 8},
    {640, 304, 8},
    {696, 312, 8},
    {712, 320, 8},
    {616, 328, 8},
    {648, 336, 8},
    {704, 344, 8},
    {720, 352, 8},
    {744, 368, 16},
    {728, 384, 8},
    {808, 392, 8},
    {824, 400, 4},
    {816, 408, 8},
    {828, 416, 8},
    {864, 424, 16},
    {880, 440, 16},
    {896, 456, 16},
    {912, 472, 8},
    {920, 480, 1},
    {921, 481, 1},
    {922, 482, 1},
    {923, 483, 1},
    {800, 488, 8},
    {760, 176, 16},
    {776, 192, 4},
    {736, 360, 8},
    {952, 496, 4},
    {956, 501, 1},
    {960, 502, 1},
    {961, 503, 1},
    {963, 504, 1},
    {964, 505, 1},
    {966, 506, 1},
    {968, 508, 1},
    {168, 208, 8},
    {176, 200, 8},
};

int agxg3_ta_work_load(AGXG3TAWork *work, const void *payload)
{
    const uint8_t *p = payload;
    COPY_FIELDS(work, p + 1024, ta_header);
    COPY_FIELDS(work, p, ta_registers);
    return 1;
}

static void render_base_load(AGXG3RenderWork *work, const void *payload)
{
    COPY_FIELDS(work, payload, render_base);
}

static void render_extended_load(AGXG3RenderWork *work, const uint8_t *payload)
{
    static const Field fields[] = {
        {184, 512, 8}, {520, 520, 48}, {344, 592, 128},
        {600, 720, 8}, {672, 728, 8}, {780, 568, 20},
        {192, 744, 24}, {958, 736, 1}, {959, 737, 1},
        {962, 738, 1}, {965, 739, 1}
    };
    render_base_load(work, payload);
    COPY_FIELDS(work, payload, fields);
}

int agxg3_render_work_load_combined(AGXG3RenderWork *work, const void *payload)
{
    const uint8_t *p = payload;
    COPY_FIELDS(work, p + 1064, render_combined_registers);
    COPY_FIELDS(work, p + 1024, render_header);
    render_extended_load(work, p + 256);
    if (p[248] && !p[758]) {
        ((uint8_t *)work)[960] = 0;
        return 0;
    }
    return 1;
}

int agxg3_render_work_load_render(AGXG3RenderWork *work, const void *payload)
{
    const uint8_t *p = payload;
    COPY_FIELDS(work, p + 560, render_only_registers);
    COPY_FIELDS(work, p + 520, render_header);
    render_base_load(work, p);
    ((uint8_t *)work)[840] = 1;
    memcpy((uint8_t *)work + 848, p + 512, 8);
    ((uint8_t *)work)[856] = p[660];
    return 1;
}

void agxg3_ta_work_set_completion(AGXG3TAWork *work, uint64_t gpu, const void *cpu)
{
    memcpy((uint8_t *)work + 600, &gpu, 8);
    memcpy((uint8_t *)work + 608, &cpu, 8);
}

void agxg3_render_work_set_completion(AGXG3RenderWork *work, uint64_t gpu, const void *cpu)
{
    memcpy((uint8_t *)work + 1112, &gpu, 8);
    memcpy((uint8_t *)work + 1120, &cpu, 8);
}
