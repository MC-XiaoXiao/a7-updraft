"""Instruction-local A7 adaptations. Locators always read the original image."""
import json
import re
import struct

from project.abi.adapters import ADAPTERS

from .identify import tcr_sites
from .macho import (adrp_add, branch, branch_target, movwide, orr_imm, orr_mask, sysreg, u32, words)
from .models import BinaryEdit, CustomPatchRecipe, PatchApplication

NOP = 0xd503201f
MOV_X0_X23 = 0xaa1703e0
CMP_W0_2 = 0x7100081f
CMP_W0_3 = 0x71000c1f
PAIR = b't7000-io\0t7001-io\0'
A7_IO = b's5l8960x-io\0'.ljust(len(PAIR), b'\0')
ADJUST = words(0xcb170012, 0xcb120318, 0x8b1202d6, 0x8b1202f7)


def occurrences(image, pattern, segment='__TEXT_EXEC', alignment=4):
    seg = image.segments[segment]
    pos, end = seg.off, seg.off + seg.size
    while (pos := image.data.find(pattern, pos, end)) >= 0:
        if not pos % alignment:
            yield pos
        pos += 1


def unique(image, pattern, segment='__TEXT_EXEC', alignment=4):
    offsets = tuple(occurrences(image, pattern, segment, alignment))
    if len(offsets) != 1:
        raise ValueError(f'{segment}: {pattern.hex()} matched {len(offsets)} sites')
    return offsets[0]


def edit(image, off, after):
    return BinaryEdit(off, image.off_to_va(off), image.data[off:off + len(after)], after)


class Patch:
    def apply(self, buf, match):
        for e in match:
            if buf[e.offset:e.offset + len(e.before)] != e.before:
                raise ValueError(f'{self.name}: original bytes differ at {e.address:#x}')
            buf[e.offset:e.offset + len(e.after)] = e.after
        return PatchApplication(self.name, match)

    def verify(self, buf, match):
        return all(buf[e.offset:e.offset + len(e.after)] == e.after for e in match)


class BootstrapAperture(Patch):
    name = 'bootstrap-aperture'

    def locate(self, image):
        off = unique(image, words(0x91000000) + ADJUST)
        if adrp_add(image.off_to_va(off - 4), u32(image.data, off - 4), 0x91000000) != image.segments['__TEXT'].vm:
            raise ValueError('bootstrap x0 does not reference the kernel header')
        return (edit(image, off - 4, words(MOV_X0_X23, NOP)),)


class TcrIps36(Patch):
    name = 'tcr-ips36'

    def locate(self, image):
        edits = []
        for _, off, value, kind in tcr_sites(image):
            if kind == 'argument':
                continue
            if value >> 32 & 7 != 2:
                raise ValueError(f'{self.name}: unexpected IPS at {off:#x}')
            if kind == 'restore':
                after = struct.pack('<Q', (value & ~(7 << 32)) | 1 << 32)
            else:
                after = words((u32(image.data, off) & ~(7 << 5)) | 1 << 5)
            edits.append(edit(image, off, after))
        return tuple(edits)


class Hid1Cyclone(Patch):
    name = 'hid1-cyclone'

    def locate(self, image):
        matches = []
        for reg in range(31):
            seq = words(0xd538f100 | reg, orr_imm(reg, 1 << 24), 0xd518f100 | reg)
            for off in occurrences(image, seq):
                matches.append(edit(image, off + 4, words(orr_imm(reg, 3 << 24))))
        site, = matches
        return (site,)


class T7001Hid8Trim(Patch):
    name = 't7001-hid8-trim'

    def locate(self, image):
        seq = words(0xd538f80c, orr_imm(12, 0xff0), orr_imm(12, 15 << 56), 0xd518f80c)
        return (edit(image, unique(image, seq) + 8, words(NOP)),)


