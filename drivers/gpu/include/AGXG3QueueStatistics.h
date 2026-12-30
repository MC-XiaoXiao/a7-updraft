#pragma once
#include <IOKit/IOTypes.h>
class IOSimpleReporter;

struct AGXG3QueueChannelStatistics {
    IOSimpleReporter *reporters[3];
    UInt64 channel_ids[3][4];
};
static_assert(sizeof(AGXG3QueueChannelStatistics)==120,"three registered reporter objects and twelve IDs");
