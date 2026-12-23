"""Resolve patch locations and ARM64 operands in the supplied Mach-O image."""
import struct

from project.analysis.native_abi import adrp_target, branch_target, match_instructions
from project.dyld.image import commands
from project.dyld.recover import _function_starts, _stub_symbols, layout


class Image:
    def __init__(self, data, header=0, mappings=None):
        self.data, self.header = data, header
        self.segments, self.sections = layout(data, header)
        self.mappings = mappings or [(s['vm'], s['length'], s['file']) for s in self.segments if s['length']]

    def offset(self, address):
        return next(row[2] + address - row[0] for row in self.mappings
                    if row[0] <= address < row[0] + row[1])

    def address(self, offset):
        return next(row[0] + offset - row[2] for row in self.mappings
                    if row[2] <= offset < row[2] + row[1])

    def read(self, address, size):
        at = self.offset(address)
        return self.data[at:at + size]

    def word(self, address):
        return struct.unpack('<I', self.read(address, 4))[0]

    def section(self, name):
        segment, section = name.split('/')
        return next(s for s in self.sections if (s['segment'], s['name']) == (segment, section))

    def symbol(self, name):
        from project.build.graphics_patch import _symbol_tables

        encoded = name.encode() + b'\0'
        matches = set()
        tables = (_symbol_tables(self.data, self.header) if self.data[:4] == b'dyld' else
                  (struct.unpack_from('<4I', self.data, at + 8)[:3]
                   for at, kind, _ in commands(self.data, self.header) if kind == 2))
        for nlists, count, strings in tables:
            for index in range(count):
                at, kind, _, _, address = struct.unpack_from('<IBBHQ', self.data, nlists + 16 * index)
                if kind & 0xee == 0x0e and self.data[strings + at:strings + at + len(encoded)] == encoded:
                    matches.add(address)
        address, = matches
        return address

    def anchors(self, rules):
        labels = {}

        def resolve(name):
            if name in labels:
                return labels[name]
            rule = rules[name]
            if 'fingerprint' in rule or 'bytes' in rule:
                section = self.section(rule.get('section', '__TEXT/__text'))
                start, end = section['vm'], section['vm'] + section['size']
                if 'symbol' in rule:
                    start = self.symbol(rule['symbol'])
                    end = next((pc for pc in _function_starts(self.data, self.header) if pc > start), end)
                raw = self.read(start, end - start)
                if 'fingerprint' in rule:
                    matches = match_instructions([(start, raw)], rule['fingerprint'])
                    for reference in rule.get('references', []):
                        expected = reference['string'].encode() + b'\0'
                        selected = []
                        for pc in matches:
                            page = pc + reference['adrp']
                            value = adrp_target(page, self.word(page)) + (self.word(pc + reference['add']) >> 10 & 0xfff)
                            if reference.get('pointer'):
                                value = struct.unpack('<Q', self.read(value, 8))[0]
                            if self.read(value, len(expected)) == expected:
                                selected.append(pc)
                        matches = selected
                    for call in rule.get('calls', []):
                        target = resolve(call['target']) + call.get('addend', 0)
                        matches = [pc for pc in matches
                                   if branch_target(pc + call['offset'], self.word(pc + call['offset'])) == target]
                else:
                    pattern = bytes.fromhex(rule['bytes'])
                    matches = []
                    at = raw.find(pattern)
                    while at >= 0:
                        matches.append(start + at)
                        at = raw.find(pattern, at + 1)
                if len(matches) != 1:
                    raise ValueError(f'{name}: expected one firmware match, found {len(matches)}')
                address = matches[0]
            elif 'symbol' in rule:
                address = self.symbol(rule['symbol'])
            elif 'stub' in rule:
                address, = (pc for pc, symbol in _stub_symbols(self.data, self.header).items()
                            if symbol == rule['stub'])
            elif 'section' in rule:
                section = self.section(rule['section'])
                address = section['vm'] + (section['size'] if rule.get('end') else 0)
            elif 'header_padding' in rule:
                address = self.address(self.header + 32 + struct.unpack_from('<I', self.data, self.header + 20)[0])
            elif 'branch_target' in rule:
                pc = resolve(rule['branch_target'])
                address = branch_target(pc, self.word(pc))
            elif 'adrp_target' in rule:
                pc = resolve(rule['adrp_target'])
                address = adrp_target(pc, self.word(pc))
            elif 'data_reference' in rule:
                pc = resolve(rule['data_reference'])
                instruction = self.word(pc + rule.get('consumer', 4))
                displacement = instruction >> 10 & 0xfff
                if instruction & 0x3b000000 == 0x39000000:
                    displacement <<= instruction >> 30
                address = adrp_target(pc, self.word(pc)) + displacement
            elif 'adr_target' in rule:
                pc = resolve(rule['adr_target'])
                word = self.word(pc)
                displacement = (word >> 5 & 0x7ffff) << 2 | (word >> 29 & 3)
                address = pc + ((displacement ^ 0x100000) - 0x100000)
            elif 'function' in rule:
                point = resolve(rule['function'])
                address = max(pc for pc in _function_starts(self.data, self.header) if pc <= point)
            else:
                address = resolve(rule['anchor'])
            address += rule.get('offset', 0)
            alignment = rule.get('alignment', rule.get('header_padding', 1))
            address = (address + alignment - 1) & -alignment
            labels[name] = address
            return address

        for name in rules:
            resolve(name)
        return labels


def relocate(blob, origin, references, labels):
    data = bytearray(blob)
    for ref in references:
        offset = ref['offset']
        pc = origin + offset
        target = labels[ref['target']] + ref.get('addend', 0)
        kind = ref['type']
        if kind == 'pointer':
            struct.pack_into('<Q', data, offset, target)
            continue
        word, = struct.unpack_from('<I', data, offset)
        displacement = target - pc
        if kind == 'branch':
            word = word & 0xfc000000 | (displacement // 4 & 0x3ffffff)
        elif kind == 'branch19':
            word = word & ~0xffffe0 | (displacement // 4 & 0x7ffff) << 5
        elif kind == 'branch14':
            word = word & ~0x7ffe0 | (displacement // 4 & 0x3fff) << 5
        elif kind in ('adr', 'adrp'):
            delta = displacement if kind == 'adr' else (target >> 12) - (pc >> 12)
            word = word & 0x9f00001f | (delta & 3) << 29 | (delta >> 2 & 0x7ffff) << 5
        elif kind == 'add':
            word = word & ~(0xfff << 10) | (target & 0xfff) << 10
        elif kind == 'load':
            word = word & ~(0xfff << 10) | ((target & 0xfff) >> (word >> 30)) << 10
        else:
            raise ValueError(f'Unknown ARM64 relocation: {kind}')
        struct.pack_into('<I', data, offset, word)
    return bytes(data)


def resolve_recipe(data, profile):
    image = Image(data)
    labels = image.anchors(profile['anchors'])
    edits = []
    for write in profile['writes']:
        address = labels[write['at']] + write.get('offset', 0)
        if 'before' in write and image.read(address, len(bytes.fromhex(write['before']))) != bytes.fromhex(write['before']):
            raise ValueError(f"{write['at']}: original bytes differ from the patch recipe")
        after = relocate(bytes.fromhex(write['bytes']), address, write.get('relocations', []), labels)
        edits.append((image.offset(address), after))
    return edits
