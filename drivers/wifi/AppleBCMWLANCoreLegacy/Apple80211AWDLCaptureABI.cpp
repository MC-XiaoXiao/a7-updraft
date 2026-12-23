// Apple Inc. N51 capture record and native AWDL v1 event layout.
#include <stddef.h>
#include <stdint.h>

struct AWDLCapture12 {
    uint8_t prefix[48];
    uint32_t firmwareWord;
    uint8_t suffix[12];
};

struct AWDLCaptureV1 {
    AWDLCapture12 common;
    uint32_t extended;
    uint32_t extendedValue;
};

static_assert(sizeof(AWDLCapture12) == 64);
static_assert(offsetof(AWDLCapture12, firmwareWord) == 48);
static_assert(sizeof(AWDLCaptureV1) == 72);

class IO80211VirtualInterface;
struct mbuf;

// The selected Family entry borrows the mbuf. Darwin 21 copies its data into
// a pool-owned IO80211Buffer before submitting the event.
extern "C" void n51_wifi_native_vif_capture13(IO80211VirtualInterface *, mbuf *,
    uint32_t, const AWDLCaptureV1 *, size_t);

extern "C" void n51_wifi_vif_capture12(IO80211VirtualInterface *interface,
    mbuf *packet, uint32_t dlt, const AWDLCapture12 *metadata, size_t)
{
    // Both legacy producers clear the entire record. The native v1 path
    // decodes the word at firmware +56 and leaves the v2 extension clear.
    AWDLCaptureV1 native = {*metadata, 0, 0};
    native.common.firmwareWord = __builtin_bswap32(metadata->firmwareWord);
    n51_wifi_native_vif_capture13(interface, packet, dlt, &native, sizeof(native));
}
