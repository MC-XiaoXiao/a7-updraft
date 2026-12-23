// Apple Inc. Legacy/native WLAN power report layouts. See PowerStatisticsABI.json.
#include <stdint.h>
#include <stddef.h>
#include "NativeWiFiPowerStatistics.h"

extern "C" uint64_t n51_wifi_native_report_power_statistics13(
    void *controller, void *descriptor, const void *statistics);

namespace {
#if defined(N51_WLAN_POWER_FIELD_RANGES)
struct ReportFieldRange {
    unsigned source;
    unsigned target;
    unsigned length;
};
constexpr ReportFieldRange powerFields[] = {N51_WLAN_POWER_FIELD_RANGES};
#else
struct LegacyPowerStatistics {
    uint32_t throughTxDuration[13];
    uint32_t rxDuration;
    uint32_t scan[12];
    uint32_t hsicThroughMimo[63];
    uint8_t tail[40];
};
static_assert(sizeof(LegacyPowerStatistics) == 396);
#endif
}

extern "C" uint64_t n51_wifi_power_statistics12(
    void *controller, void *descriptor, const void *legacy)
{
    alignas(uint64_t) uint8_t statistics[N51_WLAN_POWER_BYTES] = {};
#if defined(N51_WLAN_POWER_FIELD_RANGES)
    const auto *source = static_cast<const uint8_t *>(legacy);
    for (const auto &field : powerFields) {
        __builtin_memcpy(statistics + field.target, source + field.source, field.length);
    }
#else
    const auto *source = static_cast<const LegacyPowerStatistics *>(legacy);
    if (N51_WLAN_POWER_RX == offsetof(LegacyPowerStatistics, rxDuration) &&
        N51_WLAN_POWER_SCAN == offsetof(LegacyPowerStatistics, scan) &&
        N51_WLAN_POWER_HSIC == offsetof(LegacyPowerStatistics, hsicThroughMimo)) {
        __builtin_memcpy(statistics, legacy, sizeof(*source));
    } else {
        __builtin_memcpy(statistics, source->throughTxDuration, sizeof(source->throughTxDuration));
        __builtin_memcpy(statistics + N51_WLAN_POWER_RX, &source->rxDuration, sizeof(source->rxDuration));
        __builtin_memcpy(statistics + N51_WLAN_POWER_SCAN, source->scan, sizeof(source->scan));
        __builtin_memcpy(statistics + N51_WLAN_POWER_HSIC, source->hsicThroughMimo, sizeof(source->hsicThroughMimo));
    }
#endif
    return n51_wifi_native_report_power_statistics13(controller, descriptor, statistics);
}
