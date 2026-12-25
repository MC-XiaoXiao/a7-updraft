"""Shared Mach-O / ARM64 / IOKit C++ introspection primitives."""
from __future__ import annotations

from dataclasses import dataclass
import hashlib
import json
from pathlib import Path
import struct
import subprocess

from project import ROOT
from project.analysis.kernelcache import inspect
from project.build.releases import ios_abi_major


def validate_inherited_overrides(base: dict, parent: dict, declared: set[int]) -> None:
    """A matching slot count alone does not preserve inherited native behavior."""
    changed = {i for i, (a, b) in enumerate(zip(base['slots'], parent['slots']))
               if a != b and i not in (0, 1, 7)}  # Structors and getMetaClass.
    if changed != declared:
        raise ValueError(f"{base['name']} inherited overrides differ: "
                         f"native {sorted(changed)}, declared {sorted(declared)}")


def inspect_classes(image: Path, kernel: Path, directory: Path) -> dict:
    directory.mkdir(parents=True, exist_ok=True)
    inspector = ROOT / "build/host/kernelcache_patcher/kernelcache_patcher"
    identity = {"image": hashlib.sha256(image.read_bytes()).hexdigest(),
                "kernel": hashlib.sha256(kernel.read_bytes()).hexdigest(),
                "inspector": hashlib.sha256(inspector.read_bytes()).hexdigest()}
    cache, stamp = directory / "provider-abi.json", directory / "provider-abi-source.json"
    if not cache.exists() or not stamp.exists() or json.loads(stamp.read_text()) != identity:
        with (directory / "provider-abi.log").open("w") as log:
            subprocess.run([str(inspector),
                            "inspect-abi", str(kernel), str(image), str(cache)],
                           stdout=log, stderr=subprocess.STDOUT, check=True)
        stamp.write_text(json.dumps(identity, indent=2) + "\n")
    return json.loads(cache.read_text())


class ProviderImage:
    def __init__(self, path: Path, *, required_ios_abi: int | None = None):
        metadata, kexts = inspect(path)
        self.darwin_version = metadata["darwin_version"]
        if required_ios_abi is not None and ios_abi_major(self.darwin_version) != required_ios_abi:
            raise ValueError(f"provider requires iOS {required_ios_abi} ABI, found {self.darwin_version}")
        self.data = path.read_bytes()
        self.segments = metadata["segments"]
        self.kexts = {k["CFBundleIdentifier"]: k for k in kexts}

    def read(self, address: int, length: int) -> bytes:
        for segment in self.segments:
            delta = address - int(segment["vmaddr"], 0)
            if 0 <= delta and length <= segment["filesize"] - delta:
                offset = segment["fileoff"] + delta
                return self.data[offset:offset + length]
        raise ValueError(f"provider address is not file backed: {address:#x}+{length:#x}")

    def word(self, address: int) -> int:
        return struct.unpack("<I", self.read(address, 4))[0]

    def kext_header(self, identifier):
        entry = self.kexts[identifier]
        if '_PrelinkExecutableLoadAddr' in entry:
            return entry['_PrelinkExecutableLoadAddr']
        # Compact prelink metadata indexes the native __kmod_start pointer table.
        from project.dyld.image import commands
        for at, kind, _ in commands(self.data):
            if kind != 0x19:
                continue
            for index in range(struct.unpack_from('<I', self.data, at + 64)[0]):
                section = at + 72 + 80 * index
                if self.data[section:section + 16].rstrip(b'\0') == b'__kmod_start':
                    address, = struct.unpack_from('<Q', self.data, section + 32)
                    value, = struct.unpack('<Q', self.read(address + 8 * entry['ModuleIndex'], 8))
                    return value & 0xffffffffffff | 0xffff000000000000
        raise ValueError(f'{identifier} has no prelink executable header')

    def kext_segments(self, identifier):
        """Yield segment commands and sections from this embedded Mach-O."""
        header = self.kext_header(identifier)
        position = header + 32
        for _ in range(self.word(header + 16)):
            command, size = struct.unpack("<II", self.read(position, 8))
            if command == 0x19:
                segment = list(struct.unpack("<II16sQQQQiiII", self.read(position, 72)))
                sections = [list(struct.unpack("<16s16sQQ", self.read(position + 72 + 80 * index, 48)))
                            for index in range(segment[9])]
                if '_PrelinkExecutableLoadAddr' not in self.kexts[identifier]:
                    segment[3] = segment[3] & 0xffffffffffff | 0xffff000000000000
                    for section in sections:
                        section[2] = section[2] & 0xffffffffffff | 0xffff000000000000
                yield tuple(segment), [tuple(section) for section in sections]
            position += size

    def section(self, identifier: str, segment_name: bytes, section_name: bytes) -> tuple[int, int]:
        for _, sections in self.kext_segments(identifier):
            for name, segment, address, length in sections:
                if segment.rstrip(b"\0") == segment_name and name.rstrip(b"\0") == section_name:
                    return address, length
        raise ValueError(f"{identifier} has no {segment_name.decode()},{section_name.decode()} section")

    def regions(self, identifier: str) -> tuple[list[tuple[int, int]], list[tuple[int, int]]]:
        executable, stubs = [], []
        for segment, sections in self.kext_segments(identifier):
            if segment[8] & 4:
                executable.append((segment[3], segment[6]))
            stubs.extend((address, length) for name, _, address, length in sections
                         if name.rstrip(b"\0") == b"__stubs")
        return executable, stubs


