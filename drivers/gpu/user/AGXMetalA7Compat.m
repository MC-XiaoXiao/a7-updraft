/* A7's private swizzle key uses four3-bit selectors at nibble boundaries.
 * Metal13 passes MTLTextureSwizzleChannels. The packaged A7 image retains its
 * own legacy selectors; these bridges preserve its original GPU methods and
 * call the real13 superclass with the native argument layout.
 */
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include <mach-o/loader.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <unistd.h>
#include "AGXTextureDescriptorABI.h"

static SEL nativeInit, legacyInit, legacyImpl, legacyView, nativeSwizzle, nativeSetSwizzle;
static IMP nativeBaseInit;
static IMP nativeDisablePipelineCompilation;
static Ivar pipelineLibraryDevice;
static IMP nativeNewRenderPipeline;
static const char *pipelineTracePath;
extern void agx_a7_install_coreimage_compatibility(void);
extern void AGXInstallStridedClampWorkaround(void);
extern void AGXASTCTextureLayoutInstall(void);
extern id AGXASTCTextureLayoutCreate(id device, id descriptor, BOOL backed);

static id tracedRenderPipeline(id library,SEL command,id name,NSUInteger options,id *reflection,id *error)
{
    CFAbsoluteTime begin=CFAbsoluteTimeGetCurrent();
    id result=((id (*)(id,SEL,id,NSUInteger,id *,id *))nativeNewRenderPipeline)(
        library,command,name,options,reflection,error);
    id device=object_getIvar(library,pipelineLibraryDevice);
    if(object_getClass(device)==objc_getClass("AGXA7Device")) {
        FILE *file=fopen(pipelineTracePath,"a");
        if(file){fprintf(file,"%d\t%.6f\t%s\t%s\n",getpid(),CFAbsoluteTimeGetCurrent()-begin,
            [name UTF8String],result?"OK":"FAILED");fclose(file);}
    }
    return result;
}

// iOS13 ships no A7 pipeline cache. Keep the native library's cache lookup,
// but allow its normal compiler path to supply missing binaries/reflection.
// Other devices retain the caller's original compilation policy.
static void setDisablePipelineCompilation(id library, SEL command, BOOL disabled)
{
    id device = object_getIvar(library,pipelineLibraryDevice);
    if (object_getClass(device) == objc_getClass("AGXA7Device")) disabled = NO;
    ((void (*)(id,SEL,BOOL))nativeDisablePipelineCompilation)(library,command,disabled);
}

static void installPipelineCompatibility(void)
{
    Class library = objc_getClass("_MTLPipelineLibrary");
    pipelineLibraryDevice = class_getInstanceVariable(library,"_device");
    Method method = class_getInstanceMethod(library,sel_registerName("setDisableRunTimeCompilation:"));
    if (!pipelineLibraryDevice || !method) {
        fprintf(stderr,"AGXMetalA7Compat: native pipeline library is unavailable\n");
        return;
    }
    nativeDisablePipelineCompilation = method_setImplementation(method,(IMP)setDisablePipelineCompilation);
    pipelineTracePath=getenv("AGX_PIPELINE_TRACE");
    if(pipelineTracePath && *pipelineTracePath) {
        Method create=class_getInstanceMethod(library,sel_registerName(
            "newRenderPipelineStateWithName:options:reflection:error:"));
        if(create)nativeNewRenderPipeline=method_setImplementation(create,(IMP)tracedRenderPipeline);
    }
}

static uint64_t channelKey(MTLTextureSwizzle channel)
{
    // 16H88 uses RGBA=0,1,2,3 and Zero/One=4,5. Metal13 places
    // Zero/One first. Preserve invalid inputs for native validation.
    if (channel == MTLTextureSwizzleZero) return 4;
    if (channel == MTLTextureSwizzleOne) return 5;
    return channel <= MTLTextureSwizzleAlpha ? channel - MTLTextureSwizzleRed : 7;
}

static uint64_t legacyKey(MTLTextureSwizzleChannels channels)
{
    return channelKey(channels.red) | (channelKey(channels.green)<<4)
        | (channelKey(channels.blue)<<8) | (channelKey(channels.alpha)<<12);
}

