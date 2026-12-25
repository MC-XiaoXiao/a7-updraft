/* AppleVXE380 445.6.0 context and DPB setup restored from N51 16H88. */
#include "Context.h"
#include "SurfaceBuffer.h"
#include "InterruptInternal.h"
#include "Template.h"
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>
#include <mach/vm_param.h>
#include <sys/kdebug_kernel.h>

void AppleVXE380DumpEncoderContext(void *context);

#pragma clang fp contract(off)

#include "VXEAllocator.h"

#if !VXE_HAS_KERN_OS_MALLOC
extern "C" void *n51_vxe_alloc(size_t size) asm("_n51_vxe_alloc");
extern "C" void *operator_new_impl(size_t size) asm("__Znwm");
extern "C" void *n51_vxe_alloc(size_t size) {
    return size ? operator_new_impl(size) : nullptr;
}
#endif

namespace {
inline UInt8 *at(void *p, UInt32 offset) { return static_cast<UInt8 *>(p) + offset; }
inline const UInt8 *at(const void *p, UInt32 offset) { return static_cast<const UInt8 *>(p) + offset; }
inline UInt8 &b(void *p, UInt32 offset) { return VXEField<UInt8>(p, offset); }
inline UInt16 &h(void *p, UInt32 offset) { return VXEField<UInt16>(p, offset); }
inline UInt32 &u(void *p, UInt32 offset) { return VXEField<UInt32>(p, offset); }
inline UInt64 &q(void *p, UInt32 offset) { return VXEField<UInt64>(p, offset); }
inline double &d(void *p, UInt32 offset) { return VXEField<double>(p, offset); }
inline void *&p(void *object, UInt32 offset) { return VXEField<void *>(object, offset); }
inline UInt64 divide64(UInt64 numerator, UInt64 denominator) {
    // ARM UDIV defines division by zero as zero.
    UInt64 result;
    __asm__("udiv %0, %1, %2" : "=r"(result) : "r"(numerator), "r"(denominator));
    return result;
}
} // namespace

// 0xfffffff0086ff768. The 248-byte argument is the native ERC control record.
extern "C" UInt32 VXE380InitializeDefaultERC(void *controller, const void *control) {
    if (!control) { printf("RC2 ERROR: ctrl == NULL\n"); return kIOReturnError; }
    bzero(controller, 0xfd98);
    bzero(at(controller, 64920), 0x19c0);
    memcpy(controller, control, 248);
    for (UInt32 index = 0; index != 2; ++index) {
        d(controller, 71024 + 8 * index) = VXE380ScaleForQuantizer(u(controller, 228));
        d(controller, 71040 + 8 * index) = VXE380ScaleForQuantizer(u(controller, 232));
        q(controller, 64944 + 8 * index) = 0;
        q(controller, 64960 + 8 * index) = 0x41cdcd64ff800000ULL;
    }
    bzero(at(controller, 64976), 0x1774);
    VXE380ResetDefaultERC(controller);
    return 0;
}

// 0xfffffff008705340: the constructor only writes these three fields.
extern "C" void *VXE380ConstructStreamingERC(void *controller) {
    u(controller, 32848) = 0;
    q(controller, 32876) = 0x600000002ULL;
    return controller;
}

// 0xfffffff008705364.
extern "C" UInt32 VXE380InitializeStreamingERC(void *controller, const void *control) {
    if (!control) { printf("VXE380 ERROR: ctrl == NULL\n"); return kIOReturnError; }
    if (VXEField<UInt32>(control, 44)) {
        printf("VXE380 ERROR: BFrames > 0 not supported\n"); return kIOReturnError;
    }
    bzero(controller, 0x7d90);
    memcpy(controller, control, 248);
    UInt32 macroblocks = (u(controller, 36) >> 4) * (u(controller, 32) >> 4);
    u(controller, 252) = macroblocks;
    float estimate = float(double(VXE380RateControlSquareRoot(float(u(controller, 40)) / float(macroblocks))) * -0.29 + 45.15);
    UInt32 quantizer;
    if (!(estimate >= 16.0f)) quantizer = 16;
    else {
        double limited;
        double value = double(estimate), maximum = 45.0;
        __asm__("fmin %d0, %d1, %d2" : "=w"(limited) : "w"(value), "w"(maximum));
        float rounded = float(limited);
        __asm__("fcvtzs %w0, %s1" : "=r"(quantizer) : "w"(rounded));
    }
    u(controller, 248) = quantizer;
    UInt32 frameRate = u(controller, 52);
    if (!frameRate) { frameRate = 60; u(controller, 52) = 60; }
    q(controller, 280) = 0x3ff4cccccccccccdULL;
    u(controller, 31080) = u(controller, 40);
    q(controller, 344) = 0x3fe0000000000000ULL;
    d(controller, 31088) = double(frameRate);
    q(controller, 31096) = 0x4051228a86d71f36ULL;
    UInt32 minimumQP = u(controller, 228);
    if (UInt32(minimumQP - 1) > 50) q(controller, 31104) = 0x3fd596b3354c1227ULL;
    else d(controller, 31104) = VXE380ScaleForQuantizer(minimumQP);
    d(controller, 31112) = u(controller, 92) ? double(u(controller, 92)) / 100.0 : 2.0;
    d(controller, 31120) = u(controller, 96) ? double(u(controller, 96)) / 100.0 : 3.0;
    q(controller, 31136) = 0x3ff0000000000000ULL;
    u(controller, 336) = 0;
    u(controller, 352) = 5;
    u(controller, 31744) = 0;
    const UInt32 unityOffsets[] = {31784, 31856, 31888, 31920};
    for (UInt32 offset : unityOffsets) q(controller, offset) = 0x3ff0000000000000ULL;
    d(controller, 31664) = VXE380ScaleForQuantizer(quantizer);
    q(controller, 31248) = q(controller, 31264) = q(controller, 31280) = 0x3ff0000000000000ULL;
    u(controller, 32880) = u(controller, 236);
    return 0;
}

// 0xfffffff00870972c: the original capture ERC is intentionally unavailable.
extern "C" UInt32 VXE380InitializeCaptureERC(void *, const void *control) {
    printf(control ? "VXE_ERC_CAPTURE ERROR: init not available\n" : "VXE_ERC_CAPTURE ERROR: ctrl == NULL\n");
    return kIOReturnError;
}

// 0xfffffff0086ff290, reached through the constructor thunk at 86ff304.
extern "C" void *VXE380ConstructSoftwareRC(void *controller) {
    q(controller, 0) = 0;
    q(controller, 8) = 0x28000000000ULL;
    u(controller, 16) = 480;
    q(controller, 24) = 0;
    q(controller, 32) = 0x4039000000000000ULL;
    b(controller, 40) = 0;
    q(controller, 48) = 0;
    u(controller, 68) = 16;
    q(controller, 56) = 0x1e000000280ULL;
    b(controller, 64) = 0;
    h(controller, 72) = 0;
    b(controller, 74) = 1;
    q(controller, 80) = 0;
    h(controller, 92) = 0;
    u(controller, 88) = 0xbaaaaaad;
    q(controller, 96) = 0xbaaaaaadbaaaaaadULL;
    u(controller, 104) = 0xbaaaaaad;
    q(controller, 128) = q(controller, 136) = 0;
    return controller;
}

