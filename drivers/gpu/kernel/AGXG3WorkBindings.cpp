/* A7 work attachment methods; binary provenance in g3-work-abi.json.
 * Public memory-map and clock interfaces use17H35, with source-owned inputs.
 */
#include "AGXG3WorkBindings.h"
#include <mach/mach_time.h>
#include <string.h>

template <typename T> static void write(void *work, unsigned offset, T value)
{
    memcpy(static_cast<UInt8 *>(work)+offset, &value, sizeof(value));
}

void agxg3_ta_work_bind_shader(AGXG3TAWork *work, const AGXG3ShaderWorkBinding *binding, UInt32 variant)
{
    write(work, 456, binding->shared_mapping->getGPUAddress()+binding->offsets[0]);
    write(work, 464, binding->word24);
    write(work, 440, binding->variants[variant].mapping->getGPUAddress());
    write(work, 472, binding->variants[variant].value);
    write(work, 448, binding->word40);
    write(work, 480, binding->shared_mapping->getGPUAddress()+binding->offsets[1]);
    write(work, 488, binding->word144);
    memcpy(reinterpret_cast<UInt8 *>(work)+496, binding->ta_words200, 36);
}

void agxg3_render_work_bind_shader(AGXG3RenderWork *work, const AGXG3ShaderWorkBinding *binding)
{
    write(work, 976, binding->shared_mapping->getGPUAddress()+binding->offsets[0]);
    write(work, 984, binding->shared_mapping->getGPUAddress()+binding->offsets[1]);
    write(work, 1000, binding->render_word32);
    write(work, 1008, binding->render_words168[0]);
    write(work, 992, binding->render_word160);
    write(work, 1016, binding->render_words168[1]);
    write(work, 1020, binding->render_word236);
    memcpy(reinterpret_cast<UInt8 *>(work)+1024, binding->render_words168+2, 24);
    write(work, 1048, binding->word144);
    write(work, 1052, binding->word24);
}

void agxg3_render_work_bind_registers(AGXG3RenderWork *work, const AGXG3RenderRegisterBinding *binding)
{
    write(work, 1008, binding->words120[0]);
    write(work, 992, binding->word112);
    write(work, 1012, binding->words120[8]);
    write(work, 1016, binding->words120[1]);
    memcpy(reinterpret_cast<UInt8 *>(work)+1024, binding->words120+2, 24);
}

void agxg3_ta_work_bind_auxiliary(AGXG3TAWork *work, AGXG3AuxiliaryWorkBinding *binding)
{
    UInt8 mode = binding->pending_mode;
    write(work, 584, binding->pending_words[1]);
    write(work, 588, binding->pending_words[0]);
    write(work, 592, binding->pending_words[2]);
    binding->pending_mode = 0;
    binding->pending_words[0] = binding->pending_words[1] = binding->pending_words[2] = 0;
    binding->captured_at = mach_absolute_time();
    write(work, 596, mode);
    write(work, 544, binding->object_gpu);
    write(work, 552, binding->addresses[binding->index]);
    memcpy(reinterpret_cast<UInt8 *>(work)+560, binding->query_values, 24);
}

void agxg3_render_work_bind_auxiliary(AGXG3RenderWork *work, const AGXG3AuxiliaryWorkBinding *binding)
{
    write(work, 1064, binding->object_gpu);
    write(work, 1072, binding->addresses[binding->index]);
    memcpy(reinterpret_cast<UInt8 *>(work)+1080, binding->query_values, 24);
    write(work, 1104, binding->render_counter_cpu);
}
