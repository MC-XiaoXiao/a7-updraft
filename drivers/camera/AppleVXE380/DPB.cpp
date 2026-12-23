/* AppleVXE380 445.6.0 decoded picture buffer management, N51 16H88. */
#include "Context.h"
#include "DPBCommon.h"
#include "DPBSoftwareRC.h"
#include "EncodeInternal.h"
#include <libkern/libkern.h>

namespace {
constexpr UInt32 Invalid = 0xbaaaaaad;
constexpr UInt32 ShortTerm = 1;
constexpr UInt32 LongTerm = 2;
constexpr UInt32 FrameCount = 1704;
constexpr UInt32 HeadIndex = 1708;
constexpr UInt32 LongCount = 1712;
constexpr UInt32 Capacity = 1716;
constexpr UInt32 ShortCount = 1720;
constexpr UInt32 PrimaryEntry = 3416;
constexpr UInt32 SecondaryEntry = 3424;
constexpr UInt32 ReconstructionEntry = 3432;
constexpr UInt32 StreamingReferences = 0x7d90;

inline UInt8 *at(void *p, UInt32 offset) { return static_cast<UInt8 *>(p) + offset; }
inline UInt8 &b(void *p, UInt32 offset) { return VXEField<UInt8>(p, offset); }
inline UInt16 &h(void *p, UInt32 offset) { return VXEField<UInt16>(p, offset); }
inline UInt32 &u(void *p, UInt32 offset) { return VXEField<UInt32>(p, offset); }
inline UInt64 &q(void *p, UInt32 offset) { return VXEField<UInt64>(p, offset); }
inline void *&ptr(void *p, UInt32 offset) { return VXEField<void *>(p, offset); }
inline void *entryAt(void *dpb, UInt32 i) { return at(dpb, 424) + 80ULL * i; }
inline void *head(void *dpb) { return entryAt(dpb, u(dpb, HeadIndex)); }
inline void *&next(void *entry) { return ptr(entry, 0); }
inline void *&previous(void *entry) { return ptr(entry, 8); }
inline UInt32 &pictureNumber(void *entry) { return u(entry, 20); }
inline UInt32 &type(void *entry) { return u(entry, 28); }
inline UInt32 frameNumber(void *dpb) { return u(dpb, FrameCount) % 65535u; }

inline UInt8 *streamingEntry(void *list, UInt32 index) { return at(list, 32 * index); }

void sortFrameNumbers(UInt32 *numbers, UInt32 count) {
    for (UInt32 i = 1; i < count; ++i) {
        const UInt32 number = numbers[i];
        UInt32 j = i;
        while (j && numbers[j - 1] > number) {
            numbers[j] = numbers[j - 1];
            --j;
        }
        numbers[j] = number;
    }
}

// 16H88 0xfffffff008708cf8. Work on the streaming controller's DPB snapshot.
UInt32 selectStreamingPrimary(void *list) {
    const UInt32 count = u(list, 0x280);
    for (UInt32 i = 0; i < count; ++i) {
        void *entry = streamingEntry(list, i);
        b(entry, 26) = u(entry, 4) == LongTerm && b(entry, 25);
    }

    if (!b(list, 0x298)) {
        auto *numbers = &u(list, 0x200);
        memset(numbers, 0xff, 16 * sizeof(*numbers));
        UInt32 shortCount = 0;
        for (UInt32 i = 0; i < count; ++i) {
            void *entry = streamingEntry(list, i);
            const UInt32 number = u(entry, 0);
            if (number >= u(list, 0x2c0)) b(entry, 26) = 1;
            if (u(entry, 4) == ShortTerm) numbers[shortCount++] = number;
        }
        const UInt32 shortLimit = u(list, 0x28c);
        if (shortCount > shortLimit) {
            sortFrameNumbers(numbers, shortCount);
            const UInt32 cutoff = numbers[shortCount - shortLimit];
            for (UInt32 i = 0; i < count; ++i) {
                void *entry = streamingEntry(list, i);
                if (u(entry, 4) == ShortTerm && b(entry, 26) && u(entry, 0) < cutoff)
                    b(entry, 26) = 0;
            }
        }
    }

    auto *numbers = &u(list, 0x240);
    memset(numbers, 0xff, 16 * sizeof(*numbers));
    UInt32 selected = 0;
    for (UInt32 i = 0; i < count; ++i) {
        void *entry = streamingEntry(list, i);
        if (b(entry, 26)) numbers[selected++] = u(entry, 0);
    }
    u(list, 0x2d8) = Invalid;
    if (!selected) return Invalid;
    sortFrameNumbers(numbers, selected);
    const UInt32 limit = u(list, 0x284);
    if (selected > limit) {
        const UInt32 cutoff = numbers[selected - limit];
        for (UInt32 i = 0; i < count; ++i) {
            void *entry = streamingEntry(list, i);
            if (b(entry, 26) && u(entry, 0) < cutoff) b(entry, 26) = 0;
        }
    }
    const UInt32 number = numbers[selected - 1];
    for (UInt32 i = 0; i < count; ++i) {
        if (u(streamingEntry(list, i), 0) == number) {
            u(list, 0x2d8) = i;
            return i;
        }
    }
    return Invalid;
}

// 16H88 0xfffffff008708cb8 and 0xfffffff008708fdc.
UInt32 streamingPrimaryReference(void *controller) {
    const UInt32 index = b(controller, 0x7c) ? selectStreamingPrimary(at(controller, StreamingReferences)) : 0;
    u(controller, 0x8054) = index;
    return index;
}

UInt32 streamingSecondaryReference(void *controller) {
    const UInt32 wanted = u(controller, 0xcc);
    const UInt32 frameType = u(controller, 0x140);
    if (!b(controller, 0xc9) || !wanted || frameType == 3 || frameType == 8) return Invalid;
    const UInt32 count = u(controller, 0x120);
    const UInt32 primary = u(controller, 0x8054);
    if (!count) return primary;
    if (primary) return 0;
    return wanted < count ? wanted : count - 1;
}

// 16H88 0xfffffff008709518 and 0xfffffff0087096a4.
UInt32 streamingLongTermReplacement(void *list) {
    UInt32 oldestIndex = Invalid, oldestNumber = UInt32(-1);
    UInt32 unacknowledgedIndex = Invalid, unacknowledgedNumber = UInt32(-1);
    SInt32 newestAcknowledged = -1;
    const UInt32 count = u(list, 0x280);
    for (UInt32 i = 0; i < count; ++i) {
        void *entry = streamingEntry(list, i);
        if (u(entry, 4) != LongTerm) continue;
        const UInt32 number = u(entry, 0);
        if (number < oldestNumber) {
            oldestNumber = number;
            oldestIndex = i;
        }
        if (b(entry, 25)) {
            if (SInt32(number) > newestAcknowledged) newestAcknowledged = SInt32(number);
        } else if (number < unacknowledgedNumber) {
            unacknowledgedNumber = number;
            unacknowledgedIndex = i;
        }
    }
    if (newestAcknowledged >= 0 && oldestNumber < UInt32(newestAcknowledged)) return oldestIndex;
    if (unacknowledgedIndex == Invalid) return Invalid;

    void *entry = streamingEntry(list, unacknowledgedIndex);
    const UInt64 scale = q(list, 0x2a8);
    if (q(entry, 16) != scale)
        printf("VXE380 WARNING: Time scale changed from %lld (earliest not ack-ed LTR) to %lld\n",
               static_cast<long long>(q(entry, 16)), static_cast<long long>(scale));
    const UInt64 minimumAge = (scale * UInt32(2 * u(list, 0x294))) / 1000;
    return q(list, 0x2a0) - q(entry, 8) > minimumAge ? unacknowledgedIndex : Invalid;
}

// 16H88 0xfffffff00870908c.
bool markStreamingLongTerm(void *list) {
    u(list, 0x2d0) = Invalid;
    u(list, 0x2d4) = Invalid;
    const UInt32 limit = u(list, 0x288);
    const UInt64 scale = q(list, 0x2a8);
    if (!limit || q(list, 0x2a0) - q(list, 0x2b8) < scale) return false;

    const UInt32 frameType = u(list, 0x2b0);
    if (frameType != 3 && frameType != 8) {
        SInt32 newest = -1;
        void *mostRecent = nullptr;
        for (UInt32 i = 0; i < u(list, 0x280); ++i) {
            void *entry = streamingEntry(list, i);
            const auto number = SInt32(u(entry, 0));
            if (u(entry, 4) == LongTerm && number > newest) {
                newest = number;
                mostRecent = entry;
            }
        }
        if (mostRecent) {
            if (q(mostRecent, 16) != scale)
                printf("VXE380 WARNING: Time scale changed from %lld (previous LTR) to %lld\n",
                       static_cast<long long>(q(mostRecent, 16)), static_cast<long long>(scale));
            if (limit < 2) return false;
            const UInt64 age = q(list, 0x2a0) - q(mostRecent, 8);
            const UInt64 spacing = (scale * u(list, 0x294)) / 1000;
            const UInt32 interval = u(list, 0x2dc);
            if (age <= spacing / (limit - 1) || age <= scale / (interval ? interval : 1)) return false;
        }
    }
    const UInt32 longCount = u(list, 0x2cc);
    if (longCount == limit) {
        const UInt32 index = streamingLongTermReplacement(list);
        u(list, 0x2d0) = index;
        return index != Invalid;
    }

    const UInt32 count = u(list, 0x280);
    if (u(list, 0x2c8) + longCount >= count) {
        UInt32 oldest = UInt32(-1);
        for (UInt32 i = 0; i < count; ++i) {
            void *entry = streamingEntry(list, i);
            const UInt32 number = u(entry, 0);
            if (u(entry, 4) == ShortTerm && number < oldest) {
                oldest = number;
                u(list, 0x2d4) = i;
            }
        }
    }
    return true;
}

// 16H88 0xfffffff008709038.
bool streamingReplaceLongTerm(void *controller, UInt32 *index) {
    *index = Invalid;
    if (!b(controller, 0x7c)) return false;
    const bool mark = markStreamingLongTerm(at(controller, StreamingReferences));
    *index = u(controller, 0x8060);
    return mark;
}

void *referenceAt(void *entry, UInt32 index) {
    for (UInt32 i = 0; i < index; ++i) {
        if (!entry) {
            printf("DPBGetFrameRequested ERROR: temp == NULL and i < IndexReferenceFrameToBeUsed -> cannot be\n");
            break;
        }
        entry = next(entry);
    }
    return entry;
}

void *lastShortTerm(void *entry, UInt32 capacity) {
    for (UInt32 i = UInt32(-1); entry;) {
        const auto referenceType = type(entry);
        if (referenceType != ShortTerm) {
            if (referenceType != LongTerm && referenceType != 0) {
                printf("DPBLastShortTerm ERROR: H264VIDEOENCODER_IS_NOT_SHORT_TERM(temp->reference_type)\n");
                return nullptr;
            }
            entry = previous(entry);
            break;
        }
        entry = next(entry);
        if (++i >= capacity) break;
    }
    if (!entry) printf("DPBLastShortTerm ERROR: temp == NULL\n");
    return entry;
}

void *firstInvalid(void *entry, UInt32 capacity) {
    for (UInt32 i = UInt32(-1); entry;) {
        if (type(entry)) {
            entry = next(entry);
            if (++i < capacity) continue;
        }
        if (!next(entry)) {
            printf("DPBFindInvalid ERROR: temp->next == NULL\n");
            return nullptr;
        }
        return entry;
    }
    printf("DPBFindInvalid ERROR: temp == NULL\n");
    return nullptr;
}

void *tail(void *entry) {
    while (next(entry)) entry = next(entry);
    return entry;
}

void appendInvalid(void *dpb, void *entry) {
    auto *last = tail(head(dpb));
    next(last) = entry;
    next(entry) = nullptr;
    previous(entry) = last;
    type(entry) = 0;
}

void writeFrame(void *entry, void *frame, UInt32 referenceType) {
    type(entry) = referenceType;
    u(entry, 24) = u(frame, 24);
    q(entry, 32) = q(frame, 896);
    u(entry, 40) = u(frame, 912);
}

void setExtent(void *entry, void *frame, UInt32 width, UInt32 height) {
    h(entry, 44) = UInt16(width);
    h(entry, 48) = UInt16(height);
    h(entry, 46) = 0;
    h(entry, 50) = 0;
    h(entry, 52) = 0;
    b(entry, 54) = b(frame, 1531);
    b(entry, 55) = b(frame, 1530);
}

bool reorder(void *frame, UInt32 outType, UInt32 outNumber, void *entry, UInt32 currentNumber) {
    const UInt32 referenceType = type(entry);
    u(frame, outType) = referenceType;
    if (referenceType == ShortTerm) {
        u(frame, outNumber) = currentNumber + ~pictureNumber(entry);
    } else if (referenceType == LongTerm) {
        u(frame, outNumber) = pictureNumber(entry);
    } else {
        if (outType == 1444)
            printf("DPBBuffer ERROR: L0a PictureTypeToReorder Invalid (%x)-> cannot be\n", referenceType);
        else
            printf("DPBBuffer ERROR: L0b PictureTypeToReorder Invalid (%x)-> cannot be\n", referenceType);
        return false;
    }
    return true;
}

UInt32 updatePicture(void *dpb, UInt32 mode, UInt32 usage, void *controller, void *frame,
                     UInt8 &nonReference) {
    UInt32 width = u(dpb, 8), height = u(dpb, 12);
    if (!frame) {
        printf("DPBBuffer ERROR: m_CurrentFrameSettings == NULL\n");
        return Invalid;
    }
    if (UInt32(u(dpb, Capacity) + 1) <= 1) {
        printf("H264 DPB ManageDPBBuffer ERROR (%d): F %d m_ctx.m_num_ref_frame (%d) < 2\n",
               u(dpb, 20), u(frame, 24), u(dpb, Capacity));
        return Invalid;
    }
    ptr(dpb, PrimaryEntry) = ptr(dpb, SecondaryEntry) = ptr(dpb, ReconstructionEntry) = nullptr;
    UInt32 list0 = 0, list1 = Invalid, replacement = Invalid, primarySlot = 0, secondarySlot = 0;
    UInt8 longTerm = 0;
    if (mode == 3) {
        switch (usage) {
        case 0: {
            nonReference = VXE380DefaultNonReference(controller, frame);
            // 0x8704ec4 returns zero; 0x8704ecc selects L0b from the default controller.
            const UInt32 frameType = u(controller, 0x13c);
            if (b(controller, 0xc9) && frameType != 3 && frameType != 8) {
                const UInt32 wanted = u(controller, 0xcc), last = u(controller, 0x138) - 1;
                list1 = wanted > last ? last : wanted;
            }
            break;
        }
        case 20: case 37: case 333332:
            list0 = streamingPrimaryReference(controller);
            list1 = streamingSecondaryReference(controller);
            longTerm = streamingReplaceLongTerm(controller, &replacement);
            break;
        case 333333:
            // 0x8709814, 0x8709834 and 0x8709854 each diagnose and return zero.
            printf("VXE_ERC_CAPTURE ERROR: getIsThisFrameMarkedAsNonReference not available\n");
            printf("VXE_ERC_CAPTURE ERROR: getFrameIndexReferenceFrameL0a not available\n");
            printf("VXE_ERC_CAPTURE ERROR: getFrameIndexReferenceFrameL0b not available\n");
            list1 = 0;
            break;
        }
    } else if (mode == 6) {
        list0 = VXESoftwareRCPrimaryReference(controller);
        list1 = VXESoftwareRCSecondaryReference(controller);
        longTerm = VXESoftwareRCReplaceLongTerm(controller, &replacement);
        primarySlot = VXESoftwareRCPrimarySlot(controller, &width, &height);
        if (primarySlot >= 3) {
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: RVRAelement out of bound (%d) default to 0\n",
                   u(dpb, 20), u(frame, 24), primarySlot);
            primarySlot = 0;
        }
        secondarySlot = VXESoftwareRCSecondarySlot(controller);
        if (secondarySlot >= 3) {
            printf("DPBBuffer (%d) ####### WARNING (frame %d) #######: RVRAelement out of bound (%d) default to 0\n",
                   u(dpb, 20), u(frame, 24), secondarySlot);
            secondarySlot = 0;
        }
    }
    const UInt32 frameType = u(frame, 3492);
    if (frameType <= 8 && (0x189u & (1u << frameType))) {
        list0 = 0;
        list1 = Invalid;
    }
    if (!VXE380DPBValidateReferences(dpb, &nonReference, &longTerm, &list0, &list1, &replacement, frame)) {
        printf("DPBBuffer ERROR: ok == false\n");
        return Invalid;
    }
    memcpy(at(dpb, 1728), at(dpb, 40), 1688);

