/* A7 statistics message handler877c630 on native13 IOReporter APIs.
 * Binary provenance and source/native field mapping: g3-statistics-abi.json.
 */
#include "AGXG3Statistics.h"
#include <IOKit/IOKernelReporters.h>
#include <libkern/libkern.h>
#include <sys/proc.h>

static UInt64 word64(const AGXG3FirmwareStatistic *record, UInt32 offset)
{
    UInt64 result;
    __builtin_memcpy(&result, reinterpret_cast<const UInt8 *>(record)+offset, sizeof(result));
    return result;
}

void AGXG3Statistics::performanceTransition(UInt64 time, UInt32 index, bool limited)
{
    auto &s = *state;
    s.performance->incrementChannelState(0x4750555048, s.performance_state.id,
                                         time-s.performance_state.time, 0, 0);
    s.performance->incrementChannelState(0x4750555048, s.performance_ids[index], 0, 1, 0);
    s.performance_state = {s.performance_ids[index], time};
    s.cltm->incrementChannelState(0x4750555f434c544d, s.cltm_state.id, time-s.cltm_state.time, 0, 0);
    s.cltm_state.time = time;
    UInt64 next = limited ? s.performance_ids[index] : UINT64_C(0x4e4f5f434c544d00);
    if (s.cltm_state.id != next) {
        s.cltm->incrementChannelState(0x4750555f434c544d, next, 0, 1, 0);
        s.cltm_state.id = next;
    }
}

void AGXG3Statistics::process(const AGXG3FirmwareStatistic *record)
{
    auto &s = *state;
    auto r = record->words;
    switch (r[0]) {
    case 0:
        s.energy->incrementValue(0x454e45524759, word64(record, 28));
        break;
    case 1:
        performanceTransition(word64(record, 4), r[6], r[3] && r[5] < r[4]);
        break;
    case 2:
        s.power_histogram->tallyValue(word64(record, 4));
        break;
    case 3:
        s.performance_histogram->tallyValue(word64(record, 4));
        break;
    case 4:
        s.word12_total += r[3];
        s.word16_total += r[4];
        s.word24_total += r[6];
        ++s.sample_count;
        break;
    case 5:
        if (s.task_lock)
            IOLockLock(s.task_lock);
        s.task_total += r[6];
        if (s.task_lock)
            IOLockUnlock(s.task_lock);
        break;
    case 6:
        if (r[5] == 42822)
            s.restart->incrementValue(0x5253543432383232, 1);
        else if (r[5] == 36223)
            s.restart->incrementValue(0x5253543336323233, 1);
        break;
    case 7: {
        UInt64 reason;
        if (r[5] == 41819) {
            reason = 0x5253543431383139;
        } else {
            char name[12];
            proc_name(r[6], name, sizeof(name));
            reason = r[5] == 0 && strncmp(name, "mediaserverd", sizeof(name)) == 0
                ? UINT64_C(0x4d53455256455244) : UINT64_C(0x5245535441525455);
        }
        s.restart->incrementValue(reason, 1);
        s.restart->incrementValue(0x5245535441525454, 1);
        s.energy->incrementValue(0x454e45524759, word64(record, 28));
        break;
    }
    case 8:
        s.uv->incrementValue(0x5556434f554e54, r[5]);
        s.uv->incrementValue(0x5556414354495645, r[6]);
        break;
    case 9:
        for (UInt32 i = 0; i < 5; ++i)
            s.zones->setValue(UINT64_C(0x5a4f4e4530)+i, r[1+i]);
        s.zones->setValue(0x46494c544552, r[6]);
        break;
    case 10:
        s.temperature->incrementValue(0x54454d5053554d00, r[1]);
        s.temperature->incrementValue(0x54454d50434e5400, r[2]);
        s.temperature->setValue(0x54454d504d494e00, r[3]);
        s.temperature->setValue(0x54454d504d415800, r[4]);
        break;
    case 11: {
        UInt64 time = word64(record, 4);
        performanceTransition(time, r[5], r[3] && (r[4] == 1 || (r[4] == 2 && r[6] == 0)));
        if (s.zone_engaged)
            s.zone_engaged_reporter->incrementValue(0x505a454e47414745, time-s.power_state.time);
        UInt32 control = r[4]+1;
        if (r[5]) {
            s.zone_engaged = r[4] == 2 && r[6] != 0;
        } else {
            s.zone_engaged = 0;
            if (!r[3])
                control = 0;
        }
        UInt32 residency = r[4] == 2 ? r[6]+1 : 0;
        s.residency->incrementChannelState(0x505a5253444e4359, s.residency_state.id,
                                          time-s.residency_state.time, 0, 0);
        s.residency->incrementChannelState(0x505a5253444e4359, s.residency_ids[residency], 0, 1, 0);
        s.residency_state = {s.residency_ids[residency], time};
        s.power_control->incrementChannelState(0x5057524354524c, s.power_state.id,
                                              time-s.power_state.time, 0, 0);
        s.power_control->incrementChannelState(0x5057524354524c, s.power_control_ids[control], 0, 1, 0);
        s.power_state = {s.power_control_ids[control], time};
        break;
    }
    }
}
