#ifndef A7_GPU_AGXG3_GL_MEMORY_INFO_H
#define A7_GPU_AGXG3_GL_MEMORY_INFO_H
#include <stdint.h>

/* Profile output from the accelerator, before the GL-facing permutation.
 * Word0 is the class-name C string; other words retain their raw positions.
 * The seventh word is not exported.
 */
struct AGXG3GLMemoryProfile {
    uint64_t words[11][7];
};
struct AGXG3GLMemoryInfo {
    uint32_t count;
    uint32_t reserved;
    uint64_t records[16][6];
};
static_assert(sizeof(AGXG3GLMemoryProfile) == 616, "native11-region input");
static_assert(sizeof(AGXG3GLMemoryInfo) == 776, "17H35 indirect GL result");
AGXG3GLMemoryInfo agxg3_gl_memory_information(const AGXG3GLMemoryProfile *);
void agxg3_gl_default_memory_profile(AGXG3GLMemoryProfile *);
#endif