    if (frameType == 3 || frameType == 8) {
        static_cast<VXE380DPB *>(dpb)->reset();
        auto *primary = entryAt(dpb, u(dpb, HeadIndex) + 1);
        ptr(dpb, PrimaryEntry) = primary;
        const UInt64 buffer = q(primary, 64 + primarySlot * 8);
        if (!buffer) {
            printf("DPBBuffer ERROR: m_refL0a->frame[%d] == NULL\n", primarySlot);
            return Invalid;
        }
        q(frame, 1488) = buffer;
        ptr(dpb, SecondaryEntry) = nullptr;
        q(frame, 1496) = 0;
        auto *reconstruction = head(dpb);
        ptr(dpb, ReconstructionEntry) = reconstruction;
        q(frame, 1504) = q(reconstruction, 64);
        setExtent(reconstruction, frame, width, height);
        u(reconstruction, 56) = Invalid;
        b(reconstruction, 60) = 1;
        u(frame, 1444) = u(frame, 1448) = 0;
        pictureNumber(reconstruction) = 0;
        u(frame, 1460) = longTerm ? 1 : 0;
        ++u(dpb, longTerm ? LongCount : ShortCount);
        b(frame, 1440) = 0;
        writeFrame(reconstruction, frame, longTerm ? LongTerm : ShortTerm);
        b(dpb, 33) = 0;
        VXE380DPBCheckList(dpb);
        return 0;
    }

