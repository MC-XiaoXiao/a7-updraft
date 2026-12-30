#ifndef A7_GPU_AGXG3_WORK_BINDINGS_H
#define A7_GPU_AGXG3_WORK_BINDINGS_H
#include "AGXG3WorkTypes.h"
#include "AGXG3Work.h"
#if !AGX_IOGPU_FAMILY
#include "IOAccel13MemoryMap.h"
#endif

struct AGXG3ShaderWorkVariant {
    IOAccelMemoryMap *mapping;
    UInt64 value;
};

/* Source-owned values extracted from render-target memory. The historical
 * ShaderWork names identify the earlier resolved-input API, not a shader owner.
 * AGXG3RenderTargetMemory now supplies these values from its actual resources.
 * Mappings are borrowed,
 * prepared13 objects; their owner keeps them resident through GPU use. Field
 * suffixes identify observed source fields without assigning shader semantics.
 */
struct AGXG3ShaderWorkBinding {
    IOAccelMemoryMap *shared_mapping;
    const AGXG3ShaderWorkVariant *variants;
    UInt32 offsets[2];
    UInt32 word24;
    UInt32 word40;
    UInt32 word144;
    UInt32 ta_words200[9];
    UInt64 render_word32;
    UInt64 render_word160;
    UInt32 render_words168[8];
    UInt32 render_word236;
};

struct AGXG3RenderRegisterBinding {
    UInt64 word112;
    UInt32 words120[9];
};

/* Resolved-input reconstruction of the old A7 parameter attachment. Production
 * AGXG3ParameterManagement uses its own13 read-only bind methods and separate
 * didSubmit; it must not consume13 changes through this old attachment.
 * The owner resolves GPU addresses, query values and current slot, retaining
 * the backing resources. TA consumes pending state and captures absolute time;
 * render reads the same current state without consuming or updating time.
 * Its borrowed CPU u32 counter is incremented by ordinary3D record assembly.
 */
struct AGXG3AuxiliaryWorkBinding {
    UInt64 object_gpu;
    const UInt64 *addresses;
    UInt32 index;
    UInt8 pending_mode;
    UInt32 pending_words[3];
    UInt64 captured_at;
    UInt64 query_values[3];
    UInt32 *render_counter_cpu;
};

void agxg3_ta_work_bind_shader(AGXG3TAWork *, const AGXG3ShaderWorkBinding *, UInt32 variant);
void agxg3_render_work_bind_shader(AGXG3RenderWork *, const AGXG3ShaderWorkBinding *);
void agxg3_render_work_bind_registers(AGXG3RenderWork *, const AGXG3RenderRegisterBinding *);
void agxg3_ta_work_bind_auxiliary(AGXG3TAWork *, AGXG3AuxiliaryWorkBinding *);
void agxg3_render_work_bind_auxiliary(AGXG3RenderWork *, const AGXG3AuxiliaryWorkBinding *);

static_assert(sizeof(AGXG3ShaderWorkVariant) == 16, "source shader variant");
static_assert(sizeof(AGXG3ShaderWorkBinding) == 128, "source shader binding inputs");
static_assert(sizeof(AGXG3RenderRegisterBinding) == 48, "source register binding inputs");
static_assert(sizeof(AGXG3AuxiliaryWorkBinding) == 80, "source auxiliary binding state");
#endif
