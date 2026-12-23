"""Restore scalar bytes that a reconstructed-image compactor treated as rel32.

Only unclassified edits are considered. Typed relocation and classic pointer
records have priority. Two structural consumers prove scalar ownership:
bounded UInt8/UInt16 code-offset tables, and a false image-local target in a
shared LINKEDIT range outside that image's load-command payloads.
"""
from bisect import bisect_right
import struct

from project.dyld.cache import uleb
from project.dyld.image import commands


def _linkedit_payloads(data, header):
    """The image's actual tables, rather than its shared segment envelope."""
    ranges = []
    for at, kind, _ in commands(data, header):
        fields = []
        if kind in (0x22, 0x80000022):
            fields = [(at+offset, 1) for offset in range(8, 48, 8)]
        elif kind == 2:
            fields = [(at+8, 16), (at+16, 1)]
        elif kind == 0xb:
            fields = [(at+32, 8), (at+40, 56), (at+48, 4),
                      (at+56, 4), (at+64, 8), (at+72, 8)]
        elif kind in (3, 0x1d, 0x1e, 0x26, 0x29, 0x2b, 0x2e,
                      0x80000033, 0x80000034):
            fields = [(at+8, 1)]
        elif kind == 0x16:
            fields = [(at+8, 4)]
        for field, width in fields:
            start, count = struct.unpack_from('<II', data, field)
            if start and count:
                ranges.append((start, start+count*width))
    return ranges


def _shared_linkedit(audit, linkedit):
    """Another cached image declares the same shared LINKEDIT envelope."""
    expected = tuple(linkedit[key] for key in ('vm', 'size', 'file', 'length'))
    own = audit.donor.images[audit.relative]
    for address in audit.donor.images.values():
        if address == own:
            continue
        for at, kind, _ in commands(audit.donor.data, audit.donor.offset(address)):
            if kind == 0x19 and audit.donor.data[at+8:at+24].rstrip(b'\0') == b'__LINKEDIT':
                if struct.unpack_from('<4Q', audit.donor.data, at+24) == expected:
                    return True
                break
    return False


def _integer_jump_tables(audit, data):
    """Recognize a bounded load whose integer result indexes code in one function."""
    from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
    from capstone.arm64_const import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_SFT_LSL
    decoder = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    decoder.detail = True

    def reg(ins, value):
        name = ins.reg_name(value)
        return name[1:] if name.startswith(('w', 'x')) else name

    text = next((s for s in audit.sections if s['name'] == '__text'), None)
    if text is None:
        return
    starts = [text['vm'], text['vm']+text['size']]
    image_base = next(s['vm'] for s in audit.segments if s['file'] == 0 and s['length'])
    for at, kind, _ in commands(data):
        if kind != 0x26:
            continue
        cursor, size = struct.unpack_from('<II', data, at+8)
        end, address = cursor+size, image_base
        while cursor < end:
            delta, cursor = uleb(data, cursor)
            if not delta:
                break
            address += delta
            if text['vm'] <= address < text['vm']+text['size']:
                starts.append(address)
    starts = sorted(set(starts))
    for file in range(text['file']+4, text['file']+text['size']-23, 4):
        word, = struct.unpack_from('<I', data, file)
        if word & 0x9f000000 != 0x90000000:
            continue
        pc = text['vm']+file-text['file']
        insns = list(decoder.disasm(data[file-4:file+24], pc-4))
        if len(insns) != 7:
            continue
        bound, page, low, origin, load, add, branch = insns
        if [i.mnemonic for i in insns[:4]] != ['and', 'adrp', 'add', 'adr']:
            continue
        if load.mnemonic not in ('ldrb', 'ldrh') or add.mnemonic != 'add' or branch.mnemonic != 'br':
            continue
        if bound.operands[2].type != ARM64_OP_IMM or low.operands[2].type != ARM64_OP_IMM:
            continue
        mask = bound.operands[2].imm
        if mask < 0 or mask & (mask+1):
            continue
        base = reg(page, page.operands[0].reg)
        code = reg(origin, origin.operands[0].reg)
        item = reg(load, load.operands[0].reg)
        if (reg(low, low.operands[0].reg) != base or reg(low, low.operands[1].reg) != base
                or load.operands[1].type != ARM64_OP_MEM
                or reg(load, load.operands[1].mem.base) != base
                or reg(load, load.operands[1].mem.index) != reg(bound, bound.operands[0].reg)
                or load.operands[1].mem.disp
                or reg(add, add.operands[0].reg) != code or reg(add, add.operands[1].reg) != code
                or reg(add, add.operands[2].reg) != item
                or add.operands[2].shift.type != ARM64_SFT_LSL or add.operands[2].shift.value != 2
                or reg(branch, branch.operands[0].reg) != code):
            continue
        width = 1 if load.mnemonic == 'ldrb' else 2
        if load.operands[1].shift.value != width-1:
            continue
        table = page.operands[1].imm+(low.operands[2].imm << low.operands[2].shift.value)
        codebase = origin.operands[1].imm
        index = bisect_right(starts, pc)-1
        begin, end = starts[index:index+2]
        if begin <= codebase < end:
            yield dict(table=table, width=width, count=mask+1, codebase=codebase,
                       function_begin=begin, function_end=end, consumer=load.address)


def restore_compact_scalars(audit, data, candidates):
    """Return (bytes, corrections, remaining) from final unclassified edits."""
    if not candidates:
        return bytes(data), [], []
    result, changes, remaining = bytearray(data), [], []
    linkedit = next((s for s in audit.old_segments if s['name'] == '__LINKEDIT'), None)
    shared = linkedit is not None and _shared_linkedit(audit, linkedit)
    payloads = _linkedit_payloads(audit.donor.data, audit.donor.offset(audit.donor.images[audit.relative]))
    tables = None
    for entry in candidates:
        site, original = entry['donor_site'], entry['donor_value']
        target = site+original
        projected = audit.project(target)
        file, source = entry['file'], entry['source']
        value, = struct.unpack_from('<i', result, file)
        if projected is None or value != projected[0]-source:
            remaining.append(entry)
            continue
        reason, evidence = None, {}
        owner = audit.old_segment(target)
        if shared and owner is not None and owner['name'] == '__LINKEDIT':
            offset = audit.donor.offset(target)
            if not any(start <= offset < end for start, end in payloads):
                reason = 'compact treated unowned shared LINKEDIT bytes as image-local'
                evidence = dict(donor_target=target, donor_target_file=offset)
        if reason is None:
            if tables is None:
                tables = list(_integer_jump_tables(audit, data))
            for table in tables:
                start, width = table['table'], table['width']
                if not start <= source or source+4 > start+table['count']*width:
                    continue
                valid = True
                for index in range((source-start)//width, (source+3-start)//width+1):
                    old = audit.old_address(start+index*width)
                    item, = audit.donor.unpack('B' if width == 1 else 'H', old)
                    destination = table['codebase']+(item << 2)
                    if not table['function_begin'] <= destination < table['function_end']:
                        valid = False
                        break
                if valid:
                    reason = 'compact misclassified bounded integer code-offset table as relative32'
                    evidence = table
                    break
        if reason is None:
            remaining.append(entry)
            continue
        before = bytes(result[file:file+4])
        struct.pack_into('<i', result, file, original)
        changes.append(dict(file=file, source=source, donor_site=site, before=before.hex(),
                            after=result[file:file+4].hex(), reason=reason, evidence=evidence))
    return bytes(result), changes, remaining
