/* AppleVXE380 445.6.0 DPB helpers restored from N51 16H88. */
#include "DPBCommon.h"
#include "RestoredTypes.h"
#include <libkern/libkern.h>

namespace {
constexpr UInt32 InvalidReference = 0xbaaaaaad;
constexpr UInt32 HeadIndex = 1708;
constexpr UInt32 ReferenceCount = 1716;

inline void *&next(void *entry) { return VXEField<void *>(entry, 0); }
inline void *&previous(void *entry) { return VXEField<void *>(entry, 8); }
inline UInt32 &headIndex(void *dpb) { return VXEField<UInt32>(dpb, HeadIndex); }
inline void *head(void *dpb) {
    return static_cast<UInt8 *>(dpb) + 424 + 80ULL * headIndex(dpb);
}
} // namespace

// 16H88 0xfffffff0086fe0f8.
void VXE380DPBCheckList(void *dpb) {
    void *first = head(dpb);
    const UInt32 references = VXEField<UInt32>(dpb, ReferenceCount);
    void *entry = first;
    for (UInt32 index = 0; index <= references; ++index) {
        entry = next(entry);
        if (!entry) {
            if (index < references) {
                printf("DPBBuffer ERROR: next cannot be NULL.\n");
                return;
            }
            break;
        }
    }

    void *last;
    do {
        last = first;
        first = next(first);
    } while (first);
    if (last) {
        for (UInt32 index = 0; index <= references; ++index) {
            last = previous(last);
            if (!last) {
                if (index < references)
                    printf("DPBBuffer ERROR: previous cannot be NULL.\n");
                return;
            }
        }
    }
}

// 16H88 0xfffffff0086fe18c.
bool VXE380DPBValidateReferences(void *dpb, UInt8 *nonReference, UInt8 *markLongTerm,
                                 UInt32 *list0, UInt32 *list1, UInt32 *replaceLongTerm,
                                 const void *frame) {
    const UInt32 frameNumber = VXEField<UInt32>(frame, 24);
    const UInt32 frameType = VXEField<UInt32>(frame, 3492);
    const bool intra = frameType == 3 || frameType == 8;
    if (*nonReference) {
        if (*replaceLongTerm != InvalidReference) {
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: selected IsThisFrameNonReference -> default IndexLongTermReferenceFrameToBeReplaced (was %d) to invalid\n",
                   VXEField<UInt32>(dpb, 20), frameNumber, *replaceLongTerm);
            *replaceLongTerm = InvalidReference;
        }
        if (*markLongTerm) {
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: selected IsThisFrameNonReference -> default IsALongTermFrame (was true) to false\n",
                   VXEField<UInt32>(dpb, 20), frameNumber);
            *markLongTerm = 0;
        }
        if (intra) {
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: selected IsThisFrameNonReference but current frame is intra frame. will not honor it\n",
                   VXEField<UInt32>(dpb, 20), frameNumber);
            *nonReference = 0;
        }
    }

    const UInt32 references = VXEField<UInt32>(dpb, ReferenceCount);
    const UInt32 frameFromIDR = VXEField<UInt32>(dpb, 1704);
    if (*list0 >= references || *list0 > UInt32(frameFromIDR - 1)) {
        printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: frame index out of bound (IndexReferenceFrameToBeUsedL0a %d FrameNumberFromIDR %d num_ref_frame %d) -> default to 0.\n",
               VXEField<UInt32>(dpb, 20), frameNumber, *list0, frameFromIDR, references);
        *list0 = 0;
    }

    const UInt32 replacement = *replaceLongTerm;
    if (replacement != InvalidReference) {
        if (!*markLongTerm) {
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: selected long term (%d) to be replaced but the frame passed is not long term -> default to short term\n",
                   VXEField<UInt32>(dpb, 20), frameNumber, replacement);
        } else if (const UInt32 count = VXEField<UInt32>(dpb, ReferenceCount); replacement >= count) {
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: IndexLongTermReferenceFrameToBeReplaced >= m_num_ref_frame (%d >= %d) -> out of bound -> default to no replacement\n",
                   VXEField<UInt32>(dpb, 20), frameNumber, replacement, count);
        } else {
            void *entry = head(dpb);
            if (replacement) {
                for (UInt32 index = 0; index < replacement; ++index) {
                    if (!entry) {
                        printf("DPBGetFrameRequested ERROR: temp == NULL and i < IndexReferenceFrameToBeUsed -> cannot be\n");
                        break;
                    }
                    entry = next(entry);
                }
                if (!entry) {
                    printf("DPBSanityCheck ERROR: temp == NULL 2\n");
                    return false;
                }
            }
            if (VXEField<UInt32>(entry, 28) == 2)
                goto checkDevice;
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: IndexLongTermReferenceFrameToBeReplaced selected (%d) is not long term -> default to no replacement\n",
                   VXEField<UInt32>(dpb, 20), frameNumber, replacement);
        }
        *replaceLongTerm = InvalidReference;
    }

    if (*markLongTerm == 1 && !intra) {
        const UInt32 longTerms = VXEField<UInt32>(dpb, 1712);
        const UInt32 count = VXEField<UInt32>(dpb, ReferenceCount);
        if (UInt32(longTerms + 1) >= count) {
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: no more space for long term frames (num_ref_frame %d long %d); default this to short term\n",
                   VXEField<UInt32>(dpb, 20), frameNumber, count, longTerms);
            *markLongTerm = 0;
            *replaceLongTerm = InvalidReference;
        }
    }

checkDevice:
    if (VXEField<UInt32>(dpb, 0) == 244 && *list1 != InvalidReference) {
        printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: IndexReferenceFrameToBeUsedL0b (%d) not supported -> invalidate\n",
               VXEField<UInt32>(dpb, 20), frameNumber, *list1);
        *list1 = InvalidReference;
    }
    return true;
}

// 16H88 0xfffffff0086fe3f0.
bool VXE380DPBRemoveEntry(void *dpb, void *entry) {
    if (!entry) {
        printf("RemoveDPBEntry ERROR: entry == NULL\n");
        return false;
    }
    if (void *before = previous(entry)) {
        next(before) = next(entry);
        if (void *after = next(entry))
            previous(after) = before;
    } else if (void *after = next(entry)) {
        previous(after) = nullptr;
        headIndex(dpb) = VXEField<UInt32>(after, 16);
    } else {
        printf("RemoveDPBEntry ERROR: (entry->previous == NULL) && (entry->next == NULL)\n");
        return false;
    }
    return true;
}

// 16H88 0xfffffff0086fe45c.
bool VXE380DPBInsertBefore(void *dpb, void *entry, void *anchor) {
    if (!entry) {
        printf("InsertBeforeDPBEntry ERROR: entry == NULL\n");
        return false;
    }
    if (!anchor) {
        printf("InsertBeforeDPBEntry ERROR: pivot == NULL\n");
        return false;
    }
    void *before = previous(anchor);
    next(entry) = anchor;
    previous(entry) = before;
    previous(anchor) = entry;
    if (void *previousEntry = previous(entry))
        next(previousEntry) = entry;
    else
        headIndex(dpb) = VXEField<UInt32>(entry, 16);
    return true;
}