static MTLTextureSwizzle nativeChannel(uint64_t channel)
{
    if (channel < 4) return (MTLTextureSwizzle)(channel + MTLTextureSwizzleRed);
    if (channel == 4) return MTLTextureSwizzleZero;
    if (channel == 5) return MTLTextureSwizzleOne;
    return (MTLTextureSwizzle)7;
}

static MTLTextureSwizzleChannels nativeChannels(uint64_t key)
{
    return MTLTextureSwizzleChannelsMake(nativeChannel(key&7),nativeChannel((key>>4)&7),
        nativeChannel((key>>8)&7),nativeChannel((key>>12)&7));
}

// Each invocation owns its snapshot. Forward public descriptor operations to
// the unchanged native descriptor, including validation/resource policy.
@interface AGXA7DescriptorSnapshot : NSObject {
    id descriptor;
    AGXTextureDescriptor12 legacy;
}
- (id)initWithDescriptor:(id)value;
- (void *)descriptorPrivate;
@end

@implementation AGXA7DescriptorSnapshot
- (id)initWithDescriptor:(id)value
{
    self = [super init];
    if (self) {
        descriptor = [value retain];
        const AGXNativeTextureDescriptor *native = ((const void *(*)(id,SEL))objc_msgSend)(
            value,sel_registerName("descriptorPrivate"));
        memcpy(&legacy,native,offsetof(AGXNativeTextureDescriptor,swizzle));
        legacy.swizzle = legacyKey(native->swizzle);
        legacy.compression_mode = native->compression_mode;
        legacy.usage = native->usage;
        legacy.resource_options = native->resource_options;
        legacy.allow_gpu_optimized_contents = native->allow_gpu_optimized_contents;
        legacy.force_resource_index = native->force_resource_index;
        legacy.resource_index = native->resource_index;
        legacy.resolved_usage = native->resolved_usage;
        legacy.cpu_cache_mode = native->cpu_cache_mode;
        legacy.storage_mode = native->storage_mode;
    }
    return self;
}
- (void *)descriptorPrivate { return &legacy; }
- (id)forwardingTargetForSelector:(SEL)selector
{
    (void)selector;
    return descriptor;
}
- (void)dealloc
{
    [descriptor release];
    [super dealloc];
}
@end

static IMP nativeTextureImplementationInit, nativeTextureLayoutInit;
typedef BOOL (*TextureImplementationInit)(id,SEL,id,id,void *,NSUInteger,id,NSUInteger,BOOL,NSUInteger,NSUInteger);

static BOOL initTextureImplementation(id object, SEL command, id device, id descriptor,
    void *surface, NSUInteger plane, id buffer, NSUInteger rowBytes, BOOL allowNPOT,
    NSUInteger sparsePageSize, NSUInteger compressionMode)
{
    AGXA7DescriptorSnapshot *snapshot = [[AGXA7DescriptorSnapshot alloc] initWithDescriptor:descriptor];
    BOOL result = ((TextureImplementationInit)nativeTextureImplementationInit)(object,command,device,
        snapshot,surface,plane,buffer,rowBytes,allowNPOT,sparsePageSize,compressionMode);
    [snapshot release];
    return result;
}

static id initTextureLayout(id object, SEL command, id device, id descriptor, BOOL backed)
{
    NSUInteger format = ((NSUInteger (*)(id,SEL))objc_msgSend)(descriptor, sel_registerName("pixelFormat"));
    if ((format >= 186 && format <= 200 && format != 191) ||
        (format >= 204 && format <= 218 && format != 209) ||
        (format >= 222 && format <= 236 && format != 227)) {
        [object release];
        return AGXASTCTextureLayoutCreate(device, descriptor, backed);
    }
    AGXA7DescriptorSnapshot *snapshot = [[AGXA7DescriptorSnapshot alloc] initWithDescriptor:descriptor];
    id result = ((id (*)(id,SEL,id,id,BOOL))nativeTextureLayoutInit)(object,command,device,snapshot,backed);
    [snapshot release];
    return result;
}

