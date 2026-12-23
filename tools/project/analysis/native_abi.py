"""Recover named provider bindings from the selected cache, without address pins."""
from __future__ import annotations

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


def soc_tuner_bindings(image: Path, kernel: Path, directory: Path) -> dict:
    abi = inspect_classes(image, kernel, directory)
    classes = {c["name"]: c for c in abi["classes"]}
    base = classes["AppleSOCTuner"]
    inherited = classes[base["super"]]
    tail = base["slots"][len(inherited["slots"]):]
    native = ProviderImage(image)
    extra_hooks = len(tail) == 7
    if len(tail) != 5 and not (extra_hooks and all(native.word(pc) == 0xd65f03c0
                                                   for pc in tail[4:-1])):
        raise ValueError("selected AppleSOCTuner private hook layout differs")
    if native.read(tail[-1], 8) != struct.pack("<2I", 0x2a0103e0, 0xd65f03c0):
        raise ValueError("selected AppleSOCTuner MCC name getter differs")
    identifier = "com.apple.driver.AppleT7000SOCTuner"
    executable, stubs = native.regions(identifier)
    inside = lambda address, ranges: any(start <= address < start + size for start, size in ranges)
    candidates = [c for c in classes.values() if c["super"] == "AppleSOCTuner"
                  and c["slots"][len(inherited["slots"]) + 1] != tail[1]]
    recovered = []
    for candidate in candidates:
        address = candidate["slots"][len(inherited["slots"]) + 1]
        if not inside(address, executable):
            continue
        calls = []
        for position in range(address, address + 4096, 4):
            word = native.word(position)
            if word == 0xd65f03c0:
                break
            if word & 0xfc000000 == 0x94000000:
                target = branch_target(position, word)
                if inside(target, executable) and not inside(target, stubs):
                    calls.append(target)
        helpers = list(dict.fromkeys(calls))
        if len(helpers) != 4 or [helpers.index(c) for c in calls] != [0, 1, 0, 2, 2, 3]:
            continue
        # Device count must be a field getter. The device-state helper must
        # delegate to its retained provider. No guessed nearest functions.
        if native.word(helpers[0]) & 0xffc003ff != 0xb9400000 or native.word(helpers[0] + 4) != 0xd65f03c0:
            continue
        if native.word(helpers[1]) & 0xffc003ff != 0xf9400000 or native.word(helpers[1] + 4) & 0xfc000000 != 0x14000000:
            continue
        recovered.append(helpers)
    if not recovered or any(value != recovered[0] for value in recovered):
        raise ValueError("stock SoC tuner helper call graph is absent or ambiguous")
    names = ("device_count", "set_device_state", "set_fb_cache", "set_mcc_config")
    symbols = {"_n51_tuner_" + name: address for name, address in zip(names, recovered[0])}
    if extra_hooks:
        for index, address in enumerate(tail[4:-1]):
            symbols[f"__ZN13AppleSOCTuner11nativeHook{index}Ev"] = address
    # The declaration retains these native IOService overrides. Bind every
    # inherited implementation so the source vtable cannot fall back to the
    # IOService body merely because the provider stripped its method name.
    overrides = (
        ('12updateReportEP19IOReportChannelListjPvS2_', '12updateReportEP19IOReportChannelListjPvS2_'),
        ('15configureReportEP19IOReportChannelListjPvS2_', '15configureReportEP19IOReportChannelListjPvS2_'),
        ('5startEPS_', '5startEP9IOService'),
        ('4stopEPS_', '4stopEP9IOService'),
        ('20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_', '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'),
        ('7messageEjPS_Pv', '7messageEjP9IOServicePv'),
    )
    declared = set()
    for original, local in overrides:
        slot = inherited['slots'].index(abi['symbols']['__ZN9IOService' + original])
        declared.add(slot)
        symbols['__ZN13AppleSOCTuner' + local] = base['slots'][slot]
    validate_inherited_overrides(base, inherited, declared)
    # Recover the abstract base constructor by its vtable materialization.
    vtable = abi["symbols"]["__ZTV13AppleSOCTuner"] + 16
    constructors = []
    for start, length in executable:
        for position in range(start + 12, start + length - 20, 4):
            words = struct.unpack("<6I", native.read(position - 4, 24))
            call, page, add, store, restore, ret = words
            if (call & 0xfc000000 != 0x94000000 or page & 0x9f00001f != 0x90000008
                    or add & 0xffc003ff != 0x91000108 or store != 0xf9000008
                    or restore != 0xa8c17bfd or ret != 0xd65f03c0):
                continue
            if adrp_target(position, page) + (add >> 10 & 4095) != vtable:
                continue
            begin = position - 12
            if native.word(begin) == 0xa9bf7bfd and native.word(begin + 4) == 0x910003fd:
                constructors.append((begin, position + 20))
    if len(constructors) != 1:
        raise ValueError("AppleSOCTuner abstract constructor could not be recovered uniquely")
    constructor, destructor = constructors[0]
    if native.word(destructor) & 0xfc000000 != 0x14000000:
        raise ValueError("AppleSOCTuner abstract destructor does not match its tail-call contract")
    symbols["__ZN13AppleSOCTunerC2EPK11OSMetaClass"] = constructor
    symbols["__ZN13AppleSOCTunerD2Ev"] = destructor
    directory.mkdir(parents=True, exist_ok=True)
    (directory / "NativePlatformLayout.h").write_text(
        "/* Generated from the selected provider's OSMetaClass. */\n#pragma once\n"
        f"#define NATIVE_TUNER_EXTRA_HOOKS {int(extra_hooks)}\n"
        f"#define NATIVE_IO_SERVICE_SIZE {inherited['instance_size']}\n"
        f"#define NATIVE_APPLE_SOC_TUNER_SIZE {base['instance_size']}\n")
    (directory / "native-symbols.txt").write_text("\n".join(f"{address:x},{name}" for name, address in symbols.items()) + "\n")
    record = {"provider": str(image.resolve()), "provider_sha256": hashlib.sha256(native.data).hexdigest(),
              "class": "AppleSOCTuner", "super": base["super"], "size": base["instance_size"],
              "virtual_count": len(base["slots"]), "super_virtual_count": len(inherited["slots"]),
              "evidence": "OSMetaClass size, subclass helper call graph and constructor vtable materialization",
              "symbols": {name: hex(address) for name, address in symbols.items()}}
    (directory / "native-bindings.json").write_text(json.dumps(record, indent=2) + "\n")
    return record
