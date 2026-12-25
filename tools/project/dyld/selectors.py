"""Recover selector aliases from donor instructions and local selector records.

Adapted from CelestialSayuki/n56-patcher's resolve_pending.py (GPL-3.0),
commit 26cf67d8283ebac0e9254e7d17df7c10d5040169. Donor section projection
and native function boundaries replace cache-version and offset profiles.
"""
from bisect import bisect_right
import struct

from project.dyld.recover import DonorCache, _SwiftDescriptors
from project.dyld.image import function_starts


def restore_selector_aliases(raw, donor_path, library, pending):
    from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
    from capstone.arm64_const import ARM64_OP_REG
    data = bytearray(raw)
    donor = DonorCache(donor_path)
    audit = _SwiftDescriptors(donor, data, library)
    decoder = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    decoder.detail = True

    def file(address):
        region = next(s for s in audit.segments if s['vm'] <= address < s['vm']+s['length'])
        return region['file']+address-region['vm']

    names = {}
    for section in audit.sections:
        if section['name'] != '__objc_selrefs':
            continue
        for slot in range(section['vm'], section['vm']+section['size'], 8):
            pointer, = struct.unpack_from('<Q', data, file(slot))
            start = file(pointer)
            names.setdefault(bytes(data[start:data.index(0, start)]), slot)
    starts = sorted(function_starts(donor.data, donor.offset(donor.images[library])))
    functions = {}

    def pages(original, wanted):
        index = bisect_right(starts, original)-1
        begin = starts[index]
        end = starts[index+1] if index+1 < len(starts) else original+4
        if begin not in functions:
            from collections import defaultdict
            previous = defaultdict(list)
            offset = donor.offset(begin)
            insns = {i.address:i for i in decoder.disasm(donor.data[offset:offset+end-begin], begin)}
            for pc, ins in insns.items():
                successors = [pc+4]
                if ins.mnemonic in ('ret', 'br'):
                    successors = []
                elif ins.mnemonic == 'b':
                    successors = [ins.operands[0].imm]
                elif ins.mnemonic.startswith('b.') or ins.mnemonic in ('cbz','cbnz','tbz','tbnz'):
                    successors.append(ins.operands[-1].imm)
                for target in successors:
                    if begin <= target < end:
                        previous[target].append(pc)
            functions[begin] = insns, previous
        insns, previous = functions[begin]

        def value(at, register, seen):
            key = at, register
            if key in seen or not previous[at]:
                return {None}
            found = set()
            for pc in previous[at]:
                ins = insns[pc]
                writes = {ins.reg_name(r) for r in ins.regs_access()[1]}
                if ins.mnemonic.startswith('bl') and register in ('x'+str(i) for i in range(19)):
                    found.add(None)
                elif register not in writes:
                    found.update(value(pc, register, seen|{key}))
                elif ins.mnemonic == 'adrp':
                    found.add(ins.operands[1].imm)
                elif ins.mnemonic == 'mov' and ins.operands[1].type == ARM64_OP_REG:
                    found.update(value(pc, ins.reg_name(ins.operands[1].reg), seen|{key}))
                else:
                    found.add(None)
            return found
        return value(original, wanted, set())

    patches, left = [], []
    for site in pending:
        pc = int(site, 16) if isinstance(site, str) else site
        position = file(pc)
        word, = struct.unpack_from('<I', data, position)
        wanted = 'x'+str((word >> 5) & 31)
        original = audit.old_address(pc)
        roots = pages(original, wanted)
        old_word = donor.unpack('I', original)[0]
        targets = set()
        for page in roots:
            if page is None:
                targets.add(None)
                continue
            start = donor.offset(page+(old_word >> 10 & 4095))
            targets.add(bytes(donor.data[start:donor.data.find(b'\0', start)]))
        if len(targets) != 1 or None in targets:
            left.append(hex(pc))
            continue
        name, = targets
        if name not in names:
            left.append(hex(pc))
            continue
        delta = names[name]-pc
        if not -(1 << 20) <= delta < (1 << 20) or delta % 4:
            left.append(hex(pc))
            continue
        replacement = 0x58000000 | ((delta >> 2 & 0x7ffff) << 5) | (word & 31)
        struct.pack_into('<I', data, position, replacement)
        patches.append(dict(pc=pc, selector=name.decode(), slot=names[name]))
    donor.data.close()
    donor.stream.close()
    return data, patches, left
