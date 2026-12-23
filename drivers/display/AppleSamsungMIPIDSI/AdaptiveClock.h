/* N51 SAC v4 PLL search, reconstructed from AppleSamsungIP 128.200.2. */
#pragma once
#include <stdint.h>
#include <stddef.h>

namespace N51DSI {
struct FrequencyRange { uint64_t minimum, maximum; };
struct Frequency { uint64_t hz; uint32_t pll, noise; };
inline uint64_t ceilDivide(uint64_t a, uint64_t b) { return a / b + (a % b != 0); }

inline bool generateFrequencies(uint64_t nclk, const FrequencyRange *ranges, size_t rangeCount,
                                Frequency *entries, size_t capacity, size_t &count) {
    count = 0;
    if (!nclk || nclk > 3600000000ULL || !ranges || !rangeCount || !entries || !capacity) return false;
    const uint32_t firstP = uint32_t(ceilDivide(nclk, 24000000));
    const uint32_t lastP = uint32_t(nclk / 2000000) < 31 ? uint32_t(nclk / 2000000) : 31;
    for (size_t r = 0; r < rangeCount; ++r) {
        const uint64_t low = ranges[r].minimum, high = ranges[r].maximum;
        if (!low || !high || low > 1800000000ULL || high > 1800000000ULL) return false;
        // The shipped N51 tree contains an inverted second interval. The
        // original search contributes no candidates for that interval.
        if (low > high) continue;
        uint64_t firstS = ceilDivide(1000000000, 2 * high);
        if (!firstS) firstS = 1;
        uint64_t lastS = 3600000000ULL / (2 * low);
        if (lastS > 17) lastS = 17;
        for (uint32_t p = firstP; p <= lastP; ++p) {
            const uint64_t clock = 2 * (1000000 * nclk / p);
            for (uint32_t s = uint32_t(firstS); s <= lastS; ++s) {
                uint64_t vcoLow = 2 * s * low, vcoHigh = 2 * s * high;
                if (vcoLow < 1000000000) vcoLow = 1000000000;
                if (vcoHigh > 3600000000ULL) vcoHigh = 3600000000ULL;
                uint64_t firstM = ceilDivide(1000000 * vcoLow, clock);
                if (firstM < 16) firstM = 16;
                uint64_t lastM = 1000000 * vcoHigh / clock;
                if (lastM > 511) lastM = 511;
                for (uint32_t m = uint32_t(firstM); m <= lastM; ++m) {
                    const uint64_t hz = ceilDivide(clock * m, 2000000 * s);
                    const uint32_t pll = (s - 1) | (p << 4) | (m << 12);
                    size_t i = 0;
                    while (i < count && entries[i].hz < hz) ++i;
                    if (i < count && entries[i].hz == hz) {
                        const uint32_t oldP = (entries[i].pll >> 4) & 31;
                        const uint32_t oldM = (entries[i].pll >> 12) & 511;
                        if (p < oldP || (p == oldP && m <= oldM)) entries[i].pll = pll;
                    } else {
                        if (count == capacity) return false;
                        for (size_t j = count; j > i; --j) entries[j] = entries[j - 1];
                        entries[i] = {hz, pll, 1500000}; ++count;
                    }
                }
            }
        }
    }
    return count != 0;
}
}
