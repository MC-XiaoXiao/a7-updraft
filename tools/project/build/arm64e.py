"""Translate arm64e Mach-O userspace binaries to ARMv8.0-compatible arm64."""
from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import Path
import struct

from project.build.binary_patch import extract_entitlements_xml, sign

MH_MAGIC_64 = 0xFEEDFACF
FAT_MAGIC = 0xCAFEBABE
FAT_CIGAM = 0xBEBAFECA
FAT_MAGIC_64 = 0xCAFEBABF
FAT_CIGAM_64 = 0xBFBAFECA

CPU_TYPE_ARM64 = 0x0100000C
CPU_SUBTYPE_MASK = 0x00FFFFFF
CPU_SUBTYPE_ARM64_ALL = 0
CPU_SUBTYPE_ARM64E = 2

LC_SEGMENT_64 = 0x19
LC_CODE_SIGNATURE = 0x1D
LC_DYLD_CHAINED_FIXUPS = 0x80000034

S_ATTR_PURE_INSTRUCTIONS = 0x80000000
S_ATTR_SOME_INSTRUCTIONS = 0x00000400

DYLD_CHAINED_PTR_ARM64E = 1
DYLD_CHAINED_PTR_64 = 2
DYLD_CHAINED_PTR_64_OFFSET = 6
DYLD_CHAINED_PTR_ARM64E_USERLAND = 7
DYLD_CHAINED_PTR_ARM64E_USERLAND24 = 12
DYLD_CHAINED_PTR_START_NONE = 0xFFFF
DYLD_CHAINED_PTR_START_MULTI = 0x8000

INSN_NOP = 0xD503201F
INSN_RET = 0xD65F03C0
INSN_ERET = 0xD69F03E0

_HINT_PAC_EXACT = frozenset((
    0xD50320FF,  # xpaclri
    0xD503211F,  # pacia1716
    0xD503215F,  # pacib1716
    0xD503219F,  # autia1716
    0xD50321DF,  # autib1716
))


@dataclass
class TranslationReport:
    path: str = ''
    action: str = 'unchanged'
    source_arch: str = ''
    pac_rewrites: int = 0
    pacga_rewrites: int = 0
    chained_fixups: int = 0
    isa_notes: dict[str, int] = field(default_factory=dict)


def is_macho(data: bytes) -> bool:
    if len(data) < 8:
        return False
    magic, = struct.unpack_from('<I', data, 0)
    return magic in (MH_MAGIC_64, FAT_MAGIC, FAT_CIGAM, FAT_MAGIC_64, FAT_CIGAM_64)


def _iter_fat_slices(data: bytes):
    magic_be, = struct.unpack_from('>I', data, 0)
    if magic_be == FAT_MAGIC:
        count, = struct.unpack_from('>I', data, 4)
        for index in range(count):
            cputype, cpusubtype, offset, size, _ = struct.unpack_from('>IIIII', data, 8 + index * 20)
            yield cputype, cpusubtype, offset, size
    elif magic_be == FAT_MAGIC_64:
        count, = struct.unpack_from('>I', data, 4)
        for index in range(count):
            cputype, cpusubtype, offset, size, _, _ = struct.unpack_from('>IIQQII', data, 8 + index * 32)
            yield cputype, cpusubtype, offset, size


def _select_slice(data: bytes) -> tuple[bytes, str]:
    magic_le, = struct.unpack_from('<I', data, 0)
    if magic_le == MH_MAGIC_64:
        cputype, cpusubtype = struct.unpack_from('<II', data, 4)
        if cputype != CPU_TYPE_ARM64:
            return data, 'other'
        sub = cpusubtype & CPU_SUBTYPE_MASK
        if sub == CPU_SUBTYPE_ARM64_ALL:
            return data, 'arm64'
        if sub == CPU_SUBTYPE_ARM64E:
            return data, 'arm64e'
        return data, f'arm64:{sub}'

    arm64_slice = None
    arm64e_slice = None
    for cputype, cpusubtype, offset, size in _iter_fat_slices(data):
        if cputype != CPU_TYPE_ARM64:
            continue
        sub = cpusubtype & CPU_SUBTYPE_MASK
        if sub == CPU_SUBTYPE_ARM64_ALL and arm64_slice is None:
            arm64_slice = data[offset:offset + size]
        elif sub == CPU_SUBTYPE_ARM64E and arm64e_slice is None:
            arm64e_slice = data[offset:offset + size]
    if arm64_slice is not None:
        return arm64_slice, 'fat-arm64'
    if arm64e_slice is not None:
        return arm64e_slice, 'fat-arm64e'
    return data, 'other'


