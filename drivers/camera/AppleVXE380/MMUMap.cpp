#include "AppleVXE380.h"
#include <libkern/libkern.h>

// 16H88 0xfffffff0086ee340.
bool VXE380MMUManager::checkAllMappingsReleased(UInt32 *countOut) {
    *countOut = 0;
    if (directoryDescriptor) {
        UInt64 tablePages = pageCount;
        if (tablePages & 0x3fffffffffffffULL) {
            UInt32 found = 0;
            UInt64 index = 0;
            do {
                if (pages[index] & 1) {
                    printf("VXE380 ERROR: m_pGARTPageTableVirtualAddress[%d] not free (0x%08x) (m_GARTPageTablePages = %d)\n",
                           static_cast<UInt32>(index), pages[index], static_cast<UInt32>(tablePages));
                    found = *countOut + 1;
                    *countOut = found;
                    tablePages = pageCount;
                }
                ++index;
            } while (index < (tablePages << 10));
            if (found) {
                printf("AppleVXE380MMUManager ERROR: pageTables num_not_freed = %d\n", found);
                return false;
            }
        }
    } else if (!directory) {
        printf("AppleVXE380MMUManager ERROR: !m_pGARTDirectoryTableVirtualAddress\n");
    } else if (!pages) {
        printf("AppleVXE380MMUManager ERROR: !m_pGARTPageTableVirtualAddress\n");
    } else if (!pageDescriptor) {
        printf("AppleVXE380MMUManager ERROR: !m_pGARTPageTableDesc\n");
    }
    return true;
}

// 16H88 0xfffffff0086ee430.
UInt64 VXE380MMUManager::getDirectoryAddress() {
    if (directoryPhysical) return directoryPhysical >> physicalShift;
    printf("AppleVXE380MMUManager ERROR: !m_pGARTDirectoryTablePhisicalAddress\n");
    return 0;
}

// 16H88 0xfffffff0086ee464. The donor returns zero on every path.
IOReturn VXE380MMUManager::addMemoryDescToGart(IOMemoryDescriptor *descriptor,
                                           UInt32 *offsetOut, UInt32 flags) {
    IORangeScalar offset = 0;
    if (descriptor) {
        UInt64 length = descriptor->getLength();
        if (rangeAllocator->allocate(length >> 12, &offset, 0)) {
            offset <<= 12;
            if (mapMemoryDescriptor(descriptor, offset)) {
                *offsetOut = static_cast<UInt32>(offset);
                if (flags & 0x40)
                    printf("VXE380 addMemoryDescToGart gart_offset 0x%08x L %d\n",
                           static_cast<UInt32>(offset), static_cast<UInt32>(length));
                return kIOReturnSuccess;
            }
        }
        printf("AppleVXE380MMUManager ERROR: success != true\n");
    } else {
        printf("AppleVXE380MMUManager ERROR: desc == NULL\n");
    }
    return kIOReturnSuccess;
}

