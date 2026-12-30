"""Resolve IOAccelerator imports for the A7 source driver in a selected cache."""
import argparse
import copy
from functools import cached_property
import hashlib
import json
from pathlib import Path
import struct

from project import ROOT
from project.abi.core import (
    ProviderContext, branch_target, canonical_mov, canonical_moves, constructor, darwin_major, follow_stub,
    instruction_pattern, match_instructions, page_operand, validate_inherited_overrides,
)
from project.abi.graph import BundleIndex
from project.build.context import BUILD, CONTEXT, BuildContext, target_workspace
from project.build.ipsw import mother_kernelcache

GPU = ROOT / 'drivers/gpu'
RECIPES = ROOT / 'abi/families/ioaccel.json'
KERNEL_SYMBOLS = Path('output/mach.development.s5l8960x.unstripped')
DEFAULT_KERNEL = CONTEXT.default_kernel_symbols()


class GPUProvider:
    def __init__(self, image: Path, kernel: Path, output: Path, ctx: ProviderContext | None = None):
        self.path = image
        ctx = ctx or ProviderContext.load(image, kernel, output)
        self.image = ctx.image
        self.digest = hashlib.sha256(self.image.data).hexdigest()
        self.classes = ctx.classes
        self.exports = ctx.exports
        self.text = {}
        self.resolved = {}
        self.recipes = json.loads(RECIPES.read_text())
        self.rules = self.recipes['bindings'] | self.recipes['probes']
        self.wide_map_abi = self.recipes['wide_memory_map']

    def code(self, bundle):
        if bundle not in self.text:
            address, length = self.image.section(bundle, b'__TEXT_EXEC', b'__text')
            self.text[bundle] = address, instruction_pattern(self.image.read(address, length))
        return self.text[bundle]

    def metaclass_constructor(self, name):
        owner = self.classes[name]
        getter = owner['slots'][7]
        # The native getMetaClass leaf precedes MetaClass::MetaClass().
        address = getter + 12
        w = struct.unpack('<13I', self.image.read(address, 52))
        string = page_operand(w[2], w[3], address + 8)
        parent = page_operand(w[4], w[5], address + 16)
        if parent is not None and w[5] & 0xffc00000 == 0xf9400000:
            parent, = struct.unpack('<Q', self.image.read(parent, 8))
        base = owner['super']
        if (w[:2] != (0xa9bf7bfd, 0x910003fd) or string is None
                or self.image.read(string, len(name) + 1) != name.encode() + b'\0'
                or parent != self.exports[f'__ZN{len(base)}{base}10gMetaClassE']
                or canonical_mov(w[6]) != 0x52800003 | owner['instance_size'] << 5 or w[7] >> 26 != 0x25
                or follow_stub(self.image, branch_target(address + 28, w[7])) != self.exports['__ZN11OSMetaClassC2EPKcPKS_j']
                or w[10:] != (0xf9000008, 0xa8c17bfd, 0xd65f03c0)):
            raise ValueError(f'{name} metaclass registration differs')
        return address

    def osobject_destructor(self, name):
        # These classes have adjacent base and complete destructor thunks.
        # Each must actually forward to OSObject::D2 on the selected image.
        complete = self.classes[name]['slots'][0]
        base = complete - 4
        for pc in (base, complete):
            branch = self.image.word(pc)
            if (branch >> 26 != 0b000101 or
                    follow_stub(self.image, branch_target(pc, branch)) != self.exports['__ZN8OSObjectD2Ev']):
                raise ValueError(f'{name} destructor no longer forwards to OSObject')
        return base

    @cached_property
    def g4p_primary_tables(self):
        # G4P places some class globals away from the primary table. Its
        # getMetaClass slot still returns the original registered object.
        bundle = 'com.apple.AGXG4P'
        base, size = self.image.section(bundle, b'__TEXT_EXEC', b'__text')
        getters = match_instructions([(base, self.image.read(base, size))],
                                     '90000000/9f00001f 91000000/ffc003ff d65f03c0')
        by_meta = {row['meta_object']: name for name, row in self.classes.items() if name.startswith('AGX')}
        methods = {}
        for pc in getters:
            meta = page_operand(self.image.word(pc), self.image.word(pc+4), pc)
            if meta in by_meta:
                methods[pc] = by_meta[meta]
        base, size = self.image.section(bundle, b'__DATA_CONST', b'__const')
        data = self.image.read(base, size)
        tables = {}
        for index, (value,) in enumerate(struct.iter_unpack('<Q', data[:len(data)//8*8])):
            if value in methods and index >= 9:
                start = (index-7)*8
                if data[start-16:start] == bytes(16):
                    tables.setdefault(methods[value], []).append(base+start)
        return tables

    def g4p_method(self, name, slot):
        tables = self.g4p_primary_tables.get(name, [])
        if len(tables) != 1:
            raise ValueError(f'{name} primary table absent or ambiguous')
        address, = struct.unpack('<Q', self.image.read(tables[0] + 8 * slot, 8))
        return address

    @cached_property
    def extra_event_method(self):
        family = self.classes['IOAccelEventMachine2']['slots']
        fast = self.classes['IOAccelEventMachineFast2']['slots']
        old = self.recipes['layouts']['IOAccelEventMachine2']['slots']
        if len(family) == old:
            return None
        pure = self.exports['___cxa_pure_virtual']
        if (len(family) != old+1 or family[-1] != pure or len(fast) != len(family)+5
                or fast[old] == pure or fast[old+1:old+5] != [pure]*4):
            raise ValueError('IOAccel fast event-machine barrier interface differs')
        return old

    def instruction_hits(self, rule):
        bundle = rule['bundle']
        if 'masked_instructions' in rule:
            base, size = self.image.section(bundle, b'__TEXT_EXEC', b'__text')
            if 'within_virtual' in rule:
                name, slot = rule['within_virtual']
                start = self.classes[name]['slots'][slot]
                end = min((pc for pc in self.classes[name]['slots'] if start < pc < base+size), default=base+size)
                base, size = start, end-start
            hits = match_instructions([(base, self.image.read(base, size))], rule['masked_instructions'])
        else:
            start, text = self.code(bundle)
            pattern = canonical_moves(bytes.fromhex(rule['pattern']))
            hits = []
            offset = text.find(pattern)
            while offset >= 0:
                if offset % 4 == 0:
                    hits.append(start + offset)
                offset = text.find(pattern, offset + 1)
        if 'alternate_instructions' in rule:
            base, size = self.image.section(bundle, b'__TEXT_EXEC', b'__text')
            hits += match_instructions([(base, self.image.read(base, size))], rule['alternate_instructions'])
        if 'reference_symbol' in rule:
            expected = self.exports[rule['reference_symbol']]
            pcs = (hit + rule['reference_offset'] for hit in hits)
            hits = [pc - rule['reference_offset'] for pc in pcs
                    if page_operand(self.image.word(pc), self.image.word(pc + 4), pc) == expected]
        return hits

    @cached_property
    def extended_memory_lookup(self):
        base = self.classes['IOAccelMemory']['slots']
        count = self.recipes['layouts']['IOAccelMemory']['slots']
        if len(base) == count:
            return None
        # The original getMemoryMap(task, options) remains callable. Its new
        # body passes zero in x3 and x4 and dispatches through the next slot.
        slot = 19
        code = struct.unpack('<5I', self.image.read(base[slot], 20))
        target = code[1] >> 10 & 4095
        sysmem = self.classes['IOAccelSysMemory']['slots']
        if (len(base) != count+1 or target != slot+1 or len(sysmem) != len(base)
                or sysmem[slot:target+1] != base[slot:target+1] or code[0] != 0xf9400008
                or code[1] & 0xffc003ff != 0xf9400105
                or code[2:] != (0xd2800003, 0xd2800004, 0xd61f00a0)):
            raise ValueError('IOAccelMemory map lookup forwarding ABI differs')
        pure = self.exports['___cxa_pure_virtual']
        old_pure = (17, 18, 22, 23, 24, 25, 26, 27, 28, 31, 32)
        if [i for i, pc in enumerate(base) if pc == pure] != [i + (i >= target) for i in old_pure]:
            raise ValueError('IOAccelMemory abstract interface differs after the map lookup')
        return target

    def slot_address(self, rule):
        name, slot = rule['class'], rule['slot']
        owner = self.classes[name]
        slots = owner['slots']
        layout = rule.get('layout') or self.recipes['layouts'][name]
        if (owner['instance_size'], len(slots)) == (layout['size'], layout['slots']):
            return slots[slot]
        if name in ('IOAccelMemory', 'IOAccelSysMemory') and owner['instance_size'] == layout['size']:
            extra = self.extended_memory_lookup
            if extra is not None:
                return slots[slot + (slot >= extra)]
        if name in ('IOAccelEventMachine2', 'IOAccelEventMachineFast2') and owner['instance_size'] == layout['size']:
            extra = self.extra_event_method
            if extra is not None:
                return slots[slot + (slot >= extra)]
        body = rule.get('alternate_layout_body')
        if body and slot < len(slots):
            entry = slots[slot]
            if match_instructions([(entry, self.image.read(entry, 4 * len(body.split())))], body):
                return entry
        elif name == 'IOGraphicsAccelerator2' and self.accelerator_layout['concrete_slot_214']:
            return slots[slot]
        raise ValueError(f'{name} layout differs from the GPU slot declaration')

    @cached_property
    def accelerator_layout(self):
        owner = self.classes['IOGraphicsAccelerator2']
        parent = self.classes[owner['super']]
        slots = owner['slots']
        reference = self.recipes['profiles']['accelerator']
        if owner['super'] != reference['super'] or len(slots) != reference['virtual_count']:
            raise ValueError('GPU accelerator parent or virtual count differs')
        validate_inherited_overrides(parent, owner, {14, 81, 82, 86, 87, 111, 132, 141})
        pure = self.exports['___cxa_pure_virtual']
        concrete = slots[214] != pure
        abstract = [i for i, pc in enumerate(slots) if pc == pure]
        expected = [i for i in reference['pure_slots'] if not (i == 214 and concrete)]
        if abstract != expected or (concrete and self.image.read(slots[214], 8) != struct.pack('<2I', 0xd2800000, 0xd65f03c0)):
            raise ValueError('GPU accelerator abstract hardware interface differs')
        # createEventMachine() multiplies the timeout by 1000 before init.
        factory = slots[173]
        timeout, multiply = struct.unpack('<2I', self.image.read(factory+44, 8))
        if timeout & 0xffc003ff != 0xb9400288 or multiply != 0x1b027d02:
            raise ValueError('GPU event-machine timeout load differs')
        wait_field = (timeout >> 10 & 4095)*4
        return {'instance_size': owner['instance_size'], 'parent_size': parent['instance_size'],
                'wait_from_end': owner['instance_size']-wait_field, 'concrete_slot_214': concrete}

    @cached_property
    def family(self):
        return BundleIndex(self.image, 'com.apple.iokit.IOAcceleratorFamily2',
                           {'classes': self.classes.values(), 'symbols': self.exports})

    def resolve(self, key, overrides=None):
        if key in self.resolved:
            return self.resolved[key]
        rule = (overrides or {}).get(key) or self.rules[key]
        if 'darwin21' in rule and self.image.darwin_version.startswith('Darwin Kernel Version 21.'):
            rule = {**rule, **rule['darwin21']}
        if 'direct_surface_instructions' in rule and len(self.classes['IOSurface']['slots']) == 16:
            rule = dict(rule, masked_instructions=rule['direct_surface_instructions'], offset=0)
        if 'symbol' in rule:
            value = self.exports[rule['symbol']]
        elif 'graph_calls' in rule:
            candidates = self.family.functions[self.resolve(rule['caller'])].calls if 'caller' in rule else None
            value, = self.family.query(calls=rule['graph_calls'], candidates=candidates)
        elif 'count_callers' in rule:
            # The map count is a leaf shared by task teardown and context cleanup.
            # It returns the object's count in w0 plus the occupied mapping count.
            value, = (f.start for f in self.family.functions.values()
                      if not f.calls and not f.vtables
                      and set(rule['count_callers']) <= {name for pc in f.callers
                                                         for name, _ in self.family.functions[pc].vtables}
                      and any(self.image.word(pc) & 0xffc003ff == 0xb9400000
                              for pc in range(f.start, f.end, 4)))
        elif 'dispatch_in' in rule:
            # The sideband flag selects a virtual command handler. The second
            # load of that same byte returns the flag to the caller.
            f = self.family.functions[self.resolve(rule['dispatch_in'])]
            value, = (pc for pc in range(f.start, f.end, 4)
                      if self.image.word(pc) & 0xffc00000 == 0x39400000
                      and self.image.word(pc + 4) & 0xffffffe0 == 0xf9400000 | (self.image.word(pc) & 0x3e0))
        elif 'metaclass_constructor' in rule:
            value = self.metaclass_constructor(rule['metaclass_constructor'])
        elif 'structor' in rule:
            owner = rule['structor']
            regions, _ = self.image.regions('com.apple.iokit.IOAcceleratorFamily2')
            pair = constructor(self.image, regions, self.exports[f'__ZTV{len(owner)}{owner}'])
            value = pair[1 if rule['destructor'] else 0]
        elif 'osobject_destructor' in rule:
            value = self.osobject_destructor(rule['osobject_destructor'])
        elif 'g4p_class' in rule:
            value = self.g4p_method(rule['g4p_class'], rule['slot'])
        elif 'callee_of' in rule:
            caller = self.resolve(rule['callee_of'], overrides)
            targets = set()
            for delta in rule['branches']:
                branch = self.image.word(caller + delta)
                if branch & 0x7c000000 != 0x14000000:
                    raise ValueError(f'{key} caller no longer branches to its provider')
                targets.add(follow_stub(self.image, branch_target(caller + delta, branch)))
            if len(targets) != 1:
                raise ValueError(f'{key} callers disagree on the target')
            value = targets.pop()
        elif 'slot' in rule:
            value = self.slot_address(rule)
        else:
            hits = self.instruction_hits(rule)
            if len(hits) != 1:
                raise ValueError(f"{rule['bundle']} binding {key} has {len(hits)} instruction matches")
            value = hits[0] + rule['offset']
            if rule.get('call_target'):
                value = follow_stub(self.image, branch_target(value, self.image.word(value)))
            if rule.get('page_reference'):
                if 'writeback_offset' in rule:
                    load = self.image.word(value + 4)
                    if self.image.word(value + rule['writeback_offset']) != load ^ 0x00400000:
                        raise ValueError(f'{key} counter load/store operands differ')
                value = page_operand(self.image.word(value), self.image.word(value + 4), value)
                if value is None:
                    raise ValueError(f'{key} no longer refers to a global')
        if 'allocation_class' in rule:
            size_pc = value + rule['size_instruction']
            mov = self.image.word(size_pc)
            register = 0
            if mov & 0x9f00001f == 0x90000000:  # typed operator new(view, size)
                add, mov, call = struct.unpack('<3I', self.image.read(size_pc + 4, 12))
                if (page_operand(self.image.word(size_pc), add, size_pc) is None or
                        follow_stub(self.image, branch_target(size_pc + 12, call)) != self.exports['_OSObject_typed_operator_new']):
                    raise ValueError(f"{rule['allocation_class']} typed factory differs")
                register = 1
            mov = canonical_mov(mov)
            if mov & 0xffe0001f != (0x52800000 | register) or (mov >> 5 & 65535) != self.classes[rule['allocation_class']]['instance_size']:
                raise ValueError(f"{rule['allocation_class']} factory allocation size differs")
        self.resolved[key] = value
        return value

    def memory_map(self, evidence, directory):
        native = self.classes['IOAccelMemoryMap']
        slots = native['slots']
        # IOAccelTask::allocateGPUAddress passes map length and alignment to
        # IORangeAllocator. Use that caller for both the slot and the load width.
        task = self.classes['IOAccelTask']['slots'][20]
        region, length, alignment = (self.image.word(task + offset) for offset in (0x20, 0x30, 0x40))
        if (region & 0xffc003ff != 0xb9400028 or length & 0xffc003ff != 0xf9400108
                or alignment & 0xbfc003ff != 0xb9400263):
            raise ValueError('IOAccelTask map allocation operands differ')
        width = 1 << (alignment >> 30)
        region_field = (region >> 10 & 4095) * 4
        align_field = (alignment >> 10 & 4095) * width
        length_slot = length >> 10 & 4095
        pure = self.exports['___cxa_pure_virtual']
        if ([i for i, addr in enumerate(slots) if addr == pure] != list(range(length_slot + 1, length_slot + 4))
                or (width, length_slot) not in ((4, 24), (8, 25))):
            raise ValueError('IOAccelMemoryMap physical mapping interface differs')
        # The fast return can precede the frame setup.
        offset = 8 if self.image.word(slots[17]) == 0x39404008 else 20
        load_address = self.image.word(slots[17] + offset)
        addr_field = (load_address >> 10 & 4095) * 8
        if (load_address & 0xffc003ff != 0xf9400000 or region_field != evidence['native_layout']['region']
                or align_field != (region_field + 4 + width - 1) // width * width
                or addr_field != align_field + width + 16):
            raise ValueError('IOAccelMemoryMap address/owner fields differ')

        size = native['instance_size']
        extra = length_slot - 24
        overrides = {}
        if extra:
            variant = self.wide_map_abi
            bundle = evidence['bundle_identifier']
            for name, signature in variant['private_methods'].items():
                overrides[evidence['symbols'][name]] = dict(bundle=bundle, **signature)
            # The new method precedes deallocateGPUAddress. The three pure
            # physical hooks and the final forwarding methods move together.
            for key in evidence['symbols'].values():
                rule = self.rules[key]
                if rule.get('class') == native['name']:
                    slot = rule['slot']
                    overrides[key] = dict(rule, slot=slot + (extra if slot >= length_slot - 2 else 0),
                                          layout={'size': size, 'slots': len(slots)})
            name = '__ZN16IOAccelMemoryMap27retainedNativeAddressMethodEv'
            evidence['symbols'][name] = name
            overrides[name] = {'class': native['name'], 'slot': length_slot - 2,
                               'layout': {'size': size, 'slots': len(slots)}}
            for name, length_bytes in variant['function_sizes'].items():
                evidence['functions'][name]['size'] = length_bytes
            evidence.update(build=variant['build'],
                            instance_size=size, virtual_count=len(slots))
        directory.mkdir(parents=True, exist_ok=True)
        (directory / 'IOAccelMemoryMapLayout.h').write_text(
            '#pragma once\n'
            f'#define AGX_MAP_WIDE_ALIGNMENT {int(width == 8)}\n'
            f'#define AGX_MAP_HAS_ADDRESS_METHOD {extra}\n'
            f'#define AGX_MAP_NATIVE_BYTES {size}\n'
            f'#define AGX_MAP_TAIL_BYTES {size - addr_field - 8}\n')
        layout = {**evidence['native_layout'], 'alignment': align_field, 'alignment_bytes': width,
                  'accelerator': addr_field - 16, 'task': addr_field - 8, 'gpu_address': addr_field}
        return layout, overrides

    def shared_token_table(self, directory):
        base, length = self.image.section('com.apple.AGXG4P', b'__TEXT_EXEC', b'__text')
        regions = [(base, self.image.read(base, length))]
        prefix = ('34000008/ff00001f f9400269/ffc003ff b940012a/ffc003ff 6b08015f '
                  '54000009/ff00001f f940012a/ffc003ff ')
        indexing = 'f9400129/ffc003ff b9400129/ffc003ff 1b087d28 '
        # The old consumer tests the computed address. The newer one skips
        # an absent table before reading the owner's stride.
        variants = (indexing + 'ab081955 54000000/ff00001f',
                    'b400000a/ff00001f ' + indexing + '8b081955')
        matches = [(address, variant) for variant, tail in enumerate(variants)
                   for address in match_instructions(regions, prefix + tail)]
        if len(matches) != 1:
            raise ValueError('GPU shared event token consumer absent or ambiguous')
        pc, guarded = matches[0]
        table = (self.image.word(pc+20) >> 10 & 4095) * 8
        count = (self.image.word(pc+8) >> 10 & 4095) * 4
        owner = (self.image.word(pc+24+4*guarded) >> 10 & 4095) * 8
        stride = (self.image.word(pc+28+4*guarded) >> 10 & 4095) * 4
        if count != table+8 or owner != table+16:
            raise ValueError('GPU shared token table fields are not contiguous')
        owner_bytes = self.classes['IOGraphicsAccelerator2']['instance_size']
        prefix_bytes = table - self.classes['OSObject']['instance_size']
        directory.mkdir(parents=True, exist_ok=True)
        (directory/'IOAccelSharedTokenLayout.h').write_text(
            '#pragma once\n'
            f'#define AGX_SHARED_TOKEN_PREFIX_BYTES {prefix_bytes}\n'
            f'#define AGX_SHARED_OWNER_BYTES {owner_bytes}\n'
            f'#define AGX_SHARED_STRIDE_FROM_END {owner_bytes-stride}\n'
            f'#define AGX_SHARED_CHECK_TABLE_BASE {guarded}\n')
        return {'consumer': hex(pc), 'table': table, 'count': count, 'owner': owner,
                'owner_stride_from_end': owner_bytes-stride, 'owner_bytes': owner_bytes,
                'test_base_before_index': bool(guarded)}

    def fifo_submission_layout(self):
        submit = self.resolve('__ZN19IOAccelFIFOChannel214submitCommandsEP26IOAccelCommandDescriptor13')
        retain = self.classes['OSObject']['slots'].index(self.exports['__ZNK8OSObject6retainEv'])
        if retain in self.family.functions[submit].vslots:
            return {'retains_submission': True}
        # In the non-retaining family, AGX reports resets through the manager
        # using the submitter and submission from the same FIFO entry.
        agx = BundleIndex(self.image, 'com.apple.AGXG4P',
                          {'classes': self.classes.values(), 'symbols': self.exports})
        dump, = agx.query(strings=['DumpIOFenceInfo\n'])
        drain, = agx.query(strings=['virtual void AGXFirmware::drainFirmwareEventRing()'])
        shared = set(agx.functions[dump].calls) & set(agx.functions[drain].calls)
        address, = self.family.query(candidates=shared, calls=['_lck_mtx_lock', '_lck_mtx_unlock'])
        # Both error paths load the manager into x0 from the accelerator.
        manager, = {(self.image.word(pc) >> 10 & 4095)*8
                    for call in range(dump, agx.functions[dump].end, 4)
                    if self.image.word(call) >> 26 == 0x25
                    and follow_stub(self.image, branch_target(call, self.image.word(call))) == address
                    for pc in range(call-12, call, 4) if self.image.word(pc) & 0xffc0001f == 0xf9400000}
        parent = self.classes['IOGraphicsAccelerator2']['super']
        return {'retains_submission': False, 'error_handler': hex(address),
                'manager_from_parent_end': manager - self.classes[parent]['instance_size']}

    def user_client_method_table(self, name):
        lookup = self.classes[name]['slots'][182]
        pattern = ('90000008/9f00001f 91000108/ffc003ff f9000020 52800609 '
                   '9ba92048 7100005f/ffc003ff 9a9f3100 d65f03c0')
        if not match_instructions([(lookup, canonical_moves(self.image.read(lookup, 32)))], pattern):
            raise ValueError(f'{name} method lookup differs')
        table = page_operand(self.image.word(lookup), self.image.word(lookup + 4), lookup)
        count = self.image.word(lookup + 20) >> 10 & 4095
        return lookup, table, count

    def device_method_layout(self, directory):
        # The family bounds its own table below the first AGX selector.
        family, _, first = self.user_client_method_table('IOAccelDevice2')
        agx = self.g4p_method('AGXDevice', 182)
        agx_lookup = ('f9000020 51000048/ffc003ff 7100111f 54000128 '
                      '90000009/9f00001f 91000129/ffc003ff 5280060a 9baa2500')
        if (not match_instructions([(agx + 16, canonical_moves(self.image.read(agx + 16, 32)))], agx_lookup)
                or self.image.word(agx + 20) >> 10 & 4095 != first):
            raise ValueError('AGXDevice private method lookup differs from its parent boundary')
        pc = agx + 32
        methods = page_operand(self.image.word(pc), self.image.word(pc + 4), pc)
        entries = struct.iter_unpack('<6Q', self.image.read(methods, 48 * 5))
        sizes = []
        for slot, (object_, method, adjust, flags, input_size, output_size) in zip((190, 191, 192, 194, 193), entries):
            if (object_, method, adjust, flags, input_size) != (0, 8 * slot, 1, 3, 0):
                raise ValueError('AGXDevice private method descriptor differs')
            sizes.append(output_size)
        (directory / 'IOAccelDeviceLayout.h').write_text(
            '#pragma once\n'
            f'#define AGX_DEVICE_PRIVATE_SELECTOR {first}\n'
            f'#define AGX_DEVICE_NATIVE_LEGACY_INFO_BYTES {sizes[0]}\n'
            '#define AGX_BRIDGE_DONOR_DEVICE_SELECTORS (AGX_DEVICE_PRIVATE_SELECTOR != 9)\n')
        return {'family_lookup': hex(family), 'agx_lookup': hex(agx), 'agx_table': hex(methods),
                'first_private_selector': first, 'structure_output_sizes': sizes}

    def shared_user_client_layout(self, directory):
        lookup, table, count = self.user_client_method_table('IOAccelSharedUserClient2')
        # Selector 13's reply format is independent of the AGX selector boundary.
        _, _, _, flags, inputs, outputs = struct.unpack('<6Q', self.image.read(table + 13 * 48, 48))
        if count not in (14, 15) or (flags, inputs, outputs) not in ((0, 0, 1), (2, 0, 8)):
            raise ValueError('IOAccelSharedUserClient2 selector 13 contract differs')
        uses_structure = flags == 2
        (directory / 'IOAccelSharedUserClientLayout.h').write_text(
            '#pragma once\n'
            f'#define AGX_BRIDGE_DONOR_SHARED_SELECTORS {int(count != 11)}\n'
            f'#define AGX_SHARED_PRIVATE_SELECTOR {count}\n')
        return {'family_lookup': hex(lookup), 'family_table': hex(table),
                'first_private_selector': count, 'selector_13': {'flags': flags, 'input_count': inputs, 'output_count': outputs,
                                'structure_reply': uses_structure}}

    def resource_create_layout(self, directory):
        initialize = self.g4p_method('AGXResource', 19)
        after = self.g4p_method('AGXResource', 32)
        body = [(initialize, canonical_moves(self.image.read(initialize, after - initialize)))]
        # A nonzero resource block size and flags bit 0 call the texture builder.
        flag_load, = [pc for args in ('aa1303e0 aa1403e1 52800002', '52800002 aa1303e0 aa1403e1')
                      for pc in match_instructions(body,
                          '7941a268 34000008/ff00001f f9400288/ffc003ff 36000008/fff8001f '
                          + args + ' 94000000/fc000000')]
        flags = (self.image.word(flag_load + 8) >> 10 & 4095) * 8
        options_load, = match_instructions(body, 'b9400288/ffc003ff 530d3508 39050268 52800020')
        options = (self.image.word(options_load) >> 10 & 4095) * 4
        call = flag_load + 28
        texture = branch_target(call, self.image.word(call))
        # Flags bit 32 selects the adjacent qword copied to allocation+456.
        tail, = match_instructions([(texture, canonical_moves(self.image.read(texture, 0x200)))],
            'f9400289/ffc003ff b7000069 d2800008 14000002 f9400288/ffc003ff 53071d29 5280004a 390642aa')
        texture_flags = (self.image.word(tail) >> 10 & 4095) * 8
        trailing = (self.image.word(tail + 16) >> 10 & 4095) * 8
        if texture_flags != flags or trailing != flags + 8:
            raise ValueError('AGXResource texture descriptor flags and tail differ between readers')
        (directory / 'IOAccelResourceCreateLayout.h').write_text(
            '#pragma once\n'
            f'#define AGX_TEXTURE_CREATE_OPTIONS_OFFSET {options}\n'
            f'#define AGX_TEXTURE_CREATE_FLAGS_OFFSET {flags}\n')
        return {'initialize': hex(initialize), 'texture': hex(texture), 'options': options,
                'flags': flags, 'trailing_bytes': trailing, 'used_bytes': trailing + 8}

    def write_fence_size(self, name):
        pc = self.resolve(name)
        size = 4
        while self.image.word(pc + size - 4) != 0xd65f03c0:
            size += 4
        return size

    def export(self, evidence, directory, stem):
        map_layout, overrides = None, {}
        if evidence['class'] == 'IOGraphicsAccelerator2':
            layout = self.accelerator_layout
            directory.mkdir(parents=True, exist_ok=True)
            (directory/'IOAccelAcceleratorLayout.h').write_text(
                '#pragma once\n'
                f'#define AGX_ACCELERATOR_BYTES {layout["instance_size"]}\n'
                f'#define AGX_ACCELERATOR_WAIT_FROM_END {layout["wait_from_end"]}\n'
                f'#define AGX_ACCELERATOR_HAS_DEFAULT_214 {int(layout["concrete_slot_214"])}\n')
            evidence = copy.deepcopy(evidence)
            evidence['instance_size'] = layout['instance_size']
            if layout['concrete_slot_214']:
                name = '__ZN22IOGraphicsAccelerator224retainedNativeMethod_214Ev'
                evidence['symbols'][name] = name
                overrides[name] = {'class': evidence['class'], 'slot': 214}
        elif evidence['class'] == 'IOAccelSysMemory':
            extra = self.extended_memory_lookup
            directory.mkdir(parents=True, exist_ok=True)
            (directory / 'IOAccelMemoryLayout.h').write_text(
                '#pragma once\n' f'#define AGX_MEMORY_HAS_EXTENDED_LOOKUP {int(extra is not None)}\n')
            if extra is not None:
                evidence = copy.deepcopy(evidence)
                slots = self.classes['IOAccelMemory']['slots']
                evidence['virtual_count'] += 1
                name = '__ZN13IOAccelMemory20extendedMemoryLookupEv'
                evidence['symbols'][name] = name
                overrides[name] = {'class': 'IOAccelMemory', 'slot': extra,
                                   'layout': {'size': self.classes['IOAccelMemory']['instance_size'], 'slots': len(slots)}}
                for label in ('IOAccelMemory.retainedNativeMethod_19', 'get_memory_map'):
                    evidence['functions'][label]['size'] = 20
                evidence['functions']['accelerator_buffer_factory']['size'] = 28
                evidence['functions']['extended_memory_lookup'] = {'rule': name, 'size': 32}
        elif evidence['class'] == 'IOAccelResource2' and self.extended_memory_lookup is not None:
            evidence = copy.deepcopy(evidence)
            evidence['functions']['memory_mapping_lookup']['size'] = 20
        elif evidence['class'] == 'IOAccelEventMachineFast2':
            extra = self.extra_event_method
            directory.mkdir(parents=True, exist_ok=True)
            (directory / 'IOAccelEventMachineLayout.h').write_text(
                '#pragma once\n' f'#define AGX_EVENT_HAS_EXTRA_METHOD {int(extra is not None)}\n')
            if extra is not None:
                evidence = copy.deepcopy(evidence)
                owner = self.classes['IOAccelEventMachineFast2']
                evidence['virtual_count'] = len(owner['slots'])
                name = '__ZN24IOAccelEventMachineFast219retainedEventMethodEv'
                evidence['symbols'][name] = name
                overrides[name] = {'class': owner['name'], 'slot': extra,
                                   'layout': {'size': owner['instance_size'], 'slots': len(owner['slots'])}}
        elif evidence['class'] == 'IOSurface':
            owner = self.classes['IOSurface']
            size = owner['instance_size']
            direct = len(owner['slots']) == 16
            if direct:
                evidence = copy.deepcopy(evidence)
                evidence['instance_size'] = size
                evidence['virtual_count'] = 16
                name = '_agx_iosurface_create_write_fence'
                evidence['symbols'][name] = name
                evidence['functions']['createWriteFence'] = {'rule': name, 'size': self.write_fence_size(name)}
            directory.mkdir(parents=True, exist_ok=True)
            (directory / 'IOAccelSurfaceLayout.h').write_text(
                '#pragma once\n'
                f'#define AGX_SURFACE_BYTES {size}\n'
                f'#define AGX_SURFACE_HAS_DIRECT_WRITE_FENCE {int(direct)}\n')
        if evidence['class'] == 'IOAccelMemoryMap':
            evidence = copy.deepcopy(evidence)
            map_layout, overrides = self.memory_map(evidence, directory)
        native = self.classes[evidence['class']]
        if (native['instance_size'], len(native['slots'])) != (evidence['instance_size'], evidence['virtual_count']):
            raise ValueError(f"{native['name']} layout differs from the compiled GPU header")
        symbols = {name: hex(self.resolve(rule, overrides)) for name, rule in evidence['symbols'].items()}
        if native['name'] == 'IOAccelSharedUserClient2':
            # The SDK with class-specific new emits a thunk immediately before
            # the port constructor. The earlier provider ends its factory with RET.
            thunk = int(symbols['__ZN22IOAccelBlockFencePort2C1Ev'], 16) - 4
            word = self.image.word(thunk)
            if word >> 26 == 0b000101:
                allocator = follow_stub(self.image, branch_target(thunk, word))
                if allocator == self.exports['__ZN8OSObjectnwEm']:
                    symbols['__ZN22IOAccelBlockFencePort2nwEm'] = hex(thunk)
                elif allocator == self.exports.get('_OSObject_typed_operator_new'):
                    # Typed new forwards the requested size in x1 and this
                    # class's allocation view in x0. Bind the complete thunk.
                    move, page, add = struct.unpack('<3I', self.image.read(thunk - 12, 12))
                    if (move != 0xaa0003e1 or page & 0x9f00001f != 0x90000000
                            or add & 0xffc003ff != 0x91000000):
                        raise ValueError('IOAccelBlockFencePort2 typed allocation thunk differs')
                    symbols['__ZN22IOAccelBlockFencePort2nwEm'] = hex(thunk - 12)
        functions = {}
        for name, entry in evidence['functions'].items():
            address = self.resolve(entry['rule'], overrides)
            size = self.family.functions[address].size if entry.get('graph_size') else entry['size']
            functions[name] = dict(address=hex(address), size=size,
                                   sha256=hashlib.sha256(self.image.read(address, size)).hexdigest())
        record = {'darwin': self.image.darwin_version,
                  'reference_build': evidence['build'], 'class': native['name'],
                  'provider': str(self.path.resolve()), 'provider_sha256': self.digest,
                  'instance_size': native['instance_size'], 'virtual_count': len(native['slots']),
                  'symbols': symbols, 'functions': functions}
        if map_layout:
            record['native_layout'] = map_layout
        if native['name'] == 'IOGraphicsAccelerator2':
            record['native_layout'] = self.accelerator_layout
        if native['name'] == 'IOAccelDevice2':
            record['methods'] = self.device_method_layout(directory)
        if native['name'] == 'IOAccelSharedUserClient2':
            record['methods'] = self.shared_user_client_layout(directory)
        if native['name'] == 'IOAccelResource2':
            record['create_info'] = self.resource_create_layout(directory)
        if native['name'] == 'IOAccelShared2':
            record['token_table'] = self.shared_token_table(directory)
        directory.mkdir(parents=True, exist_ok=True)
        if native['name'] == 'IOAccelFIFOChannel2':
            fifo = self.fifo_submission_layout()
            record['submission'] = fifo
            header = f'#define AGX_FIFO_RETAINS_SUBMISSION {int(fifo["retains_submission"])}\n'
            if not fifo['retains_submission']:
                symbols['_agx_family_record_submission_error'] = fifo['error_handler']
                header += f'#define AGX_SUBMISSION_MANAGER_AFTER_PARENT {fifo["manager_from_parent_end"]}\n'
            (directory / 'IOAccelFIFOLayout.h').write_text('#pragma once\n' + header)
        (directory / (stem + '-bindings.json')).write_text(json.dumps(record, indent=2) + '\n')
        (directory / (stem + '-symbols.txt')).write_text(''.join(
            f'{int(address, 16):x},{name}\n' for name, address in symbols.items()))
        return record


class IOGPUProvider(GPUProvider):
    """Darwin 22 and 23 have one device connection and object-backed queues."""

    @cached_property
    def contract(self):
        return self.recipes[f'darwin{darwin_major(self.image)}']

    @cached_property
    def reference_tables(self):
        # inspect-abi recovers the registration but AGX strips the primary
        # vtable symbols. Identify each surviving table by getMetaClass.
        bundle = self.contract['reference']
        base, size = self.image.section(bundle, b'__TEXT_EXEC', b'__text')
        meta = {r['meta_object']: n for n, r in self.classes.items() if n.startswith('AGX')}
        getters = {}
        for pc in match_instructions([(base, self.image.read(base, size))],
                                     '90000000/9f00001f 91000000/ffc003ff d65f03c0'):
            obj = page_operand(self.image.word(pc), self.image.word(pc + 4), pc)
            if obj in meta:
                getters[pc] = meta[obj]
        base, size = self.image.section(bundle, b'__DATA_CONST', b'__const')
        data = struct.unpack(f'<{size // 8}Q', self.image.read(base, size))
        tables = {}
        for index, value in enumerate(data):
            if value not in getters or index < 9 or data[index-9:index-7] != (0, 0):
                continue
            name = getters[value]
            end = index + 1
            while end < len(data) and data[end] >> 48 == 0xffff:
                end += 1
            if name in tables:
                raise ValueError(f'{name}: ambiguous AGX primary vtable')
            tables[name] = data[index-7:end]
        return tables

    def device_tables(self):
        # externalMethod chooses between two IOExternalMethodDispatch arrays
        # using the device byte. Private legacy methods use 48-byte IOMethods.
        pc = self.classes['IOGPUDeviceUserClient']['slots'][168]
        private = self.reference_tables['AGXDeviceUserClient'][182]
        def operand(at):
            return page_operand(self.image.word(at), self.image.word(at + 4), at)
        def immediate(at):
            return self.image.word(at) >> 10 & 4095
        count = immediate(pc + 0x10) + 1
        dispatch = {}
        for offset in (0x34, 0x24):
            table = operand(pc + offset)
            dispatch[hex(table)] = list(struct.iter_unpack('<Q4I', self.image.read(table, count * 24)))
        first = immediate(private + 4)
        if 'device' not in self.contract:
            table, size = operand(private + 0x10), immediate(private + 8) + 1
            methods = list(struct.iter_unpack('<6Q', self.image.read(table, size * 48)))
            return {'dispatch': dispatch, 'first_private': first,
                    'private_methods': methods, 'private_table': hex(table)}

        # 282.14 uses CCMP w8, #15 followed by B.LS. Two holes in the
        # legacy table are handled by AGXDeviceUserClient::externalMethod.
        table = operand(private + 0x28)
        size = ((self.image.word(private + 0x10) >> 16) & 31) + 1
        methods = list(struct.iter_unpack('<6Q', self.image.read(table, size * 48)))
        external = self.reference_tables['AGXDeviceUserClient'][168]
        direct = {str(immediate(external + select)): struct.unpack(
            '<Q4I', self.image.read(operand(external + delta), 24))
            for select, delta in ((8, 12), (28, 0))}
        trap = self.classes['IOGPUDeviceUserClient']['slots'][185]
        trap_count = immediate(trap) + 1
        traps = {hex(operand(trap + delta)): list(struct.iter_unpack(
            '<3Q', self.image.read(operand(trap + delta), trap_count * 24))) for delta in (32, 16)}
        dispatch_20, = {rows[20][1:] for rows in dispatch.values()}
        shape = dict(dispatch_20=list(dispatch_20), dispatch_count=count, private_selector=first, trap_count=trap_count,
                     private_dispatch={k: list(row[1:]) for k, row in direct.items()},
                     private_methods=[[fn // 8 if virt else ('direct' if fn else None), flags, ni, no]
                                      for _, fn, virt, flags, ni, no in methods])
        if shape != self.contract['device']:
            raise ValueError('AGXDeviceUserClient selector contract differs')
        return dict(dispatch=dispatch, first_private=first, private_methods=methods,
                    private_table=hex(table), private_dispatch=direct, traps=traps)

    def iogpu_export(self, directory):
        spec = self.contract
        for bundle, version in ((spec['family'], spec['version']), (spec['reference'], spec['reference_version'])):
            if self.image.kexts[bundle]['CFBundleVersion'] != version:
                raise ValueError(f'{bundle}: expected {version}')
        pure = self.exports['___cxa_pure_virtual']
        bindings, layouts, fields = {}, {}, {}
        header = ['#pragma once', '#define AGX_IOGPU_FAMILY 1']
        modern = darwin_major(self.image) == 23
        if modern:
            if self.image.kexts['com.apple.iokit.IOSurface']['CFBundleVersion'] != spec['surface_version']:
                raise ValueError('IOSurface version differs')
            header.append('#define AGX_IOGPU_DARWIN23 1')
        regions, _ = self.image.regions(spec['family'])
        for name, (base, size, count) in spec['layouts'].items():
            row = self.classes[name]
            prefix = f'{len(name)}{name}'
            table = self.exports['__ZTV' + prefix]
            slots = list(struct.unpack(f'<{count}Q', self.image.read(table + 16, 8 * count)))
            if (row['super'], row['instance_size'], row['slots']) != (base, size, slots):
                raise ValueError(f'{name}: IOGPU layout differs')
            meta = self.metaclass_constructor(name)
            parent = self.classes[base]['slots']
            layouts[name] = dict(super=base, instance_size=size, virtual_count=count,
                                 meta_object=hex(row['meta_object']), registration=hex(meta),
                                 vtable=hex(table), slots=list(map(hex, slots)),
                                 overrides=[i for i, pair in enumerate(zip(slots, parent)) if pair[0] != pair[1]],
                                 pure=[i for i, p in enumerate(slots) if p == pure])
            header.extend([f'#define AGX_{name}_BYTES {size}', f'#define AGX_{name}_SLOTS {count}'])
            for suffix in ('10gMetaClassE', '9metaClassE', '10superClassE'):
                key = '__ZN' + prefix + suffix
                bindings[key] = self.exports[key]
            bindings['__ZTV' + prefix] = table
            bindings[f'__ZNK{prefix}12getMetaClassEv'] = slots[7]
            for index, target in enumerate(slots):
                if target != pure:
                    bindings[f'_agx_{name}_{index}'] = target
            if name in spec['subclass_bases']:
                ctor, dtor = constructor(self.image, regions, table)
                bindings[f'__ZN{prefix}C2EPK11OSMetaClass'] = ctor
                bindings[f'__ZN{prefix}D2Ev'] = dtor

        reference = {}
        for name, (base, size) in spec['reference_classes'].items():
            row = self.classes[name]
            if (row['super'], row['instance_size']) != (base, size):
                raise ValueError(f'{name}: AGX registration differs')
            reference[name] = dict(super=base, instance_size=size, meta_object=hex(row['meta_object']))
            if modern:
                header.append(f'#define AGX_{name}_BYTES {size}')
        if modern and {n: len(t) for n, t in self.reference_tables.items()} != spec['reference_slots']:
            raise ValueError('AGXG9P primary vtable lengths differ')
        for name, slots in sorted(self.reference_tables.items()):
            if modern:
                header.append(f'#define AGX_{name}_SLOTS {len(slots)}')
            row = self.classes[name]
            base = row['super']
            while base.startswith('AGX') and base not in self.reference_tables:
                base = self.classes[base]['super']
            parent = self.reference_tables.get(base, self.classes[base]['slots'])
            reference.setdefault(name, dict(super=row['super'], instance_size=row['instance_size'],
                                            meta_object=hex(row['meta_object'])))
            reference[name].update(slots=list(map(hex, slots)), virtual_count=len(slots),
                                   compared_to=base, overrides=[i for i, (a, b) in enumerate(zip(slots, parent)) if a != b])
        accelerator = self.reference_tables[spec.get('accelerator', 'AGXAcceleratorG5P_C0')]
        for index, target in spec['factories'].items():
            pc = accelerator[int(index)]
            if page_operand(self.image.word(pc), self.image.word(pc + 4), pc) != self.classes[target]['meta_object']:
                raise ValueError(f'AGX factory {index} does not allocate {target}')
            header.append(f'#define AGX_FACTORY_{target} {index}')

        for name, pattern in spec['helpers'].items():
            bindings[name], = self.instruction_hits(dict(bundle=spec['family'], masked_instructions=pattern))
        # IOGPU::start registrations 4–6 have no counterpart in 65.60.1's stop.
        if not modern:
            for name, delta in (('wired_limit', 0x84), ('rsrc_limit', 0x90), ('enable_pq', 0x9c)):
                pc = self.classes['IOGPU']['slots'][86] + delta
                bindings['_agx_gpu_oid_' + name] = page_operand(self.image.word(pc), self.image.word(pc + 4), pc)
        # AGXWorkQueue[19] enters a gate block, which passes the restart
        # action to the accelerator's second command gate.
        pc = self.reference_tables['AGXWorkQueue'][19] + 0x28
        block = page_operand(self.image.word(pc), self.image.word(pc + 4), pc)
        pc = block + 0x1c
        restart = page_operand(self.image.word(pc), self.image.word(pc + 4), pc)

        def instruction(name, index, delta):
            if name == 'restart':
                return restart + delta
            slots = self.reference_tables[name] if name.startswith('AGX') else self.classes[name]['slots']
            return slots[index] + delta

        for key, (name, index, delta, opcode) in spec['fields'].items():
            pc = instruction(name, index, delta)
            word = self.image.word(pc)
            if word != int(opcode, 16):
                raise ValueError(f'{name}[{index}]+{delta:#x}: {key} access differs')
            if word >> 22 == 0x2a5:  # LDP Xt1, Xt2, [Xn, #imm7 * 8]
                offset = ((word >> 15 & 127) + (key == 'SUBMISSION_END')) * 8
                width = 8
            else:
                offset = (word >> 10 & 4095) << (word >> 30)
                width = 1 << (word >> 30)
            fields[key] = dict(address=hex(pc), offset=offset, width=width)
            header.append(f'#define AGX_{key} {offset}')
        # 21H16 reads the packet and resource records with a cursor.
        # Each parser advances it by an immediate number of bytes.
        record_sizes = {}
        for key, (name, index, delta, step, opcode) in spec.get('record_sizes', {}).items():
            pc = instruction(name, index, delta)
            advance = branch_target(pc, self.image.word(pc)) + step
            word = self.image.word(advance)
            if word != int(opcode, 16):
                raise ValueError(f'{key} record stride differs')
            record_sizes[key] = word >> 10 & 4095
            header.append(f'#define AGX_{key}_BYTES {record_sizes[key]}')

        # Queue and resource initializers pass each embedded wait list to
        # init_events. The submit path passes fence lists to merge_events.
        lists = spec.get('event_lists', {
            'QUEUE_WAITS': ['IOGPUCommandQueue', 27, 0x11c, '91126260'],
            'QUEUE_DEPENDENCIES': ['IOGPUCommandQueue', 27, 0x124, '91136260'],
            'FENCE_EVENTS': ['AGXCommandQueue', 20, 0x1ed8, '91006301'],
            'FENCE_TA_EVENTS': ['AGXCommandQueue', 20, 0x1eec, '91016301'],
        })
        for key, (name, index, delta, opcode) in lists.items():
            pc = instruction(name, index, delta)
            word = self.image.word(pc)
            if word != int(opcode, 16):
                raise ValueError(f'{name}: {key} address differs')
            offset = word >> 10 & 4095
            fields[key] = dict(address=hex(pc), offset=offset, width=64)
            header.append(f'#define AGX_{key} {offset}')
        priority = self.reference_tables['AGXCommandQueue'][22] + 0x7c
        table = page_operand(self.image.word(priority), self.image.word(priority + 4), priority)
        priorities = struct.unpack('<6I', self.image.read(table, 24))
        header.append('#define AGX_WORK_PRIORITIES {' + ', '.join(map(str, priorities)) + '}')
        # AGX resolves these nonvirtual methods through stubs. Bind the
        # actual family targets, never a function in the reference driver.
        for key, (name, index, delta, pattern) in spec['reference_calls'].items():
            pc = instruction(name, index, delta)
            target = follow_stub(self.image, branch_target(pc, self.image.word(pc)))
            if target not in self.instruction_hits(dict(bundle=spec['family'], masked_instructions=pattern)):
                raise ValueError(f'{name}[{index}]+{delta:#x}: {key} differs')
            bindings[key] = target
        for key, (name, index, delta, _) in lists.items():
            fence = key.startswith('FENCE_')
            pc = instruction(name, index, delta) + (8 if fence else 4)
            target = follow_stub(self.image, branch_target(pc, self.image.word(pc)))
            if target != bindings['_agx_gpu_merge_events' if fence else '_agx_gpu_init_events']:
                raise ValueError(f'{name}: {key} event helper differs')
        for key, (name, sites, pattern) in spec['surface_calls'].items():
            pcs = [instruction(name, i, delta) for i, delta in sites]
            target, = {follow_stub(self.image, branch_target(pc, self.image.word(pc))) for pc in pcs}
            if target not in self.instruction_hits(dict(bundle='com.apple.iokit.IOSurface', masked_instructions=pattern)):
                raise ValueError(f'{key}: unexpected IOSurface target')
            bindings[key] = target
        if not modern:
            pc = accelerator[191] + 0x170
            bindings['_agx_gpu_create_surface_fence'] = follow_stub(self.image, branch_target(pc, self.image.word(pc)))
        # Both the client-address getter and the PTE builder index the same
        # 32-byte region records. Regions 11 and 12 have no old G3 index.
        table, = {page_operand(self.image.word(pc), self.image.word(pc + 4), pc)
                  for i, delta in ((20, 0x2c), (26, 0x34 if modern else 0x48))
                  for pc in [self.reference_tables['AGXLegacyMemoryMap'][i] + delta]}
        address_regions = list(struct.iter_unpack('<4Q', self.image.read(table, 13 * 32)))
        for index in (11, 12):
            start, length, flags, _ = address_regions[index]
            header.append(f'#define AGX_GPU_REGION_{index} {{0x{start:x}ULL, 0x{length:x}ULL, 0x{flags:x}}}')
        include = self.classes['IOGPUChannel']['slots'][19] + 0x14
        bindings['_agxg3_native_event_include'] = branch_target(include, self.image.word(include))
        bindings['_agx_gpu_map_complete'] = bindings['_agx_gpu_map_prepare'] + 8
        # AGX advances the two stamp tables and calls the same two family
        # routines as IOGPUEventMachine[23]. Check both call sites.
        for key, native, agx in (('_agx_gpu_notify_stamp', 0x1c, 0x48), ('_agx_gpu_wake_scheduler', 0x2c, 0x58)):
            calls = (self.classes['IOGPUEventMachine']['slots'][23] + native,
                     self.reference_tables['AGXEventMachine'][23] + agx)
            bindings[key], = {follow_stub(self.image, branch_target(pc, self.image.word(pc))) for pc in calls}
        device = self.device_tables()
        header.append(f'#define AGX_DEVICE_PRIVATE_SELECTOR {device["first_private"]}')
        if modern:
            for i, method in enumerate(device['private_methods']):
                header.append(f'#define AGX_PRIVATE_{i}_INPUT_BYTES {method[4]}')
                header.append(f'#define AGX_PRIVATE_{i}_OUTPUT_BYTES {method[5]}')
        record = dict(darwin=self.image.darwin_version, provider_sha256=self.digest,
                      family=spec['family'], version=spec['version'], classes=layouts, reference=reference,
                      fields=fields, device=device, address_regions=address_regions,
                      symbols={k: hex(v) for k, v in sorted(bindings.items())})
        directory.mkdir(parents=True, exist_ok=True)
        if modern:
            record.update(reference_bundle=spec['reference'], reference_version=spec['reference_version'],
                          surface_version=spec['surface_version'], factories=spec['factories'], record_sizes=record_sizes)
        (directory / 'IOAccelFamilyABI.h').write_text('\n'.join(header) + '\n')
        (directory / 'ioaccel-iogpu-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
        (directory / 'ioaccel-iogpu-symbols.txt').write_text(''.join(
            f'{v:x},{k}\n' for k, v in sorted(bindings.items())))
        return record


def default_provider(ios=None):
    return mother_kernelcache(ios)


def profiles():
    return json.loads(RECIPES.read_text())['profiles']


def export_profiles(source, kernel, output, names=(), *, ctx=None):
    ctx = ctx or ProviderContext.load(source, kernel, output)
    if darwin_major(ctx.image) in (22, 23):
        yield 'ioaccel-iogpu', IOGPUProvider(source, kernel, output, ctx).iogpu_export(output)
        return
    provider = GPUProvider(source, kernel, output, ctx)
    selected = provider.recipes['profiles']
    for name in names or selected:
        stem = 'ioaccel-' + name
        yield stem, provider.export(selected[name], output, stem)


def export_set(source, kernel, output, names=()):
    return [stem for stem, _ in export_profiles(source, kernel, output, names)]


def resolve(source, kernel, directory, ctx=None):
    bindings, classes = {}, {}
    for _, profile in export_profiles(source, kernel, directory, ctx=ctx):
        classes.update(profile.get('classes', {}))
        bindings.update({name: int(value, 16) for name, value in profile['symbols'].items()})
    return {'bindings': bindings, 'classes': classes} if classes else {'bindings': bindings}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, allow_abbrev=False)
    parser.add_argument('--ios', help='iOS target series or version (default: 13)')
    parser.add_argument('--source', type=Path, help='decompressed GPU provider kernelcache')
    parser.add_argument('--kernel-symbols', type=Path)
    parser.add_argument('--output', type=Path)
    parser.add_argument('--profile', action='append', choices=list(profiles()))
    args = parser.parse_args(argv)
    try:
        ctx = BuildContext.resolve(args.ios)
        build = ctx.build
        source = args.source or default_provider(args.ios)
    except ValueError as error:
        parser.error(str(error))
    kernel = args.kernel_symbols or ctx.default_kernel_symbols()
    output = args.output or build / 'gpu/generated'
    stems = export_set(source, kernel, output, args.profile or ())
    print(json.dumps(dict(source=str(source.resolve()), kernel_symbols=str(kernel.resolve()),
                          output=str(output), profiles=stems), indent=2))
    return 0