// 0xfffffff0086ff310.
extern "C" void VXE380InitializeSoftwareRC(void *controller, const void *control) {
    if (VXEField<UInt32>(control, 4)) u(controller, 12) = VXEField<UInt32>(control, 4);
    if (VXEField<UInt32>(control, 8)) u(controller, 16) = VXEField<UInt32>(control, 8);
    b(controller, 40) = VXEField<UInt8>(control, 16);
    if (b(controller, 40)) {
        u(controller, 8) = VXEField<UInt32>(control, 32);
        q(controller, 0) = VXEField<UInt64>(control, 24);
        if (!q(controller, 0)) { u(controller, 8) = 0; b(controller, 40) = 0; }
    } else { q(controller, 0) = 0; u(controller, 8) = 0; }
    if (VXEField<UInt32>(control, 12) == 1) {
        UInt32 count = VXEField<UInt32>(control, 36);
        u(controller, 68) = count;
        bool limited;
        UInt8 decrement;
        if (VXEField<UInt8>(control, 41) && VXEField<UInt32>(control, 44)) {
            count = VXEField<UInt32>(control, 44); limited = count < 10; decrement = 2;
        } else { limited = count < 9; decrement = 1; }
        UInt8 referenceCount = limited ? UInt8(count - decrement) : 8;
        b(controller, 73) = referenceCount;
        b(controller, 72) = referenceCount > 1 && VXEField<UInt8>(control, 17);
        b(controller, 92) = VXEField<UInt8>(control, 48);
    }
}

// 16H88 0xfffffff0086ff718.
extern "C" UInt32 VXE380SoftwareRCReferenceCount(const void *controller) {
    return VXEField<UInt8>(controller, 72) ? UInt32(VXEField<UInt8>(controller, 73)) + 1 : 1;
}

// 16H88 0xfffffff008708c7c.
extern "C" UInt32 VXE380StreamingERCReferenceCount(const void *controller) {
    UInt32 count = VXEField<UInt8>(controller, 124) ? VXEField<UInt32>(controller, 32880) + 1 : 1;
    return count + (VXEField<UInt8>(controller, 201) && VXEField<UInt32>(controller, 204));
}

// 16H88 0xfffffff0086ff86c.
UInt32 VXE380ResetDefaultERC(void *controller) {
    u(controller, 252) = (u(controller, 36) >> 4) * (u(controller, 32) >> 4);
    UInt32 frameRate = u(controller, 52);
    if (!frameRate) { frameRate = 30; u(controller, 52) = 30; }
    d(controller, 480) = double(frameRate);
    q(controller, 512) = 0x3ff0000000000000ULL;
    u(controller, 1272) = u(controller, 1360) = u(controller, 1536) = 0;
    const UInt32 unityOffsets[] = {63096,63168,63200,63232,63408,63480,63512,63544};
    for (UInt32 offset : unityOffsets) q(controller, offset) = 0x3ff0000000000000ULL;
    d(controller, 424) = 2.0;
    q(controller, 432) = 0x400147ae147ae148ULL;
    q(controller, 440) = 0x4002a3d70a3d70a4ULL;
    q(controller, 448) = 0x4004000000000000ULL;
    UInt32 quantizer = u(controller, 88);
    if (quantizer == 0xcdcdcdcdU) d(controller, 344) = VXE380ScaleForQuantizer(0);
    else {
        double scale = VXE380ScaleForQuantizer(quantizer >= 52 ? 0 : quantizer);
        d(controller, 344) = u(controller, 44) ? scale / 1.04 : scale;
    }
    q(controller, 356) = 0;
    b(controller, 352) = 0;
    b(controller, 320) = 1;
    q(controller, 324) = 0;
    u(controller, 332) = 1;
    b(controller, 792) = b(controller, 801) = 0;
    q(controller, 1368) = 0x403e000000000000ULL;
    b(controller, 1376) = 0;
    q(controller, 1380) = 0;
    bzero(at(controller, 528), 16);
    bzero(at(controller, 568), 16);
    b(controller, 305) = d(controller, 72) != 0.0;
    d(controller, 584) = VXE380ScaleForQuantizer(u(controller, 228));
    d(controller, 592) = VXE380ScaleForQuantizer(u(controller, 232));
    return 0;
}

// 16H88 0xfffffff0086fdef0.
void VXE380RestoreDPBSnapshot(void *dpb, const void *snapshot, UInt32 frameNumber) {
    UInt32 count = u(dpb, 1716);
    if (count != VXEField<UInt32>(snapshot, 776)) {
        printf("DPBBuffer ERROR: m_ctx.m_num_ref_frame (%d) != s->num_ref_frame (%d) in SetDPBSnapShot -> not supported yet -> fail\n",
               count, VXEField<UInt32>(snapshot, 776)); return;
    }
    if (UInt32(count + 1) < 2) {
        printf("H264 DPB SetDPBSnapShot ERROR (%d): F %d m_ctx.m_num_ref_frame (%d) < 2\n",
               u(dpb, 20), frameNumber, count); return;
    }
    UInt64 index = 0;
    do {
        const void *record = at(snapshot, UInt32(48 * index));
        UInt64 candidate = 0;
        while (u(dpb, UInt32(296 + 8 * candidate)) != VXEField<UInt32>(record, 0) ||
               (b(dpb, 32) && u(dpb, UInt32(300 + 8 * candidate)) != VXEField<UInt32>(record, 4))) {
            if (candidate++ >= count) {
                printf("DPBBuffer ERROR: could not find any surface ID passed in SetDPBSnapShot\n"); return;
            }
        }
    } while (index++ < count);
    u(dpb, 1704) = VXEField<UInt32>(snapshot, 768);
    u(dpb, 1712) = VXEField<UInt32>(snapshot, 772);
    u(dpb, 1720) = VXEField<UInt32>(snapshot, 780);
    u(dpb, 1708) = 0;
    index = 0;
    do {
        const void *record = at(snapshot, UInt32(48 * index));
        void *entry = at(dpb, UInt32(80 * index));
        u(entry, 452) = VXEField<UInt32>(record, 8);
        u(entry, 444) = VXEField<UInt32>(record, 16);
        u(entry, 448) = VXEField<UInt32>(record, 12);
        u(entry, 440) = UInt32(index);
        q(entry, 456) = VXEField<UInt64>(record, 24);
        u(entry, 464) = VXEField<UInt32>(record, 20);
        b(entry, 484) = 0;
        q(entry, 476) = VXEField<UInt64>(record, 40);
        h(entry, 468) = VXEField<UInt16>(record, 32);
        h(entry, 472) = VXEField<UInt16>(record, 36);
        h(entry, 470) = b(dpb, 32) ? VXEField<UInt16>(record, 34) : 0;
        h(entry, 474) = b(dpb, 32) ? VXEField<UInt16>(record, 38) : 0;
        UInt64 candidate = 0;
        UInt32 currentCount = u(dpb, 1716);
        do {
            if (u(dpb, UInt32(296 + 8 * candidate)) == VXEField<UInt32>(record, 0)) {
                memcpy(at(entry, 488), at(dpb, UInt32(40 + 16 * candidate)), 16); break;
            }
        } while (candidate++ < currentCount);
        p(entry, 424) = index == currentCount ? nullptr : at(dpb, 424 + 80 * UInt32(index + 1));
        p(entry, 432) = index ? at(entry, 344) : nullptr;
    } while (index++ < u(dpb, 1716));
}

