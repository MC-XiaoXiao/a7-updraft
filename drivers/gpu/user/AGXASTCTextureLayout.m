#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <IOSurface/IOSurfaceRef.h>
#include <mach/vm_page_size.h>

typedef struct { uint64_t words[2]; } AGXWatermark;
typedef struct { NSUInteger x, y, z; } AGXOrigin;
typedef struct { NSUInteger width, height, depth; } AGXExtent;
typedef struct { AGXOrigin origin; AGXExtent size; } AGXRegion;
typedef struct {
    NSUInteger bx, by, px, py, offset;
    BOOL page;
} AGXLevel;
typedef struct {
    NSUInteger bw, bh, width, height, depth, levels, slices;
    NSUInteger rawSize, sliceStride, alignment;
    BOOL pageTwiddled, is3D;
    AGXLevel level[32];
    AGXWatermark watermark;
} AGXASTCState;

static Class astcClass;
static Class astcSuperclass;
static Ivar astcStateIvar;

static NSUInteger alignUp(NSUInteger value, NSUInteger alignment)
{
    return (value + alignment - 1) & ~(alignment - 1);
}

static NSUInteger ceilDiv(NSUInteger value, NSUInteger divisor)
{
    return (value + divisor - 1) / divisor;
}

static NSUInteger nextPowerOfTwo(NSUInteger value)
{
    NSUInteger result = 1;
    while (result < value) result <<= 1;
    return result;
}

/* AGX/PVR Morton order. y occupies even bits, x odd bits. */
static NSUInteger mortonRect(NSUInteger x, NSUInteger y, NSUInteger px, NSUInteger py)
{
    NSUInteger lx = 0, ly = 0;
    while ((1ULL << lx) < px) ++lx;
    while ((1ULL << ly) < py) ++ly;
    NSUInteger common = lx < ly ? lx : ly;
    NSUInteger result = 0;
    for (NSUInteger bit = 0; bit < common; ++bit) {
        result |= ((y >> bit) & 1) << (bit * 2);
        result |= ((x >> bit) & 1) << (bit * 2 + 1);
    }
    if (lx > common) result |= (x >> common) << (common * 2);
    if (ly > common) result |= (y >> common) << (common * 2);
    return result;
}

static AGXASTCState *stateOf(id object)
{
    return *(AGXASTCState **)((uint8_t *)object + ivar_getOffset(astcStateIvar));
}

static NSUInteger formatWidth(NSUInteger format)
{
    switch (format) {
        case 186: case 204: case 222: return 4;
        case 187: case 205: case 223: return 5;
        case 188: case 206: case 224: return 5;
        case 189: case 207: case 225: return 6;
        case 190: case 208: case 226: return 6;
        case 192: case 210: case 228: return 8;
        case 193: case 211: case 229: return 8;
        case 194: case 212: case 230: return 8;
        case 195: case 213: case 231: return 10;
        case 196: case 214: case 232: return 10;
        case 197: case 215: case 233: return 10;
        case 198: case 216: case 234: return 10;
        case 199: case 217: case 235: return 12;
        default: return 12;
    }
}

static NSUInteger formatHeight(NSUInteger format)
{
    switch (format) {
        case 186: case 204: case 222: return 4;
        case 187: case 205: case 223: return 4;
        case 188: case 206: case 224: return 5;
        case 189: case 207: case 225: return 5;
        case 190: case 208: case 226: return 6;
        case 192: case 210: case 228: return 5;
        case 193: case 211: case 229: return 6;
        case 194: case 212: case 230: return 8;
        case 195: case 213: case 231: return 5;
        case 196: case 214: case 232: return 6;
        case 197: case 215: case 233: return 8;
        case 198: case 216: case 234: return 10;
        case 199: case 217: case 235: return 10;
        default: return 12;
    }
}

static NSUInteger descriptorSlices(id descriptor)
{
    MTLTextureType type = [descriptor textureType];
    NSUInteger count = [descriptor arrayLength];
    if (type == MTLTextureTypeCube) return 6;
    if (type == MTLTextureTypeCubeArray) return count * 6;
    if (type == MTLTextureType3D) return 1;
    return count;
}

