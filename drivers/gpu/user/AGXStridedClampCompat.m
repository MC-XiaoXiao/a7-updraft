/* Work around the A7 (G3_B0 / PowerVR G6430) TPU strided border-color erratum.
 *
 * When a strided (linear, TEXTYPE_STRIDE=4) 2D texture is sampled with
 * sAddressMode == MTLSamplerAddressModeClampToZero (hardware mode 4) at an
 * out-of-bounds X coordinate and an in-bounds Y coordinate, the G3_B0 TPU
 * adds ((y * pixel_stride) >> 1) bytes to the BorderColor table GPU address.
 * Rows landing on 0x440..0x4af read non-zero compressed border-table entries,
 * and y * pixel_stride >= 0x8000 faults past the 16 KiB BorderColor mapping.
 *
 * Twiddled textures (layout=1) are unaffected. When a compute dispatch binds
 * both a ClampToZero-S sampler and one or more read-only strided 2D textures,
 * materialize a private twiddled copy inside the same serial compute encoder
 * using texture2d::read() before running the original dispatch.
 */
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <objc/runtime.h>
#include <os/lock.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

enum {
    AGXMaxComputeTextures = 31,
    AGXMaxComputeSamplers = 16,
};

typedef struct {
    id encoder;
    id pipeline;
    id textures[AGXMaxComputeTextures];
} AGXComputeBindings;

typedef struct {
    id device;
    id<MTLComputePipelineState> copyFloat;
    id<MTLComputePipelineState> copySRGB;
    id<MTLComputePipelineState> copyUint;
    id<MTLComputePipelineState> copySint;
} AGXCopyPipelines;

typedef enum {
    AGXCopyFloat = 0,
    AGXCopySRGB = 1,
    AGXCopyUint = 2,
    AGXCopySint = 3,
} AGXCopyKind;

static ptrdiff_t computeImplOffset;
static atomic_bool workaroundInstalled;
static IMP origSetPipeline;
static IMP origSetTexture;
static IMP origSetTextures;
static IMP origDispatch;
static IMP origEndEncoding;
static IMP origDeferredEndEncoding;
static IMP origReInit;
static IMP origDealloc;

static os_unfair_lock bindingsLock = OS_UNFAIR_LOCK_INIT;
static AGXComputeBindings *bindings;
static size_t bindingsCount;
static size_t bindingsCapacity;

static os_unfair_lock pipelinesLock = OS_UNFAIR_LOCK_INIT;
static AGXCopyPipelines *devicePipelines;
static size_t devicePipelinesCount;
static size_t devicePipelinesCapacity;

static _Thread_local BOOL inWorkaround;

static inline uint32_t readU32(const uint8_t *base, size_t offset)
{
    uint32_t value;
    memcpy(&value, base + offset, sizeof(value));
    return value;
}

static inline uint64_t readU64(const uint8_t *base, size_t offset)
{
    uint64_t value;
    memcpy(&value, base + offset, sizeof(value));
    return value;
}

static inline uint8_t *readPtr(const uint8_t *base, size_t offset)
{
    uint8_t *value;
    memcpy(&value, base + offset, sizeof(value));
    return value;
}

static AGXComputeBindings *findOrCreateBindingsLocked(id encoder)
{
    for (size_t i = 0; i < bindingsCount; ++i) {
        if (bindings[i].encoder == encoder)
            return &bindings[i];
    }
    if (bindingsCount == bindingsCapacity) {
        size_t next = bindingsCapacity ? bindingsCapacity * 2 : 16;
        AGXComputeBindings *grown = realloc(bindings, next * sizeof(*bindings));
        if (!grown) return NULL;
        bindings = grown;
        bindingsCapacity = next;
    }
    AGXComputeBindings *entry = &bindings[bindingsCount++];
    memset(entry, 0, sizeof(*entry));
    entry->encoder = encoder;
    return entry;
}

