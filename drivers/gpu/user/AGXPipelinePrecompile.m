/* Build native Metal pipeline/function caches with the installed GPU compiler.
 * Private layout and serialization ABI: Metal 17H35 / 18H17 / 19H422. GPU code is not rewritten.
 */
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <objc/runtime.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <pthread/qos.h>
#include <signal.h>
#include <pwd.h>
#include <grp.h>
#include <unistd.h>

static volatile sig_atomic_t stopRequested;
static void requestStop(int signal) { (void)signal;stopRequested=1; }

#if __ENVIRONMENT_IPHONE_OS_VERSION_MIN_REQUIRED__ >= 140000
typedef struct { uint64_t architecture; uint32_t version; const char *name; } TargetArchitecture;
#else
typedef struct { uint32_t architecture, version; const char *name; } TargetArchitecture;
#endif
typedef struct { const char *name; uint64_t capabilities, fields[5]; } PixelFormatInfo;
extern PixelFormatInfo MTLPixelFormatGetInfoForDevice(id device, MTLPixelFormat format);
#if __ENVIRONMENT_IPHONE_OS_VERSION_MIN_REQUIRED__ >= 140000
extern NSUInteger MTLPixelFormatComputeTotalSizeUsed(const PixelFormatInfo *info,
    const MTLPixelFormat *formats, NSUInteger count, BOOL multisample);
#endif
typedef struct {
    void *descriptions, *descriptionOwner;
    __strong id pipelines, functions;
} PipelineLibraryData;
@interface NSObject (NativePipelineCache)
- (const TargetArchitecture *)targetDeviceInfo;
- (id)compiler;
- (id)newPipelineLibraryWithFilePath:(NSString *)path error:(NSError **)error;
- (id)initWithFilePath:(NSString *)path readOnly:(BOOL)readOnly deviceInfo:(const TargetArchitecture *)target;
- (void)setDisableRunTimeCompilation:(BOOL)disabled;
- (BOOL)disableRunTimeCompilation;
- (void)write;
- (void *)cache;
- (NSUInteger)maxFramebufferStorageBits;
- (BOOL)isLargeMRTSupported;
- (void)setPipelineLibrary:(id)library;
- (MTLRenderPipelineDescriptor *)newRenderPipelineDescriptorWithName:(NSString *)name error:(NSError **)error;
- (id)newRenderPipelineStateWithName:(NSString *)name options:(NSUInteger)options reflection:(id *)reflection error:(NSError **)error;
- (id)newComputePipelineStateWithName:(NSString *)name options:(NSUInteger)options reflection:(id *)reflection error:(NSError **)error;
@end

static void fail(NSString *message) { fprintf(stderr,"%s\n",message.UTF8String);exit(1); }
typedef struct { const void *bytes; uint64_t size; } CompactView;
typedef struct {
    const void *vtable, *descriptions;
    __unsafe_unretained id functions;
} SpecialDeserializer;
typedef id (*DeserializeCompact)(SpecialDeserializer *,const CompactView *) __attribute__((ns_returns_retained));
typedef struct { const void *vtable; DeserializeCompact deserialize; } CompactBinding;

