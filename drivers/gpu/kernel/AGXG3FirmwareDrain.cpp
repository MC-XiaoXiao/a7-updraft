/* Full A7 consumers875a284/875a86c and the stop24 statistics loop.
 * Shared ring structures retain A7 wire formats; host APIs use13.
 */
#include "AGXG3FirmwareDrain.h"
#include <IOKit/IOLib.h>
#include <sys/kdebug_kernel.h>

void AGXG3FirmwareDrain::init(const AGXG3FirmwareDrainBuffers *value,
    AGXG3Statistics *consumer, IOLock *lock, UInt32 core)
{
    buffers = *value;
    statistics = consumer;
    trace_lock = lock;
    trace_core = core;
    for (UInt32 i = 0; i < 4; ++i)
        last_sequences[i] = 0;
}

void AGXG3FirmwareDrain::processLogs()
{
    UInt32 writes[4];
    for (UInt32 i = 0; i < 4; ++i)
        writes[i] = buffers.log_indices[i].write;
    for (;;) {
        AGXG3FirmwareLogCell *selected = nullptr;
        UInt32 lane = 0;
        for (UInt32 i = 0; i < 4; ++i) {
            UInt32 read = buffers.log_indices[i].read;
            if (read != writes[i]) {
                const auto &record = buffers.log_records[256*i+read];
                UInt64 index = UInt64(UInt32(record.words[0]+1))*UInt32(record.words[1]+256*i);
                auto cell = reinterpret_cast<AGXG3FirmwareLogCell *>(
                    UInt64(buffers.log_text)+216*index);
                if (!selected || cell->timestamp < selected->timestamp) {
                    selected = cell;
                    lane = i;
                }
            }
        }
        if (!selected)
            break;
        UInt32 previous = last_sequences[lane];
        if (previous && selected->sequence != UInt32(previous+1))
            IOLog("GPUFWLOG<ERROR,%u,%u,0>: Skipped %d line(s)!\n", lane, previous,
                  selected->sequence-UInt32(previous+1));
        last_sequences[lane] = selected->sequence;
        const char *level = selected->level == 0 ? "ASSERT," :
                            selected->level == 1 ? "ERROR," : selected->level == 2 ? "INFO," : "";
        char text[205];
        snprintf(text, 200, "%s", selected->text);
        if (strnlen(selected->text, 200)+1 >= 201)
            snprintf(text+199, 6, "(cut)");
        IOLog("GPUFWLOG<%s%u,%u,%llu>: %s\n", level, lane, selected->sequence,
              selected->timestamp, text);
        bzero(selected, sizeof(*selected));
        __asm__ volatile("dmb ish" ::: "memory");
        buffers.log_indices[lane].read = UInt8(buffers.log_indices[lane].read+1);
    }
}

void AGXG3FirmwareDrain::processTrace()
{
    UInt32 write = buffers.trace_indices->write;
    if (buffers.trace_indices->read == write)
        return;
    IOLockLock(trace_lock);
    while (buffers.trace_indices->read != write) {
        const auto &record = buffers.trace_records[buffers.trace_indices->read];
        UInt32 flags = record.words[6];
        UInt64 timestamp;
        __builtin_memcpy(&timestamp, &record.words[0], sizeof(timestamp));
        UInt32 debugid = (4*(flags & 0x3fff)) | record.words[7] |
                         (((flags << 8) & 0xff0000)+0x900000) | 0x85000000;
        kernel_debug_enter(trace_core, debugid, timestamp, record.words[2], record.words[3],
                           record.words[4], record.words[5], UInt32(SInt32(flags) >> 24));
        __asm__ volatile("dmb ish" ::: "memory");
        buffers.trace_indices->read = UInt8(buffers.trace_indices->read+1);
    }
    IOLockUnlock(trace_lock);
}

void AGXG3FirmwareDrain::processStatistics()
{
    UInt32 write = buffers.statistics_indices->write;
    while (buffers.statistics_indices->read != write) {
        AGXG3FirmwareStatistic record = buffers.statistics_records[buffers.statistics_indices->read];
        statistics->process(&record);
        __asm__ volatile("dmb ish" ::: "memory");
        buffers.statistics_indices->read = UInt8(buffers.statistics_indices->read+1);
    }
}
