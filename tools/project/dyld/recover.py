"""Recover split-seg v2 for ARM64 images reconstructed from iOS 13/14 donors.

Roots are registration/reflection sections, exported property descriptors, and
arguments to typed Swift runtime calls. Arbitrary data integers never become
pointers. Proven extraction errors are returned as explicit byte corrections.

Independent implementation of swiftlang/swift swift-5.2-RELEASE:
include/swift/ABI/{Metadata.h,MetadataValues.h}, Basic/RelativePointer.h,
Reflection/Records.h; lib/IRGen/{GenKeyPath,GenProto,MetadataRequest}.cpp.
ARM64 split encoding follows Apple's dyld-750.6 / ld64 format.
"""
from collections import Counter, deque, defaultdict
from dataclasses import dataclass
from bisect import bisect_right
import mmap
from pathlib import Path
import struct

from project.dyld.image import commands, export_data
from project.dyld.fixups import ExportImage, bindings, rebase_locations, trie_entries, encode_uleb, resolve_export
from project.dyld.cache import macho, uleb
from project.dyld.relocation import recover_relocations
from project.dyld.slide import slide_range


def layout(data, image=0):
    segments, sections = [], []
    for at, kind, _ in commands(data, image):
        if kind != 0x19:
            continue
        name = data[at+8:at+24].rstrip(b'\0').decode()
        vm, size, file, length = struct.unpack_from('<4Q', data, at+24)
        seg = dict(name=name, vm=vm, size=size, file=file, length=length)
        segments.append(seg)
        for i in range(struct.unpack_from('<I', data, at+64)[0]):
            pos = at+72+i*80
            label = data[pos:pos+16].rstrip(b'\0').decode()
            addr, count, offset = struct.unpack_from('<QQI', data, pos+32)
            sections.append(dict(segment=name, name=label, vm=addr, size=count, file=offset))
    return segments, sections


class DonorCache:
    def __init__(self, path):
        self.stream = Path(path).open('rb')
        self.data = mmap.mmap(self.stream.fileno(), 0, access=mmap.ACCESS_READ)
        maps, count, images, number = struct.unpack_from('<4I', self.data, 16)
        self.maps = [struct.unpack_from('<3Q', self.data, maps+i*32) for i in range(count)]
        self.images = {}
        for i in range(number):
            vm, _, _, name, _ = struct.unpack_from('<3Q2I', self.data, images+i*32)
            path = self.data[name:self.data.find(b'\0', name)].decode()
            self.images[path] = vm
        slide, _ = slide_range(self.data)
        self.mask, self.add = struct.unpack_from('<2Q', self.data, slide+24)

    def offset(self, vm):
        for start, size, file in self.maps:
            if start <= vm < start+size:
                return file+vm-start
        raise ValueError(f'outside donor mappings: {vm:#x}')

    def unpack(self, fmt, vm):
        return struct.unpack_from('<'+fmt, self.data, self.offset(vm))

    def pointer(self, vm):
        raw, = self.unpack('Q', vm)
        value = raw & ~self.mask
        return value+self.add if value else 0

    def exported_image(self, path):
        if path not in self.images:
            return None
        address = self.images[path]
        image = self.offset(address)
        dependencies, reexports = [], []
        for at, kind, size in commands(self.data, image):
            if kind in (0xc, 0x80000018, 0x8000001f, 0x80000023, 0x20):
                start = at+struct.unpack_from('<I', self.data, at+8)[0]
                dependency = self.data[start:self.data.find(b'\0', start, at+size)].decode()
                dependencies.append(dependency)
                if kind == 0x8000001f:
                    reexports.append(dependency)
        return ExportImage(address, export_data(self.data, image), dependencies, reexports)