// 16H88 0xfffffff0086ee534. These pages belong to the encoder's 4 KiB GART.
bool VXE380MMUManager::mapMemoryDescriptor(IOMemoryDescriptor *descriptor, UInt64 offset) {
    UInt64 dmaOffset = 0;
    UInt32 segmentCount = 1;
    IODMACommand::Segment64 segment;
    if (offset & 4095) {
        printf("AppleVXE380MMUManager ERROR: (offset & (VXE380_MMU_PAGE_SIZE - 1)) != 0\n");
        return false;
    }
    if (!descriptor) {
        printf("AppleVXE380MMUManager ERROR: desc == NULL\n");
        return false;
    }
    if (descriptor->getLength() & 4095) {
        printf("AppleVXE380MMUManager ERROR: (desc->getLength() & (VXE380_MMU_PAGE_SIZE - 1)) != 0\n");
        return false;
    }
    if (descriptor->getLength() >= 0xffffffffULL) {
        printf("AppleVXE380MMUManager ERROR: desc->getLength() > 0xFFFFFFFF\n");
        return false;
    }
    if (!dmaCommand) {
        printf("AppleVXE380MMUManager ERROR: m_DMACommand == NULL\n");
        return false;
    }
    if (!directoryDescriptor) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTDirectoryTableDesc == NULL\n");
        return false;
    }
    if (!pageDescriptor) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTPageTableDesc == NULL\n");
        return false;
    }
    UInt32 offsetPages = static_cast<UInt32>(offset >> 12);
    UInt32 length = static_cast<UInt32>(descriptor->getLength());
    UInt32 sizePages = length >> 12;
    UInt32 endPage = offsetPages + sizePages;
    if (static_cast<UInt64>(endPage) > (pageCount << 10)) {
        printf("AppleVXE380MMUManager ERROR: !(offset_pages + size_pages <= m_GARTPageTablePages * 1024)\n");
        return false;
    }
    if (dmaCommand->setMemoryDescriptor(descriptor, true)) {
        printf("AppleVXE380MMUManager ERROR: m_DMACommand->setMemoryDescriptor failed\n");
        return false;
    }
    UInt32 *word = pages + offsetPages;
    IOReturn status;
    while ((status = dmaCommand->gen64IOVMSegments(&dmaOffset, &segment, &segmentCount)) == kIOReturnSuccess) {
        UInt64 physical = segment.fIOVMAddr;
        UInt64 segmentLength = segment.fLength;
        if (physical & 4095) {
            printf("AppleVXE380MMUManager ERROR: (phys & (VXE380_MMU_PAGE_SIZE - 1)) != 0\n");
            return false;
        }
        if (segmentLength & 4095) {
            printf("AppleVXE380MMUManager ERROR: (len & (VXE380_MMU_PAGE_SIZE - 1)) != 0\n");
            return false;
        }
        while (segmentLength >= 4096) {
            if (*word & 1) {
                printf("AppleVXE380MMUManager ERROR: (*page_table_word & MMU_PAGE_TABLE_ENTRY_VALID_MASK) != 0\n");
                return false;
            }
            UInt32 mask;
            switch (mmuType) {
                case 1: mask = 0xfffff000; break;
                case 3: mask = 0xffffff00; break;
                case 8: mask = 0xfffffff0; break;
                default:
                    printf("AppleVXE380MMUManager ERROR: m_eMMUType not recognized. HW problem ? (m_CoreRev %x, m_HWcfg %x)\n",
                           coreRevision, hardwareConfig);
                    return true;
            }
            *word++ = (mask & static_cast<UInt32>(physical >> physicalShift)) | 1;
            physical += 4096;
            segmentLength -= 4096;
        }
    }
    if (status == kIOReturnOverrun) {
        dmaCommand->clearMemoryDescriptor(true);
        if (word == pages + offsetPages + sizePages) return true;
        printf("AppleVXE380MMUManager ERROR: (page_table_word != m_pGARTPageTableVirtualAddress + offset_pages + size_pages)\n");
    } else {
        printf("AppleVXE380MMUManager ERROR: gen32IOVMSegments ret %d\n", status);
        for (UInt32 *entry = pages + offsetPages; entry != word; ++entry) *entry = 0;
        status = dmaCommand->clearMemoryDescriptor(true);
        if (status)
            printf("AppleVXE380MMUManager ERROR: cleanup failure at clearMemoryDescriptor() ret %d\n", status);
    }
    return false;
}

// 16H88 0xfffffff0086ee81c. Release the IOVA reservation before clearing PTEs.
void VXE380MMUManager::removeMemoryDescFromGart(UInt32 offset, UInt64 length, UInt32 flags) {
    if (flags & 0x40)
        printf("VXE380 removeMemoryDescFromGart gart_offset 0x%08x L %d\n",
               offset, static_cast<UInt32>(length));
    rangeAllocator->deallocate(offset >> 12, length >> 12);
    unmapMemoryDescriptor(length, offset);
}

// 16H88 0xfffffff0086ee888.
void VXE380MMUManager::unmapMemoryDescriptor(UInt64 length, UInt32 offset) {
    if (offset & 4095) {
        printf("AppleVXE380MMUManager ERROR: (offset & (VXE380_MMU_PAGE_SIZE - 1)) != 0\n");
        return;
    }
    if (length & 4095) {
        printf("AppleVXE380MMUManager ERROR: (Length & (VXE380_MMU_PAGE_SIZE - 1)) != 0\n");
        return;
    }
    if (length >= 0xffffffffULL) {
        printf("AppleVXE380MMUManager ERROR: Length > 0xFFFFFFFF\n");
        return;
    }
    if (!dmaCommand) {
        printf("AppleVXE380MMUManager ERROR: m_DMACommand == NULL\n");
        return;
    }
    if (!directoryDescriptor) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTDirectoryTableDesc == NULL\n");
        return;
    }
    if (!pageDescriptor) {
        printf("AppleVXE380MMUManager ERROR: m_pGARTPageTableDesc == NULL\n");
        return;
    }
    UInt32 sizePages = static_cast<UInt32>(length) >> 12;
    if (!sizePages) return;
    UInt32 *word = pages + (offset >> 12);
    for (UInt32 remaining = sizePages; remaining; --remaining) {
        UInt32 entry = *word;
        if (!(entry & 1)) {
            printf("AppleVXE380MMUManager ERROR: (*page_table_word & MMU_PAGE_TABLE_ENTRY_VALID_MASK) == 0 (page_table_word 0x%08x)\n",
                   entry);
            return;
        }
        *word++ = 0;
    }
}