static void clearBindings(id encoder)
{
    id oldPipeline = nil;
    id oldTextures[AGXMaxComputeTextures];
    memset(oldTextures, 0, sizeof(oldTextures));
    BOOL found = NO;

    os_unfair_lock_lock(&bindingsLock);
    for (size_t i = 0; i < bindingsCount; ++i) {
        if (bindings[i].encoder == encoder) {
            oldPipeline = bindings[i].pipeline;
            memcpy(oldTextures, bindings[i].textures, sizeof(oldTextures));
            bindings[i] = bindings[--bindingsCount];
            found = YES;
            break;
        }
    }
    os_unfair_lock_unlock(&bindingsLock);

    if (!found) return;
    [oldPipeline release];
    for (unsigned i = 0; i < AGXMaxComputeTextures; ++i)
        [oldTextures[i] release];
}

static BOOL snapshotBindings(id encoder, id *outPipeline, id outTextures[AGXMaxComputeTextures])
{
    *outPipeline = nil;
    memset(outTextures, 0, sizeof(id) * AGXMaxComputeTextures);
    BOOL found = NO;

    os_unfair_lock_lock(&bindingsLock);
    for (size_t i = 0; i < bindingsCount; ++i) {
        if (bindings[i].encoder == encoder) {
            *outPipeline = [bindings[i].pipeline retain];
            for (unsigned j = 0; j < AGXMaxComputeTextures; ++j)
                outTextures[j] = [bindings[i].textures[j] retain];
            found = YES;
            break;
        }
    }
    os_unfair_lock_unlock(&bindingsLock);
    return found;
}

static const char copyKernelSource[] =
    "#include <metal_stdlib>\n"
    "using namespace metal;\n"
    "kernel void copy_f(texture2d<float, access::write> d [[texture(0)]],\n"
    "                   texture2d<float, access::read> s [[texture(1)]],\n"
    "                   uint2 p [[thread_position_in_grid]]) {\n"
    "    if (p.x < d.get_width() && p.y < d.get_height())\n"
    "        d.write(s.read(p), p);\n"
    "}\n"
    "static inline float lin_to_srgb1(float c) {\n"
    "    c = clamp(c, 0.0f, 1.0f);\n"
    "    return (c <= 0.0031308f) ? (12.92f * c) : (1.055f * pow(c, 1.0f / 2.4f) - 0.055f);\n"
    "}\n"
    "kernel void copy_srgb(texture2d<float, access::write> d [[texture(0)]],\n"
    "                      texture2d<float, access::read> s [[texture(1)]],\n"
    "                      uint2 p [[thread_position_in_grid]]) {\n"
    "    if (p.x < d.get_width() && p.y < d.get_height()) {\n"
    "        float4 c = s.read(p);\n"
    "        c.rgb = float3(lin_to_srgb1(c.r), lin_to_srgb1(c.g), lin_to_srgb1(c.b));\n"
    "        d.write(c, p);\n"
    "    }\n"
    "}\n"
    "kernel void copy_u(texture2d<uint, access::write> d [[texture(0)]],\n"
    "                   texture2d<uint, access::read> s [[texture(1)]],\n"
    "                   uint2 p [[thread_position_in_grid]]) {\n"
    "    if (p.x < d.get_width() && p.y < d.get_height())\n"
    "        d.write(s.read(p), p);\n"
    "}\n"
    "kernel void copy_i(texture2d<int, access::write> d [[texture(0)]],\n"
    "                   texture2d<int, access::read> s [[texture(1)]],\n"
    "                   uint2 p [[thread_position_in_grid]]) {\n"
    "    if (p.x < d.get_width() && p.y < d.get_height())\n"
    "        d.write(s.read(p), p);\n"
    "}\n";