namespace {
UInt32 device(AppleVXE380Driver *driver) {
    return VXEField<VXE380DeviceInfo *>(driver, 256)->getDeviceType(b(driver, 201), b(driver, 202));
}

// 0xfffffff0086f6130.
void initializeBiasFlags(void *bias, void *video) {
    UInt32 flags = h(bias, 80) != 0;
    UInt32 initial = flags | 2;
    bool both = false;
    if (h(bias, 82)) { flags |= 2; both = h(bias, 80) != 0; }
    if (h(bias, 84)) flags = both ? initial : flags | 4;
    UInt32 highFlags = h(bias, 88) ? 0x4000 : 0;
    if (h(bias, 86)) flags |= 0x10;
    if (h(bias, 90)) flags |= 0x200;
    else if (h(bias, 92)) flags |= 0x100;
    u(video, 5428) = flags;
    UInt32 lowFlags = (u(bias, 100) & 3) | highFlags;
    if (h(bias, 94)) lowFlags |= 8;
    if (h(bias, 96)) lowFlags |= 4;
    if (h(bias, 98)) h(video, 6588) = 0;
    u(video, 5424) = lowFlags;
}

// 0xfffffff0086f61ec.
void initializeFlatGOP(AppleVXE380Driver *driver, UInt16 *gop, UInt8 bframes, UInt8 reference, UInt8 *counts) {
    if (device(driver) == 244) {
        gop[0] = (gop[0] & 3) | 0x3c;
        ++counts[1];
        gop[0] = (gop[0] & 0xfffc) | 1;
        for (UInt32 index = 1; index != 8; ++index) {
            gop[index] = ((8 * UInt8(index) - 8) & 0xf8) | (gop[index] & 3) | 0x1000;
            ++counts[2];
            gop[index] = (gop[index] & 0xfffc) | 2;
        }
    } else {
        gop[0] = ((reference & 15) << 8) | 0x3d;
        ++counts[UInt8(reference + 1)];
        UInt8 highest = UInt8(reference + 1) == UInt32(reference) + 1 ? UInt8(reference + 1) : reference;
        for (UInt32 index = 0; index != 56; index += 8) {
            gop[index / 8 + 1] = (((reference & 15) << 8) & 0xfff) |
                (UInt32(UInt8(reference + 1)) << 12) | index | 2;
            counts[UInt8(highest + 1)] = bframes;
        }
    }
}

// 0xfffffff0086f8fe4. The two reference lists recurse in the original order.
void initializeHierarchicalGOP(UInt16 *gop, UInt8 *index, SInt32 first, UInt8 last,
                               UInt8 reference0, UInt32 reference1, UInt32 level, UInt8 *counts) {
    UInt8 span = UInt8(last - first);
    if (span == 1) return;
    UInt8 previousReference = reference0;
    SInt32 middle = first + ((span & 0xfe) >> 1);
    UInt16 referenceBits = UInt16(reference1 << 12);
    do {
        SInt32 currentMiddle = middle;
        UInt32 currentSpan = span;
        gop[*index] = (gop[*index] & 0xfffb) | (4 * (span > 2));
        gop[*index] = (gop[*index] & 0xff07) | (8 * (middle & 0x1f));
        UInt16 previousBits = (previousReference & 15) << 8;
        UInt8 firstReference = previousReference;
        UInt8 maximumReference = previousReference >= reference1 ? previousReference : UInt8(reference1);
        previousReference = UInt8(level);
        gop[*index] = (gop[*index] & 0xfff) | referenceBits;
        gop[*index] = (gop[*index] & 0xf0ff) | previousBits;
        ++counts[maximumReference + 1];
        gop[*index] = (gop[*index] & 0xfffc) | 2;
        ++*index;
        if (currentSpan >= 4)
            initializeHierarchicalGOP(gop, index, SInt8(first), UInt8(SInt8(currentMiddle)), firstReference,
                UInt8(level), UInt8(level + 1), counts);
        if (currentSpan <= 2) break;
        level = previousReference + 1;
        span = UInt8(last - currentMiddle);
        middle = currentMiddle + (UInt32(span) >> 1);
        first = currentMiddle;
    } while (span != 1);
}
} // namespace

void *VXE380DPB::operator new(size_t size) { return vxeAllocate(size); }
void VXE380DPB::operator delete(void *memory) { vxeFree(memory); }

// 16H88 0xfffffff0086fd870; 86fdb9c branches directly to this constructor.
VXE380DPB::VXE380DPB(UInt32 w, UInt32 h, UInt32 p, UInt32 l, UInt32 index, UInt32 device) {
    UInt32 frameBytes = 384 * (w >> 4) * (h >> 4);
    UInt32 maximum = 0;
    switch (l) {
    case 10: maximum = frameBytes < 0x2501 ? 16 : 151552 / frameBytes; break;
    case 11: maximum = frameBytes < 0x5441 ? 16 : 345088 / frameBytes; break;
    case 12: case 13: case 20:
        maximum = frameBytes < 0xdec1 ? 16 : 912384 / frameBytes; break;
    case 21: maximum = frameBytes < 0x1bd81 ? 16 : 1824768 / frameBytes; break;
    case 22: case 30: maximum = frameBytes <= 0x2f740 ? 16 : 3109888 / frameBytes; break;
    case 31: maximum = frameBytes < 0x69781 ? 16 : 6912000 / frameBytes; break;
    case 32: maximum = frameBytes <= 0x78000 ? 16 : 7864320 / frameBytes; break;
    case 40: case 41: maximum = frameBytes <= 0xc0000 ? 16 : 12582912 / frameBytes; break;
    case 42: maximum = frameBytes <= 0xcc000 ? 16 : 13369344 / frameBytes; break;
    case 50: maximum = frameBytes < 0x286e01 ? 16 : 42393600 / frameBytes; break;
    case 51: maximum = frameBytes <= 0x438000 ? 16 : 70778880 / frameBytes; break;
    default:
        printf("DPBBuffer WARNING: cannot set m_MaxDpbSizeForThisProfileAndLevel (profile %d level %d not supported) -> default to 2\n", p, l);
        maximum = 2;
        break;
    }
    deviceType = device;
    maximumFrames = maximum;
    width = w;
    height = h;
    pixels = h * w;
    clientIndex = index;
    profile = p;
    level = l;
}

// 16H88 0xfffffff0086fdd28
void VXE380DPB::reset() {
    VXEField<UInt64>(this, 1704) = 0;
    VXEField<UInt32>(this, 1712) = 0;
    VXEField<UInt32>(this, 1720) = 0;
    UInt32 count = VXEField<UInt32>(this, 1716);
    UInt64 index = 0;
    do {
        auto *record = reinterpret_cast<UInt8 *>(this) + 80 * index;
        VXEField<UInt64>(record, 448) = 0;
        VXEField<UInt32>(record, 444) = 0;
        memcpy(record + 488, reinterpret_cast<UInt8 *>(this) + 40 + 16 * index, 16);
        VXEField<UInt32>(record, 440) = UInt32(index);
        VXEField<void *>(record, 424) = index == count ? nullptr : reinterpret_cast<UInt8 *>(this) + 424 + 80 * UInt32(index + 1);
        VXEField<void *>(record, 432) = index ? record + 344 : nullptr;
        ++index;
    } while (index != UInt32(count + 1));
}

