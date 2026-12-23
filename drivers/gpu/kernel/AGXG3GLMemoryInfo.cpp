#include "AGXG3GLMemoryInfo.h"
#include <string.h>

/* Native616-byte startup table, identical in16H88 and17H35 apart from the
 * class-name pointers. The normal query copies it without debug overrides.
 */
void agxg3_gl_default_memory_profile(AGXG3GLMemoryProfile *output)
{
    struct Entry { const char *name; uint64_t words[6]; };
    static_assert(sizeof(Entry) == 56, "native GL class profile entry");
    static const Entry entries[11] = {
        {"Vertex Default", {0x4000,0x100000,0x700000010,0x40000000000,0x200000000,1}},
        {"Vertex PPP", {0x4000,0x100000,0x700000010,0x40000000000,0x200000000,1}},
        {"Vertex VDM Control Stream", {0x4000,0x80000,0x100000008,0x40000000000,0x200000000,1}},
        {"Vertex Code", {0x4000,0x80000,0x700000010,0x40000000000,0x200000000,1}},
        {"Vertex USC Spill", {0x4000,0x4100000,0x100000008,0x40000000030,0x200000000,1}},
        {"Fragment Default", {0x4000,0x80000,0x700000010,0x40000000000,0x200000000,4}},
        {"Fragment CODE", {0x4000,0x80000,0x700000010,0x40000000000,0x200000000,4}},
        {"Fragment USC Spill", {0x4000,0x4100000,0x80000000f,0x40000000030,0x200000000,4}},
        {"Fragment Depth Bias", {0x4000,0xc0000,0x100000008,0x40000000000,0x200000000,4}},
        {"Fragment Scissor", {0x4000,0x80000,0x100000008,0x40000000000,0x200000000,4}},
        {"Transfer", {0x4000,0x100000,0x400000008,0x40000000000,0x200000000,4}}
    };
    memcpy(output, entries, sizeof(*output));
}

AGXG3GLMemoryInfo agxg3_gl_memory_information(const AGXG3GLMemoryProfile *profile)
{
    AGXG3GLMemoryInfo info = {};
    info.count = 11;
    for (unsigned i = 0; i != 11; ++i) {
        info.records[i][0] = profile->words[i][3];
        info.records[i][1] = profile->words[i][1];
        info.records[i][2] = profile->words[i][2];
        info.records[i][3] = profile->words[i][0];
        info.records[i][4] = profile->words[i][4];
        info.records[i][5] = profile->words[i][5];
    }
    return info;
}
