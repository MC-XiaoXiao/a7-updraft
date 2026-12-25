"""Structural function, call-graph, string, and symbol indexer for target kernelcaches."""
from __future__ import annotations

from bisect import bisect_right
from dataclasses import dataclass, field
import struct

from project.abi.core import ProviderImage, adrp_target, branch_target, follow_stub


def _read_cstring(image: ProviderImage, address: int, max_len: int = 128) -> str | None:
    try:
        raw = image.read(address, max_len)
    except ValueError:
        return None
    nul = raw.find(b'\0')
    if nul < 2:
        return None
    chunk = raw[:nul]
    if all(32 <= b < 127 or b in (9, 10, 13) for b in chunk):
        return chunk.decode('ascii')
    return None


def _follow_thunk(image: ProviderImage, address: int) -> int:
    seen = set()
    for _ in range(8):
        if address in seen:
            return address
        seen.add(address)
        try:
            first, second, third = struct.unpack('<3I', image.read(address, 12))
        except ValueError:
            return address
        if (first & 0xfc000000) == 0x14000000:
            nxt = branch_target(address, first)
            if nxt == address:
                return address
            address = nxt
        elif (
            (first & 0x9f00001f) == 0x90000010
            and (second & 0xffc003ff) == 0xf9400210
            and third == 0xd61f0200
        ):
            cell = adrp_target(address, first) + ((second >> 10) & 4095) * 8
            try:
                address = struct.unpack('<Q', image.read(cell, 8))[0]
            except ValueError:
                return address
        else:
            return address
    return address


def _is_prologue(word: int) -> bool:
    # PACIBSP / SUB SP, SP, #imm / STP x.., x.., [sp, #-imm]! (signed imm7 < 0 => bit 21 set)
    if word == 0xd503237f:
        return True
    if (word & 0xff8003ff) == 0xd10003ff:
        return True
    if (word & 0xffc003e0) == 0xa98003e0 and (word & (1 << 21)):
        return True
    return False


def _is_terminator(word: int) -> bool:
    # RET / RETAA / RETAB / BR / BRK / UDF
    return (
        word in (0xd65f03c0, 0xd65f0bff, 0xd65f0fff)
        or (word & 0xfffffc1f) == 0xd61f0000
        or (word & 0xffe0001f) == 0xd4200000
        or word == 0x00000000
    )


def _decode_adr(pc: int, word: int) -> int:
    imm = (((word >> 5) & 0x7ffff) << 2) | ((word >> 29) & 3)
    if imm & (1 << 20):
        imm -= 1 << 21
    return pc + imm


@dataclass
class FunctionInfo:
    start: int
    end: int
    calls: list[int] = field(default_factory=list)
    call_names: set[str] = field(default_factory=set)
    tail_target: int | None = None
    refs: list[int] = field(default_factory=list)
    ref_symbols: set[str] = field(default_factory=set)
    strings: set[str] = field(default_factory=set)
    imms: set[int] = field(default_factory=set)
    vslots: set[int] = field(default_factory=set)
    vtables: list[tuple[str, int]] = field(default_factory=list)
    callers: set[int] = field(default_factory=set)

    @property
    def size(self) -> int:
        return self.end - self.start


