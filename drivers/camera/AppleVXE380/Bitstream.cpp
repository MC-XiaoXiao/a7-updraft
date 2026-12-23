/* H.264 firmware elements restored from N51 AppleVXE380 445.6.0.
 * Original implementation: Apple Inc. / Imagination Technologies. */
#include "Template.h"
#include <libkern/libkern.h>

namespace {
UInt32 deviceType(AppleVXE380Driver *d) {
    return VXEField<VXE380DeviceInfo *>(d, 256)->getDeviceType(
        VXEField<UInt8>(d, 201), VXEField<UInt8>(d, 202));
}
UInt32 signedCode(SInt32 value) { return value <= 0 ? -2 * value : 2 * value - 1; }
}

// Donor entry 0xfffffff0086fa6cc.
void VXE380Bitstream::addElement(UInt32 command) {
    UInt8 *p;
    if (*count == 9999) {
        *count = 0;
        p = records[0];
    } else {
        UInt8 *previous = records[*count];
        UInt32 size = VXEField<UInt32>(previous, 0) > 2 ? 4 :
            ((((UInt32(previous[4]) + 39) >> 3) & 0x1c) + 4);
        p = previous + size;
        records[++*count] = p;
    }
    VXEField<UInt32>(p, 0) = command;
    p[4] = 0;
}

// Donor entry 0xfffffff0086fa35c.
UInt32 VXE380Bitstream::writeBits(UInt32 value, UInt32 bits) {
    UInt32 original = bits;
    if (bits != 0) {
        value &= 0xffu >> (8 - bits);
        UInt8 *p = records[*count];
        UInt32 used = p[4];
        UInt32 byte = used >> 3;
        if ((used & 7) == 0) {
            if (used >= 120) {
                records[++*count] = p + 20;
                VXEField<UInt32>(p, 20) = 2;
                p[24] = 0;
                writeBits(value, bits);
                return original;
            }
            p[5 + byte] = 0;
        }
        SInt32 shift = 8 - bits - (used & 7);
        if (shift < 0) {
            p[5 + byte] |= UInt8(value >> -shift);
            p[4] = used + 8 - (used & 7);
            writeBits(value & ((1u << -shift) - 1), -shift);
        } else {
            p[5 + byte] |= UInt8(value << shift);
            p[4] = used + bits;
        }
    }
    return original;
}

// Donor entry 0xfffffff0086fa450.
UInt32 VXE380Bitstream::writeUpTo32Bits(UInt32 value, UInt32 bits) {
    if (bits > 32) {
        printf("VXE ERROR: Write_UpTo32BitsToElements called with ui32BitCnt = %d > 32\n", bits);
        return 0;
    }
    UInt8 bytes[4];
    for (UInt32 i = 0; i != 4; ++i) { bytes[i] = value; value >>= 8; }
    UInt32 n = (bits + 7) >> 3;
    writeBits(bytes[n - 1], (bits & 7) == 0 ? 8 : bits & 7);
    if (bits + 7 >= 16 && n != 1) {
        UInt32 remaining = 1 - n;
        const UInt8 *p = &bytes[n - 2];
        do { writeBits(*p--, 8); ++remaining; } while (remaining != 0);
    }
    return bits;
}

// Donor entry 0xfffffff0086fa548.
UInt32 VXE380Bitstream::writeUE(UInt32 value) {
    UInt8 n = 0, remaining = 0;
    UInt32 written = 0;
    UInt8 leading;
    if (value != 0) {
        UInt32 power = 1;
        do { value -= power; power *= 2; ++n; } while (power - 1 < value);
        remaining = n;
        if (n < 8) leading = n + 1;
        else {
            SInt8 v = 6 - n;
            if (n == 15 || UInt32(6 - UInt32(n)) < 0xfffffff7u) v = -9;
            SInt8 group = (v + n + 1) & 0xf8;
            UInt32 countBits = n + 1;
            do { written += writeBits(0, 8); countBits -= 8; } while (countBits > 8);
            leading = n - 7 - group;
        }
    } else leading = 1;
    written += writeBits(1, leading);
    if (n >= 9) {
        do {
            remaining -= 8;
            written += writeBits(UInt8(value >> remaining), 8);
            value -= value >> remaining << remaining;
        } while (remaining > 8);
        n = remaining;
    }
    return written + writeBits(UInt8(value), n);
}

