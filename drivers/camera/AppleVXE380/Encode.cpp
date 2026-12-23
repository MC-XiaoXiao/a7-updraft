/* Encoder submission restored from AppleVXE380 445.6.0 / N51 16H88.
 * The native private records retain their original offsets and command sizes.
 */
#include "EncodeInternal.h"
#include "CommandInternal.h"
#include "InterruptInternal.h"
#include "NativeProviders.h"
#include "SurfaceBuffer.h"
#include <IOKit/IOLib.h>
#include <kern/clock.h>
#include <libkern/libkern.h>

namespace {
inline void *at(void *p, UInt32 offset) { return static_cast<UInt8 *>(p) + offset; }
inline UInt32 &u(void *p, UInt32 offset) { return VXEField<UInt32>(p, offset); }
inline UInt8 &b(void *p, UInt32 offset) { return VXEField<UInt8>(p, offset); }
inline void *ptr(void *p, UInt32 offset) { return VXEField<void *>(p, offset); }
inline UInt32 device(AppleVXE380Driver *p) {
    return VXEField<VXE380DeviceInfo *>(p, 256)->getDeviceType(b(p, 201), b(p, 202));
}
inline UInt64 nanoseconds() {
    UInt64 value;
    absolutetime_to_nanoseconds(mach_absolute_time(), &value);
    return value;
}
inline UInt32 divide(UInt32 value, UInt32 divisor) {
    UInt32 result;
    __asm__("udiv %w0, %w1, %w2" : "=r"(result) : "r"(value), "r"(divisor));
    return result;
}
inline SInt32 integer(double value) {
    SInt32 result;
    __asm__("fcvtzs %w0, %d1" : "=r"(result) : "w"(value));
    return result;
}
inline UInt32 unsignedInteger(double value) {
    UInt32 result;
    __asm__("fcvtzu %w0, %d1" : "=r"(result) : "w"(value));
    return result;
}

// 0xfffffff0086ff734, 0xfffffff0086ff73c, 0xfffffff0086ff494.
void prepareSoftwareRC(void *controller, VXE380MemoryInfo *control, void *dpb, void *frame) {
    VXEField<UInt64>(controller, 24) = control ? control->virtualAddress : 0;
    b(controller, 74) = u(dpb, 1716);
    VXEField<void *>(controller, 80) = at(dpb, 424 + 80 * u(dpb, 1708));
    if (b(controller, 92)) {
        b(controller, 93) = b(frame, 1336);
        u(controller, 96) = u(frame, 1340);
        u(controller, 88) = u(frame, 1332);
        VXEField<UInt64>(controller, 100) = VXEField<UInt64>(frame, 1348);
        memcpy(at(controller, 108), at(frame, 1356), 16);
    }
    if (b(controller, 40))
        VXEField<UInt64>(controller, 48) = VXEField<UInt64>(controller, 0) + u(controller, 8) * u(frame, 1076);
    VXEField<UInt64>(controller, 56) = VXEField<UInt64>(frame, 1080);
}

// 0xfffffff0086ff3e0.
UInt32 softwareQuantizer(void *controller) {
    UInt32 rows = (u(controller, 16) + 15) >> 4;
    UInt32 columns = (u(controller, 12) + 15) >> 4;
    UInt16 *destination = VXEField<UInt16 *>(controller, 24);
    UInt64 source = VXEField<UInt64>(controller, 48);
    UInt32 offset = 8;
    for (UInt32 y = 0; y != rows; ++y) {
        for (UInt32 x = 0; x != columns; ++x)
            *destination++ = *reinterpret_cast<UInt16 *>(source + 2ULL * (offset + x));
        offset += (columns + 7) & 0x1ffffff8;
    }
    UInt32 quantizer = *reinterpret_cast<UInt16 *>(source + 16) >> 10;
    return quantizer >= 51 ? 51 : quantizer;
}

// 0xfffffff0086f48d8.
IOReturn inputControl(AppleVXE380Driver *driver, void *context, VXE380MemoryInfo *source,
    VXE380MemoryInfo **control) {
    if (!context) printf("VXE380D ERROR: psEnc == NULL\n");
    else if (!source) printf("VXE380D ERROR: psSrcBuffer == NULL\n");
    else {
        UInt32 slot = driver->findSourceSlot(context, source);
        if (slot != 255) { *control = static_cast<VXE380MemoryInfo *>(at(context, 5072 + 40 * slot)); return 0; }
        printf("VXE380D ERROR: IMG_V_FindWhichSlot failed\n");
    }
    return 9;
}

// 0xfffffff0086f4954. The donor fills only these bytes of the 36-byte packet.
IOReturn sendCodedBuffer(AppleVXE380Driver *driver, void *context, UInt32 slot) {
    if (!context) printf("VXE380D ERROR: psEnc == NULL\n");
    else if (slot >= 6) printf("VXE380D ERROR: ui8SlotNum (%d) >= MAX_CODED_BUFFERS (%d)\n", slot, 6);
    else {
        UInt8 packet[36];
        u(packet, 0) = 4;
        u(packet, 4) = u(context, 6288 + 40 * slot);
        if (u(packet, 4)) {
            b(packet, 12) = slot;
            u(packet, 8) = VXEField<UInt64>(context, 6296 + 40 * slot);
            VXE380HighCommand(driver, context, 7, nullptr, packet, 36);
            return 0;
        }
        printf("psBufferParams.ui32PhysAddr = NULL (ui8SlotNum %d)\n", slot);
    }
    return 9;
}

// 0xfffffff0086f4828.
IOReturn sendCodedBufferH4(AppleVXE380Driver *driver, void *context, UInt32 slot) {
    if (!context) { printf("IMG ERROR: psEnc == NULL\n"); return 9; }
    if (u(context, 5892)) {
        UInt32 flags;
        driver->readRegister(u(driver, 648), 0x108, &flags);
        UInt32 bit = 0x1000000U << slot;
        driver->writeRegister(u(driver, 648), 0x108, flags ^ bit);
        u(context, 5892) &= ~bit;
    }
    driver->kickFirmware(context, 1, 0);
    return 0;
}

// 0xfffffff0086ec6b4.
IOReturn outputSpace(AppleVXE380Driver *driver, void *client, void *frame) {
    if (!client) { printf("VXE380D ERROR: CurrentClient == NULL\n"); return kIOReturnError; }
    if (!frame) { printf("VXE380D ERROR: FrameInfo == NULL\n"); return kIOReturnError; }
    if (u(frame, 3492) == 4) return 0;
    UInt32 hardware = device(driver);
    UInt32 cores = u(client, 24);
    UInt32 mask;
    UInt32 count;
    if (cores == 1) { mask = 0x03000000; count = 2; }
    else if (cores == 2) { mask = 0x0f000000; count = 4; }
    else if (cores == 3) { mask = 0x3f000000; count = 6; }
    else { printf("VXE380D ERROR: psVideoContext->i32ParallelCores (%d) unsupported\n", cores); return kIOReturnError; }
    auto available = [&]() -> UInt32 {
        UInt32 used = mask;
        for (UInt32 i = 0; i < count; ++i) {
            void *buffer = ptr(client, 6296 + 40 * i);
            if (!buffer) return 0xffffffff;
            if (!u(buffer, 0)) used &= ~(0x1000000U << i);
        }
        return used;
    };
    UInt32 used = available();
    if (used == 0xffffffff) {
        printf("VXE380D ERROR: codedBuffer == NULL in checkEnoughSpaceInTheOutputBuffer\n"); return kIOReturnError;
    }
    UInt32 tries = 0;
    while ((used & 0x15000000) && (used & 0x2a000000)) {
        UInt32 limit = u(client, 9764) <= 200 ? 200 : u(client, 9764);
        if (tries > limit) break;
        if (tries == limit) {
            printf("VXE380D DEBUG: StreaBufferFullTries = %d but no free buffers -> DROP the frame\n", tries);
            return kIOReturnNoSpace;
        }
        UInt32 delay = tries > 19 ? 3 : 1;
        if (b(driver, 240) & 0x40)
            printf("VXE380 DEBUG: f %d enc %d - BufferUsed = 0x%08x. sleep %d ms (count %d))\n",
                u(frame, 24), u(frame, 28), used, delay, tries);
        IOSleep(delay);
        used = available();
        if (used == 0xffffffff) {
            printf("VXE380D ERROR: codedBuffer == NULL in checkEnoughSpaceInTheOutputBuffer\n"); return kIOReturnError;
        }
        if ((used & 0x15000000) && (used & 0x2a000000)) ++tries;
    }
    UInt32 encoded = u(frame, 28);
    if (encoded == 1) { u(driver, 600 + 4 * (u(driver, 620) & 1)) = 1; return 0; }
    void *context = at(client, 16);
    if (!encoded) u(driver, 600 + 4 * (u(driver, 620) & 1)) = 0;
    if (hardware != 244 && hardware != 245 && hardware != 246) {
        printf("VXE380D ERROR: getDeviceType (%d) unsupported\n", hardware); return kIOReturnError;
    }
    if (!encoded) {
        if (hardware == 244) return 0;
        UInt32 sendCount = hardware == 245 && count == 6 ? 4 : count;
        for (UInt32 slot = 0; slot < sendCount; ++slot) sendCodedBuffer(driver, context, slot);
        return 0;
    }
    UInt32 first = encoded & 1;
    UInt32 sendCount = hardware == 244 ? (cores >= 2 ? 4 : 2) : hardware == 245 && count == 6 ? 4 : count;
    for (UInt32 slot = first; slot < sendCount; slot += 2) {
        if (hardware == 244) sendCodedBufferH4(driver, context, slot);
        else sendCodedBuffer(driver, context, slot);
    }
    u(driver, 600 + 4 * (u(driver, 620) & 1)) = first;
    return 0;
}

// 0xfffffff0086f5a6c and 0xfffffff0086f5af0.
IOReturn nextQuantizer(AppleVXE380Driver *driver, void *context,
    const VXE380PictureManagement *next, const VXE380PictureManagement *additional) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 9; }
    if (additional) VXE380HighCommand(driver, context, 6, nullptr, additional, 52);
    VXE380HighCommand(driver, context, 6, nullptr, next, 52);
    return 0;
}
IOReturn nextReferenceType(AppleVXE380Driver *driver, void *context, UInt32 type, UInt32 nonFirst) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 9; }
    if (type != 2 && type != 4) {
        UInt8 packet[52];
        u(packet, 0) = 0;
        u(packet, 4) = type;
        if (nonFirst) VXEField<UInt16>(packet, 8) = 1;
        else b(packet, 8) = 0;
        VXE380HighCommand(driver, context, 6, nullptr, packet, 52);
    }
    return 0;
}

