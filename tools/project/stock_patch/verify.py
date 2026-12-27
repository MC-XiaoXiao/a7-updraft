"""Independent byte, layout, control-flow, C++ ABI and ISA checks for A7 caches."""
from bisect import bisect_right
from collections import Counter
import re
import struct
from xml.etree.ElementTree import ParseError

from project.analysis import armv8, clpc, integrity, smartio
from project.analysis import verify_kernelcache as structural
from project.analysis.kernelcache import architecture_libraries
from project.abi.core import inspect_classes

from . import legacy_mesa, legacy_sep
from project.build.firmware import load as load_firmware
from project.build.releases import ios_abi_major
from .driver_build import REPLACED_PROVIDERS
from .identify import identity, reset_base, tcr_sites
from .macho import MachO, adrp_add, branch, branch_target, movwide, orr_mask, u32, words
from .models import BinaryEdit, CustomPatchRecipe, PatchApplication, VerificationCheck, VerificationReport
from .xnu_patches import (A7_IO, ADJUST, CMP_W0_2, CMP_W0_3, CpmuCyclone, Hid7Guard,
                          KERNEL_PATCHES, MOV_X0_X23, NOP, apply_custom_patch, monitor_callers, occurrences,
                          patch_kernel, pe_loops, pmap_region_pair, spr_sites, unique)

RESET = '_LowResetVectorBase'
PRELINK = ('__PRELINK_', '__PLK_')


def require(condition, detail):
    if not condition:
        raise ValueError(detail)


def check_structure(image, linked):
    structural.Image(image.data)
    segs = image.segments
    require(max(s.off + s.size for s in segs.values() if s.size) == len(image.data), 'incorrect file size')
    require(segs['__TEXT'].vm == 0xfffffff007004000 and not segs['__TEXT'].off, 'wrong __TEXT base')
    code = segs['__TEXT_EXEC']
    require(image.entry is not None and code.vm <= image.entry < code.vm + code.size
            and image.entry % 4 == 0, 'entry outside __TEXT_EXEC')
    require(image.vm_span <= 64 << 20, 'VM span exceeds 64 MiB')
    base = reset_base(image)
    link = segs['__LINKEDIT']
    start, count, strings, length = image.symtab
    require(link.off <= start <= start + count * 16 <= strings <= strings + length <= link.off + link.size,
            'symbol tables outside __LINKEDIT')
    if linked:
        require(image.symbols.get(RESET) == base, 'missing or incorrect _LowResetVectorBase')
    return f'{len(segs)} segments, {count} symbols, VM span {image.vm_span:#x}'


def _linked_layout(mother, image, expected):
    """Reconstruct the exact export and the prelinker's layout-only load command changes."""
    name = RESET.encode() + b'\0'
    base = reset_base(mother)
    sections = [s for seg in mother.segments.values() for s in seg.sections]
    ordinal, = [i for i, s in enumerate(sections, 1) if s.vm <= base < s.vm + s.size]
    sym, count, strings, size = mother.symtab
    link = mother.segments['__LINKEDIT']
    pos = sym + 16 * (mother.dysymtab[2] + mother.dysymtab[3])
    end = strings + size
    record = struct.pack('<IBBHQ', size, 15, ordinal, 0, base)
    new_end = end + len(record) + len(name)
    aligned = (new_end + 4095) & ~4095
    expected[pos:aligned] = record + expected[pos:end] + name + bytes(aligned - new_end)
    require(image.commands == mother.commands, 'load command list changed')
    for cmd, at, _ in mother.commands:
        if cmd == 2:
            struct.pack_into('<4I', expected, at + 8, sym, count + 1, strings + 16, size + len(name))
        elif cmd == 11:
            struct.pack_into('<II', expected, at + 20, mother.dysymtab[3] + 1, count + 1)
        elif cmd == 0x19:
            key = mother.data[at + 8:at + 24].rstrip(b'\0').decode()
            s = image.segments[key]
            if key == '__LINKEDIT':
                struct.pack_into('<Q', expected, at + 32, aligned - link.off)
                struct.pack_into('<Q', expected, at + 48, aligned - link.off)
            elif key.startswith(PRELINK):
                prot = {'__PLK_TEXT_EXEC': 5, '__PRELINK_DATA': 3}.get(key, 1)
                struct.pack_into('<QQQQii', expected, at + 24, s.vm, s.size, s.off, s.size, prot, prot)
                delta = s.sections[0].vm - s.vm if key == '__PRELINK_TEXT' else 0
                struct.pack_into('<QQI', expected, at + 104, s.vm + delta, s.size - delta, s.off + delta)
    return aligned


