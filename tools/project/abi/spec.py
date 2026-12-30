"""Generic declarative ABI family registry and resolver driven by abi/families/*.json."""
from __future__ import annotations

from copy import copy
import hashlib
from importlib import import_module
import json
from pathlib import Path
import struct

from project import ROOT
from project.abi.core import (
    ProviderContext,
    ProviderImage,
    adrp_target,
    branch_target,
    calls,
    canonical_mov,
    canonical_moves,
    constructor,
    darwin_major,
    match_instructions,
    require_arm64,
    resolve as follow_stub,
    words,
)
from project.abi.cxx import bind_overrides, bind_tail_slots
from project.abi.rules import RuleSolver

SPECS_DIR = ROOT / 'abi/families'


def discover_families(specs_dir: Path = SPECS_DIR) -> dict[str, dict]:
    """Discover all ABI families declared under abi/families/*.json."""
    found: dict[str, dict] = {}
    paths = sorted(specs_dir.glob('*.json'))
    if specs_dir == SPECS_DIR:
        # Carried A7 objects keep their S8000 provider contracts alongside the binary.
        paths.extend(sorted((ROOT / 'drivers').glob('*/*/ABI.json')))
    for path in paths:
        spec = json.loads(path.read_text())
        found[spec['family']] = {'path': path, 'resolver': spec.get('resolver')}
    return found


def resolve_families(names: list[str], source: Path, kernel: Path, directory: Path, *, cache=None) -> dict:
    """Resolve one or more Family ABI providers and merge their outputs."""
    if cache is None:
        cache = {}
    registry = discover_families()
    merged = {
        'constants': {},
        'slot_maps': {},
        'bindings': {},
        'symbol_renames': {},
        'classes': {},
        'generated_sources': {},
        'provider_classes': {},
        'provider_exports': {},
        'meta_vtable_slots': [],
    }
    provider = (source, kernel)
    for name in dict.fromkeys(names):
        if name not in registry:
            raise ValueError(f'unknown ABI family: {name!r}')
        if provider not in cache:
            cache[provider] = ProviderContext.load(source, kernel, directory)
        key = (source, kernel, directory, name)
        if key not in cache:
            cache[key] = resolve_spec(registry[name]['path'], source, kernel, directory, ctx=cache[provider])
        part = cache[key]
        for field in ('constants', 'slot_maps', 'bindings', 'symbol_renames', 'classes', 'generated_sources'):
            merged[field].update(part.get(field, {}))
        if part.get('native_symbol_prefix'):
            merged['native_symbol_prefix'] = part['native_symbol_prefix']
        if part.get('provider_classes'):
            merged['provider_classes'] = part['provider_classes']
        if part.get('provider_exports'):
            merged['provider_exports'] = part['provider_exports']
        if part.get('meta_vtable_slots'):
            merged['meta_vtable_slots'] = part['meta_vtable_slots']
    return merged


def _image_with_starts(ctx: ProviderContext) -> ProviderImage:
    image = copy(ctx.image)
    image.function_starts = sorted({a for c in ctx.classes.values() for a in c['slots'] if a})
    return image


