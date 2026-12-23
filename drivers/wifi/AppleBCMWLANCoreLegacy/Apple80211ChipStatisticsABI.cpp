// Apple Inc. Legacy/native IOReport counter layouts; ChipStatisticsABI.json.
#include <stdint.h>
#include "NativeWiFiChipStatistics.h"

extern "C" uint64_t n51_wifi_native_report_chip_statistics13(
    void *controller, void *descriptor, const uint64_t *counters);

extern "C" uint64_t n51_wifi_chip_statistics12(
    void *controller, void *descriptor, const uint64_t *legacy)
{
    uint64_t counters[N51_WLAN_CHIP_STATISTICS_BYTES / sizeof(uint64_t)] = {};
    static_assert(sizeof(counters) == N51_WLAN_CHIP_STATISTICS_BYTES);
#define MAP_COUNTER(native, source) counters[native] = legacy[source];
    N51_WLAN_CHIP_STATISTICS_MAP(MAP_COUNTER)
#undef MAP_COUNTER
    return n51_wifi_native_report_chip_statistics13(controller, descriptor, counters);
}
