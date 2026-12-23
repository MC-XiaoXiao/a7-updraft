#pragma once
#include <stdint.h>

namespace D2045RTC {
inline uint64_t counter(const uint8_t *bytes)
{
    uint64_t raw = 0;
    for (unsigned i = 0; i < 6; ++i) raw |= uint64_t(bytes[i]) << (8 * i);
    return raw >> 1;
}

inline int64_t offset(const uint8_t *seconds, const uint8_t *fraction)
{
    uint64_t raw = uint64_t(fraction[0]) | (uint64_t(fraction[1] & 0x7f) << 8);
    for (unsigned i = 0; i < 4; ++i) raw |= uint64_t(seconds[i]) << (15 + 8 * i);
    return int64_t(raw << 17) >> 17;
}

inline void encodeOffset(uint64_t ticks, uint8_t *seconds, uint8_t *fraction)
{
    for (unsigned i = 0; i < 4; ++i) seconds[i] = ticks >> (15 + 8 * i);
    fraction[0] = ticks;
    fraction[1] = (ticks >> 8) & 0x7f;
}
}
