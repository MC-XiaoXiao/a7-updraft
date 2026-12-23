// Apple Inc. 16H88, 17H35, 18H17 and 19H422 Apple80211 request layouts.
#pragma once
#include <stdint.h>
#include <stddef.h>

struct LegacyApple80211Request {
    char interfaceName[16];
    uint32_t type;
    uint32_t value;
    uint32_t length;
    uint32_t alignment28;
    uint64_t userBuffer;
};

struct NativeApple80211Request {
    LegacyApple80211Request prefix;
    uint32_t field40;
    uint32_t alignment44;
};

struct LegacyApple80211ScanResult {
    uint8_t prefix[138];
    uint16_t informationElementLength;
    uint32_t alignment140;
    const uint8_t *informationElements;
};

struct InlineApple80211ScanResult {
    uint8_t prefix[138];
    uint16_t informationElementLength;
    uint8_t informationElements[1024];
};

static_assert(sizeof(LegacyApple80211ScanResult) == 152);
static_assert(offsetof(LegacyApple80211ScanResult, informationElementLength) == 138);
static_assert(offsetof(LegacyApple80211ScanResult, informationElements) == 144);
static_assert(sizeof(InlineApple80211ScanResult) == 1164);
static_assert(offsetof(InlineApple80211ScanResult, informationElementLength) == 138);
static_assert(offsetof(InlineApple80211ScanResult, informationElements) == 140);

// Type 157 has the same userspace descriptor on 17H35 and 18H17.
struct NativeApple80211DebugRequest {
    uint8_t prefix[1460];
    uint32_t alignment1460;
    uint64_t capacity;
    uint64_t userBuffer;
    uint64_t value;
};

// On 18H17 the family clears userBuffer and owns the output allocation
// for the duration of the request. Only the wire prefix is copied back.
struct StagedApple80211DebugRequest {
    NativeApple80211DebugRequest wire;
    uint32_t usesKernelBuffer;
    uint64_t outputCapacity;
    uint8_t *outputBuffer;
};

static_assert(offsetof(StagedApple80211DebugRequest, usesKernelBuffer) ==
              sizeof(NativeApple80211DebugRequest));
static_assert(offsetof(StagedApple80211DebugRequest, outputBuffer) ==
              offsetof(StagedApple80211DebugRequest, outputCapacity) + sizeof(uint64_t));
static_assert(sizeof(StagedApple80211DebugRequest) == 1512);

static_assert(sizeof(LegacyApple80211Request) == 40);
static_assert(sizeof(NativeApple80211Request) == 48);
static_assert(offsetof(LegacyApple80211Request, type) == 16);
static_assert(offsetof(LegacyApple80211Request, value) == 20);
static_assert(offsetof(LegacyApple80211Request, length) == 24);
static_assert(offsetof(LegacyApple80211Request, userBuffer) == 32);
static_assert(offsetof(NativeApple80211Request, field40) == 40);

constexpr uint64_t N51_LEGACY_SIOCSA80211 = 0x802869c8;
constexpr uint64_t N51_LEGACY_SIOCGA80211 = 0xc02869c9;
constexpr uint64_t N51_NATIVE_SIOCSA80211 = 0x803069c8;
constexpr uint64_t N51_NATIVE_SIOCGA80211 = 0xc03069c9;
