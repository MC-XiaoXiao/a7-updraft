#ifndef A7_GPU_IOACCEL13_COMMAND_STREAM_H
#define A7_GPU_IOACCEL13_COMMAND_STREAM_H
#include <IOKit/IOTypes.h>
struct IOAccelCommandDescriptor;

/* Recovered common stream fields. Unknown bytes retain their original layout. */
struct IOAccelCommandStreamInfo13 {
    UInt8 preserved0[24];
    const UInt32 *token;
    UInt8 token_low;
    UInt8 opcode;
    UInt16 token_words;
    UInt8 preserved36[12];
    void *resource_metadata;
    UInt8 preserved56[4];
    UInt8 ready;
    UInt8 preserved61[3];
};
static_assert(sizeof(IOAccelCommandStreamInfo13) == 64, "13 command stream prefix");
static_assert(__builtin_offsetof(IOAccelCommandStreamInfo13, token_words) == 34, "native token word count");
#endif
