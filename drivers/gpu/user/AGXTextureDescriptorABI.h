/* Private texture descriptor layouts recovered from 16H88 through 21H16 Metal.
 * Used only at the retained A7 implementation boundary.
 */
#ifndef AGX_TEXTURE_DESCRIPTOR_ABI_H
#define AGX_TEXTURE_DESCRIPTOR_ABI_H
#include <stddef.h>
#include <stdint.h>
#import <Metal/Metal.h>
#include "AGXMetalAvailability.h"

#define AGX_TEXTURE_DESCRIPTOR_PREFIX \
    uint64_t texture_type, pixel_format, width, height, depth; \
    uint64_t mipmap_level_count, sample_count, array_length; \
    uint8_t zero_fill, padding65[7]; \
    uint64_t rotation; \
    uint8_t framebuffer_only, drawable

typedef struct {
    AGX_TEXTURE_DESCRIPTOR_PREFIX;
    uint8_t padding82[6];
    uint64_t swizzle, compression_mode, usage, resource_options;
    uint8_t allow_gpu_optimized_contents, force_resource_index;
    uint16_t padding122;
    uint32_t resource_index;
    uint64_t resolved_usage, cpu_cache_mode, storage_mode;
} AGXTextureDescriptor12;

typedef struct {
    AGX_TEXTURE_DESCRIPTOR_PREFIX;
    uint8_t padding82[2];
    MTLTextureSwizzleChannels swizzle;
    uint8_t write_swizzle_enabled, padding89[7];
    uint64_t compression_mode, usage, resource_options, sparse_surface_default_value;
    uint8_t allow_gpu_optimized_contents, force_resource_index;
    uint16_t padding130;
    uint32_t resource_index;
    uint64_t protection_options, resolved_usage, cpu_cache_mode, storage_mode;
} AGXTextureDescriptor13;

typedef struct {
    AGX_TEXTURE_DESCRIPTOR_PREFIX;
    uint8_t padding82[2];
    MTLTextureSwizzleChannels swizzle;
    uint8_t write_swizzle_enabled, padding89[7];
    uint64_t compression_mode, usage, resource_options, sparse_surface_default_value;
    uint8_t allow_gpu_optimized_contents, force_resource_index;
    uint8_t padding130[6];
    uint64_t resource_index, protection_options, resolved_usage, cpu_cache_mode, storage_mode;
} AGXTextureDescriptor14;

typedef struct {
    AGX_TEXTURE_DESCRIPTOR_PREFIX;
    uint8_t padding82[2];
    MTLTextureSwizzleChannels swizzle;
    uint8_t write_swizzle_enabled, padding89[7];
    uint64_t compression_mode, usage, resource_options, sparse_surface_default_value;
    uint8_t allow_gpu_optimized_contents, force_resource_index;
    uint8_t padding130[6];
    uint64_t resource_index, protection_options;
    uint64_t compression_footprint;
    int64_t compression_type;
    uint64_t resolved_usage, cpu_cache_mode, storage_mode;
} AGXTextureDescriptor15;

#if AGX_TARGET_IOS17
// 21H16 MTLTextureDescriptorInternal._private adds one Q before resolvedUsage.
typedef struct {
    AGX_TEXTURE_DESCRIPTOR_PREFIX;
    uint8_t padding82[2];
    MTLTextureSwizzleChannels swizzle;
    uint8_t write_swizzle_enabled, padding89[7];
    uint64_t compression_mode, usage, resource_options, sparse_surface_default_value;
    uint8_t allow_gpu_optimized_contents, force_resource_index;
    uint8_t padding130[6];
    uint64_t resource_index, protection_options, compression_footprint;
    int64_t compression_type;
    uint64_t color_space_conversion_matrix, resolved_usage, cpu_cache_mode, storage_mode;
} AGXNativeTextureDescriptor;
_Static_assert(sizeof(AGXNativeTextureDescriptor)==200,"21H16 texture descriptor");
_Static_assert(offsetof(AGXNativeTextureDescriptor,color_space_conversion_matrix)==168,"21H16 conversion matrix");
_Static_assert(offsetof(AGXNativeTextureDescriptor,storage_mode)==192,"21H16 storage mode");
#elif AGX_TARGET_HAS_METAL24
typedef AGXTextureDescriptor15 AGXNativeTextureDescriptor;
#elif AGX_TARGET_HAS_METAL23
typedef AGXTextureDescriptor14 AGXNativeTextureDescriptor;
#else
typedef AGXTextureDescriptor13 AGXNativeTextureDescriptor;
#endif

#undef AGX_TEXTURE_DESCRIPTOR_PREFIX
_Static_assert(sizeof(AGXTextureDescriptor12)==152,"16H88 texture descriptor");
_Static_assert(sizeof(AGXTextureDescriptor13)==168,"17H35 texture descriptor");
_Static_assert(sizeof(AGXTextureDescriptor14)==176,"18H17 texture descriptor");
_Static_assert(sizeof(AGXTextureDescriptor15)==192,"19H422/20H392 texture descriptor");
_Static_assert(offsetof(AGXTextureDescriptor12,swizzle)==88,"16H88 swizzle");
_Static_assert(offsetof(AGXTextureDescriptor13,swizzle)==84,"17H35 swizzle");
_Static_assert(offsetof(AGXTextureDescriptor12,storage_mode)==144,"16H88 storage mode");
_Static_assert(offsetof(AGXTextureDescriptor13,storage_mode)==160,"17H35 storage mode");
_Static_assert(offsetof(AGXTextureDescriptor14,resource_index)==136,"18H17 resource index");
_Static_assert(offsetof(AGXTextureDescriptor14,storage_mode)==168,"18H17 storage mode");
_Static_assert(offsetof(AGXTextureDescriptor15,compression_footprint)==152,"19H422 compression footprint");
_Static_assert(offsetof(AGXTextureDescriptor15,compression_type)==160,"19H422 compression type");
_Static_assert(offsetof(AGXTextureDescriptor15,storage_mode)==184,"19H422 storage mode");
#endif