static const uint32_t *arm64Branch(const uint32_t *instruction) {
    int64_t displacement=(int32_t)(*instruction<<6);
    return (const uint32_t *)((uintptr_t)instruction+(displacement>>4));
}
static uintptr_t arm64Page(const uint32_t *instruction) {
    int64_t pages=((*instruction>>5&0x7ffff)<<2)|(*instruction>>29&3);
    if(pages&0x100000)pages-=0x200000;
    return ((uintptr_t)instruction&~UINT64_C(4095))+pages*4096;
}
static CompactBinding compactBinding(const uint32_t *wrapper) {
    // Follow the native ObjC named-descriptor wrapper's C++ tail call.
    while(*wrapper!=0xd65f03c0 && (*wrapper&0xfc000000)!=0x14000000)wrapper++;
    if(*wrapper==0xd65f03c0)return (CompactBinding){0};
    const uint32_t *method=arm64Branch(wrapper);
    // MTLPipelineDescriptions constructs SpecialPipelineDescriptorDeserializer
    // on its stack, then calls the original compact binary deserializer.
    const uint32_t pattern[]={0x3cc282e0,0x3d8007e0,0x90000008,0x91000108,
        0xa9025be8,0xf9001bf5,0x910083e0,0x910043e1,0x94000000};
    for(const uint32_t *p=method;*p!=0xd65f03c0;p++) {
        BOOL match=YES;
        for(unsigned i=0;i<9;i++) {
            uint32_t mask=i==2?0x9f00001f:i==3?0xffc003ff:i==8?0xfc000000:UINT32_MAX;
            match &= (p[i]&mask)==pattern[i];
        }
        if(match)return (CompactBinding){
            (const void *)(arm64Page(p+2)+(p[3]>>10&4095)),
            (DeserializeCompact)arm64Branch(p+8)};
    }
    return (CompactBinding){0};
}
typedef struct { uint64_t words[4]; } CompilerCacheKey;
typedef void (*CacheAdd)(void *,CompilerCacheKey,const void *,size_t);
static uint64_t cacheWord(NSData *data,NSUInteger offset) {
    if(offset>data.length || data.length-offset<8)fail(@"Truncated compiler cache");
    uint64_t value;memcpy(&value,(const char *)data.bytes+offset,8);return value;
}
static void seedCache(id destination,NSData *source,const TargetArchitecture *target) {
    if(!source.length)return;
    if(cacheWord(source,0)!=UINT64_C(0x14d50504c) ||
       cacheWord(source,8)!=(UINT64_C(1)|((uint64_t)target->version<<32)) ||
       cacheWord(source,16)!=source.length)fail(@"Incompatible compiler cache header");
    uint64_t table=cacheWord(source,24),blob=cacheWord(source,32);
    if(table>source.length || blob>source.length)fail(@"Invalid compiler cache regions");
    uint64_t count=cacheWord(source,(NSUInteger)table);
    if(source.length-table<8 || count>(source.length-table-8)/48)fail(@"Invalid compiler cache entry count");
    void *cache=destination?[destination cache]:NULL;
    CacheAdd add=cache?(CacheAdd)(*(void ***)cache)[5]:NULL;
    for(uint64_t index=0;index<count;index++) {
        NSUInteger record=(NSUInteger)(table+8+index*48);
        CompilerCacheKey key;memcpy(&key,(const char *)source.bytes+record,32);
        uint64_t offset=cacheWord(source,record+32),length=cacheWord(source,record+40);
        if(offset>source.length-blob || length>source.length-blob-offset)fail(@"Invalid compiler cache entry range");
        if(add)add(cache,key,(const char *)source.bytes+blob+offset,(size_t)length);
    }
    if(destination)printf("SEEDED_CACHE entries=%llu\n",(unsigned long long)count);
}
static uint32_t word(NSData *data,NSUInteger offset) {
    if(offset>data.length || data.length-offset<4)fail(@"Truncated pipeline description");
    uint32_t value;memcpy(&value,(const char *)data.bytes+offset,4);return value;
}
static NSUInteger objectAt(NSData *data,NSUInteger parent,NSUInteger index) {
    if(index>=word(data,parent))fail(@"Missing pipeline description object");
    uint32_t relative=word(data,parent+4+index*4);
    if(!relative || relative>data.length-parent)fail(@"Invalid pipeline description offset");
    return parent+relative;
}
static NSArray *names(NSData *data,NSUInteger listIndex) {
    NSUInteger list=objectAt(data,0,listIndex);uint32_t count=word(data,list);
    NSMutableArray *result=[NSMutableArray arrayWithCapacity:count];
    for(NSUInteger i=0;i<count;i++) {
        NSUInteger name=objectAt(data,objectAt(data,list,i),1);
        const char *start=(const char *)data.bytes+name;
        const char *end=memchr(start,0,data.length-name);
        if(!end)fail(@"Unterminated pipeline name");
        NSString *value=[[NSString alloc] initWithBytes:start length:(NSUInteger)(end-start) encoding:NSUTF8StringEncoding];
        if(!value)fail(@"Invalid UTF-8 pipeline name");
        [result addObject:value];
    }
    return result;
}
static id newCompactDescriptor(NSData *description,NSUInteger listIndex,NSUInteger index,
    PipelineLibraryData *data,CompactBinding binding) __attribute__((ns_returns_retained));
static id newCompactDescriptor(NSData *description,NSUInteger listIndex,NSUInteger index,
    PipelineLibraryData *data,CompactBinding binding) {
    NSUInteger list=objectAt(description,0,listIndex),object=objectAt(description,list,index);
    // Native getObject preserves the entire remaining parent slice.
    CompactView view={(const char *)description.bytes+object,description.length-object};
    SpecialDeserializer context={binding.vtable,data->descriptions,data->functions};
    return binding.deserialize(&context,&view);
}