// Donor entry 0xfffffff0086fa730.
UInt32 VXE380Bitstream::writeStartCode(UInt32 length) {
    UInt32 n = length - 1;
    if (length != 1) do { writeBits(0, 8); --n; } while (n != 0);
    return writeBits(1, 8);
}

// Donor entry 0xfffffff0086fa798.
UInt32 VXE380Bitstream::writeVUI(const void *params) {
    const UInt8 *p = static_cast<const UInt8 *>(params);
    writeBits(0, 1); writeBits(0, 1); writeBits(p[0], 1);
    if (VXEField<UInt32>(p, 0) != 0) {
        writeBits(p[4], 3); writeBits(p[8], 1); writeBits(p[12], 1);
        if (VXEField<UInt32>(p, 12) != 0) {
            writeBits(p[16], 8); writeBits(p[20], 8); writeBits(p[24], 8);
        }
    }
    writeBits(p[28], 1);
    if (VXEField<UInt32>(p, 28) != 0) {
        writeUE(VXEField<UInt32>(p, 32)); writeUE(VXEField<UInt32>(p, 36));
    }
    writeBits(p[40], 1);
    if (VXEField<UInt32>(p, 40) != 0) {
        writeBits(0, 8); writeBits(0, 8); writeBits(0, 8); writeBits(1, 8);
        writeBits(0, 8); writeBits(0, 8); writeBits(0, 8); writeBits(p[88], 8); writeBits(1, 1);
    }
    writeBits(p[44], 1);
    if (VXEField<UInt32>(p, 44) != 0) {
        writeBits(1, 1); writeBits(0, 4); writeBits(2, 4);
        writeUE(VXEField<UInt32>(p, 92)); writeUE(VXEField<UInt32>(p, 96));
        writeBits(p[100], 1); writeBits(p[101], 5); writeBits(p[102], 5);
        writeBits(p[103], 5); writeBits(p[104], 5);
    }
    writeBits(p[48], 1);
    if (VXEField<UInt32>(p, 44) != 0 || VXEField<UInt32>(p, 48) != 0) writeBits(0, 1);
    writeBits(p[52], 1);
    UInt32 result = writeBits(p[56], 1);
    if (VXEField<UInt32>(p, 56) != 0) {
        writeBits(p[60], 1);
        for (UInt32 o = 64; o != 88; o += 4) result = writeUE(VXEField<UInt32>(p, o));
    }
    return result;
}

// Donor entry 0xfffffff0086fac00.
void VXE380Bitstream::writeScalingLists(const void *params, UInt32 eightByEight) {
    if (params == nullptr) { addElement(40); return; }
    const UInt8 *p = static_cast<const UInt8 *>(params);
    UInt32 mask = VXEField<UInt32>(p, 224);
    for (UInt32 i = 0; i != (eightByEight ? 8u : 6u); ++i) {
        if ((mask & (1u << i)) != 0) {
            writeBits(1, 1);
            SInt32 previous = 8;
            UInt32 offset = i < 6 ? i * 16 : 96 + (i - 6) * 64;
            for (UInt32 j = 0; j != (i < 6 ? 16u : 64u); ++j) {
                SInt32 value = p[offset + j];
                writeUE(signedCode(value - previous)); previous = value;
            }
        } else writeBits(0, 1);
    }
}