static void installDescriptorCompatibility(void)
{
    Method implementation = class_getInstanceMethod(objc_getClass("AGXA7Texture"),sel_registerName(
        "initImplWithDevice:Descriptor:iosurface:plane:buffer:bytesPerRow:allowNPOT:sparsePageSize:requiredCompressionMode:"));
    Method layout = class_getInstanceMethod(objc_getClass("AGXTextureLayout"),sel_registerName(
        "initWithDevice:descriptor:isHeapOrBufferBacked:"));
    if (!implementation || !layout) {
        fprintf(stderr,"AGXMetalA7Compat: A7 descriptor consumers are unavailable\n");
        return;
    }
    AGXASTCTextureLayoutInstall();
    nativeTextureImplementationInit = method_setImplementation(implementation,(IMP)initTextureImplementation);
    nativeTextureLayoutInit = method_setImplementation(layout,(IMP)initTextureLayout);
}

typedef id (*LegacyInit)(id,SEL,id,NSUInteger,NSUInteger,NSRange,NSRange,uint64_t);
typedef id (*NativeInit)(id,SEL,id,NSUInteger,NSUInteger,NSRange,NSRange,MTLTextureSwizzleChannels);
typedef BOOL (*LegacyImpl)(id,SEL,id,NSUInteger,NSUInteger,NSRange,NSRange,uint64_t);
typedef id (*LegacyView)(id,SEL,NSUInteger,NSUInteger,NSRange,NSRange,uint64_t);

static id initNative(id object, SEL command, id texture, NSUInteger format,
    NSUInteger type, NSRange levels, NSRange slices, MTLTextureSwizzleChannels channels)
{
    (void)command;
    LegacyInit original = (LegacyInit)class_getMethodImplementation(object_getClass(object),legacyInit);
    return original(object,legacyInit,texture,format,type,levels,slices,legacyKey(channels));
}

static id initLegacyBase(id object, SEL command, id texture, NSUInteger format,
    NSUInteger type, NSRange levels, NSRange slices, uint64_t key)
{
    (void)command;
    return ((NativeInit)nativeBaseInit)(object,nativeInit,texture,format,type,levels,slices,nativeChannels(key));
}

static BOOL implNative(id object, SEL command, id texture, NSUInteger format,
    NSUInteger type, NSRange levels, NSRange slices, MTLTextureSwizzleChannels channels)
{
    (void)command;
    LegacyImpl original = (LegacyImpl)class_getMethodImplementation(object_getClass(object),legacyImpl);
    return original(object,legacyImpl,texture,format,type,levels,slices,legacyKey(channels));
}

static id viewNative(id object, SEL command, NSUInteger format, NSUInteger type,
    NSRange levels, NSRange slices, MTLTextureSwizzleChannels channels)
{
    (void)command;
    LegacyView original = (LegacyView)class_getMethodImplementation(object_getClass(object),legacyView);
    return original(object,legacyView,format,type,levels,slices,legacyKey(channels));
}

static uint64_t getLegacySwizzle(id object, SEL command)
{
    (void)command;
    MTLTextureSwizzleChannels value = ((MTLTextureSwizzleChannels (*)(id,SEL))objc_msgSend)(object,nativeSwizzle);
    return legacyKey(value);
}

static void setLegacySwizzle(id object, SEL command, uint64_t key)
{
    (void)command;
    ((void (*)(id,SEL,MTLTextureSwizzleChannels))objc_msgSend)(object,nativeSetSwizzle,nativeChannels(key));
}

