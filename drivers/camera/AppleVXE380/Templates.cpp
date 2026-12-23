/* Firmware templates restored from N51 AppleVXE380 445.6.0.
 * Original implementation: Apple Inc. / Imagination Technologies. */
#include "Template.h"
#include "EncodeInternal.h"
#include <libkern/libkern.h>

namespace {
UInt8 &b(void *p, UInt32 o) { return VXEField<UInt8>(p, o); }
UInt16 &h(void *p, UInt32 o) { return VXEField<UInt16>(p, o); }
UInt32 &u(void *p, UInt32 o) { return VXEField<UInt32>(p, o); }
UInt64 &q(void *p, UInt32 o) { return VXEField<UInt64>(p, o); }
UInt8 *at(void *p, UInt32 o) { return static_cast<UInt8 *>(p) + o; }
UInt32 device(AppleVXE380Driver *d) {
    return VXEField<VXE380DeviceInfo *>(d, 256)->getDeviceType(b(d, 201), b(d, 202));
}
void originalAssert(UInt32 line) {
    printf("IMG_ASSERT - f: %s l: %d\n",
        "/BuildRoot/Library/Caches/com.apple.xbs/Sources/AppleVXE380/AppleVXE380-445.6/topazhp_v2/omx_components/topaz_hp/libraries/encode_api/code/hostcode.c", line);
}
SInt32 clampMV(SInt32 v) {
    if (v >= 1023) v = 1023;
    if (v <= -1024) v = SInt16(-1024);
    return v;
}

// Donor entry 0xfffffff0086f99b8.
void prepareMV(AppleVXE380Driver *d, SInt32 current, SInt32 reference, SInt32 second,
               SInt8 flags, UInt32 useLimit, void *out, UInt32 macroblocks, UInt8 special) {
    UInt32 direct, scale;
    if (flags < 0) {
        SInt32 distance = 2 * reference - 2 * second;
        SInt32 rounded = distance < 0 ? distance | 1 : distance;
        SInt32 multiplier = ((((rounded >> 1) + (rounded >> 31)) ^ (rounded >> 31)) + 0x4000) / distance;
        SInt32 firstScale = clampMV((multiplier * (2 * current - 2 * second) + 32) >> 6);
        SInt32 secondScale = clampMV((multiplier * (2 * current - 2 * reference) + 32) >> 6);
        direct = (firstScale & 0x7ff) | 0x100000;
        scale = (firstScale & 0x7ff) | ((secondScale & 0x7ff) << 16);
    } else if (reference == second) { direct = 0x100000; scale = 0x1000100; }
    else {
        SInt32 v = clampMV(((current - second) << 8) / (current - reference));
        scale = ((v & 0x7ff) << 16) | 0x100; direct = 0x100000;
    }
    UInt32 config;
    if (current != 0) {
        UInt32 hardware = device(d);
        SInt32 first = current - reference;
        SInt32 secondDistance = current - second;
        if (hardware != 244) {
            if (first < 0) first = -first;
            if (secondDistance < 0) secondDistance = -secondDistance;
        }
        SInt32 initial = first > 1 ? 1 : 2;
        if ((flags & 0x80) == 0) { secondDistance = first; first = initial; }
        SInt32 secondIndex = (secondDistance <= 1 ? 1 : secondDistance) - 1;
        if (secondDistance > 4) secondIndex = 3;
        SInt32 firstIndex = (first <= 1 ? 1 : first) - 1;
        if (first > 4) firstIndex = 3;
        if ((firstIndex | UInt32(secondIndex)) >= 4) originalAssert(535);
        config = ((firstIndex & 3) << 26) | ((secondIndex & 3) << 24) | 0x40030d07;
    } else config = 1073941767;
    UInt32 value;
    if (device(d) == 244) {
        UInt32 selected = config | (useLimit != 0 ? 545259520 : 0x800000);
        UInt32 restricted = macroblocks >> 6 > 0xef0 || flags < 0 ? config | 0x800000 : config;
        value = special != 0 ? restricted : selected;
    } else value = config | (useLimit != 0 ? 545259520 : 0x800000);
    u(out, 0) = scale; u(out, 4) = direct; u(out, 8) = value;
}

// Donor entry 0xfffffff0086f9c30.
void prepareMVTable(AppleVXE380Driver *d, void *video) {
    UInt32 width = (h(video, 24) + 15) & 0x1fff0;
    UInt32 height = (h(video, 26) + 15) & 0x1fff0;
    UInt32 macroblocks = ((width * height) >> 8) * u(video, 6560);
    u(video, 5496) = 268698371; q(video, 5488) = 0x10010001000100ull;
    prepareMV(d, 0, 0, 0, 0, b(video, 8721), at(video, 5488), macroblocks, b(video, 16));
    for (UInt32 i = 0; i != 8; ++i) {
        void *record = at(video, 5500 + 12 * i);
        u(record, 8) = 268698371; q(record, 0) = 0x10010001000100ull;
        prepareMV(d, i + 1, 0, 0, 0, b(video, 8721), record, macroblocks, b(video, 16));
    }
    UInt8 *table = VXEField<UInt8 *>(video, 5616);
    if (table == nullptr) { printf("TOPAZ ERROR: psVideoContext->pMVSettingsBTable bad\n"); return; }
    UInt64 hierarchy = q(video, 5656);
    for (UInt32 row = 0; row != 7; ++row) {
        for (UInt32 i = 0; i != row + 1; ++i) {
            void *record = table + row * 128 + i * 12;
            u(record, 8) = 277086979; q(record, 0) = 0x10010001000100ull;
            prepareMV(d, i + 1, row + 2, 0, SInt8(128), b(video, 8721), record, macroblocks, b(video, 16));
        }
    }
    if (hierarchy != 0) {
        UInt8 *out = VXEField<UInt8 *>(video, 5656);
        if (out != nullptr) {
            for (UInt32 i = 0; i != 7; ++i) {
                void *record = table + i * 128 + 12 * (i >> 1);
                UInt64 first = q(record, 0); u(out, 8) = u(record, 8); q(out, 0) = first; out += 12;
            }
        } else printf("TOPAZ ERROR: psVideoContext->pMVSettingsHierarchical bad\n");
    }
}

// Donor entry 0xfffffff0086f9384.
void prepareRateControl(AppleVXE380Driver *d, void *video, void *out, void *rate) {
    UInt32 bitrate = u(rate, 0);
    if (bitrate == 0) { bitrate = 640000; u(rate, 0) = bitrate; }
    UInt32 slice = u(rate, 12);
    if (slice == 0) { slice = (h(video, 16) >> 4) * (h(video, 26) >> 4); u(rate, 12) = slice; }
    UInt32 fps = u(rate, 16);
    if (fps == 0) { fps = 30; u(rate, 16) = fps; }
    UInt32 width = h(video, 16), height = h(video, 26);
    SInt32 effectiveFPS = width >= 177 ? fps : 30;
    SInt32 initialQP = u(rate, 8);
    b(out, 64) = initialQP; b(out, 67) = width >> 4;
    h(out, 6) = slice; h(out, 4) = (height >> 4) * (width >> 4);
    UInt32 slices = h(out, 4) / slice; h(out, 8) = slices;
    UInt32 intraPeriod = u(rate, 24);
    h(out, 10) = intraPeriod; h(out, 12) = h(rate, 52); u(out, 28) = bitrate;
    h(out, 58) = b(rate, 74);
    UInt32 rounded = bitrate + (fps >> 1);
    SInt32 bitsPerFrame = rounded / fps; u(out, 16) = bitsPerFrame;
    u(out, 76) = (u(rate, 4) + (fps >> 1)) / fps;
    u(out, 44) = bitrate / fps * intraPeriod;
    UInt32 quarter = bitsPerFrame / SInt32(4 * slices);
    u(out, 20) = quarter; u(out, 24) = quarter / slice;
    h(out, 48) = initialQP; h(out, 50) = initialQP; h(out, 14) = h(rate, 54);
    SInt32 bufferFrames;
    if (fps <= rounded) {
        SInt32 half = bitsPerFrame >= 0 ? bitsPerFrame : bitsPerFrame + 1;
        bufferFrames = (u(rate, 20) + (half >> 1)) / UInt32(bitsPerFrame);
    } else { if (b(video, 8708) == 0) originalAssert(158); bufferFrames = 30; }
    u(out, 72) = 0; b(out, 71) = 0;
    UInt32 standard = u(video, 12);
    if (standard == 2) {
        double ratio = double(bitrate) / double(SInt32(effectiveFPS * width * height));
        b(out, 66) = 51; u(video, 5460) = h(out, 6);
        SInt32 minQP = VXEField<SInt16>(rate, 28);
        if (h(rate, 28) == 0) {
            SInt32 v;
            if (ratio >= 0.5) v = 4;
            else if (ratio <= 0.133) v = SInt32(ratio * -100.0 + 30.0);
            else v = SInt32(ratio * -40.0 + 22.0);
            if (bufferFrames < 20) v += 2;
            minQP = v - (bufferFrames > 40 && v > 0);
            if (minQP > 1 && h(out, 4) > 2000) minQP -= 2;
        }
        if (minQP <= 4) minQP = (minQP & ~0xff) | 4;
        b(out, 65) = minQP;
        SInt32 qp = b(out, 64);
        if (qp == 0) {
            if (ratio < 0.050568) qp = SInt32(ratio * -78.1 + 45.0);
            else if (ratio < 0.202272) qp = SInt32(ratio * -72.51 + 44.0);
            else if (ratio < 0.40454321) qp = SInt32(ratio * -24.72 + 34.0);
            else if (ratio < 0.80908642) qp = SInt32(ratio * -19.78 + 32.0);
            else if (ratio < 1.01135803) qp = SInt32(ratio * -9.89 + 25.0);
            else qp = SInt32(ratio * -4.95 + 18.0);
            if (bufferFrames < 20 || u(rate, 24) <= 19) qp += 2;
            if (h(out, 4) > 2000) qp -= 2;
        }
        SInt32 clipped = qp >= 49 ? 49 : qp;
        if (clipped < UInt8(minQP)) clipped = (clipped & ~0xff) | UInt8(minQP);
        b(out, 64) = clipped;
        if (ratio <= 0.3) u(out, 0) |= 0x20;
    }
    if (u(video, 6604) == 2) {
        if (device(d) == 244) u(out, 0) |= 0x2000;
        h(out, 6) = h(out, 4); h(out, 8) = 1; u(out, 32) = u(rate, 20);
        UInt32 value = u(rate, 0);
        b(out, 68) = value >> 10 > 0x270 ? (value >= 2000000 ? (value >= 8000000 ? 8 : 6) : 4) : 2;
    } else if (standard == 2) {
        if (device(d) == 244) u(out, 0) |= 0x1000;
        u(out, 32) = u(rate, 20);
        UInt32 value = u(rate, 0);
        b(out, 68) = value <= 999999 ? 0 : value < 2000000 ? 1 : value <= 3999999 ? 2 : value < 8000000 ? 3 : 4;
    }
    if (b(rate, 57) != 0) u(out, 0) |= 0x100;
    h(out, 62) = u(video, 12) == 2 && u(video, 6604) == 2;
    h(out, 50) = b(out, 64);
    if (device(d) == 244 && b(video, 5432) != 0) u(out, 0) |= 0x8000;
    UInt64 buffer = q(rate, 44); q(out, 36) = buffer; u(rate, 8) = b(out, 64);
    SInt32 total = u(out, 44), difference;
    if (u(out, 16) != 0) difference = (total << 8) / SInt32(u(out, 32) - UInt32(buffer));
    else {
        if (total != 0) originalAssert(404);
        if (u(out, 32) != 0) originalAssert(405);
        difference = u(out, 36);
        if (difference != 0) { originalAssert(406); difference = 0; }
    }
    u(out, 52) = difference;
}

// Donor entry 0xfffffff0086f9e84.
UInt32 prepareSliceParameters(AppleVXE380Driver *d, void *video, void *out,
    UInt32 intra, UInt32 deblock, UInt32 rows, UInt32 bFrame, UInt8 multicore, UInt32 sliceSize) {
    if (video == nullptr) { printf("VXE380 ERROR: psEnc == NULL\n"); return 9; }
    UInt32 macroblocks = ((((h(video, 24) + 15) & 0x1fff0) * ((h(video, 26) + 15) & 0x1fff0u)) >> 8) * u(video, 6560);
    u(out, 0) = 0;
    UInt32 mode = u(video, 5432) & 3;
    UInt32 options = u(video, 5432) & 0xfffffffcu;
    UInt32 standard = u(video, 20);
    if (standard == 2) {
        UInt32 candidate = mode != 3 ? mode : standard;
        mode = candidate <= 1 || bFrame == 0 ? candidate : 1;
        if (device(d) == 244) {
            UInt16 boundary = UInt16(sliceSize << 8);
            if (macroblocks >> 6 <= 0xef0) boundary += 256;
            options |= (boundary & 0x300) | (16 * (sliceSize & 3));
            if (h(video, 8468) != 0) options |= 0x4000;
        }
    }
    UInt32 config;
    if (device(d) != 244) {
        UInt32 limit = b(video, 8724);
        if (limit != 1) limit = limit == 2 ? 0 : macroblocks >> 6 > 0xef0;
        UInt32 boundary = mode != 0 ? (limit ^ 1) + sliceSize : 1;
        if (mode != 0 && boundary > 3) { printf("VXE380D ERROR: uLritcBoundary > 3\n"); return 9; }
        config = (options & 0xffffac8c) | (16 * (sliceSize & 3)) | (mode & 0xffffacff) |
            ((UInt8(limit << 6) ^ 0x40) & 0xc0) | ((boundary & 3) << 8) |
            ((h(video, 8468) & 1) << 14) | ((b(video, 8720) & 1) << 12);
    } else config = options | (macroblocks >> 6 > 0xef0 ? 0 : 0x40) | mode;
    u(out, 8) = config;
    if (intra == 0) u(out, 0) |= bFrame != 0 ? 128 : 1;
    if (device(d) == 244) {
        if (deblock == 2) u(out, 0) |= 0x10000;
        else if (deblock == 0) u(out, 0) |= 0x800;
    } else {
        if ((bFrame | intra) == 0 && b(video, 5484) != 0) u(out, 0) |= 0x200;
        if (bFrame != 0 && b(video, 5486) != 0) u(out, 0) |= 0x400;
    }
    u(out, 4) = intra != 0 ? 0 : bFrame != 0 ? 0x20000 : 0x10000;
    if ((h(video, 24) >> 4) * (rows >> 4) % u(video, 5468) != 0) originalAssert(899);
    static const UInt32 formats[10] = {16, 0, 0, 0, 0, 16, 32, 32, 48, 48};
    UInt32 format = u(video, 48);
    UInt32 formatBits = format - 4 > 9 ? 0 : formats[format - 4];
    UInt32 specialFormat = format == 11 || format == 13 ? 64 : 0;
    if (u(video, 20) == 2) {
        UInt32 encoding;
        if (device(d) == 244) {
            encoding = (specialFormat | formatBits | ((deblock != 1) << 15) | ((multicore != 0) << 7) |
                ((8 * h(out, 0)) & 0x400) | ((h(video, 6598) & 1) << 24) | 0xa0000) ^ 0x402;
        } else encoding = specialFormat | formatBits | ((deblock != 1) << 15) |
            ((bFrame == 0) << 10) | ((multicore != 0) << 7) | 0x20002;
        u(out, 12) = encoding;
        if (h(video, 6596) != 0) {
            u(out, 12) |= 0x10000;
            if ((b(out, 0) & 0x80) != 0) u(out, 12) = encoding | 0x11000;
        }
        if (bFrame == 0) u(out, 12) |= 0x10000;
        else u(out, 12) |= device(d) == 246 ? 266752 : 4608;
    } else if (bFrame != 0) u(out, 12) |= device(d) == 246 ? 266752 : 4608;
    if (b(video, 8457) != 0) u(out, 12) |= 0x200000;
    if (device(d) != 244 && (b(video, 8456) & 6) != 0) {
        UInt32 previous = u(out, 12); u(out, 12) = previous | 0x10000000;
        if ((b(video, 8456) & 4) == 0) u(out, 12) = previous | 0x50000000;
    }
    if (b(video, 8458) != 0) u(out, 12) |= 0x800000;
    return 0;
}

// Donor entry 0xfffffff0086fc530.
void prepareSliceHeader(AppleVXE380Driver *d, UInt8 *dynamic, void *buffer, UInt32 intra,
    UInt32 bFrame, UInt8 deblock, UInt32 auxiliary, UInt8 cabac, UInt8 multicore,
    UInt8 idr, UInt8 flags, void *frame, UInt32 log2Frame, UInt32 log2POC, UInt8 pps) {
    UInt8 params[95];
    params[0] = 4;
    u(params, 4) = intra != 0 ? (idr == 0 ? 2 : 5) : bFrame != 0;
    u(params, 8) = auxiliary; params[15] = deblock; params[16] = multicore;
    h(params, 19) = 0; params[18] = bFrame == 0; params[22] = 0; h(params, 24) = 0;
    params[21] = flags; h(params, 92) = 0xffff; params[94] = 0;
    UInt32 *count = static_cast<UInt32 *>(buffer);
    *count = 9999; UInt8 *records[32]; records[0] = static_cast<UInt8 *>(buffer) + 4;
    VXE380Bitstream writer(d, count, records);
    writer.writeSlice(dynamic, params, cabac, idr, frame, log2Frame, log2POC, pps);
    ++*count;
}

// Donor entry 0xfffffff0086f5458.
void generateSlice(AppleVXE380Driver *d, void *client, void *memory, UInt32 type, UInt8 multicore, UInt32 sliceSize) {
    if (client == nullptr) { printf("TOPAZ ERROR: VIDEO_GenerateSliceParamsTemplate CurrentClient == NULL\n"); return; }
    if (memory == nullptr) { printf("TOPAZ ERROR: pMemoryInfo == NULL\n"); return; }
    void *params = VXEField<void *>(memory, 16);
    if (prepareSliceParameters(d, at(client, 16), params, type < 2, b(client, 5482),
        (h(client, 50) / UInt32(b(client, 5481))) & 0xfff0, type == 3, multicore, sliceSize) != 0) {
        printf("TOPAZ ERROR: PrepareEncodeSliceParams failed\n"); return;
    }
    u(params, 16) = type;
    if (u(client, 36) != 2) { printf("TOPAZ ERROR: psVideoContext->eStandard not recognized\n"); return; }
    prepareSliceHeader(d, at(client, 8768), at(params, 20), type < 2, type == 3,
        b(client, 5482), 0, b(client, 5457), multicore, type == 0, b(client, 6614),
        nullptr, u(client, 10032), u(client, 10036), b(client, 9775));
}

// Donor entry 0xfffffff0086f5684.
void prepareFlags(AppleVXE380Driver *d, void *video, void *rate, UInt32 enabled, void *out) {
    UInt32 value = b(rate, 40) == 0 || enabled == 0 ? 0 : u(video, 60);
    if (device(d) == 244) {
        UInt32 mode = u(video, 6612);
        if (mode <= 6) {
            if (((1u << mode) & 0x5a) != 0) value |= 0x1000;
            else if (mode == 2) value |= 0x2000;
        }
    }
    u(out, 0) = value;
}
}

