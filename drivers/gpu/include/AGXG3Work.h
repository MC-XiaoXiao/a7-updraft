#ifndef A7_GPU_AGXG3_WORK_H
#define A7_GPU_AGXG3_WORK_H
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* A7 private work images, including the 80-byte family descriptor prefix.
 * These are data passed to the channel, not OSObjects. Word0 is reserved for
 * the descriptor's dispatch table; initialization preserves it and the same
 * unwritten bytes as the donor. The caller supplies validated A7 GL payloads.
 */
typedef struct { uint64_t words[82]; } AGXG3TAWork;
typedef struct { uint64_t words[145]; } AGXG3RenderWork;
typedef struct { uint64_t words[44]; } AGXG3CLWork;

void agxg3_ta_work_initialize(AGXG3TAWork *);
void agxg3_render_work_initialize(AGXG3RenderWork *);
void agxg3_cl_work_initialize(AGXG3CLWork *);
int agxg3_cl_work_load(AGXG3CLWork *, const void *compute_payload);
void agxg3_cl_work_set_completion(AGXG3CLWork *, uint64_t gpu, const void *cpu);
int agxg3_ta_work_load(AGXG3TAWork *, const void *combined_payload);
int agxg3_render_work_load_combined(AGXG3RenderWork *, const void *combined_payload);
int agxg3_render_work_load_render(AGXG3RenderWork *, const void *render_payload);
/* Addresses come from the higher-ABI command buffer's current record. */
void agxg3_ta_work_set_completion(AGXG3TAWork *, uint64_t gpu, const void *cpu);
void agxg3_render_work_set_completion(AGXG3RenderWork *, uint64_t gpu, const void *cpu);

#ifdef __cplusplus
}
static_assert(sizeof(AGXG3TAWork) == 656, "A7 TA work image");
static_assert(sizeof(AGXG3RenderWork) == 1160, "A7 render work image");
static_assert(sizeof(AGXG3CLWork) == 352, "A7 compute work image");
#endif
#endif
