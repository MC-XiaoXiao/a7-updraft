#ifndef A7_GPU_AGXG3_STATISTICS_H
#define A7_GPU_AGXG3_STATISTICS_H
#include <IOKit/IOTypes.h>
#include <IOKit/IOLocks.h>

class IOSimpleReporter;
class IOStateReporter;
class IOHistogramReporter;

struct AGXG3FirmwareStatistic { UInt32 words[9]; };
struct AGXG3StatisticsTimeline { UInt64 id, time; };

/* The service supplies registered native13 reporters and their state IDs.
 * This is source-owned state, independent of either private AGXStatistics
 * layout. Reporters/lock/state outlive firmware-ring consumers.
 */
struct AGXG3StatisticsState {
    IOLock *task_lock;
    IOSimpleReporter *energy;
    IOStateReporter *performance;
    IOHistogramReporter *power_histogram;
    IOHistogramReporter *performance_histogram;
    IOStateReporter *cltm;
    IOSimpleReporter *uv;
    IOSimpleReporter *restart;
    IOSimpleReporter *zones;
    IOSimpleReporter *temperature;
    IOSimpleReporter *zone_engaged_reporter;
    IOStateReporter *residency;
    IOStateReporter *power_control;
    UInt64 performance_ids[16];
    UInt64 power_control_ids[10];
    UInt64 residency_ids[7];
    AGXG3StatisticsTimeline performance_state;
    AGXG3StatisticsTimeline cltm_state;
    AGXG3StatisticsTimeline power_state;
    AGXG3StatisticsTimeline residency_state;
    UInt32 task_total;
    UInt32 word12_total;
    UInt32 word16_total;
    UInt32 word24_total;
    UInt32 sample_count;
    UInt32 zone_engaged;
};

class AGXG3Statistics {
    AGXG3StatisticsState *state;
    void performanceTransition(UInt64 time, UInt32 index, bool cltm);
public:
    void init(AGXG3StatisticsState *value) { state = value; }
    void process(const AGXG3FirmwareStatistic *);
};
static_assert(sizeof(AGXG3FirmwareStatistic) == 36, "A7 statistics-ring record");
static_assert(sizeof(AGXG3StatisticsState) == 456, "source statistics state");
static_assert(sizeof(AGXG3Statistics) == 8, "borrowed statistics consumer");
#endif