class BundleIndex:
    """Per-bundle function/call/string/symbol graph extracted from arm64 machine code."""

    def __init__(self, image: ProviderImage, bundle: str, abi: dict):
        self.image = image
        self.bundle = bundle
        self.exports: dict[str, int] = abi['symbols']
        self.addr_to_symbol: dict[int, str] = {a: n for n, a in self.exports.items()}
        self.regions, _ = image.regions(bundle)
        self.functions: dict[int, FunctionInfo] = {}
        self._starts: list[int] = []
        self._build(abi)

    def _in_text(self, addr: int) -> bool:
        return any(s <= addr < s + n for s, n in self.regions)

    def _collect_data_code_ptrs(self) -> set[int]:
        ptrs: set[int] = set()
        entry = self.image.kexts[self.bundle]
        base = int(entry['_PrelinkExecutableLoadAddr'])
        hdr = self.image.read(base, 32)
        ncmds, sizeofcmds = struct.unpack_from('<II', hdr, 16)
        cmds = self.image.read(base + 32, sizeofcmds)
        pos = 0
        for _ in range(ncmds):
            cmd, cmdsize = struct.unpack_from('<2I', cmds, pos)
            if cmd == 0x19:  # LC_SEGMENT_64
                segname = cmds[pos + 8:pos + 24].rstrip(b'\0')
                nsects = struct.unpack_from('<I', cmds, pos + 64)[0]
                if segname in (b'__DATA_CONST', b'__DATA'):
                    spos = pos + 72
                    for _ in range(nsects):
                        _, _, addr, size = struct.unpack_from('<16s16sQQ', cmds, spos)
                        if size and size % 8 == 0:
                            try:
                                blob = self.image.read(addr, size)
                                for (val,) in struct.iter_unpack('<Q', blob):
                                    if (val & 3) == 0 and self._in_text(val):
                                        ptrs.add(val)
                            except ValueError:
                                pass
                        spos += 80
            pos += cmdsize
        return ptrs

    def _build(self, abi: dict) -> None:
        vtable_map: dict[int, list[tuple[str, int]]] = {}
        seeds: set[int] = set()

        for c in abi['classes']:
            cname = c['name']
            for idx, slot in enumerate(c['slots']):
                if self._in_text(slot):
                    seeds.add(slot)
                    vtable_map.setdefault(slot, []).append((cname, idx))

        for addr in self.exports.values():
            if self._in_text(addr):
                seeds.add(addr)

        seeds.update(self._collect_data_code_ptrs())

        # Pass 1: discover BL targets, code-pointer ADRP+ADD targets, and post-terminator prologues.
        region_words: list[tuple[int, list[int]]] = []
        for start, size in self.regions:
            seeds.add(start)
            ws = [w for (w,) in struct.iter_unpack('<I', self.image.read(start, size))]
            region_words.append((start, ws))
            n = len(ws)
            prev_end = False
            regs: dict[int, int] = {}
            for i, w in enumerate(ws):
                pc = start + i * 4
                if prev_end:
                    if w == 0xd503201f:  # NOP alignment
                        continue
                    if _is_prologue(w):
                        seeds.add(pc)
                    prev_end = False
                top6 = w >> 26
                if top6 == 0x25:  # BL
                    tgt = branch_target(pc, w)
                    if self._in_text(tgt):
                        seeds.add(tgt)
                elif top6 == 0x05:  # B (unconditional)
                    tgt = branch_target(pc, w)
                    if i + 1 < n and _is_prologue(ws[i + 1]):
                        seeds.add(start + (i + 1) * 4)
                    # External/stub tail-call or backward/far jump ends a function before next prologue
                    if not self._in_text(tgt) or abs(tgt - pc) > 0x1000:
                        prev_end = True
                    elif self._in_text(tgt):
                        # If target starts right after a terminator, it's a tail-called helper
                        ti = (tgt - start) // 4
                        if ti > 0 and (_is_terminator(ws[ti - 1]) or (ws[ti - 1] >> 26) == 0x05):
                            seeds.add(tgt)
                elif _is_terminator(w):
                    prev_end = True
                elif (w & 0x9f000000) == 0x90000000:  # ADRP
                    regs[w & 31] = adrp_target(pc, w)
                elif (w & 0xffc00000) == 0x91000000:  # ADD imm12
                    rn = (w >> 5) & 31
                    if rn in regs:
                        target = regs[rn] + ((w >> 10) & 4095)
                        if (target & 3) == 0 and self._in_text(target):
                            seeds.add(target)
                        regs.pop(w & 31, None)

        # Build sorted function ranges per region and extract semantic features.
        for start, ws in region_words:
            end_region = start + len(ws) * 4
            r_starts = sorted(a for a in seeds if start <= a < end_region)
            for idx, fstart in enumerate(r_starts):
                fend = r_starts[idx + 1] if idx + 1 < len(r_starts) else end_region
                info = FunctionInfo(start=fstart, end=fend, vtables=vtable_map.get(fstart, []))
                self.functions[fstart] = info
                self._starts.append(fstart)

                i0 = (fstart - start) // 4
                i1 = (fend - start) // 4
                regs: dict[int, int] = {}
                imm_regs: dict[int, int] = {}
                for i in range(i0, i1):
                    w = ws[i]
                    pc = start + i * 4
                    rd = w & 31
                    top6 = w >> 26
                    if top6 == 0x25:  # BL
                        raw_tgt = branch_target(pc, w)
                        tgt = _follow_thunk(self.image, raw_tgt)
                        info.calls.append(tgt)
                        sym = self.addr_to_symbol.get(tgt)
                        if sym:
                            info.call_names.add(sym)
                        regs.clear()
                        imm_regs.clear()
                    elif top6 == 0x05:  # B
                        raw_tgt = branch_target(pc, w)
                        if not (fstart <= raw_tgt < fend):
                            tgt = _follow_thunk(self.image, raw_tgt)
                            info.calls.append(tgt)
                            info.tail_target = tgt
                            sym = self.addr_to_symbol.get(tgt)
                            if sym:
                                info.call_names.add(sym)
                    elif (w & 0x9f000000) == 0x90000000:  # ADRP
                        regs[rd] = adrp_target(pc, w)
                        imm_regs.pop(rd, None)
                    elif (w & 0x9f000000) == 0x10000000:  # ADR
                        target = _decode_adr(pc, w)
                        regs[rd] = target
                        info.refs.append(target)
                        sym = self.addr_to_symbol.get(target)
                        if sym:
                            info.ref_symbols.add(sym)
                        else:
                            s = _read_cstring(self.image, target)
                            if s is not None:
                                info.strings.add(s)
                    elif (w & 0xffc00000) == 0x91000000:  # ADD imm12
                        rn = (w >> 5) & 31
                        if rn in regs:
                            target = regs[rn] + ((w >> 10) & 4095)
                            info.refs.append(target)
                            sym = self.addr_to_symbol.get(target)
                            if sym:
                                info.ref_symbols.add(sym)
                            else:
                                s = _read_cstring(self.image, target)
                                if s is not None:
                                    info.strings.add(s)
                            regs[rd] = target
                        else:
                            regs.pop(rd, None)
                    elif (w & 0xffc00000) == 0xf9400000:  # LDR Xd, [Xn, #uimm]
                        rn = (w >> 5) & 31
                        off = ((w >> 10) & 4095) * 8
                        if rn in regs:
                            target = regs[rn] + off
                            info.refs.append(target)
                            sym = self.addr_to_symbol.get(target)
                            if sym:
                                info.ref_symbols.add(sym)
                            else:
                                try:
                                    ptr = struct.unpack('<Q', self.image.read(target, 8))[0]
                                    psym = self.addr_to_symbol.get(ptr)
                                    if psym:
                                        info.ref_symbols.add(psym)
                                except ValueError:
                                    pass
                            regs.pop(rd, None)
                        elif off:
                            for j in range(i + 1, min(i + 8, i1)):
                                wj = ws[j]
                                if (wj & 0xfffffc1f) in (0xd63f0000, 0xd61f0000) and ((wj >> 5) & 31) == rd:
                                    info.vslots.add(off // 8)
                                    break
                                if (wj & 31) == rd:
                                    break
                    elif (w & 0x7f800000) == 0x52800000:  # MOVZ
                        shift = ((w >> 21) & 3) * 16
                        val = ((w >> 5) & 0xffff) << shift
                        imm_regs[rd] = val
                        if val >= 0x100:
                            info.imms.add(val)
                        regs.pop(rd, None)
                    elif (w & 0x7f800000) == 0x72800000:  # MOVK
                        shift = ((w >> 21) & 3) * 16
                        val = (imm_regs.get(rd, 0) & ~(0xffff << shift)) | (((w >> 5) & 0xffff) << shift)
                        imm_regs[rd] = val
                        info.imms.add(val)
                        regs.pop(rd, None)
                    elif w == 0xd65f03c0:
                        regs.clear()
                        imm_regs.clear()

        self._starts.sort()
        for fstart, info in self.functions.items():
            for tgt in info.calls:
                callee = self.functions.get(tgt)
                if callee is not None:
                    callee.callers.add(fstart)

    def func_at(self, address: int) -> FunctionInfo | None:
        idx = bisect_right(self._starts, address) - 1
        if idx < 0:
            return None
        info = self.functions[self._starts[idx]]
        return info if info.start <= address < info.end else None

    def tail_shape(self, address: int) -> str | None:
        """Classify a small tail-called helper structurally (offset-independent)."""
        if not self._in_text(address):
            return None
        ws = [w for (w,) in struct.iter_unpack('<I', self.image.read(address, 64))]
        if not ws:
            return None
        # Pure pointer-chain leaf: [ldr x.., [x.., #off]]{1..4} ; ret
        ret_idx = next((i for i, w in enumerate(ws) if w == 0xd65f03c0), None)
        if ret_idx is not None and 1 <= ret_idx <= 4:
            if all((w & 0xffc00000) == 0xf9400000 for w in ws[:ret_idx]):
                return f'ldr64_chain_{ret_idx}'
        # Count-checked indexed load: ldr w.., [x0, #off]; cbz; ... ldr ..., [..., ..., lsl #3]
        if (ws[0] & 0xffc00000) == 0xb9400000 and len(ws) >= 6 and (ws[1] & 0xff000000) == 0x34000000:
            if any((w & 0xffe04c00) == 0xf8604800 or (w & 0xffe04c00) == 0xb8604800 for w in ws[:12]):
                return 'cbz_indexed_load'
        return 'other'

    def query(
        self,
        *,
        strings: list[str] = (),
        contains_strings: list[str] = (),
        not_strings: list[str] = (),
        symbols: list[str] = (),
        not_symbols: list[str] = (),
        calls: list[str] = (),
        not_calls: list[str] = (),
        call_addrs: list[int] = (),
        imms: list[int] = (),
        vtable_class: str | None = None,
        not_vtable: bool = False,
        min_size: int | None = None,
        max_size: int | None = None,
        tail_shape: str | None = None,
        has_tail: bool | None = None,
        min_calls: int | None = None,
        max_calls: int | None = None,
        vslots: list[int] = (),
        candidates: list[int] | None = None,
    ) -> list[int]:
        pool = [self.functions[a] for a in candidates if a in self.functions] if candidates is not None else list(self.functions.values())
        hits: list[int] = []
        for fn in pool:
            if min_size is not None and fn.size < min_size:
                continue
            if max_size is not None and fn.size > max_size:
                continue
            if min_calls is not None and len(fn.calls) < min_calls:
                continue
            if max_calls is not None and len(fn.calls) > max_calls:
                continue
            if vslots and not all(s in fn.vslots for s in vslots):
                continue
            if not_vtable and fn.vtables:
                continue
            if vtable_class is not None and not any(c == vtable_class for c, _ in fn.vtables):
                continue
            if has_tail is True and fn.tail_target is None:
                continue
            if has_tail is False and fn.tail_target is not None:
                continue
            if strings and not all(s in fn.strings for s in strings):
                continue
            if contains_strings and not all(any(sub in s for s in fn.strings) for sub in contains_strings):
                continue
            if not_strings and any(s in fn.strings for s in not_strings):
                continue
            if symbols and not all(s in fn.ref_symbols for s in symbols):
                continue
            if not_symbols and any(s in fn.ref_symbols for s in not_symbols):
                continue
            if calls and not all(c in fn.call_names for c in calls):
                continue
            if not_calls and any(c in fn.call_names for c in not_calls):
                continue
            if call_addrs and not all(a in fn.calls for a in call_addrs):
                continue
            if imms and not all(v in fn.imms for v in imms):
                continue
            if tail_shape is not None:
                if fn.tail_target is None or self.tail_shape(fn.tail_target) != tail_shape:
                    continue
            hits.append(fn.start)
        return hits