static id<MTLComputePipelineState> copyPipelineForDevice(id<MTLDevice> device, AGXCopyKind kind)
{
    os_unfair_lock_lock(&pipelinesLock);
    for (size_t i = 0; i < devicePipelinesCount; ++i) {
        if (devicePipelines[i].device == device) {
            id<MTLComputePipelineState> pso = nil;
            if (kind == AGXCopyFloat) pso = devicePipelines[i].copyFloat;
            else if (kind == AGXCopySRGB) pso = devicePipelines[i].copySRGB;
            else if (kind == AGXCopyUint) pso = devicePipelines[i].copyUint;
            else pso = devicePipelines[i].copySint;
            os_unfair_lock_unlock(&pipelinesLock);
            return pso;
        }
    }
    os_unfair_lock_unlock(&pipelinesLock);

    id<MTLComputePipelineState> psoF = nil;
    id<MTLComputePipelineState> psoS = nil;
    id<MTLComputePipelineState> psoU = nil;
    id<MTLComputePipelineState> psoI = nil;
    @autoreleasepool {
        NSString *source = [[NSString alloc] initWithBytesNoCopy:(void *)copyKernelSource
                                                          length:sizeof(copyKernelSource) - 1
                                                        encoding:NSUTF8StringEncoding
                                                    freeWhenDone:NO];
        NSError *error = nil;
        id<MTLLibrary> library = [device newLibraryWithSource:source options:nil error:&error];
        [source release];
        if (!library) return nil;

        id<MTLFunction> fnF = [library newFunctionWithName:@"copy_f"];
        id<MTLFunction> fnS = [library newFunctionWithName:@"copy_srgb"];
        id<MTLFunction> fnU = [library newFunctionWithName:@"copy_u"];
        id<MTLFunction> fnI = [library newFunctionWithName:@"copy_i"];
        psoF = fnF ? [device newComputePipelineStateWithFunction:fnF error:&error] : nil;
        psoS = fnS ? [device newComputePipelineStateWithFunction:fnS error:&error] : nil;
        psoU = fnU ? [device newComputePipelineStateWithFunction:fnU error:&error] : nil;
        psoI = fnI ? [device newComputePipelineStateWithFunction:fnI error:&error] : nil;
        [fnF release];
        [fnS release];
        [fnU release];
        [fnI release];
        [library release];
    }

    os_unfair_lock_lock(&pipelinesLock);
    for (size_t i = 0; i < devicePipelinesCount; ++i) {
        if (devicePipelines[i].device == device) {
            id<MTLComputePipelineState> existing = nil;
            if (kind == AGXCopyFloat) existing = devicePipelines[i].copyFloat;
            else if (kind == AGXCopySRGB) existing = devicePipelines[i].copySRGB;
            else if (kind == AGXCopyUint) existing = devicePipelines[i].copyUint;
            else existing = devicePipelines[i].copySint;
            os_unfair_lock_unlock(&pipelinesLock);
            [psoF release];
            [psoS release];
            [psoU release];
            [psoI release];
            return existing;
        }
    }
    if (devicePipelinesCount == devicePipelinesCapacity) {
        size_t next = devicePipelinesCapacity ? devicePipelinesCapacity * 2 : 4;
        AGXCopyPipelines *grown = realloc(devicePipelines, next * sizeof(*devicePipelines));
        if (!grown) {
            os_unfair_lock_unlock(&pipelinesLock);
            [psoF release];
            [psoS release];
            [psoU release];
            [psoI release];
            return nil;
        }
        devicePipelines = grown;
        devicePipelinesCapacity = next;
    }
    AGXCopyPipelines *slot = &devicePipelines[devicePipelinesCount++];
    slot->device = device;
    slot->copyFloat = psoF;
    slot->copySRGB = psoS;
    slot->copyUint = psoU;
    slot->copySint = psoI;
    id<MTLComputePipelineState> result = nil;
    if (kind == AGXCopyFloat) result = slot->copyFloat;
    else if (kind == AGXCopySRGB) result = slot->copySRGB;
    else if (kind == AGXCopyUint) result = slot->copyUint;
    else result = slot->copySint;
    os_unfair_lock_unlock(&pipelinesLock);
    return result;
}

