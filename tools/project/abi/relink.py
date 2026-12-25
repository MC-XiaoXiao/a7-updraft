"""Self-describing arm64 Mach-O relocatable object patcher and packer.

A prebuilt driver binary is a standard arm64 MH_OBJECT carrying an embedded
__ABI,__spec section (zlib-compressed JSON). At build time, relink_binary():
  1. Reads and strips __ABI,__spec from the emitted .o (zero residue in kext).
  2. Automatically recomputes vtable slot offsets and field/constant immediates.
  3. Emits a companion vtable assembly unit when the spec declares vtables.
  4. Resolves convention symbols (__abi_ctor_*, __abi_dtor_*, __abi_super_*_slot_*)
     and rewrites/merges LC_SYMTAB + LC_DYSYMTAB cleanly.
"""
from __future__ import annotations

import json
from pathlib import Path
import struct
import zlib


MH_MAGIC_64 = 0xfeedfacf
MH_OBJECT = 1
LC_SYMTAB = 0x2
LC_DYSYMTAB = 0xb
LC_SEGMENT_64 = 0x19

N_TYPE = 0x0e
N_UNDF = 0x00
N_EXT = 0x01
N_STAB = 0xe0

ABI_SEGMENT = '__ABI'
ABI_SECTION = '__spec'


def _ldst_scale(word: int) -> int:
    if (word & 0x3b000000) != 0x39000000:
        raise ValueError(f'expected unsigned-offset load/store, got {word:#010x}')
    size = (word >> 30) & 3
    v = (word >> 26) & 1
    opc = (word >> 22) & 3
    if v:
        return 16 if (size == 0 and (opc & 2)) else (1 << size)
    return 1 << size