// 0xfffffff0086f8d94 / 86f8cfc / 86f8e84 / 86f8e0c.
void biasTables(AppleVXE380Driver *driver, void *video, UInt32 type, UInt8 &pendingB) {
    if (!video) { printf("VXE380 ERROR: psVideo == NULL in H264_LoadDirectBiasTables\n"); return; }
    UInt32 bank = u(driver, 648);
    for (SInt32 i = 52; i >= 0; i -= 2)
        driver->writeRegister(bank, 0x124, u(video, 7544 + 4 * i + (type == 2 ? 424 : 0)));
    for (UInt32 i = 0; i < u(video, 0); ++i) {
        UInt32 pipeBank = u(driver, 652 + 4 * i);
        driver->writeRegister(pipeBank, 0x344, u(video, 8392));
        driver->writeRegister(pipeBank, 0x184, u(video, type == 2 ? 8400 : 8396));
    }
    for (SInt32 i = 1779; i >= 1727; i -= 2)
        driver->writeRegister(bank, 0x128, u(video, 4 * i));
    UInt32 interType = type != 2 && pendingB ? 2 : type;
    for (SInt32 i = 52; i >= 0; i -= 2)
        driver->writeRegister(bank, 0x12c, u(video, 7756 + 4 * i + (interType == 2 ? 424 : 0)));
    pendingB = type == 2;
}