// 16H88 0xfffffff0086fdba8
IOReturn VXE380DPB::createReferenceFrames(UInt32 count, VXE380MemoryInfo *pictures, UInt32 paired) {
    if (!pictures) { printf("H264 DPB ERROR: apsReconPictures == NULL.\n"); return kIOReturnError; }
    if (maximumFrames < count) {
        printf("H264 DPB ERROR (%d): num_ref_frame (%d) > m_ctx.m_MaxDpbSizeForThisProfileAndLevel (%d).(P %d L %d) fail.\n",
               clientIndex, count, maximumFrames, profile, level);
        return kIOReturnError;
    }
    if (count >= 17) {
        printf("H264 DPB ERROR: num_ref_frame (%d )> H264VIDEOENCODER_MaxDpbSize (%d)\n", count, 16);
        return kIOReturnError;
    }
    VXEField<UInt32>(this, 1716) = count;
    VXEField<UInt8>(this, 32) = UInt8(paired);
    if (UInt32(count + 1) < 2) {
        printf("H264 DPB ERROR: m_ctx.m_num_ref_frame (%d) < 2\n", count);
        return kIOReturnError;
    }
    UInt64 index = 0;
    do {
        VXEField<VXE380MemoryInfo *>(this, 40 + UInt32(index * 16)) = pictures;
        if (!pictures[0].buffer) {
            printf("H264 DPB ERROR: apsReconPictures[%d][%d].IOSurfaceBuffer == NUL\n", UInt32(index), 0);
            return kIOReturnError;
        }
        VXEField<UInt32>(this, 296 + UInt32(index * 8)) = pictures[0].buffer->getSurfaceID();
        if (paired) {
            VXEField<VXE380MemoryInfo *>(this, 48 + UInt32(index * 16)) = pictures + 1;
            // The donor tests the first descriptor again before using the second.
            if (!pictures[0].buffer) {
                printf("H264 DPB ERROR: apsReconPictures[%d][%d].IOSurfaceBuffer == NUL\n", UInt32(index), 1);
                return kIOReturnError;
            }
            VXEField<UInt32>(this, 300 + UInt32(index * 8)) = pictures[1].buffer->getSurfaceID();
        }
        pictures += 2;
    } while (index++ < VXEField<UInt32>(this, 1716));
    reset();
    return 0;
}

// 16H88 0xfffffff0086e79e4
IOReturn AppleVXE380Driver::fillMemoryInfoFromSurface(VXE380MemoryInfo *memory, IOSurface *surface,
                                                    UInt32 map, const char *label) {
    if (!memory) { printf("VXE380 ERROR: MEMORY_INFO* mem NULL\n"); return kIOReturnError; }
    if (!state.mmu) { printf("VXE380 ERROR: m_CoreData.m_MMUManager NULL\n"); return kIOReturnError; }
    memory->buffer = new H264IOSurfaceBuf;
    if (!memory->buffer) {
        printf("VXE380 ERROR: new IOSurfaceBufferMngr failed\n"); return kIOReturnNoMemory;
    }
    if (memory->buffer->createBufferFromIOSurface(surface, state.surfaceRoot, this, state.commandGate,
                                                map, 0, 0, 0, state.debugFlags, label)) {
        printf("VXE380 ERROR: IOSurfaceBuffer->CreateBufferFromIOSurface failed\n"); return kIOReturnNoMemory;
    }
    memory->physical = memory->buffer->physical;
    memory->virtualAddress = memory->buffer->kernelAddress;
    memory->length = memory->buffer->length;
    if (state.mmu->addMemoryDescToGart(memory->buffer->descriptor, &memory->gartOffset, state.debugFlags)) {
        printf("VXE380D ERROR: addMemoryDescToGart failed.\n"); return kIOReturnError;
    }
    if (!memory->gartOffset) {
        printf("VXE380D ERROR: m_Buffer.GartOffset == NULL.\n"); return kIOReturnError;
    }
    if (!map || memory->virtualAddress) return 0;
    printf("VXE380 ERROR: mem->pvLinAddress == NULL\n");
    return kIOReturnNoMemory;
}

// 16H88 0xfffffff0086f6310
IOReturn AppleVXE380Driver::preinitializeContext(void *client, UInt16 width, UInt16 height,
                                               UInt16 hierarchical, UInt32 pipes,
                                               UInt8 weightedPrediction, UInt8 implicitBiPred,
                                               UInt8 enableInpCtrl, UInt8 enableStats, UInt8 enableSelStatsFlags) {
    if (!client) { printf("IMG ERROR: CurrentClient == NULL\n"); return 9; }
    auto *user = VXEField<AppleVXE380UserClient *>(client, 0);
    UInt32 colocatedCount = hierarchical ? 8 : 5;
    auto allocate = [&](UInt32 offset, UInt32 size, UInt32 clear, const char *name) {
        return createMemoryInfo(reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(client) + offset), size, clear, 1, name);
    };
    if (weightedPrediction || implicitBiPred == 1)
        for (UInt32 index = 0; index != 9; ++index)
            if (allocate(3200 + index * 40, 68, 0, "apsWeightedPredictionMem")) goto failed;
    {
        UInt32 macroblocksWide = width >> 4;
        UInt32 macroblocksHigh = height >> 4;
        UInt32 alignedWidth = (macroblocksWide + 63) & 0xffffffc0;
        for (UInt32 index = 0; index != 3; ++index)
            if (allocate(160 + index * 40, 96 * alignedWidth, 1, "psAboveParams")) goto failed;
        UInt32 motionSize = 16 * alignedWidth * macroblocksHigh;
        for (UInt32 index = 0; index != colocatedCount; ++index)
            if (allocate(1560 + index * 40, motionSize, 1, "apsColocated")) goto failed;
        for (UInt32 index = 0; index != colocatedCount * 2; ++index)
            if (allocate(1880 + index * 40, motionSize, 1, "apsMV")) goto failed;
        if (allocate(8488, 0x2800, 1, "psMtxEncContextMem") ||
            allocate(8528, 0x2800, 1, "psMtxEncContextMemMultiPassStart") ||
            allocate(2760, 0x80, 1, "pSeqHeaderMem") ||
            allocate(5616, 0x380, 1, "pMVSettingsBTable") ||
            (hierarchical && allocate(5656, 0x54, 1, "pMVSettingsHierarchical"))) goto failed;
        for (UInt32 index = 0; index != 4; ++index)
            if (allocate(2840 + index * 40, 0x100, 1, "apPicHdrTemplateMem")) goto failed;
        for (UInt32 index = 0; index != 9; ++index)
            if (allocate(3648 + index * 40, 0x100, 1, "pLtRefHeader")) goto failed;
        for (UInt32 index = 0; index != 5; ++index)
            if (allocate(3000 + index * 40, 0x140, 1, "apSliceParamsTemplateMem")) goto failed;
        for (UInt32 index = 0; index != 9; ++index)
            if (allocate(4008 + index * 40, 0x90, 1, "apsSliceMap")) goto failed;
        if (allocate(3568, 0x40, 1, "pFlatGopStruct") ||
            (hierarchical && allocate(3608, 0x40, 1, "pHierarGopStruct"))) goto failed;
        SInt32 reconProduct = SInt32(3U * ((UInt32(width) + 63) & 0xffffffc0) * ((UInt32(height) + 63) & 0xffffffc0));
        if (reconProduct < 0) reconProduct = SInt32(UInt32(reconProduct) | 1);
        UInt32 reconSize = UInt32(reconProduct >> 1);
        for (UInt32 index = 0; index != 2; ++index) {
            if (allocate(280 + index * 80, reconSize, 0, "apsReconPictures")) {
                printf("VXE380 ERROR: CreateAndFillMemoryInfo failed\n"); return 0;
            }
        }
        if (enableInpCtrl) {
            UInt32 size = (2 * macroblocksHigh * ((macroblocksWide + 7) & 0x7ffffff8) + 63) & 0xffffffc0;
            for (UInt32 index = 0; index != 9; ++index)
                if (allocate(5088 + index * 40, size, 0, "sMBCtrlInParamsBuf")) goto failed;
        }
        if (enableStats) {
            UInt32 size = ((8 * macroblocksWide + 63) & 0xffffffc0) * macroblocksHigh;
            for (UInt32 index = 0; index != 9; ++index)
                if (allocate(4368 + index * 40, size, 0, "sFirstPassOutParamBuf")) goto failed;
        }
        if (enableSelStatsFlags & 6) {
            UInt32 size = (((UInt32(height) + 15) >> 4) * ((5 * ((UInt32(width) + 15) >> 4) + 3) >> 2)) << 6;
            for (UInt32 index = 0; index != 9; ++index)
                if (allocate(4728 + index * 40, size, 0, "sFirstPassOutBestMultipassParamBuf")) goto failed;
        }
        if (pipes) {
            UInt32 size = UInt32(SInt32(3U * width * height) >> 1);
            if (size <= 0x18000) size = 0x18000;
            size = (size + page_size - 1) & ~(page_size - 1);
            UInt64 index = 0;
            do {
                auto *memory = reinterpret_cast<VXE380MemoryInfo *>(static_cast<UInt8 *>(client) + 6280 + index * 40);
                if (fillMemoryInfoFromSurface(memory, VXEField<IOSurface *>(user, 360 + UInt32(index * 8)), 1, "apsCoded")) goto failed;
                if (memory->length != size) {
                    printf("AVE ERROR: CodededBufferSize[%d] incorrect (%llu) expected size = %d\n", UInt32(index), memory->length, size);
                    return 0;
                }
                if (memory->virtualAddress) *reinterpret_cast<UInt32 *>(memory->virtualAddress) = 0;
            } while (++index < UInt32(2 * pipes));
        }
    }
    return 0;