class _SwiftDescriptors:
    def __init__(self, donor, raw, install_name):
        self.donor, self.relative = donor, install_name
        self.data = bytes(raw)
        self.segments, self.sections = layout(self.data)
        self.old_segments, self.old_sections = layout(donor.data, donor.offset(donor.images[install_name]))
        self.by_section = {(s['segment'], s['name']): s for s in self.sections}
        self.by_segment = {s['name']: s for s in self.segments}
        self.section_pairs = None
        before = [s for s in self.old_sections if s['size']]
        after = [s for s in self.sections if s['size']]
        if [(s['segment'], s['name']) for s in before] != [(s['segment'], s['name']) for s in after]:
            # A reconstruction may merge segments. Section identity/order, not
            # the OS version or cache slide-table layout, determines the map.
            if [(s['name'], s['size']) for s in before] != [(s['name'], s['size']) for s in after]:
                raise ValueError(f'{install_name}: reconstructed sections cannot be paired with donor sections')
            self.section_pairs = list(zip(before, after))
        self.records, self.errors, self.mismatches, self.unmapped = {}, [], [], []
        self.boundaries = Counter()
        self.nodes = Counter()
        self.visited = set()
        self.queue = deque()
        self.typeref_exclusions = []

    def old_segment(self, vm):
        return next((s for s in self.old_segments if s['vm'] <= vm < s['vm']+s['size']), None)

    def project(self, vm):
        if self.section_pairs is not None:
            for old, new in self.section_pairs:
                if old['vm'] <= vm < old['vm']+old['size']:
                    delta = vm-old['vm']
                    return new['vm']+delta, new['file']+delta, new['segment'], new['name']
        for old in self.old_sections:
            if old['vm'] <= vm < old['vm']+old['size']:
                new = self.by_section.get((old['segment'], old['name']))
                if new and vm-old['vm'] < new['size']:
                    return new['vm']+vm-old['vm'], new['file']+vm-old['vm'], new['segment'], new['name']
        old = self.old_segment(vm)
        if old:
            new = self.by_segment.get(old['name'])
            if new and vm-old['vm'] < new['size']:
                delta = vm-old['vm']
                return new['vm']+delta, new['file']+delta, new['name'], '<segment padding>'
        return None

    def field(self, vm, kind, mask=0, indirect=False, nullable=True):
        value, = self.donor.unpack('i', vm)
        if nullable and not value:
            return 0
        target = vm+(value & ~mask)
        source_projection, target_projection = self.project(vm), self.project(target)
        if source_projection and target_projection:
            src, file, segment, section = source_projection
            dst, _, dst_segment, dst_section = target_projection
            expected = dst-src | (value & mask)
            present, = struct.unpack_from('<i', self.data, file)
            record = dict(kind=kind, site=src, file=file, target=dst, mask=mask,
                          donor_site=vm, donor_target=target, donor_value=value,
                          value=present, expected=expected,
                          source_section=segment+','+section, target_section=dst_segment+','+dst_section,
                          cross_segment=segment != dst_segment, needs_relocation=segment != dst_segment)
            if vm in self.records:
                old = self.records[vm]
                if (old['target'], old['mask']) != (dst, mask):
                    self.errors.append(dict(reason='conflicting typed field', first=old, second=record))
            else:
                self.records[vm] = record
                if present != expected:
                    self.mismatches.append(record)
        else:
            self.boundaries[kind+': external or unmappable target'] += 1
            self.unmapped.append(dict(kind=kind, donor_site=vm, donor_target=target,
                                      source=source_projection, target=target_projection, value=value))
        if indirect:
            target = self.donor.pointer(target)
        return target

    def add(self, kind, address, extra=0):
        if not address:
            return
        if not self.old_segment(address):
            self.boundaries[kind+': external descriptor'] += 1
            return
        key = kind, address, extra
        if key not in self.visited:
            self.visited.add(key)
            self.queue.append(key)

    def context_field(self, at, kind, mask=1, indirect_bit=1):
        value, = self.donor.unpack('I', at)
        target = self.field(at, kind, mask, bool(value & indirect_bit))
        self.add('context', target)

    def requirement(self, at):
        kind, = self.donor.unpack('I', at)
        kind &= 31
        self.field(at+4, 'generic_requirement.param')
        if kind == 0:
            value, = self.donor.unpack('I', at+8)
            target = self.field(at+8, 'generic_requirement.protocol', 3, bool(value & 1))
            if not value & 2:
                self.add('context', target)
        elif kind in (1, 2):
            self.field(at+8, 'generic_requirement.type')
        elif kind == 3:
            value, = self.donor.unpack('I', at+8)
            target = self.field(at+8, 'generic_requirement.conformance_record', 1, bool(value & 1))
            if target and self.old_segment(target):
                self.add('conformance', self.field(target, 'conformance.record'))
        elif kind != 31:
            self.errors.append(dict(reason='unknown generic requirement', address=at, kind=kind))

    def generic(self, at, type_kind=None):
        if type_kind is not None:
            self.field(at, 'generic_context.instantiation_cache')
            pattern = self.field(at+4, 'generic_context.default_pattern')
            self.add('generic_pattern', pattern, type_kind)
            at += 8
        params, requirements, _, _ = self.donor.unpack('4H', at)
        at = (at+8+params+3)&-4
        for i in range(requirements):
            self.requirement(at+i*12)
        return at+12*requirements

    def context(self, at):
        flags, = self.donor.unpack('I', at)
        kind, version, specific = flags & 31, flags >> 8 & 255, flags >> 16
        self.nodes['context.'+str(kind)] += 1
        if version:
            self.errors.append(dict(reason='context ABI version', address=at, version=version))
            return
        self.context_field(at+4, 'context.parent')
        if kind in (0, 1, 3, 16, 17, 18):
            self.field(at+8, 'context.extended_type' if kind == 1 else 'context.name')
        if kind == 0:
            return
        if kind == 3:
            requirements, witnesses = self.donor.unpack('2I', at+12)
            self.field(at+20, 'protocol.associated_names')
            cursor = at+24
            for i in range(requirements):
                self.requirement(cursor+12*i)
            cursor += 12*requirements
            for i in range(witnesses):
                self.field(cursor+8*i+4, 'protocol.default_implementation')
            return
        sizes = {1: 12, 2: 8, 4: 8, 16: 44, 17: 28, 18: 28}
        if kind not in sizes:
            self.errors.append(dict(reason='context kind', address=at, kind=kind))
            return
        cursor = at+sizes[kind]
        if kind >= 16:
            self.field(at+12, 'type.access_function')
            self.add('field_descriptor', self.field(at+16, 'type.fields'))
            if kind == 16:
                self.field(at+20, 'class.superclass_type')
                if specific & 0x2000:
                    self.field(at+24, 'class.resilient_bounds')
        if flags & 0x80:
            cursor = self.generic(cursor, kind if kind >= 16 else None)
        if kind == 2 and specific & 1:
            self.field(cursor, 'anonymous.mangled_name')
        elif kind == 4:
            for i in range(specific):
                self.field(cursor+i*4, 'opaque.underlying_type')
        elif kind >= 16:
            if kind == 16 and specific & 0x2000:
                type_kind = specific >> 9 & 7
                target = self.field(cursor, 'class.resilient_superclass', indirect=type_kind in (1, 3))
                if type_kind in (0, 1):
                    self.add('context', target)
                cursor += 4
            init = specific & 3
            if init == 2:
                self.field(cursor, 'foreign_metadata.completion')
                cursor += 4
            elif init == 1:
                self.field(cursor, 'singleton_metadata.cache')
                target = self.field(cursor+4, 'singleton_metadata.incomplete_or_pattern')
                self.field(cursor+8, 'singleton_metadata.completion')
                if kind == 16 and specific & 0x2000:
                    self.add('resilient_pattern', target)
                cursor += 12
            if kind == 16 and specific & 0x8000:
                count, = self.donor.unpack('I', cursor+4)
                cursor += 8
                for i in range(count):
                    self.field(cursor+i*8+4, 'class.method_impl')
                cursor += count*8
            if kind == 16 and specific & 0x4000:
                count, = self.donor.unpack('I', cursor)
                cursor += 4
                for i in range(count):
                    self.context_field(cursor+i*12, 'class.override_class')
                    value, = self.donor.unpack('I', cursor+i*12+4)
                    self.field(cursor+i*12+4, 'class.override_method', 1, bool(value & 1))
                    self.field(cursor+i*12+8, 'class.override_impl')
                cursor += count*12
            if kind == 16 and specific & 0x2000 and self.donor.unpack('I', at+28)[0] & 1:
                self.field(cursor, 'class.objc_resilient_stub')

    def conformance(self, at):
        self.nodes['conformance'] += 1
        self.context_field(at, 'conformance.protocol')
        flags, = self.donor.unpack('I', at+12)
        type_kind = flags >> 3 & 7
        target = self.field(at+4, 'conformance.type', indirect=type_kind in (1, 3))
        if type_kind in (0, 1):
            self.add('context', target)
        self.field(at+8, 'conformance.witness_pattern')
        cursor = at+16
        if flags & 0x40:
            self.context_field(cursor, 'conformance.retroactive_context')
            cursor += 4
        for _ in range(flags >> 8 & 255):
            self.requirement(cursor)
            cursor += 12
        if flags & 0x10000:
            count, = self.donor.unpack('I', cursor)
            cursor += 4
            for i in range(count):
                self.field(cursor+i*8, 'conformance.resilient_requirement', 1)
                self.field(cursor+i*8+4, 'conformance.resilient_witness')
            cursor += count*8
        if flags & 0x20000:
            self.field(cursor+4, 'generic_witness.instantiator')
            self.field(cursor+8, 'generic_witness.private_data')

    def generic_pattern(self, at, type_kind):
        self.nodes['generic_pattern.'+str(type_kind)] += 1
        self.field(at, 'generic_pattern.instantiate')
        self.field(at+4, 'generic_pattern.complete')
        flags, = self.donor.unpack('I', at+8)
        if type_kind == 16:
            self.field(at+12, 'generic_class_pattern.destroy')
            self.field(at+16, 'generic_class_pattern.ivar_destroy')
            cursor = at+32
            count = bool(flags & 1)+bool(flags & 0x80000000)
        else:
            self.field(at+12, 'generic_value_pattern.value_witness', 1)
            cursor = at+16
            count = bool(flags & 1)
        for i in range(count):
            self.field(cursor+i*8, 'generic_pattern.partial_data')

    def field_descriptor(self, at):
        self.nodes['field_descriptor'] += 1
        self.field(at, 'field_descriptor.type')
        self.field(at+4, 'field_descriptor.superclass')
        _, size, count = self.donor.unpack('2HI', at+8)
        for i in range(count):
            self.field(at+16+size*i+4, 'field_record.type')
            self.field(at+16+size*i+8, 'field_record.name')

    def keypath_component(self, at, property_descriptor=False):
        """Swift 5.2 GenKeyPath.cpp / KeyPath.swift pattern component body."""
        header, = self.donor.unpack('I', at)
        tag, payload = header >> 24 & 127, header & 0xffffff
        cursor = at+4
        if property_descriptor and header == 0:
            return cursor
        if tag in (1, 3):
            offset = payload & 0x7fffff
            if offset == 0x7ffffd:
                self.field(cursor, 'keypath.stored_offset', 1)
            if offset >= 0x7ffffd:
                cursor += 4
        elif tag == 2:
            if not payload & 0x300000:
                self.field(cursor, 'keypath.computed_id')
            cursor += 4
            self.field(cursor, 'keypath.getter')
            cursor += 4
            if payload & 0x400000:
                self.field(cursor, 'keypath.setter')
                cursor += 4
            if payload & 0x80000:
                for name in ('layout', 'witnesses', 'initializer'):
                    self.field(cursor, 'keypath.arguments_'+name)
                    cursor += 4
        elif tag == 4:
            pass
        elif tag == 0 and not property_descriptor:
            value, = self.donor.unpack('I', cursor)
            target = self.field(cursor, 'keypath.external_property', 1, bool(value & 1))
            if self.old_segment(target):
                self.keypath_component(target, True)
            cursor += 4
            for _ in range(payload):
                self.field(cursor, 'keypath.external_argument', 1)
                cursor += 4
            return self.keypath_component(cursor)
        else:
            raise ValueError(f'unsupported keypath component {header:#x} at {at:#x}')
        return cursor

    def keypath(self, at):
        self.field(at, 'keypath.once')
        environment = self.field(at+4, 'keypath.generic_environment')
        if environment:
            # GenProto.cpp getAddrOfGenericEnvironment emits a packed structure
            # into __swift5_typeref, not a symbolic mangled-name string.
            flags, = self.donor.unpack('I', environment)
            levels, requirements = flags & 0xfff, flags >> 12 & 0xffff
            params, = self.donor.unpack('H', environment+4+2*(levels-1))
            cursor = environment+4+2*levels+params
            self.typeref_exclusions.append((environment, cursor+12*requirements))
            for index in range(requirements):
                requirement = cursor+12*index
                kind = self.donor.unpack('I', requirement)[0] & 31
                self.field(requirement+4, 'generic_environment.requirement.param')
                if kind == 0:
                    self.field(requirement+8, 'generic_environment.requirement.protocol', 3)
                elif kind in (1, 2):
                    self.field(requirement+8, 'generic_environment.requirement.type')
                elif kind == 3:
                    self.field(requirement+8, 'generic_environment.requirement.conformance', 1)
                elif kind != 31:
                    raise ValueError(f'unsupported generic environment requirement {kind}')
        self.field(at+8, 'keypath.root_type', 1)
        self.field(at+12, 'keypath.value_type', 1)
        self.field(at+16, 'keypath.kvc_string')
        size = self.donor.unpack('I', at+20)[0] & 0xffffff
        cursor, end = at+24, at+24+size
        while cursor < end:
            cursor = self.keypath_component(cursor)
            if cursor < end:
                self.field(cursor, 'keypath.intermediate_type', 1)
                cursor += 4
        if cursor != end:
            raise ValueError(f'keypath buffer ends at {cursor:#x}, expected {end:#x}')

    def property_descriptors(self):
        # Swift's MV symbol suffix is the exported property descriptor entity.
        exports = export_data(self.data)
        if not exports:
            return
        base = next(s['vm'] for s in self.segments if s['file'] == 0 and s['length'])
        for name, terminal in trie_entries(exports):
            if not name.startswith(('_$s', '_$S')) or not name.endswith('MV'):
                continue
            flags, cursor = uleb(terminal, 0)
            if flags & 0xb:
                continue
            offset, _ = uleb(terminal, cursor)
            address = self.old_address(base+offset)
            if address is not None:
                self.keypath_component(address, True)

    def old_address(self, address):
        if self.section_pairs is not None:
            for old, new in self.section_pairs:
                if new['vm'] <= address < new['vm']+new['size']:
                    return old['vm']+address-new['vm']
        for section in self.sections:
            if section['vm'] <= address < section['vm']+section['size']:
                old = next(s for s in self.old_sections if (s['segment'], s['name']) == (section['segment'], section['name']))
                return old['vm']+address-section['vm']
        for segment in self.segments:
            if segment['vm'] <= address < segment['vm']+segment['size']:
                old = next(s for s in self.old_segments if s['name'] == segment['name'])
                return old['vm']+address-segment['vm']
        return None

    def roots(self):
        for section in self.old_sections:
            name, start, end = section['name'], section['vm'], section['vm']+section['size']
            if name in ('__swift5_types', '__swift5_protos', '__swift5_proto'):
                for at in range(start, end, 4):
                    value, = self.donor.unpack('I', at)
                    if name == '__swift5_proto':
                        self.add('conformance', self.field(at, 'root.conformance'))
                    elif name == '__swift5_types':
                        target = self.field(at, 'root.type', 3, value & 3 == 1)
                        if value & 3 in (0, 1):
                            self.add('context', target)
                    else:
                        self.add('context', self.field(at, 'root.protocol', 3, bool(value & 1)))
            elif name == '__swift5_fieldmd':
                at = start
                while at < end:
                    self.add('field_descriptor', at)
                    _, size, count = self.donor.unpack('2HI', at+8)
                    at += 16+size*count
                if at != end:
                    self.errors.append(dict(reason='field metadata size mismatch', address=at, end=end))
            elif name == '__swift5_typeref':
                at = start
                while at < end:
                    excluded_end = next((end for begin, end in self.typeref_exclusions if begin <= at < end), None)
                    if excluded_end is not None:
                        at = excluded_end
                        continue
                    marker, = self.donor.unpack('B', at)
                    at += 1
                    if 1 <= marker <= 0x17:
                        if marker in (1, 2):
                            target = self.field(at, 'root.symbolic_context', indirect=marker == 2, nullable=False)
                            self.add('context', target)
                        at += 4
                    elif 0x18 <= marker <= 0x1f:
                        at += 8

    def run(self):
        self.roots()
        while self.queue:
            kind, at, extra = self.queue.popleft()
            try:
                if kind == 'generic_pattern':
                    self.generic_pattern(at, extra)
                elif kind == 'resilient_pattern':
                    self.nodes[kind] += 1
                    for offset, label in ((0,'relocate'), (4,'destroy'), (8,'ivar_destroy'), (16,'data'), (20,'metaclass')):
                        self.field(at+offset, 'resilient_class_pattern.'+label)
                else:
                    getattr(self, kind)(at)
            except (ValueError, struct.error) as error:
                self.errors.append(dict(reason=str(error), node_kind=kind, address=at))
        records = list(self.records.values())
        return dict(image=self.relative, nodes=self.nodes, boundaries=self.boundaries,
                    fields=len(records), cross_segment=sum(r['cross_segment'] for r in records),
                    needs_relocation=sum(r['needs_relocation'] for r in records),
                    by_kind=Counter(r['kind'] for r in records),
                    cross_by_kind=Counter(r['kind'] for r in records if r['cross_segment']),
                    mismatches=self.mismatches, errors=self.errors, unmapped=self.unmapped, records=records)