// 0xfffffff0087050b8 / 0xfffffff008705140.
UInt32 defaultRandomSlices(void *p, UInt32 number) {
    if (number < 10) return 0;
    UInt32 q = VXE380QuantizerForScale(VXEField<double>(p, 632));
    return q > u(p, 144) || (q > u(p, 140)
        && divide(30 * u(p, 252), 100) <= unsignedInteger(VXEField<double>(p, 1560)));
}
UInt32 defaultSlices(void *p, void *frame) {
    if (!frame) { printf("VXE380 ERROR: getoverrideTotalSlices called with FrameSettings == NULL\n"); return 0; }
    UInt32 number = u(frame, 24);
    UInt32 limit = b(frame, 12) ? 22 : 24;
    UInt32 hardware = u(p, 0);
    if (number < 10 || hardware == 244 || u(p, 20) != 0xcdcdcdcd) return 0;
    UInt32 macroblocks = (u(p, 36) >> 4) * (u(p, 32) >> 4)
        * unsignedInteger(VXEField<double>(p, 480) + 0.5);
    UInt32 base = macroblocks < 0x1a5e1 ? 1 : 2;
    if (macroblocks > 0x3bc40 && hardware == 246) base = 3;
    UInt32 max = base + 1 < (hardware == 246 ? 3U : 2U) ? base + 1 : (hardware == 246 ? 3 : 2);
    UInt32 override = u(p, 28);
    UInt32 value = override == 0xcdcdcdcd ? base : override;
    if (base == max || override != 0xcdcdcdcd) return 0;
    return VXE380QuantizerForScale(VXEField<double>(p, 1656 + 120 * (number & 511))) > limit
        || VXE380QuantizerForScale(VXEField<double>(p, 632)) > limit ? value : value + 1;
}

// 0xfffffff008709874.
double randomSlice(void *state) {
    SInt32 value = VXEField<SInt32>(state, 0);
    value = static_cast<SInt32>(static_cast<UInt32>(-3399 * (value / 44488))
        + static_cast<UInt32>(48271 * (value % 44488)));
    if (value <= 0) value = static_cast<SInt32>(static_cast<UInt32>(value) + 0x7fffffff);
    VXEField<SInt32>(state, 0) = value;
    return static_cast<double>(value) / 2147483650.0;
}
}

// 0xfffffff0086ef85c.
IOReturn VXE380FillSliceMap(void *context, VXE380MemoryInfo *sliceMap, void *frame,
    UInt32 randomSlices, UInt32 overrideSlices, UInt8 fixedSlices) {
    if (!context) { printf("TOPAZ ERROR: APP_FillSliceMap psEnc == NULL\n"); return 9; }
    if (!sliceMap) { printf("TOPAZ ERROR: APP_FillSliceMap psInputSliceMap == NULL\n"); return 9; }
    if (!frame) { printf("TOPAZ ERROR: APP_FillSliceMap FrameInfo == NULL\n"); return 9; }
    auto *output = reinterpret_cast<UInt8 *>(sliceMap->virtualAddress);
    if (!output) { printf("TOPAZ ERROR: pvBuffer == NULL\n"); return 9; }
    if (b(context, 5463)) { printf("TOPAZ ERROR: bArbitrarySO NOT supported yet\n"); return 9; }
    UInt32 slices = UInt8(overrideSlices ? overrideSlices : b(context, 5465));
    UInt32 height = VXEField<UInt16>(context, 34);
    bool oddPair = slices == 2 && (height & 16);
    if (!u(context, 8732)) VXEField<UInt64>(context, 8728) = 0x101263f22ULL;
    *output++ = slices;
    UInt32 macroblock = 0;
    UInt32 index = 0;
    for (; static_cast<SInt32>(index) < static_cast<SInt32>(slices) - 1; ++index) {
        UInt32 pixels;
        UInt32 widthMB = VXEField<UInt16>(context, 24) >> 4;
        UInt32 stride = u(context, 6556);
        if (fixedSlices & 1) pixels = divide(VXEField<UInt16>(context, 34), slices) & 0xfff0;
        else {
            UInt32 remaining = slices - index;
            pixels = divide(height, remaining) & 0xfffffff0;
            UInt32 processed = VXEField<UInt16>(context, 34) - height;
            UInt32 minimum = randomSlices ? (u(context, 12) + oddPair) * widthMB : 0;
            if (minimum + (((divide(height, remaining) >> 4) * (remaining - 1) + (processed >> 4)) * widthMB) >= 0x4000) {
                do { pixels -= 16; }
                while ((minimum + ((processed >> 4) + (pixels >> 4) * (remaining - 1)) * widthMB) >> 14);
            }
        }
        if ((slices & 0xfe) == 2 && VXEField<SInt32>(context, 8) >= 2 && u(context, 12)
            && (randomSlices & 1) && divide(widthMB, stride) * stride == widthMB) {
            SInt32 offset;
            do {
                double count = static_cast<double>(u(context, 12));
                offset = integer(randomSlice(at(context, 8728)) * (count + count + static_cast<double>(oddPair)) + 0.5)
                    - static_cast<SInt32>(u(context, 12) + oddPair);
            } while (static_cast<UInt32>(offset) == u(context, 8736 + 4 * UInt8(index)));
            u(context, 8744 + 4 * UInt8(index)) = offset;
            pixels += 16 * offset;
        }
        UInt32 rows = divide((pixels >> 4) * widthMB, u(context, 6556));
        macroblock += UInt8(rows) * u(context, 6556);
        if (macroblock >= 0x4000) {
            printf("TOPAZ ERROR: last slice ui32StartMB = %d >= %d\n", macroblock, 0x4000); return 9;
        }
        height -= pixels;
        *output++ = index;
        *output++ = rows;
    }
    *output++ = index;
    *output = divide((height >> 4) * (VXEField<UInt16>(context, 24) >> 4), u(context, 6556));
    return 0;
}