// Donor entry 0xfffffff0086fadbc.
UInt32 VXE380Bitstream::writeSPS(const void *params, const void *crop,
                                const void *scaling, UInt32 special) {
    const UInt8 *p = static_cast<const UInt8 *>(params);
    const UInt8 *c = static_cast<const UInt8 *>(crop);
    addElement(0); writeStartCode(4); writeBits(103, 8);
    switch (VXEField<UInt32>(p, 0)) {
    case 0: writeBits(66, 8); writeBits(0, 8); break;
    case 1: writeBits(77, 8); writeBits(0, 8); break;
    case 2: writeBits(100, 8); writeBits(special == 1 ? 192 : 0, 8); break;
    case 3: writeBits(244, 8); writeBits(0, 8); break;
    default: printf("VXE380 ERROR: pSHParams->ucProfile (%d) NOT recognized\n", VXEField<UInt32>(p, 0)); break;
    }
    writeBits(p[4], 8); writeUE(p[8]);
    if ((VXEField<UInt32>(p, 0) & 0xfffffffeu) == 2) {
        writeUE(1); writeUE(0); writeUE(0); writeBits(p[17] != 0, 1);
        if (p[16] != 0 || p[15] != 0) {
            writeBits(1, 1);
            if (p[16] == 0) { writeScalingLists(scaling, 1); addElement(2); }
            else writeBits(0, 8);
        } else writeBits(0, 1);
    }
    writeUE(VXEField<UInt32>(p, 128)); writeUE(0); writeUE(VXEField<UInt32>(p, 132));
    writeUE(p[11]); writeBits(p[12], 1); writeUE(p[9]); writeUE(p[10]);
    writeBits(p[13], 1); if (p[13] == 0) writeBits(0, 1); writeBits(1, 1);
    if (c[0] != 0) {
        writeBits(1, 1);
        writeUE(VXEField<UInt16>(c, 2)); writeUE(VXEField<UInt16>(c, 4));
        writeUE(VXEField<UInt16>(c, 6)); writeUE(VXEField<UInt16>(c, 8));
    } else writeBits(0, 1);
    writeBits(p[14], 1); if (p[14] != 0) writeVUI(p + 20);
    if (deviceType(driver) != 244) { addElement(7); return reinterpret_cast<UInt64>(driver); }
    UInt32 result = writeBits(1, 1);
    UInt32 tail = records[*count][4] & 7;
    if (tail != 0) result = writeBits(0, 8 - tail);
    return result;
}

// Donor entry 0xfffffff0086fb248.
UInt32 VXE380Bitstream::writePPS(const void *rate, const UInt8 *p, UInt32 special) {
    addElement(0); writeStartCode(4); writeBits(40, 8); writeUE(p[0]); writeUE(p[1]);
    writeBits(UInt8(16 * p[2]) | 7u, 5); writeBits((4 * (p[3] & 0x3f)) | p[4], 3);
    addElement(3); addElement(2); writeUE(0); writeUE(signedCode(SInt8(p[5])));
    writeBits(((2 * p[6]) & 0xfa) | 4u, 3);
    UInt32 value, bits;
    if (special != 0 || VXEField<UInt32>(rate, 68) != 3) {
        if (p[7] == 0 && p[10] == p[5] && p[8] == 0) { addElement(7); return 0; }
        writeBits(p[7], 1);
        if (p[8] != 0) { writeBits(1, 1); bits = p[7] != 0 ? 8 : 6; }
        else bits = 1;
        value = 0;
    } else { value = 2 * (p[7] & 0x7f); bits = 2; }
    writeBits(value, bits); writeUE(signedCode(SInt8(p[10]))); addElement(7); return 0;
}

// Donor entry 0xfffffff0086fb484.
UInt32 VXE380Bitstream::writeMVCPrefix(const void *params) {
    const UInt8 *p = static_cast<const UInt8 *>(params);
    addElement(0); writeStartCode(p[0]); addElement(2); writeBits(0, 1);
    addElement(26); addElement(2); writeBits(14, 5); writeBits(0, 1);
    writeBits(VXEField<UInt32>(p, 4) != 5, 1); writeBits(0, 6); writeUpTo32Bits(0, 10);
    addElement(32); addElement(33); addElement(2);
    writeBits(VXEField<UInt32>(p, 4) != 1, 1); return writeBits(1, 1);
}

