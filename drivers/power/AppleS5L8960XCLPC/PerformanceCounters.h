/* N51AP Cyclone counter configuration, reconstructed from 16H88 CLPC.
 * Event numbers describe A7 hardware. Native iOS 13 sampler objects consume
 * the configuration; their implementation and instance layout are retained.
 */
#pragma once
#include <AppleCLPC/PerformanceSampler.h>

namespace N51CLPC {

using PerformanceEvent = AppleCLPCNative::PerformanceEvent;

constexpr PerformanceEvent event(uint32_t number, const char *name,
                                 uint8_t user = 1, uint8_t kernel = 1)
{
    return {number, 0, name, user, kernel, {0, 0, 0, 0, 0, 0}};
}

class PerformanceCounters {
    PerformanceEvent entries[32] = {
        event(0, "core-cycle"), event(0, "inst"),
        event(0, nullptr, 0, 0), event(0, nullptr, 0, 0), event(0, nullptr, 0, 0),
        event(0x7b, "inst-branch"), event(0x89, "inst-lsu-ldst"), event(0x88, "inst-neon-arith"),
        event(0, "core-cycle-user", 1, 0), event(0, "inst-user", 1, 0),
        event(0x22, "l2c-agent-ld"), event(0x24, "l2c-agent-st"), event(0x20, "l2c-agent-ifetch"),
        event(0xc0, "sync-br-any-misp"), event(0xb4, "sync-dc-load-miss"), event(0xb5, "sync-dc-store-miss"),
        event(0, "core-cycle-kernel", 0, 1), event(0, "inst-kernel", 0, 1),
        event(0xe7, "lsu-rply-ld-bank-conflict"), event(0xdc, "lsu-redir-st-hit-yngr-ld"),
        event(0x6e, "redir-any"), event(0xbb, "sync-br-tar-misp"),
        event(0xb6, "sync-dtlb-miss"), event(0xba, "sync-br-dir-misp"),
        event(0, "core-cycle"), event(0, "inst"),
        event(0x45, "cif-barrier-in-cif"), event(0x9f, "lsu-hwldp-req"), event(0x35, "l2c-victim"),
        event(0x7a, "inst-a64"), event(0x7a, "inst-a32"), event(0x79, "inst-thumb"),
    };
    uint32_t count;

public:
    explicit PerformanceCounters(uint32_t analysisLevel) : count(analysisLevel > 1 ? 32 : 8)
    {
        if (analysisLevel) {
            entries[2] = event(0x23, "l2c-agent-ld-miss");
            entries[3] = event(0x25, "l2c-agent-st-miss");
            entries[4] = event(0x21, "l2c-agent-ifetch-miss");
        }
    }

    uint32_t eventCount() const { return count; }
    uint32_t bankCount() const { return count / 8; }
    const PerformanceEvent *data() const { return entries; }
    PerformanceEvent *data() { return entries; }
};

}