// Donor entry 0xfffffff0086f55c0.
IOReturn VXE380CreateLongTermHeader(AppleVXE380Driver *d, void *client, UInt32 slot,
    UInt32 intra, UInt32 bFrame, UInt32 multicore, UInt32 idr, void *frame) {
    if (client == nullptr) {
        printf("TOPAZ ERROR: IMG_V_CreateLTHeader CurrentClient == NULL\n");
        return 9;
    }
    if (slot >= 9) {
        printf("TOPAZ ERROR: ui8Slot >= MAX_SOURCE_SLOTS_SL\n");
        return 9;
    }
    void *buffer = VXEField<void *>(client, 3664 + 40 * slot);
    if (buffer == nullptr) {
        printf("TOPAZ ERROR: psVideo->pLtRefHeader[ui8Slot].pvLinAddress == NULL\n");
        return 9;
    }
    prepareSliceHeader(d, at(client, 8768), buffer, intra, bFrame, b(client, 5482),
        0, b(client, 5457), multicore, idr, b(client, 6614), frame,
        u(client, 10032), u(client, 10036), b(client, 9775));
    return 0;
}

// Donor entries 0xfffffff0086f5234 / 0xfffffff0086f5280.
UInt32 VXE380PrepareTemplates(AppleVXE380Driver *d, void *client, UInt32 sliceSize) {
    if (client == nullptr) { printf("TOPAZ ERROR: IMG_V_PrepateTemplates CurrentClient == NULL\n"); return 9; }
    if (u(client, 36) != 2) { printf("TOPAZ ERROR: psEnc->psVideo.eStandard not recognized\n"); return 9; }
    void *rate = at(client, 6560); void *video = at(client, 16);
    prepareMVTable(d, video); u(client, 76) = 0;
    if (device(d) == 244) {
        UInt32 mode = u(client, 6628);
        if (mode <= 6) {
            if (((1u << mode) & 0x5a) != 0) u(client, 76) |= 0x1000;
            else if (mode == 2) u(client, 76) |= 0x2000;
        }
    }
    if (b(rate, 40) != 0) { u(client, 76) |= 0x10; prepareRateControl(d, at(client, 24), at(client, 76), rate); }
    else {
        b(client, 140) = u(rate, 8); UInt32 widthMB = h(client, 40) >> 4; b(client, 143) = widthMB;
        UInt32 slice = u(rate, 12); h(client, 82) = slice;
        UInt16 macroblocks = (h(client, 50) >> 4) * widthMB;
        h(client, 80) = macroblocks; h(client, 84) = macroblocks / slice; u(client, 5484) = UInt16(slice);
    }
    for (UInt32 type = 0; type != 4; ++type) generateSlice(d, client, at(client, 3000 + 40 * type), type, b(client, 5476), sliceSize);
    prepareFlags(d, video, rate, 1, at(client, 5468)); prepareFlags(d, video, rate, 0, at(client, 5472));
    return 0;
}