static AGXCopyKind classifyFormat(MTLPixelFormat format, MTLPixelFormat *writeFormat)
{
    *writeFormat = format;
    switch ((NSUInteger)format) {
        case MTLPixelFormatR8Unorm_sRGB:
            *writeFormat = MTLPixelFormatR8Unorm;
            return AGXCopySRGB;
        case MTLPixelFormatRG8Unorm_sRGB:
            *writeFormat = MTLPixelFormatRG8Unorm;
            return AGXCopySRGB;
        case MTLPixelFormatRGBA8Unorm_sRGB:
            *writeFormat = MTLPixelFormatRGBA8Unorm;
            return AGXCopySRGB;
        case MTLPixelFormatBGRA8Unorm_sRGB:
            *writeFormat = MTLPixelFormatBGRA8Unorm;
            return AGXCopySRGB;
        case 553: /* MTLPixelFormatBGRA10_XR_sRGB */
            *writeFormat = (MTLPixelFormat)552;
            return AGXCopySRGB;
        case 555: /* MTLPixelFormatBGR10_XR_sRGB */
            *writeFormat = (MTLPixelFormat)554;
            return AGXCopySRGB;
        case MTLPixelFormatR8Uint:
        case MTLPixelFormatRG8Uint:
        case MTLPixelFormatRGBA8Uint:
        case MTLPixelFormatR16Uint:
        case MTLPixelFormatRG16Uint:
        case MTLPixelFormatRGBA16Uint:
        case MTLPixelFormatR32Uint:
        case MTLPixelFormatRG32Uint:
        case MTLPixelFormatRGBA32Uint:
        case MTLPixelFormatRGB10A2Uint:
            return AGXCopyUint;
        case MTLPixelFormatR8Sint:
        case MTLPixelFormatRG8Sint:
        case MTLPixelFormatRGBA8Sint:
        case MTLPixelFormatR16Sint:
        case MTLPixelFormatRG16Sint:
        case MTLPixelFormatRGBA16Sint:
        case MTLPixelFormatR32Sint:
        case MTLPixelFormatRG32Sint:
        case MTLPixelFormatRGBA32Sint:
            return AGXCopySint;
        default:
            return AGXCopyFloat;
    }
}

static void hookSetPipeline(id self, SEL cmd, id pipeline)
{
    if (!inWorkaround) {
        [pipeline retain];
        id old = nil;
        os_unfair_lock_lock(&bindingsLock);
        AGXComputeBindings *entry = findOrCreateBindingsLocked(self);
        if (entry) {
            old = entry->pipeline;
            entry->pipeline = pipeline;
        }
        os_unfair_lock_unlock(&bindingsLock);
        if (!entry) [pipeline release];
        [old release];
    }
    ((void (*)(id, SEL, id))origSetPipeline)(self, cmd, pipeline);
}

static void hookSetTexture(id self, SEL cmd, id texture, NSUInteger index)
{
    if (!inWorkaround && index < AGXMaxComputeTextures) {
        [texture retain];
        id old = nil;
        os_unfair_lock_lock(&bindingsLock);
        AGXComputeBindings *entry = findOrCreateBindingsLocked(self);
        if (entry) {
            old = entry->textures[index];
            entry->textures[index] = texture;
        }
        os_unfair_lock_unlock(&bindingsLock);
        if (!entry) [texture release];
        [old release];
    }
    ((void (*)(id, SEL, id, NSUInteger))origSetTexture)(self, cmd, texture, index);
}

static void hookSetTextures(id self, SEL cmd, const id *textures, NSRange range)
{
    if (!inWorkaround && range.location < AGXMaxComputeTextures && range.length > 0) {
        NSUInteger limit = range.length;
        if (range.location + limit > AGXMaxComputeTextures)
            limit = AGXMaxComputeTextures - range.location;
        id retained[AGXMaxComputeTextures];
        id old[AGXMaxComputeTextures];
        memset(old, 0, sizeof(old));
        for (NSUInteger k = 0; k < limit; ++k)
            retained[k] = textures ? [textures[k] retain] : nil;

        os_unfair_lock_lock(&bindingsLock);
        AGXComputeBindings *entry = findOrCreateBindingsLocked(self);
        if (entry) {
            for (NSUInteger k = 0; k < limit; ++k) {
                old[k] = entry->textures[range.location + k];
                entry->textures[range.location + k] = retained[k];
            }
        }
        os_unfair_lock_unlock(&bindingsLock);

        if (!entry) {
            for (NSUInteger k = 0; k < limit; ++k) [retained[k] release];
        } else {
            for (NSUInteger k = 0; k < limit; ++k) [old[k] release];
        }
    }
    ((void (*)(id, SEL, const id *, NSRange))origSetTextures)(self, cmd, textures, range);
}

