#include "AGXG3FirmwareSharedMemory.h"
#include "AGXG3AddressSpace.h"
#include <IOKit/IOLib.h>

void AGXG3FirmwareSharedMemory::planLayout(AGXG3FirmwareSharedLayout *layout)
{
    /* 16H88 allocation tables. G3 HAL returns 8 bytes for region 6 and
     * 8 contexts for the three per-context arrays. Host C++ offsets are absent.
     */
    const uint32_t sizes[30] = {
        4376,2448,2272,2240,4184,40,8,1244,132,32,
        5416,48,192,48,48,11264,45056,221184,11264,9216,
        48,48,48,48,5120,5120,5120,5120,32,64
    };
    uint32_t offset = 0;
    for (unsigned i = 0; i < 30; ++i) {
        if (i == 10)
            offset = 0;
        unsigned group = i < 10 ? 0 : 1;
        layout->regions[i] = {sizes[i], offset, group};
        layout->group_bytes[group] = offset + sizes[i];
        offset = (offset + sizes[i] + 63u) & ~63u;
    }
}

bool AGXG3FirmwareSharedMemory::init(AGXG3AddressSpace *addressSpace, const uint64_t gpuBases[2],
                                     const AGXG3FirmwareSharedOptions *options)
{
    planLayout(&shared_layout);
    address_space = addressSpace;
    page_shift = options->page_shift;
    initialized_groups = 0;
    IOByteCount pageBytes = UINT64_C(1) << page_shift;
    for (unsigned group = 0; group < 2; ++group) {
        gpu_bases[group] = gpuBases[group];
        mapped_bytes[group] = 0;
        IOByteCount capacity = (shared_layout.group_bytes[group] + pageBytes - 1) & ~(pageBytes - 1);
        memory[group] = IOBufferMemoryDescriptor::withOptions(
            options->cache_mode[group] | kIODirectionInOut, capacity, pageBytes);
        if (!memory[group]) {
            free();
            return false;
        }
        if (memory[group]->prepare(kIODirectionInOut) != kIOReturnSuccess) {
            memory[group]->release();
            free();
            return false;
        }
        ++initialized_groups;
        bzero(memory[group]->getBytesNoCopy(), capacity);
        while (mapped_bytes[group] < capacity) {
            IOByteCount segmentBytes;
            IOPhysicalAddress physical = memory[group]->getPhysicalSegment(mapped_bytes[group], &segmentBytes);
            for (IOByteCount offset = 0; offset < segmentBytes; offset += pageBytes) {
                if (!address_space->mapPage(gpu_bases[group] + mapped_bytes[group], physical + offset,
                                            options->page_flags[group], false)) {
                    free();
                    return false;
                }
                mapped_bytes[group] += pageBytes;
            }
        }
    }
    return true;
}

const AGXG3FirmwareSharedLayout *AGXG3FirmwareSharedMemory::layout() const
{
    return &shared_layout;
}

void *AGXG3FirmwareSharedMemory::cpuAddress(unsigned region) const
{
    const auto &entry = shared_layout.regions[region];
    return static_cast<uint8_t *>(memory[entry.group]->getBytesNoCopy()) + entry.offset;
}

uint64_t AGXG3FirmwareSharedMemory::gpuAddress(unsigned region) const
{
    const auto &entry = shared_layout.regions[region];
    return gpu_bases[entry.group] + entry.offset;
}

void AGXG3FirmwareSharedMemory::parameterGpuAddresses(uint64_t addresses[2]) const
{
    addresses[0] = gpuAddress(BootParameters);
    addresses[1] = gpuAddress(SharedParameters);
}

void AGXG3FirmwareSharedMemory::initializePowerFilters(const AGXG3PowerConfig *config,
                                                       const AGXG3PowerModel *model,
                                                       uint64_t timestamp)
{
    agxg3_initialize_power_filters(cpuAddress(Opaque4), config, model, timestamp);
}