// Donor entries 0xfffffff0086f50b4 / 0xfffffff0086fc4ac.
UInt32 VXE380PrepareSequenceHeader(AppleVXE380Driver *d, void *video, UInt32 widthMB,
    UInt32 heightMB, UInt8 value9918, void *sequenceParams, void *crop, void *profile, UInt8 special) {
    b(profile, 15) = 0;
    void *buffer = VXEField<void *>(video, 2760);
    UInt32 *count = static_cast<UInt32 *>(buffer); *count = 9999;
    UInt8 *records[32]; records[0] = static_cast<UInt8 *>(buffer) + 4;
    VXE380Bitstream writer(d, count, records);
    writer.writeSPS(profile, crop, nullptr, special); ++*count;
    return 0;
}

// Donor entries 0xfffffff0086f50fc / 0xfffffff0086fc3d8.
UInt32 VXE380PreparePictureHeader(AppleVXE380Driver *d, void *video, void *rate,
    void *parameters, SInt32 qp, UInt8 special) {
    UInt8 params[11];
    params[0] = b(parameters, 471); params[1] = b(parameters, 472); params[2] = b(video, 5441) != 0;
    params[3] = b(video, 3544); params[4] = b(video, 3545); params[5] = qp;
    params[6] = b(video, 8463) != 0; params[7] = b(video, 8462) != 0;
    params[8] = 0; params[9] = 1; params[10] = qp;
    void *buffer = VXEField<void *>(video, 2840);
    UInt32 *count = static_cast<UInt32 *>(buffer); *count = 9999;
    UInt8 *records[32]; records[0] = static_cast<UInt8 *>(buffer) + 4;
    VXE380Bitstream writer(d, count, records);
    writer.writePPS(rate, params, special); ++*count;
    return 0;
}
