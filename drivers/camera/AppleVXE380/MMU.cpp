#include "AppleVXE380.h"
#include <libkern/libkern.h>

// 16H88 0xfffffff0086edd6c. The encoder uses its own 4 KiB GART pages.
bool VXE380MMUManager::initialize(volatile UInt32 *registerBase) {
    bool directoryPrepared = false;
    bool pagesPrepared = false;
    UInt64 offset = 0;
    UInt32 segmentCount = 1;
    IODMACommand::Segment64 segment;
    IOByteCount physicalLength;
    UInt32 *directoryWord;
    IOReturn status;
    registers = registerBase;
    UInt32 revision = registers[244];
    coreRevision = revision;
    UInt32 config = registers[22];
    hardwareConfig = config;
    if ((revision >> 9) < 0x183) {
        mmuType = 1;
        physicalShift = 0;
    } else {
        UInt32 bits = (config >> 24) & 15;
        if (bits == 0) mmuType = 1;
        else if (bits == 4) mmuType = 3;
        else if (bits == 8) mmuType = 8;
        else {
            printf("AppleVXE380MMUManager ERROR: m_eMMUType not recognized. HW problem (m_CoreRev %x, m_HWcfg %x)\n",
                   revision, config);
            goto failed;
        }
        physicalShift = bits;
        if (bits) extendedMMU = true;
    }
    pageCount = 128;
    rangeAllocator = IORangeAllocator::withRange(0x20000, 0, 0, 0);
    if (!rangeAllocator) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTRangeAllocator == NULL\n");
        goto failed;
    }
    if (!rangeAllocator->allocateRange(0, 1)) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTRangeAllocator->allocateRange failed\n");
        goto failed;
    }
    dmaCommand = IODMACommand::withSpecification(kIODMACommandOutputHost64, 64, 0,
                    static_cast<IODMACommand::MappingOptions>(64), 0, 1, nullptr, nullptr);
    if (!dmaCommand) {
        printf("AppleVXE380MMUManager ERROR: m_DMACommand == NULL\n");
        goto failed;
    }
    directoryDescriptor = IOBufferMemoryDescriptor::withOptions(1027, 4096, 0x10000);
    if (!directoryDescriptor) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTDirectoryTableDesc == NULL\n");
        goto failed;
    }
    pageDescriptor = IOBufferMemoryDescriptor::withOptions(1027, pageCount << 12, 0x10000);
    if (!pageDescriptor) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTPageTableDesc == NULL\n");
        goto failed;
    }
    if (directoryDescriptor->prepare(kIODirectionInOut)) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTDirectoryTableDesc->prepare failed\n");
        goto failed;
    }
    directoryPrepared = true;
    if (pageDescriptor->prepare(kIODirectionInOut)) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTPageTableDesc->prepare failed\n");
        goto failed;
    }
    pagesPrepared = true;
    directory = static_cast<UInt32 *>(directoryDescriptor->getBytesNoCopy());
    if (!directory) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTDirectoryTableVirtualAddress NULL\n");
        goto failed;
    }
    bzero(directory, 4096);
    pages = static_cast<UInt32 *>(pageDescriptor->getBytesNoCopy());
    if (!pages) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTPageTableVirtualAddress NULL\n");
        goto failed;
    }
    directoryPhysical = directoryDescriptor->getPhysicalSegment(0, &physicalLength, 0);
    if (!directoryPhysical) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTDirectoryTablePhisicalAddress NULL\n");
        goto failed;
    }
    bzero(pages, pageCount << 12);
    if (dmaCommand->setMemoryDescriptor(pageDescriptor, true)) {
        printf("AppleVXE380MMUManager ERROR: m_DMACommand->setMemoryDescriptor failed\n");
        goto failed;
    }
    directoryWord = directory;
    while ((status = dmaCommand->gen64IOVMSegments(&offset, &segment, &segmentCount)) == kIOReturnSuccess) {
        UInt64 physical = segment.fIOVMAddr;
        UInt64 length = segment.fLength;
        if (physical & 4095) {
            printf("AppleVXE380MMUManager ERROR: phys & (VXE380_MMU_PAGE_SIZE - 1)\n");
            goto failed;
        }
        if (length & 4095) {
            printf("AppleVXE380MMUManager ERROR: len & (VXE380_MMU_PAGE_SIZE - 1)\n");
            goto failed;
        }
        while (length >= 4096) {
            *directoryWord++ = static_cast<UInt32>(physical >> physicalShift) | 1;
            physical += 4096;
            length -= 4096;
        }
    }
    dmaCommand->clearMemoryDescriptor(true);
    if (status != kIOReturnOverrun) {
        printf("AppleVXE380MMUManager ERROR: Failed to iterate over page table segments\n");
        goto failed;
    }
    if (directoryWord != directory + pageCount) {
        printf("AppleVXE380MMUManager ERROR: directory_word != m_pGARTDirectoryTableVirtualAddress + m_GARTPageTablePages\n");
        goto failed;
    }
    return true;
failed:
    printf("AppleVXE380MMUManager ERROR: initialize_gart failed\n");
    if (dmaCommand) { dmaCommand->release(); dmaCommand = nullptr; }
    if (directoryPrepared) directoryDescriptor->complete(kIODirectionNone);
    if (pagesPrepared) pageDescriptor->complete(kIODirectionNone);
    if (directoryDescriptor) {
        directoryDescriptor->release();
        directoryDescriptor = nullptr;
        directory = nullptr;
    }
    if (pageDescriptor) {
        pageDescriptor->release();
        pageDescriptor = nullptr;
        pages = nullptr;
    }
    if (rangeAllocator) { rangeAllocator->release(); rangeAllocator = nullptr; }
    return false;
}

// 16H88 0xfffffff0086ee1c0. Original assertion diagnostics are preserved.
void VXE380MMUManager::release() {
    if (directoryDescriptor) {
        if (pageCount & 0x3fffffffffffffULL) {
            UInt32 present = 0;
            for (UInt64 index = 0; index < (pageCount << 10); ++index) present += pages[index] & 1;
            if (present)
                printf("IMG_ASSERT - f: %s l: %d\n",
                       "/BuildRoot/Library/Caches/com.apple.xbs/Sources/AppleVXE380/AppleVXE380-445.6/Driver/AppleVXE380MMU.cpp", 345);
        }
        if (rangeAllocator) {
            if (rangeAllocator->getFragmentCount() != 1)
                printf("AppleVXE380MMUManager ERROR: m_pGARTRangeAllocator->getFragmentCount() != 1 (still %d left)",
                       rangeAllocator->getFragmentCount());
            rangeAllocator->release();
            rangeAllocator = nullptr;
        }
        if (dmaCommand) { dmaCommand->release(); dmaCommand = nullptr; }
        if (directoryDescriptor) {
            directoryDescriptor->complete(kIODirectionNone);
            directoryDescriptor->release();
            directoryDescriptor = nullptr;
            directory = nullptr;
        }
        if (pageDescriptor) {
            pageDescriptor->complete(kIODirectionNone);
            pageDescriptor->release();
            pageDescriptor = nullptr;
            pages = nullptr;
        }
    } else if (!directory) {
        printf("AppleVXE380MMUManager ERROR: !m_pGARTDirectoryTableVirtualAddress\n");
    } else if (!pages) {
        printf("AppleVXE380MMUManager ERROR: !m_pGARTPageTableVirtualAddress\n");
    } else if (!pageDescriptor) {
        printf("AppleVXE380MMUManager ERROR: !m_pGARTPageTableDesc\n");
    }
}