def pe_loops(image, pair):
    """Resolve both string references and follow the second loop's original failure edge."""
    seq = words(0xaa0803ea, 0x3940014b, 0x3940012c, 0x6b0c017f)
    for off in occurrences(image, seq):
        first = off + 16
        pc = image.off_to_va(first)
        a, b = struct.unpack_from('<2I', image.data, off - 8)
        if adrp_add(pc - 24, a, b) != pair or (a & 31) != 9:
            continue
        second = first + 20
        a, b, x, y, cmp, miss = struct.unpack_from('<6I', image.data, second)
        if (adrp_add(pc + 20, a, b) != pair + 9 or (a & 31) != 9
                or (x, y, cmp) != (0x3940010a, 0x3940012b, 0x6b0b015f)
                or miss & 0xff00001f != 0x54000001):
            continue
        failure = branch_target(pc + 40, miss)
        if u32(image.data, image.va_to_off(failure)) == movwide(0, 0, wide=False):
            yield first, failure


class PeIdentify(Patch):
    name = 'pe-identify-s5l8960x'

    def locate(self, image):
        off = unique(image, PAIR, '__TEXT', 1)
        (site, failure), = pe_loops(image, image.off_to_va(off))
        pc = image.off_to_va(site)
        if u32(image.data, site) != branch(pc, pc + 20, cond=1):
            raise ValueError('unexpected first pe_identify_machine mismatch edge')
        return edit(image, off, A7_IO), edit(image, site, words(branch(pc, failure, cond=1)))


def monitor_callers(image, target):
    # Clang may materialize 0x800 with either MOVZ or ORR W0, WZR, #imm.
    for pos in occurrences(image, words(movwide(2, 0), movwide(3, 0))):
        off = pos + 8
        word = u32(image.data, off)
        if word >> 26 != 0x25 or branch_target(image.off_to_va(off), word) != target:
            continue
        arg = u32(image.data, pos - 4)
        if arg == movwide(0, 0x800, wide=False) or (arg & 1023 == 31 << 5 and orr_mask(arg) == 0x800):
            yield 0x800
        if arg == movwide(1, 0) and u32(image.data, pos - 8) == movwide(0, 0x801, wide=False):
            yield 0x801


class MonitorCall(Patch):
    name = 'monitor-call-stub'

    def locate(self, image):
        off = unique(image, words(0xd4000223, 0xd65f03c0))
        if set(monitor_callers(image, image.off_to_va(off))) != {0x800, 0x801}:
            raise ValueError('missing monitor SET_ENTRY or LOCKDOWN caller')
        return (edit(image, off, words(movwide(0, 0))),)


def spr_sites(image, registers):
    code = image.segments['__TEXT_EXEC']
    for crm, op1 in registers:
        for read in (False, True):
            prefix = words(0xd518f000 | op1 << 16 | crm << 8 | read << 21)[1:]
            for pos in occurrences(image, prefix, alignment=1):
                off = pos - 1
                if off % 4 == 0 and image.data[off] < 32 and off >= code.off:
                    yield off, sysreg(u32(image.data, off))


class UnsupportedSpr(Patch):
    def locate(self, image):
        return tuple(edit(image, off, words(movwide(reg, 0) if read else NOP))
                     for off, (_, reg, read) in sorted(spr_sites(image, self.registers)))


class CpmuCyclone(UnsupportedSpr):
    name = 'cpmu-cyclone'
    registers = tuple((crm, 2) for crm in range(12, 16))


class Hid7Guard(UnsupportedSpr):
    name = 'hid7-guard'
    registers = ((7, 0),)


def pmap_region_pair(image):
    matches = []
    for size_op in (0xd2c00208, 0xb25c03e8):
        for off in occurrences(image, words(size_op, 0xb25b6be9)):
            second = off - 8
            if u32(image.data, second) not in (CMP_W0_2, CMP_W0_3):
                continue
            target = image.off_to_va(second)
            firsts = [pos for pos in range(second - 80, second, 4)
                      if u32(image.data, pos) in (CMP_W0_2, CMP_W0_3)
                      and u32(image.data, pos + 4) & 0xff00001f == 0x54000001
                      and branch_target(image.off_to_va(pos + 4), u32(image.data, pos + 4)) == target]
            if len(firsts) == 1:
                matches.append((firsts[0], second))
    site, = matches
    return site


