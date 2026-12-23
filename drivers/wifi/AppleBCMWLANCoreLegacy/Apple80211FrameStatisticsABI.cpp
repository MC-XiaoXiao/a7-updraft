// Apple Inc. Legacy/native control-management frame counter layouts.
// FrameStatisticsABI.json records the two actual firmware converters.
#include <stdint.h>

extern "C" uint64_t n51_wifi_native_report_frame_statistics13(
    void *controller, void *descriptor, const uint64_t *counters);

extern "C" uint64_t n51_wifi_frame_statistics12(
    void *controller, void *descriptor, const uint64_t *legacy)
{
    // Match the native producer: clear the complete1064-byte record first.
    // This event supplies36 counters; its old544-byte scratch has unwritten fields.
    uint64_t counters[133] = {};
    static_assert(sizeof(counters) == 1064);
    counters[77] = legacy[34]; // Firmware +4
    counters[48] = legacy[20]; // Firmware +8
    counters[84] = legacy[41]; // Firmware +12
    counters[55] = legacy[27]; // Firmware +16
    counters[114] = legacy[56]; // Firmware +20
    counters[102] = legacy[44]; // Firmware +24
    counters[116] = legacy[58]; // Firmware +28
    counters[104] = legacy[46]; // Firmware +32
    counters[122] = legacy[64]; // Firmware +36
    counters[110] = legacy[52]; // Firmware +40
    counters[115] = legacy[57]; // Firmware +44
    counters[103] = legacy[45]; // Firmware +48
    counters[117] = legacy[59]; // Firmware +52
    counters[105] = legacy[47]; // Firmware +56
    counters[123] = legacy[65]; // Firmware +60
    counters[111] = legacy[53]; // Firmware +64
    counters[124] = legacy[66]; // Firmware +68
    counters[112] = legacy[54]; // Firmware +72
    counters[118] = legacy[60]; // Firmware +76
    counters[106] = legacy[48]; // Firmware +80
    counters[119] = legacy[61]; // Firmware +84
    counters[107] = legacy[49]; // Firmware +88
    counters[125] = legacy[67]; // Firmware +92
    counters[113] = legacy[55]; // Firmware +96
    counters[25] = legacy[11]; // Firmware +100
    counters[3] = legacy[3]; // Firmware +104
    counters[26] = legacy[12]; // Firmware +108
    counters[4] = legacy[4]; // Firmware +112
    counters[27] = legacy[13]; // Firmware +116
    counters[5] = legacy[5]; // Firmware +120
    counters[22] = legacy[8]; // Firmware +124
    counters[0] = legacy[0]; // Firmware +128
    counters[23] = legacy[9]; // Firmware +132
    counters[1] = legacy[1]; // Firmware +136
    counters[24] = legacy[10]; // Firmware +140
    counters[2] = legacy[2]; // Firmware +144
    return n51_wifi_native_report_frame_statistics13(controller, descriptor, counters);
}
