/* Apple Inc. 16H88 D2089 five-point USB input-current calibration. */
#pragma once
#include <stdint.h>
namespace D2089Calibration {
inline uint32_t inputCurrent(uint32_t target, const int32_t *calibration)
{
    if (!calibration) return target;
    int32_t p100 = calibration[0], p500 = calibration[1], p1000 = calibration[2];
    int32_t p2100 = calibration[3], p2400 = calibration[4];
    uint32_t adjusted = 0;
    auto interpolate = [](uint32_t a, uint32_t b, int32_t width, uint32_t origin, uint32_t target) {
        int32_t slope = int32_t(b - a) / width;
        uint64_t product = uint64_t(int64_t(slope) * int64_t(int32_t((target << 16) - origin)));
        return uint32_t(int32_t(a + uint32_t(product >> 16)) >> 16);
    };
    if (target - 76 <= 161 && p100) {
        uint32_t measured = int32_t(uint32_t(p100) + 65535) >> 16;
        adjusted = target - (measured >= 100 ? measured - 100 : 0);
    } else if (target - 250 <= 1249 && p500 && p1000) {
        int32_t slope = int32_t(uint32_t(p1000) - uint32_t(p500)) / 40;
        if (uint32_t(slope - 655360) <= 0x50000)
            adjusted = interpolate(63897600U - p500, 127795200U - p1000, 500, 32768000U, target);
        else adjusted = target > 999 ? 950 : target > 499 ? 475 : 250;
    } else if (target >= 1500 && p2100 && p2400) {
        int32_t slope = int32_t(uint32_t(p2400) - uint32_t(p2100)) / 24;
        if (uint32_t(slope - 655360) <= 0x50000)
            adjusted = interpolate(270336000U - p2100, 309657600U - p2400, 300, 137625600U, target);
        else adjusted = target > 2399 ? 2325 : target > 2099 ? 2025 : 950;
    } else if (target >= 1500 && p1000 && p2100) {
        if (target >= 2101) target = 2100;
        int32_t slope = int32_t(uint32_t(p2100) - uint32_t(p1000)) / 88;
        if (uint32_t(slope - 655360) <= 0x50000)
            adjusted = interpolate(127795200U - p1000, 270336000U - p2100, 1100, 65536000U, target);
        else adjusted = target > 2099 ? 2025 : 950;
    }
    if (!adjusted) return target;
    uint32_t high = (120 * target) / 100, low = (80 * target) / 100;
    return high < adjusted ? high : low <= adjusted ? adjusted : low;
}
}
