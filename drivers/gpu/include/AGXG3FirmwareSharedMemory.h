#ifndef A7_GPU_AGXG3_FIRMWARE_SHARED_MEMORY_H
#define A7_GPU_AGXG3_FIRMWARE_SHARED_MEMORY_H

#include "AGXG3FirmwareEvents.h"
#include "AGXG3DeviceControl.h"
#include "AGXG3FirmwareImage.h"
#include "AGXG3Power.h"
#include "AGXG3Platform.h"
#include <IOKit/IOBufferMemoryDescriptor.h>

class AGXG3AddressSpace;

struct AGXG3FirmwareSharedRegion {
    uint32_t size;
    uint32_t offset;
    uint32_t group;
};

struct AGXG3FirmwareSharedLayout {
    AGXG3FirmwareSharedRegion regions[30];
    uint32_t group_bytes[2];
};

struct AGXG3FirmwareSharedOptions {
    IOOptionBits cache_mode[2];
    uint32_t page_flags[2];
    uint8_t page_shift;
};

/* A7 firmware data layout with native iOS 13 memory ownership. The two GPU
 * bases are reserved by the caller. The caller keeps the address space alive
 * and stops firmware/interrupt users before free(), following successful init().
 * Platform/controller values still have to be filled before boot; zeroed
 * storage alone is not init data.
 */
class AGXG3FirmwareSharedMemory {
public:
    enum Region : unsigned {
        BootParameters, Opaque1, Opaque2, Opaque3, Opaque4, Opaque5, Opaque6,
        MetaParameters, Opaque8, ContextState,
        SharedParameters, ControlIndices, LogIndices, Auxiliary0Indices, Auxiliary1Indices,
        ControlRecords, LogRecords, LogText, Auxiliary0Records, Auxiliary1Records,
        Channel0Indices, Channel1Indices, Channel2Indices, Channel3Indices,
        Channel0Records, Channel1Records, Channel2Records, Channel3Records,
        ContextTags, CatalogAddresses,
        TAParameters = Opaque1, RenderParameters = Opaque2, CLParameters = Opaque3
    };

    bool init(AGXG3AddressSpace *addressSpace, const uint64_t gpuBases[2],
              const AGXG3FirmwareSharedOptions *options);
    static void planLayout(AGXG3FirmwareSharedLayout *layout);
    void free();
    const AGXG3FirmwareSharedLayout *layout() const;
    void *cpuAddress(unsigned region) const;
    uint64_t gpuAddress(unsigned region) const;
    void parameterGpuAddresses(uint64_t addresses[2]) const;
    void eventRing(AGXG3FirmwareEventRing *ring) const;
    void deviceControlRing(AGXG3DeviceControlRing *ring) const;
    void workChannelRing(unsigned lane, AGXG3DeviceControlRing *ring) const;
    uint32_t *contextTags() const;
    uint64_t *catalogAddresses() const;
    void setContextCatalog(uint32_t context, uint64_t physicalAddress, uint32_t token);
    void bindDeviceCatalog();
    /* Address tables and consumer indices, independent of platform tuning. */
    void initializeAddressTables(uint8_t force_address_bit31);
    /* Cold controller model/filter prefix; runtime pstates/targets follow. */
    void initializePowerFilters(const AGXG3PowerConfig *config, const AGXG3PowerModel *model,
                                uint64_t timestamp);
    /* Returns the power histogram bucket for the accelerator's reporter. */
    unsigned initializePerformance(const AGXG3PowerConfig *config,
                                   const AGXG3PerformanceConfig *platform);
    /* Normal controller initialization. Platform/performance flags come from
     * the same accelerator state; runtime tables and mapped addresses are
     * supplied by the owning accelerator before this call.
     */
    unsigned initializeController(AGXG3PlatformConfig *platform, const AGXG3PowerConfig *power,
                                  const AGXG3PowerModel *model,
                                  const AGXG3PerformanceConfig *performance, uint64_t timestamp);
    /* Fields written by the G3 image loader and META initialization tail. */
    void bindFirmware(const AGXG3FirmwareImage *image, const AGXG3FirmwareBootInfo *boot);

private:
    AGXG3FirmwareSharedLayout shared_layout;
    AGXG3AddressSpace *address_space;
    IOBufferMemoryDescriptor *memory[2];
    uint64_t gpu_bases[2];
    IOByteCount mapped_bytes[2];
    uint8_t page_shift;
    uint8_t initialized_groups;
};

#endif