def patch_instruction(word: int, kind: str, value: int) -> int:
    if kind in ('ldst_uimm12', 'vslot', 'ldst'):
        scale = _ldst_scale(word)
        if value < 0 or value % scale != 0 or value // scale >= 4096:
            raise ValueError(f'{kind} value {value} invalid for scale {scale} in {word:#010x}')
        return (word & ~(0xfff << 10)) | ((value // scale) << 10)
    if kind in ('addsub_imm12', 'addsub'):
        if (word & 0x1f800000) != 0x11000000:
            raise ValueError(f'expected add/sub immediate, got {word:#010x}')
        if value < 0:
            # A smaller native parent reverses the indexed-field bias.
            word ^= 1 << 30
            value = -value
        shifted = (word >> 22) & 1
        imm = value >> 12 if shifted else value
        if value < 0 or (shifted and (value & 0xfff)) or imm >= 4096:
            raise ValueError(f'{kind} value {value} out of range for {word:#010x}')
        return (word & ~(0xfff << 10)) | (imm << 10)
    if kind in ('movz_imm16', 'movz'):
        if (word & 0x7f800000) != 0x52800000:
            raise ValueError(f'expected movz immediate, got {word:#010x}')
        if not 0 <= value < 65536:
            raise ValueError(f'{kind} value {value} out of range for {word:#010x}')
        return (word & ~(0xffff << 5)) | (value << 5)
    if kind == 'raw_u32':
        return value & 0xffffffff
    raise ValueError(f'unsupported patch kind: {kind!r}')


def _apply_instruction_patch(buf: bytearray, file_off: int, patch: dict, constants: dict, slot_maps: dict) -> None:
    kind = patch['k']
    actual = struct.unpack_from('<I', buf, file_off)[0]
    expected = int(patch['exp'], 16) if isinstance(patch['exp'], str) else patch['exp']
    if actual != expected:
        raise ValueError(f'patch +{file_off:#x}: expected {expected:#010x}, found {actual:#010x}')

    if kind == 'vslot':
        val = (slot_maps[patch['cls']][patch['slot']] - patch.get('base_slot', 0)) * 8
        op = 'addsub' if 'base_slot' in patch else 'vslot'
        struct.pack_into('<I', buf, file_off, patch_instruction(actual, op, val))
    elif kind == 'pair_addsub':
        # 2 consecutive instructions: [add ..., #hi, lsl #12], [add/ldst ..., #lo]
        actual2 = struct.unpack_from('<I', buf, file_off + 4)[0]
        exp2 = int(patch['exp2'], 16) if isinstance(patch['exp2'], str) else patch['exp2']
        if actual2 != exp2:
            raise ValueError(f'patch +{file_off+4:#x}: expected {exp2:#010x}, found {actual2:#010x}')
        val = constants[patch['p']] + patch.get('add', 0)
        k2 = patch.get('k2', 'addsub')
        struct.pack_into('<I', buf, file_off, patch_instruction(actual, 'addsub', val & ~0xfff))
        struct.pack_into('<I', buf, file_off + 4, patch_instruction(actual2, k2, val & 0xfff))
    elif kind == 'indirect2':
        # 2-slot in-place NOP padding: [nop], [orig_inst]
        # When constants[outer] is present (>0):
        #   slot0 = ldr x<scratch>, [x<base>, #outer]
        #   slot1 = orig_inst with base=scratch and imm=constants[inner]
        # Otherwise:
        #   slot0 stays nop; slot1 optionally updated with constants[direct] if specified.
        actual2 = struct.unpack_from('<I', buf, file_off + 4)[0]
        exp2 = int(patch['exp2'], 16) if isinstance(patch['exp2'], str) else patch['exp2']
        if actual2 != exp2:
            raise ValueError(f'patch +{file_off+4:#x}: expected {exp2:#010x}, found {actual2:#010x}')
        outer_val = constants.get(patch['outer'])
        if outer_val:
            base = (actual2 >> 5) & 31
            scratch = patch['scratch']
            if outer_val % 8 != 0 or outer_val // 8 >= 4096:
                raise ValueError(f'indirect2 outer offset {outer_val} invalid')
            ldr_state = 0xf9400000 | ((outer_val // 8) << 10) | (base << 5) | scratch
            inner_val = constants[patch['inner']] + patch.get('inner_add', 0)
            rewritten = (actual2 & ~(31 << 5)) | (scratch << 5)
            rewritten = patch_instruction(rewritten, patch.get('k2', 'ldst'), inner_val)
            struct.pack_into('<I', buf, file_off, ldr_state)
            struct.pack_into('<I', buf, file_off + 4, rewritten)
        elif 'direct' in patch and patch['direct'] in constants:
            dval = constants[patch['direct']] + patch.get('direct_add', 0)
            struct.pack_into('<I', buf, file_off + 4, patch_instruction(actual2, patch.get('k2', 'ldst'), dval))
    elif kind == 'cond_u32':
        flag = bool(constants.get(patch['flag']))
        words = patch['on'] if flag else patch.get('off_words')
        if words is not None:
            for i, w in enumerate(words):
                val = int(w, 16) if isinstance(w, str) else w
                struct.pack_into('<I', buf, file_off + 4 * i, val & 0xffffffff)
    else:
        val = constants[patch['p']] + patch.get('add', 0)
        struct.pack_into('<I', buf, file_off, patch_instruction(actual, kind, val))


def parse_macho_object(data: bytes | bytearray) -> dict:
    magic, cputype, cpusubtype, filetype, ncmds, sizeofcmds, flags, _ = struct.unpack_from('<8I', data, 0)
    if magic != MH_MAGIC_64 or filetype != MH_OBJECT:
        raise ValueError(f'expected 64-bit Mach-O object, got magic={magic:#x} filetype={filetype}')
    sections: dict[tuple[str, str], dict] = {}
    section_list: list[dict] = []
    segment_cmd = None
    symtab = None
    dysymtab = None
    pos = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from('<2I', data, pos)
        if cmd == LC_SEGMENT_64:
            seg_fields = list(struct.unpack_from('<16sQQQQiiII', data, pos + 8))
            segment_cmd = {'cmd_offset': pos, 'cmdsize': cmdsize, 'fields': seg_fields}
            nsects = seg_fields[7]
            spos = pos + 72
            for idx in range(nsects):
                sname, segname, addr, size, offset, align, reloff, nreloc, sflags = struct.unpack_from(
                    '<16s16sQQIIIII', data, spos
                )
                sec = {
                    'index': idx,
                    'header_offset': spos,
                    'segment': segname.rstrip(b'\0').decode(),
                    'section': sname.rstrip(b'\0').decode(),
                    'addr': addr,
                    'size': size,
                    'offset': offset,
                    'align': align,
                    'reloff': reloff,
                    'nreloc': nreloc,
                    'flags': sflags,
                }
                sections[(sec['segment'], sec['section'])] = sec
                section_list.append(sec)
                spos += 80
        elif cmd == LC_SYMTAB:
            symoff, nsyms, stroff, strsize = struct.unpack_from('<4I', data, pos + 8)
            symtab = {'cmd_offset': pos, 'symoff': symoff, 'nsyms': nsyms, 'stroff': stroff, 'strsize': strsize}
        elif cmd == LC_DYSYMTAB:
            dysymtab = {'cmd_offset': pos, 'fields': list(struct.unpack_from('<18I', data, pos + 8))}
        pos += cmdsize
    if segment_cmd is None or symtab is None:
        raise ValueError('Mach-O object missing LC_SEGMENT_64 or LC_SYMTAB')
    return {
        'ncmds': ncmds,
        'sizeofcmds': sizeofcmds,
        'segment': segment_cmd,
        'sections': sections,
        'section_list': section_list,
        'symtab': symtab,
        'dysymtab': dysymtab,
    }


def _extract_and_strip_spec(data: bytes) -> tuple[bytearray, dict | None]:
    parsed = parse_macho_object(data)
    key = (ABI_SEGMENT, ABI_SECTION)
    if key not in parsed['sections']:
        return bytearray(data), None

    sec = parsed['sections'][key]
    if sec['index'] != len(parsed['section_list']) - 1 or sec['nreloc'] != 0:
        raise ValueError('__ABI,__spec must be the final section with zero relocations')
    raw_spec = data[sec['offset']:sec['offset'] + sec['size']]
    spec = json.loads(zlib.decompress(raw_spec).decode())

    # Remove the trailing __ABI,__spec section header (80 bytes) and its data payload.
    hdr_end = 32 + parsed['sizeofcmds']
    sec_hdr_pos = sec['header_offset']
    seg = parsed['segment']
    seg_fileoff = seg['fields'][3]
    seg_filesize = seg['fields'][4]
    data_start = sec['offset']
    data_end = seg_fileoff + seg_filesize

    # Everything between data_start and data_end belongs to __ABI,__spec (and trailing alignment padding).
    removed_data = data_end - data_start
    # Keep segment fileoff 8-byte aligned after removing the 80-byte section header.
    head = bytearray(data[:sec_hdr_pos])
    head.extend(data[sec_hdr_pos + 80:hdr_end])
    new_seg_fileoff = seg_fileoff - 80
    pad_len = new_seg_fileoff - len(head)
    head.extend(b'\0' * pad_len)

    body = bytearray(data[seg_fileoff:data_start])
    tail = bytearray(data[data_end:])
    out = bytearray(head)
    out.extend(body)
    out.extend(tail)

    # Update mach_header_64.sizeofcmds
    struct.pack_into('<I', out, 20, parsed['sizeofcmds'] - 80)

    # Update LC_SEGMENT_64 header
    seg_pos = seg['cmd_offset']
    struct.pack_into('<I', out, seg_pos + 4, seg['cmdsize'] - 80)
    new_vmsize = sec['addr'] - seg['fields'][1]
    new_filesize = seg_filesize - removed_data
    new_nsects = seg['fields'][7] - 1
    seg_fields = list(seg['fields'])
    seg_fields[2] = new_vmsize
    seg_fields[3] = new_seg_fileoff
    seg_fields[4] = new_filesize
    seg_fields[7] = new_nsects
    struct.pack_into('<16sQQQQiiII', out, seg_pos + 8, *seg_fields)

    # Update remaining section headers: offset -= 80; reloff -= (80 + removed_data)
    rel_delta = 80 + removed_data
    for other in parsed['section_list'][:-1]:
        opos = other['header_offset']
        new_off = other['offset'] - 80 if other['offset'] else 0
        new_reloff = other['reloff'] - rel_delta if other['reloff'] else 0
        struct.pack_into('<I', out, opos + 48, new_off)
        struct.pack_into('<I', out, opos + 56, new_reloff)

    # Update LC_SYMTAB (shifted earlier by 80 bytes in load commands)
    sym_pos = parsed['symtab']['cmd_offset'] - 80
    sym = parsed['symtab']
    struct.pack_into(
        '<4I', out, sym_pos + 8,
        sym['symoff'] - rel_delta, sym['nsyms'], sym['stroff'] - rel_delta, sym['strsize']
    )
    if parsed['dysymtab'] is not None:
        dys_pos = parsed['dysymtab']['cmd_offset'] - 80
        fields = list(parsed['dysymtab']['fields'])
        for idx in (6, 8, 10, 12, 14, 16):
            if fields[idx]:
                fields[idx] -= rel_delta
        struct.pack_into('<18I', out, dys_pos + 8, *fields)

    return out, spec


def embed_spec(obj_bytes: bytes, spec: dict) -> bytes:
    """Append a compressed __ABI,__spec section to a clean arm64 Mach-O MH_OBJECT."""
    parsed = parse_macho_object(obj_bytes)
    if (ABI_SEGMENT, ABI_SECTION) in parsed['sections']:
        raise ValueError('object already contains __ABI,__spec')

    payload = zlib.compress(json.dumps(spec, separators=(',', ':')).encode(), level=9)
    aligned_payload = payload + b'\0' * ((-len(payload)) % 8)

    seg = parsed['segment']
    seg_fileoff = seg['fields'][3]
    seg_filesize = seg['fields'][4]
    seg_vmaddr = seg['fields'][1]
    seg_vmsize = seg['fields'][2]
    hdr_end = 32 + parsed['sizeofcmds']

    # Insert new 80-byte section header right after existing section headers.
    insert_pos = seg['cmd_offset'] + seg['cmdsize']
    new_sec_addr = (seg_vmaddr + seg_vmsize + 7) & ~7
    pad_before = (seg_fileoff + seg_filesize + 7) & ~7
    pre_pad = pad_before - (seg_fileoff + seg_filesize)
    new_sec_off = pad_before + 80
    added_data = pre_pad + len(aligned_payload)
    rel_delta = 80 + added_data

    sec_hdr = struct.pack(
        '<16s16sQQIIIIIIII',
        ABI_SECTION.encode().ljust(16, b'\0'),
        ABI_SEGMENT.encode().ljust(16, b'\0'),
        new_sec_addr,
        len(payload),
        new_sec_off,
        3,  # align = 2^3
        0,  # reloff
        0,  # nreloc
        0,  # flags
        0, 0, 0,
    )

    out = bytearray(obj_bytes[:insert_pos])
    out.extend(sec_hdr)
    out.extend(obj_bytes[insert_pos:hdr_end])
    new_seg_fileoff = seg_fileoff + 80
    out.extend(b'\0' * (new_seg_fileoff - len(out)))
    out.extend(obj_bytes[seg_fileoff:seg_fileoff + seg_filesize])
    out.extend(b'\0' * pre_pad)
    out.extend(aligned_payload)
    out.extend(obj_bytes[seg_fileoff + seg_filesize:])

    struct.pack_into('<I', out, 20, parsed['sizeofcmds'] + 80)

    seg_pos = seg['cmd_offset']
    struct.pack_into('<I', out, seg_pos + 4, seg['cmdsize'] + 80)
    seg_fields = list(seg['fields'])
    seg_fields[2] = (new_sec_addr - seg_vmaddr) + len(payload)
    seg_fields[3] = new_seg_fileoff
    seg_fields[4] = seg_filesize + added_data
    seg_fields[7] = seg['fields'][7] + 1
    struct.pack_into('<16sQQQQiiII', out, seg_pos + 8, *seg_fields)

    for other in parsed['section_list']:
        opos = other['header_offset']
        if other['offset']:
            struct.pack_into('<I', out, opos + 48, other['offset'] + 80)
        if other['reloff']:
            struct.pack_into('<I', out, opos + 56, other['reloff'] + rel_delta)

    sym_pos = parsed['symtab']['cmd_offset'] + 80
    sym = parsed['symtab']
    struct.pack_into(
        '<4I', out, sym_pos + 8,
        sym['symoff'] + rel_delta, sym['nsyms'], sym['stroff'] + rel_delta, sym['strsize']
    )
    if parsed['dysymtab'] is not None:
        dys_pos = parsed['dysymtab']['cmd_offset'] + 80
        fields = list(parsed['dysymtab']['fields'])
        for idx in (6, 8, 10, 12, 14, 16):
            if fields[idx]:
                fields[idx] += rel_delta
        struct.pack_into('<18I', out, dys_pos + 8, *fields)

    return bytes(out)


def _rewrite_symbols(buf: bytearray, parsed: dict, renames: dict[str, str]) -> bytearray:
    if not renames:
        return buf
    symtab = parsed['symtab']
    symoff, nsyms, stroff, strsize = symtab['symoff'], symtab['nsyms'], symtab['stroff'], symtab['strsize']
    if stroff + strsize != len(buf):
        raise ValueError('LC_SYMTAB string table is not at the end of Mach-O object')
    strtab = bytes(buf[stroff:stroff + strsize])

    entries = []
    for idx in range(nsyms):
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBHQ', buf, symoff + idx * 16)
        end = strtab.index(b'\0', n_strx)
        name = strtab[n_strx:end].decode()
        is_undef = not (n_type & N_STAB) and (n_type & N_TYPE) == N_UNDF
        if is_undef and name in renames:
            name = renames[name]
        entries.append([idx, name, n_type, n_sect, n_desc, n_value])

    by_name: dict[str, list[int]] = {}
    for entry in entries:
        if bool(entry[2] & N_EXT) and not (entry[2] & N_STAB):
            by_name.setdefault(entry[1], []).append(entry[0])

    canonical_old: dict[int, int] = {}
    dropped: set[int] = set()
    for name, indices in by_name.items():
        if len(indices) == 1:
            continue
        defined = [i for i in indices if (entries[i][2] & N_TYPE) != N_UNDF]
        keep = defined[0] if defined else indices[0]
        for i in indices:
            if i != keep:
                if (entries[i][2] & N_TYPE) != N_UNDF:
                    raise ValueError(f'conflicting defined symbols for {name}')
                canonical_old[i] = keep
                dropped.add(i)

    locals_group, extdefs_group, undefs_group = [], [], []
    for entry in entries:
        if entry[0] in dropped:
            continue
        n_type = entry[2]
        if (n_type & N_STAB) or not (n_type & N_EXT):
            locals_group.append(entry)
        elif (n_type & N_TYPE) == N_UNDF:
            undefs_group.append(entry)
        else:
            extdefs_group.append(entry)

    ordered = [*locals_group, *extdefs_group, *undefs_group]
    old_to_new = {entry[0]: new_idx for new_idx, entry in enumerate(ordered)}
    for old_idx, kept_old in canonical_old.items():
        old_to_new[old_idx] = old_to_new[kept_old]

    for sec in parsed['section_list']:
        reloff = sec['reloff']
        for r in range(sec['nreloc']):
            r_addr, r_word = struct.unpack_from('<iI', buf, reloff + r * 8)
            if (r_word >> 27) & 1:
                old_sym = r_word & 0xffffff
                new_sym = old_to_new[old_sym]
                if new_sym != old_sym:
                    struct.pack_into('<iI', buf, reloff + r * 8, r_addr, (r_word & ~0xffffff) | new_sym)

    new_strtab = bytearray(b'\0')
    str_offsets: dict[str, int] = {'': 0}
    new_symbytes = bytearray()
    for _, name, n_type, n_sect, n_desc, n_value in ordered:
        off = str_offsets.get(name)
        if off is None:
            off = len(new_strtab)
            str_offsets[name] = off
            new_strtab.extend(name.encode() + b'\0')
        new_symbytes.extend(struct.pack('<IBBHQ', off, n_type, n_sect, n_desc, n_value))
    while len(new_strtab) % 8:
        new_strtab.append(0)

    new_stroff = symoff + len(new_symbytes)
    result = bytearray(buf[:symoff])
    result.extend(new_symbytes)
    result.extend(new_strtab)

    struct.pack_into('<4I', result, symtab['cmd_offset'] + 8, symoff, len(ordered), new_stroff, len(new_strtab))
    if parsed['dysymtab'] is not None:
        fields = list(parsed['dysymtab']['fields'])
        fields[0] = 0
        fields[1] = len(locals_group)
        fields[2] = len(locals_group)
        fields[3] = len(extdefs_group)
        fields[4] = len(locals_group) + len(extdefs_group)
        fields[5] = len(undefs_group)
        struct.pack_into('<18I', result, parsed['dysymtab']['cmd_offset'] + 8, *fields)
    return result


def _emit_vtables(vtables: list[dict], abi: dict, extra_bindings: dict[str, int]) -> str:
    """Synthesize updated class and OSMetaClass vtables from target parent layouts."""
    classes = abi['provider_classes']
    exports = abi['provider_exports']
    named = {addr: name for name, addr in exports.items()}
    slot_maps = abi['slot_maps']
    meta_slots = abi['meta_vtable_slots']
    prefix = abi.get('native_symbol_prefix', '_abi_native_')

    def sym_for(address: int) -> str:
        if address in named:
            return named[address]
        name = f'{prefix}{address:x}'
        extra_bindings[name] = address
        return name

    lines = ['.section __DATA_CONST,__const']
    for item in vtables:
        cls_name = item['class']
        parent_name = item['parent']
        parent = classes[parent_name]
        smap = slot_maps[parent_name]
        old_parent_count = item['old_parent_slots']
        new_parent_count = len(parent['slots'])
        entries = [sym_for(a) for a in parent['slots']]

        overrides = dict(item['overrides'])
        for flag, methods in item.get('conditional_overrides', {}).items():
            if abi['constants'][flag]:
                overrides.update(methods)
        for old_idx_s, method_sym in overrides.items():
            if isinstance(old_idx_s, str) and old_idx_s.startswith('@'):
                sym_addr = exports[old_idx_s[1:]]
                cur = parent
                target = None
                while cur is not None:
                    if sym_addr in cur['slots']:
                        target = cur['slots'].index(sym_addr)
                        break
                    cur = classes.get(cur.get('super'))
                if target is None:
                    raise ValueError(f'symbol {old_idx_s[1:]} not found in {parent_name} inheritance chain')
            else:
                old_idx = int(old_idx_s)
                target = smap[old_idx] if old_idx < old_parent_count else new_parent_count + old_idx - old_parent_count
            while len(entries) <= target:
                entries.append('0')
            entries[target] = method_sym

        if not item.get('meta_only'):
            vtable_sym = item.get('vtable', f'__ZTV{len(cls_name)}{cls_name}')
            lines += ['.p2align 3', f'.globl {vtable_sym}', f'{vtable_sym}:', '.quad 0, 0']
            if 'address_point' in item:
                lines += [f'.private_extern {item["address_point"]}', f'{item["address_point"]}:']
            lines += ['.quad ' + e for e in entries]

        if 'meta_overrides' in item:
            meta_entries = [sym_for(a) for a in meta_slots]
            for old_idx_s, method_sym in item['meta_overrides'].items():
                old_idx = int(old_idx_s)
                target = old_idx if item.get('meta_native_indices') else (old_idx if old_idx < 12 else old_idx + 1)
                meta_entries[target] = method_sym
            msym = item['meta_vtable']
            lines += ['.p2align 3', f'.private_extern {msym}', f'{msym}:', '.quad 0, 0']
            lines += ['.quad ' + e for e in meta_entries]
    return '\n'.join(lines) + '\n'


def _resolve_convention_symbols(
    buf: bytearray, parsed: dict, abi: dict, extra_bindings: dict[str, int]
) -> dict[str, str]:
    """Automatically bind __abi_super_<Parent>_slot_<i> and handle _ptmf2ptf ABI suffix."""
    symtab = parsed['symtab']
    strtab = bytes(buf[symtab['stroff']:symtab['stroff'] + symtab['strsize']])
    exports = abi.get('provider_exports', {})
    slot_maps = abi.get('slot_maps', {})
    renames: dict[str, str] = {}

    for idx in range(symtab['nsyms']):
        n_strx, n_type, _, _, _ = struct.unpack_from('<IBBHQ', buf, symtab['symoff'] + idx * 16)
        if (n_type & N_STAB) or (n_type & N_TYPE) != N_UNDF:
            continue
        end = strtab.index(b'\0', n_strx)
        name = strtab[n_strx:end].decode()
        if name == '__ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm' and exports and name not in exports:
            renames[name] = name[:-1]
        elif name.startswith('__abi_super_') and '_slot_' in name:
            rest = name.removeprefix('__abi_super_')
            parent, slot_s = rest.rsplit('_slot_', 1)
            new_slot = slot_maps[parent][int(slot_s)]
            native_vtbl = exports[f'__ZTV{len(parent)}{parent}']
            extra_bindings[name] = native_vtbl + 16 + 8 * new_slot
        elif name.startswith('__abi_vtbl_'):
            parent = name.removeprefix('__abi_vtbl_')
            renames[name] = f'__ZTV{len(parent)}{parent}'
    return renames


def relink_binary(
    source: Path,
    output: Path,
    abi: dict,
    *,
    vtable_asm_out: Path | None = None,
    extra_bindings: dict[str, int] | None = None,
) -> tuple[Path, Path | None]:
    """Patch a self-describing arm64 relocatable binary for the target ABI.

    Returns (patched_object_path, optional_generated_vtable_asm_path).
    """
    buf, spec = _extract_and_strip_spec(source.read_bytes())
    parsed = parse_macho_object(buf)
    bindings = extra_bindings if extra_bindings is not None else {}

    constants = abi.get('constants', {})
    slot_maps = abi.get('slot_maps', {})

    if spec is not None:
        default_sec = spec.get('section', '__TEXT,__text')
        for patch in spec.get('instructions', ()):
            if 'if' in patch and not constants[patch['if']]:
                continue
            seg, sec_name = patch.get('sec', default_sec).split(',', 1)
            sec = parsed['sections'][(seg, sec_name)]
            offset = patch['off']
            file_off = sec['offset'] + offset
            _apply_instruction_patch(buf, file_off, patch, constants, slot_maps)

    renames = dict(abi.get('symbol_renames', {}))
    renames.update(_resolve_convention_symbols(buf, parsed, abi, bindings))
    buf = _rewrite_symbols(buf, parsed, renames)

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(buf)

    vtable_path = None
    if spec and spec.get('vtables') and vtable_asm_out is not None:
        vtable_asm_out.parent.mkdir(parents=True, exist_ok=True)
        vtable_asm_out.write_text(_emit_vtables(spec['vtables'], abi, bindings))
        vtable_path = vtable_asm_out

    return output, vtable_path
