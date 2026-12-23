// Apple Inc. 16H88 ioctl/request bodies with the 17H35 command-size ABI at native entry points.
#include "Apple80211RequestABI.h"
#include "NativeWiFiCoreLayout.h"

extern "C" uint64_t n51_legacy_ioctl_body(void *, void *, void *, void *, uint64_t, void *)
    __asm__("_n51_wifi_core_code_fffffff007ff9778");
extern "C" uint64_t n51_native_family_ioctl(void *, void *, void *, void *, uint64_t, void *)
    __asm__("_n51_wifi_native_family_ioctl");
extern "C" uint64_t n51_legacy_request_body(void *, uint32_t, uint32_t, void *, void *)
    __asm__("_n51_wifi_core_code_fffffff007ffa048");
extern "C" uint64_t n51_legacy_virtual_request_body(void *, uint32_t, uint32_t, void *, void *)
    __asm__("_n51_wifi_core_code_fffffff007ffaa0c");
extern "C" uint64_t n51_legacy_debug_request(void *, void *)
    __asm__("_n51_wifi_core_code_fffffff00800251c");

namespace {
struct __attribute__((packed)) LegacyApple80211DebugTail {
    uint32_t capacity;
    uint64_t userBuffer;
    uint32_t value;
};

constexpr size_t debugTailOffset = offsetof(NativeApple80211DebugRequest, alignment1460);
constexpr size_t legacyDebugValueOffset = debugTailOffset + offsetof(LegacyApple80211DebugTail, value);
static_assert(sizeof(NativeApple80211DebugRequest) == 1488);
static_assert(debugTailOffset == 1460);
static_assert(offsetof(NativeApple80211DebugRequest, capacity) == 1464);
static_assert(offsetof(NativeApple80211DebugRequest, userBuffer) == 1472);
static_assert(offsetof(NativeApple80211DebugRequest, value) == 1480);
static_assert(sizeof(LegacyApple80211DebugTail) == 16);
static_assert(debugTailOffset + offsetof(LegacyApple80211DebugTail, userBuffer) == 1464);
static_assert(legacyDebugValueOffset == 1472);
}

// The family owns this copyin buffer until the synchronous request returns.
// CoreDbg uses 32-bit lengths. Its fallback can observe the 32-bit value write.
extern "C" uint64_t n51_wifi_core_debug13(void *core, NativeApple80211DebugRequest *request)
{
    if (request == nullptr)
        return n51_legacy_debug_request(core, request);

    auto *bytes = reinterpret_cast<uint8_t *>(request);
    uint8_t nativeTail[sizeof(*request) - debugTailOffset];
    __builtin_memcpy(nativeTail, bytes + debugTailOffset, sizeof(nativeTail));
    const LegacyApple80211DebugTail legacy = {
        static_cast<uint32_t>(request->capacity),
        request->userBuffer,
        static_cast<uint32_t>(request->value),
    };
    __builtin_memcpy(bytes + debugTailOffset, &legacy, sizeof(legacy));

    const uint64_t result = n51_legacy_debug_request(core, request);
    uint32_t value;
    __builtin_memcpy(&value, bytes + legacyDebugValueOffset, sizeof(value));
    __builtin_memcpy(bytes + debugTailOffset, nativeTail, sizeof(nativeTail));
    __builtin_memcpy(bytes + offsetof(NativeApple80211DebugRequest, value), &value, sizeof(value));
    return result;
}

static uint32_t legacyRequestCommand(uint32_t command)
{
    if (command == N51_NATIVE_SIOCSA80211)
        return N51_LEGACY_SIOCSA80211;
    if (command == N51_NATIVE_SIOCGA80211)
        return N51_LEGACY_SIOCGA80211;
    return command;
}

#ifdef N51_WLAN_NATIVE_INLINE_SCAN_RESULT
extern "C" LegacyApple80211ScanResult n51_legacy_scan_result
    __asm__("_n51_wifi_core_data_fffffff00893c068");

// Both request paths borrow the donor's single static record under the Core gate.
static InlineApple80211ScanResult inlineScanResult;