namespace {
// 0xfffffff0086eed3c, 86eeed4, 86ef060. Plane dispatch is reviewed in
// EncodeSurfaceABI.json; pixelFormat is the native serializer's +164 field.
bool planar(UInt32 format) { return format == 2033463856 || format == 1714696752; }
bool biPlanar(UInt32 format) { return format == 875704422 || format == 875704438; }
bool packed(UInt32 format) { return format == 2037741158 || format == 2037741171; }
UInt32 pixelFormat(H264IOSurfaceBuf *buffer) { return VXEField<UInt32>(buffer->surface, 164); }
void yuvAddresses(H264IOSurfaceBuf *buffer, void **y, void **uv, void **v) {
    IOSurface *surface = buffer->surface;
    if (surface) {
        UInt32 format = pixelFormat(buffer);
        if (biPlanar(format)) {
            *y = reinterpret_cast<void *>(buffer->kernelAddress + surface->getPlaneOffset(0));
            *uv = reinterpret_cast<void *>(buffer->kernelAddress + surface->getPlaneOffset(1));
            *v = *uv;
            return;
        }
        if (planar(format)) {
            *y = reinterpret_cast<void *>(buffer->kernelAddress + surface->getPlaneOffset(0));
            *uv = reinterpret_cast<void *>(buffer->kernelAddress + surface->getPlaneOffset(1));
            *v = reinterpret_cast<void *>(buffer->kernelAddress + surface->getPlaneOffset(2));
            return;
        }
        if (packed(format)) {
            *y = reinterpret_cast<void *>(buffer->kernelAddress + surface->getPlaneOffset(0));
            *uv = *y; *v = *y; return;
        }
        printf("H264IOSurfaceBuf ERROR: request YUVKernelAddress with bad pixelFormat (0x%08x)\n", format);
    }
    *y = nullptr; *uv = nullptr; *v = nullptr;
}
IOReturn yuvOffsets(H264IOSurfaceBuf *buffer, UInt32 *y, UInt32 *uv, UInt32 *v) {
    IOSurface *surface = buffer->surface;
    if (!surface) {
        printf("H264IOSurfaceBuf ERROR: request YUVGartOffset with m_Buffer.pIOSurface == NULL\n");
    } else {
        UInt32 format = pixelFormat(buffer);
        if (biPlanar(format)) { *y = surface->getPlaneOffset(0); *uv = surface->getPlaneOffset(1); *v = *uv; return 0; }
        if (planar(format)) { *y = surface->getPlaneOffset(0); *uv = surface->getPlaneOffset(1); *v = surface->getPlaneOffset(2); return 0; }
        if (packed(format)) { *y = surface->getPlaneOffset(0); *uv = *y; *v = *y; return 0; }
        printf("H264IOSurfaceBuf ERROR: request YUVGartOffset with bad pixelFormat (0x%08x)\n", format);
    }
    *y = 0; *uv = 0; *v = 0;
    return kIOReturnError;
}
void yuvStride(H264IOSurfaceBuf *buffer, UInt32 *y, UInt32 *uv) {
    IOSurface *surface = buffer->surface;
    if (surface) {
        UInt32 format = pixelFormat(buffer);
        if (planar(format) || biPlanar(format)) { *y = surface->getPlaneBytesPerRow(0); *uv = surface->getPlaneBytesPerRow(1); return; }
        if (packed(format)) { *y = surface->getPlaneBytesPerRow(0); *uv = *y; return; }
        printf("H264IOSurfaceBuf ERROR: request YUVStride with bad pixelFormat (0x%08x)\n", format);
    }
    *y = 0; *uv = 0;
}

// 0xfffffff0086f517c.
IOReturn weightedPrediction(AppleVXE380Driver *driver, void *context, VXE380MemoryInfo *source, void *values) {
    if (!context) printf("TOPAZ ERROR: IMG_V_SetWeightedPredictionValues: psEnc NULL\n");
    else if (!source) printf("TOPAZ ERROR: IMG_V_SetWeightedPredictionValues: psSrcBuffer NULL\n");
    else if (!values) printf("TOPAZ ERROR: IMG_V_SetWeightedPredictionValues: psWeightedPredictionValues NULL\n");
    else {
        if (!b(context, 3544)) return 0;
        UInt32 slot = driver->findSourceSlot(context, source);
        if (slot != 255) {
            void *destination = ptr(context, 3200 + 40 * slot);
            if (destination) memcpy(destination, values, 68);
            return 0;
        }
        printf("VXE380 ERROR: IMG_V_SetWeightedPredictionValues slot == 0xFF\n");
    }
    return 9;
}

// 0xfffffff0086f49f8.
IOReturn sendSource(AppleVXE380Driver *driver, void *context, void *parameters,
    VXE380MemoryInfo *source, UInt32 number) {
    if (!context) printf("VXE380 ERROR: SendSourceFrame psEnc == NULL\n");
    else if (!parameters) printf("VXE380 ERROR: SendSourceFrame VideoParams == NULL\n");
    else if (!source) printf("VXE380 ERROR: SendSourceFrame psSrcBuffer == NULL\n");
    else if (!source->buffer) printf("VXE380 ERROR: SendSourceFrame psSrcBuffer->IOSurfaceBuffer == NULL\n");
    else {
        UInt32 slot = driver->findSourceSlot(context, source);
        if (slot == 255) printf("VXE380 ERROR: IMG_V_FindWhichSlot failed\n");
        else {
            u(context, 5752 + 4 * slot) = number;
            UInt32 y, uv, v;
            IOReturn result = device(driver) == 244 ? yuvOffsets(source->buffer, &y, &v, &uv)
                                                  : yuvOffsets(source->buffer, &y, &uv, &v);
            if (result) printf("VXE380 ERROR: IMG_V_SendSourceFrame YUVGartOffset failed\n");
            else {
                y += source->gartOffset; uv += source->gartOffset; v += source->gartOffset;
                if (!y || !uv || !v) printf("VXE380 ERROR: YUVGartAddress == NULL (0x%x 0x%x 0x%x)\n", y, uv, v);
                else {
                    UInt32 yStride, uvStride;
                    yuvStride(source->buffer, &yStride, &uvStride);
                    if (!yStride || !uvStride) printf("VXE380 ERROR: YUVStride == 0 (Y %d UV %d)\n", yStride, uvStride);
                    else if ((yStride | uvStride) & 63)
                        printf("VXE380 ERROR: YUVStride modulo 64 not valid (Y %d UV %d)\n", yStride, uvStride);
                    else {
                        UInt8 packet[36];
                        u(packet, 0) = 0; u(packet, 4) = 0;
                        u(packet, 8) = y; u(packet, 12) = uv; u(packet, 16) = v;
                        u(packet, 20) = y; u(packet, 24) = uv; u(packet, 28) = v;
                        b(packet, 32) = number; b(packet, 33) = slot;
                        VXE380HighCommand(driver, context, 7, nullptr, packet, 36);
                        return 0;
                    }
                }
            }
        }
    }
    return 9;
}

// 0xfffffff0086f4bcc.
IOReturn sendReferences(AppleVXE380Driver *driver, void *context, VXE380MemoryInfo *first,
    VXE380MemoryInfo *second, VXE380MemoryInfo *longTerm, UInt32 longHeader, UInt8 slot) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 9; }
    UInt8 packet[36];
    if (longTerm) {
        u(packet, 0) = 3; u(packet, 4) = longTerm->gartOffset;
        b(packet, 10) = 0; b(packet, 9) = longHeader ? slot : 255;
        VXE380HighCommand(driver, context, 7, nullptr, packet, 36);
    }
    if (first) {
        u(packet, 0) = 1; u(packet, 4) = first->gartOffset;
        b(packet, 8) = longHeader; VXEField<UInt16>(packet, 9) = 255;
        VXE380HighCommand(driver, context, 7, nullptr, packet, 36);
    }
    if (second) {
        u(packet, 0) = 2; u(packet, 4) = second->gartOffset;
        b(packet, 8) = longHeader; VXEField<UInt16>(packet, 9) = 255;
        b(packet, 11) = first == second;
        VXE380HighCommand(driver, context, 7, nullptr, packet, 36);
    }
    return 0;
}