// Donor entry 0xfffffff0086fb61c.
UInt32 VXE380Bitstream::writeMVCSlice(UInt8 *dynamic, const void *params, UInt32 cabac, UInt32 idr) {
    const UInt8 *p = static_cast<const UInt8 *>(params);
    *dynamic = 0; addElement(0); writeStartCode(p[0]); writeBits(0, 1);
    addElement(26); addElement(2); writeBits(20, 5); writeBits(0, 1);
    UInt32 type = VXEField<UInt32>(p, 4);
    writeBits(type != 5 && (idr == 0 || type != 0), 1); writeBits(0, 6); writeUpTo32Bits(1, 10);
    addElement(32); addElement(33); addElement(2); writeBits(0, 1); writeBits(1, 1);
    addElement(12); addElement(2); writeUE(type == 5 ? 2 : type); writeUE(1); addElement(13); *dynamic = 1;
    if (p[16] != 0) { addElement(2); *dynamic = 0; writeBits(1, 1); addElement(21); *dynamic = 1; }
    if (idr != 0 || VXEField<UInt32>(p, 4) == 5) { addElement(2); *dynamic = 0; writeBits(1, 1); }
    addElement(17); *dynamic = 1;
    type = VXEField<UInt32>(p, 4);
    if (type == 1) { addElement(28); type = VXEField<UInt32>(p, 4); }
    if (type == 1) {
        if (*dynamic != 0) { addElement(2); *dynamic = 0; } writeBits(0, 1);
    } else if (type == 0) { addElement(29); *dynamic = 1; }
    type = VXEField<UInt32>(p, 4);
    if (type != 2 && type != 5) {
        addElement(30); *dynamic = 1;
        if (VXEField<UInt32>(p, 4) == 1) { addElement(2); *dynamic = 0; writeBits(0, 1); }
    }
    if (idr == 0 && VXEField<UInt32>(p, 4) != 5) { addElement(27); *dynamic = 1; }
    else {
        if (*dynamic != 0) { addElement(2); *dynamic = 0; }
        writeBits(0, 1); writeBits(0, 1);
    }
    if (cabac != 0 && VXEField<UInt32>(p, 4) <= 1) {
        if (*dynamic != 0) { addElement(2); *dynamic = 0; } writeUE(0);
    }
    addElement(4); addElement(2);
    UInt32 result = writeUE(p[15]);
    if (p[15] != 1) { writeUE(signedCode(SInt8(p[19]))); result = writeUE(signedCode(SInt8(p[20]))); }
    return result;
}