    auto *first = head(dpb);
    auto *primary = referenceAt(first, list0);
    ptr(dpb, PrimaryEntry) = primary;
    if (!primary) {
        printf("DPBBuffer ERROR: ref == NULL 2\n");
        return Invalid;
    }
    const UInt32 referenceFrame = u(primary, 24);
    u(frame, 1520) = referenceFrame;
    q(frame, 1488) = q(primary, 64 + primarySlot * 8);
    void *secondary = nullptr;
    if (list1 == Invalid) {
        ptr(dpb, SecondaryEntry) = nullptr;
        q(frame, 1496) = 0;
    } else {
        secondary = referenceAt(first, list1);
        ptr(dpb, SecondaryEntry) = secondary;
        if (!secondary) {
            printf("DPBBuffer ERROR: m_refL1 == NULL 2\n");
            return Invalid;
        }
        u(frame, 1524) = u(secondary, 24);
        q(frame, 1496) = q(secondary, 64 + secondarySlot * 8);
        if (list0 && list1 >= 2) {
            printf("DPBBuffer ERROR: IndexReferenceFrameToBeUsed %d && IndexReferenceFrameToBeUsedL1 %d -> not yet supported...\n",
                   Invalid, list1);
            return Invalid;
        }
    }
    u(frame, 1444) = u(frame, 1448) = 0;
    const bool reorderSecondary = secondary && list1 >= 2;
    if ((list0 || reorderSecondary) &&
        !reorder(frame, 1444, 1452, primary, frameNumber(dpb))) return Invalid;
    if (reorderSecondary &&
        !reorder(frame, 1448, 1456, secondary, pictureNumber(primary))) return Invalid;