def logical_immediate(word: int) -> int | None:
    """ARM DecodeBitMasks with immediate=TRUE, for logical immediates."""
    width = 64 if word >> 31 else 32
    n, immr, imms = word >> 22 & 1, word >> 16 & 63, word >> 10 & 63
    length = ((n << 6) | (~imms & 63)).bit_length() - 1
    if length < 1 or (width == 32 and n):
        return None
    size = 1 << length
    s, r = imms & (size - 1), immr & (size - 1)
    if s == size - 1:
        return None
    ones = (1 << (s + 1)) - 1
    element = ((ones >> r) | (ones << (size - r))) & ((1 << size) - 1)
    return element * (((1 << width) - 1) // ((1 << size) - 1))


def canonical_mov(word: int) -> int:
    """Normalize ORR Rd, ZR, #imm when one MOVZ can materialize the same value."""
    if word & 0x7f8003e0 == 0x320003e0:
        value = logical_immediate(word)
        if value is not None:
            for shift in range(0, 64 if word >> 31 else 32, 16):
                if not value & ~(0xffff << shift):
                    return (word & 0x8000001f) | 0x52800000 | (shift << 17) | (value >> shift) << 5
    return word


def canonical_moves(code: bytes) -> bytes:
    return b''.join(struct.pack('<I', canonical_mov(w)) for w, in struct.iter_unpack('<I', code))


def canonical_call_args(code: bytes) -> bytes:
    """Normalize independent W1-immediate and X0-receiver moves in call fingerprints."""
    words = [canonical_mov(w) for w, in struct.iter_unpack('<I', code)]
    for j in range(1, len(words)):
        if words[j - 1] & 0xffe0001f == 0x52800001 and words[j] in (0xaa1303e0, 0xaa1403e0):
            words[j - 1], words[j] = words[j], words[j - 1]
    return struct.pack(f'<{len(words)}I', *words)


def match_instructions(regions: list[tuple[int, bytes]], fingerprint: str) -> list[int]:
    """Keep frame, dispatch and field operands while ignoring relocated immediates."""
    words = []
    for item in fingerprint.split():
        value, _, mask = item.partition('/')
        words.append((int(value, 16), int(mask, 16) if mask else 0xffffffff))
    anchor_index, anchor_word = next((index, value) for index, (value, mask)
                                     in enumerate(words) if mask == 0xffffffff)
    anchor = struct.pack('<I', anchor_word)
    result = []
    for start, data in regions:
        hit = data.find(anchor)
        while hit >= 0:
            offset = hit - 4 * anchor_index
            if (offset >= 0 and (start + offset) % 4 == 0 and offset + 4 * len(words) <= len(data)
                    and all(struct.unpack_from('<I', data, offset + 4 * index)[0] & mask == value
                            for index, (value, mask) in enumerate(words))):
                result.append(start + offset)
            hit = data.find(anchor, hit + 1)
    return result


def match_text(image, pattern: bytes) -> list[int]:
    text = next(section for section in image.sections if section['name'] == '__text')
    base = text['address']
    code = image.read(base, text['size'])
    matches = []
    offset = code.find(pattern)
    while offset >= 0:
        if (base + offset) % 4 == 0:
            matches.append(base + offset)
        offset = code.find(pattern, offset + 1)
    return matches


def branch_target(address: int, word: int) -> int:
    delta = word & 0x3ffffff
    if delta & 0x2000000:
        delta -= 0x4000000
    return address + 4 * delta


def adrp_target(address: int, word: int) -> int:
    delta = (word >> 29 & 3) | (word >> 5 & 0x7ffff) << 2
    if delta & 0x100000:
        delta -= 0x200000
    return (address & ~4095) + 4096 * delta


@dataclass
class ProviderContext:
    source: Path
    kernel: Path
    directory: Path
    image: ProviderImage
    abi: dict
    classes: dict[str, dict]
    exports: dict[str, int]

    @classmethod
    def load(cls, source: Path, kernel: Path, directory: Path) -> ProviderContext:
        image = ProviderImage(source)
        abi = inspect_classes(source, kernel, directory)
        classes = {row['name']: row for row in abi['classes']}
        return cls(source, kernel, directory, image, abi, classes, abi['symbols'])


def words(image, address, limit=4096):
    result = []
    end = min((a for a in getattr(image, "function_starts", []) if a > address), default=address + limit)
    end = min(end, address + limit)
    for position in range(address, end, 4):
        word = image.word(position)
        result.append((position, word))
        if (word == 0xd65f03c0 or word & 0xfffffc1f == 0xd61f0000
                or word & 0xfc000000 == 0x14000000 and not address <= branch_target(position, word) < end):
            return result
    if not (result and end < address + limit):
        raise ValueError(f"ABI: unterminated function at {address:#x}")
    return result


def resolve(image, address):
    for _ in range(8):
        first, second, third = struct.unpack("<3I", image.read(address, 12))
        if first & 0xfc000000 == 0x14000000:
            address = branch_target(address, first)
        elif (first & 0x9f00001f == 0x90000010 and second & 0xffc003ff == 0xf9400210
              and third == 0xd61f0200):
            cell = adrp_target(address, first) + (second >> 10 & 4095) * 8
            address = struct.unpack("<Q", image.read(cell, 8))[0]
        else:
            return address
    raise ValueError("ApplePMGR ABI: cyclic import thunk")


def calls(image, address, *, end=None):
    registers, result = {}, []
    if end is None:
        code = words(image, address)
    else:
        if not (address < end <= address + 131072 and (end - address) % 4 == 0 and end in image.function_starts):
            raise ValueError("ABI: explicit call-graph extent is not a known function boundary")
        code = [(p, image.word(p)) for p in range(address, end, 4)]
    for position, word in code:
        rd = word & 31
        if word & 0x7f8003e0 == 0x320003e0:
            registers[rd] = logical_immediate(word)
        elif word & 0x7f800000 in (0x52800000, 0x72800000):
            shift = (word >> 21 & 3) * 16
            immediate = (word >> 5 & 65535) << shift
            registers[rd] = (immediate if word & 0x7f800000 == 0x52800000 else
                             ((registers.get(rd) or 0) & ~(65535 << shift)) | immediate)
        elif word & 0x7fe0ffe0 == 0x2a0003e0:
            source = word >> 16 & 31
            registers[rd] = 0 if source == 31 else registers.get(source)
        elif word & 0x9f000000 == 0x90000000:
            registers[rd] = adrp_target(position, word)
        elif word & 0xffc00000 == 0x91000000:
            value = registers.get(word >> 5 & 31)
            registers[rd] = None if value is None else value + (word >> 10 & 4095)
        elif word & 0xffc00000 == 0xf9400000:
            value = registers.get(word >> 5 & 31)
            try:
                registers[rd] = None if value is None else struct.unpack("<Q", image.read(value + (word >> 10 & 4095) * 8, 8))[0]
            except ValueError:
                registers[rd] = None
        elif word & 0xfc000000 == 0x94000000 or (word & 0xfc000000 == 0x14000000 and position == code[-1][0]):
            result.append((position, resolve(image, branch_target(position, word)), dict(registers)))
            for reg in range(19):
                registers.pop(reg, None)
        elif word & 0xfffffc1f == 0xd63f0000:
            value = registers.get(word >> 5 & 31)
            if value is not None:
                result.append((position, resolve(image, value), dict(registers)))
            for reg in range(19):
                registers.pop(reg, None)
        elif word == 0xd65f03c0:
            for reg in range(19):
                registers.pop(reg, None)
    return result


follow_stub = resolve


def constructor(image: ProviderImage, regions: list[tuple[int, int]], vtable: int) -> tuple[int, int]:
    """A native C2 vptr store followed by its tail-call D2; C1 duplicates excluded."""
    found = []
    for start, size in regions:
        for p in range(start, start + size - 36, 4):
            w = struct.unpack('<9I', image.read(p, 36))
            if (w[0:2] != (0xa9bf7bfd, 0x910003fd) or w[2] & 0xfc000000 != 0x94000000
                    or w[3] & 0x9f00001f != 0x90000008 or w[4] & 0xffc003ff != 0x91000108
                    or w[5:8] != (0xf9000008, 0xa8c17bfd, 0xd65f03c0)
                    or w[8] & 0xfc000000 != 0x14000000):
                continue
            if adrp_target(p + 12, w[3]) + (w[4] >> 10 & 4095) == vtable + 16:
                found.append((p, p + 32))
    if not found:
        return stack_frame_lifecycle(image, regions, vtable)
    if len(found) != 1:
        raise ValueError('display ABI: native constructor/destructor pair absent or ambiguous')
    return found[0]


def stack_frame_lifecycle(image, regions, vtable):
    # C2 materializes the address point, calls the parent and installs
    # the saved vptr. A forwarding C1, when present, calls C2 directly.
    hits = []
    for base, size in regions:
        words = [w for w, in struct.iter_unpack('<I', image.read(base, size))]
        for j, page in enumerate(words):
            if page & 0x9f000000 != 0x90000000 or adrp_target(base+4*j, page) != vtable & ~4095:
                continue
            add, adjust = words[j+1:j+3]
            if (add & 0xffffffe0 != 0x91000000 | (vtable & 4095) << 10 | (page & 31) << 5
                    or adjust & 0xffffffe0 != 0x91004000 | (add & 31) << 5):
                continue
            start = next(k for k in range(j, -1, -1) if words[k] & 0xffc003ff == 0xd10003ff)
            end = words.index(0xd65f03c0, j)
            if sum(w >> 26 == 0x25 for w in words[j:end]) != 1:
                continue
            ctor = base + start*4
            following = end + 1
            call, = (k for k in range(following, words.index(0xd65f03c0, following))
                     if words[k] >> 26 == 0x25)
            if branch_target(base + call*4, words[call]) == ctor:
                following = words.index(0xd65f03c0, following) + 1
            hits.append((ctor, base + following*4))
    if len(hits) != 1:
        raise ValueError('display ABI: native stack-frame constructor/destructor pair absent or ambiguous')
    return hits[0]


def page_operand(page: int, use: int, pc: int) -> int | None:
    """Decode an adjacent ADRP+ADD or ADRP+LDR/STR reference to a global."""
    if (page & 0x9f000000) != 0x90000000 or (page & 31) != ((use >> 5) & 31):
        return None
    offset = (use >> 10) & 4095
    if (use & 0xffc00000) == 0x91000000:
        return adrp_target(pc, page) + offset
    if (use & 0x3b000000) == 0x39000000:
        return adrp_target(pc, page) + (offset << (use >> 30))
    return None


def instruction_pattern(code: bytes) -> bytes:
    """Mask PC-relative operands while retaining opcodes and registers."""
    result = bytearray()
    previous = 0
    for (word,) in struct.iter_unpack('<I', code):
        if (word & 0x1f000000) == 0x10000000:
            masked = word & 0x9f00001f
        elif (word & 0x7c000000) == 0x14000000:
            masked = word & 0xfc000000
        elif page_operand(previous, word, 0) is not None:
            masked = word & ~(4095 << 10)
        else:
            masked = canonical_mov(word)
        result.extend(struct.pack('<I', masked))
        previous = word
    return bytes(result)


def macho_segments(data: bytes) -> dict[str, tuple[int, int, int, int]]:
    header = struct.unpack_from('<8I', data)
    position, result = 32, {}
    for _ in range(header[4]):
        command, length = struct.unpack_from('<II', data, position)
        if command == 0x19:
            s = struct.unpack_from('<II16sQQQQiiII', data, position)
            result[s[2].rstrip(b'\0').decode()] = (s[3], s[4], s[5], s[6])
        position += length
    return result


class MachOFile:
    """Read linked Mach-O symbols and segment coordinates."""
    def __init__(self, path: Path):
        self.data = path.read_bytes()
        self.segments = macho_segments(self.data)
        self.symbols = {}
        header = struct.unpack_from('<8I', self.data)
        position = 32
        for _ in range(header[4]):
            command, length = struct.unpack_from('<II', self.data, position)
            if command == 2:
                _, _, offset, count, strings, _ = struct.unpack_from('<6I', self.data, position)
                for i in range(count):
                    name, kind, _, _, address = struct.unpack_from('<IBBHQ', self.data, offset + 16 * i)
                    if kind & 0xe in (0xe, 2) and not kind & 0xe0:
                        end = self.data.index(b'\0', strings + name)
                        self.symbols[self.data[strings + name:end].decode()] = address
            position += length


def packed_segments(image: ProviderImage, identifier: str) -> dict[str, tuple[int, int, int, int]]:
    address = image.kexts[identifier]['_PrelinkExecutableLoadAddr']
    size = struct.unpack('<8I', image.read(address, 32))[5]
    return macho_segments(image.read(address, 32 + size))


def relocated_symbol(image: ProviderImage, original: MachOFile, identifier: str, name: str) -> int:
    value = original.symbols[name]
    target = packed_segments(image, identifier)
    segment = next(n for n, (a, size, _, _) in original.segments.items() if a <= value < a + size)
    return value - original.segments[segment][0] + target[segment][0]


def relocated_native(source: ProviderImage, packed: ProviderImage, address: int) -> int:
    for identifier, kext in source.kexts.items():
        if '_PrelinkExecutableLoadAddr' not in kext:
            continue
        for name, (start, size, _, _) in packed_segments(source, identifier).items():
            if start <= address < start + size:
                return address - start + packed_segments(packed, identifier)[name][0]
    # A kernel reference uses the same symbol name in the local XNU image.
    raise ValueError(f'address {address:#x} is not in a native Kext')


def darwin_major(image: ProviderImage) -> int:
    return int(image.darwin_version.split()[3].split('.')[0])


def require_arm64(image: ProviderImage) -> None:
    if struct.unpack_from('<II', image.data, 4) != (0x0100000c, 0):
        raise ValueError('target provider must be an arm64 kernelcache')


__all__ = [
    'MachOFile',
    'ProviderContext',
    'ProviderImage',
    'adrp_target',
    'branch_target',
    'calls',
    'canonical_call_args',
    'canonical_mov',
    'canonical_moves',
    'constructor',
    'darwin_major',
    'follow_stub',
    'inspect_classes',
    'instruction_pattern',
    'logical_immediate',
    'macho_segments',
    'match_instructions',
    'match_text',
    'packed_segments',
    'page_operand',
    'relocated_native',
    'relocated_symbol',
    'require_arm64',
    'resolve',
    'stack_frame_lifecycle',
    'validate_inherited_overrides',
    'words',
]
