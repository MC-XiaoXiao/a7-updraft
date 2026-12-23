#ifndef A7_GPU_AGXG3_GL_COMMAND_HEADER_H
#define A7_GPU_AGXG3_GL_COMMAND_HEADER_H
#include <IOKit/IOTypes.h>

/* A7 hardware-token header. payload_offset/allocation_offset are relative to
 * token+8; the outer user-client/stream ABI remains13. Unknown words retain
 * their positions. */
struct AGXG3GLCommandHeader {
    UInt32 preserved0[3];
    UInt32 flags12;
    UInt32 allocation_count;
    UInt32 preserved20;
    UInt32 allocation_offset;
    UInt32 preserved28[2];
    UInt32 payload_bytes;
    UInt32 payload_offset;
    UInt32 type;
};
static_assert(sizeof(AGXG3GLCommandHeader) == 48, "A7 twelve-word header");
#endif
