#include "AGXG3FirmwareResources.h"
#include <mach/vm_param.h>

const AGXG3FirmwareResourceOptions *AGXG3FirmwareResources::normalOptions()
{
    static const AGXG3FirmwareResourceOptions options = {0, 0, {0, 0}, 0, 12};
    return &options;
}

bool AGXG3FirmwareResources::init(const void *payload, const AGXG3RegisterRegion registers[12],
                                  const AGXG3FirmwareResourceOptions *options)
{
    if (!initDeviceMemory(options))
        return false;
    if (!stageFirmware(payload, registers, options)) {
        free();
        return false;
    }
    return true;
}

bool AGXG3FirmwareResources::initDeviceMemory(const AGXG3FirmwareResourceOptions *options)
{
    allocator_ready = address_space_ready = shared_ready = firmware_ready = registers_ready = hardware_ready = false;
    image_range = {};
    shared_ranges[0] = shared_ranges[1] = {};
    uint8_t shift = options->gpu_page_shift;
    if (!virtual_allocator.init(shift))
        return false;
    allocator_ready = true;
    shared_tables.init(options->table_cache_mode, shift);
    if (!address_space.init(options->table_cache_mode, shift)) {
        free();
        return false;
    }
    address_space_ready = true;
    if (!address_space.attachSharedTables(&shared_tables)) {
        free();
        return false;
    }
    return true;
}

bool AGXG3FirmwareResources::stageFirmware(const void *payload,
    const AGXG3RegisterRegion registers[12], const AGXG3FirmwareResourceOptions *options)
{
    uint8_t shift = options->gpu_page_shift;
    IOByteCount pageBytes = UINT64_C(1) << shift;
    AGXG3FirmwareSharedLayout sharedLayout;
    AGXG3FirmwareSharedMemory::planLayout(&sharedLayout);
    AGXG3FirmwareLayout imageLayout;
    agxg3_firmware_plan(payload, &imageLayout, page_shift);
    IOByteCount imageBytes = (imageLayout.total_size + pageBytes - 1) & ~(pageBytes - 1);
    if (!virtual_allocator.allocate(AGXG3VirtualAddressAllocator::FirmwareImage, imageBytes, 0x4000, &image_range)) {
        freeFirmware();
        return false;
    }
    const unsigned contexts[2] = {
        AGXG3VirtualAddressAllocator::BootParameters, AGXG3VirtualAddressAllocator::SharedData
    };
    uint64_t bases[2];
    AGXG3FirmwareSharedOptions sharedOptions = {};
    sharedOptions.page_shift = shift;
    for (unsigned i = 0; i < 2; ++i) {
        IOByteCount bytes = (sharedLayout.group_bytes[i] + pageBytes - 1) & ~(pageBytes - 1);
        if (!virtual_allocator.allocate(contexts[i], bytes, 0x4000, &shared_ranges[i])) {
            freeFirmware();
            return false;
        }
        bases[i] = shared_ranges[i].address;
        sharedOptions.cache_mode[i] = options->shared_cache_mode[i];
        sharedOptions.page_flags[i] = (uint32_t)AGXG3VirtualAddressAllocator::regions()[contexts[i]].page_flags;
    }
    if (!shared_memory.init(&address_space, bases, &sharedOptions)) {
        freeFirmware();
        return false;
    }
    shared_ready = true;
    AGXG3FirmwareMemoryOptions imageOptions = {};
    imageOptions.cache_mode = options->firmware_cache_mode;
    imageOptions.page_flags = (uint32_t)AGXG3VirtualAddressAllocator::regions()[AGXG3VirtualAddressAllocator::FirmwareImage].page_flags;
    imageOptions.page_shift = shift;
    /* Normal G3 META init publishes 7 at META+1212; the loader reads it for
     * region-script bindings. This is distinct from the image's VA context 5.
     */
    imageOptions.mmu_context = 7;
    shared_memory.parameterGpuAddresses(imageOptions.parameter_gpu_addresses);
    if (!firmware_memory.init(&address_space, payload, image_range.address, &imageOptions)) {
        freeFirmware();
        return false;
    }
    firmware_ready = true;
    if (!register_memory.initWithAllocator(&address_space, registers, &virtual_allocator, shift)) {
        freeFirmware();
        return false;
    }
    registers_ready = true;
    if (!register_memory.prepare()) {
        freeFirmware();
        return false;
    }
    if (!hardware_memory.init(&address_space, &virtual_allocator, options->hardware_cache_mode, shift)) {
        freeFirmware();
        return false;
    }
    hardware_ready = true;
    shared_memory.bindDeviceCatalog();
    bindFirmware();
    return true;
}

unsigned AGXG3FirmwareResources::configureController(AGXG3PlatformConfig *platform,
                                                     const AGXG3PowerConfig *power,
                                                     const AGXG3PowerModel *model,
                                                     const AGXG3PerformanceConfig *performance,
                                                     uint64_t timestamp)
{
    hardware_memory.bindPlatform(platform);
    unsigned bucket = shared_memory.initializeController(platform, power, model, performance, timestamp);
    bindFirmware();
    return bucket;
}

void AGXG3FirmwareResources::bindFirmware()
{
    shared_memory.bindFirmware(firmware_memory.imageInfo(), firmware_memory.bootInfo());
    auto *meta = static_cast<uint8_t *>(shared_memory.cpuAddress(AGXG3FirmwareSharedMemory::MetaParameters));
    /* G3 META init publishes the translated register mapping at +8 in each
     * 16-byte descriptor. Physical address and length remain platform fields.
     */
    for (unsigned i = 0; i < 12; ++i) {
        uint64_t gpuAddress = register_memory.gpuAddress(i);
        uint32_t address = gpuAddress ? agxg3_firmware_meta_address(gpuAddress, 0, 0) : 0;
        __builtin_memcpy(meta + 408 + i * 16, &address, sizeof(address));
    }
}

void AGXG3FirmwareResources::freeFirmware()
{
    if (hardware_ready) {
        hardware_memory.free();
        hardware_ready = false;
    }
    if (registers_ready) {
        register_memory.free();
        registers_ready = false;
    }
    if (firmware_ready) {
        firmware_memory.free();
        firmware_ready = false;
    }
    if (shared_ready) {
        shared_memory.free();
        shared_ready = false;
    }
    for (unsigned i = 0; i < 2; ++i) {
        if (shared_ranges[i].reserved_bytes) {
            virtual_allocator.deallocate(&shared_ranges[i]);
            shared_ranges[i] = {};
        }
    }
    if (image_range.reserved_bytes) {
        virtual_allocator.deallocate(&image_range);
        image_range = {};
    }
}

void AGXG3FirmwareResources::free()
{
    freeFirmware();
    if (address_space_ready) {
        address_space.free();
        address_space_ready = false;
    }
    if (allocator_ready) {
        virtual_allocator.free();
        allocator_ready = false;
    }
}

AGXG3AddressSpace *AGXG3FirmwareResources::addressSpace() { return &address_space; }
AGXG3VirtualAddressAllocator *AGXG3FirmwareResources::virtualAddresses() { return &virtual_allocator; }
AGXG3SharedPageTables *AGXG3FirmwareResources::sharedTables() { return &shared_tables; }
AGXG3FirmwareMemory *AGXG3FirmwareResources::firmware() { return &firmware_memory; }
AGXG3FirmwareSharedMemory *AGXG3FirmwareResources::shared() { return &shared_memory; }
AGXG3RegisterMemory *AGXG3FirmwareResources::registerMemory() { return &register_memory; }
AGXG3HardwareMemory *AGXG3FirmwareResources::hardwareMemory() { return &hardware_memory; }