static void buildLevels(AGXASTCState *state, MTLTextureType type)
{
    NSUInteger cursor = 0;
    NSUInteger maxDim = state->width > state->height ? state->width : state->height;
    if (state->depth > maxDim) maxDim = state->depth;
    /* 17H35 0x1b6b6568c counts the entire physical chain for any mipmapped texture. */
    NSUInteger layoutLevels = state->levels >= 2 ? 64 - __builtin_clzll(maxDim) : 1;
    NSUInteger px = nextPowerOfTwo(ceilDiv(state->width, state->bw));
    NSUInteger py = nextPowerOfTwo(ceilDiv(state->height, state->bh));
    NSUInteger pz = nextPowerOfTwo(state->depth);
    for (NSUInteger level = 0; level < layoutLevels; ++level) {
        NSUInteger w = state->width >> level;
        NSUInteger h = state->height >> level;
        NSUInteger bx = ceilDiv(w ?: 1, state->bw), by = ceilDiv(h ?: 1, state->bh);
        AGXLevel *entry = &state->level[level];
        entry->bx = bx;
        entry->by = by;
        entry->offset = cursor;
        entry->page = state->pageTwiddled && bx >= 32 && by >= 32;
        if (entry->page) {
            entry->px = ceilDiv(bx, 32);
            entry->py = ceilDiv(by, 32);
            cursor += entry->px * entry->py * 16384;
        } else {
            entry->px = MAX(px >> level, 1);
            entry->py = MAX(py >> level, 1);
            if (state->is3D) {
                NSUInteger depth = pz >> level;
                cursor += MAX(entry->px, 4) * MAX(entry->py, 4) * MAX(depth, 4) * 16;
            } else {
                cursor += entry->px * entry->py * 16;
            }
        }
    }
    /* Whole tiles already meet the IOSurface alignment. Pad the tail once. */
    if (state->pageTwiddled) cursor = alignUp(cursor, state->alignment);
    /* Cube arrays pack faces directly. Plain cubes pad each face like 2D arrays. */
    if (state->slices >= 2 && type != MTLTextureTypeCubeArray) cursor = alignUp(cursor, 4096);
    state->sliceStride = cursor;
    state->rawSize = state->sliceStride * state->slices;
}

static id astcInit(id object, SEL command, id device, id descriptor, BOOL backed)
{
    (void)command; (void)device;
    struct objc_super superInfo = { object, astcSuperclass };
    object = ((id (*)(struct objc_super *, SEL))objc_msgSendSuper)(&superInfo, @selector(init));
    AGXASTCState *state = calloc(1, sizeof(*state));
    NSUInteger format = [descriptor pixelFormat];
    state->bw = formatWidth(format);
    state->bh = formatHeight(format);
    state->width = [descriptor width];
    state->height = [descriptor height];
    state->depth = [descriptor depth];
    state->levels = [descriptor mipmapLevelCount];
    state->slices = descriptorSlices(descriptor);
    MTLTextureType type = [descriptor textureType];
    state->is3D = type == MTLTextureType3D;
    state->alignment = IOSurfaceAlignProperty(kIOSurfaceOffset, 1);
    NSUInteger bx = ceilDiv(state->width, state->bw);
    NSUInteger by = ceilDiv(state->height, state->bh);
    /* 0x1b6b6617c..1d4 compares the IOSurface alignment to the VM page
     * independently of the fixed 32 x 32 block tile. */
    state->pageTwiddled = !backed && !state->is3D &&
        bx * by * 16 >= vm_page_size && vm_page_size >= state->alignment &&
        !(state->levels >= 2 && state->slices >= 2 && state->alignment > 4096) &&
        (bx >= 32 && by >= 32) && !(nextPowerOfTwo(bx) == bx && nextPowerOfTwo(by) == by);
    state->watermark.words[0] = 0xf57ea228cb29a7afULL;
    state->watermark.words[1] = 0x2dc830aca8e16c20ULL;
    buildLevels(state, type);
    *(AGXASTCState **)((uint8_t *)object + ivar_getOffset(astcStateIvar)) = state;
    return object;
}

static NSUInteger astcSize(id object, SEL command) { (void)command; return stateOf(object)->rawSize + 16; }
static NSUInteger astcAlignment(id object, SEL command)
{
    (void)command;
    AGXASTCState *state = stateOf(object);
    return state->pageTwiddled ? state->alignment : 4096;
}
static AGXExtent astcGranularity(id object, SEL command)
{
    (void)command; AGXASTCState *state = stateOf(object);
    return (AGXExtent){state->bw, state->bh, 1};
}
static AGXWatermark astcWatermark(id object, SEL command)
{
    (void)command; return stateOf(object)->watermark;
}
static void astcInitialize(id object, SEL command, void *memory) { (void)object; (void)command; (void)memory; }
static void astcFinalize(id object, SEL command, void *memory)
{
    (void)command; AGXASTCState *state = stateOf(object);
    memcpy((uint8_t *)memory + state->rawSize, &state->watermark, sizeof(state->watermark));
}

static NSUInteger blockAddress(const AGXLevel *level, NSUInteger x, NSUInteger y)
{
    if (level->page) {
        NSUInteger tx = x / 32, ty = y / 32;
        return (ty * level->px + tx) * 16384 + mortonRect(x & 31, y & 31, 32, 32) * 16;
    }
    return mortonRect(x, y, level->px, level->py) * 16;
}