using LegacyRequest = uint64_t (*)(void *, uint32_t, uint32_t, void *, void *);

static uint64_t nativeScanRequest(LegacyRequest request, void *core, uint32_t command,
                                  uint32_t type, void *interface, void *payload)
{
    if (command == N51_NATIVE_SIOCGA80211 && type == 103) {
        // GET 103 supplies a record buffer, unlike GET 11's borrowed pointer.
        LegacyApple80211ScanResult source;
        const auto status = request(core, N51_LEGACY_SIOCGA80211, type, interface, &source);
        if (status != 0)
            return status;

        auto &result = *static_cast<InlineApple80211ScanResult *>(payload);
        __builtin_memcpy(&result, &source,
                         offsetof(InlineApple80211ScanResult, informationElements));
        __builtin_memset(result.informationElements, 0, sizeof(result.informationElements));
        // Preserve the selected native BSS packer's length and copy predicate.
        if (source.informationElementLength != 0 && source.informationElementLength <= 1024)
            __builtin_memcpy(result.informationElements, source.informationElements,
                             source.informationElementLength);
        return status;
    }

    if (command != N51_NATIVE_SIOCGA80211 || type != 11)
        return request(core, legacyRequestCommand(command), type, interface, payload);

    // GET 11 never reads its output slot and may succeed without writing it.
    void *record = nullptr;
    const auto status = request(core, legacyRequestCommand(command), type, interface, &record);
    if (record != &n51_legacy_scan_result)
        return status;

    const auto &source = n51_legacy_scan_result;
    __builtin_memcpy(&inlineScanResult, &source,
                     offsetof(InlineApple80211ScanResult, informationElements));
    __builtin_memset(inlineScanResult.informationElements, 0,
                     sizeof(inlineScanResult.informationElements));
    // 19H422 BSS packing preserves the length and copies only lengths 1..1024.
    if (source.informationElementLength != 0 && source.informationElementLength <= 1024)
        __builtin_memcpy(inlineScanResult.informationElements, source.informationElements,
                         source.informationElementLength);
    *static_cast<void **>(payload) = &inlineScanResult;
    return status;
}
#endif

// The native family also calls these request slots after its per-type copyin.
extern "C" uint64_t n51_wifi_core_request13(void *core, uint32_t command, uint32_t type,
                                           void *interface, void *payload)
{
#ifdef N51_WLAN_NATIVE_INLINE_SCAN_RESULT
    return nativeScanRequest(n51_legacy_request_body, core, command, type, interface, payload);
#else
    return n51_legacy_request_body(core, legacyRequestCommand(command), type, interface, payload);
#endif
}

extern "C" uint64_t n51_wifi_core_virtual_request13(void *core, uint32_t command, uint32_t type,
                                                   void *interface, void *payload)
{
#ifdef N51_WLAN_NATIVE_INLINE_SCAN_RESULT
    return nativeScanRequest(n51_legacy_virtual_request_body, core, command, type, interface, payload);
#else
    return n51_legacy_virtual_request_body(core, legacyRequestCommand(command), type, interface, payload);
#endif
}

extern "C" uint64_t n51_wifi_core_ioctl13(void *core, void *interface, void *virtualInterface,
                                         void *context, uint64_t command, void *request)
{
    if (command == N51_NATIVE_SIOCSA80211)
        command = N51_LEGACY_SIOCSA80211;
    else if (command == N51_NATIVE_SIOCGA80211)
        command = N51_LEGACY_SIOCGA80211;
    return n51_legacy_ioctl_body(core, interface, virtualInterface, context, command, request);
}

extern "C" uint64_t n51_wifi_core_parent_ioctl12(void *core, void *interface, void *virtualInterface,
                                                void *context, uint64_t command, void *request)
{
    if (command == N51_LEGACY_SIOCSA80211)
        command = N51_NATIVE_SIOCSA80211;
    else if (command == N51_LEGACY_SIOCGA80211)
        command = N51_NATIVE_SIOCGA80211;
    // Preserve the original pointer so the native parent also sees field40.
    return n51_native_family_ioctl(core, interface, virtualInterface, context, command, request);
}