def needs_translation(data: bytes) -> bool:
    if not is_macho(data):
        return False
    _, arch = _select_slice(data)
    return arch in ('arm64e', 'fat-arm64e', 'fat-arm64')


def _rewrite_pac_instruction(insn: int) -> tuple[int, str | None]:
    if insn in _HINT_PAC_EXACT or (insn & 0xFFFFFF1F) == 0xD503231F:
        return INSN_NOP, 'pac'
    # Data-processing 1-source: pacia/pacib/pacda/pacdb/autia/autib/autda/autdb
    if (insn & 0xFFFFE000) == 0xDAC10000:
        return INSN_NOP, 'pac'
    # paciza/pacizb/pacdza/pacdzb/autiza/autizb/autdza/autdzb
    if (insn & 0xFFFFE3E0) == 0xDAC123E0:
        return INSN_NOP, 'pac'
    # xpaci/xpacd
    if (insn & 0xFFFFFBE0) == 0xDAC143E0:
        return INSN_NOP, 'pac'
    # pacga Xd, Xn, Xm -> mov Xd, xzr
    if (insn & 0xFFE0FC00) == 0x9AC03000:
        return 0xAA1F03E0 | (insn & 0x1F), 'pacga'
    # retaa / retab -> ret
    if insn in (0xD65F0BFF, 0xD65F0FFF):
        return INSN_RET, 'pac'
    # eretaa / eretab -> eret
    if insn in (0xD69F0BFF, 0xD69F0FFF):
        return INSN_ERET, 'pac'
    # braaz/brabz/braa/brab -> br Xn
    if (insn & 0xFFFFF81F) == 0xD61F081F or (insn & 0xFFFFF800) == 0xD71F0800:
        return 0xD61F0000 | (insn & 0x3E0), 'pac'
    # blraaz/blrabz/blraa/blrab -> blr Xn
    if (insn & 0xFFFFF81F) == 0xD63F081F or (insn & 0xFFFFF800) == 0xD73F0800:
        return 0xD63F0000 | (insn & 0x3E0), 'pac'
    # ldraa / ldrab
    if (insn & 0xFF200400) == 0xF8200400:
        sign_bit = (insn >> 22) & 1
        imm9 = (insn >> 12) & 0x1FF
        writeback = (insn >> 11) & 1
        rn = (insn >> 5) & 0x1F
        rt = insn & 0x1F
        offset = ((imm9 - 512) if sign_bit else imm9) * 8
        if writeback == 0 and 0 <= offset <= 4088:
            return 0xF9400000 | ((offset // 8) << 10) | (rn << 5) | rt, 'pac'
        if writeback == 0 and -256 <= offset < 0:
            return 0xF8400000 | ((offset & 0x1FF) << 12) | (rn << 5) | rt, 'pac'
        if writeback == 1 and -256 <= offset <= 248:
            return 0xF8400C00 | ((offset & 0x1FF) << 12) | (rn << 5) | rt, 'pac'
        raise ValueError(f'ldraa/ldrab offset {offset} (W={writeback}) out of single-instruction ARM64 range')
    return insn, None


def _classify_post_v80(insn: int) -> str | None:
    # ARMv8.1 LSE atomics: cas/casp/ldadd/swp/ldclr/ldeor/ldset/ldsmax/ldsmin/ldumax/ldumin
    if (insn & 0x3F200C00) == 0x38200000 and ((insn >> 10) & 3) == 0:
        return 'lse_atomic'
    if (insn & 0x3FA00000) == 0x08A00000:
        return 'lse_cas'
    if (insn & 0xBFA00000) == 0x08200000:
        return 'lse_casp'
    # ARMv8.3 RCPC ldapr/ldaprb/ldaprh
    if (insn & 0x3FE0FC00) == 0x38A0C000:
        return 'rcpc'
    # ARMv8.3 fjcvtzs
    if (insn & 0xFFFFFC00) == 0x1E7E0000:
        return 'jscvt'
    return None


def _convert_chained_fixups(image: bytearray, fixups_off: int, fixups_size: int, text_vmaddr: int) -> int:
    if fixups_size < 28:
        return 0
    starts_offset, = struct.unpack_from('<I', image, fixups_off + 4)
    starts_pos = fixups_off + starts_offset
    seg_count, = struct.unpack_from('<I', image, starts_pos)
    converted = 0

    for seg_index in range(seg_count):
        seg_info_off, = struct.unpack_from('<I', image, starts_pos + 4 + seg_index * 4)
        if seg_info_off == 0:
            continue
        seg_pos = starts_pos + seg_info_off
        _, page_size, pointer_format, segment_offset, _, page_count = struct.unpack_from('<IHHQIH', image, seg_pos)
        if pointer_format not in (
            DYLD_CHAINED_PTR_ARM64E,
            DYLD_CHAINED_PTR_ARM64E_USERLAND,
            DYLD_CHAINED_PTR_ARM64E_USERLAND24,
        ):
            continue
        target_format = DYLD_CHAINED_PTR_64_OFFSET
        is_userland24 = pointer_format == DYLD_CHAINED_PTR_ARM64E_USERLAND24
        is_vma = pointer_format == DYLD_CHAINED_PTR_ARM64E
        ordinal_mask = 0xFFFFFF if is_userland24 else 0xFFFF

        for page_index in range(page_count):
            page_start, = struct.unpack_from('<H', image, seg_pos + 22 + page_index * 2)
            if page_start == DYLD_CHAINED_PTR_START_NONE:
                continue
            if page_start & DYLD_CHAINED_PTR_START_MULTI:
                starts = []
                overflow_index = page_start & 0x7FFF
                while True:
                    entry, = struct.unpack_from('<H', image, seg_pos + 22 + (page_count + overflow_index) * 2)
                    starts.append(entry & 0x7FFF)
                    if entry & DYLD_CHAINED_PTR_START_MULTI:
                        break
                    overflow_index += 1
            else:
                starts = [page_start]
            for start in starts:
                cursor = segment_offset + page_index * page_size + start
                while True:
                    raw, = struct.unpack_from('<Q', image, cursor)
                    auth = (raw >> 63) & 1
                    bind = (raw >> 62) & 1
                    next_stride8 = (raw >> 51) & 0x7FF
                    next_stride4 = next_stride8 * 2
                    if next_stride4 > 0xFFF:
                        raise ValueError(f'chained fixup next stride overflow at {cursor:#x}: {next_stride8}')

                    if bind:
                        ordinal = raw & ordinal_mask
                        if auth:
                            addend = 0
                        else:
                            addend = (raw >> 32) & 0x7FFFF
                            if addend & 0x40000:
                                addend -= 0x80000
                            if not (0 <= addend <= 0xFF):
                                raise ValueError(f'arm64e bind addend {addend} at {cursor:#x} exceeds 8-bit arm64 addend')
                        encoded = (1 << 63) | (next_stride4 << 51) | ((addend & 0xFF) << 24) | ordinal
                    else:
                        if auth:
                            target = raw & 0xFFFFFFFF
                            high8 = 0
                        else:
                            target = raw & 0x7FFFFFFFFFF
                            high8 = (raw >> 43) & 0xFF
                            if is_vma:
                                if target < text_vmaddr:
                                    raise ValueError(f'rebase target {target:#x} below __TEXT {text_vmaddr:#x}')
                                target -= text_vmaddr
                        if target >= (1 << 36):
                            raise ValueError(f'rebase target {target:#x} exceeds 36-bit arm64 offset')
                        encoded = (next_stride4 << 51) | (high8 << 43) | target

                    struct.pack_into('<Q', image, cursor, encoded)
                    converted += 1
                    if next_stride8 == 0:
                        break
                    cursor += next_stride8 * 8

        struct.pack_into('<H', image, seg_pos + 6, target_format)

    return converted


def translate_macho_bytes(data: bytes, *, path: str = '') -> tuple[bytes, TranslationReport]:
    report = TranslationReport(path=path)
    if not is_macho(data):
        return data, report

    sliced, arch = _select_slice(data)
    report.source_arch = arch
    if arch == 'arm64' or arch == 'other' or arch.startswith('arm64:'):
        return data, report
    if arch == 'fat-arm64':
        report.action = 'extracted_arm64'
        return sliced, report

    image = bytearray(sliced)
    # Clear arm64e subtype and ptrauth ABI bits -> CPU_SUBTYPE_ARM64_ALL.
    struct.pack_into('<I', image, 8, CPU_SUBTYPE_ARM64_ALL)

    ncmds, = struct.unpack_from('<I', image, 16)
    pos = 32
    text_vmaddr = 0
    fixups_cmd = None
    exec_sections = []

    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from('<II', image, pos)
        if cmd == LC_SEGMENT_64:
            segname = image[pos + 8:pos + 24].rstrip(b'\0')
            vmaddr, _, _, _, _, _, nsects, _ = struct.unpack_from('<QQQQIIII', image, pos + 24)
            if segname == b'__TEXT':
                text_vmaddr = vmaddr
            sec_pos = pos + 72
            for _ in range(nsects):
                _, _, _, size, offset, _, _, _, flags = struct.unpack_from('<16s16sQQIIIII', image, sec_pos)
                if flags & (S_ATTR_PURE_INSTRUCTIONS | S_ATTR_SOME_INSTRUCTIONS):
                    exec_sections.append((offset, size))
                sec_pos += 80
        elif cmd == LC_DYLD_CHAINED_FIXUPS:
            fixups_cmd = struct.unpack_from('<II', image, pos + 8)
        pos += cmdsize

    if fixups_cmd is not None:
        report.chained_fixups = _convert_chained_fixups(image, fixups_cmd[0], fixups_cmd[1], text_vmaddr)

    for offset, size in exec_sections:
        end = offset + (size & ~3)
        for cursor in range(offset, end, 4):
            insn, = struct.unpack_from('<I', image, cursor)
            rewritten, kind = _rewrite_pac_instruction(insn)
            if kind is not None:
                struct.pack_into('<I', image, cursor, rewritten)
                if kind == 'pacga':
                    report.pacga_rewrites += 1
                else:
                    report.pac_rewrites += 1
            else:
                note = _classify_post_v80(insn)
                if note is not None:
                    report.isa_notes[note] = report.isa_notes.get(note, 0) + 1

    report.action = 'translated'
    return bytes(image), report


def translate_macho_file(
    path: Path,
    *,
    output: Path | None = None,
    resign: bool = True,
    page_shift: int = 12,
) -> TranslationReport:
    source = Path(path)
    target = Path(output) if output is not None else source
    raw = source.read_bytes()
    translated, report = translate_macho_bytes(raw, path=str(source))
    if report.action == 'unchanged':
        if target != source:
            target.write_bytes(raw)
        return report

    target.write_bytes(translated)
    if resign:
        # Preserve embedded entitlements and re-sign ad-hoc for A7 4KB pages.
        try:
            extract_entitlements_xml(translated)
            has_sig = True
        except ValueError:
            has_sig = False
        if has_sig:
            sign(target, page_shift=page_shift)
        else:
            try:
                sign(target, page_shift=page_shift)
            except ValueError:
                pass
    return report


def translate_tree(root: Path, *, resign: bool = True, page_shift: int = 12) -> list[TranslationReport]:
    reports = []
    for item in sorted(Path(root).rglob('*')):
        if item.is_symlink() or not item.is_file():
            continue
        with item.open('rb') as stream:
            head = stream.read(8)
        if not is_macho(head):
            continue
        report = translate_macho_file(item, resign=resign, page_shift=page_shift)
        if report.action != 'unchanged':
            reports.append(report)
    return reports