// 0xfffffff0086f5ca4 and 0xfffffff0086f5c24.
IOReturn encodePicture(AppleVXE380Driver *driver, void *context, void *frame) {
    if (!context) { printf("VXE380D ERROR: psEnc == NULL\n"); return 9; }
    if (!frame) { printf("VXE380D ERROR: FrameInfo == NULL\n"); return 9; }
    UInt32 sync;
    if (!u(frame, 28)) {
        if (u(context, 20) != 2) printf("VXE380D ERROR: psVideo->eStandard not recognized\n");
        else if (device(driver) == 244) {
            VXE380LowCommand(driver, context, 2, &sync, static_cast<VXE380MemoryInfo *>(at(context, 2744)));
            VXE380LowCommand(driver, context, 2, &sync, static_cast<VXE380MemoryInfo *>(at(context, 2824)));
        }
    }
    VXE380LowCommand(driver, context, 3, &sync, nullptr);
    return 0;
}

void motionFromBestMultipass(void *client) {
    UInt32 width = VXEField<UInt16>(client, 9320);
    UInt32 height = VXEField<UInt16>(client, 9322);
    UInt32 xStart = width / 320, yStart = height / 320;
    UInt32 xEnd = (width >> 4) - 2 * xStart;
    UInt32 yEnd = (height >> 4) - 2 * yStart;
    UInt32 twice = 2 * u(client, 11072);
    void *source = twice > 15 ? nullptr : ptr(client, 1896 + 40 * twice);
    UInt32 rowStride = 16 * (((width >> 4) + 3) & 0x1ffc);
    UInt32 horizontal = 0, vertical = 0;
    for (UInt32 y = yStart; static_cast<SInt32>(y) < static_cast<SInt32>(yEnd); ++y) {
        UInt32 *row = reinterpret_cast<UInt32 *>(static_cast<UInt8 *>(source) + rowStride * y);
        for (UInt32 x = xStart; static_cast<SInt32>(x) < static_cast<SInt32>(xEnd); ++x, row += 4) {
            for (UInt32 component = 0; component < 4; ++component) {
                UInt32 word = row[component];
                SInt32 dx = static_cast<SInt32>(word << 17) >> 31;
                dx = (static_cast<UInt32>(dx) & 0xfffff000) | UInt16(word >> 2);
                SInt32 dy = static_cast<SInt32>(word << 1) >> 31;
                dy = (static_cast<UInt32>(dy) & 0xfffff000) | (static_cast<SInt32>(word) >> 18);
                horizontal += dx < 0 ? -dx : dx;
                vertical += dy < 0 ? -dy : dy;
            }
        }
    }
    SInt32 samples = static_cast<SInt32>((yEnd - yStart) * (xEnd - xStart));
    double x = static_cast<double>(horizontal) / static_cast<double>(samples) * 0.25;
    double y = static_cast<double>(vertical) / static_cast<double>(samples) * 0.25;
    VXEField<double>(client, 11080) = x;
    VXEField<double>(client, 11088) = y;
    switch (u(client, 11076)) {
        case 1: VXEField<double>(client, 11080) = x * 0.5; VXEField<double>(client, 11088) = y * 0.5; break;
        case 2: VXEField<double>(client, 11080) = x / 3.0; VXEField<double>(client, 11088) = y / 3.0; break;
        case 3: VXEField<double>(client, 11080) = x * 0.25; VXEField<double>(client, 11088) = y * 0.25; break;
    }
}
}