class SpecResolver:
    """Evaluate a declarative abi/families/<name>.json specification."""

    def __init__(self, spec: dict, source: Path, kernel: Path, directory: Path, ctx: ProviderContext):
        self.spec = spec
        self.source = source
        self.kernel = kernel
        self.directory = directory
        self.ctx = ctx
        self.image = ctx.image
        self.classes = ctx.classes
        self.exports = ctx.exports
        self.abi = ctx.abi
        self.darwin = darwin_major(self.image)
        self.solver = RuleSolver(self.image, self.abi)
        self.probes: dict[str, object] = {}
        self.vars: dict[str, object] = {}
        self.bindings: dict[str, int] = {}
        self.constants: dict[str, int] = {}
        self.slot_maps: dict[str, dict[int, int]] = {}
        self.symbol_renames: dict[str, str] = {}
        self.classes_out: dict[str, dict] = {}
        self._starts_image: ProviderImage | None = None

    @property
    def starts_image(self) -> ProviderImage:
        if self._starts_image is None:
            self._starts_image = _image_with_starts(self.ctx)
        return self._starts_image

    def _parse_word_specs(self, pattern) -> list[tuple[int, int]]:
        items = pattern.split() if isinstance(pattern, str) else pattern
        specs = []
        for item in items:
            if isinstance(item, dict):
                specs.append((int(self.eval_val(item)) & 0xffffffff, 0xffffffff))
            elif isinstance(item, int):
                specs.append((item & 0xffffffff, 0xffffffff))
            else:
                val, _, mask = item.partition('/')
                specs.append((int(val, 16), int(mask, 16) if mask else 0xffffffff))
        return specs

    def _matches_words_at(self, addr: int, specs: list[tuple[int, int]]) -> bool:
        try:
            raw = struct.unpack(f'<{len(specs)}I', self.image.read(addr, 4 * len(specs)))
        except ValueError:
            return False
        return all((w & mask) == val for w, (val, mask) in zip(raw, specs))

    def _decode_field(self, base_addr: int, fspec: dict) -> int:
        w = self.image.word(base_addr + fspec['offset'])
        val = ((w >> fspec['shift']) & fspec['mask']) * fspec.get('scale', 1)
        if 'add' in fspec:
            val += self.eval_val(fspec['add'])
        if 'sub' in fspec:
            val -= self.eval_val(fspec['sub'])
        return val

    def eval_cond(self, cond: dict) -> bool:
        if 'class_present' in cond:
            names = cond['class_present']
            if isinstance(names, str):
                names = [names]
            if not all(n in self.classes for n in names):
                return False
        if 'kext_present' in cond:
            names = cond['kext_present']
            if isinstance(names, str):
                names = [names]
            if not all(n in self.image.kexts for n in names):
                return False
        if 'symbol_present' in cond:
            if cond['symbol_present'] not in self.exports:
                return False
        if 'vtable_eq' in cond:
            a, b = cond['vtable_eq']
            if self.classes[a]['vtable_slots'] != self.classes[b]['vtable_slots']:
                return False
        if 'darwin' in cond:
            target = cond['darwin']
            allowed = target if isinstance(target, list) else [target]
            if self.darwin not in allowed:
                return False
        if 'expr_eq' in cond:
            left, right = cond['expr_eq']
            if self.eval_val(left) != self.eval_val(right):
                return False
        if 'expr_ne' in cond:
            left, right = cond['expr_ne']
            if self.eval_val(left) == self.eval_val(right):
                return False
        if 'expr_ge' in cond:
            left, right = cond['expr_ge']
            if self.eval_val(left) < self.eval_val(right):
                return False
        return True

    def eval_val(self, expr):
        if not isinstance(expr, dict):
            return expr
        if 'class_size' in expr:
            return self.classes[expr['class_size']]['instance_size']
        if 'class_slots' in expr:
            return len(self.classes[expr['class_slots']]['slots'])
        if 'class_super' in expr:
            return self.classes[expr['class_super']]['super']
        if 'vtable_index' in expr:
            cls, sym = expr['vtable_index']
            return self.classes[cls]['slots'].index(self.exports[sym])
        if 'vtable_slot' in expr:
            cls, idx = expr['vtable_slot']
            return self.classes[cls]['slots'][self.eval_val(idx)]
        if 'probe' in expr:
            ref = expr['probe']
            if isinstance(ref, list):
                cur = self.probes[ref[0]]
                for key in ref[1:]:
                    cur = cur[key]
                return cur
            return self.probes[ref]
        if 'var' in expr:
            return self.vars[expr['var']]
        if 'binding' in expr:
            return self.bindings[expr['binding']]
        if 'add' in expr:
            return sum(self.eval_val(item) for item in expr['add'])
        if 'sub' in expr:
            a, b = expr['sub']
            return self.eval_val(a) - self.eval_val(b)
        if 'mul' in expr:
            a, b = expr['mul']
            return self.eval_val(a) * self.eval_val(b)
        if 'max' in expr:
            return max(self.eval_val(item) for item in expr['max'])
        if 'len' in expr:
            return len(self.eval_val(expr['len']))
        if 'concat' in expr:
            out = []
            for item in expr['concat']:
                val = self.eval_val(item)
                if isinstance(val, list):
                    out.extend(val)
                elif val is not None:
                    out.append(val)
            return out
        if 'shl' in expr:
            a, b = expr['shl']
            return self.eval_val(a) << self.eval_val(b)
        if 'or' in expr:
            res = 0
            for item in expr['or']:
                res |= self.eval_val(item)
            return res
        if 'cond' in expr:
            return int(self.eval_cond(expr['cond']))
        if 'if' in expr:
            c, t, f = expr['if']
            return self.eval_val(t) if self.eval_cond(c) else self.eval_val(f)
        if 'member_function_symbol' in expr:
            base = '__ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvE'
            return base if base in self.exports else base + 'm'
        raise ValueError(f'unsupported ABI expression: {expr!r}')

    def _run_checks(self, checks: list[dict]) -> None:
        for check in checks:
            if 'when' in check and not self.eval_cond(check['when']):
                continue
            kind = check['kind']
            if kind == 'class':
                cls = self.classes[check['name']]
                if 'super' in check and cls['super'] != self.eval_val(check['super']):
                    raise ValueError(f"{check['name']}: unexpected parent {cls['super']!r}")
                if 'instance_size' in check:
                    want = self.eval_val(check['instance_size'])
                    if cls['instance_size'] != want:
                        raise ValueError(f"{check['name']}: unexpected instance_size {cls['instance_size']} != {want}")
                if 'vtable_slots' in check:
                    want = self.eval_val(check['vtable_slots'])
                    if len(cls['slots']) != want:
                        raise ValueError(f"{check['name']}: unexpected vtable_slots {len(cls['slots'])} != {want}")
                if 'vtable_slots_in' in check:
                    allowed = [self.eval_val(v) for v in check['vtable_slots_in']]
                    if len(cls['slots']) not in allowed:
                        raise ValueError(f"{check['name']}: unexpected vtable_slots {len(cls['slots'])} not in {allowed}")
            elif kind == 'vtable_pattern':
                slots = self.classes[check['class']]['slots']
                if 'slot' in check:
                    selected = [slots[self.eval_val(check['slot'])]]
                elif 'slots' in check:
                    selected = [slots[self.eval_val(i)] for i in check['slots']]
                else:
                    start, end = check['slot_range']
                    s = self.eval_val(start)
                    e = self.eval_val(end) if end is not None else None
                    selected = slots[s:e]
                offset = check.get('offset', 0)
                if check.get('pure'):
                    pure = self.exports['___cxa_pure_virtual']
                    if any(addr != pure for addr in selected):
                        raise ValueError(f"{check['class']}: expected pure virtual slots")
                elif 'equal_bytes' in check:
                    n = check['equal_bytes']
                    first = self.image.read(selected[0] + offset, n)
                    if any(self.image.read(addr + offset, n) != first for addr in selected[1:]):
                        raise ValueError(f"{check['class']}: vtable slot bytes differ")
                else:
                    raw_patterns = check['patterns'] if 'patterns' in check else [check['pattern']]
                    parsed = [self._parse_word_specs(p) for p in raw_patterns]
                    for addr in selected:
                        if not any(self._matches_words_at(addr + offset, specs) for specs in parsed):
                            raise ValueError(f"{check['class']}: vtable slot pattern mismatch at {addr:#x}")
            else:
                raise ValueError(f'unknown ABI check kind: {kind!r}')

    def _run_probe(self, name: str, probe: dict):
        if 'when' in probe and not self.eval_cond(probe['when']):
            if 'default' not in probe:
                return None
            default = probe['default']
            return {k: self.eval_val(v) for k, v in default.items()} if isinstance(default, dict) else self.eval_val(default)
        probe = {**probe, **probe.get('by_darwin', {}).get(str(self.darwin), {})}
        kind = probe['kind']
        probe = {k: self.eval_val(v) if k in ('provider', 'platform', 'from_bundle') else v
                 for k, v in probe.items()}

        if kind == 'vtable_trace_call':
            service = self.classes[probe['parent']]
            device = self.classes[probe['class']]
            platform = self.classes[probe['platform']] if 'platform' in probe else None
            trace_id = int(probe['trace_id'], 0) if isinstance(probe['trace_id'], str) else probe['trace_id']
            img = self.starts_image
            candidates = []
            for addr in device['slots'][len(service['slots']):]:
                if any(call[2].get(0) == trace_id for call in calls(img, addr)):
                    if platform is not None:
                        dispatches = [
                            w >> 10 & 4095 for _, w in words(img, addr)
                            if w & 0xffc003e0 == 0xf9400100
                            and len(service['slots']) <= (w >> 10 & 4095) < len(platform['slots'])
                        ]
                        if len(dispatches) != 1:
                            raise ValueError(f'{name}: platform dispatch is absent or ambiguous')
                    candidates.append(addr)
            if len(candidates) != 1:
                raise ValueError(f'{name}: trace call could not be recovered uniquely ({len(candidates)})')
            return candidates[0]

        if kind == 'word_pair_field':
            cls = self.classes[probe['class']]
            fn = cls['slots'][self.eval_val(probe['slot'])]
            next_slot = min(a for c in self.classes.values() for a in c['slots'] if a > fn)
            code = [w for w, in struct.iter_unpack('<I', self.image.read(fn, next_slot - fn))]
            m0, v0 = int(probe['first_mask'], 16), int(probe['first_val'], 16)
            m1, v1 = int(probe['second_mask'], 16), int(probe['second_val'], 16)
            shift, bits = probe['shift'], probe['bits']
            val, = {(a >> shift) & bits for a, b in zip(code, code[1:]) if (a & m0) == v0 and (b & m1) == v1}
            return val * probe.get('scale', 1)

        if kind == 'pattern_match':
            bundle = probe['provider']
            if probe.get('section'):
                start, size = self.image.section(bundle, b'__TEXT_EXEC', b'__text')
                raw_regions = [(start, size)]
            else:
                raw_regions, _ = self.image.regions(bundle)
            use_canon = probe.get('canonical', False)
            regions = [
                (pc, canonical_moves(self.image.read(pc, sz)) if use_canon else self.image.read(pc, sz))
                for pc, sz in raw_regions
            ]
            variants = probe['variants'] if 'variants' in probe else [probe]
            matches = []
            for variant in variants:
                pats = variant['patterns'] if 'patterns' in variant else [variant['pattern']]
                for pat in pats:
                    for hit in match_instructions(regions, pat):
                        matches.append((hit, variant))
            if len(matches) != 1:
                raise ValueError(f'{name}: expected 1 pattern match, got {len(matches)}')
            hit, variant = matches[0]
            fields = {
                fname: self._decode_field(hit, fspec)
                for fname, fspec in variant.get('fields', {}).items()
            }
            if 'branch_check' in variant:
                bc = variant['branch_check']
                target = branch_target(hit + bc['offset'], self.image.word(hit + bc['offset']))
                if 'pattern' in bc:
                    specs = self._parse_word_specs(bc['pattern'])
                    if not self._matches_words_at(target, specs):
                        raise ValueError(f'{name}: branch target pattern mismatch at {target:#x}')
                if 'field_eq' in bc:
                    fe = bc['field_eq']
                    got = self._decode_field(target, fe)
                    want = fields[fe['equals_field']] + fe.get('delta', 0)
                    if got != want:
                        raise ValueError(f'{name}: branch target field {got} != {want}')
            if fields:
                return {'address': hit, 'hex': hex(hit), **fields}
            return hit

        if kind == 'structor_branches':
            regions, _ = self.image.regions(probe['provider'])
            vtable = self.exports[f"__ZTV{len(probe['class'])}{probe['class']}"]
            c1, d2_raw = constructor(self.image, regions, vtable)
            c2_pc = c1 + probe['c2_offset']
            d2_pc = d2_raw + probe['d2_offset']
            return {
                'c2': branch_target(c2_pc, self.image.word(c2_pc)),
                'd2': branch_target(d2_pc, self.image.word(d2_pc)),
            }

        if kind == 'override_call_by_string':
            img = self.starts_image
            service = self.classes[probe['parent']]['slots']
            base = self.classes[probe['base']]['slots']
            client = self.classes[probe['subclass']]['slots']
            key = probe['string'].encode() + b'\0'
            arg_idx = probe.get('arg_index', 1)
            matches = []
            for slot in range(len(service), len(base)):
                if base[slot] == client[slot]:
                    continue
                targets = set()
                for _, target, args in calls(img, base[slot]):
                    ptr = args.get(arg_idx)
                    if ptr is not None:
                        try:
                            if img.read(ptr, len(key)) == key:
                                targets.add(target)
                        except ValueError:
                            pass
                for target in targets:
                    matches.append((slot, target))
            if len(matches) != 1:
                raise ValueError(f'{name}: overridden call-by-string is absent or ambiguous')
            return {'slot': matches[0][0], 'target': matches[0][1]}

        if kind == 'call_after_parent':
            img = self.starts_image
            regions, stubs = self.image.regions(probe['provider'])
            base = self.classes[probe['base']]['slots']
            client = self.classes[probe['subclass']]['slots']
            slot = self.eval_val(probe['slot'])
            arg_idx, arg_val = probe['arg_index'], probe['arg_value']
            client_calls = calls(img, client[slot])
            parent_calls = {site for site, target, _ in client_calls if target == base[slot]}
            found = {
                target for site, target, args in client_calls
                if args.get(arg_idx) == arg_val and any(parent < site for parent in parent_calls)
                and any(start <= target < start + size for start, size in regions)
                and not any(start <= target < start + size for start, size in stubs)
            }
            if len(found) != 1:
                raise ValueError(f'{name}: post-parent call is absent or ambiguous')
            return found.pop()

        if kind == 'selector_dispatch':
            img = self.starts_image
            ext = '__ZN12IOUserClient14externalMethodEjP25IOExternalMethodArgumentsP24IOExternalMethodDispatchP8OSObjectPv'
            slot = self.classes['IOUserClient']['slots'].index(self.exports[ext])
            code = words(img, self.classes[probe['class']]['slots'][slot])
            rows = None
            for index, (pc, compare) in enumerate(code):
                if compare & 0xffc0001f != 0x7100001f or index + 5 >= len(code):
                    continue
                selector = compare >> 5 & 31
                bound, page, add, stride, multiply = [w for _, w in code[index + 1:index + 6]]
                if (
                    bound & 0xff00001f == 0x54000008 and page & 0x9f00001f == 0x90000008
                    and add & 0xffc003ff == 0x91000108 and canonical_mov(stride) == 0x52800309
                    and multiply == (0x9ba92014 | selector << 5)
                ):
                    table = adrp_target(pc + 8, page) + (add >> 10 & 4095)
                    count = (compare >> 10 & 4095) + 1
                    rows = list(struct.iter_unpack('<Q4I', img.read(table, count * 24)))
                    break
            if rows is None:
                raise ValueError(f'{name}: externalMethod dispatch table not found')
            result = {}
            for sel in probe['selectors']:
                function, *descriptor = rows[sel]
                argument, receiver, target, branch = struct.unpack('<4I', img.read(function, 16))
                if (
                    descriptor != [0, 0, 1, 0] or argument != 0xf9402441 or receiver != 0xf9400008
                    or target & 0xffc003ff != 0xf9400102 or branch != 0xd61f0040
                ):
                    raise ValueError(f'{name}: unexpected scalar-output wrapper for selector {sel}')
                result[str(sel)] = target >> 10 & 4095
            return result

        if kind == 'call_into_bundle':
            sensor_start, sensor_size = self.image.section(probe['to_bundle'], b'__TEXT_EXEC', b'__text')
            start, size = self.image.section(probe['from_bundle'], b'__TEXT_EXEC', b'__text')
            _, stubs = self.image.regions(probe['from_bundle'])
            found = set()
            for offset, (word,) in enumerate(struct.iter_unpack('<I', self.image.read(start, size))):
                if word & 0x7c000000 != 0x14000000:
                    continue
                target = branch_target(start + 4 * offset, word)
                if any(a <= target < a + n for a, n in stubs):
                    target = follow_stub(self.image, target)
                if sensor_start <= target < sensor_start + sensor_size:
                    found.add(target)
            target, = found
            return target

        if kind == 'call_by_string':
            img = self.starts_image
            arg_idx = probe.get('arg_index', 1)
            if 'provider' in probe:
                key = probe['string'].encode() + b'\0'
                found = set()
                for start, size in self.image.regions(probe['provider'])[0]:
                    end = (start + size) & ~3
                    if end not in img.function_starts:
                        img.function_starts.append(end)
                    for _, target, args in calls(img, start, end=end):
                        ptr = args.get(arg_idx)
                        if ptr:
                            try:
                                if img.read(ptr, len(key)) == key:
                                    found.add(target)
                            except ValueError:
                                continue
                target, = found
                return target
            slot = self.eval_val(probe['slot'])
            if 'targets' in probe:
                results = []
                for item in probe['targets']:
                    cls = self.classes[item['class']]
                    key = item['string'].encode() + b'\0'
                    hits = []
                    for _, target, args in calls(img, cls['slots'][slot]):
                        ptr = args.get(arg_idx)
                        if ptr:
                            try:
                                if img.read(ptr, len(key)) == key:
                                    hits.append(target)
                            except ValueError:
                                continue
                    target, = hits
                    results.append(target)
                if len(set(results)) != 1:
                    raise ValueError(f'{name}: call-by-string clients disagree')
                return results[0]
            cls = next(self.classes[c] for c in probe['classes'] if c in self.classes)
            key = probe['string'].encode() + b'\0'
            found = []
            for _, target, args in calls(img, cls['slots'][slot]):
                ptr = args.get(arg_idx)
                if ptr:
                    try:
                        if img.read(ptr, len(key)) == key:
                            found.append(target)
                    except ValueError:
                        continue
            target, = found
            return target

        if kind == 'single_call':
            img = self.starts_image
            cls = self.classes[probe['class']]
            slot = self.eval_val(probe['slot'])
            (call,) = calls(img, cls['slots'][slot])
            return call[1]

        if kind == 'slot_fields':
            slots = self.classes[probe['class']]['slots']
            results = []
            for s in probe['slots']:
                entry = slots[self.eval_val(s)]
                results.append(tuple(
                    (fname, self._decode_field(entry, fspec))
                    for fname, fspec in probe['fields'].items()
                ))
            if len(set(results)) != 1:
                raise ValueError(f'{name}: slot field values disagree across slots')
            return dict(results[0])

        if kind == 'subclass_call_sequence':
            base = self.classes[probe['class']]
            inherited = self.classes[base['super']]
            slot_idx = len(inherited['slots']) + probe['slot_offset']
            base_entry = base['slots'][slot_idx]
            executable, stubs = self.image.regions(probe['provider'])
            inside = lambda addr, ranges: any(s <= addr < s + n for s, n in ranges)
            order = probe['order']
            checks = probe.get('callee_checks', ())
            recovered = []
            for cand in self.classes.values():
                if cand['super'] != probe['class'] or cand['slots'][slot_idx] == base_entry:
                    continue
                addr = cand['slots'][slot_idx]
                if not inside(addr, executable):
                    continue
                found_calls = []
                for pos in range(addr, addr + 4096, 4):
                    w = self.image.word(pos)
                    if w == 0xd65f03c0:
                        break
                    if w & 0xfc000000 == 0x94000000:
                        target = branch_target(pos, w)
                        if inside(target, executable) and not inside(target, stubs):
                            found_calls.append(target)
                helpers = list(dict.fromkeys(found_calls))
                if len(helpers) != len(probe['names']) or [helpers.index(c) for c in found_calls] != order:
                    continue
                ok = True
                for cc in checks:
                    specs = self._parse_word_specs(cc['pattern'])
                    if not self._matches_words_at(helpers[cc['index']], specs):
                        ok = False
                        break
                if ok:
                    recovered.append(helpers)
            if not recovered or any(v != recovered[0] for v in recovered):
                raise ValueError(f'{name}: subclass call sequence absent or ambiguous')
            return dict(zip(probe['names'], recovered[0]))

        if kind == 'vtable_find_slots':
            slots = self.classes[probe['class']]['slots']
            specs = self._parse_word_specs(probe['pattern'])
            offsets = probe.get('offsets', [probe.get('offset', 0)])
            next_specs = self._parse_word_specs(probe['next_slot_pattern']) if 'next_slot_pattern' in probe else None
            limit = len(slots) - 1 if next_specs is not None else len(slots)
            if 'slot_range' in probe:
                lo = self.eval_val(probe['slot_range'][0])
                hi = min(limit, self.eval_val(probe['slot_range'][1]))
            else:
                lo, hi = 0, limit
            hits = []
            for i in range(lo, hi):
                entry = slots[i]
                if not any(self._matches_words_at(entry + off, specs) for off in offsets):
                    continue
                if next_specs is not None and not self._matches_words_at(slots[i + 1], next_specs):
                    continue
                hits.append(i)
            if probe.get('single'):
                if len(hits) != 1:
                    raise ValueError(f'{name}: expected 1 matching vtable slot, got {hits}')
                return hits[0]
            return hits

        if kind == 'query_sorted_field':
            idx = self.solver.index(probe['provider'])
            addrs = self.solver._match_query(probe['provider'], probe['query'])
            specs = self._parse_word_specs(probe['pair_pattern'])
            ext = probe['extract']
            matched = []
            for addr in addrs:
                ws = [w for (w,) in struct.iter_unpack('<I', self.image.read(addr, idx.functions[addr].size))]
                offs = [
                    ((ws[i + ext['word']] >> ext['shift']) & ext['mask']) * ext.get('scale', 1)
                    for i in range(len(ws) - len(specs) + 1)
                    if all((ws[i + j] & m) == v for j, (v, m) in enumerate(specs))
                ]
                if len(offs) == 1:
                    matched.append((offs[0], addr))
            matched.sort()
            if len(matched) != probe['count']:
                raise ValueError(f'{name}: expected {probe["count"]} sorted matches, got {len(matched)}')
            if 'step' in probe:
                step = probe['step']
                if any(b[0] - a[0] != step for a, b in zip(matched, matched[1:])):
                    raise ValueError(f'{name}: unexpected field spacing {[o for o, _ in matched]}')
            return [addr for _, addr in matched]

        if kind == 'callee_word_field':
            addr = self.eval_val(probe['address'])
            img = self.starts_image
            callee, = [branch_target(pc, w) for pc, w in words(img, addr) if w >> 26 == 0x25]
            mask, val = int(probe['mask'], 16), int(probe['value'], 16)
            got, = [
                ((w >> probe['shift']) & probe['bits']) * probe.get('scale', 1)
                for _, w in words(img, callee)
                if (w & mask) == val
            ]
            return got

        raise ValueError(f'unknown ABI probe kind: {kind!r}')

    def _run_block(self, block: dict) -> None:
        if 'when' in block and not self.eval_cond(block['when']):
            return
        self._run_checks(block.get('checks', ()))
        for name, expr in block.get('vars', {}).items():
            self.vars[name] = self.eval_val(expr)
        for name, probe in block.get('probes', {}).items():
            self.probes[name] = self._run_probe(name, probe)
        self._run_checks(block.get('post_checks', ()))

        rule_bindings = {}
        for name, rule in block.get('bindings', {}).items():
            if 'when' in rule and not self.eval_cond(rule['when']):
                continue
            if any(k in rule for k in ('probe', 'vtable_slot', 'var')):
                self.bindings[name] = self.eval_val(rule)
            else:
                if 'provider' in rule:
                    rule = dict(rule, provider=self.eval_val(rule['provider']))
                rule_bindings[name] = rule
        if rule_bindings:
            self.solver._spec_bindings = {**self.solver._spec_bindings, **rule_bindings}
            for name, rule in rule_bindings.items():
                addr = self.solver.resolve_one(name, rule)
                self.solver._resolved[name] = addr
                self.bindings[name] = addr

        for spec in block.get('overrides', ()):
            base = self.classes[spec['class']]
            service = self.classes[spec['service']]
            validate = self.classes[self.eval_val(spec['validate_against'])] if 'validate_against' in spec else None
            pairs = [tuple(p) for p in spec['pairs']]
            pairs.extend(map(tuple, spec.get('pairs_by_darwin', {}).get(str(self.darwin), [])))
            if spec.get('require_overridden'):
                for original, _ in pairs:
                    slot = service['slots'].index(self.exports[original])
                    if base['slots'][slot] == self.exports[original]:
                        raise ValueError(f"{spec['class']}: expected override of {original}")
            self.bindings.update(bind_overrides(base, service, self.exports, pairs, validate_against=validate))

        for spec in block.get('tail_slots', ()):
            base = self.classes[spec['class']]
            parent = self.classes[spec['parent']]
            pure = self.exports['___cxa_pure_virtual'] if spec.get('pure') else None
            methods = [tuple(m) for m in spec['methods']]
            syms, lines = bind_tail_slots(base['name'], base['slots'], len(parent['slots']), methods, pure)
            self.bindings.update(syms)
            if 'emit_var' in spec:
                self.vars[spec['emit_var']] = '\n'.join(lines)

        for spec in block.get('dynamic_tail', ()):
            base = self.classes[spec['class']]
            parent = self.classes[spec['parent']]
            prefix = spec['prefix']
            typed = {self.eval_val(item['slot']): (item['decl'], item['mangled']) for item in spec.get('typed', ())}
            decls = []
            for slot in range(len(parent['slots']), len(base['slots'])):
                method = f'slot{slot}'
                decl, mangled = typed.get(slot, (f'void {method}()', f'{len(method)}{method}Ev'))
                decls.append(f'    virtual {decl};')
                self.bindings[prefix + mangled] = base['slots'][slot]
            if 'emit_var' in spec:
                self.vars[spec['emit_var']] = '\n'.join(decls)

        for name, expr in block.get('constants', {}).items():
            self.constants[name] = self.eval_val(expr)

        for cls_name, smap in block.get('slot_maps', {}).items():
            if 'identity' in smap:
                count = len(self.classes[smap['identity']['class']]['slots'])
                self.slot_maps[cls_name] = {i: i for i in range(count)}
            elif 'shift_after' in smap:
                cfg = smap['shift_after']
                count, threshold, delta = cfg['count'], cfg['threshold'], cfg.get('delta', 1)
                self.slot_maps[cls_name] = {i: (i if i < threshold else i + delta) for i in range(count)}
            elif 'piecewise_shift' in smap:
                cfg = smap['piecewise_shift']
                count = cfg['count']
                steps = cfg['steps']
                insert_min = cfg.get('insert_min', steps[0][0] if steps else 0)
                insertions = self.eval_val(cfg['insertions']) if 'insertions' in cfg else []
                mapping = {}
                for i in range(count):
                    delta = 0
                    for thresh, d in steps:
                        if i >= thresh:
                            delta = self.eval_val(d)
                    target = i + delta
                    if i >= insert_min:
                        for added in insertions:
                            target += target >= added
                    mapping[i] = target
                if 'append' in cfg:
                    app = cfg['append']
                    new_base = self.eval_val(app['new_base'])
                    for k in range(app['count']):
                        mapping[app['old_base'] + k] = new_base + k
                self.slot_maps[cls_name] = mapping

        for sym, expr in block.get('symbol_renames', {}).items():
            self.symbol_renames[sym] = self.eval_val(expr)

        for cls_name, fields in block.get('classes', {}).items():
            entry = {}
            for k, v in fields.items():
                if k == 'super' and v is True:
                    entry['super'] = self.classes[cls_name]['super']
                elif k == 'size' and v is True:
                    entry['size'] = self.classes[cls_name]['instance_size']
                elif k == 'instance_size' and v is True:
                    entry['instance_size'] = self.classes[cls_name]['instance_size']
                elif k == 'virtual_count' and v is True:
                    entry['virtual_count'] = len(self.classes[cls_name]['slots'])
                else:
                    entry[k] = self.eval_val(v)
            self.classes_out[cls_name] = entry

    def run(self) -> dict:
        req = self.spec.get('require', {})
        if req.get('arm64'):
            require_arm64(self.image)
        if 'darwin' in req and self.darwin not in req['darwin']:
            raise ValueError(f"{self.spec['family']}: unsupported darwin {self.darwin}")

        self._run_block(self.spec)
        for section in self.spec.get('sections', ()):
            self._run_block(section)

        headers = self.spec.get('headers', ())
        if headers:
            self.directory.mkdir(parents=True, exist_ok=True)
            fmt = dict(self.vars)
            for k, v in self.probes.items():
                if isinstance(v, dict):
                    for subk, subv in v.items():
                        fmt[f'{k}_{subk}'] = subv
                else:
                    fmt[k] = v
            for cls_name, cls in self.classes.items():
                fmt[f'{cls_name}_size'] = cls['instance_size']
                fmt[f'{cls_name}_slots'] = len(cls['slots'])
            for hdr in headers:
                content = hdr['template'].format_map(fmt)
                (self.directory / hdr['file']).write_text(content)

        result: dict = {
            'provider': str(self.source.resolve()),
            'provider_sha256': hashlib.sha256(self.image.data).hexdigest(),
            'bindings': self.bindings,
        }
        if self.constants:
            result['constants'] = self.constants
        if self.slot_maps:
            result['slot_maps'] = self.slot_maps
        if self.symbol_renames:
            result['symbol_renames'] = self.symbol_renames
            if self.spec.get('bind_renamed_exports'):
                for target in self.symbol_renames.values():
                    self.bindings[target] = self.exports[target]
        if self.classes_out:
            result['classes'] = self.classes_out
        if 'native_symbol_prefix' in self.spec:
            result['native_symbol_prefix'] = self.spec['native_symbol_prefix']
        if 'meta_vtable_slots' in self.spec:
            mspec = self.spec['meta_vtable_slots']
            if isinstance(mspec, str):
                result['meta_vtable_slots'] = list(self.classes[mspec]['slots'])
            else:
                addr = self.exports[mspec['symbol']] + 16
                count = mspec['count']
                result['meta_vtable_slots'] = list(struct.unpack(f'<{count}Q', self.image.read(addr, count * 8)))
        if self.spec.get('inherit_vtable_exports'):
            inherited = set()
            for name in self.spec['inherit_vtable_exports']:
                if name == 'OSMetaClass' and 'meta_vtable_slots' in result:
                    inherited.update(result['meta_vtable_slots'])
                else:
                    inherited.update(self.classes[name]['slots'])
            for sym, addr in self.exports.items():
                if addr in inherited:
                    self.bindings[sym] = addr
        if self.spec.get('export_provider'):
            result['provider_classes'] = self.classes
            result['provider_exports'] = self.exports
        return result


def resolve_spec(path: Path, source: Path, kernel: Path, directory: Path,
                 ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    spec = json.loads(path.read_text())
    if 'resolver' in spec:
        module, _, method = spec['resolver'].partition(':')
        return getattr(import_module(module), method or 'resolve')(source, kernel, directory, ctx=ctx)
    return SpecResolver(spec, source, kernel, directory, ctx).run()