int main(int argc,const char **argv) {
 @autoreleasepool {
    setbuf(stdout,NULL);
    if(argc<4 || (strcmp(argv[1],"build")&&strcmp(argv[1],"verify"))) {
        fprintf(stderr,"usage: %s build|verify PIPELINELIB CACHE_DIRECTORY [--names FILE] [--limit COUNT] [--user USER]\n",argv[0]);return 2;
    }
    BOOL verify=!strcmp(argv[1],"verify");
    pthread_set_qos_class_self_np(QOS_CLASS_USER_INITIATED,0);
    signal(SIGTERM,requestStop);signal(SIGINT,requestStop);
    NSUInteger limit=NSUIntegerMax;NSSet *selectedNames=nil;const char *username=NULL;
    for(int argument=4;argument<argc;argument++) {
        if(!strcmp(argv[argument],"--names") && argument+1<argc) {
            NSString *text=[NSString stringWithContentsOfFile:[NSString stringWithUTF8String:argv[++argument]] encoding:NSUTF8StringEncoding error:NULL];
            if(!text)fail(@"Cannot read pipeline name list");
            selectedNames=[NSSet setWithArray:[text componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]];
        } else if(!strcmp(argv[argument],"--limit") && argument+1<argc) {
            char *end=NULL;unsigned long value=strtoul(argv[++argument],&end,10);
            if(!*argv[argument] || *end || !value){fprintf(stderr,"Invalid pipeline limit\n");return 2;}
            limit=value;
        } else if(!strcmp(argv[argument],"--user") && argument+1<argc)username=argv[++argument];
        else {fprintf(stderr,"Unknown option: %s\n",argv[argument]);return 2;}
    }
    if(username) {
        struct passwd *user=getpwnam(username);
        if(!user)fail(@"Unknown cache owner");
        uid_t uid=user->pw_uid;gid_t gid=user->pw_gid;
        NSString *home=[NSString stringWithUTF8String:user->pw_dir];
        if(initgroups(username,gid) || setgid(gid) || setuid(uid) || setenv("HOME",home.UTF8String,1))
            fail(@"Cannot select cache owner");
    }
    NSString *input=[NSString stringWithUTF8String:argv[2]],*output=[NSString stringWithUTF8String:argv[3]];
    NSFileManager *files=NSFileManager.defaultManager;NSError *error=nil;
    id<MTLDevice> device=MTLCreateSystemDefaultDevice();
    if(!device)fail(@"No Metal device");
    const TargetArchitecture *target=[(id)device targetDeviceInfo];
    if(!target || !target->name)fail(@"Missing target architecture");
    printf("TARGET=%s ARCH=%llx VERSION=%u DEVICE=%s MODE=%s\n",target->name,(unsigned long long)target->architecture,target->version,object_getClassName(device),argv[1]);
    if(![files createDirectoryAtPath:output withIntermediateDirectories:YES attributes:nil error:&error])fail(error.description);
    NSData *description=[NSData dataWithContentsOfFile:[input stringByAppendingPathComponent:@"pipelines.desc"]];
    if(!description)fail(@"Missing pipelines.desc");
    NSArray *render=[names(description,3) sortedArrayUsingComparator:^NSComparisonResult(NSString *a,NSString *b) {
        BOOL first=[a hasPrefix:@"PBGRAX"],second=[b hasPrefix:@"PBGRAX"];
        if(first!=second)return first?NSOrderedAscending:NSOrderedDescending;
        return [a compare:b];
    }],*compute=names(description,2);
    NSUInteger compactRenderCount=0,compactComputeCount=0;
    if(word(description,0)>7) {
        if(!render.count)compactRenderCount=word(description,objectAt(description,0,7));
        if(!compute.count)compactComputeCount=word(description,objectAt(description,0,6));
    }
    printf("DESCRIPTORS render=%lu compute=%lu compact_render=%lu compact_compute=%lu\n",
        (unsigned long)(render.count+compactRenderCount),(unsigned long)(compute.count+compactComputeCount),
        (unsigned long)compactRenderCount,(unsigned long)compactComputeCount);
    if(selectedNames) {
        if(compactRenderCount || compactComputeCount)fail(@"Anonymous descriptors cannot be selected by pipeline name");
        NSPredicate *selected=[NSPredicate predicateWithBlock:^BOOL(NSString *name,NSDictionary *bindings){
            (void)bindings;return [selectedNames containsObject:name];
        }];
        render=[render filteredArrayUsingPredicate:selected];compute=[compute filteredArrayUsingPredicate:selected];
        if(!render.count && !compute.count)fail(@"No requested pipeline names are present in the library");
        printf("SELECTED render=%lu compute=%lu\n",(unsigned long)render.count,(unsigned long)compute.count);
    }
    id library=[(id)device newPipelineLibraryWithFilePath:input error:&error];
    if(!library)fail(error.description);
    Ivar dataIvar=class_getInstanceVariable(object_getClass(library),"_pipelineLibraryData");
    if(!dataIvar)fail(@"Unsupported pipeline library layout");
    PipelineLibraryData *data=*(PipelineLibraryData **)((char *)(__bridge void *)library+ivar_getOffset(dataIvar));
    CompactBinding compactRender={0},compactCompute={0};
    if(compactRenderCount || compactComputeCount) {
        Class nativeLibrary=objc_getClass("_MTLPipelineLibrary");
        if(compactRenderCount)compactRender=compactBinding((const uint32_t *)method_getImplementation(
            class_getInstanceMethod(nativeLibrary,@selector(newRenderPipelineDescriptorWithName:error:))));
        if(compactComputeCount)compactCompute=compactBinding((const uint32_t *)method_getImplementation(
            class_getInstanceMethod(nativeLibrary,sel_registerName("newComputePipelineDescriptorWithName:error:"))));
        if((compactRenderCount && !compactRender.deserialize) || (compactComputeCount && !compactCompute.deserialize))
            fail(@"Unsupported native compact deserializer structure");
    }
    NSUInteger renderCount=render.count+compactRenderCount,computeCount=compute.count+compactComputeCount;
    if(!renderCount && !computeCount)fail(@"No pipeline descriptors are present in the library");
    NSString *pipelinePath=[output stringByAppendingPathComponent:[NSString stringWithFormat:@"pipelines.%s",target->name]];
    NSString *functionPath=[output stringByAppendingPathComponent:@"functions"];
    if(!verify && ![files fileExistsAtPath:functionPath] && ![files copyItemAtPath:[input stringByAppendingPathComponent:@"functions"] toPath:functionPath error:&error])fail(error.description);
    TargetArchitecture generic={0,0,""};
    // Native writable cache initialization truncates its path. Capture prior
    // data first, then reinsert exact keys through native addElement.
    NSData *priorPipelines=verify?nil:[NSData dataWithContentsOfFile:pipelinePath];
    NSData *priorFunctions=verify?nil:[NSData dataWithContentsOfFile:functionPath];
    if(!verify){seedCache(nil,priorPipelines,target);seedCache(nil,priorFunctions,&generic);}
    Class cacheClass=NSClassFromString(@"_MTLPipelineCache");
    id pipeline=[[cacheClass alloc] initWithFilePath:pipelinePath readOnly:verify deviceInfo:target];
    id functions=[[cacheClass alloc] initWithFilePath:functionPath readOnly:verify deviceInfo:&generic];
    if(!pipeline || !functions)fail(@"Cannot open native compiler caches");
    if(!verify){seedCache(pipeline,priorPipelines,target);seedCache(functions,priorFunctions,&generic);}
    data->pipelines=pipeline;data->functions=functions;
    [pipeline setDisableRunTimeCompilation:verify];[functions setDisableRunTimeCompilation:verify];
    Ivar policy=class_getInstanceVariable(object_getClass(library),"_disableRunTimeCompilation");
    if(!policy)fail(@"Unsupported pipeline library policy");
    *(BOOL *)((char *)(__bridge void *)library+ivar_getOffset(policy))=verify;
    // An isolated verifier must not succeed through the process/global shader
    // cache. Preserve its ownership and restore the pointer before teardown.
    id compiler=[(id)device compiler];
    Ivar shaderCache=class_getInstanceVariable(object_getClass(compiler),"_shaderCache");
    if(!shaderCache)fail(@"Unsupported compiler cache layout");
    void **globalCache=(void **)((char *)(__bridge void *)compiler+ivar_getOffset(shaderCache));
    void *savedCache=*globalCache;
    // Build and verify against the distributable caches alone. System caches
    // may contain entries produced by a different compiler closure.
    *globalCache=NULL;
    printf("NATIVE_FLAGS library=%d pipelines=%d functions=%d global_cache_null=%d\n",
        [library disableRunTimeCompilation], [pipeline disableRunTimeCompilation],
        [functions disableRunTimeCompilation], *globalCache==NULL);
    NSUInteger passed=0,failed=0,unsupported=0,total=MIN(limit,renderCount+computeCount);
    CFAbsoluteTime started=CFAbsoluteTimeGetCurrent();
    for(NSUInteger i=0;i<total;i++) {
      @autoreleasepool {
        BOOL isRender=i<renderCount;
        NSUInteger index=isRender?i:i-renderCount;
        BOOL compact=isRender?compactRenderCount!=0:compactComputeCount!=0;
        NSString *name=compact?[NSString stringWithFormat:@"%s[%lu]",isRender?"render":"compute",(unsigned long)index]:
            isRender?render[index]:compute[index];
        error=nil;
        id descriptor=compact?newCompactDescriptor(description,isRender?7:6,index,data,isRender?compactRender:compactCompute):nil;
        if(compact)[descriptor setPipelineLibrary:library];
        if(isRender) {
            MTLRenderPipelineDescriptor *renderDescriptor=compact?descriptor:[library newRenderPipelineDescriptorWithName:name error:&error];
            if(!renderDescriptor)fail(error.description);
            if(renderDescriptor.vertexFunction.patchType!=MTLPatchTypeNone && ![device supportsFamily:MTLGPUFamilyApple3]) {
                unsupported++;printf("UNSUPPORTED %s tessellation\n",name.UTF8String);continue;
            }
            BOOL supported=[device supportsTextureSampleCount:renderDescriptor.rasterSampleCount];
#if __ENVIRONMENT_IPHONE_OS_VERSION_MIN_REQUIRED__ >= 140000
            PixelFormatInfo renderInfo[8];MTLPixelFormat renderFormats[8];NSUInteger renderCount=0;
#endif
            for(NSUInteger color=0;color<8;color++) {
                MTLRenderPipelineColorAttachmentDescriptor *attachment=renderDescriptor.colorAttachments[color];
                if(attachment.pixelFormat==MTLPixelFormatInvalid)continue;
                PixelFormatInfo info=MTLPixelFormatGetInfoForDevice(device,attachment.pixelFormat);
#if __ENVIRONMENT_IPHONE_OS_VERSION_MIN_REQUIRED__ >= 140000
                renderInfo[renderCount]=info;renderFormats[renderCount++]=attachment.pixelFormat;
#endif
                supported &= (info.capabilities&0x11)==0x11;
                if(attachment.blendingEnabled)supported &= (info.capabilities&8)!=0;
            }
            if(!supported){unsupported++;printf("UNSUPPORTED %s\n",name.UTF8String);continue;}
#if __ENVIRONMENT_IPHONE_OS_VERSION_MIN_REQUIRED__ >= 140000
            NSUInteger storage=MTLPixelFormatComputeTotalSizeUsed(renderInfo,renderFormats,renderCount,renderDescriptor.rasterSampleCount>1);
            if(![(id)device isLargeMRTSupported] && storage*8>[(id)device maxFramebufferStorageBits]) {
                unsupported++;printf("UNSUPPORTED %s framebuffer_storage=%lu\n",name.UTF8String,(unsigned long)storage);continue;
            }
#endif
        }
        CFAbsoluteTime time=CFAbsoluteTimeGetCurrent();
        id state=compact?(!descriptor?nil:isRender?(id)[device newRenderPipelineStateWithDescriptor:descriptor options:0 reflection:NULL error:&error]:
            (id)[device newComputePipelineStateWithDescriptor:descriptor options:0 reflection:NULL error:&error]):
            isRender?[library newRenderPipelineStateWithName:name options:0 reflection:NULL error:&error]:
            [library newComputePipelineStateWithName:name options:0 reflection:NULL error:&error];
        if(state)passed++;else failed++;
        printf("PIPELINE %lu/%lu %s %s %.3fs %s\n",(unsigned long)(i+1),(unsigned long)total,state?"OK":"FAILED",name.UTF8String,CFAbsoluteTimeGetCurrent()-time,state?"":error.description.UTF8String);
        // Avoid rewriting the entire cache for every pipeline. A requested
        // stop still checkpoints the current pipeline before returning.
        if(!verify && ((i+1)%16==0 || stopRequested)){[pipeline write];[functions write];}
        if(stopRequested)break;
      }
    }
    if(!verify){[pipeline write];[functions write];}
    *globalCache=savedCache;
    printf("RESULT passed=%lu failed=%lu unsupported=%lu seconds=%.3f runtime_compilation_disabled=%d global_cache_disabled=%d stopped=%d\n",(unsigned long)passed,(unsigned long)failed,(unsigned long)unsupported,CFAbsoluteTimeGetCurrent()-started,verify,1,(int)stopRequested);
    return stopRequested?130:failed?1:0;
 }
}
