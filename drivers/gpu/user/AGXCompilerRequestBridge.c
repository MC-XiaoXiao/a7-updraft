/* Byte-buffer ABI bridge between the system Metal frontend and the private
 * G3 backend. Each compiler owns its own LLVM contexts and modules.
 */
#include <dlfcn.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "AGXCompilerReplyABI.h"
#include "AGXMetalCompiler.h"

typedef void (^CompilerReply)(unsigned, const void *, size_t, const char *);
static pthread_once_t once = PTHREAD_ONCE_INIT;
static void *(*create_service)(void);
static void (*destroy_service)(void *);
static uint64_t (*set_plugin)(void *, const char *, const void *, size_t);
static uintptr_t (*build_request)(void *, unsigned, unsigned, const void *, size_t, CompilerReply);
static char load_error[256];

typedef struct {
    void *(*create)(void);
    void (*destroy)(void *);
    uintptr_t (*request)(void *, unsigned, unsigned, const void *, size_t, CompilerReply);
} SourceFrontend;

static SourceFrontend source_frontends[] = {
#define AGX_METAL_VERSION(major, minor, install, frontend, binary) {0},
#define AGX_METAL_COMPILER_VERSION(major, minor, frontend) {0},
#include "AGXMetalVersions.def"
#undef AGX_METAL_COMPILER_VERSION
#undef AGX_METAL_VERSION
};

static uint32_t word(const unsigned char *p)
{
    return p[0] | (uint32_t)p[1] << 8 | (uint32_t)p[2] << 16 | (uint32_t)p[3] << 24;
}

static int ir_range(const unsigned char *p, size_t size, size_t field, size_t header)
{
    if (size < field + 8) return 0;
    size_t offset = word(p + field), length = word(p + field + 4);
    return offset >= header && offset <= size && length >= 4 && length <= size - offset;
}

static int bitcode_range(const unsigned char *p, size_t size, size_t field, size_t header)
{
    if (!ir_range(p, size, field, header)) return 0;
    uint32_t magic = word(p + word(p + field));
    return magic == UINT32_C(0xdec04342) || magic == UINT32_C(0x0b17c0de);
}

/* The native serializer stores its fixed header size as the offset of
 * the first payload. The extended header also selects the aligned reply. */
static int extended_function_header(const unsigned char *p, size_t size)
{
#if AGX_TARGET_IOS17
    // 21H16 Metal 0x187ab430c stores 0x100 at +8, 0x187ab4458 advances to the payload.
    if (p && size >= 256 && word(p + 8) == 256) return 1;
#endif
#if AGX_TARGET_IOGPU
    // 20H392 MTLCompilerFunctionRequest::serializedRequest stores 0xd8
    // at +8 and copies the first payload to header + 0xd8.
    if (p && size >= 216 && word(p + 8) == 216) return 1;
#endif
#if AGX_TARGET_HAS_METAL24
    if (p && size >= 160 && word(p + 8) == 160) return 1;
#endif
    return p && size >= 152 && word(p + 8) == 152;
}

#if AGX_TARGET_HAS_METAL24
static int keyed_function_header(const unsigned char *p)
{
    return word(p + 8) == 160 || (AGX_TARGET_IOGPU && word(p + 8) == 216) ||
           (AGX_TARGET_IOS17 && word(p + 8) == 256);
}
#endif

/* 17H35 0x1945e6a84 and 18H17 0x195853a08 store a uint16_t
 * bitcodeType immediately before the IR range. GLVM streams have no LLVM
 * magic. The old record instead holds the IR length at +0x5c. */
static int native_function_header(const unsigned char *p, size_t size)
{
    if (!p || size < 104 || bitcode_range(p, size, 88, 96)) return 0;
    unsigned format = word(p + 92) >> 16;
    if (format == 1)
        return ir_range(p, size, 96, 112);
    return format == 0 && bitcode_range(p, size, 96, 104);
}

/* Exported separately so verification can execute these compiled instructions.
 * Keep payload positions and the buffer length unchanged: offsets are absolute
 * within the request. The unused header tail becomes padding for the donor.
 */
