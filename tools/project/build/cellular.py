"""Restore the radio-1 arms of Apple's cellular factories in an arm64 dyld cache.

The EUR4 protocol, image handling and exception records come from Apple's
donor libBBUpdaterDynamic. All addresses below are unslid virtual addresses.
"""
from bisect import bisect_right
from collections import Counter, defaultdict
from functools import cached_property
import re
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

from project.build.commcenter import BBU, COMM, adrp, branch
from project.dyld.fixups import encode_uleb
from project.dyld.image import function_starts, stub_symbols

MCOMMAND = COMM.replace('Base.dylib', 'MCommandDrivers.dylib')
RADIO = '_TelephonyRadiosGetRadio'
# Slide v2 uses bits 40..55 for the delta. RTTI name pointers also
# carry libc++'s non-unique flag in bit 63.
ADDRESS_MASK = (1 << 40) - 1
MD = Cs(CS_ARCH_ARM64, CS_MODE_ARM)


def words(*values):
    return struct.pack(f'<{len(values)}I', *values)


def imm(arg):
    return int(arg.split('#')[-1].rstrip(']!'), 0)


def ptr(image, address):
    # dyld slide v2 leaves the unslid address below the delta bits.
    return struct.unpack('<Q', image.read(address, 8))[0] & ADDRESS_MASK


def ref(code, i):
    return imm(code[i][2]) + imm(code[i + 1][2])


def mov(dst, src):
    return 0xaa0003e0 | src << 16 | dst


def movw(dst, value):
    return 0x52800000 | value << 5 | dst


def lea(reg, site, target):
    return adrp(reg, site, target) + words(0x91000000 | (target & 4095) << 10 | reg * 33)


def frame(encoding):
    return encoding & 0x0fffffff


class Binary:
    def __init__(self, image):
        self.image = image
        self.base = image.segments[0]['vmaddr']
        self.read = image.read
        self.starts = list(function_starts(image.data))
        self.stubs = {s: a for a, s in stub_symbols(image.data).items()}
        self.eur4_selector = self.stubs.get(RADIO)
        self.symbols = {n: row['address'] for n, row in image.symbols().items() if row['address']}
        self.sections = {(s['segment'], s['name']): s for s in image.sections}
        sec = self.sections['__TEXT', '__unwind_info']
        self.unwind = Unwind(self.base, sec['address'], self.read(sec['address'], sec['size']))

    def function(self, prefix):
        address, = {a for s, a in self.symbols.items() if s.startswith(prefix)}
        return address

    def code(self, pc):
        end = self.starts[bisect_right(self.starts, pc)]
        return [(a, op, arg) for a, _, op, arg in MD.disasm_lite(self.read(pc, end - pc), pc)]

    @cached_property
    def typeinfo(self):
        co = self.sections['__DATA_CONST', '__const']
        start = co['address']
        raw = self.read(start, co['size'])
        pointers = [q & ADDRESS_MASK for q, in struct.iter_unpack('<Q', raw)]
        text = self.image.data[:self.image.segments[0]['filesize']]
        names = {m.start() + self.base: m[1].decode() for m in
                 re.finditer(rb'[0-9]+(BBU\w+)\0', text)}
        types = {start + 8 * (i - 1): names[p] for i, p in enumerate(pointers) if p in names}
        return types, pointers, start

    @cached_property
    def tables(self):
        types, pointers, start = self.typeinfo
        return {types[p]: start + (i + 1) * 8 for i, p in enumerate(pointers)
                if p in types and not pointers[i - 1]}

    def slot(self, name, index):
        return ptr(self.image, self.tables[name] + 8 * index)

    @cached_property
    def refs(self):
        addresses = {pc - delta: name for name, pc in self.tables.items() for delta in (0, 16)}
        result = defaultdict(dict)
        text = self.sections['__TEXT', '__text']
        code = self.read(text['address'], text['size'])
        for i, (w,) in enumerate(struct.iter_unpack('<I', code)):
            if w & 0x9f000000 != 0x90000000:
                continue
            pc = text['address'] + 4 * i
            page = ((w >> 5 & 0x7ffff) << 2 | (w >> 29 & 3))
            page = (pc & ~4095) + ((page ^ 0x100000) - 0x100000) * 4096
            for j in range(i + 1, i + 5):
                add, = struct.unpack_from('<I', code, j * 4)
                if add & 0xffc003e0 == 0x91000000 | (w & 31) << 5:
                    target = page + (add >> 10 & 4095)
                    if target in addresses:
                        result[addresses[target]][self.starts[bisect_right(self.starts, pc) - 1]] = pc
                    break
        return result

    def word(self, pc):
        return struct.unpack('<I', self.read(pc, 4))[0]