def _signed(value, width):
    return (value ^ (1 << (width-1)))-(1 << (width-1))


def _code_references(data, embedded=()):
    """Decode address-bearing ARM64 instructions, excluding LC_DATA_IN_CODE."""
    _, sections = layout(data)
    excluded = set(embedded)
    for at, kind, _ in commands(data):
        if kind == 0x29:
            start, size = struct.unpack_from('<2I', data, at+8)
            for offset, length, _ in struct.iter_unpack('<IHH', data[start:start+size]):
                excluded.update(range(offset & ~3, offset+length, 4))
    for section in sections:
        if section['name'] not in ('__text', '__stubs', '__stub_helper'):
            continue
        for offset in range(0, section['size'] & ~3, 4):
            file, pc = section['file']+offset, section['vm']+offset
            if file in excluded:
                continue
            word, = struct.unpack_from('<I', data, file)
            instruction = word & 0x9f000000
            if instruction in (0x10000000, 0x90000000):
                displacement = _signed((word >> 5 & 0x7ffff) << 2 | (word >> 29 & 3), 21)
                target = (pc & ~0xfff)+(displacement << 12) if instruction == 0x90000000 else pc+displacement
                yield file, pc, target, 'adrp' if instruction == 0x90000000 else 'adr'
            elif word & 0x3b000000 == 0x18000000:
                yield file, pc, pc+(_signed(word >> 5 & 0x7ffff, 19) << 2), 'literal'
            elif word & 0x7c000000 == 0x14000000:
                yield file, pc, pc+(_signed(word & 0x3ffffff, 26) << 2), 'branch'
            elif word & 0x7e000000 == 0x36000000:
                yield file, pc, pc+(_signed(word >> 5 & 0x3fff, 14) << 2), 'test-branch'
            elif word & 0x7e000000 == 0x34000000 or word & 0xff000010 == 0x54000000:
                yield file, pc, pc+(_signed(word >> 5 & 0x7ffff, 19) << 2), 'conditional'


