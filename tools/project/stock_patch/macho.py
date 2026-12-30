"""Thin ARM64 kernel and embedded Mach-O views. All reported offsets are absolute."""
from dataclasses import dataclass
from functools import cached_property
import hashlib
from pathlib import Path
import plistlib
import struct
from zipfile import ZipFile
import zlib

from project.analysis.kernelcache import decode_plist


def _der(data, pos):
    tag, length = data[pos:pos + 2]
    pos += 2
    if length & 128:
        count = length & 127
        length = int.from_bytes(data[pos:pos + count], 'big')
        pos += count
    return tag, pos, pos + length


def _payload(data):
    _, pos, _ = _der(data, 0)
    _, start, end = _der(data, pos)
    if data[start:end] == b'IMG4':
        _, pos, _ = _der(data, end)
        _, start, end = _der(data, pos)
    if data[start:end] != b'IM4P':
        raise ValueError('expected IM4P or IMG4')
    for _ in range(3):  # type, description, octet string
        tag, start, end = _der(data, end)
    if tag != 4:
        raise ValueError('missing IM4P payload')
    return data[start:end]


def _lzss(data):
    # Apple's ring starts at 4096-18. Keep its history in the output itself.
    checksum, length, size = struct.unpack_from('>III', data, 8)
    stream = data[0x180:0x180 + size]
    out = bytearray(b' ' * 4096)
    pos = 0
    while pos < size:
        flags = stream[pos]
        pos += 1
        for bit in (1, 2, 4, 8, 16, 32, 64, 128):
            if pos == size:
                break
            if flags & bit:
                out.append(stream[pos])
                pos += 1
            else:
                hi = stream[pos + 1]
                index = stream[pos] | ((hi & 240) << 4)
                pos += 2
                count = (hi & 15) + 3
                distance = ((len(out) - 19 - index) & 4095) + 1
                start = len(out) - distance
                if distance < count:
                    out.extend((out[start:] * ((count + distance - 1) // distance))[:count])
                else:
                    out.extend(out[start:start + count])
    del out[:4096]
    if len(out) != length or zlib.adler32(out) != checksum:
        raise ValueError('complzss length or checksum mismatch')
    return bytes(out)


def _lzfse_decompress(data):
    try:
        import lzfse
    except ModuleNotFoundError:
        import sys, sysconfig
        from project import ROOT
        site = sysconfig.get_path('purelib', vars={'base': str(ROOT / 'tools/venv/coreui')})
        if site not in sys.path:
            sys.path.append(site)
        import lzfse
    return lzfse.decompress(data)


def _unwrap_fat_arm64(data):
    if data[:4] == b'\xca\xfe\xba\xbe':
        count, = struct.unpack_from('>I', data, 4)
        for index in range(count):
            cpu, _, off, size, _ = struct.unpack_from('>IIIII', data, 8 + index * 20)
            if cpu == 0x100000c:
                return data[off:off + size]
    return data


def unpack(data):
    if data.startswith(b'0'):
        data = _payload(data)
    if data.startswith(b'complzss'):
        data = _lzss(data)
    elif data.startswith((b'bvxn', b'bvx2', b'bvx1', b'bvx-')):
        data = _lzfse_decompress(data)
    data = _unwrap_fat_arm64(data)
    if not data.startswith(b'\xcf\xfa\xed\xfe'):
        raise ValueError('expected a raw or compressed arm64 kernelcache')
    return data


def load(path, mother_board=None):
    path = Path(path)
    if path.suffix.lower() != '.ipsw':
        return unpack(path.read_bytes())
    if mother_board is None:
        from project.build.releases import ios_profile
        mother_board = ios_profile()['mother_board']
    with ZipFile(path) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        for item in manifest['BuildIdentities']:
            if item['Info']['DeviceClass'].lower() == mother_board.lower():
                return unpack(archive.read(item['Manifest']['KernelCache']['Info']['Path']))
    raise ValueError(f'IPSW has no identity for {mother_board}')


def wrap_im4p(data):
    """Literal LZSS blocks in an unsigned kernel IM4P."""
    def tlv(tag, value):
        n = len(value)
        width = (n.bit_length() + 7) // 8
        size = bytes([n]) if n < 128 else bytes([128 + width]) + n.to_bytes(width, 'big')
        return bytes([tag]) + size + value

    stream = bytearray()
    for pos in range(0, len(data), 8):
        stream.append(255)
        stream.extend(data[pos:pos + 8])
    header = b'complzss' + struct.pack('>III', zlib.adler32(data), len(data), len(stream))
    return tlv(48, tlv(22, b'IM4P') + tlv(22, b'krnl') + tlv(22, b'KernelCache') +
               tlv(4, header.ljust(0x180, b'\0') + stream))


def u32(data, off):
    return struct.unpack_from('<I', data, off)[0]


def words(*values):
    return struct.pack(f'<{len(values)}I', *values)


def _name(raw):
    return raw.rstrip(b'\0').decode()


@dataclass(frozen=True)
class Section:
    name: str
    segment: str
    vm: int
    size: int
    off: int
    flags: int


@dataclass(frozen=True)
class Segment:
    name: str
    vm: int
    vmsize: int
    off: int
    size: int
    prot: int
    sections: tuple[Section, ...]


class MachO:
    def __init__(self, data, base=0, outer=None, *, standalone_kext=False):
        self.data, self.base, self.outer = data, base, outer
        self.header = struct.unpack_from('<8I', data, base)
        if self.header[:2] != (0xfeedfacf, 0x100000c) or self.header[3] != (11 if outer or standalone_kext else 2):
            raise ValueError(f'invalid arm64 Mach-O at {base:#x}')
        self.commands, self.segments = [], {}
        self.symtab = self.dysymtab = self.entry = self.uuid = None
        pos = base + 32
        end = pos + self.header[5]
        if end > len(data):
            raise ValueError('load commands outside file')
        for _ in range(self.header[4]):
            cmd, size = struct.unpack_from('<II', data, pos)
            if size < 8 or size % 8 or pos + size > end:
                raise ValueError(f'invalid load command at {pos:#x}')
            self.commands.append((cmd, pos, size))
            if cmd == 0x19:
                s = struct.unpack_from('<II16sQQQQiiII', data, pos)
                name = _name(s[2])
                if name in self.segments or size != 72 + 80 * s[9]:
                    raise ValueError(f'duplicate or malformed segment {name}')
                sections = []
                for at in range(pos + 72, pos + size, 80):
                    x = struct.unpack_from('<16s16sQQIIIIIIII', data, at)
                    off = outer.va_to_off(x[2]) if outer and x[3] and x[8] & 255 not in (1, 12, 18) else x[4]
                    sections.append(Section(_name(x[0]), _name(x[1]), x[2], x[3], off, x[8]))
                off = outer.va_to_off(s[3]) if outer and s[6] and s[3] else (base + s[5] if outer else s[5])
                self.segments[name] = Segment(name, s[3], s[4], off, s[6], s[8], tuple(sections))
            elif cmd == 5:
                if size != 288 or struct.unpack_from('<II', data, pos + 8) != (6, 68):
                    raise ValueError('invalid ARM_THREAD_STATE64')
                self.entry = struct.unpack_from('<Q', data, pos + 272)[0]
            elif cmd == 2:
                self.symtab = struct.unpack_from('<4I', data, pos + 8)
            elif cmd == 11:
                self.dysymtab = struct.unpack_from('<18I', data, pos + 8)
            elif cmd == 27:
                self.uuid = data[pos + 8:pos + 24].hex()
            pos += size
        if pos != end:
            raise ValueError('load command count mismatch')

    def va_to_off(self, va, length=1):
        for seg in self.segments.values():
            if 0 <= va - seg.vm <= seg.size - length:
                return seg.off + va - seg.vm
        raise ValueError(f'VA {va:#x} is not file backed')

    def off_to_va(self, off):
        for seg in self.segments.values():
            if 0 <= off - seg.off < seg.size:
                return seg.vm + off - seg.off
        raise ValueError(f'unmapped file offset {off:#x}')

    @cached_property
    def mother_id(self):
        # Two caches can share the XNU LC_UUID and have different prelinked drivers.
        return hashlib.sha256(self.data).hexdigest()[:24]

    @cached_property
    def symbols(self):
        start, count, strings, length = self.symtab
        result = {}
        for i in range(count):
            idx, kind, _, _, value = struct.unpack_from('<IBBHQ', self.data, start + 16 * i)
            if kind & 1 and not kind & 0xe0 and value:
                end = self.data.index(b'\0', strings + idx, strings + length)
                result[self.data[strings + idx:end].decode()] = value
        return result

    @cached_property
    def kexts(self):
        info = next(s for s in self.segments['__PRELINK_INFO'].sections if s.name == '__info')
        return decode_plist(self.data[info.off:info.off + info.size])['_PrelinkInfoDictionary']

    def embedded(self, bundle):
        record = next(k for k in self.kexts if k['CFBundleIdentifier'] == bundle)
        return MachO(self.data, self.va_to_off(record['_PrelinkExecutableLoadAddr']), self)

    @property
    def vm_span(self):
        ranges = [s for s in self.segments.values() if s.vmsize]
        return max(s.vm + s.vmsize for s in ranges) - min(s.vm for s in ranges)


def signed(value, bits):
    return (value ^ (1 << (bits - 1))) - (1 << (bits - 1))


def branch_target(pc, word):
    if word & 0x7c000000 == 0x14000000:
        return pc + 4 * signed(word & 0x3ffffff, 26)
    if word & 0xff000010 == 0x54000000:
        return pc + 4 * signed(word >> 5 & 0x7ffff, 19)


def branch(pc, target, *, link=False, cond=None):
    delta = (target - pc) // 4
    bits = 26 if cond is None else 19
    if (target - pc) % 4 or not -(1 << (bits - 1)) <= delta < 1 << (bits - 1):
        raise ValueError('unaligned or out-of-range branch')
    if cond is not None:
        return 0x54000000 | (delta & 0x7ffff) << 5 | cond
    return (0x94000000 if link else 0x14000000) | (delta & 0x3ffffff)


def adrp_add(pc, page, add):
    reg = page & 31
    if page & 0x9f000000 != 0x90000000 or add & 0xffc003ff != 0x91000000 | reg << 5 | reg:
        return None
    imm = (page >> 5 & 0x7ffff) << 2 | (page >> 29 & 3)
    return (pc & ~4095) + (signed(imm, 21) << 12) + (add >> 10 & 4095)


def encode_adrp_add(pc, target, reg):
    pages = (target >> 12) - (pc >> 12)
    return (0x90000000 | (pages & 3) << 29 | (pages >> 2 & 0x7ffff) << 5 | reg,
            0x91000000 | (target & 4095) << 10 | reg << 5 | reg)


def movwide(reg, value, shift=0, *, keep=False, wide=True):
    return (0x52800000 | wide << 31 | keep << 29 | (shift // 16) << 21 | value << 5 | reg)


def decode_movwide(word):
    if word & 0x5f800000 == 0x52800000:
        return word & 31, word >> 5 & 0xffff, (word >> 21 & 3) * 16, bool(word & (1 << 29))


def orr_mask(word):
    if word & 0x7f800000 != 0x32000000:
        return None
    s, r = word >> 10 & 63, word >> 16 & 63
    width = 1 << (((word >> 22 & 1) << 6 | (63 ^ s)).bit_length() - 1)
    r %= width
    value = (1 << (s % width + 1)) - 1
    value = (value >> r | value << (width - r)) & ((1 << width) - 1)
    return sum(value << n for n in range(0, 64 if word >> 31 else 32, width))


def orr_imm(reg, mask, source=None):
    source = reg if source is None else source
    for width in (2, 4, 8, 16, 32, 64):
        bits = (mask & ((1 << width) - 1)).bit_count()
        if not 0 < bits < width:
            continue
        for r in range(width):
            s = (-2 * width | (bits - 1)) & 63
            word = 0xb2000000 | (width == 64) << 22 | r << 16 | s << 10 | source << 5 | reg
            if orr_mask(word) == mask:
                return word
    raise ValueError(f'not an ARM64 logical immediate: {mask:#x}')


def sysreg(word):
    if word & 0xffd00000 == 0xd5100000:
        return (word >> 19 & 3, word >> 16 & 7, word >> 12 & 15, word >> 8 & 15,
                word >> 5 & 7), word & 31, bool(word & (1 << 21))