failed:
    printf("VXE380D ERROR: CreateAndFillMemoryInfo failed\n");
    return 9;
}

namespace {
void setupBias(void *video, void *bias, SInt32 offset);
void dumpEncoderContext(void *context) { AppleVXE380DumpEncoderContext(context); }

UInt32 prepareTemplates(AppleVXE380Driver *driver, void *client, UInt32 sliceSize) {
    return VXE380PrepareTemplates(driver, client, sliceSize);
}

template <typename T> void copyField(void *destination, UInt32 to, const void *source, UInt32 from) {
    VXEField<T>(destination, to) = VXEField<T>(source, from);
}
} // namespace

// 16H88 0xfffffff0086f69a8, IMG_V_CreateContext.
extern "C" UInt32 VXE380InitializeEncoderContext(AppleVXE380Driver *driver, void *client, void *video,
                                                void *parameters, void *rate, void *bias, void *frame) {
    auto failed = [&]() -> UInt32 {
        VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(u(frame, 8), u(frame, 20), IOReturn(0xe00002be));
        return 9;
    };
    if (!client) { printf("IMG ERROR: IMG_V_CreateContext CurrentClient == NULL\n"); return failed(); }
    if (!video) { printf("IMG ERROR: psEnc == NULL\n"); return failed(); }
    if (!parameters) { printf("IMG ERROR: psVideoParams == NULL\n"); return failed(); }
    if (!rate) { printf("IMG ERROR: psRCParams == NULL\n"); return failed(); }
    if (!bias) { printf("IMG ERROR: psBiasParams == NULL\n"); return failed(); }
    if (((UInt32(h(parameters, 16)) + 15) & 0x1fff0) != h(parameters, 16)) {
        printf("IMG ERROR: psVideoParams->ui16Width not multiple of 16\n"); return failed();
    }
    if (((UInt32(h(parameters, 18)) + 15) & 0x1fff0) != h(parameters, 18)) {
        printf("IMG ERROR: psVideoParams->ui16FrameHeight not multiple of 16\n"); return failed();
    }
    void *user = p(client, 0);
    memcpy(at(video, 6544), rate, 152);
    u(video, 5468) = u(rate, 12);
    copyField<UInt32>(video, 8, parameters, 424);
    copyField<UInt32>(video, 12, parameters, 432);
    copyField<UInt8>(video, 16, parameters, 450);
    UInt32 colocated = h(rate, 54) ? 8 : 5;
    u(video, 52) = colocated;
    u(video, 56) = 2 * colocated;
    b(video, 5440) = 0;
    copyField<UInt32>(video, 20, parameters, 0);
    copyField<UInt32>(video, 48, parameters, 4);
    copyField<UInt16>(video, 24, parameters, 16);
    copyField<UInt16>(video, 26, parameters, 18);
    copyField<UInt16>(video, 38, parameters, 20);
    copyField<UInt16>(video, 40, parameters, 22);
    copyField<UInt16>(video, 42, parameters, 24);
    UInt32 fieldHeight = UInt32(h(parameters, 18)) >> (b(parameters, 27) != 0);
    h(video, 34) = UInt16(fieldHeight);
    h(video, 30) = h(parameters, 20);
    h(video, 28) = UInt16(fieldHeight);
    u(video, 44) = 0;
    copyField<UInt8>(video, 5460, parameters, 27);
    copyField<UInt8>(video, 5461, parameters, 28);
    b(video, 5462) = b(parameters, 31) == 0;
    copyField<UInt16>(video, 8468, parameters, 180);
    copyField<UInt32>(video, 8464, parameters, 176);
    copyField<UInt8>(video, 5441, parameters, 40);
    copyField<UInt64>(video, 5444, parameters, 44);
    copyField<UInt8>(video, 5465, parameters, 8);
    copyField<UInt8>(video, 5466, parameters, 52);
    copyField<UInt8>(video, 8445, parameters, 53);
    copyField<UInt8>(video, 5463, parameters, 32);
    copyField<UInt32>(video, 8412, parameters, 56);
    copyField<UInt32>(video, 5472, parameters, 76);
    copyField<UInt64>(video, 5476, parameters, 68);
    copyField<UInt8>(video, 8444, parameters, 26);
    copyField<UInt8>(video, 8457, parameters, 105);
    copyField<UInt8>(video, 8458, parameters, 106);
    copyField<UInt8>(video, 8459, parameters, 107);
    copyField<UInt8>(video, 8460, parameters, 108);
    bzero(at(video, 8580), 0x88);
    b(video, 8570) = 0;
    q(video, 8448) = 0;
    b(video, 5788) = 9;
    copyField<UInt8>(video, 8462, parameters, 30);
    copyField<UInt8>(video, 8463, parameters, 29);
    copyField<UInt8>(video, 8461, parameters, 110);
    q(video, 5888) = 0;
    u(video, 5896) = u(video, 8440) = 0;
    bzero(at(video, 5872), 16);
    UInt8 implicit = b(parameters, 229);
    if (b(parameters, 228) || implicit == 1) {
        b(video, 3544) = 1;
        for (UInt32 index = 0; index != 9; ++index) {
            if (!p(video, 3184 + 40 * index)) {
                printf("IMG ERROR: psVideo->apsWeightedPredictionMem[%d].IOSurfaceBuffer == NULL\n", index);
                return failed();
            }
        }
        implicit = b(parameters, 229);
    } else b(video, 3544) = 0;
    b(video, 3545) = implicit;
    copyField<UInt8>(video, 8470, parameters, 184);
    copyField<UInt8>(video, 8471, parameters, 185);
    copyField<UInt8>(video, 8456, parameters, 104);
    copyField<UInt8>(video, 8716, parameters, 416);
    copyField<UInt16>(video, 8718, parameters, 418);
    copyField<UInt8>(video, 8724, parameters, 456);
    b(video, 8720) = device(driver) == 246 ? b(parameters, 420) : 0;
    copyField<UInt8>(video, 5484, parameters, 248);
    copyField<UInt8>(video, 5485, parameters, 249);
    copyField<UInt8>(video, 5486, parameters, 269);
    copyField<UInt8>(video, 8721, parameters, 65);
    copyField<UInt8>(video, 8722, parameters, 464);
    copyField<UInt8>(video, 8723, parameters, 465);
    if (device(driver) != 244) {
        if (!p(driver, 664)) {
            printf("IMG ERROR: g_apsWBDataInfo[%d].IOSurfaceBuffer == NULL\n", 0); return failed();
        }
        for (UInt32 index = 0; index != 32; ++index) {
            if (!q(driver, 680 + 40 * index)) {
                printf("IMG ERROR: g_apsWBDataInfo[%d].pvLinAddress == NULL\n", index); return failed();
            }
            if (!u(driver, 688 + 40 * index)) {
                printf("IMG ERROR: g_apsWBDataInfo[%d].pGartAddress == NULL\n", index); return failed();
            }
        }
    }
    initializeBiasFlags(parameters, at(video, 8));
    for (UInt32 index = 0; index != 3; ++index) {
        if (!p(video, 144 + 40 * index)) {
            printf("IMG ERROR: psVideo->psAboveParams[%d].IOSurfaceBuffer == NULL\n", index); return failed();
        }
    }
    for (SInt32 index = 0; index < SInt32(u(video, 52)); ++index) {
        if (!p(video, 1544 + 40 * index)) {
            printf("IMG ERROR: psVideo->apsColocated[%d].IOSurfaceBuffer == NULL\n", index); return failed();
        }
    }
    for (SInt32 index = 0; index < SInt32(u(video, 56)); ++index) {
        if (!p(video, 1864 + 40 * index)) {
            printf("IMG ERROR: psVideo->apsMV[%d].IOSurfaceBuffer == NULL\n", index); return failed();
        }
    }
    if (b(rate, 116) && driver->createMemoryInfo(reinterpret_cast<VXE380MemoryInfo *>(at(video, 2584)), 0x4e4, 1, 1, "aDEBUG_storage")) {
        printf("VXE380D ERROR: CreateAndFillMemoryInfo failed\n"); return failed();
    }
    if (b(rate, 90) && u(client, 9076) == 0 &&
        driver->fillMemoryInfoFromSurface(reinterpret_cast<VXE380MemoryInfo *>(at(video, 6504)),
                                         VXEField<IOSurface *>(user, 352), 1, "intraWasInter")) {
        printf("VXE380D ERROR: CreateAndFillMemoryInfoFromIOSurface failed\n"); return failed();
    }
    if (!p(video, 8472)) { printf("IMG ERROR: psVideo->psMtxEncContextMem.IOSurfaceBuffer == NULL\n"); return failed(); }
    if (!p(video, 8512)) { printf("IMG ERROR: psVideo->psMtxEncContextMemMultiPassStart == NULL\n"); return failed(); }
    if (!p(video, 2744)) { printf("IMG ERROR: psVideo->pSeqHeaderMem.IOSurfaceBuffer == NULL\n"); return failed(); }
    if (!p(driver, 1952)) { printf("IMG ERROR: aui32HighCmdFifo[%d].pDataInfo.IOSurfaceBuffer == NULL\n", 0); return failed(); }
    if (!q(driver, 1968)) { printf("IMG ERROR: aui32HighCmdFifo[%d].pDataInfo.pvLinAddress == NULL\n", 0); return failed(); }
    for (UInt32 index = 0; index != 16; ++index) {
        if (!u(driver, 1976)) { printf("IMG ERROR: aui32HighCmdFifo[%d].pDataInfo.pGartAddress == NULL\n", index); return failed(); }
    }
    if (!p(video, 5600)) { printf("IMG ERROR: psVideo->pMVSettingsBTable.IOSurfaceBuffer == NULL\n"); return failed(); }
    UInt16 hierarchical = h(video, 6598);
    if (hierarchical && !p(video, 5640)) { printf("IMG ERROR: psVideo->pMVSettingsHierarchical.IOSurfaceBuffer == NULL\n"); return failed(); }
    copyField<UInt8>(video, 8552, parameters, 230);
    for (UInt32 index = 0; index != 4; ++index) {
        if (!p(video, 2824 + 40 * index)) { printf("IMG ERROR: psVideo->apPicHdrTemplateMem[%d].IOSurfaceBuffer == NULL\n", index); return failed(); }
    }
    for (UInt32 index = 0; index != 9; ++index) {
        if (!p(video, 3632 + 40 * index)) { printf("IMG ERROR: psVideo->pLtRefHeader[%d].IOSurfaceBuffer == NULL\n", index); return failed(); }
    }
    for (UInt32 index = 0; index != 5; ++index) {
        if (!p(video, 2984 + 40 * index)) { printf("IMG ERROR: psVideo->apSliceParamsTemplateMem[%d].IOSurfaceBuffer == NULL\n", index); return failed(); }
    }
    for (UInt32 index = 0; index != 9; ++index) {
        if (!p(video, 3992 + 40 * index)) { printf("IMG ERROR: psVideo->apsSliceMap[%d].IOSurfaceBuffer == NULL\n", index); return failed(); }
    }
    if (!p(video, 3552)) { printf("IMG ERROR: psVideo->pFlatGopStruct.IOSurfaceBuffer == NULL\n"); return failed(); }
    if (hierarchical && !p(video, 3592)) { printf("IMG ERROR: psVideo->pHierarGopStruct == NULL\n"); return failed(); }
    if (b(video, 8457)) {
        for (UInt32 index = 0; index != 9; ++index)
            if (!p(video, 4352 + 40 * index)) { printf("IMG ERROR: psVideo->sFirstPassOutParamBuf[%d].IOSurfaceBuffer == NULL\n", index); return failed(); }
    }
    if (b(video, 8456) & 6) {
        for (UInt32 index = 0; index != 9; ++index)
            if (!p(video, 4712 + 40 * index)) { printf("IMG ERROR: psVideo->sFirstPassOutBestMultipassParamBuf[%d].IOSurfaceBuffer == NULL\n", index); return failed(); }
    }
    if (b(video, 8458)) {
        for (UInt32 index = 0; index != 9; ++index)
            if (!p(video, 5072 + 40 * index)) { printf("IMG ERROR: psVideo->sMBCtrlInParamsBuf[%d].IOSurfaceBuffer == NULL\n", index); return failed(); }
    }
    if (u(parameters, 424)) {
        UInt64 coded = UInt32(2 * u(parameters, 424));
        UInt64 index = 0;
        do {
            if (!p(video, UInt32(6264 + 40 * index))) { printf("IMG ERROR: psVideo->apsCoded[%d].IOSurfaceBuffer == NULL\n", UInt32(index)); return failed(); }
        } while (++index < coded);
    }
    for (UInt32 offset = 5680; offset != 5752; offset += 8) q(video, offset) = 0;
    // Nine original 8-byte stores; the final store overlaps the later context word.
    const UInt32 zeroOffsets[] = {5792,5800,5848,5856,5808,5816,5824,5832,5864};
    for (UInt32 offset : zeroOffsets) q(video, offset) = 0;
    setupBias(at(video, 8), bias, 0);
    prepareTemplates(driver, client, u(parameters, 60));
    void *firmware = p(video, 8488);
    void *multipass = p(video, 8528);
    copyField<UInt32>(firmware, 736, video, 6552);
    copyField<UInt32>(firmware, 740, video, 5468);
    h(firmware, 1000) = (b(video, 6600) & 31) | ((b(video, 6600) & 31) << 8);
    copyField<UInt32>(firmware, 864, video, 20);
    copyField<UInt16>(firmware, 8, video, 24);
    copyField<UInt16>(firmware, 10, video, 26);
    copyField<UInt32>(firmware, 732, video, 5472);
    b(firmware, 894) = b(firmware, 893) = b(video, 5465);
    b(firmware, 895) = UInt8(u(video, 8));
    copyField<UInt32>(firmware, 860, video, 48);
    h(firmware, 874) = b(firmware, 887) = b(video, 5460);
    h(firmware, 876) = b(video, 5461);
    h(firmware, 878) = b(firmware, 888) = b(video, 5462);
    h(firmware, 880) = b(firmware, 889) = b(video, 5463);
    u(firmware, 720) = h(video, 6596);
    copyField<UInt8>(firmware, 724, video, 6598);
    copyField<UInt64>(firmware, 712, video, 5476);
    UInt32 yStride = h(video, 38), uvStride = h(video, 40);
    h(firmware, 644) = UInt16(yStride);
    h(firmware, 646) = UInt16(uvStride);
    u(firmware, 648) = (yStride & 0xffc0) | ((uvStride << 16) & 0xffc0ffc0);
    if (u(driver, 240) & 4) {
        printf("VXE380: ui16SrcYStride  %d\n", yStride);
        printf("VXE380: ui16SrcUVStride %d\n", h(firmware, 646));
    }
    UInt32 rcMode = u(video, 6612);
    u(firmware, 868) = rcMode == 6 ? 3 : rcMode;
    h(firmware, 882) = b(parameters, 109);
    h(firmware, 884) = h(parameters, 182);
    b(firmware, 891) = UInt8(h(parameters, 182));
    h(firmware, 872) = 1;
    b(firmware, 886) = 1;
    copyField<UInt16>(firmware, 896, parameters, 186);
    memcpy(at(firmware, 900), at(parameters, 192), 16);
    copyField<UInt32>(firmware, 916, parameters, 208);
    copyField<UInt32>(firmware, 920, parameters, 212);
    copyField<UInt32>(firmware, 924, parameters, 220);
    copyField<UInt32>(firmware, 928, parameters, 224);
    u(firmware, 932) = (b(parameters, 64) & 1) << 16;
    u(firmware, 940) = 1061109567;
    u(firmware, 960) = (u(parameters, 48) & 0x1fff) | 0x1900000;
    u(firmware, 964) = ((u(parameters, 44) & 0x1fff) << 16) | 0xc80;
    u(firmware, 952) = ((4 * (b(video, 5441) == 0)) & 5) |
        (8 * (b(video, 8461) != 0)) | (b(video, 8462) != 0) | (2 * (b(video, 8463) != 0));
    UInt16 scalingList = device(driver) == 246 ? h(parameters, 270) : 1;
    h(firmware, 1024) = scalingList;
    u(firmware, 952) |= 16 * (scalingList == 0);
    if (!scalingList) {
        for (UInt32 row = 0; row != 4; ++row)
            for (UInt32 column = 0; column != 144; column += 8)
                h(firmware, 1026 + 2 * row + column) = h(parameters, 272 + 2 * row + column);
    }
    if (device(driver) == 246) {
        UInt32 flags = u(firmware, 952) | ((b(parameters, 467) != 0) << 16) | ((b(parameters, 468) != 0) << 17);
        if (b(parameters, 468) != 0 || b(parameters, 467) != 1) flags |= 0x20;
        u(firmware, 952) = flags;
    }
    u(firmware, 956) = 0x3ffff;
    u(firmware, 936) = u(video, 5436);
    UInt32 searchY = b(video, 8471), searchX = b(video, 8470);
    u(firmware, 984) = ((searchY & 7) << 8) | ((searchX & 7) << 12);
    if (b(video, 8458)) {
        u(firmware, 976) = (b(video, 8460) & 1) | ((2 * (b(video, 8459) & 1)) & 0xfb) | (4 * (b(video, 8459) & 1));
        u(firmware, 936) |= 0x3000;
    }
    u(firmware, 936) = (((searchY != 3) << 12) & 0xdfff) | ((searchX != 3) << 13) | u(firmware, 936);
    u(firmware, 980) = b(video, 5466) & 3;
    u(firmware, 988) = 0;
    if (u(video, 20) == 2) {
        u(firmware, 988) = ((b(video, 5441) ? 257U : 1U) & 0xffffe1ff) |
            (((b(video, 5460) != 0) << 9) & 0xfbff) | (((b(video, 8462) != 0) << 10) & 0x7ff) |
            (((b(video, 8463) != 0) << 11) & 0xefff) | ((h(video, 6598) & 1) << 12);
        q(firmware, 992) = q(video, 6604) & 0x3fff00ffffffULL;
    }
    if (u(video, 20) != 2) {
        printf("VXE380D ERROR: psVideo->eStandard %d not recognized\n", u(video, 20)); return failed();
    }
    UInt32 maximumSlice = u(video, 8464);
    if (!maximumSlice) maximumSlice = 255;
    u(firmware, 948) = ((maximumSlice >= 255 ? 255 : UInt8(maximumSlice)) << 8) | 0x100ff;
    q(firmware, 968) = 0x800000000000ULL;
    memcpy(at(firmware, 580), at(parameters, 112), 64);
    copyField<UInt32>(firmware, 752, video, 5496);
    copyField<UInt64>(firmware, 744, video, 5488);
    for (UInt32 offset = 0; offset != 96; offset += 12) {
        u(firmware, 764 + offset) = u(video, 5508 + offset);
        q(firmware, 756 + offset) = q(video, 5500 + offset);
    }
    copyField<UInt8>(firmware, 430, parameters, 228);
    copyField<UInt8>(firmware, 431, parameters, 229);
    UInt8 timeStatistics = b(parameters, 230);
    b(firmware, 892) = timeStatistics;
    if ((u(parameters, 36) == 0) & timeStatistics) timeStatistics = 0;
    b(firmware, 892) = timeStatistics;
    if (timeStatistics) {
        UInt64 frameRate = u(parameters, 36);
        q(firmware, 0) = divide64(0x15f9000000000ULL, frameRate);
        u(firmware, 328) = UInt32(divide64(90000ULL * u(video, 6564), frameRate));
    }
    if (u(video, 6612) != 4)
        for (UInt32 offset = 676; offset != 700; offset += 4) u(firmware, offset) = 0;
    memcpy(at(firmware, 1228), at(video, 64), 76);
    copyField<UInt32>(video, 8560, parameters, 240);
    copyField<UInt32>(video, 8556, parameters, 236);
    copyField<UInt32>(video, 8564, parameters, 244);
    u(firmware, 944) = UInt16(UInt32(b(parameters, 240)) << 8) |
        (UInt32(b(parameters, 236)) << 16) | UInt8(u(parameters, 240) - u(parameters, 244));
    copyField<UInt64>(firmware, 1004, video, 5452);
    copyField<UInt8>(firmware, 1222, parameters, 249);
    if (b(firmware, 1222) && !b(parameters, 449)) b(firmware, 1222) = 1;
    bzero(at(firmware, 726), 6);
    initializeFlatGOP(driver, static_cast<UInt16 *>(p(video, 3568)), UInt8(u(firmware, 720)), b(firmware, 1222), at(firmware, 726));
    if (h(video, 6598)) {
        bzero(at(firmware, 726), 6);
        auto *gop = static_cast<UInt16 *>(p(video, 3608));
        gop[0] = (gop[0] & 3) | (8 * (u(firmware, 720) & 31)) | 4;
        ++b(firmware, 727);
        gop[0] = (gop[0] & 0xfffc) | 1;
        UInt8 index = 1;
        initializeHierarchicalGOP(gop, &index, -1, UInt8(SInt8(u(firmware, 720))), 0, 1, 2, at(firmware, 726));
    }
    copyField<UInt32>(firmware, 852, video, 5624);
    copyField<UInt32>(firmware, 856, video, 5664);
    for (SInt32 index = 0; index < SInt32(u(video, 52)); ++index) {
        u(firmware, 84 + 4 * index) = u(video, 1568 + 40 * index);
        u(firmware, 52 + 4 * index) = u(video, 288 + 80 * index);
    }
    for (SInt32 index = 0; index < SInt32(u(video, 56)); ++index)
        u(firmware, 116 + 4 * index) = u(video, 1888 + 40 * index);
    copyField<UInt32>(firmware, 188, video, 2608);
    for (UInt32 index = 0; index != 3; ++index) u(firmware, 700 + 4 * index) = u(video, 168 + 40 * index);
    if (b(parameters, 230)) {
        copyField<UInt32>(firmware, 332, video, 2688);
        copyField<UInt32>(firmware, 336, video, 2728);
    }
    for (UInt32 index = 0; index != 5; ++index) u(firmware, 344 + 4 * index) = u(video, 3008 + 40 * index);
    UInt8 weighted = b(parameters, 228);
    for (UInt32 index = 0; index != 9; ++index) {
        u(firmware, 380 + 4 * index) = u(video, 4016 + 40 * index);
        if (weighted || b(parameters, 229) == 1) u(firmware, 432 + 4 * index) = u(video, 3208 + 40 * index);
    }
    copyField<UInt32>(firmware, 416, video, 3576);
    copyField<UInt32>(firmware, 468, video, 3616);
    for (UInt32 index = 0; index != 6; ++index) u(firmware, 652 + 4 * index) = u(video, 6288 + 40 * index);
    for (UInt32 index = 0; index != 4; ++index) u(firmware, 364 + 4 * index) = u(video, 2848 + 40 * index);
    for (UInt32 index = 0; index != 9; ++index) u(firmware, 1180 + 4 * index) = u(video, 3656 + 40 * index);
    if (b(video, 8457))
        for (UInt32 index = 0; index != 9; ++index) u(firmware, 472 + 4 * index) = u(video, 4376 + 40 * index);
    if (b(video, 8458))
        for (UInt32 index = 0; index != 9; ++index) u(firmware, 544 + 4 * index) = u(video, 5096 + 40 * index);
    u(firmware, 12) = (UInt32(h(video, 24)) + 15) >> 4;
    u(firmware, 16) = (UInt32(h(video, 26)) + 15) >> 4;
    copyField<UInt32>(firmware, 192, video, 44);
    for (UInt32 index = 0; index != 32; ++index) u(firmware, 196 + 4 * index) = u(driver, 688 + 40 * index);
    u(firmware, 340) = 0xffff0000;
    UInt32 standard = u(video, 20);
    if (standard == 2) h(firmware, 428) = b(video, 8722);
    copyField<UInt8>(firmware, 1002, video, 8723);
    b(firmware, 725) = b(firmware, 890) = 0;
    b(firmware, 1218) = 255;
    copyField<UInt8>(firmware, 1223, parameters, 466);
    b(firmware, 1224) = UInt8(b(parameters, 466) + b(video, 8) - 1);
    b(firmware, 1225) = 0;
    if (b(firmware, 895)) {
        UInt8 mask = 0;
        UInt32 bit = 1U << b(parameters, 466);
        UInt32 index = 0;
        do { mask |= UInt8(bit); bit = UInt8(bit * 2); } while (++index < b(firmware, 895));
        b(firmware, 1225) = mask;
    }
    if (b(video, 8456) & 6)
        for (UInt32 index = 0; index != 9; ++index) u(firmware, 508 + 4 * index) = u(video, 4736 + 40 * index);
    if (standard == 2) copyField<UInt32>(firmware, 420, video, 2768);
    if (b(driver, 241) & 8) dumpEncoderContext(firmware);
    memcpy(multipass, firmware, 1304);
    return 0;
}