class Unwind:
    """Prepend functions to compressed page zero, moving pages into their existing slack."""
    def __init__(self, base, address, raw):
        self.base, self.address, self.raw = base, address, raw
        _, co, cn, po, pn, self.index, count = struct.unpack_from('<7I', raw)
        self.common = list(struct.unpack_from(f'<{cn}I', raw, co))
        self.rows = list(struct.iter_unpack('<III', raw[self.index:self.index + 12 * count]))
        self.pages = []
        self.encodings = {}
        self.added = []
        for start, page, _ in self.rows[:-1]:
            kind, off, n, local, ln = struct.unpack_from('<I4H', raw, page)
            assert kind == 3
            table = self.common + list(struct.unpack_from(f'<{ln}I', raw, page + local))
            entries = []
            for w, in struct.iter_unpack('<I', raw[page + off:page + off + n * 4]):
                address = start + (w & 0xffffff)
                entries.append((address, table[w >> 24]))
                self.encodings[self.base + address] = table[w >> 24]
            self.pages.append(entries)

    def encoding(self, pc):
        return self.encodings[max(x for x in self.encodings if x <= pc)]

    def add(self, pc, encoding, lsda=None):
        self.added.append((pc - self.base, encoding, lsda and lsda - self.base))

    def pack(self):
        added = sorted(self.added)
        new = bytearray(self.raw)
        first, last = self.rows[0][2], self.rows[-1][2]
        prefix = b''.join(words(f, lsda) for f, _, lsda in added if lsda is not None)
        new[first:last + len(prefix)] = prefix + self.raw[first:last]
        cursor = last + len(prefix)
        for i, (start, old, lsda) in enumerate(self.rows[:-1]):
            entries = self.pages[i]
            if not i:
                entries = [(f, e) for f, e, _ in added] + entries
                start = entries[0][0]
            table = list(dict.fromkeys(self.common + [e for _, e in entries]))
            local = table[len(self.common):]
            assert len(table) <= 256 and entries[-1][0] - start < 1 << 24
            body = words(*[(table.index(e) << 24) | (f - start) for f, e in entries])
            raw = struct.pack('<I4H', 3, 12, len(entries), 12 + len(body), len(local)) + body + words(*local)
            assert len(raw) <= 4096 and cursor + len(raw) <= len(self.raw)
            struct.pack_into('<III', new, self.index + i * 12, start, cursor, lsda + (len(prefix) if i else 0))
            new[cursor:cursor + len(raw)] = raw
            cursor += len(raw)
        struct.pack_into('<I', new, self.index + len(self.pages) * 12 + 8, last + len(prefix))
        new[cursor:] = bytes(len(new) - cursor)
        return bytes(new)


class Cave:
    def __init__(self, read, start, end, unwind):
        self.read, self.base, self.end, self.unwind = read, start, end, unwind
        self.data = bytearray()

    @classmethod
    def header(cls, binary):
        start = binary.base + ((binary.word(binary.base + 20) + 47) & ~15)
        end = min(s['address'] for s in binary.image.sections if s['segment'] == '__TEXT' and s['size'])
        return cls(binary.read, start, end, binary.unwind)

    @property
    def pc(self):
        return self.base + len(self.data)

    def emit(self, data):
        addr = self.pc
        self.data += data
        return addr

    def align(self, n=4):
        self.emit(bytes(-self.pc % n))

    def finish(self):
        assert self.pc <= self.end and not any(self.read(self.base, len(self.data)))
        yield self.base, bytes(self.data)
        unwind = self.unwind
        if unwind.added:
            yield unwind.address, unwind.pack()