// Donor entry 0xfffffff0086fbb0c.
UInt32 VXE380Bitstream::writeSlice(UInt8 *dynamic, const void *params, UInt32 cabac,
    UInt32 idr, const void *frame, UInt32 log2Frame, UInt32 log2POC, UInt8 pps) {
    const UInt8 *p = static_cast<const UInt8 *>(params);
    *dynamic = 0;
    UInt16 view = VXEField<UInt16>(p, 92);
    if (view != 0 && view != 0xffff) return writeMVCSlice(dynamic, p, cabac, idr);
    UInt32 command = 0;
    if (view == 0) { writeMVCPrefix(p); command = 1; }
    addElement(command); writeStartCode(p[0]); writeBits(0, 1);
    if (frame != nullptr) writeBits(VXEField<UInt8>(frame, 1440) ^ 1, 2);
    else { addElement(26); addElement(2); }
    writeBits(VXEField<UInt32>(p, 4) == 5 ? 5 : 1, 5);
    addElement(12); addElement(2);
    UInt32 type = VXEField<UInt32>(p, 4);
    writeUE(type == 5 ? 2 : type);
    if (deviceType(driver) != 244) writeUE(pps);
    if (frame == nullptr || log2Frame == 1) addElement(13);
    else {
        if (deviceType(driver) == 244) writeUE(0);
        writeUpTo32Bits((VXEField<UInt32>(frame, 872) - 1) & ~(~0u << (log2Frame + 4)), log2Frame + 4);
    }
    if (p[16] != 0 || VXEField<UInt32>(p, 4) == 5) {
        addElement(2);
        if (p[16] != 0) { writeBits(1, 1); addElement(21); addElement(2); }
        if (VXEField<UInt32>(p, 4) == 5) addElement(16);
    }
    if (frame == nullptr || log2POC == 2) addElement(17);
    else {
        addElement(2);
        writeUpTo32Bits((2 * VXEField<UInt32>(frame, 872) - 2) & ~(~0u << (log2POC + 4)), log2POC + 4);
    }
    if (deviceType(driver) != 244) {
        type = VXEField<UInt32>(p, 4);
        if (type == 1) { addElement(28); type = VXEField<UInt32>(p, 4); }
        if (type == 1) { addElement(2); writeBits(0, 1); }
        else if (type == 0) addElement(29);
    } else {
        addElement(2);
        type = VXEField<UInt32>(p, 4);
        if (type == 1) { writeBits(p[21], 1); type = VXEField<UInt32>(p, 4); }
        if (type <= 1) writeBits(0, 1);
    }
    if (frame != nullptr) {
        UInt32 mode = VXEField<UInt32>(frame, 3492);
        if (mode > 8 || ((1u << mode) & 0x189) == 0) {
            if (deviceType(driver) != 244) addElement(2);
            if (VXEField<UInt32>(frame, 1444) == 0) writeBits(0, 1);
            else {
                writeBits(1, 1); writeUE(VXEField<UInt32>(frame, 1444) == 2 ? 2 : 0);
                writeUE(VXEField<UInt32>(frame, 1452));
                UInt32 second = VXEField<UInt32>(frame, 1448);
                if (second == 1 || second == 2) {
                    writeUE(second == 1 ? 0 : 2); writeUE(VXEField<UInt32>(frame, 1456));
                }
                writeUE(3);
            }
        }
    } else if (deviceType(driver) == 244) {
        type = VXEField<UInt32>(p, 4);
        if (type != 2 && type != 5) {
            addElement(30); addElement(2);
            if (VXEField<UInt32>(p, 4) == 1) writeBits(0, 1);
        }
    } else {
        type = VXEField<UInt32>(p, 4);
        if (type != 2 && type != 5) { addElement(30); if (VXEField<UInt32>(p, 4) == 1) addElement(31); }
    }
    addElement(39); addElement(2);
    if (frame == nullptr) {
        if (deviceType(driver) == 244 && VXEField<UInt32>(p, 4) == 5) { writeBits(0, 1); writeBits(0, 1); }
        else if (deviceType(driver) != 244 && p[18] != 0 && p[94] != 0) {
            writeBits(1, 1); writeUE(5); writeUE(4); writeUE(1); writeUE(6); writeUE(0); writeUE(0);
        } else { addElement(27); addElement(2); }
    } else if (VXEField<UInt8>(frame, 1440) == 0) {
        UInt32 mode = VXEField<UInt32>(frame, 3492);
        if (mode == 8 || mode == 3) {
            writeBits(0, 1); writeBits(VXEField<UInt32>(frame, 1460) == 1, 1);
        } else if (VXEField<UInt32>(frame, 1460) == 1) {
            UInt32 operations = VXEField<UInt32>(frame, 1464);
            writeBits(1, 1);
            for (; operations != 0; operations >>= 8) {
                writeUE(UInt8(operations));
                switch (SInt8(operations)) {
                case 1: writeUE(VXEField<UInt32>(frame, 1468)); break;
                case 2: writeUE(VXEField<UInt32>(frame, 1472)); break;
                case 4: writeUE(VXEField<UInt32>(frame, 1480)); break;
                case 6: writeUE(VXEField<UInt32>(frame, 1476)); break;
                default: printf("H264_NOTFORSIMS_WriteBits_SliceHeader ERROR: not yet implemented here\n"); break;
                }
            }
            writeUE(0);
        } else writeBits(0, 1);
    }
    if (cabac != 0 && VXEField<UInt32>(p, 4) <= 1) writeUE(0);
    addElement(4); addElement(2);
    UInt32 result = writeUE(p[15]);
    if (p[15] != 1) { writeUE(signedCode(SInt8(p[19]))); result = writeUE(signedCode(SInt8(p[20]))); }
    return result;
}
