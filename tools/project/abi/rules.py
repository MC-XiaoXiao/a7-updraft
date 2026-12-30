"""Declarative semantic ABI binding solver for target kernelcaches."""
from __future__ import annotations

import json
from pathlib import Path

from project.abi.core import (
    ProviderImage,
    branch_target,
    canonical_moves,
    constructor,
    darwin_major,
    follow_stub,
    match_instructions,
    page_operand,
)
from project.abi.graph import BundleIndex


class RuleSolver:
    """Resolve named bindings from declarative JSON rules against a target ProviderImage."""

    def __init__(self, image: ProviderImage, abi: dict):
        self.image = image
        self.abi = abi
        self.exports: dict[str, int] = abi['symbols']
        self.classes: dict[str, dict] = {c['name']: c for c in abi['classes']}
        self.darwin = darwin_major(image)
        self._ranges: dict[str, list[tuple[int, int]]] = {}
        self._code: dict[str, list[tuple[int, bytes]]] = {}
        self._raw: dict[str, list[tuple[int, bytes]]] = {}
        self._structors: dict[tuple[str, str], tuple[int, int]] = {}
        self._indices: dict[str, BundleIndex] = {}
        self._resolved: dict[str, int] = {}
        self._spec_bindings: dict[str, dict] = {}

    def index(self, bundle: str) -> BundleIndex:
        if bundle not in self._indices:
            self._indices[bundle] = BundleIndex(self.image, bundle, self.abi)
        return self._indices[bundle]

    def _regions(self, bundle: str) -> list[tuple[int, int]]:
        if bundle not in self._ranges:
            self._ranges[bundle], _ = self.image.regions(bundle)
        return self._ranges[bundle]

    def _canonical_code(self, bundle: str) -> list[tuple[int, bytes]]:
        if bundle not in self._code:
            self._code[bundle] = [
                (start, canonical_moves(self.image.read(start, size)))
                for start, size in self._regions(bundle)
            ]
        return self._code[bundle]

    def _raw_code(self, bundle: str) -> list[tuple[int, bytes]]:
        if bundle not in self._raw:
            self._raw[bundle] = [
                (start, self.image.read(start, size))
                for start, size in self._regions(bundle)
            ]
        return self._raw[bundle]

    def structor(self, bundle: str, class_name: str, index: int) -> int:
        key = (bundle, class_name)
        if key not in self._structors:
            vtable = self.exports[f'__ZTV{len(class_name)}{class_name}']
            self._structors[key] = constructor(self.image, self._regions(bundle), vtable)
        return self._structors[key][index]

    def _resolve_ref(self, ref) -> int:
        if isinstance(ref, list) and len(ref) == 2:
            return self.classes[ref[0]]['slots'][ref[1]]
        if isinstance(ref, str) and ref.startswith('@'):
            target_name = ref[1:]
            if target_name not in self._resolved:
                self._resolved[target_name] = self.resolve_one(target_name, self._spec_bindings[target_name])
            return self._resolved[target_name]
        return self.exports[ref]

    def _match_query(self, bundle: str, q: dict) -> list[int]:
        idx = self.index(bundle)
        candidates: list[int] | None = None
        if 'callee_of' in q:
            parent_addr = self._resolve_ref(q['callee_of'])
            parent_fn = idx.func_at(parent_addr)
            if parent_fn is None:
                return []
            candidates = list(dict.fromkeys(parent_fn.calls))
        if 'caller_of' in q:
            target_addr = self._resolve_ref(q['caller_of'])
            target_fn = idx.functions.get(target_addr)
            callers = sorted(target_fn.callers) if target_fn is not None else [
                f.start for f in idx.functions.values() if target_addr in f.calls
            ]
            candidates = callers if candidates is None else [a for a in candidates if a in callers]

        call_names = []
        call_addrs = []
        for c in q.get('calls', ()):
            if isinstance(c, list) or (isinstance(c, str) and c.startswith('@')):
                call_addrs.append(self._resolve_ref(c))
            else:
                call_names.append(c)

        imms = [int(v, 0) if isinstance(v, str) else v for v in q.get('imms', ())]
        hits = idx.query(
            strings=q.get('strings', ()),
            contains_strings=q.get('contains_strings', ()),
            not_strings=q.get('not_strings', ()),
            symbols=q.get('symbols', ()),
            not_symbols=q.get('not_symbols', ()),
            calls=call_names,
            not_calls=q.get('not_calls', ()),
            call_addrs=call_addrs,
            imms=imms,
            vtable_class=q.get('vtable_class'),
            not_vtable=q.get('not_vtable', False),
            min_size=q.get('min_size'),
            max_size=q.get('max_size'),
            tail_shape=q.get('tail_shape'),
            has_tail=q.get('has_tail'),
            min_calls=q.get('min_calls'),
            max_calls=q.get('max_calls'),
            vslots=q.get('vslots', ()),
            candidates=candidates,
        )

        if 'fingerprint' in q:
            hits = [
                a for a in hits
                if match_instructions([(a, canonical_moves(self.image.read(a, idx.functions[a].size)))], q['fingerprint'])
            ]
        if 'select' in q:
            sel = q['select']
            selected = []
            for a in hits:
                fn = idx.functions[a]
                if sel == 'tail':
                    if fn.tail_target is not None:
                        selected.append(fn.tail_target)
                elif isinstance(sel, dict) and 'call' in sel:
                    cidx = sel['call']
                    if 0 <= cidx < len(fn.calls):
                        selected.append(fn.calls[cidx])
            hits = list(dict.fromkeys(selected))
        return hits

    def _match_rule(self, name: str, rule: dict) -> list[int]:
        if 'symbol' in rule:
            sym = rule['symbol']
            if sym == '__ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm' and sym not in self.exports:
                sym = sym[:-1]
            if sym == '__mh_execute_header':
                return [int(next(s['vmaddr'] for s in self.image.segments if s['name'] == '__TEXT'), 16)]
            return [self.exports[sym]]

        if 'vtable' in rule:
            cls, slot = rule['vtable']
            return [self.classes[cls]['slots'][slot]]

        bundle = rule['provider']
        if 'structor' in rule:
            s = rule['structor']
            return [self.structor(bundle, s['class'], s['index'])]

        if 'query' in rule:
            return self._match_query(bundle, rule['query'])

        code = self._raw_code(bundle) if rule.get('raw') else self._canonical_code(bundle)
        candidates: list[int] = []
        patterns = rule.get('fingerprints')
        if patterns is None:
            patterns = [rule['fingerprint']]
            if 'alternate_fingerprint' in rule:
                patterns.append(rule['alternate_fingerprint'])
        for pat in patterns:
            candidates.extend(match_instructions(code, pat))
        candidates = list(dict.fromkeys(candidates))

        if 'tail' in rule:
            tail = rule['tail']
            expected = bytes.fromhex(tail['bytes'])
            ranges = self._regions(bundle)
            matched = []
            for cand in candidates:
                inst = cand + 4 * tail['instruction']
                target = branch_target(inst, self.image.word(inst))
                if any(start <= target <= start + size - len(expected) for start, size in ranges):
                    if canonical_moves(self.image.read(target, len(expected))) == expected:
                        matched.append(cand)
            candidates = matched

        if 'tail_target' in rule:
            targets = set(match_instructions(code, rule['tail_target']))
            first_pat = patterns[0]
            branch_off = 4 * (len(first_pat.split()) - 1)
            candidates = [
                cand for cand in candidates
                if branch_target(cand + branch_off, self.image.word(cand + branch_off)) in targets
            ]

        if 'forwarded_slot' in rule:
            dispatch = rule['forwarded_slot']
            parent = self.classes[dispatch['parent']]
            slot = parent['vtable_slots'] + dispatch['relative_slot']
            candidates = [
                cand for cand in candidates
                if ((self.image.word(cand + 4 * dispatch['instruction']) >> 10) & 4095) == slot
            ]

        if 'reference_symbol' in rule:
            expected = self.exports[rule['reference_symbol']]
            off = rule['reference_offset']
            candidates = [
                cand for cand in candidates
                if page_operand(self.image.word(cand + off), self.image.word(cand + off + 4), cand + off) == expected
            ]

        resolved = []
        for cand in candidates:
            addr = cand + rule.get('offset', 0)
            if rule.get('call_target'):
                addr = follow_stub(self.image, branch_target(addr, self.image.word(addr)))
            elif 'data_address' in rule:
                pc = cand + 4 * rule['data_address']
                addr = page_operand(self.image.word(pc), self.image.word(pc + 4), pc)
                if addr is None:
                    continue
            resolved.append(addr)
        return list(dict.fromkeys(resolved))

    def resolve_one(self, name: str, rule: dict) -> int:
        variants = rule.get('variants')
        if variants:
            base = {k: v for k, v in rule.items() if k != 'variants'}
            # Try darwin-specific variants first, then generic variants.
            ordered = [v for v in variants if v.get('darwin') == self.darwin
                       or isinstance(v.get('darwin'), list) and self.darwin in v['darwin']]
            ordered += [v for v in variants if 'darwin' not in v]
            for variant in ordered:
                merged = {**base, **variant}
                hits = self._match_rule(name, merged)
                if len(hits) == 1:
                    return hits[0]
            raise ValueError(f'ABI rule {name!r}: no unique variant matched (darwin {self.darwin})')
        hits = self._match_rule(name, rule)
        if len(hits) != 1:
            raise ValueError(f'ABI rule {name!r}: expected 1 match, got {len(hits)}')
        return hits[0]

    def resolve_file(self, path: Path) -> dict[str, int]:
        spec = json.loads(path.read_text())
        self._spec_bindings = spec.get('bindings', {})
        self._resolved = {}
        for name, rule in self._spec_bindings.items():
            if name not in self._resolved:
                self._resolved[name] = self.resolve_one(name, rule)
        return dict(self._resolved)