def audit_diff(mother, image, recipes=(), linked=False, selected=None):
    expected, _ = patch_kernel(mother, identity(mother)[2], recipes, selected)
    expected = bytearray(expected)
    end = _linked_layout(mother, image, expected) if linked else len(expected)
    if not linked:
        require(len(image.data) == end, 'patch-kernel changed file size')
    if expected[:end] != image.data[:end]:
        off = next(i for i in range(end) if expected[i] != image.data[i])
        raise ValueError(f'unexpected XNU byte at {off:#x}: {image.data[off]:02x} != {expected[off]:02x}')
    return f'{end} bytes compared'


def audit_xnu(mother, image, selected=None):
    selected = KERNEL_PATCHES if selected is None else set(selected)
    data = image.data
    if 'bootstrap-aperture' in selected:
        off = unique(mother, words(0x91000000) + ADJUST)
        require(data[off - 4:off + 4] == words(MOV_X0_X23, NOP) and data[off + 4:off + 20] == ADJUST,
                'bootstrap aperture does not use x23')
    if 'pmap-region-order' in selected:
        first, second = pmap_region_pair(image)
        require((u32(data, first), u32(data, second)) == (CMP_W0_3, CMP_W0_2),
                'pmap_virtual_region region order unpatched')
    if 'tcr-ips36' in selected:
        before, after = tcr_sites(mother), tcr_sites(image)
        require(len(before) == len(after) and any(s[3] == 'restore' for s in after), 'TCR writers changed')
        for (pc, off, value, kind), site in zip(before, after):
            want = None if kind == 'argument' else (value & ~(7 << 32)) | 1 << 32
            require(site == (pc, off, want, kind), f'TCR_EL1 mismatch at {pc:#x}')
    if 'hid1-cyclone' in selected:
        hid = []
        for pos, (_, reg, read) in spr_sites(image, ((1, 0),)):
            mid = u32(data, pos + 4)
            if (read and mid & 1023 == reg << 5 | reg and orr_mask(mid) == 3 << 24
                    and u32(data, pos + 8) == 0xd518f100 | reg):
                hid.append(pos)
        require(len(hid) == 1, 'HID1 Cyclone context-switch bits missing')
    if 't7001-hid8-trim' in selected and identity(mother)[2] == 'T7001':
        unique(image, words(0xd538f80c, 0xb27c1d8c, NOP, 0xd518f80c))
    if 'pe-identify-s5l8960x' in selected:
        pair = unique(image, A7_IO, '__TEXT', 1)
        (first, failure), = pe_loops(image, image.off_to_va(pair))
        require(u32(data, first) == branch(image.off_to_va(first), failure, cond=1), 'PE mismatch edge')
    if 'monitor-call-stub' in selected:
        monitor = unique(mother, words(0xd4000223, 0xd65f03c0))
        require(data[monitor:monitor + 8] == words(movwide(0, 0), 0xd65f03c0)
                and set(monitor_callers(image, image.off_to_va(monitor))) == {0x800, 0x801}, 'monitor stub')
    if {'cpmu-cyclone', 'hid7-guard'} & selected:
        registers = ()
        if 'cpmu-cyclone' in selected:
            registers += CpmuCyclone.registers
        if 'hid7-guard' in selected:
            registers += Hid7Guard.registers
        require(not tuple(spr_sites(image, registers)), 'unsupported SPR access')
    return str(dict(Counter(site[3] for site in after))) if 'tcr-ips36' in selected else f'{len(selected)} patches'