unsigned AGXG3FirmwareSharedMemory::initializePerformance(const AGXG3PowerConfig *config,
                                                         const AGXG3PerformanceConfig *platform)
{
    return agxg3_initialize_performance(cpuAddress(Opaque4), cpuAddress(MetaParameters),
                                       cpuAddress(SharedParameters), config, platform);
}

unsigned AGXG3FirmwareSharedMemory::initializeController(AGXG3PlatformConfig *platform,
                                                        const AGXG3PowerConfig *power,
                                                        const AGXG3PowerModel *model,
                                                        const AGXG3PerformanceConfig *performance,
                                                        uint64_t timestamp)
{
    initializeAddressTables(0);
    agxg3_initialize_platform(cpuAddress(MetaParameters), cpuAddress(SharedParameters),
                              cpuAddress(Opaque6), platform);
    initializePowerFilters(power, model, timestamp);
    unsigned bucket = initializePerformance(power, performance);
    agxg3_finish_platform(cpuAddress(MetaParameters), platform);
    return bucket;
}

void AGXG3FirmwareSharedMemory::eventRing(AGXG3FirmwareEventRing *ring) const
{
    ring->indices = static_cast<AGXG3FirmwareEventIndices *>(cpuAddress(ControlIndices));
    ring->records = static_cast<AGXG3FirmwareEvent *>(cpuAddress(ControlRecords));
}

void AGXG3FirmwareSharedMemory::deviceControlRing(AGXG3DeviceControlRing *ring) const
{
    ring->indices = static_cast<AGXG3FirmwareEventIndices *>(cpuAddress(Channel3Indices));
    ring->records = static_cast<AGXG3DeviceControlRecord *>(cpuAddress(Channel3Records));
}

void AGXG3FirmwareSharedMemory::workChannelRing(unsigned lane, AGXG3DeviceControlRing *ring) const
{
    ring->indices = static_cast<AGXG3FirmwareEventIndices *>(cpuAddress(Channel0Indices+lane));
    ring->records = static_cast<AGXG3DeviceControlRecord *>(cpuAddress(Channel0Records+lane));
}

uint32_t *AGXG3FirmwareSharedMemory::contextTags() const
{
    return static_cast<uint32_t *>(cpuAddress(ContextTags));
}

uint64_t *AGXG3FirmwareSharedMemory::catalogAddresses() const
{
    return static_cast<uint64_t *>(cpuAddress(CatalogAddresses));
}

void AGXG3FirmwareSharedMemory::setContextCatalog(uint32_t context, uint64_t physicalAddress,
                                                uint32_t token)
{
    catalogAddresses()[context] = physicalAddress;
    contextTags()[context] = token;
}

void AGXG3FirmwareSharedMemory::bindDeviceCatalog()
{
    catalogAddresses()[0] = address_space->catalogPhysicalAddress();
}

static void write32(void *base, unsigned offset, uint32_t value)
{
    __builtin_memcpy(static_cast<uint8_t *>(base) + offset, &value, sizeof(value));
}