    const UInt32 capacity = u(dpb, Capacity);
    auto *reconstruction = referenceAt(first, capacity);
    ptr(dpb, ReconstructionEntry) = reconstruction;
    if (!reconstruction) {
        printf("DPBBuffer ERROR: m_rec == NULL\n");
        return Invalid;
    }
    if (next(reconstruction)) {
        printf("DPBBuffer ERROR: m_rec->next != NULL\n");
        return Invalid;
    }
    if (type(reconstruction)) {
        printf("DPBBuffer ERROR: m_rec->reference_type != Invalid\n");
        return Invalid;
    }
    q(frame, 1504) = q(reconstruction, 64);
    setExtent(reconstruction, frame, width, height);
    u(reconstruction, 56) = referenceFrame;
    b(reconstruction, 60) = b(frame, 1057);
    if (nonReference) {
        u(frame, 1460) = 0;
        b(frame, 1440) = 1;
        writeFrame(reconstruction, frame, 0);
    } else if (!longTerm) {
        pictureNumber(reconstruction) = frameNumber(dpb);
        const bool evict = u(dpb, FrameCount) >= capacity && u(dpb, ShortCount);
        if (evict && u(dpb, LongCount)) {
            auto *entry = lastShortTerm(first, capacity);
            if (!entry) goto missingEntry;
            if (!VXE380DPBRemoveEntry(dpb, entry)) goto removeFailed;
            if (!VXE380DPBRemoveEntry(dpb, reconstruction)) goto removeFailed;
            if (!VXE380DPBInsertBefore(dpb, reconstruction, head(dpb))) goto insertFailed;
            appendInvalid(dpb, entry);
        } else {
            if (!VXE380DPBRemoveEntry(dpb, reconstruction)) goto removeFailed;
            if (!VXE380DPBInsertBefore(dpb, reconstruction, head(dpb))) goto insertFailed;
            if (evict) type(tail(head(dpb))) = 0;
        }
        u(frame, 1460) = 0;
        b(frame, 1440) = 0;
        writeFrame(reconstruction, frame, ShortTerm);
        ++u(dpb, ShortCount);
    } else {
        auto &longCount = u(dpb, LongCount);
        pictureNumber(reconstruction) = longCount;
        UInt32 difference = 0, index = longCount;
        UInt32 op = 0x604;
        const bool replacing = longCount && replacement != Invalid;
        if (replacing) {
            auto *entry = referenceAt(first, replacement);
            if (!entry) goto missingEntry;
            auto *before = previous(entry);
            if (!VXE380DPBRemoveEntry(dpb, entry)) goto removeFailed;
            if (!VXE380DPBRemoveEntry(dpb, reconstruction)) goto removeFailed;
            if (before) {
                previous(reconstruction) = before;
                next(reconstruction) = next(before);
                next(before) = reconstruction;
                if (next(reconstruction)) previous(next(reconstruction)) = reconstruction;
            } else if (!VXE380DPBInsertBefore(dpb, reconstruction, head(dpb))) {
                goto insertFailed;
            }
            appendInvalid(dpb, entry);
            index = pictureNumber(reconstruction) = pictureNumber(entry);
            op = 0x60402;
        } else if (u(dpb, FrameCount) >= capacity && u(dpb, ShortCount)) {
            auto *entry = lastShortTerm(first, capacity);
            if (!entry) goto missingEntry;
            if (!VXE380DPBRemoveEntry(dpb, entry)) goto removeFailed;
            appendInvalid(dpb, entry);
            difference = frameNumber(dpb) + ~pictureNumber(entry);
            op = 0x60401;
        } else {
            auto *entry = firstInvalid(first, capacity);
            if (!entry) goto missingEntry;
            if (!previous(entry)) {
                printf("DPBBuffer ERROR: temp->previous == NULL\n");
                return Invalid;
            }
            if (!VXE380DPBRemoveEntry(dpb, reconstruction)) goto removeFailed;
            if (!VXE380DPBInsertBefore(dpb, reconstruction, entry)) goto insertFailed;
        }
        u(frame, 1468) = difference;
        u(frame, 1472) = u(frame, 1476) = index;
        u(frame, 1480) = longCount + 1;
        u(frame, 1460) = 1;
        u(frame, 1464) = op;
        b(frame, 1440) = 0;
        writeFrame(reconstruction, frame, LongTerm);
        if (!replacing) ++longCount;
    }
    VXE380DPBCheckList(dpb);
    return list0;

missingEntry:
    printf("DPBBuffer ERROR: temp == NULL\n");
    return Invalid;
removeFailed:
    printf("DPBBuffer ERROR: RemoveDPBEntry failed\n");
    return Invalid;
insertFailed:
    printf("DPBBuffer ERROR: InsertBeforeDPBEntry failed\n");
    return Invalid;
}
} // namespace

// 16H88 0xfffffff0086fe510.
UInt32 VXE380ManageDPB(void *dpb, UInt32 mode, UInt32 usage, void *controller, void *frame) {
    UInt8 nonReference = 0;
    const UInt32 index = updatePicture(dpb, mode, usage, controller, frame, nonReference);
    if (mode != 3 || usage != 0 || !b(dpb, 33)) ++u(dpb, FrameCount);
    b(dpb, 33) = nonReference;
    return index;
}
