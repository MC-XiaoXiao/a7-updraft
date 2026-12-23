/* Keep PrideWeave's native GPU compute passes and shaders on A7. Its compute
 * kernels write the indirect draw counts. Complete those passes before reading
 * the shared argument buffers and issuing equivalent native direct draws.
 */
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <objc/runtime.h>

static void (*nativeOffscreen)(id, SEL, id);
static void (*nativeRender)(id, SEL, id);

@interface A7WeaveEncoder : NSObject
@property(nonatomic, strong) id<MTLRenderCommandEncoder> encoder;
@end

@implementation A7WeaveEncoder
- (id)forwardingTargetForSelector:(SEL)selector { return _encoder; }
- (void)drawPrimitives:(MTLPrimitiveType)type indirectBuffer:(id<MTLBuffer>)buffer
 indirectBufferOffset:(NSUInteger)offset {
    const MTLDrawPrimitivesIndirectArguments *args = (const void *)((const char *)buffer.contents + offset);
    NSLog(@"A7Weave direct vertices=%u instances=%u start=%u base=%u", args->vertexCount,
          args->instanceCount, args->vertexStart, args->baseInstance);
    [_encoder drawPrimitives:type vertexStart:args->vertexStart vertexCount:args->vertexCount
               instanceCount:args->instanceCount];
}
- (void)drawIndexedPrimitives:(MTLPrimitiveType)type indexType:(MTLIndexType)indexType
 indexBuffer:(id<MTLBuffer>)indices indexBufferOffset:(NSUInteger)indexOffset
 indirectBuffer:(id<MTLBuffer>)buffer indirectBufferOffset:(NSUInteger)offset {
    const MTLDrawIndexedPrimitivesIndirectArguments *args = (const void *)((const char *)buffer.contents + offset);
    NSLog(@"A7Weave direct indices=%u instances=%u start=%u baseVertex=%d baseInstance=%u",
          args->indexCount, args->instanceCount, args->indexStart, args->baseVertex, args->baseInstance);
    [_encoder drawIndexedPrimitives:type indexCount:args->indexCount indexType:indexType
                        indexBuffer:indices indexBufferOffset:indexOffset + args->indexStart * (2u << indexType)
                      instanceCount:args->instanceCount];
}
@end

static void offscreen(id self, SEL command, id<MTLCommandBuffer> outer) {
    id<MTLCommandBuffer> compute = [outer.commandQueue commandBuffer];
    nativeOffscreen(self, command, compute);
    [compute commit];
    [compute waitUntilCompleted];
    NSLog(@"A7Weave native compute status=%lu error=%@", (unsigned long)compute.status, compute.error);
}

static void render(id self, SEL command, id<MTLRenderCommandEncoder> encoder) {
    A7WeaveEncoder *proxy = [A7WeaveEncoder new];
    proxy.encoder = encoder;
    nativeRender(self, command, proxy);
}

__attribute__((constructor)) static void install(void) {
    Class quad = objc_getClass("NTKPrideWeaveBarberQuad");
    Method method = class_getInstanceMethod(quad, @selector(performOffscreenPassesWithCommandBuffer:));
    nativeOffscreen = (void *)method_setImplementation(method, (IMP)offscreen);
    method = class_getInstanceMethod(quad, @selector(renderForDisplayWithEncoder:));
    nativeRender = (void *)method_setImplementation(method, (IMP)render);
    NSLog(@"A7Weave native indirect draw translation installed");
}