void AGXG3FirmwareSharedMemory::initializeAddressTables(uint8_t force_address_bit31)
{
    for (unsigned i = 0; i < 4; ++i) {
        void *indices = cpuAddress(Channel0Indices + i);
        write32(indices, 0, 0);
        write32(indices, 16, 0);
        if (i < 3)
            write32(indices, 32, 0);
    }
    const unsigned index_tables[3] = {ControlIndices, Auxiliary0Indices, Auxiliary1Indices};
    for (unsigned region : index_tables) {
        void *indices = cpuAddress(region);
        write32(indices, 0, 0);
        write32(indices, 16, 0);
    }
    void *logs = cpuAddress(LogIndices);
    for (unsigned i = 0; i < 4; ++i) {
        write32(logs, i*48, 0);
        write32(logs, i*48 + 16, 0);
    }
    bindDeviceCatalog();
    void *boot = cpuAddress(BootParameters);
    for (unsigned i = 0; i < 4; ++i) {
        write32(boot, i*8, agxg3_firmware_meta_address(gpuAddress(Channel0Indices + i), 0, force_address_bit31));
        write32(boot, i*8 + 4, agxg3_firmware_meta_address(gpuAddress(Channel0Records + i), 0, force_address_bit31));
    }
    const unsigned event_tables[8] = {
        ControlIndices, ControlRecords, LogIndices, LogRecords,
        Auxiliary0Indices, Auxiliary0Records, Auxiliary1Indices, Auxiliary1Records
    };
    for (unsigned i = 0; i < 8; ++i)
        write32(boot, 32 + i*4, agxg3_firmware_meta_address(gpuAddress(event_tables[i]), 0, force_address_bit31));
    for (unsigned region = Opaque1; region <= Opaque3; ++region) {
        void *header = cpuAddress(region);
        bzero(header, shared_layout.regions[region].size);
        uint32_t address = agxg3_firmware_meta_address(gpuAddress(region), 0, force_address_bit31);
        write32(header, 4, address);
        write32(header, 12, address + 8);
    }
    bzero(cpuAddress(Opaque5), shared_layout.regions[Opaque5].size);
    bzero(cpuAddress(Opaque8), shared_layout.regions[Opaque8].size);
    bzero(static_cast<uint8_t *>(boot) + 156, 980);
    const unsigned boot_tables[5] = {Opaque1, Opaque2, Opaque3, Opaque4, Opaque5};
    for (unsigned i = 0; i < 5; ++i)
        write32(boot, 136 + i*4, agxg3_firmware_meta_address(gpuAddress(boot_tables[i]), 0, force_address_bit31));
    const unsigned boot_tail[5] = {Opaque8, Opaque6, MetaParameters, ContextState, LogText};
    for (unsigned i = 0; i < 5; ++i)
        write32(boot, 1136 + i*4, agxg3_firmware_meta_address(gpuAddress(boot_tail[i]), 0, force_address_bit31));
    /* G3 HAL slot 326 returns zero; the conditional field at +1212 stays as-is. */
    uint64_t auxiliary = 0;
    __builtin_memcpy(static_cast<uint8_t *>(boot) + 1204, &auxiliary, sizeof(auxiliary));
    void *shared = cpuAddress(SharedParameters);
    write32(shared, 3342, agxg3_firmware_meta_address(gpuAddress(ContextTags), 0, force_address_bit31));
    write32(shared, 3346, agxg3_firmware_meta_address(gpuAddress(CatalogAddresses), 0, force_address_bit31));
}

void AGXG3FirmwareSharedMemory::bindFirmware(const AGXG3FirmwareImage *image,
                                             const AGXG3FirmwareBootInfo *boot)
{
    auto *parameters = static_cast<uint8_t *>(cpuAddress(BootParameters));
    *reinterpret_cast<uint32_t *>(parameters + 1188) = boot->loader_meta_address;
    *reinterpret_cast<uint64_t *>(parameters + 1192) = boot->loader_gpu_address;
    *reinterpret_cast<uint32_t *>(parameters + 1200) = boot->loader_size;
    auto *meta = static_cast<uint8_t *>(cpuAddress(MetaParameters));
    *reinterpret_cast<uint32_t *>(meta + 632) = 1;
    *reinterpret_cast<uint32_t *>(meta + 1184) = image->entry_words[0];
    *reinterpret_cast<uint32_t *>(meta + 1188) = image->entry_words[1];
    *reinterpret_cast<uint64_t *>(meta + 1200) = UINT64_C(0xe1c0000000);
    *reinterpret_cast<uint64_t *>(meta + 1208) = UINT64_C(0x700000000);
    auto *shared = static_cast<uint8_t *>(cpuAddress(SharedParameters));
    *reinterpret_cast<uint32_t *>(shared + 5412) = 0;
}

void AGXG3FirmwareSharedMemory::free()
{
    for (unsigned group = 0; group < initialized_groups; ++group) {
        for (IOByteCount offset = 0; offset < mapped_bytes[group]; offset += UINT64_C(1) << page_shift)
            address_space->unmapPage(gpu_bases[group] + offset);
        memory[group]->complete(kIODirectionNone);
        memory[group]->release();
    }
}