def _function_starts(data, image=0):
    base = next(s['vm'] for s in layout(data, image)[0] if s['file'] == image and s['length'])
    for at, kind, _ in commands(data, image):
        if kind == 0x26:
            cursor, size = struct.unpack_from('<2I', data, at+8)
            end, address = cursor+size, base
            while cursor < end:
                delta, cursor = uleb(data, cursor)
                if not delta:
                    break
                address += delta
                yield address


def _stub_symbols(data, image=0, *, ordinals=False):
    symbols = strings = indirect = 0
    stubs = []
    for at, kind, _ in commands(data, image):
        if kind == 2:
            symbols, _, strings, _ = struct.unpack_from('<4I', data, at+8)
        elif kind == 0xb:
            indirect, = struct.unpack_from('<I', data, at+56)
        elif kind == 0x19:
            for index in range(struct.unpack_from('<I', data, at+64)[0]):
                section = at+72+80*index
                flags, first, width = struct.unpack_from('<3I', data, section+64)
                if flags & 255 == 8:
                    address, size = struct.unpack_from('<2Q', data, section+32)
                    stubs.append((address, size, first, width))
    result = {}
    for address, size, first, width in stubs:
        for index in range(size//width):
            symbol, = struct.unpack_from('<I', data, indirect+4*(first+index))
            if symbol & 0xc0000000:
                continue
            name, = struct.unpack_from('<I', data, symbols+16*symbol)
            start = strings + name
            name = data[start:data.find(b'\0', start)].decode()
            ordinal = struct.unpack_from('<H', data, symbols+16*symbol+6)[0] >> 8
            result[address+index*width] = (name, ordinal) if ordinals else name
    return result


def _call_roots(data, references):
    """Follow constant addresses and argument forwarding to typed Swift calls.

    Capstone supplies register writes and branch operands. Definitions are followed backwards along
    every incoming CFG edge, retaining each proven constant argument. Calls clobber the ARM64 caller-saved registers.
    No data word is selected because it resembles an address.
    """
    try:
        from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
        from capstone.arm64_const import ARM64_OP_IMM, ARM64_OP_REG
    except ImportError as error:
        raise ImportError('Swift relocation recovery requires Capstone; install the project dyld-port dependencies') from error
    decoder = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    decoder.detail = True
    sections = layout(data)[1]
    text = next((s for s in sections if s['name'] == '__text'), None)
    if text is None:
        return [], []
    starts = sorted(set([text['vm'], *_function_starts(data), text['vm']+text['size']]))
    stubs = _stub_symbols(data)
    calls = [ref for ref in references if ref[3] == 'branch']

    def file_of(pc):
        return text['file']+pc-text['vm']

    def function(pc):
        index = bisect_right(starts, pc)-1
        return starts[index], starts[index+1]

    def register(ins, reg):
        name = ins.reg_name(reg)
        if name in ('fp', 'lr'):
            return 29 if name == 'fp' else 30
        if name in ('sp', 'wsp'):
            return 31
        if name and name[0] in 'wx' and name[1:].isdigit():
            return int(name[1:])
        return None

    functions = {}
    expanded = set()
    indirect_edges = set()

    def arguments(begin, end, pc, argument):
        if begin not in functions:
            instructions = {ins.address: ins for ins in decoder.disasm(data[file_of(begin):file_of(end)], begin)}
            previous = defaultdict(list)
            for address, ins in instructions.items():
                name = ins.mnemonic
                successors = [address+4]
                if name in ('ret', 'br'):
                    successors = []
                elif name == 'b':
                    successors = [ins.operands[-1].imm]
                elif name.startswith('b.') or name in ('cbz', 'cbnz', 'tbz', 'tbnz'):
                    successors.append(ins.operands[-1].imm)
                for successor in successors:
                    if begin <= successor < end:
                        previous[successor].append(address)
            functions[begin] = instructions, previous
        instructions, previous = functions[begin]
        from capstone.arm64_const import ARM64_OP_MEM
        memo = {}

        def value(at, wanted, visited, through_indirect=False):
            key = at, wanted, through_indirect
            if key in memo:
                return memo[key]
            if key in visited:
                return set()
            visited = visited | {key}
            if at == begin:
                # Table edges prove constant address definitions. They do not
                # prove a wrapper's argument contract for out-of-domain tags.
                return {('argument', wanted)} if isinstance(wanted, int) and not through_indirect else set()
            results = set()
            for predecessor in previous[at]:
                crossed = through_indirect or (predecessor, at) in indirect_edges
                def past(source, seen):
                    return value(predecessor, source, seen, crossed)
                def frame_sources(base):
                    if base in (29, 31):
                        return {(base, 0)}
                    return {slot for tag, slot in past(base, visited) if tag == 'frame'}
                ins = instructions[predecessor]
                name, operands = ins.mnemonic, ins.operands
                _, written = ins.regs_access()
                writes = {register(ins, reg) for reg in written}
                if isinstance(wanted, tuple):
                    # A private FP/SP spill is a compiler-owned local, not an
                    # arbitrary pointer load. Match the exact addressed slot.
                    base, offset = wanted
                    matched = False
                    if name in ('str', 'stur', 'stp') and operands[-1].type == ARM64_OP_MEM:
                        memory = operands[-1].mem
                        for frame, displacement in frame_sources(register(ins, memory.base)):
                            if frame != base:
                                continue
                            for index, op in enumerate(operands[:-1]):
                                if displacement+memory.disp+8*index == offset and op.type == ARM64_OP_REG:
                                    source = register(ins, op.reg)
                                    if source is not None:
                                        results |= past(source, visited)
                                    matched = True
                    if not matched:
                        if base == 31 and 31 in writes:
                            if name in ('add', 'sub') and operands[2].type == ARM64_OP_IMM:
                                amount = operands[2].imm << operands[2].shift.value
                                results |= past((base, offset+(amount if name == 'add' else -amount)), visited)
                        else:
                            results |= past(wanted, visited)
                    continue
                if name in ('bl', 'blr') and wanted < 19:
                    continue
                if wanted not in writes:
                    results |= past(wanted, visited)
                    continue
                if name == 'ldp' and operands[-1].type == ARM64_OP_MEM:
                    memory = operands[-1].mem
                    base = register(ins, memory.base)
                    for frame, displacement in frame_sources(base):
                        for index, operand in enumerate(operands[:-1]):
                            if register(ins, operand.reg) == wanted:
                                results |= past((frame, displacement+memory.disp+8*index), visited)
                    continue
                destination = register(ins, operands[0].reg) if operands and operands[0].type == ARM64_OP_REG else None
                if destination == wanted:
                    if name in ('adr', 'adrp'):
                        results.add(('address', operands[1].imm))
                    elif name == 'mov' and len(operands) == 2 and operands[1].type == ARM64_OP_REG:
                        source = register(ins, operands[1].reg)
                        if source is not None:
                            results |= ({('frame', (source, 0))} if source in (29, 31)
                                        else past(source, visited))
                    elif name == 'csel':
                        for operand in operands[1:3]:
                            source = register(ins, operand.reg)
                            if source is not None:
                                results |= past(source, visited)
                    elif name in ('add', 'sub') and len(operands) == 3 and operands[2].type == ARM64_OP_IMM:
                        source = register(ins, operands[1].reg)
                        if source is not None:
                            immediate = operands[2].imm << operands[2].shift.value
                            values = {('frame', (source, 0))} if source in (29, 31) else past(source, visited)
                            for tag, val in values:
                                if tag == 'address':
                                    results.add((tag, val+(immediate if name == 'add' else -immediate)))
                                elif tag == 'frame':
                                    results.add((tag, (val[0], val[1]+(immediate if name == 'add' else -immediate))))
                    elif name in ('ldr', 'ldur') and operands[-1].type == ARM64_OP_MEM:
                        memory = operands[-1].mem
                        base = register(ins, memory.base)
                        for frame, displacement in frame_sources(base):
                            results |= past((frame, displacement+memory.disp), visited)
            memo[key] = results
            return results

        # LLVM's byte-indexed switch: the index is itself loaded by LDRB,
        # so all 256 possible table entries are an exact machine-level bound.
        # This supplies CFG edges without guessing a source-language case count.
        for branch_pc, branch in (() if begin in expanded else instructions.items()):
            if branch.mnemonic != 'br':
                continue
            chain = [instructions.get(branch_pc-4*i) for i in (4, 3, 2, 1)]
            if any(ins is None for ins in chain):
                continue
            index_load, address, table_load, addition = chain
            if ([ins.mnemonic for ins in chain] != ['ldrb', 'adr', 'ldrb', 'add'] or
                    table_load.operands[1].type != ARM64_OP_MEM or
                    len(addition.operands) != 3 or addition.operands[2].shift.value != 2):
                continue
            index_reg = register(index_load, index_load.operands[0].reg)
            table_memory = table_load.operands[1].mem
            if (index_reg != register(table_load, table_memory.index) or
                    register(address, address.operands[0].reg) != register(addition, addition.operands[1].reg) or
                    register(table_load, table_load.operands[0].reg) != register(addition, addition.operands[2].reg) or
                    register(addition, addition.operands[0].reg) != register(branch, branch.operands[0].reg)):
                continue
            table_reg = register(table_load, table_memory.base)
            for tag, table in value(table_load.address, table_reg, set()):
                if tag != 'address':
                    continue
                table += table_memory.disp
                section = next((s for s in sections if s['vm'] <= table and table+256 <= s['vm']+s['size']), None)
                if section is None:
                    continue
                file = section['file']+table-section['vm']
                for byte in set(data[file:file+256]):
                    target = address.operands[1].imm+4*byte
                    if target in instructions and branch_pc not in previous[target]:
                        previous[target].append(branch_pc)
                        indirect_edges.add((branch_pc, target))
        expanded.add(begin)
        memo.clear()
        return value(pc, argument, set())

    # These two exact ARM64 implementations are emitted by the Swift 5.2
    # MetadataRequest.cpp helper. Only the BL immediate varies by image.
    prefix = bytes.fromhex('f44fbea9fd7b01a9f30300aa000040f98000f8b7fd7b41a9f44fc2a8c0035fd6')
    helper_shapes = {
        '_swift_getTypeByMangledNameInContext': (prefix+bytes.fromhex('e18380cb60c2208b020080d2030080d2'), bytes.fromhex('600200f9f7ffff17')),
        '_swift_getTypeByMangledNameInContextInMetadataState': (prefix+bytes.fromhex('e28380cb61c2208be01f8052030080d2040080d2'), bytes.fromhex('600200f9f6ffff17')),
    }
    typed = {address: {('keypath', 0)} for address, name in stubs.items() if name == '_swift_getKeyPath'}
    for file, pc, target, _ in calls:
        shape = helper_shapes.get(stubs.get(target))
        if shape is None or not text['vm'] <= pc < text['vm']+text['size']:
            continue
        begin, end = function(pc)
        body = data[file_of(begin):file_of(end)]
        prefix, suffix = shape
        if body[:len(prefix)] == prefix and body[len(prefix)+4:] == suffix and pc == begin+len(prefix):
            typed[begin] = {('metadata_cache', 0)}
    roots, pending = {}, []
    changed = True
    while changed:
        changed = False
        pending = []
        for file, pc, target, _ in calls:
            if target not in typed or not text['vm'] <= pc < text['vm']+text['size']:
                continue
            begin, end = function(pc)
            for kind, argument in tuple(typed[target]):
                values = arguments(begin, end, pc, argument)
                for tag, val in values:
                    if tag == 'address':
                        roots[kind, val] = dict(kind=kind, address=val, call=pc, callee=target, argument=argument)
                    elif tag == 'argument' and val < 8:
                        forwarding = kind, val
                        if forwarding not in typed.get(begin, set()):
                            typed.setdefault(begin, set()).add(forwarding)
                            changed = True
                if not values:
                    pending.append(dict(call=pc, callee=target, kind=kind, reason='typed call argument unresolved'))
    return list(roots.values()), pending


@dataclass
class Recovery:
    data: bytes
    split_v2: bytes
    records: tuple[dict, ...]
    unresolved: tuple[dict, ...]
    corrections: tuple[dict, ...]
    call_roots: tuple[dict, ...] = ()
    call_boundaries: tuple[dict, ...] = ()
    relocation_sections: tuple[dict, ...] = ()
    dead_references: tuple[dict, ...] = ()
    inline_words: tuple[dict, ...] = ()


def _dead_address_results(audit, references, call_cache):
    """Keep dead foreign ADRP instructions byte-exact, without relocating them."""
    from functools import lru_cache
    from project.dyld.dead_code import RegisterUse
    data, donor = audit.data, audit.donor
    stubs = _stub_symbols(data, ordinals=True)
    dependencies = donor.exported_image(audit.relative).dependencies
    lookup = lru_cache(None)(call_cache.exported_image)
    calls = {}

    def call_target(address):
        if address not in stubs:
            return address
        name, ordinal = stubs[address]
        if not 1 <= ordinal <= len(dependencies):
            return None
        resolved = resolve_export(lookup, dependencies[ordinal-1], name)
        if resolved is not None and resolved.resolver is None:
            calls[address] = dict(symbol=name, image=resolved.image, address=resolved.address)
            return resolved.address
        return None

    def read(address, length):
        for segment in audit.segments:
            if segment['vm'] <= address < segment['vm']+segment['length']:
                file = segment['file']+address-segment['vm']
                return data[file:file+length]
        for vm, size, file in call_cache.maps:
            if vm <= address < vm+size:
                offset = file+address-vm
                return call_cache.data[offset:offset+length]
        return b''

    objc_entries = {entry.address for name in ('_objc_msgSend', '_objc_retain', '_objc_release',
                    '_objc_retainAutoreleasedReturnValue', '_objc_autoreleaseReturnValue')
                    if (entry := resolve_export(lookup, '/usr/lib/libobjc.A.dylib', name)) is not None}
    # These public objc4 entry points use the C/Objective-C ABI. X19-X29
    # are preserved, not hidden Swift inputs (or objc_retain_xN arguments).
    def preserves(address, reg):
        return address in objc_entries and 19 <= reg <= 29

    use = RegisterUse(read, call_cache.pointer, call_target, preserves)
    proven = []
    for file, pc, target, kind in references:
        if kind != 'adrp' or any(s['vm'] <= target < s['vm']+s['size'] or
                                 target <= s['vm'] < target+4096 for s in audit.segments):
            continue
        if use.dead_result(pc):
            proven.append(dict(file=file, source=pc, target=target, kind=kind,
                               reason='result and its register aliases are overwritten before use',
                               calls=list(calls.values())))
    return proven


def encode_split(records):
    """Encode section/offset/kind tuples in ld64's split-seg v2 ordering."""
    groups = defaultdict(lambda: defaultdict(lambda: defaultdict(set)))
    for source, source_offset, target, target_offset, kind in records:
        groups[source, target][target_offset][kind].add(source_offset)
    result = bytearray(b'\x7f'+encode_uleb(len(groups)))
    for (source, target), destinations in sorted(groups.items()):
        result += encode_uleb(source)+encode_uleb(target)+encode_uleb(len(destinations))
        previous_target = 0
        for destination, kinds in sorted(destinations.items()):
            result += encode_uleb(destination-previous_target)+encode_uleb(len(kinds))
            previous_target = destination
            for kind, sources in sorted(kinds.items()):
                result += encode_uleb(kind)+encode_uleb(len(sources))
                previous_source = 0
                for source_offset in sorted(sources):
                    result += encode_uleb(source_offset-previous_source)
                    previous_source = source_offset
    return bytes(result)


def _literal_islands(data, references):
    """Keep reconstructed LDR Xn literals valid when RX and RW move apart.

    B -> ADRP Xn / LDR Xn,[Xn,#off] / B back changes only the original
    destination register. LR, SP and NZCV are preserved.
    """
    segments, sections = layout(data)
    result = bytearray(data)
    cursors, converted, records, corrections = {}, set(), [], []
    for file, pc, target, kind in references:
        if kind != 'literal':
            continue
        segment = next(s for s in segments if s['vm'] <= pc < s['vm']+s['size'])
        if segment['vm'] <= target < segment['vm']+segment['size']:
            continue
        word, = struct.unpack_from('<I', result, file)
        register = word & 31
        if word & 0xff000000 != 0x58000000 or register == 31 or target % 8:
            raise ValueError(f'unsupported cross-segment literal at {pc:#x}')
        cursor = cursors.get(segment['name'])
        if cursor is None:
            cursor = (max(s['vm']+s['size'] for s in sections
                          if s['segment'] == segment['name'] and s['size'])+3) & ~3
        island_file = segment['file']+cursor-segment['vm']
        if island_file+12 > segment['file']+segment['length'] or any(result[island_file:island_file+12]):
            raise ValueError(f'{segment["name"]}: literal island requires 12 unused RX padding bytes')
        delta = (target >> 12)-(cursor >> 12)
        adrp = 0x90000000 | register | (delta & 3) << 29 | ((delta >> 2) & 0x7ffff) << 5
        load = 0xf9400000 | ((target & 0xfff) // 8) << 10 | register << 5 | register
        back = 0x14000000 | (((pc+4-cursor-8) >> 2) & 0x3ffffff)
        branch = 0x14000000 | (((cursor-pc) >> 2) & 0x3ffffff)
        struct.pack_into('<3I', result, island_file, adrp, load, back)
        struct.pack_into('<I', result, file, branch)
        corrections.extend((dict(file=file, source=pc, before=struct.pack('<I',word).hex(),
                                 after=struct.pack('<I',branch).hex(), reason='cross-segment literal branch'),
                            dict(file=island_file, source=cursor, before=bytes(12).hex(),
                                 after=result[island_file:island_file+12].hex(), reason='literal load island in unused RX padding')))
        for offset, encoding, opcode in ((0, 5, adrp), (4, 6, load)):
            records.append(dict(file=island_file+offset, source=cursor+offset, target=target,
                                kind='literal-island', split_kind=encoding, width=4, base=cursor+offset,
                                mask=0, value=opcode, expected=opcode, provenance='literal-load-island'))
        cursors[segment['name']] = cursor+12
        converted.add(file)
    return bytes(result), [r for r in references if r[0] not in converted], records, corrections


def _unclassified_compact_fields(audit, data, records, corrections):
    """Recognize prior compact_libraries edits without inferring relocations.

    Only a changed word that exactly matches the old cross-segment adjustment
    is evidence of that edit. Other same-length user changes are not classified.
    """
    covered = set()
    for record in records:
        covered.update(range(record['file'], record['file']+record['width']))
    for correction in corrections:
        covered.update(range(correction['file'], correction['file']+len(bytes.fromhex(correction['after']))))
    for at, kind, _ in commands(data):
        if kind not in (0x22, 0x80000022):
            continue
        fields = struct.unpack_from('<8I', data, at+8)
        for index in range(4):
            start, size = fields[2*index:2*index+2]
            stream = data[start:start+size]
            entries = (rebase_locations(stream) if index == 0 else
                       ((entry.segment, entry.offset) for entry in bindings(stream, lazy=index == 3)))
            for segment, offset in entries:
                file = audit.segments[segment]['file']+offset
                covered.update(range(file, file+8))
    unresolved = []
    for old in audit.old_sections:
        name = old['name']
        if name == '__swift5_typeref' or not (name in ('__const', '__data') or name.startswith('__swift5_')):
            continue
        new = (next((after for before, after in audit.section_pairs if before is old), None)
               if audit.section_pairs is not None else audit.by_section.get((old['segment'], name)))
        if new is None:
            continue
        segment = audit.by_segment[new['segment']]
        size = min(old['size'], new['size'], segment['length']-(new['file']-segment['file']))
        for offset in range(0, size-3, 4):
            file, source = new['file']+offset, new['vm']+offset
            if any(byte in covered for byte in range(file, file+4)):
                continue
            donor_site = old['vm']+offset
            donor_value, = audit.donor.unpack('i', donor_site)
            value, = struct.unpack_from('<i', data, file)
            if donor_value == value:
                continue
            donor_target = donor_site+donor_value
            target_segment = audit.old_segment(donor_target)
            if target_segment is None or target_segment['name'] == old['segment']:
                continue
            projected = audit.project(donor_target)
            if projected is None or value != projected[0]-source:
                continue
            target, _, destination_segment, destination_section = projected
            unresolved.append(dict(reason='unclassified compact relative32 edit',
                                   file=file, source=source, target=target, width=4,
                                   donor_site=donor_site, donor_target=donor_target,
                                   donor_value=donor_value, value=value, expected=target-source,
                                   source_section=old['segment']+','+name,
                                   target_section=destination_segment+','+destination_section))
    return unresolved


def recover_split(raw, donor_cache, install_name=None, *, target_cache=None):
    """Recover independently placeable references from a known donor image.

    The returned data includes only proven repairs of prior extraction errors.
    Give that data and split_v2 to Image, and report unresolved records before
    placing it. The original cache supplies ABI structure and source values;
    arbitrary data integers are never promoted to pointers.
    """
    data = Path(raw).read_bytes() if isinstance(raw, (str, Path)) else bytes(raw)
    donor = donor_cache if isinstance(donor_cache, DonorCache) else DonorCache(donor_cache)
    install_name = install_name or macho(data, split_info=True)[2]
    audit = _SwiftDescriptors(donor, data, install_name)
    corrections = []
    references = list(_code_references(data))
    from project.dyld.code_data import unlinked_branch_words
    inline_words = unlinked_branch_words(audit, references)
    inline_files = {entry['file'] for entry in inline_words}
    references = [ref for ref in references if ref[0] not in inline_files]
    external = [ref for ref in references if ref[3] == 'adrp' and not any(
        s['vm'] <= ref[2] < s['vm']+s['size'] or ref[2] <= s['vm'] < ref[2]+4096 for s in audit.segments)]
    dead_references = []
    if external:
        call_cache = (DonorCache(target_cache) if isinstance(target_cache, (str, Path)) else target_cache) or donor
        dead_references = _dead_address_results(audit, external, call_cache)
    dead_files = {entry['file'] for entry in dead_references}
    references = [ref for ref in references if ref[0] not in dead_files]
    roots, call_boundaries = _call_roots(data, references)
    audit.property_descriptors()
    for root in roots:
        address = audit.old_address(root['address'])
        if address is None:
            audit.errors.append(dict(reason='typed call argument outside image', **root))
        elif root['kind'] == 'metadata_cache':
            # MetadataRequest.cpp:2195 stores {rel32, -mangledStringSize}.
            length, = donor.unpack('i', address+4)
            if length < 0:
                audit.field(address, 'metadata_cache.mangled_name')
        else:
            audit.keypath(address)
    audit.run()
    unresolved = [*audit.errors, *call_boundaries,
                  *(dict(reason='typed descriptor target outside extracted image', **entry)
                    for entry in audit.unmapped)]
    corrected = bytearray(data)
    for mismatch in audit.mismatches:
        # The old typeref byte scanner missed packed generic-environment
        # fields. Repair only an original donor value whose typed target moved.
        if mismatch['value'] != mismatch['donor_value']:
            unresolved.append(mismatch)
            continue
        file = mismatch['file']
        before = corrected[file:file+4]
        struct.pack_into('<i', corrected, file, mismatch['expected'])
        corrections.append(dict(file=file, source=mismatch['site'], donor_site=mismatch['donor_site'],
                                before=before.hex(), after=corrected[file:file+4].hex(),
                                reason='restore missing typed relocation: '+mismatch['kind']))
        mismatch['value'] = mismatch['expected']
    data, references, literal_records, literal_corrections = _literal_islands(bytes(corrected), references)
    corrections.extend(literal_corrections)
    records = {}

    def owner(address, page=False):
        for segment in audit.segments:
            if segment['vm'] <= address < segment['vm']+segment['size']:
                return segment
        if page:
            return next((segment for segment in audit.segments
                         if address <= segment['vm'] < address+4096), None)
        return None

    def section(address):
        return next((s for s in audit.sections if s['vm'] <= address < s['vm']+s['size']), None)

    def add(record):
        source, target = owner(record['source']), owner(record['target'], record['kind'] == 'adrp')
        if source is None or target is None:
            unresolved.append(dict(reason='reference outside extracted image', **record))
            return
        base = owner(record['base']) if record['base'] is not None else None
        if base is not None and base['name'] == target['name']:
            return  # A per-segment move leaves this encoded value unchanged.
        record['source_segment'], record['target_segment'] = source['name'], target['name']
        src, dst = section(record['source']), section(record['target'])
        record['source_section'] = source['name']+','+(src['name'] if src else '<segment padding>')
        record['target_section'] = target['name']+','+(dst['name'] if dst else '<segment padding>')
        previous = records.get(record['file'])
        if previous is not None:
            if (previous['target'], previous['width'], previous['base']) != (record['target'], record['width'], record['base']):
                unresolved.append(dict(reason='conflicting relocation meanings', first=previous, second=record))
            return
        records[record['file']] = record

    for entry in audit.records.values():
        add(dict(file=entry['file'], source=entry['site'], target=entry['target'],
                 kind=entry['kind'], split_kind=3, width=4, base=entry['site'], mask=entry['mask'],
                 donor_site=entry['donor_site'], donor_target=entry['donor_target'],
                 donor_value=entry['donor_value'], value=entry['value'], expected=entry['expected']))
    typeref_view = bytearray(data)
    for begin, end in audit.typeref_exclusions:
        _, file, _, _ = audit.project(begin)
        typeref_view[file:file+end-begin] = bytes(end-begin)
    for reference in recover_relocations(typeref_view):
        donor_site = audit.old_address(reference.source)
        donor_value, = donor.unpack(('i' if reference.signed else 'I') if reference.width == 4 else
                                    ('q' if reference.signed else 'Q'), donor_site)
        old_base = audit.old_address(reference.base) if reference.base is not None else 0
        donor_target = old_base+donor_value
        if reference.kind == 'unwind-personality32':
            kind = 12
        elif reference.base is None and reference.width == 8:
            kind = 2
        elif reference.base == reference.source and reference.width in (4, 8):
            kind = 3 if reference.width == 4 else 4
        else:
            unresolved.append(dict(reason='encoding has no supported split relocation', file=reference.file, kind=reference.kind))
            continue
        add(dict(file=reference.file, source=reference.source, target=reference.target,
                 kind=reference.kind, split_kind=kind, width=reference.width,
                 base=reference.base, mask=0, encoding=reference.encoding,
                 donor_site=donor_site, donor_target=donor_target, donor_value=donor_value,
                 value=reference.value, expected=reference.value))
    for file, pc, target, kind in references:
        source_segment, target_segment = owner(pc), owner(target, kind == 'adrp')
        if target_segment is None:
            # Existing selector normalization has separately proved dead ADRP
            # values. They are reported rather than silently made relocations.
            unresolved.append(dict(reason='instruction target outside image', file=file, source=pc, target=target, kind=kind))
            continue
        if source_segment['name'] == target_segment['name']:
            continue
        split_kind = {'adrp': 5, 'adr': 5, 'branch': 7}.get(kind)
        if split_kind is None:
            unresolved.append(dict(reason='cross-segment instruction encoding unsupported', file=file, source=pc, target=target, kind=kind))
            continue
        donor_site = audit.old_address(pc)
        old_word, = donor.unpack('I', donor_site)
        if kind in ('adrp', 'adr'):
            delta = _signed((old_word >> 5 & 0x7ffff) << 2 | (old_word >> 29 & 3), 21)
            donor_target = (donor_site & ~4095)+(delta << 12) if kind == 'adrp' else donor_site+delta
        else:
            donor_target = donor_site+(_signed(old_word & 0x3ffffff, 26) << 2)
        value, = struct.unpack_from('<I', data, file)
        add(dict(file=file, source=pc, target=target, kind=kind, split_kind=split_kind,
                 width=4, base=pc, mask=0, donor_site=donor_site, donor_target=donor_target,
                 donor_value=old_word, value=value, expected=value, provenance='reconstructed-arm64-instruction'))
    for record in literal_records:
        add(record)

    relocation_sections = tuple(dict(segment=s['name'], name='<segment>', vm=s['vm'],
                                     file=s['file'], size=s['length'])
                                for s in audit.segments if s['name'] != '__LINKEDIT' and s['length']
                                and not any(section['segment'] == s['name'] for section in audit.sections))
    split_sections = [*audit.sections, *relocation_sections]

    def section_offset(address, segment_name, page=False):
        candidates = [(index+1, s) for index, s in enumerate(split_sections) if s['segment'] == segment_name]
        preceding = [(index, s) for index, s in candidates if s['vm'] <= address]
        if preceding:
            index, target = max(preceding, key=lambda pair: pair[1]['vm'])
            return index, address-target['vm']
        if page:
            index, target = next((pair for pair in candidates if address <= pair[1]['vm'] < address+4096), (None, None))
            if target is not None:
                return index, 0
        return None

    split = []
    for record in records.values():
        source = section_offset(record['source'], record['source_segment'])
        target = section_offset(record['target'], record['target_segment'], record['kind'] == 'adrp')
        if source is None or target is None:
            unresolved.append(dict(reason='segment padding is not expressible by an existing section', **record))
        else:
            split.append((*source, *target, record['split_kind']))
    from project.dyld.compact_scalar import restore_compact_scalars
    candidates = _unclassified_compact_fields(audit, data, records.values(), corrections)
    data, scalar_corrections, candidates = restore_compact_scalars(audit, data, candidates)
    corrections.extend(scalar_corrections)
    unresolved.extend(candidates)
    from project.dyld.objc import restore_protocol_registration
    data, protocols = restore_protocol_registration(data)
    for entry in protocols['edits']:
        corrections.append(dict(file=entry['file'], source=entry['vm'],
                                before=struct.pack('<I', entry['previous']).hex(),
                                after=struct.pack('<I', entry['value']).hex(),
                                reason='clear donor-only protocol canonical marker', provenance='cache-migration'))
    return Recovery(data, encode_split(split), tuple(records.values()), tuple(unresolved), tuple(corrections),
                    tuple(roots), tuple(call_boundaries), relocation_sections, tuple(dead_references), tuple(inline_words))


