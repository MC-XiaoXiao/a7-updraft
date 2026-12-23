#include "AGXMetalCompiler.h"
#include <ctype.h>
#include <stdlib.h>
#include <string.h>

const AGXMetalVersion AGXMetalVersions[] = {
#define AGX_METAL_VERSION(major, minor, install, frontend, binary) \
    {major, minor, "-std=ios-metal" #major "." #minor, frontend},
#define AGX_METAL_COMPILER_VERSION(major, minor, frontend) \
    AGX_METAL_VERSION(major, minor, unused, frontend, none)
#include "AGXMetalVersions.def"
#undef AGX_METAL_COMPILER_VERSION
#undef AGX_METAL_VERSION
};
const size_t AGXMetalVersionCount = sizeof AGXMetalVersions / sizeof AGXMetalVersions[0];

/* The extended source packet adds a length for serialized libraries. Its
 * options follow the aligned source and library bytes. Its reply also has
 * the system library format, including when compiling an older dialect. */
const AGXMetalVersion *AGXSourceVersion(const void *request, size_t size)
{
    uint32_t lengths[3];
    if (size < sizeof lengths) return NULL;
    memcpy(lengths, request, sizeof lengths);
    size_t offset = sizeof lengths + (size_t)lengths[0];
    size_t extended = ((16 + (size_t)lengths[0] + 3) & ~(size_t)3) + lengths[1];
    const char *bytes = request;
    if (lengths[2] && extended < size && lengths[2] == size - extended &&
        bytes[size - 1] == 0) {
        return &AGXMetalVersions[AGXMetalVersionCount - 1];
    }
    if (offset >= size) return NULL;
    const char *p = bytes + offset;
    const char *end = memchr(p, 0, size - offset);
    if (!end) return NULL;
    const AGXMetalVersion *version = NULL;
    while (p < end) {
        while (p < end && isspace((unsigned char)*p)) ++p;
        const char *start = p;
        char quote = 0;
        while (p < end && (quote || !isspace((unsigned char)*p))) {
            char ch = *p++;
            if (ch == '\\' && p < end) ++p;
            else if (quote == ch) quote = 0;
            else if (!quote && (ch == '\'' || ch == '"')) quote = ch;
        }
        if (p - start < 5 || memcmp(start, "-std=", 5)) continue;
        version = NULL;
        for (size_t i = 0; i < AGXMetalVersionCount; ++i) {
            const char *flag = AGXMetalVersions[i].sourceOption;
            if ((size_t)(p - start) == strlen(flag) && !memcmp(start, flag, p - start))
                version = &AGXMetalVersions[i];
        }
    }
    return version;
}

/* Two-level imports bind all of these to the target system images. The A7
 * backend consumes only the bytes written by Apple's AIR writer. */
typedef void *LLVMRef;
extern LLVMRef LLVMContextCreate(void);
extern void LLVMContextDispose(LLVMRef);
extern LLVMRef LLVMCreateMemoryBufferWithMemoryRange(const char *, size_t, const char *, int);
extern int LLVMParseBitcodeInContext2(LLVMRef, LLVMRef, LLVMRef *);
extern unsigned LLVMGetNamedMetadataNumOperands(LLVMRef, const char *);
extern void LLVMGetNamedMetadataOperands(LLVMRef, const char *, LLVMRef *);
extern unsigned LLVMGetMDNodeNumOperands(LLVMRef);
extern void LLVMGetMDNodeOperands(LLVMRef, LLVMRef *);
extern unsigned long long LLVMConstIntGetZExtValue(LLVMRef);
extern const char *LLVMGetBufferStart(LLVMRef);
extern size_t LLVMGetBufferSize(LLVMRef);
extern void LLVMDisposeMemoryBuffer(LLVMRef);
extern void LLVMDisposeModule(LLVMRef);
typedef struct { uint32_t major, minor, patch; } AIRVersion;
extern int MTLDowngradeAIRModule(LLVMRef, AIRVersion);
extern LLVMRef MTLWriteAIRBitcodeToMemoryBuffer(LLVMRef);

const char *AGXLowerFunctionAIR(const unsigned char *request, size_t size,
                               size_t rangeField, unsigned char **replacement,
                               size_t *replacementSize)
{
    uint32_t range[2];
    memcpy(range, request + rangeField, sizeof range);
    LLVMRef context = LLVMContextCreate(), module = NULL;
    LLVMRef input = LLVMCreateMemoryBufferWithMemoryRange(
        (const char *)request + range[0], range[1], "Metal", 0);
    const char *error = NULL;
    LLVMRef output = NULL;
    /* Unrecognized input belongs to the donor's existing diagnostic path. */
    if (LLVMParseBitcodeInContext2(context, input, &module)) goto done;
    unsigned count = LLVMGetNamedMetadataNumOperands(module, "air.version");
    if (!count) goto done;
    LLVMRef *nodes = malloc(count * sizeof(*nodes));
    if (!nodes) { error = "Cannot allocate AIR metadata"; goto done; }
    LLVMGetNamedMetadataOperands(module, "air.version", nodes);
    LLVMRef version = nodes[0];
    free(nodes);
    if (LLVMGetMDNodeNumOperands(version) != 3) {
        error = "Invalid AIR version metadata";
        goto done;
    }
    LLVMRef parts[3];
    LLVMGetMDNodeOperands(version, parts);
    unsigned major = (unsigned)LLVMConstIntGetZExtValue(parts[0]);
    unsigned minor = (unsigned)LLVMConstIntGetZExtValue(parts[1]);
    if (major < 2 || (major == 2 && minor <= 1)) goto done;
    size_t i = 0;
    while (i < AGXMetalVersionCount &&
           (AGXMetalVersions[i].major != major || AGXMetalVersions[i].minor != minor)) ++i;
    if (i == AGXMetalVersionCount) { error = "Unsupported AIR version for A7"; goto done; }
    if (!MTLDowngradeAIRModule(module, (AIRVersion){2, 1, 0})) {
        error = "Metal function cannot be represented in A7 AIR 2.1";
        goto done;
    }
    output = MTLWriteAIRBitcodeToMemoryBuffer(module);
    size_t length = LLVMGetBufferSize(output);
    size_t offset = (size + 3) & ~(size_t)3;
    if (offset > UINT32_MAX || length > UINT32_MAX - offset) {
        error = "Metal function exceeds the compiler request format";
        goto done;
    }
    unsigned char *copy = malloc(offset + length);
    if (!copy) { error = "Cannot allocate A7 function bitcode"; goto done; }
    memcpy(copy, request, size);
    memset(copy + size, 0, offset - size);
    memcpy(copy + offset, LLVMGetBufferStart(output), length);
    range[0] = (uint32_t)offset;
    range[1] = (uint32_t)length;
    memcpy(copy + rangeField, range, sizeof range);
    *replacement = copy;
    *replacementSize = offset + length;
done:
    if (output) LLVMDisposeMemoryBuffer(output);
    if (module) LLVMDisposeModule(module);
    LLVMDisposeMemoryBuffer(input);
    LLVMContextDispose(context);
    return error;
}