// 0xfffffff0086efe3c.
IOReturn AppleVXE380Driver::encodeAndSendFrame(void *client, void *frame, void *sourceRecord,
    bool flushDelayed, bool skipFlushMMU) {
    if (!client) { printf("VXE380 ERROR: IMG_V_EncodeAndSendFrame CurrentClient == NULL\n"); return 9; }
    if (!frame) { printf("VXE380 ERROR: IMG_V_EncodeAndSendFrame FrameInfo == NULL\n"); return 9; }
    auto **source = static_cast<VXE380MemoryInfo **>(sourceRecord);
    void *context = at(client, 16);
    auto fail = [&](const char *message, IOReturn status = 9, UInt32 value = 0) -> IOReturn {
        printf(message, value);
        UInt32 slot = findSourceSlot(context, *source);
        releaseSourceSlot(context, slot);
        if (b(frame, 3672)) { b(frame, 3672) = 0; bzero(*source, 40); }
        else completeFrameMemoryInfo(client, *source, 0);
        *source = nullptr;
        if (u(this, 624)) --u(this, 624);
        return status;
    };
    if (!source) return fail("VXE380 ERROR: IMG_V_EncodeAndSendFrame ppsSrcBuffer == NULL\n");
    if (!*source) return fail("VXE380 ERROR: IMG_V_EncodeAndSendFrame *ppsSrcBuffer == NULL\n");
    if (u(frame, 16) >= 2)
        return fail("VXE380 ERROR: IMG_V_EncodeAndSendFrame FrameInfo->multiPassEndPassCounter (%d) >= H264VIDEOENCODER_MULTI_PASS_PASSES\n", 9, u(frame, 16));
    if (b(client, 9752) == 1) VXEField<UInt64>(frame, 992) = nanoseconds();
    VXE380PictureManagement next, extra;
    bzero(&next, 52); bzero(&extra, 52);
    u(frame, 28) = u(client, 5808 + 4 * u(frame, 16));
    VXEField<void *>(frame, 1512) = *source;
    if (b(this, 248)) {
        UInt32 high = device(this) == 245 && (u(frame, 24) < 3 || u(frame, 3492) - 5 < 4);
        clockOnHardware(1, high, "ENCODE");
    }
    void *parameters = at(client, 9304);
    if (!skipFlushMMU) flushMMUCache();
    UInt32 mode = u(client, 8844);
    if (mode == 3) {
        UInt32 temporary = 0;
        UInt32 usage = u(client, 9076);
        void *controller;
        if (!usage) {
            controller = ptr(client, 10136);
            if (!controller) return fail("VXE380 ERROR: CurrentClient->DefaultERC == NULL but IMG_CODEC_H264_ERC\n");
            u(frame, 3592) = VXE380EncodeDefaultERC(controller, parameters, at(client, 9904), frame, &next, &extra, &temporary);
        } else if (usage == 20 || usage == 37 || usage == 333332) {
            controller = ptr(client, 10144);
            if (!controller) return fail("VXE380 ERROR: CurrentClient->StreamingERC == NULL but IMG_CODEC_H264_ERC\n");
            u(frame, 3592) = VXE380EncodeStreamingERC(controller, parameters, frame, &next, &extra, &temporary);
            VXE380StreamingEncoded(controller, frame);
        } else if (usage == 333333) {
            controller = ptr(client, 10152);
            if (!controller) return fail("VXE380 ERROR: CurrentClient->CaptureERC == NULL but IMG_CODEC_H264_ERC\n");
            u(frame, 3592) = VXE380EncodeCaptureERC(controller, parameters, frame, &next, &extra, &temporary);
        } else return fail("VXE380D ERROR: CurrentClient->IMG_RCSettings.ui32RCUsage not supported (%d)\n", 9, usage);
    } else if (mode == 6) {
        void *controller = ptr(client, 10120);
        if (!controller) return fail("VXE380 ERROR: CurrentClient->SoftwareRC == NULL but IMG_RCMODE_SWRC\n");
        VXE380MemoryInfo *control = nullptr;
        if (b(client, 9410)) {
            if (inputControl(this, context, *source, &control)) return fail("VXE380 ERROR: IMG_V_GetInpCtrlBuf failed\n");
            if (!control) return fail("VXE380 ERROR: pInpCtrlBuf == NULL\n");
        }
        prepareSoftwareRC(controller, control, ptr(client, 10112), frame);
        UInt32 qp = softwareQuantizer(controller);
        if (!u(frame, 24)) qp = 26;
        u(frame, 3592) = qp;
        next.words[0] = 4; next.words[1] = 32; next.words[3] = UInt8(qp) << 16;
        UInt32 type = u(controller, 88);
        u(frame, 3492) = type == 0xbaaaaaad ? 3 : type;
        memcpy(at(frame, 1600), at(controller, 128), 16);
    }
    IOReturn result = outputSpace(this, client, frame);
    if (result) {
        if (result != kIOReturnNoSpace) return fail("VXE380 ERROR: checkEnoughSpaceInTheOutputBuffer failed\n");
        printf("VXE380 WARNING: skipping F %d - no space in the output buffer. The user is not reading...\n", u(frame, 24));
        if (u(client, 8844) == 3 && !u(client, 9076)) VXE380DefaultFrameSkipped(ptr(client, 10136), frame);
        if (u(frame, 3492) != 2) {
            void *node = ptr(client, 10056);
            for (UInt32 i = 1; node && i <= 3; ++i) {
                if (ptr(node, 24)) return fail("VXE380 ERROR: B->next != NULL\n");
                void *pending = ptr(node, 8);
                if (!pending) return fail("VXE380 ERROR: B->FrameInfo == NULL\n");
                void *previous = ptr(node, 16);
                if (u(pending, 3492) == 2) {
                    printf("VXE380 WARNING: Will remove B : slot %d (counter %d F # %d)\n", b(node, 0), u(pending, 8), u(pending, 24));
                    u(pending, 3492) = 4;
                    VXESnapshotDPB(ptr(client, 10112), at(pending, 104), u(pending, 24), "SKIP B");
                    VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(u(pending, 8), u(pending, 20), 0);
                    ++u(client, 5816 + 4 * u(pending, 16));
                    VXEField<void *>(client, 10056) = previous;
                    if (previous) VXEField<void *>(previous, 24) = nullptr;
                    IOFree(node, 32);
                } else VXEField<void *>(client, 10056) = previous;
                node = ptr(client, 10056);
            }
        }
        u(frame, 3492) = 4;
        while (dequeueHighCommand(at(client, 24), nullptr, nullptr, nullptr, nullptr)) {}
    }
    UInt32 type = u(frame, 3492);
    mode = u(client, 8844);
    if (mode == 3 || mode == 6) {
        if (type != 4) {
            UInt32 reference = type;
            if (mode == 3) {
                if (type == 5 || type == 6) reference = 1;
                else if (type == 7) reference = 0;
                else if (type == 8) reference = 3;
            }
            if (nextReferenceType(this, context, reference, u(frame, 28) != 0))
                return fail("VXE380 ERROR: IMG_V_SetNextRefType failed\n");
            if (nextQuantizer(this, context, &next, mode == 3 ? &extra : nullptr))
                return fail("VXE380 ERROR: IMG_V_SetNextQP failed\n");
            if (mode == 3) {
                if (b(client, 9753)) b(client, 11059) = 0;
                else biasTables(this, at(client, 24), reference, b(client, 11059));
                if (flushDelayed || type - 5 <= 1) {
                    result = VXE380FlushStream(this, context, u(frame, 24) + 1 - u(client, 5816 + 4 * u(frame, 16)));
                    if (result) return fail("VXE380D ERROR: IMG_V_FlushStream failed\n", result);
                }
            }
        }
    }
    type = u(frame, 3492);
    if (type == 4) {
        if (!(*source)->buffer)
            return fail("VXE380 ERROR: IMG_V_EncodeAndSendFrame *ppsSrcBuffer->IOSurfaceBuffer == NULL SKIP\n");
        UInt32 slot = findSourceSlot(context, *source);
        releaseSourceSlot(context, slot);
        completeFrameMemoryInfo(client, *source, 0);
        *source = nullptr;
        VXESnapshotDPB(ptr(client, 10112), at(frame, 104), u(frame, 24), "SKIP");
        if (b(client, 9752) == 1) VXEField<UInt64>(frame, 1024) = nanoseconds();
        VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(u(frame, 8), u(frame, 20), 0);
        ++u(client, 5816 + 4 * u(frame, 16));
        if (b(this, 248)) clockOffHardware(1, "SKIPPED");
    } else {
        UInt32 random = 1, slices = 0;
        if (mode == 6) random = 0;
        else if (mode == 3) {
            UInt32 usage = u(client, 9076);
            if (!usage) { random = defaultRandomSlices(ptr(client, 10136), u(frame, 24)); slices = defaultSlices(ptr(client, 10136), frame); }
            else if (usage == 20 || usage == 37 || usage == 333332) {
                void *controller = ptr(client, 10144);
                random = VXEField<double>(controller, 31664) >= VXE380ScaleForQuantizer(u(controller, 144));
                slices = u(controller, 0) == 246 && u(controller, 16) >= 3
                    ? (VXEField<double>(controller, 31664) <= VXE380ScaleForQuantizer(u(controller, 148)) ? 3 : 2) : 0;
            }
        }
        auto *map = static_cast<VXE380MemoryInfo *>(at(client, 4008 + 40 * b(frame, 3656)));
        if (VXE380FillSliceMap(context, map, frame, random, slices, b(client, 9753) != 0))
            return fail("VXE380D ERROR: APP_FillSliceMap failed\n");
        if (type > 8) return fail("VXE380 ERROR: FrameInfo->FrameType not recognized (%d)\n", 9, type);
        if ((1U << type) & 0x1eb) {
            if (type - 7 <= 1 && b(client, 8866)) {
                if ((*source)->buffer)
                    return fail("VXE380 ERROR: IMG_V_EncodeAndSendFrame *ppsSrcBuffer->IOSurfaceBuffer != NULL\n");
                memcpy(*source, at(client, 6520), 40);
                b(frame, 3672) = 1;
                auto *reconstructed = VXEField<VXE380MemoryInfo *>(client, 10080);
                if (!reconstructed) return fail("VXE380 ERROR: F %d CurrentClient->IntraWasInterFrame->rec == NULL\n", 0, u(frame, 24));
                void *sourceY = reinterpret_cast<void *>(reconstructed->virtualAddress);
                void *y = nullptr, *uv = nullptr, *v = nullptr;
                UInt32 yStride = 0, uvStride = 0;
                yuvAddresses((*source)->buffer, &y, &uv, &v);
                yuvStride((*source)->buffer, &yStride, &uvStride);
                if (!sourceY) return fail("VXE380 ERROR: IntraWasInterFrame sY == NULL\n", 0);
                if (!y) return fail("VXE380 ERROR: IntraWasInterFrame dY == NULL\n", 0);
                if (!uv) return fail("VXE380 ERROR: IntraWasInterFrame dU == NULL\n", 0);
                if (!v) return fail("VXE380 ERROR: IntraWasInterFrame dV == NULL\n", 0);
                if (!yStride) return fail("VXE380 ERROR: IntraWasInterFrame strideY == 0\n", 0);
                UInt32 width = VXEField<UInt16>(client, 9320), height = VXEField<UInt16>(client, 9322);
                void *sourceUV = static_cast<UInt8 *>(sourceY) + ((height + 31) & 0x1ffe0) * width;
                if (b(client, 9752) == 1) VXEField<UInt64>(frame, 1032) = nanoseconds();
                UInt64 start = (b(this, 242) & 0x40) ? nanoseconds() : 0;
                VXE380DetileLuma(sourceY, y, width, (height + 31) & 0x1ffe0, yStride);
                VXE380DetileChroma(sourceUV, uv, width, ((height + 31) >> 1) & 0xfff0, yStride);
                if (b(client, 9752) == 1) VXEField<UInt64>(frame, 1040) = nanoseconds();
                if (b(this, 242) & 0x40)
                    printf("VXE380: F %d detile %d ms (x1000) \n", u(frame, 24), UInt32((nanoseconds() - start) / 1000));
            } else {
                if (b(client, 9752) == 1) bzero(at(frame, 1032), 16);
                if (!(*source)->buffer)
                    return fail("VXE380 ERROR: IMG_V_EncodeAndSendFrame *ppsSrcBuffer->IOSurfaceBuffer == NULL REG\n");
            }
            UInt32 hardware = device(this);
            if (hardware - 245 <= 1 && weightedPrediction(this, context, *source, at(frame, 1372)))
                return fail("VXE380 ERROR: IMG_V_SetWeightedPredictionValues failed\n");
            if (sendSource(this, context, parameters, *source, u(frame, 24) - u(client, 5816 + 4 * u(frame, 16))))
                return fail("VXE380 ERROR: IMG_V_SendSourceFrame failed\n");
            UInt32 usage = u(client, 9076);
            void *controller = mode == 6 ? ptr(client, 10120) : nullptr;
            if (mode == 3) {
                if (!usage) controller = ptr(client, 10136);
                else if (usage == 20 || usage == 37 || usage == 333332) controller = ptr(client, 10144);
                else if (usage == 333333) controller = ptr(client, 10152);
                else return fail("VXE380 ERROR: CurrentClient->IMG_RCSettings.ui32RCUsage not recognized (%d). fail\n", 9, usage);
            }
            if (VXE380ManageDPB(ptr(client, 10112), mode, usage, controller, frame) == 0xbaaaaaad)
                return fail("VXE380 ERROR: ManageDPBBuffer returned H264VIDEOENCODER_INVALID_VALUE.\n");
            if (!VXEField<UInt16>(client, 8828)) {
                UInt32 longHeader;
                if (u(frame, 1460) == 1 || u(frame, 1444) || b(frame, 1440)
                    || u(client, 10032) != 1 || u(client, 10036) != 2) {
                    if (u(client, 10032) != 1 || u(client, 10036) != 2)
                        VXESnapshotDPB(ptr(client, 10112), at(frame, 104), u(frame, 24), "ENCODE");
                    bool isIntra = type <= 8 && ((1U << type) & 0x189);
                    if (VXE380CreateLongTermHeader(this, client, b(frame, 3656), isIntra, 0, 0, type == 3 || type == 8, frame))
                        return fail("VXE380 ERROR: IMG_V_CreateLTHeader failed\n");
                    longHeader = 1;
                } else longHeader = 0;
                if (sendReferences(this, context, VXEField<VXE380MemoryInfo *>(frame, 1488),
                    VXEField<VXE380MemoryInfo *>(frame, 1496), VXEField<VXE380MemoryInfo *>(frame, 1504), longHeader, b(frame, 3656)))
                    return fail("VXE380 ERROR: IMG_V_SendRefFrames failed\n");
            } else if (type - 5 <= 1) {
                if (sendReferences(this, context, nullptr, nullptr, VXEField<VXE380MemoryInfo *>(frame, 1504), 0, 255))
                    return fail("VXE380 ERROR: IMG_V_SendRefFrames failed\n");
            }
            UInt32 boarding = u(this, 620) & 1;
            VXEField<void *>(this, 560 + 8 * boarding) = frame;
            VXEField<void *>(this, 576 + 8 * boarding) = client;
            ++u(this, 624);
            if (encodePicture(this, context, frame)) return fail("VXE380 ERROR: IMG_V_EncodePicture failed\n");
            ++u(client, (type - 5 < 2 ? 5840 : type == 1 ? 5832 : 5824) + 4 * u(frame, 16));
            ++u(client, 5808 + 4 * u(frame, 16));
        } else if (type == 2) {
            if (!VXEField<UInt16>(client, 8828))
                return fail("VXE380 ERROR: CurrentClient->IMG_RCSettings.ui16BFrames = 0 but B frame is set -> fail\n");
            if (!(*source)->buffer)
                return fail("VXE380 ERROR: IMG_V_EncodeAndSendFrame psSrcBuffer->IOSurfaceBuffer == NULL B\n");
            UInt32 hardware = device(this);
            if (hardware - 245 <= 1 && weightedPrediction(this, context, *source, at(frame, 1372)))
                return fail("VXE380 ERROR: IMG_V_SetWeightedPredictionValues failed\n");
            if (sendSource(this, context, parameters, *source,
                u(frame, 24) - u(client, 5816 + 4 * u(frame, 16)) + u(client, 11064)))
                return fail("VXE380 ERROR: IMG_V_SendSourceFrame failed\n");
            UInt32 boarding = u(this, 620) & 1;
            VXEField<void *>(this, 560 + 8 * boarding) = frame;
            VXEField<void *>(this, 576 + 8 * boarding) = client;
            ++u(this, 624);
            if (encodePicture(this, context, frame)) return fail("VXE380 ERROR: IMG_V_EncodePicture failed\n");
            ++u(client, 5848 + 4 * u(frame, 16));
            ++u(client, 5808 + 4 * u(frame, 16));
        } else {
            // Frame type4 was consumed above. Other in-range values retain the
            // donor's skipped-frame branch, including source completion.
            if (!(*source)->buffer)
                return fail("VXE380 ERROR: IMG_V_EncodeAndSendFrame *ppsSrcBuffer->IOSurfaceBuffer == NULL SKIP\n");
            UInt32 slot = findSourceSlot(context, *source);
            releaseSourceSlot(context, slot);
            completeFrameMemoryInfo(client, *source, 0); *source = nullptr;
            VXESnapshotDPB(ptr(client, 10112), at(frame, 104), u(frame, 24), "SKIP");
            if (b(client, 9752) == 1) VXEField<UInt64>(frame, 1024) = nanoseconds();
            VXEField<AppleVXE380UserClient *>(client, 0)->sendFrame(u(frame, 8), u(frame, 20), 0);
            ++u(client, 5816 + 4 * u(frame, 16));
            if (b(this, 248)) clockOffHardware(1, "SKIPPED");
        }
    }
    if (b(client, 9752) == 1) VXEField<UInt64>(frame, 1000) = VXEField<UInt64>(this, 4296);
    if (b(client, 11068)) motionFromBestMultipass(client);
    return 0;
}