def personality(cc, drivers, cave, radio):
    constructor, = (a for s, a in cc.symbols.items() if 'GsmRadioPersonalityC2E' in s)
    driver, = (a for s, a in drivers.symbols.items() if 'createSignalStrengthCommandDriverE' in s)
    signal = next(imm(arg) for _, op, arg in drivers.code(driver) if op == 'ldr' and arg.startswith('w'))
    code = cc.code(constructor)
    ret = next(i for i, (_, op, _) in enumerate(code) if op == 'ret')
    site, _, args = next(row for row in reversed(code[:ret]) if row[1] == 'mov' and row[2].startswith('x0, x'))
    obj = int(args.split('x')[-1])
    # The most frequent adjacent pair in the switch sets module and boot
    # strategy. The next common word store sets the carrier class.
    stores = [(a, imm(arg)) for a, op, arg in code[:ret]
              if op == 'str' and arg.startswith('w') and f'[x{obj}, #' in arg]
    pairs = Counter((x, y) for (a, x), (b, y) in zip(stores, stores[1:]) if b - a <= 8)
    (module, boot), _ = pairs.most_common(1)[0]
    following = Counter(y for (_, x), (_, y) in zip(stores, stores[1:]) if x == boot)
    carrier = following.most_common(1)[0][0]
    start = cave.pc
    cave.emit(branch(start, radio, True))
    cave.emit(words(0x7100041f, 0x540000e1,                     # cmp w0,1 / b.ne stock
                    0xb9400008 | module << 8 | obj << 5,        # previous module (phone/tablet)
                    0xb9000008 | carrier << 8 | obj << 5,
                    movw(8, 2), 0xb9000008 | module << 8 | obj << 5,
                    0xb9000000 | signal << 8 | obj << 5,
                    0xb9000000 | boot << 8 | obj << 5,
                    mov(0, obj)))
    cave.emit(branch(cave.pc, site + 4))
    cc.unwind.add(start, frame(cc.unwind.encoding(site)))
    return site, branch(site, start), (module, signal, boot, carrier)


def calls(code):
    return [(pc, imm(args)) for pc, op, args in code if op == 'bl']


def instance_size(binary, ctor):
    # C2 leaves this in x0. The loader also saves it across calls.
    code = binary.code(ctor)
    bases = {'x0'}
    for _, op, arg in code:
        if op == 'bl':
            break
        if op == 'mov' and arg.endswith(', x0'):
            bases.add(arg.split(',')[0])
    end = max(imm(arg) + (1 if op == 'strb' else (4 if arg[0] == 'w' else 8) * (2 if op == 'stp' else 1))
              for _, op, arg in code if op in ('strb', 'str', 'stp') and not arg.endswith('!')
              and any(f'[{reg}, #' in arg for reg in bases))
    return (end + 7) & ~7


def factory(bb, cave, function, radio_call, size, ctor, arguments, *, selector=False):
    code = bb.code(function)
    saved = {int(arg.split(', x')[1]): int(arg.split(',')[0][1:])
             for pc, op, arg in code if pc < radio_call and op == 'mov' and re.fullmatch(r'x\d+, x\d+', arg)}
    new = bb.stubs['__Znwm']
    i = next(i for i, (_, op, arg) in enumerate(code) if op == 'bl' and imm(arg) == new)
    obj = int(code[i + 1][2].split(',')[0][1:])
    result = next(pc for j, (pc, op, arg) in enumerate(code)
                  if op == 'mov' and arg == f'x0, x{obj}' and code[j + 1][1] == 'ldp')
    site = radio_call + 4
    start = cave.pc
    if selector:
        site = radio_call
        native = dict(calls(code))[site]
        cave.emit(branch(start, bb.eur4_selector, True))
        cave.emit(words(0x7100041f, 0x54000060))
        cave.emit(branch(cave.pc, native, True))
    else:
        cave.emit(words(0x7100041f, 0x54000060, bb.word(site)))
    cave.emit(branch(cave.pc, site + 4))
    cave.emit(words(movw(0, size)))
    cave.emit(branch(cave.pc, new, True))
    cave.emit(words(mov(obj, 0), *(mov(i, saved[src]) if src is not None else movw(i, 0)
                                  for i, src in enumerate(arguments, 1))))
    call = cave.pc - start
    cave.emit(branch(cave.pc, ctor, True))
    cave.emit(branch(cave.pc, result))
    cleanup = cave.pc - start
    scratch = saved[arguments[0]]
    cave.emit(words(mov(scratch, 0), mov(0, obj)))
    cave.emit(branch(cave.pc, bb.stubs['__ZdlPv'], True))
    cave.emit(words(mov(0, scratch)))
    cave.emit(branch(cave.pc, bb.stubs['__Unwind_Resume'], True))
    cave.emit(words(0xd4200020))
    sites = bytes((0, call, 0, 0, call, 4, cleanup, 0, call + 4, cave.pc - start - call - 4, 0, 0))
    lsda = cave.emit(b'\xff\xff\x01' + encode_uleb(len(sites)) + sites)
    cave.unwind.add(start, bb.unwind.encoding(function), lsda)
    return site, branch(site, start)