static void hookEndEncoding(id self, SEL cmd)
{
    clearBindings(self);
    ((void (*)(id, SEL))origEndEncoding)(self, cmd);
}

static void hookDeferredEndEncoding(id self, SEL cmd)
{
    clearBindings(self);
    ((void (*)(id, SEL))origDeferredEndEncoding)(self, cmd);
}

static id hookReInit(id self, SEL cmd, id commandBuffer)
{
    clearBindings(self);
    return ((id (*)(id, SEL, id))origReInit)(self, cmd, commandBuffer);
}

static void hookDealloc(id self, SEL cmd)
{
    clearBindings(self);
    ((void (*)(id, SEL))origDealloc)(self, cmd);
}

static void hookDispatch(id self, SEL cmd, MTLSize threadgroupsPerGrid, MTLSize threadsPerThreadgroup)
{
    if (inWorkaround) {
        ((void (*)(id, SEL, MTLSize, MTLSize))origDispatch)(self, cmd, threadgroupsPerGrid, threadsPerThreadgroup);
        return;
    }

    uint8_t *ctx = readPtr((const uint8_t *)self, (size_t)computeImplOffset);
    uint8_t *pipelineImpl = ctx ? readPtr(ctx, 0x300) : NULL;
    uint8_t *variant = pipelineImpl ? readPtr(pipelineImpl, 0) : NULL;
    if (!variant) {
        ((void (*)(id, SEL, MTLSize, MTLSize))origDispatch)(self, cmd, threadgroupsPerGrid, threadsPerThreadgroup);
        return;
    }

    /* Fast path: check whether any bound sampler uses sAddressMode == ClampToZero (4). */
    BOOL hasClampToZeroS = NO;
    for (unsigned j = 0; j < AGXMaxComputeSamplers; ++j) {
        uint8_t *sampImpl = readPtr(ctx, 0xbd0 + (size_t)j * 8);
        if (sampImpl && (((readU64(sampImpl, 0x28) >> 41) & 7u) == 4u)) {
            hasClampToZeroS = YES;
            break;
        }
    }
    if (!hasClampToZeroS) {
        ((void (*)(id, SEL, MTLSize, MTLSize))origDispatch)(self, cmd, threadgroupsPerGrid, threadsPerThreadgroup);
        return;
    }

    /* Identify read-only used bound textures with hardware TEXTYPE_STRIDE (4). */
    uint32_t used = readU32(variant, 0x1c4) | readU32(variant, 0x1d0) |
                    readU32(variant, 0x1dc) | readU32(variant, 0x1ec) |
                    readU32(variant, 0x1f8);
    uint32_t writable = readU32(variant, 0xb0);
    uint32_t bound = (uint32_t)readU64(ctx, 0xab0);
    uint32_t candidates = bound & used & ~writable;
    uint32_t stridedMask = 0;
    for (unsigned i = 0; i < AGXMaxComputeTextures; ++i) {
        if (!(candidates & (1u << i))) continue;
        uint8_t *texImpl = readPtr(ctx, 0xad8 + (size_t)i * 8);
        if (texImpl && ((readU64(texImpl, 0x158) & 7u) == 4u))
            stridedMask |= (1u << i);
    }
    if (!stridedMask) {
        ((void (*)(id, SEL, MTLSize, MTLSize))origDispatch)(self, cmd, threadgroupsPerGrid, threadsPerThreadgroup);
        return;
    }

    id origPipeline = nil;
    id origTextures[AGXMaxComputeTextures];
    if (!snapshotBindings(self, &origPipeline, origTextures) || !origPipeline) {
        [origPipeline release];
        for (unsigned i = 0; i < AGXMaxComputeTextures; ++i) [origTextures[i] release];
        ((void (*)(id, SEL, MTLSize, MTLSize))origDispatch)(self, cmd, threadgroupsPerGrid, threadsPerThreadgroup);
        return;
    }

    id<MTLDevice> device = [self device];
    id<MTLTexture> replacements[AGXMaxComputeTextures];
    id<MTLTexture> owned[AGXMaxComputeTextures];
    memset(replacements, 0, sizeof(replacements));
    memset(owned, 0, sizeof(owned));
    unsigned ownedCount = 0;
    BOOL clobbered = NO;
    BOOL replacedAny = NO;

    inWorkaround = YES;
    for (unsigned i = 0; i < AGXMaxComputeTextures; ++i) {
        if (!(stridedMask & (1u << i))) continue;
        id<MTLTexture> src = origTextures[i];
        if (!src ||
            [src textureType] != MTLTextureType2D ||
            [src mipmapLevelCount] != 1 ||
            [src arrayLength] != 1 ||
            [src sampleCount] != 1) {
            continue;
        }

        id<MTLTexture> reused = nil;
        for (unsigned k = 0; k < i; ++k) {
            if (replacements[k] && origTextures[k] == src) {
                reused = replacements[k];
                break;
            }
        }
        if (reused) {
            replacements[i] = reused;
            continue;
        }

        MTLPixelFormat origFormat = [src pixelFormat];
        MTLPixelFormat writeFormat = origFormat;
        AGXCopyKind kind = classifyFormat(origFormat, &writeFormat);
        id<MTLComputePipelineState> copyPSO = copyPipelineForDevice(device, kind);
        if (!copyPSO) continue;

        NSUInteger width = [src width];
        NSUInteger height = [src height];
        MTLTextureDescriptor *desc = [[MTLTextureDescriptor alloc] init];
        desc.textureType = MTLTextureType2D;
        desc.pixelFormat = writeFormat;
        desc.width = width;
        desc.height = height;
        desc.mipmapLevelCount = 1;
        desc.storageMode = MTLStorageModePrivate;
        desc.usage = MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite |
                     (kind == AGXCopySRGB ? MTLTextureUsagePixelFormatView : 0);
        id<MTLTexture> twidWrite = [device newTextureWithDescriptor:desc];
        [desc release];
        if (!twidWrite) continue;

        clobbered = YES;
        ((void (*)(id, SEL, id))origSetPipeline)(self, @selector(setComputePipelineState:), copyPSO);
        ((void (*)(id, SEL, id, NSUInteger))origSetTexture)(self, @selector(setTexture:atIndex:), twidWrite, 0);
        ((void (*)(id, SEL, id, NSUInteger))origSetTexture)(self, @selector(setTexture:atIndex:), src, 1);
        ((void (*)(id, SEL, MTLSize, MTLSize))origDispatch)(
            self, cmd,
            MTLSizeMake((width + 15) / 16, (height + 15) / 16, 1),
            MTLSizeMake(16, 16, 1));

        id<MTLTexture> twidRead = twidWrite;
        if (kind == AGXCopySRGB) {
            twidRead = [twidWrite newTextureViewWithPixelFormat:origFormat];
            if (!twidRead) {
                owned[ownedCount++] = twidWrite;
                continue;
            }
            [twidWrite release];
        }
        replacements[i] = twidRead;
        owned[ownedCount++] = twidRead;
        replacedAny = YES;
    }

    if (clobbered) {
        if (readU32(ctx, 0x2e4) != 0)
            [self memoryBarrierWithScope:MTLBarrierScopeTextures];
        ((void (*)(id, SEL, id))origSetPipeline)(self, @selector(setComputePipelineState:), origPipeline);
        ((void (*)(id, SEL, id, NSUInteger))origSetTexture)(
            self, @selector(setTexture:atIndex:), replacements[0] ? replacements[0] : origTextures[0], 0);
        ((void (*)(id, SEL, id, NSUInteger))origSetTexture)(
            self, @selector(setTexture:atIndex:), replacements[1] ? replacements[1] : origTextures[1], 1);
        for (unsigned i = 2; i < AGXMaxComputeTextures; ++i) {
            if (replacements[i])
                ((void (*)(id, SEL, id, NSUInteger))origSetTexture)(self, @selector(setTexture:atIndex:), replacements[i], i);
        }
    }

    ((void (*)(id, SEL, MTLSize, MTLSize))origDispatch)(self, cmd, threadgroupsPerGrid, threadsPerThreadgroup);

    if (replacedAny) {
        for (unsigned i = 0; i < AGXMaxComputeTextures; ++i) {
            if (replacements[i])
                ((void (*)(id, SEL, id, NSUInteger))origSetTexture)(self, @selector(setTexture:atIndex:), origTextures[i], i);
        }
    }
    inWorkaround = NO;

    id<MTLCommandBuffer> commandBuffer = [self commandBuffer];
    if (ownedCount && commandBuffer && ![commandBuffer retainedReferences]) {
        unsigned count = ownedCount;
        id<MTLTexture> *kept = malloc(count * sizeof(*kept));
        if (kept) {
            memcpy(kept, owned, count * sizeof(*kept));
            [commandBuffer addCompletedHandler:^(id<MTLCommandBuffer> completed) {
                (void)completed;
                for (unsigned i = 0; i < count; ++i) [kept[i] release];
                free(kept);
            }];
            ownedCount = 0;
        }
    }
    for (unsigned i = 0; i < ownedCount; ++i) [owned[i] release];
    [origPipeline release];
    for (unsigned i = 0; i < AGXMaxComputeTextures; ++i) [origTextures[i] release];
}

