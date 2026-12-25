// Apple Inc. Legacy and native WLAN ranging result layouts.
#include <stddef.h>
#include <stdint.h>
#include "NativeWiFiCoreLayout.h"

#if N51_WLAN_RANGING_RECORD_BYTES > 288
extern "C" uintptr_t n51_wifi_family_post_primary_legacy(void *, uint64_t, void *, size_t)
    __asm__("_n51_wifi_family_post_primary_legacy_d" N51_WLAN_EVENT_ABI);
extern "C" uintptr_t n51_wifi_family_post_virtual_legacy(void *, uint64_t, void *, size_t)
    __asm__("_n51_wifi_family_post_virtual_legacy_d" N51_WLAN_EVENT_ABI);
extern "C" uintptr_t n51_wifi_native_primary_ranging_event(void *, uint64_t, void *, size_t);
extern "C" uintptr_t n51_wifi_native_virtual_ranging_event(void *, uint64_t, void *, size_t);

namespace {
using PostEvent = uintptr_t (*)(void *, uint64_t, void *, size_t);
constexpr size_t legacyRecordBytes = 288;
constexpr size_t legacySamples = 16;
constexpr size_t legacyFlags = 272;
constexpr size_t sampleCount = 8;
constexpr size_t legacySampleBytes = 32;
constexpr size_t sampleChannel = 28;

// Keep the result-conversion frame out of the opaque notification path.
[[gnu::noinline]] uintptr_t postEvent(void *interface, uint64_t event, void *payload, size_t bytes,
                                     PostEvent legacy, PostEvent native)
{
    if (static_cast<uint32_t>(event) != 85 || (payload && bytes != legacyRecordBytes)) {
        return legacy(interface, event, payload, bytes);
    }
    if (!payload) {
        return native(interface, event, payload, bytes);
    }

    auto *source = static_cast<uint8_t *>(payload);
    alignas(uint64_t) uint8_t result[N51_WLAN_RANGING_RECORD_BYTES] = {};
    __builtin_memcpy(result + N51_WLAN_RANGING_MAC_OFFSET, source + 4, 6);
    for (size_t sample = 0; sample < sampleCount; ++sample) {
        __builtin_memcpy(result + N51_WLAN_RANGING_SAMPLE_OFFSET +
                         sample * N51_WLAN_RANGING_SAMPLE_STRIDE,
                         source + legacySamples + sample * legacySampleBytes, legacySampleBytes);
    }
    __builtin_memcpy(result + N51_WLAN_RANGING_FLAGS_OFFSET, source + legacyFlags, 12);

    const auto status = native(interface, event, result, sizeof(result));
    // The native post consumes a stack record synchronously and updates these fields.
    __builtin_memcpy(source + legacyFlags, result + N51_WLAN_RANGING_FLAGS_OFFSET, 4);
    for (size_t sample = 0; sample < sampleCount; ++sample) {
        __builtin_memcpy(source + legacySamples + sample * legacySampleBytes + sampleChannel,
                         result + N51_WLAN_RANGING_SAMPLE_OFFSET +
                         sample * N51_WLAN_RANGING_SAMPLE_STRIDE + sampleChannel, sizeof(uint16_t));
    }
    return status;
}
}

extern "C" uintptr_t n51_wifi_family_post_primary12(void *interface, uint64_t event,
                                                    void *payload, size_t bytes)
{
#if N51_WLAN_RANGING_NOTIFICATION_BYTES
    if (static_cast<uint32_t>(event) == 84) {
        return n51_wifi_native_primary_ranging_event(interface, event, payload, bytes);
    }
#endif
    return postEvent(interface, event, payload, bytes,
                     n51_wifi_family_post_primary_legacy, n51_wifi_native_primary_ranging_event);
}

extern "C" uintptr_t n51_wifi_family_post_virtual12(void *interface, uint64_t event,
                                                    void *payload, size_t bytes)
{
#if N51_WLAN_RANGING_NOTIFICATION_BYTES
    if (static_cast<uint32_t>(event) == 84) {
        return n51_wifi_native_virtual_ranging_event(interface, event, payload, bytes);
    }
#endif
    return postEvent(interface, event, payload, bytes,
                     n51_wifi_family_post_virtual_legacy, n51_wifi_native_virtual_ranging_event);
}
#endif
