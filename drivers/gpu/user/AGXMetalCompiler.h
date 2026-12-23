#ifndef AGX_METAL_COMPILER_H
#define AGX_METAL_COMPILER_H

#include <stddef.h>
#include <stdint.h>

typedef struct {
    unsigned major, minor;
    const char *sourceOption;
    const char *frontend;
} AGXMetalVersion;

extern const AGXMetalVersion AGXMetalVersions[];
extern const size_t AGXMetalVersionCount;

const AGXMetalVersion *AGXSourceVersion(const void *request, size_t size);

/* The caller owns *replacement on success. A NULL replacement leaves the
 * entire original request, including its bitcode, untouched. */
const char *AGXLowerFunctionAIR(const unsigned char *request, size_t size,
                               size_t rangeField, unsigned char **replacement,
                               size_t *replacementSize);

#endif