static void installCompatibility(void)
{
    Class texture = objc_getClass("AGXTexture");
    Class base = objc_getClass(AGX_METAL_BASE(Texture));
    Class descriptor = objc_getClass("MTLTextureDescriptorInternal");
    if (!texture || !base || !descriptor) {
        fprintf(stderr,"AGXMetalA7Compat: required texture classes are unavailable\n");
        return;
    }
    nativeInit = sel_registerName("initWithTexture:pixelFormat:textureType:levels:slices:swizzle:");
    legacyInit = sel_registerName("initWithTexture:pixelFormat:textureType:levels:slices:a7Key00:");
    legacyImpl = sel_registerName("initImplWithTexture:pixelFormat:textureType:levels:slices:a7Key00:");
    legacyView = sel_registerName("newTextureViewWithPixelFormat:textureType:levels:slices:a7Key00:");
    nativeSwizzle = sel_registerName("swizzle");
    nativeSetSwizzle = sel_registerName("setSwizzle:");
    Method method = class_getInstanceMethod(base,nativeInit);
    nativeBaseInit = method_getImplementation(method);
    bool installed = class_addMethod(base,legacyInit,(IMP)initLegacyBase,
        "@80@0:8@16Q24Q32{_NSRange=QQ}40{_NSRange=QQ}56Q72");
    installed &= class_addMethod(texture,nativeInit,(IMP)initNative,method_getTypeEncoding(method));
    installed &= class_addMethod(texture,
        sel_registerName("initImplWithTexture:pixelFormat:textureType:levels:slices:swizzle:"),
        (IMP)implNative,"B76@0:8@16Q24Q32{_NSRange=QQ}40{_NSRange=QQ}56{?=CCCC}72");
    installed &= class_addMethod(texture,
        sel_registerName("newTextureViewWithPixelFormat:textureType:levels:slices:swizzle:"),
        (IMP)viewNative,"@68@0:8Q16Q24{_NSRange=QQ}32{_NSRange=QQ}48{?=CCCC}64");
    class_addMethod(base,sel_registerName("a7Key00"),(IMP)getLegacySwizzle,"Q16@0:8");
    class_addMethod(descriptor,sel_registerName("a7Key00"),(IMP)getLegacySwizzle,"Q16@0:8");
    class_addMethod(descriptor,sel_registerName("setA7Key00:"),(IMP)setLegacySwizzle,"v24@0:8Q16");
    if (!installed) fprintf(stderr,"AGXMetalA7Compat: texture method registration failed\n");
}

void AGXInstallTextureBridge(void)
{
    installCompatibility();
    installDescriptorCompatibility();
}

#define AGX_METAL_VERSION(major, minor, install, frontend, binary) extern void install(void);
#include "AGXMetalVersions.def"
#undef AGX_METAL_VERSION

// Each standalone image calls this from its own mod_init_func. The near table
// has already been processed by ObjC; canonicalize retained original cells as
// well, so computed/indirect selector loads retain their original meaning.
void agx_a7_plugin_initialize(const struct mach_header_64 *header)
{
    const uint8_t *command = (const uint8_t *)(header+1);
    intptr_t slide = 0;
    for (uint32_t i=0; i<header->ncmds; ++i) {
        const struct load_command *load = (const struct load_command *)command;
        if (load->cmd==LC_SEGMENT_64) {
            const struct segment_command_64 *segment = (const struct segment_command_64 *)command;
            if (segment->fileoff==0 && segment->filesize) {
                slide = (intptr_t)header-(intptr_t)segment->vmaddr;
                break;
            }
        }
        command += load->cmdsize;
    }
    bool metal = false;
    command = (const uint8_t *)(header+1);
    for (uint32_t i=0; i<header->ncmds; ++i) {
        const struct load_command *load = (const struct load_command *)command;
        if (load->cmd==LC_SEGMENT_64) {
            const struct segment_command_64 *segment = (const struct segment_command_64 *)command;
            const struct section_64 *sections = (const struct section_64 *)(segment+1);
            for (uint32_t j=0; j<segment->nsects; ++j) {
                if (!strncmp(sections[j].sectname,"__a7_selrefs",16)) {
                    SEL *cells = (SEL *)(sections[j].addr+slide);
                    for (uint64_t k=0; k<sections[j].size/sizeof(SEL); ++k)
                        cells[k] = sel_registerName(sel_getName(cells[k]));
                }
                if (!strncmp(sections[j].sectname,"__objc_classlist",16)) {
                    Class *classes = (Class *)(sections[j].addr + slide);
                    Class device = objc_getClass("AGXA7Device");
                    for (uint64_t k=0; k<sections[j].size/sizeof(Class); ++k)
                        if (classes[k] == device) metal = true;
                }
            }
        }
        command += load->cmdsize;
    }
    if (metal) {
#define AGX_METAL_VERSION(major, minor, install, frontend, binary) install();
#include "AGXMetalVersions.def"
#undef AGX_METAL_VERSION
        installPipelineCompatibility();
        agx_a7_install_coreimage_compatibility();
        AGXInstallStridedClampWorkaround();
    }
}