namespace {
// The donor moves 128 bits per load/store. Keep those transfers and their order
// when converting the tiled reconstructed image back into the client's surface.
struct alignas(16) Block { UInt64 words[2]; };
inline Block loadBlock(const UInt8 *p) { Block value; memcpy(&value, p, 16); return value; }
inline void storeBlock(UInt8 *p, Block value) { memcpy(p, &value, 16); }
void detile(void *source, void *destination, UInt32 width, UInt32 height, UInt32 stride, bool chroma) {
    auto *base = static_cast<UInt8 *>(source);
    auto *row = static_cast<UInt8 *>(destination);
    UInt32 halfTile = chroma ? 256 : 512;
    UInt32 tile = halfTile * 2;
    UInt32 sourceAdvance = (chroma ? 16 : 32) * width;
    UInt64 destinationAdvance = static_cast<UInt64>(chroma ? 16 : 32) * stride;
    UInt32 rowCount = chroma ? 16 : 32;
    if (height) {
        do {
            UInt8 *chunk = base;
            UInt8 *out = row;
            UInt32 aligned = width & 0xffffffe0;
            for (UInt32 processed = 0; processed != aligned; processed += 32) {
                UInt8 *line = out;
                for (UInt32 offset = 0; offset != halfTile; offset += 64) {
                    Block a = loadBlock(chunk + offset);
                    Block e = loadBlock(chunk + offset + halfTile);
                    Block b0 = loadBlock(chunk + offset + 16);
                    Block c = loadBlock(chunk + offset + 32);
                    Block d = loadBlock(chunk + offset + 48);
                    Block f = loadBlock(chunk + offset + halfTile + 16);
                    Block g = loadBlock(chunk + offset + halfTile + 32);
                    Block h = loadBlock(chunk + offset + halfTile + 48);
                    storeBlock(line, a);
                    storeBlock(line + 16, e);
                    storeBlock(line + stride, b0);
                    storeBlock(line + stride + 16, f);
                    storeBlock(line + 2ULL * stride, c);
                    storeBlock(line + 2ULL * stride + 16, g);
                    storeBlock(line + 3ULL * stride, d);
                    storeBlock(line + 3ULL * stride + 16, h);
                    line += 4ULL * stride;
                }
                chunk += tile;
                out += 32;
            }
            if (width & 31) {
                for (UInt32 offset = 0; offset != halfTile; offset += 64) {
                    Block a = loadBlock(chunk + offset);
                    Block b0 = loadBlock(chunk + offset + 16);
                    Block c = loadBlock(chunk + offset + 32);
                    Block d = loadBlock(chunk + offset + 48);
                    storeBlock(out, a);
                    storeBlock(out + stride, b0);
                    storeBlock(out + 2ULL * stride, c);
                    storeBlock(out + 3ULL * stride, d);
                    out += 4ULL * stride;
                }
            }
            base += sourceAdvance;
            row += destinationAdvance;
            height -= rowCount;
        } while (height);
    }
}
}
// 0xfffffff00870a664 and 0xfffffff00870a7e8.
void VXE380DetileLuma(void *source, void *destination, UInt32 width, UInt32 height, UInt32 stride) {
    detile(source, destination, width, height, stride, false);
}
void VXE380DetileChroma(void *source, void *destination, UInt32 width, UInt32 height, UInt32 stride) {
    detile(source, destination, width, height, stride, true);
}