int N51TranslateFunctionHeader(unsigned char *p, size_t size)
{
    if (!native_function_header(p, size)) return 0;
    size_t name = word(p + 88);
    if (name < 104 || name >= size) return 0;
    size_t end = name;
    while (end < size && p[end]) ++end;
    if (end == size) return 0;
    /* The extended serializer moved the hash and the function record.
     * Keep the original short-header translation for its callers. */
    int extended = extended_function_header(p, size);
    if (extended) {
        /* Native14 prefixes one word. Native15 through Native17 prefix two.
         * Present the donor's descriptor view without moving any payload. */
        uint32_t prefix = sizeof(uint32_t);
#if AGX_TARGET_HAS_METAL24
        if (keyed_function_header(p)) prefix = 2 * sizeof(uint32_t);
#endif
        uint32_t descriptor = word(p + 24) + prefix;
        uint32_t descriptor_size = word(p + 28) - prefix;
        memcpy(p + 24, &descriptor, sizeof(descriptor));
        memcpy(p + 28, &descriptor_size, sizeof(descriptor_size));
    }
    size_t field = extended ? 48 : 80;
    memmove(p + field, p + field + 8, 96 - field);
    return 1;
}

static void load_frontend(void)
{
    /* Each frontend creates its own compiler context. Only the donor
     * receives SetPluginPath and owns a G3 plugin index. */
    for (size_t i = 0; i < AGXMetalVersionCount; ++i) {
        if (i && !strcmp(AGXMetalVersions[i].frontend, AGXMetalVersions[i - 1].frontend)) {
            source_frontends[i] = source_frontends[i - 1];
            continue;
        }
        void *system = dlopen(AGXMetalVersions[i].frontend, RTLD_NOW | RTLD_LOCAL | RTLD_FIRST);
        if (!system) continue;
        source_frontends[i].create = dlsym(system, "MTLCodeGenServiceCreate");
        source_frontends[i].destroy = dlsym(system, "MTLCodeGenServiceDestroy");
        source_frontends[i].request = dlsym(system, "MTLCodeGenServiceBuildRequest");
    }
    void *image = dlopen("/System/Library/PrivateFrameworks/AGXCompilerCore.framework/A7MTL12",
                         RTLD_NOW | RTLD_LOCAL | RTLD_FIRST);
    if (image) {
        *(void **)(&create_service) = dlsym(image, "MTLCodeGenServiceCreate");
        *(void **)(&destroy_service) = dlsym(image, "MTLCodeGenServiceDestroy");
        *(void **)(&set_plugin) = dlsym(image, "MTLCodeGenServiceSetPluginPath");
        *(void **)(&build_request) = dlsym(image, "MTLCodeGenServiceBuildRequest");
        if (create_service && destroy_service && set_plugin && build_request) return;
    }
    const char *error = dlerror();
    snprintf(load_error, sizeof(load_error), "A7MTL12: %s", error ? error : "missing compiler entry point");
}

void *MTLCodeGenServiceCreate(void)
{
    pthread_once(&once, load_frontend);
    return load_error[0] ? NULL : create_service();
}

void MTLCodeGenServiceDestroy(void *service)
{
    if (destroy_service) destroy_service(service);
}

uint64_t MTLCodeGenServiceSetPluginPath(void *service, const char *path, const void *data, size_t size)
{
    return set_plugin ? set_plugin(service, path, data, size) : UINT32_MAX;
}

extern void *LLVMContextCreate(void);
extern void LLVMContextDispose(void *);
extern void LLVMDisposeModule(void *);
#if AGX_TARGET_IOGPU
extern void *MTLWriteAIRBitcodeToMemoryBuffer(void *, unsigned);
#else
extern void *MTLWriteAIRBitcodeToMemoryBuffer(void *);
#endif
extern const char *LLVMGetBufferStart(void *);
extern size_t LLVMGetBufferSize(void *);
extern void LLVMDisposeMemoryBuffer(void *);

/* 17H35 GLVM 0x1aab631f0 produces an ARB module without air.version.
 * Transfer only bitcode to 16H88's tag 0 reader (0x1a25360a8). Keeping
 * bitcodeType=1 also preserves the donor's OpenGL specialization path. */
static void *serialize_arb(const unsigned char *p)
{
    void *glvm = dlopen("/System/Library/Frameworks/OpenGLES.framework/libGLVMPlugin.dylib",
                        RTLD_NOW | RTLD_LOCAL | RTLD_FIRST);
    void *(*generate)(void *, const void *, size_t) = dlsym(glvm, "oglCodeGenServiceGenerateIR");
    void *context = LLVMContextCreate();
    void *module = generate(context, p + word(p + 96), word(p + 100));
    void *buffer = NULL;
    if (module) {
#if AGX_TARGET_IOGPU
        buffer = MTLWriteAIRBitcodeToMemoryBuffer(module, 0);
#else
        buffer = MTLWriteAIRBitcodeToMemoryBuffer(module);
#endif
        LLVMDisposeModule(module);
    }
    LLVMContextDispose(context);
    dlclose(glvm);
    return buffer;
}