def exception(binary, code):
    throw = next(i for i, (_, op, arg) in enumerate(code)
                 if op == 'bl' and imm(arg) == binary.stubs['___cxa_throw'])
    constructor = calls(code[:throw])[-1][1]
    refs = [ref(code, i) for i, (_, op, arg) in enumerate(code[:throw]) if op == 'adrp'
            and code[i + 1][1] == 'add']
    guard = next(ref(code, i) for i, (_, op, arg) in enumerate(code)
                 if op == 'adrp' and code[i + 1][1] == 'ldr')
    return constructor, (guard, *refs[-2:])


def loader(bb, donor, cave, etl):
    from project.build.commcenter import relocate_loader
    query, name = (bb.slot('BBUEURLoader', i) for i in (4, 9))
    original = donor.slot('BBUEUR4Loader', 4)
    # Stock slot 4 already builds the serial and chip objects. The next
    # CFData factory after the chip/certificate pair constructs EURKeyHash.
    code = bb.code(query)
    serial, chip = [a for _, a in calls(code) if a in bb.starts][:2]
    key = next(a for a in bb.starts if a > chip and
               bb.read(a, 24) == bb.read(serial, 16) + words(mov(19, 1), mov(20, 0)))
    old = donor.code(original)
    internal = [a for _, a in calls(old) if a in donor.starts and a not in donor.symbols.values()]
    ctor, data = exception(bb, code)
    old_ctor, old_data = exception(donor, old)
    targets = dict(zip(internal[:3], (serial, chip, key)))
    targets[old_ctor] = ctor
    external = {n: a for n, a in etl.items() if n.startswith('_ETLDLOADCommand')}
    origin = cave.pc
    blob, relocations, lsda = relocate_loader(donor.image, bb.image, origin, original, targets,
                                              dict(zip(old_data, data)), external)
    cave.emit(blob)
    cave.unwind.add(origin, donor.unwind.encoding(original), lsda)
    thunks = [int(r['target'], 16) for r in relocations if r['kind'] == 'call'
              and origin <= int(r['target'], 16) < lsda]
    if thunks:
        cave.unwind.add(min(thunks), 0x02000000)
    cave.align()
    gate = cave.pc
    cave.emit(words(0xa9bf7bfd, 0x910003fd, 0xa9be07e0, 0xf9000be2))
    cave.emit(branch(cave.pc, bb.eur4_selector, True))
    cave.emit(words(0x7100041f, 0xf9400be2, 0xa8c207e0, 0xa8c17bfd, 0x54000060, bb.word(query)))
    cave.emit(branch(cave.pc, query + 4))
    cave.emit(branch(cave.pc, origin))
    cave.unwind.add(gate, 0x04000000)
    yield query, branch(query, gate)
    gate = cave.pc
    cave.emit(words(0xa9bf7bfd, 0x910003fd))
    cave.emit(branch(cave.pc, bb.eur4_selector, True))
    cave.emit(words(0x7100041f, 0xa8c17bfd, 0x54000080))
    cave.emit(lea(0, cave.pc, ref(bb.code(name), 0)))
    cave.emit(words(0xd65f03c0, 0x10000040, 0xd65f03c0))
    cave.emit(b'BBUEUR4Loader\0')
    cave.align()
    cave.unwind.add(gate, 0x04000000)
    yield name, branch(name, gate)


def radio_functions(bb):
    comm, = bb.refs['BBUEUR2Communication']
    radio = calls(bb.code(comm))[0][1]
    sites = {}
    text = bb.sections['__TEXT', '__text']
    for i, (word,) in enumerate(struct.iter_unpack('<I', bb.read(text['address'], text['size']))):
        if word >> 26 != 0x25:
            continue
        pc = text['address'] + i * 4
        if pc + (((word & 0x3ffffff) ^ 0x2000000) - 0x2000000) * 4 == radio:
            sites.setdefault(bb.starts[bisect_right(bb.starts, pc) - 1], pc)
    return sites


def programmer_progress(cave, feedback, add):
    for stage, ms in ((1, 1000), (3, 1000), (4, 2000), (9, 15000), (6, 1000), (7, 60000), (8, 60000)):
        value, = struct.unpack('<Q', struct.pack('<d', ms))
        cave.emit(words(mov(0, feedback), movw(1, stage), 0xd2c00008 | (value >> 32 & 65535) << 5,
                        0xf2e00008 | (value >> 48) << 5, 0x9e670100))
        cave.emit(branch(cave.pc, add, True))