def audit_prelink(image, expected, excluded):
    data = image.data
    kernel = structural.Image(data)
    by_id = {k['CFBundleIdentifier']: k for k in image.kexts}
    require(len(by_id) == len(image.kexts), 'duplicate CFBundleIdentifier')
    require(not set(expected) - by_id.keys(), f'missing kexts: {set(expected) - by_id.keys()}')
    removed = {*REPLACED_PROVIDERS, *excluded}
    require(not removed.intersection(by_id), f'removed providers present: {removed.intersection(by_id)}')
    images = {}
    for name, k in by_id.items():
        missing = architecture_libraries(k).keys() - by_id.keys()
        require(not missing, f'{name}: missing dependencies {missing}')
        addr = k.get('_PrelinkExecutableLoadAddr')
        if not addr:
            require(not k.get('CFBundleExecutable') and not k.get('_PrelinkKmodInfo'),
                    f'{name}: missing executable')
            continue
        child = structural.Image(data, kernel.offset(addr, 32), name, kernel)
        images[name] = child
        if k.get('OSKernelResource') and not k.get('_PrelinkKmodInfo'):
            continue
        text = next(s for s in child.segments if s['name'] == '__TEXT')
        require(text['vm'] == addr and text['size'] == k['_PrelinkExecutableSize'], f'{name}: TEXT size')
        kmod = k['_PrelinkKmodInfo']
        require(child.owner(kmod, 196), f'{name}: kmod outside its own segments')
        off = kernel.offset(kmod, 196)
        require(u32(data, off + 8) == 1 and data[off + 16:off + 80].split(b'\0')[0] == name.encode(),
                f'{name}: invalid kmod identity')
        require(data[off + 80:off + 144].split(b'\0')[0].decode() == k['CFBundleVersion'],
                f'{name}: invalid kmod version')
        require(struct.unpack_from('<Q', data, off + 156)[0] == addr, f'{name}: kmod address')
        for ptr in struct.unpack_from('<QQ', data, off + 180):
            require(child.executable(ptr) and child.owner(ptr)['name'] == '__TEXT_EXEC',
                    f'{name}: invalid kmod start/stop {ptr:#x}')
    structural.disjoint([(s['vm'], s['vmsize'], name) for name, child in images.items()
                         for s in child.segments], 'embedded segments')
    structural.check_kcgen_walk(data, kernel, images)
    return kernel, images


class Extents:
    def __init__(self, ranges):
        pairs = sorted((start, start + size) for start, size in ranges if size)
        self.starts = [a for a, _ in pairs]
        self.ends = [b for _, b in pairs]

    def __contains__(self, address):
        i = bisect_right(self.starts, address) - 1
        return i >= 0 and address < self.ends[i]


def audit_custom_kexts(mother, image, patches):
    if not patches:
        return
    buf = bytearray(mother.data)
    for patch in patches:
        if isinstance(patch, CustomPatchRecipe):
            require(patch.bundle, '--kext-patch requires a bundle')
            patch = apply_custom_patch(mother, buf, patch)
        elif isinstance(patch, dict):
            edits = tuple(BinaryEdit(e['offset'], e['address'], bytes.fromhex(e['before']),
                                     bytes.fromhex(e['after'])) for e in patch['edits'])
            patch = PatchApplication(patch['name'], edits, patch['target'])
        original = mother.embedded(patch.target)
        linked = image.embedded(patch.target)
        for edit in patch.edits:
            seg = next(s for s in original.segments.values() if s.off <= edit.offset < s.off + s.size)
            delta = edit.offset - seg.off
            dest = linked.segments[seg.name]
            off = dest.off + delta
            require(delta + len(edit.after) <= dest.size and image.data[off:off + len(edit.after)] == edit.after,
                    f'{patch.name}: {patch.target}/{seg.name}+{delta:#x} patch mismatch')
            buf[edit.offset:edit.offset + len(edit.after)] = edit.after


def adapters(data, kernel, images, source, requested):
    regions = []
    for name, module in (('legacy-sep', legacy_sep), ('clpc', clpc)):
        report = module.audit(data, kernel, images, source, required=name in requested)
        if report['applied']:
            regions.append((int(report['adapter_address'], 0), report['adapter_bytes']))
    if smartio.BUNDLE in images or 'smartio' in requested:
        host = smartio._host(source) if smartio.BUNDLE in images else None
        smartio._audit(data, kernel, images, host, required='smartio' in requested,
                       packaged=load_firmware(smartio.COMPONENT))
    return regions


def executable_regions(kernel, images, extra):
    regions = [(s['vm'], s['size']) for s in kernel.segments if s['name'] == '__TEXT_EXEC']
    regions.extend((s['vm'], s['size']) for s in kernel.sections
                   if s['segment'] == '__KLD' and s['flags'] & 0x80000400)
    regions.extend((s['vm'], s['size']) for child in images.values()
                   for s in child.sections if s['flags'] & 0x80000400)
    return Extents(regions + extra)


