#ifndef AGX_COMPILER_REPLY_ABI_H
#define AGX_COMPILER_REPLY_ABI_H
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include "AGXMetalAvailability.h"

/* 16H88 packed function reply has six length-prefixed byte strings. 17H35
 * reads a seventh string for debug instrumentation, absent on the donor.
 * GPU binaries, reflection and linking data keep their original positions.
 */
static inline int AGXFunctionReplyFields(const void *data,size_t size,unsigned fields)
{
    const unsigned char *bytes=data;size_t cursor=0;
    if(!data)return 0;
    for(unsigned field=0;field<fields;field++) {
        if(cursor>size || size-cursor<sizeof(uint64_t))return 0;
        uint64_t length;memcpy(&length,bytes+cursor,sizeof(length));cursor+=sizeof(length);
        if(length>size-cursor)return 0;
        cursor+=(size_t)length;
    }
    return cursor==size;
}

/* Input has already been decoded as six packed fields. The aligned reader
 * accepts the donor's complete function binary in field 0 when field 1 is
 * empty. The five remaining donor buffers occupy 2..6. Field 7 is absent. */
static inline unsigned char *AGXAlignedFunctionReply(const unsigned char *source, size_t *size)
{
    const unsigned char *payloads[8] = {0};
    uint64_t lengths[8] = {0};
    size_t total = 8 * sizeof(uint64_t);
    for (unsigned i = 0; i < 7; ++i) {
        if (i == 1) continue;
        memcpy(&lengths[i], source, sizeof(uint64_t));
        payloads[i] = source + sizeof(uint64_t);
        source = payloads[i] + lengths[i];
        total += (lengths[i] + 7) & ~(uint64_t)7;
    }
    unsigned char *result = calloc(1, total);
    if (!result) return NULL;
    size_t cursor = 0;
    for (unsigned i = 0; i < 8; ++i) {
        memcpy(result + cursor, &lengths[i], sizeof(uint64_t));
        cursor += sizeof(uint64_t);
        if (lengths[i]) memcpy(result + cursor, payloads[i], lengths[i]);
        cursor += (lengths[i] + 7) & ~(uint64_t)7;
    }
    *size = total;
    return result;
}

#if AGX_TARGET_HAS_METAL24
/* 19H422 writes a count, then key/length/padded payload records. Its
 * producer omits empty optional buffers and always inserts key 5. Keep the
 * native unordered-map iteration order for the retained keys 0,2,3,4,5,6. */
static inline unsigned char *AGXKeyedCompilerReply(const unsigned char *const payloads[6],
                                                 const uint64_t lengths[6], size_t *size)
{
    uint64_t count = 0;
    size_t total = sizeof(uint64_t);
    for (unsigned i = 0; i < 6; ++i) {
        if (!lengths[i] && i != 4) continue;
        ++count;
        total += 2 * sizeof(uint64_t) + ((lengths[i] + 7) & ~(uint64_t)7);
    }
    unsigned char *result = calloc(1, total);
    if (!result) return NULL;
    memcpy(result, &count, sizeof(count));
    static const unsigned orders[2][6] = {{5,1,3,2,4,0}, {4,5,1,3,2,0}};
    const unsigned *order = orders[!lengths[0] || count == 6];
    size_t cursor = sizeof(uint64_t);
    for (unsigned i = 0; i < 6; ++i) {
        unsigned field = order[i];
        if (!lengths[field] && field != 4) continue;
        uint64_t key = field ? field + 1 : 0;
        memcpy(result + cursor, &key, sizeof(key));
        memcpy(result + cursor + sizeof(key), &lengths[field], sizeof(uint64_t));
        cursor += 2 * sizeof(uint64_t);
        if (lengths[field]) memcpy(result + cursor, payloads[field], lengths[field]);
        cursor += (lengths[field] + 7) & ~(uint64_t)7;
    }
    *size = total;
    return result;
}

static inline unsigned char *AGXKeyedFunctionReply(const unsigned char *source, size_t *size)
{
    const unsigned char *payloads[6];
    uint64_t lengths[6];
    for (unsigned i = 0; i < 6; ++i) {
        memcpy(&lengths[i], source, sizeof(uint64_t));
        payloads[i] = source + sizeof(uint64_t);
        source = payloads[i] + lengths[i];
    }
    return AGXKeyedCompilerReply(payloads, lengths, size);
}

static inline unsigned char *AGXKeyedRawFunctionReply(const unsigned char *source, size_t *size,
                                                    uint64_t key)
{
    const unsigned char *payloads[6] = {0};
    uint64_t lengths[6] = {0};
    unsigned field = key ? 1 : 0;
    payloads[field] = source;
    lengths[field] = *size;
    return AGXKeyedCompilerReply(payloads, lengths, size);
}
#endif
#endif