static void copyBlocks(id object, const void *linear, NSUInteger linearOffset,
                       NSUInteger rowBytes, NSUInteger imageBytes, void *texture,
                       NSUInteger slice, NSUInteger level, AGXRegion region, BOOL toTexture)
{
    AGXASTCState *state = stateOf(object);
    AGXLevel *entry = &state->level[level];
    NSUInteger x0 = region.origin.x / state->bw, y0 = region.origin.y / state->bh;
    NSUInteger x1 = ceilDiv(region.origin.x + region.size.width, state->bw);
    NSUInteger y1 = ceilDiv(region.origin.y + region.size.height, state->bh);
    NSUInteger zCount = region.size.depth ? region.size.depth : 1;
    NSUInteger physical = slice * state->sliceStride + entry->offset;
    /* A8 ASTC copies advance the linear image only, even for a 3D region. */
    for (NSUInteger z = 0; z < zCount; ++z) {
        for (NSUInteger y = y0; y < y1 && y < entry->by; ++y) {
            for (NSUInteger x = x0; x < x1 && x < entry->bx; ++x) {
                uint8_t *dst = (uint8_t *)texture + physical + blockAddress(entry, x, y);
                const uint8_t *src = (const uint8_t *)linear + linearOffset +
                    (y - y0) * rowBytes + (x - x0) * 16;
                if (toTexture) memcpy(dst, src, 16);
                else memcpy((uint8_t *)linear + linearOffset + (y - y0) * rowBytes +
                            (x - x0) * 16, dst, 16);
            }
        }
        linearOffset += imageBytes;
    }
}

static void astcFromLinear(id object, SEL command, const void *bytes, NSUInteger offset,
    NSUInteger rowBytes, NSUInteger imageBytes, void *memory, NSUInteger slice,
    NSUInteger level, AGXRegion region)
{
    (void)command; copyBlocks(object, bytes, offset, rowBytes, imageBytes, memory, slice, level, region, YES);
}
static void astcToLinear(id object, SEL command, const void *memory, NSUInteger slice,
    NSUInteger level, AGXRegion region, void *bytes, NSUInteger offset,
    NSUInteger rowBytes, NSUInteger imageBytes)
{
    (void)command; copyBlocks(object, bytes, offset, rowBytes, imageBytes, (void *)memory, slice, level, region, NO);
}
static void astcDealloc(id object, SEL command)
{
    (void)command; free(stateOf(object));
    struct objc_super superInfo = { object, astcSuperclass };
    ((void (*)(struct objc_super *, SEL))objc_msgSendSuper)(&superInfo, @selector(dealloc));
}

void AGXASTCTextureLayoutInstall(void)
{
    if (astcClass) return;
    astcSuperclass = objc_getClass("AGXTextureLayout");
    astcClass = objc_allocateClassPair(astcSuperclass, "AGXASTCTextureLayout", 0);
    class_addIvar(astcClass, "_astcState", sizeof(AGXASTCState *), 3, "^{AGXASTCState}");
    astcStateIvar = class_getInstanceVariable(astcClass, "_astcState");
    class_addMethod(astcClass, sel_registerName("initWithDevice:descriptor:isHeapOrBufferBacked:"), (IMP)astcInit, "@@:@@B");
    class_addMethod(astcClass, sel_registerName("size"), (IMP)astcSize, "Q16@0:8");
    class_addMethod(astcClass, sel_registerName("alignment"), (IMP)astcAlignment, "Q16@0:8");
    class_addMethod(astcClass, sel_registerName("copyGranularity"), (IMP)astcGranularity, "{?=QQQ}16@0:8");
    class_addMethod(astcClass, sel_registerName("watermark"), (IMP)astcWatermark, "{?=[2Q]}16@0:8");
    class_addMethod(astcClass, sel_registerName("initializeTextureMemory:"), (IMP)astcInitialize, "v24@0:8^v16");
    class_addMethod(astcClass, sel_registerName("finalizeTextureMemory:"), (IMP)astcFinalize, "v24@0:8^v16");
    class_addMethod(astcClass, sel_registerName("copyFromLinearBytes:linearOffset:linearBytesPerRow:linearBytesPerImage:toTextureMemory:textureSlice:textureLevel:textureRegion:"), (IMP)astcFromLinear, "v120@0:8r^v16Q24Q32Q40^v48Q56Q64{?={?=QQQ}{?=QQQ}}72");
    class_addMethod(astcClass, sel_registerName("copyFromTextureMemory:textureSlice:textureLevel:textureRegion:toLinearBytes:linearOffset:linearBytesPerRow:linearBytesPerImage:"), (IMP)astcToLinear, "v120@0:8r^v16Q24Q32{?={?=QQQ}{?=QQQ}}40^v88Q96Q104Q112");
    class_addMethod(astcClass, sel_registerName("dealloc"), (IMP)astcDealloc, "v16@0:8");
    objc_registerClassPair(astcClass);
}

id AGXASTCTextureLayoutCreate(id device, id descriptor, BOOL backed)
{
    id object = [astcClass alloc];
    return ((id (*)(id, SEL, id, id, BOOL))objc_msgSend)(object, sel_registerName("initWithDevice:descriptor:isHeapOrBufferBacked:"), device, descriptor, backed);
}