def audit_cpp(path, source, directory, kernel, images, executable, kept):
    original = inspect_classes(source, source, directory / 'mother-abi')['classes']
    actual = inspect_classes(path, source, directory / 'linked-abi')['classes']
    mother = {c['name']: c for c in original}
    linked = {c['name']: c for c in actual}
    native = Extents([(s['vm'], s['vmsize']) for s in kernel.segments if not s['name'].startswith(PRELINK)]
                     + [(s['vm'], s['vmsize']) for n in images.keys() & kept for s in images[n].segments])
    local = Extents((s['vm'], s['vmsize']) for n in images.keys() - kept for s in images[n].segments)
    require(actual, 'no recovered C++ class registrations')
    for c in actual:
        name, parent = c['name'], c['super']
        if c['meta_object'] in native:
            require(parent == mother[name]['super'], f'{name}: OSMetaClass parent changed')
        else:
            require(c['meta_object'] in local, f'{name}: unmapped meta object')
        if parent:
            require(parent in linked, f'{name}: unresolved OSMetaClass parent {parent}')
            require(c['instance_size'] >= linked[parent]['instance_size'], f'{name} is smaller than {parent}')
        for addr in c['slots']:
            require(addr in executable and addr % 4 == 0, f'{name}: dangling vtable entry {addr:#x}')
    return f'{len(actual)} classes, {sum(len(c["slots"]) for c in actual)} vtable entries'


def audit_code(data, kernel, images, mother, executable, source):
    ios_major = ios_abi_major(identity(mother)[0])
    stock_ids = {k['CFBundleIdentifier'] for k in mother.kexts}
    baseline = armv8.Decoder()
    count = branches = 0
    for name, child in images.items():
        for section in child.sections:
            if not section['flags'] & 0x80000400:
                continue
            va, size = section['vm'], section['size']
            off = child.offset(va, size)
            blob = data[off:off + size]
            spans = armv8.known_data(blob, name, va, ios_major=ios_major)
            literals = Extents((pos, length) for pos, length, _ in spans)
            stock = None
            for n, (word,) in enumerate(struct.iter_unpack('<I', blob)):
                if word & 0x7c000000 != 0x14000000 or n * 4 in literals:
                    continue
                pos = n * 4
                if name in stock_ids and armv8.branch_gap(blob, pos, baseline):
                    if stock is None:
                        original = mother.embedded(name).segments[section['segment']]
                        stock = next(s for s in original.sections if s.name == section['name'])
                    if blob[pos - 4:pos + 8] == mother.data[stock.off + pos - 4:stock.off + pos + 8]:
                        continue
                pc = va + n * 4
                target = branch_target(pc, word)
                require(target in executable, f'{name}: dangling branch {pc:#x} -> {target:#x}')
                branches += 1
    changes, _, scanned = armv8.scan(data, images, source)
    require(not changes, f'{len(changes)} unsupported kext instructions: {changes[:1]}')
    for seg in kernel.segments:
        if seg['name'] not in ('__TEXT_EXEC', '__PLK_TEXT_EXEC'):
            continue
        start = seg['off']
        blob = data[start:start + seg['size']]
        spans = []
        if seg['name'] == '__TEXT_EXEC':
            spans.extend((pos, size) for pos, size, _ in armv8.generic_code_data(blob, seg['vm']))
            spans.extend((m.start(), len(m[0])) for m in re.finditer(rb'[ -~\n\r\t]{10,}\x00', blob))
            for literal in (words(0x9e3779b1, 0x80808081), bytes(range(16))):
                spans.extend((m.start(), len(literal)) for m in re.finditer(re.escape(literal), blob))
            # locore.s stores the long vector addresses as relocated .quad entries.
            outer = MachO(data)
            relocs, number = outer.dysymtab[-2:]
            for address, bits in struct.iter_unpack('<iI', data[relocs:relocs + 8 * number]):
                va = outer.segments['__TEXT'].vm + address
                if seg['vm'] <= va < seg['vm'] + seg['size'] and bits >> 25 & 3 == 3:
                    target = struct.unpack_from('<Q', data, outer.va_to_off(va))[0]
                    require(target in executable, f'unmapped vector pointer {target:#x}')
                    spans.append((va - seg['vm'], 8))
        else:
            # scan() decoded the instruction sections. __switch and __n51_jumps are data.
            spans.extend((s['vm'] - seg['vm'], s['size']) for child in images.values()
                         for s in child.sections if s['segment'] == '__TEXT_EXEC')
            for marker, size in ((legacy_sep.MARKER, len(legacy_sep.RECEIPT)),
                                 (clpc.MARKER, clpc.LAYOUT_FIELDS.size)):
                pos = blob.find(marker)
                if pos >= 0:
                    spans.append((pos, len(marker) + size))
        skip = Extents(spans)
        for n, (word,) in enumerate(struct.iter_unpack('<I', blob)):
            pos = n * 4
            if not word or pos in skip:
                continue
            pc = seg['vm'] + pos
            # XNU arm/trap.h GDB_TRAP_INSTR2 follows the debugger call.
            if (word == 0xe7ffdeff and seg['name'] == '__TEXT_EXEC'
                    and u32(blob, pos - 4) >> 26 == 0x25):
                continue
            if not baseline.decode(word):
                raise ValueError(f'non-ARMv8.0 word {word:#010x} at {pc:#x}')
            if seg['name'] == '__PLK_TEXT_EXEC' and word & 0x7c000000 == 0x14000000:
                require(branch_target(pc, word) in executable, f'dangling adapter branch at {pc:#x}')
                branches += 1
            count += 1
    return f'{count + scanned} instructions, {branches} kext branches'


