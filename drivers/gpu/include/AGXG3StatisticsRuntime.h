#ifndef A7_GPU_G3_STATISTICS_RUNTIME_H
#define A7_GPU_G3_STATISTICS_RUNTIME_H
#include "AGXG3Statistics.h"
#include "AGXG3QueueStatistics.h"
class OSData;
#include <IOKit/IOReportTypes.h>
class IOService;
class IOReporter;
class OSSet;

/* Service-owned A7 reporters. All firmware consumers and GL/Metal queues stop
 * before free(); native13 owns reporter buffers and synchronization. */
class AGXG3StatisticsRuntime {
    IOReporter *owned[17] = {};
    OSSet *reporters = nullptr;
    AGXG3StatisticsState state = {};
    AGXG3Statistics consumer;
    AGXG3QueueChannelStatistics channels = {};
public:
    bool init(IOService *);
    void free();
    void advance(UInt64 now);
    UInt64 energy() const;
    OSData *copyTemperature() const;
    void setInitialPowerTarget(UInt32 bucket);
    void noteChannelError(UInt32 kind, UInt32 engine);
    AGXG3Statistics *statistics() { return &consumer; }
    const AGXG3QueueChannelStatistics *channelStatistics() const { return &channels; }
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *);
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *);
};
#endif