/* The donor dispatches on X2 (request type); X1 is the plugin index. */
uintptr_t MTLCodeGenServiceBuildRequest(void *service, unsigned plugin, unsigned type,
                                      const void *data, size_t size, CompilerReply reply)
{
    if (!build_request || !service) {
        reply(2, NULL, 0, load_error[0] ? load_error : "Missing compiler service");
        return 0;
    }
    const AGXMetalVersion *version = NULL;
    const unsigned char *p = data;
    int function = type == 1 || type == 2;
    int native_header = (function || type == 6 || type == 7) && native_function_header(p, size);
    int gl = function && native_header && (word(p + 92) >> 16) == 1;
    if ((type == 3 || type == 13) && data)
        version = AGXSourceVersion(data, size);
#if AGX_TARGET_IOS17
    // 21H16 MTLCompiler dispatch table at 0x1c3ebbf5c. Both requests
    // consume serialized data without indexing the GPU plugin table.
    else if (type == 16 || type == 17) // generateMachO, generateBinaryArchiveID
        version = &AGXMetalVersions[AGXMetalVersionCount - 1];
#endif
#if AGX_TARGET_IOGPU
    // 20H392 Metal +0x1ab5c emits MTLStitchFunctionDagToArchive (14).
    // MTLCompiler +0x2510 dispatches it to stitchFunctionDag.
    else if (type == 14)
        version = &AGXMetalVersions[AGXMetalVersionCount - 1];
#endif
#if AGX_TARGET_HAS_METAL23
    /* Native14 lowers a serialized DAG to an AIR library. The retained
     * compiler's request table ends at type 8; function compilation still
     * reaches that compiler through the existing AIR translation below. */
    else if (type == 11)
        version = &AGXMetalVersions[AGXMetalVersionCount - 1];
#endif
#if AGX_TARGET_HAS_METAL24
    // Native15 specializes function constants with type 15. Its native
    // frontend owns this AIR-only request and the matching library reply.
    else if (type == 15)
        version = &AGXMetalVersions[AGXMetalVersionCount - 1];
#endif
    /* Only the native GL loader accepts the separate pluginData range. */
    else if (((type == 6 || type == 7) && native_header) || (gl && word(p + 108)))
        version = &AGXMetalVersions[AGXMetalVersionCount - 1];
    if (version) {
        SourceFrontend *frontend = &source_frontends[version - AGXMetalVersions];
        if (!frontend->create || !frontend->request || !frontend->destroy) {
            reply(2, NULL, 0, "Missing system Metal source frontend");
            return 0;
        }
        void *context = frontend->create();
        uintptr_t result = frontend->request(context, plugin, type, data, size, reply);
        frontend->destroy(context);
        return result;
    }
    int extended = extended_function_header(p, size);
#if AGX_TARGET_HAS_METAL23
    if (function && !gl && extended && (word(p + 0x70) || word(p + 0x80))) {
        uint32_t descriptor_size = 12;
        unsigned char *load = malloc(size + descriptor_size);
        memcpy(load, data, size);
        uint32_t flags = word(p) & ~UINT32_C(0x90000000);
        uint32_t descriptor[] = {(uint32_t)size, descriptor_size};
        uint32_t downgrade[] = {UINT32_C(0x00020001), 0, 0};
        uint32_t one = 1;
        memcpy(load, &flags, sizeof(flags));
        memcpy(load + 8, descriptor, sizeof(descriptor));
        memcpy(load + 0x90, &one, sizeof(one));
        memcpy(load + size, downgrade, descriptor_size);
        uintptr_t result = 0;
        uintptr_t *completed = &result;
        CompilerReply linked_reply = ^(unsigned status, const void *bytes, size_t length,
                                      const char *error) {
            if (status) {
                reply(status, bytes, length, error);
                return;
            }
            const unsigned char *library = bytes;
            const unsigned char *air = library + word(library + 0x28);
            uint32_t air_size = word(air);
            unsigned char *linked = malloc(size + air_size);
            memcpy(linked, data, size);
            memcpy(linked + size, air + 4, air_size);
            uint32_t range[] = {(uint32_t)size, air_size};
            memcpy(linked + 96, range, sizeof(range));
            // The separate modules are now part of the main AIR. Keep the
            // original function name, flags and driver data for the G3 call.
            uint32_t zero = 0;
            memcpy(linked + 0x70, &zero, sizeof(zero));
            memcpy(linked + 0x80, &zero, sizeof(zero));
            *completed = MTLCodeGenServiceBuildRequest(service, plugin, type,
                linked, size + air_size, reply);
            free(linked);
        };
        MTLCodeGenServiceBuildRequest(service, plugin, 7, load, size + descriptor_size, linked_reply);
        free(load);
        return result;
    }
#endif
    /* The first payload offset is stamped by Metal's serializer. The
     * extended wire headers select the native aligned function reply. */
    int aligned_reply = type == 1 && extended;
#if AGX_TARGET_HAS_METAL24
    int keyed_reply = aligned_reply && keyed_function_header(p) &&
        (word(p + 4) || word(p + 144) != 1);
#endif
    unsigned char *copy = NULL;
    if (native_header) {
        int arb = gl && word(p + word(p + 96)) == 4;
        void *buffer = arb ? serialize_arb(p) : NULL;
        if (arb && !buffer) {
            /* 17H35 MTLCompiler 0x1950b6110, null GL module. */
            reply(2, NULL, 0, "Failed to process function bitcode(1) in plugin");
            return 0;
        }
        size_t extra = arb ? 4 + LLVMGetBufferSize(buffer) : 0;
        copy = malloc(size + extra);
        if (!copy) {
            if (buffer) LLVMDisposeMemoryBuffer(buffer);
            reply(2, NULL, 0, "Cannot allocate compiler request translation buffer");
            return 0;
        }
        memcpy(copy, data, size);
        if (arb) {
            uint32_t range[] = {(uint32_t)size, (uint32_t)extra};
            memcpy(copy + 96, range, sizeof(range));
            memset(copy + size, 0, 4);
            memcpy(copy + size + 4, LLVMGetBufferStart(buffer), extra - 4);
            LLVMDisposeMemoryBuffer(buffer);
            size += extra;
        }
        if (N51TranslateFunctionHeader(copy, size)) data = copy;
    }
    unsigned char *lowered = NULL;
    if (function && data && bitcode_range(data, size, 88, 96) &&
        !((const unsigned char *)data)[86] && !((const unsigned char *)data)[87]) {
        const char *error = AGXLowerFunctionAIR(data, size, 88, &lowered, &size);
        if (error) {
            reply(2, NULL, 0, error);
            free(copy);
            return 0;
        }
        if (lowered) data = lowered;
    }
    /* The retained16H88 BuildRequest calls its reply synchronously on every
     * path. Keep the translated buffer alive through that call and callback.
     */
    uint32_t options = data && size >= 8 ? word((const unsigned char *)data + 4) : 0;
    int packed_function = type == 1 && options && !(options & 2);
#if AGX_TARGET_HAS_METAL24
    if (keyed_reply) packed_function = options && (options & 3) != 3;
#endif
    CompilerReply translated_reply = ^(unsigned status,const void *bytes,size_t length,const char *error) {
#if AGX_TARGET_HAS_METAL24
        if (!status && keyed_reply && !packed_function) {
            size_t native_length = length;
            unsigned char *native = AGXKeyedRawFunctionReply(bytes, &native_length,
                options & 2 ? 2 : 0);
            if (!native) {
                reply(2,NULL,0,"Cannot allocate compiler reply translation buffer");
                return;
            }
            reply(status,native,native_length,error);
            free(native);
            return;
        }
#endif
        if (!status && packed_function) {
            if (!aligned_reply && AGXFunctionReplyFields(bytes,length,7)) {
                reply(status,bytes,length,error);
                return;
            }
            if (!AGXFunctionReplyFields(bytes,length,6) || length > 32 * 1024 * 1024) {
                reply(2,NULL,0,"Invalid retained compiler function reply");
                return;
            }
            size_t native_length = length + sizeof(uint64_t);
            unsigned char *native =
#if AGX_TARGET_HAS_METAL24
                keyed_reply ? AGXKeyedFunctionReply(bytes, &native_length) :
#endif
                aligned_reply
                ? AGXAlignedFunctionReply(bytes, &native_length) : malloc(native_length);
            if (!native) {
                reply(2,NULL,0,"Cannot allocate compiler reply translation buffer");
                return;
            }
            if (!aligned_reply) {
                memcpy(native,bytes,length);
                memset(native+length,0,sizeof(uint64_t));
            }
            reply(status,native,native_length,error);
            free(native);
            return;
        }
        reply(status,bytes,length,error);
    };
    uintptr_t result = build_request(service, plugin, type, data, size, translated_reply);
    free(lowered);
    free(copy);
    return result;
}
