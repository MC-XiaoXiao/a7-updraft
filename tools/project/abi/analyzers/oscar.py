"""Relocate the 19H422 AppleOscarCPU tail after the selected IOSlaveCPU."""
import json
import struct

from project import ROOT
from project.abi.core import darwin_major
from project.abi.relink import parse_macho_object
from project.abi.spec import SpecResolver


# J96 __text offsets grouped by the encoded increment for one pointer.
# References relative to an already adjusted self (e.g. +0xe0 after a
# pre-indexed store to +0x88) retain their original displacement.
CPU_SITES = {
    8: (  # allocation, deletion and both metaclass registrations
        0x13d24, 0x13d6c, 0x13d9c, 0x16d74,
    ),
    10: (  # 64-bit loads and stores
        0x13edc, 0x13f08, 0x13f1c, 0x13f30, 0x13fa4, 0x13fbc, 0x13fd4, 0x13fe8, 0x14000,
        0x14018, 0x14030, 0x140bc, 0x140d0, 0x140e8, 0x14138, 0x141e0, 0x1429c, 0x14418,
        0x14440, 0x144e8, 0x14504, 0x14520, 0x14548, 0x14570, 0x145a8, 0x145d4, 0x145fc,
        0x14634, 0x14654, 0x14690, 0x146dc, 0x14720, 0x1473c, 0x147f0, 0x14ac0, 0x14ac8,
        0x14ad0, 0x14b40, 0x14bac, 0x14bcc, 0x14bf0, 0x14c10, 0x14c30, 0x14ca8, 0x14d50,
        0x14d70, 0x14d8c, 0x14da8, 0x14dc4, 0x14de0, 0x14dfc, 0x14e18, 0x14e34, 0x14e50,
        0x14ea0, 0x14fa8, 0x14fc0, 0x14fd8, 0x14ff4, 0x1503c, 0x151cc, 0x1523c, 0x15298,
        0x152fc, 0x1535c, 0x15378, 0x15390, 0x153a8, 0x153c4, 0x15434, 0x154b0, 0x154b8,
        0x154e4, 0x155bc, 0x156f4, 0x1571c, 0x15744, 0x15764, 0x157a8, 0x15800, 0x15928,
        0x15938, 0x15970, 0x159a8, 0x159c4, 0x159f0, 0x15a10, 0x15a48, 0x15a80, 0x15ac8,
        0x15ba0, 0x15d10, 0x15d48, 0x15d6c, 0x15fb8, 0x15fd0, 0x15fe4, 0x15ff8, 0x16014,
        0x1602c, 0x16080, 0x160bc, 0x16110, 0x16128, 0x161f4, 0x16200, 0x16240, 0x1625c,
        0x1627c, 0x162fc, 0x16314, 0x16354, 0x164cc, 0x16508, 0x16544, 0x16590, 0x165cc,
        0x1664c, 0x16680, 0x166c4, 0x166c8, 0x166e4, 0x166e8, 0x166ec, 0x16718, 0x16748,
        0x16778, 0x167a0, 0x167c4, 0x16a64, 0x16a7c, 0x16a8c, 0x16aa8, 0x16abc, 0x16b24,
        0x16b98,
    ),
    11: (  # 32-bit loads and stores
        0x13ed0, 0x14084, 0x1443c, 0x1468c, 0x14acc, 0x1511c, 0x151ec, 0x153e4, 0x154c8,
        0x15510, 0x15518, 0x1551c, 0x15524, 0x15528, 0x15530, 0x15554, 0x15568, 0x15570,
        0x157a0, 0x15d84, 0x15fb4, 0x16010, 0x1610c, 0x16258, 0x162f8, 0x16350, 0x16658,
        0x16660, 0x16714, 0x16774, 0x1679c, 0x167c0, 0x1697c, 0x16984, 0x16c80, 0x16c84,
        0x16cc0, 0x16cc8, 0x16cd0,
    ),
    12: (  # 16-bit loads and stores
        0x13ed4, 0x15c54, 0x15f50, 0x15f7c,
    ),
    13: (  # byte loads/stores and ADD
        0x13ec8, 0x141d8, 0x14d6c, 0x154ec, 0x1553c, 0x157e4, 0x1583c, 0x1585c, 0x15960,
        0x15984, 0x159e8, 0x15a78, 0x15a7c, 0x15abc, 0x15b94, 0x15c94, 0x15c9c, 0x15ca0,
        0x15ca8, 0x15cc0, 0x15cd4, 0x15f28, 0x15f80, 0x15f84, 0x16a60, 0x16a88, 0x16a98,
        0x16bd0, 0x16be0, 0x16c10,
    ),
    15: (  # 64-bit pairs, pre-indexed accesses and LDURH
        0x13ecc, 0x13ee0, 0x143c8, 0x14470, 0x144a8, 0x14ca4, 0x14f6c, 0x157f4, 0x15f44,
        0x15fd8, 0x16130, 0x16704, 0x16b00,
    ),
}


def resolve(source, kernel, directory, ctx):
    driver = ROOT / 'drivers/motion/AppleOscar'
    spec = json.loads((driver / 'ABI.json').read_text())
    result = SpecResolver(spec, source, kernel, directory, ctx).run()
    if darwin_major(ctx.image) == 23:
        # IOSlaveCPU::start/free/getWorkLoop own the word at +0x88.
        data = bytearray((driver / 'AppleOscar').read_bytes())
        sections = parse_macho_object(data)['sections']
        text = sections['__TEXT', '__text']['offset']
        for shift, offsets in CPU_SITES.items():
            for offset in offsets:
                word, = struct.unpack_from('<I', data, text + offset)
                struct.pack_into('<I', data, text + offset, word + (1 << shift))

        # Append the new type signature in __const alignment padding.
        # The type view's relocation is against the section start.
        image = ctx.image
        base, length = image.section('com.apple.driver.IOSlaveProcessor', b'__DATA_CONST', b'__kalloc_type')
        parent = ctx.classes['IOSlaveCPU']['instance_size']
        signature, = (struct.unpack('<Q', image.read(pc + 32, 8))[0]
                      for pc in range(base, base + length, 64) if image.word(pc + 44) == parent)
        view = sections['__DATA_CONST', '__kalloc_type']['offset'] + 0x400
        const = sections['__TEXT', '__const']
        start = const['offset']
        old, = struct.unpack_from('<Q', data, view + 32)
        size, = struct.unpack_from('<I', data, view + 44)
        tail = data[start + old + 17:start + old + size // 8 + 1]
        layout = image.read(signature, parent // 8) + tail
        end = const['size']
        data[start + end:start + end + len(layout)] = layout
        struct.pack_into('<Q', data, const['header_offset'] + 40, end + len(layout))
        struct.pack_into('<Q', data, view + 32, end)
        struct.pack_into('<I', data, view + 44, size + parent - 136)
        (directory / 'AppleOscar').write_bytes(data)
        result['generated_sources'] = {'AppleOscar': 'AppleOscar'}
    return result