def audit_integrity(data, images, source):
    report = integrity.audit(data, images, source)
    module, = report['modules']
    at = module['hmac_offset']
    require(data[at:at + 32] == bytes.fromhex(module['hmac']), 'corecrypto FIPS HMAC mismatch')
    return f"{module['hashed_bytes']} bytes, HMAC-SHA256"


def verify(mother, image, *, path=None, source=None, directory=None, recipes=(), selected=None,
           expected=(), excluded=(), kext_patches=(), custom_kext_patches=(), prelink_source=None, kept=None):
    checks = []
    linked = path is not None
    def passed(name, message):
        checks.append(VerificationCheck(name, True, message))

    stage = 'structure'
    try:
        passed(stage, check_structure(image, linked))
        stage = 'xnu-diff'
        passed(stage, audit_diff(mother, image, recipes, linked, selected))
        stage = 'xnu-postconditions'
        passed(stage, audit_xnu(mother, image, selected))
        if linked:
            stage = 'prelink'
            kernel, images = audit_prelink(image, expected, excluded)
            audit_custom_kexts(mother, image, custom_kext_patches)
            passed(stage, f'{len(images)} Mach-O images, {len(image.kexts)} bundles')
            stage = 'native-adapters'
            native = prelink_source or source
            extra = adapters(image.data, kernel, images, native, kext_patches)
            passed(stage, f'{len(extra)} executable adapters')
            if legacy_mesa.BUNDLE in images or 'legacy-mesa' in kext_patches:
                stage = 'legacy-mesa'
                drivers = directory / 'drivers'
                if not (drivers / (legacy_mesa.NAME + '.kext')).is_dir():
                    drivers = path.parent / 'drivers'
                report = legacy_mesa.audit(image, native, drivers)
                passed(stage, f"{len(report['hooks'])} hooks, {len(report['context'])} context sites, "
                       f"{len(report['dispatch'])} linked pointers, {len(report['imports'])} KPI bindings")
            executable = executable_regions(kernel, images, extra)
            stage = 'cpp-abi'
            if kept is None:
                original = {k['CFBundleIdentifier'] for k in mother.kexts
                            if k.get('_PrelinkExecutableLoadAddr') and not k.get('OSKernelResource')}
                kept = {n for n in images.keys() & original if image.embedded(n).uuid == mother.embedded(n).uuid}
            passed(stage, audit_cpp(path, source, directory, kernel, images, executable, kept))
            stage = 'armv8-and-branches'
            passed(stage, audit_code(image.data, kernel, images, mother, executable, source))
            stage = 'corecrypto'
            passed(stage, audit_integrity(image.data, images, native))
    except (ValueError, KeyError, struct.error, ParseError, StopIteration) as exc:
        checks.append(VerificationCheck(stage, False, str(exc) or type(exc).__name__))
        return VerificationReport(False, tuple(checks))
    return VerificationReport(True, tuple(checks))