class PmapRegionOrder(Patch):
    name = 'pmap-region-order'

    def locate(self, image):
        first, second = pmap_region_pair(image)
        if (u32(image.data, first), u32(image.data, second)) != (CMP_W0_2, CMP_W0_3):
            raise ValueError(f'{self.name}: unexpected region comparison order')
        return edit(image, first, words(CMP_W0_3)), edit(image, second, words(CMP_W0_2))


KERNEL_PATCHES = frozenset(('bootstrap-aperture', 'pmap-region-order', 'tcr-ips36', 'hid1-cyclone',
                            't7001-hid8-trim', 'pe-identify-s5l8960x', 'monitor-call-stub',
                            'cpmu-cyclone', 'hid7-guard'))
KEXT_PATCHES = frozenset(ADAPTERS)


def patches(soc, selected=None):
    all_patches = (BootstrapAperture(), PmapRegionOrder(), TcrIps36(), Hid1Cyclone(), T7001Hid8Trim(),
                   PeIdentify(), MonitorCall(), CpmuCyclone(), Hid7Guard())
    selected = KERNEL_PATCHES if selected is None else set(selected)
    return tuple(patch for patch in all_patches
                 if patch.name in selected and (patch.name != 't7001-hid8-trim' or soc == 'T7001'))


def _bytes(value):
    if isinstance(value, list):
        return words(*(int(w, 0) if isinstance(w, str) else w for w in value))
    return bytes.fromhex(value)


def parse_custom_patch(spec):
    pattern, replacement = _bytes(spec['pattern']), _bytes(spec['replacement'])
    mask = _bytes(spec['mask']) if 'mask' in spec else b'\xff' * len(pattern)
    if not pattern or len(pattern) != len(mask) or len(pattern) != len(replacement):
        raise ValueError('pattern, mask and replacement must have the same nonzero size')
    return CustomPatchRecipe(spec['name'], spec['segment'], pattern, mask, replacement,
                             spec.get('bundle'), spec.get('count', 1),
                             spec.get('alignment', 4 if isinstance(spec['pattern'], list) else 1))


def load_custom_patch(json_path):
    return parse_custom_patch(json.loads(json_path.read_text()))


def apply_custom_patch(image, buf, recipe):
    scope = image.embedded(recipe.bundle) if recipe.bundle else image
    seg = scope.segments[recipe.segment]
    if not recipe.bundle and seg.name.startswith(('__PLK_', '__PRELINK_')):
        raise ValueError('prelink patches require a bundle')
    pattern = bytearray()
    for byte, mask in zip(recipe.pattern, recipe.mask):
        if mask == 255:
            pattern.extend(re.escape(bytes([byte])))
        elif mask:
            allowed = bytes(i for i in range(256) if i & mask == byte & mask)
            pattern.extend(b'[' + re.escape(allowed) + b']')
        else:
            pattern.extend(b'.')
    matches = re.compile(b'(?=' + pattern + b')', re.DOTALL).finditer(buf, seg.off, seg.off + seg.size)
    edits = tuple(BinaryEdit(m.start(), image.off_to_va(m.start()),
                             bytes(buf[m.start():m.start() + len(recipe.pattern)]), recipe.replacement)
                  for m in matches if m.start() % recipe.alignment == 0)
    if len(edits) != recipe.count:
        raise ValueError(f'{recipe.name}: expected {recipe.count} matches, got {len(edits)}')
    for e in edits:
        buf[e.offset:e.offset + len(e.after)] = e.after
    return PatchApplication(recipe.name, edits, recipe.bundle or 'xnu')


def patch_kernel(image, soc, recipes=(), selected=None):
    buf = bytearray(image.data)
    applications = []
    for patch in patches(soc, selected):
        match = patch.locate(image)
        applications.append(patch.apply(buf, match))
        if not patch.verify(buf, match):
            raise ValueError(f'{patch.name}: verification failed')
    applications.extend(apply_custom_patch(image, buf, recipe) for recipe in recipes)
    return bytes(buf), tuple(applications)
