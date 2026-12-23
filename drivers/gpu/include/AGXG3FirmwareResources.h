#ifndef A7_GPU_AGXG3_FIRMWARE_RESOURCES_H
#define A7_GPU_AGXG3_FIRMWARE_RESOURCES_H

#include "AGXG3AddressSpace.h"
#include "AGXG3SharedPageTables.h"
#include "AGXG3FirmwareMemory.h"
#include "AGXG3FirmwareSharedMemory.h"
#include "AGXG3RegisterMemory.h"
#include "AGXG3HardwareMemory.h"

struct AGXG3FirmwareResourceOptions {
    IOOptionBits table_cache_mode;
    IOOptionBits firmware_cache_mode;
    IOOptionBits shared_cache_mode[2];
    IOOptionBits hardware_cache_mode;
    uint8_t gpu_page_shift;
};

/* Device-side memory ownership for normal G3 firmware startup. init() builds
 * mappings and stages the image; it does not start the GPU. The accelerator
 * supplies runtime platform/controller inputs, powers hardware and connects
 * the gate/interrupt path. Stop firmware/interrupt users and detach task
 * address spaces before free(); invalidate before GPU address reuse.
 */
class AGXG3FirmwareResources {
public:
    /* G3_B0's constructor explicitly initializes its common cache mode to 0.
     * Its page-size hook returns false, retaining the original 4 KB GPU
     * geometry even on a 16 KB CPU kernel. This is the normal startup policy;
     * explicit options remain available for the separate geometry paths.
     */
    static const AGXG3FirmwareResourceOptions *normalOptions();
    bool init(const void *payload, const AGXG3RegisterRegion registers[12],
              const AGXG3FirmwareResourceOptions *options = normalOptions());
    /* Before family start: establish the device task's VA allocator/root and
     * shared tables, without reading a firmware image or creating its mappings.
     * After family start/globalTask, stageFirmware fills the same address space.
     * Both phases use the same resolved memory options.
     * No task address ranges may be allocated before successful staging.
     */
    bool initDeviceMemory(const AGXG3FirmwareResourceOptions *options = normalOptions());
    bool stageFirmware(const void *payload, const AGXG3RegisterRegion registers[12],
                       const AGXG3FirmwareResourceOptions *options = normalOptions());
    void free();
    unsigned configureController(AGXG3PlatformConfig *platform, const AGXG3PowerConfig *power,
                                  const AGXG3PowerModel *model,
                                  const AGXG3PerformanceConfig *performance, uint64_t timestamp);
    AGXG3AddressSpace *addressSpace();
    AGXG3VirtualAddressAllocator *virtualAddresses();
    AGXG3SharedPageTables *sharedTables();
    AGXG3FirmwareMemory *firmware();
    AGXG3FirmwareSharedMemory *shared();
    AGXG3RegisterMemory *registerMemory();
    AGXG3HardwareMemory *hardwareMemory();

private:
    void freeFirmware();
    void bindFirmware();
    AGXG3VirtualAddressAllocator virtual_allocator;
    AGXG3SharedPageTables shared_tables;
    AGXG3AddressSpace address_space;
    AGXG3FirmwareMemory firmware_memory;
    AGXG3FirmwareSharedMemory shared_memory;
    AGXG3RegisterMemory register_memory;
    AGXG3HardwareMemory hardware_memory;
    AGXG3VirtualRange image_range;
    AGXG3VirtualRange shared_ranges[2];
    bool allocator_ready;
    bool address_space_ready;
    bool shared_ready;
    bool firmware_ready;
    bool registers_ready;
    bool hardware_ready;
};

#endif