def factories(bb, cave, sites):
    for name in ('BBUEUR2Communication', 'BBUEUR4PersonalizationParameters'):
        fn, = bb.refs[name]
        anchor = bb.refs[name][fn]
        code = bb.code(fn)
        mask = next(pc for i, (pc, op, arg) in reversed(list(enumerate(code))) if pc < anchor
                    and op == 'mov' and code[i + 1][1] == 'tst'
                    and code[i + 1][2].endswith(', ' + arg.split(',')[0]))
        yield mask, words(bb.word(mask) | (2 << 5))

    for cls, relative, args in [('BBUEUR5Initializer', 'BBUEUR10Initializer', (0,)),
                                ('BBUEUR4Programmer', 'BBUEUR10Programmer', (0, 1, 2)),
                                ('BBUEURLoader', 'BBUEUR13Loader', (0,))]:
        ctor, = bb.refs[cls]
        fn, = sites.keys() & bb.refs[relative].keys()
        size = instance_size(bb, ctor)
        yield factory(bb, cave, fn, sites[fn], size, ctor, args)

    # Loader and programmer progress functions both tail-call the same
    # BBUFeedback::addProgressBarItem with stage 1 and 1000 ms.
    progress = {}
    for fn, pc in sites.items():
        code = bb.code(fn)
        if any(op == 'mov' and arg == 'x8, #0x400000000000' for _, op, arg in code):
            tail = next(a for a, op, arg in code if op == 'mov' and arg == 'w1, #1')
            add = next(imm(arg) for a, op, arg in code if a > tail and op == 'b')
            progress[code[(pc - fn) // 4 + 1][1]] = (fn, pc + 4, add)
    _, lower, add = progress['sub']
    yield lower, words(bb.word(lower) - (1 << 10), bb.word(lower + 4) + (1 << 10))
    fn, site, _ = progress['cmp']
    code = bb.code(fn)
    feedback = int(next(arg.split(',')[0][1:] for pc, op, arg in code
                        if pc < site and op == 'mov' and arg.endswith(', x0')))
    start = cave.pc
    cave.emit(words(0x7100041f, 0x54000060, bb.word(site)))
    cave.emit(branch(cave.pc, site + 4))
    programmer_progress(cave, feedback, add)
    pop = next(pc for pc, op, arg in code if op == 'ldp' and arg.startswith('x29, x30'))
    cave.emit(bb.read(pop, 8) + words(0xd65f03c0))
    bb.unwind.add(start, frame(bb.unwind.encoding(fn)))
    yield site, branch(site, start)


def donor_cache(role):
    from project.build import context, releases
    from project.build.ipsw import source_component
    from project.gpu.target_root import CACHE, _extract

    donor = context.RELEASE['donors'][role]
    archive = releases.firmware_directory() / donor['phone_archive']
    board = releases.ipsw_manifest(archive)['BuildIdentities'][0]['Info']['DeviceClass']
    source = dict(ipsw=archive, board=board, present=True)
    with source_component(dict(donor, build_pinned=True), source, 'OS') as (_, _, directory):
        root = directory / 'gpu-root'
    _extract(root, source, [CACHE])
    return root / CACHE


def generate(cache, reference):
    from project.build.eur4 import update_sources

    donor = Binary(reference.image(BBU))
    bb = Binary(cache.image(BBU))
    cc = Binary(cache.image(COMM))
    if '/usr/lib/libTelephonyCapabilities.dylib' in cache.images and RADIO not in bb.stubs:
        from project.build import cellular16
        yield from cellular16.generate17(cache, donor, bb, cc)
        return
    if '/usr/lib/libBasebandCapabilities.dylib' in cache.images and RADIO not in bb.stubs:
        from project.build import cellular16
        yield from cellular16.generate(cache, donor, bb, cc)
        return
    base, support = Cave.header(bb), Cave.header(cc)
    sites = radio_functions(bb)
    site, jump, _ = personality(cc, Binary(cache.image(MCOMMAND)), support, bb.stubs[RADIO])
    yield site, jump
    yield from factories(bb, base, sites)
    protocol, source = sorted((base, support), key=lambda c: c.pc - c.end)
    yield from loader(bb, donor, protocol, cache.image('/usr/lib/libETLDLOADDynamic.dylib').exports())
    if 'BBUEUR4UpdateSource' not in bb.tables:
        yield from update_sources(cache, donor, bb, source, sites)
    yield from base.finish()
    yield from support.finish()