namespace {
#include "ContextBiasTables.inc"

// 0xfffffff0086f7b88. Preserve the native descending QP loops.
void setupBias(void *video, void *bias, SInt32 offset) {
    for (SInt32 qp = 0; qp != -52; --qp) {
        UInt16 direct = biasDirect[60 * u(bias, 12) + offset + 55 + qp];
        UInt32 inter = biasInter[60 * u(bias, 8) + offset + 55 + qp];
        if (u(bias, 0)) direct = UInt16(u(bias, 0));
        if (u(bias, 4)) inter = u(bias, 4);
        u(video, UInt32(6900 + 4 * qp)) = biasQP[qp + 51] | (UInt32(direct) << 16) | (inter << 8);
    }
    SInt32 size = 0;
    for (SInt32 qp = 0; qp >= -52; qp -= 2) {
        UInt32 direct, interB, skip, inter, sad;
        if (!h(bias, 84) && !h(bias, 86)) {
            direct = u(bias, 20);
            interB = u(bias, 80);
            if (direct == 0xcdcdcdcdU || interB == 0xcdcdcdcdU)
                printf("VXE ERROR: Bias for B pictures not set up ... uDirectVecBias = 0x%x, iInterMBBiasB = 0x%x\n", direct, interB);
            direct = u(bias, 20); interB = u(bias, 80);
            skip = u(bias, 16); inter = u(bias, 76);
            if (skip == 0xcdcdcdcdU || inter == 0xcdcdcdcdU)
                printf("VXE ERROR: Bias for I/P pictures not set up ... uIPESkipVecBias = 0x%x, iInterMBBias = 0x%x\n", skip, inter);
            skip = u(bias, 16); inter = u(bias, 76); sad = u(bias, 72);
        } else {
            SInt32 index = offset + 56 + qp;
            inter = biasMB[60 * u(bias, 92) + index];
            size = SInt32(biasSize[27 * u(bias, 108) + (UInt32(qp + 52) >> 1)]) - 8;
            direct = u(bias, 20) == 0xcdcdcdcdU ? biasVector[60 * u(bias, 104) + index] : u(bias, 20);
            interB = u(bias, 80) == 0xcdcdcdcdU ? biasMB[60 * u(bias, 96) + index] : u(bias, 80);
            skip = u(bias, 16) == 0xcdcdcdcdU ? biasVector[60 * u(bias, 100) + index] : u(bias, 16);
            if (u(bias, 76) != 0xcdcdcdcdU) inter = u(bias, 76);
            sad = u(bias, 72);
            if (sad == 0xcdcdcdcdU)
                sad = UInt32(SInt32(SInt16(biasSAD[60 * u(bias, 112) + index]))) |
                    (UInt32(biasSAD[60 * u(bias, 116) + index]) << 16);
        }
        UInt32 target = UInt32(7116 + 4 * qp);
        u(video, target) = sad;
        u(video, target + 848) = inter;
        u(video, target + 636) = skip;
        u(video, target + 1272) = interB;
        u(video, target + 1060) = direct;
        u(video, target + 212) = UInt32(size);
    }
    u(video, 8392) = u(bias, (h(bias, 84) || h(bias, 86)) ? 28 : 32);
    if (!h(bias, 88)) {
        u(video, 8396) = ((u(bias, 44) << 8) & 0x3f00) | (u(bias, 36) & 31);
        u(video, 8400) = ((u(bias, 48) << 8) & 0x3f00) | (u(bias, 40) & 31);
    } else q(video, 8396) = 0;
}
} // namespace
