#ifndef A7_GPU_AGXG3_FIRMWARE_DRAIN_H
#define A7_GPU_AGXG3_FIRMWARE_DRAIN_H
#include "AGXG3FirmwareEvents.h"
#include "AGXG3Statistics.h"

struct AGXG3FirmwareLogCell {
    UInt32 level;
    UInt32 sequence;
    UInt64 timestamp;
    char text[200];
};

struct AGXG3FirmwareDrainBuffers {
    AGXG3FirmwareEventIndices *log_indices;
    const AGXG3FirmwareEvent *log_records;
    AGXG3FirmwareLogCell *log_text;
    AGXG3FirmwareEventIndices *trace_indices;
    const AGXG3FirmwareEvent *trace_records;
    AGXG3FirmwareEventIndices *statistics_indices;
    const AGXG3FirmwareStatistic *statistics_records;
};

/* A7 log/trace/statistics consumers. The owner keeps buffers, statistics,
 * trace lock and registered trace-core ID live and serializes calls in the
 * firmware gate. Each consumer snapshots its producer index once.
 */
class AGXG3FirmwareDrain {
    AGXG3FirmwareDrainBuffers buffers;
    AGXG3Statistics *statistics;
    IOLock *trace_lock;
    UInt32 trace_core;
    UInt32 last_sequences[4];
public:
    void init(const AGXG3FirmwareDrainBuffers *, AGXG3Statistics *, IOLock *, UInt32 traceCore);
    void processLogs();
    void processTrace();
    void processStatistics();
};
static_assert(sizeof(AGXG3FirmwareLogCell) == 216, "A7 log-text slot");
static_assert(sizeof(AGXG3FirmwareDrainBuffers) == 56, "borrowed diagnostic rings");
static_assert(sizeof(AGXG3FirmwareDrain) == 96, "source firmware drain state");
#endif