void AGXInstallStridedClampWorkaround(void)
{
    bool expected = false;
    if (!atomic_compare_exchange_strong(&workaroundInstalled, &expected, true)) return;
    Class compute = objc_getClass("AGXA7ComputeContext");
    if (!compute) return;
    Ivar ivar = class_getInstanceVariable(compute, "_impl");
    if (!ivar) return;
    computeImplOffset = ivar_getOffset(ivar);

    Method mPipeline = class_getInstanceMethod(compute, @selector(setComputePipelineState:));
    Method mTex = class_getInstanceMethod(compute, @selector(setTexture:atIndex:));
    Method mTexs = class_getInstanceMethod(compute, @selector(setTextures:withRange:));
    Method mDispatch = class_getInstanceMethod(compute, @selector(dispatchThreadgroups:threadsPerThreadgroup:));
    Method mEnd = class_getInstanceMethod(compute, @selector(endEncoding));
    Method mDefEnd = class_getInstanceMethod(compute, sel_registerName("deferredEndEncoding"));
    Method mReInit = class_getInstanceMethod(compute, sel_registerName("reInitWithCommandBuffer:"));
    Method mDealloc = class_getInstanceMethod(compute, sel_registerName("dealloc"));
    if (!mPipeline || !mTex || !mTexs || !mDispatch || !mEnd || !mDealloc) return;

    origSetPipeline = method_setImplementation(mPipeline, (IMP)hookSetPipeline);
    origSetTexture = method_setImplementation(mTex, (IMP)hookSetTexture);
    origSetTextures = method_setImplementation(mTexs, (IMP)hookSetTextures);
    origDispatch = method_setImplementation(mDispatch, (IMP)hookDispatch);
    origEndEncoding = method_setImplementation(mEnd, (IMP)hookEndEncoding);
    if (mDefEnd) origDeferredEndEncoding = method_setImplementation(mDefEnd, (IMP)hookDeferredEndEncoding);
    if (mReInit) origReInit = method_setImplementation(mReInit, (IMP)hookReInit);
    origDealloc = method_setImplementation(mDealloc, (IMP)hookDealloc);
}
