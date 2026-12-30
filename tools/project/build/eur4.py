"""Link Apple's original EUR4 UpdateSource methods against the target BBU ABI."""
from bisect import bisect_right
import struct

from project.build.cellular import (BBU, COMM, MCOMMAND, Cave, Unwind, branch, calls,
                                    exception, factory, frame, imm, lea, movw, ptr, ref, words)
from project.build.commcenter import compact_lsda, far_tail
from project.build.graphics_patch import _symbol_tables


def local_symbols(cache):
    data = cache.data
    header = cache.offset(cache.images[BBU])
    symbols = {}
    for tab, count, strings in _symbol_tables(data, header):
        for at, typ, _, _, addr in struct.iter_unpack('<IBBHQ', data[tab:tab + count * 16]):
            if typ & 0xe == 0xe:
                start = strings + at
                symbols[data[start:data.find(b'\0', start)].decode()] = addr
    return symbols


def personality(cache, base, raw):
    off, count = struct.unpack_from('<II', raw, 12)
    if count == 1:
        return ptr(cache, base + struct.unpack_from('<I', raw, off)[0])


def padding(cache, bb, split=False):
    """Find zero-fill outside load commands and sections in branch range.
    Only images with the same C++ personality can carry donor landing pads.
    """
    index, _ = cache.location(bb.base)
    addresses = {}
    data = set()
    owner = personality(cache, bb.base, bb.unwind.raw)
    for name, addr in cache.images.items():
        segments, sections = cache.layout(name)
        data.update((s['vm'], s['vm'] + s['size']) for s in segments
                    if s['name'] not in ('__TEXT', '__LINKEDIT') and s['size'])
        if (addr in (bb.base, cache.images[COMM]) or addr in addresses or abs(addr - bb.base) >= 0x7800000
                or (not split and cache.location(addr)[0] != index)
                or (split and (addr == cache.images[MCOMMAND] or
                               not bb.base - 0x4000000 < addr < bb.base + 0x3f00000))):
            continue
        text = [s for s in sections if s['segment'] == '__TEXT' and s['size']]
        uw = next((s for s in text if s['name'] == '__unwind_info'), None)
        if not uw:
            continue
        pad = addr + ((struct.unpack('<I', cache.read(addr + 20, 4))[0] + 47) & ~15)
        end = min(s['vm'] for s in text)
        if end - pad < 256 or any(cache.read(pad, end - pad)):
            continue
        raw = cache.read(uw['vm'], uw['size'])
        ix, n = struct.unpack_from('<II', raw, 20)
        if personality(cache, addr, raw) != owner:
            continue
        rows = list(struct.iter_unpack('<III', raw[ix:ix + 12 * n]))
        if any(struct.unpack_from('<I', raw, p)[0] != 3 for _, p, _ in rows[:-1]):
            continue
        unwind = Unwind(addr, uw['vm'], raw)
        cave = Cave(cache.read, pad, end, unwind)
        used = rows[-1][2]
        for page in unwind.pages:
            used += 12 + 4 * (len(page) + len({e for _, e in page} - set(unwind.common)))
        cave.space = min(len(raw) - used, 4096 - 12 - 4 * (len(unwind.pages[0]) +
                         len({e for _, e in unwind.pages[0]} - set(unwind.common))))
        addresses[addr] = cave
    # A writable alignment gap has no Mach-O owner, data, or slide-chain pointers.
    ranges = sorted(data)
    writable = next(b for (_, b), (x, _) in zip(ranges, ranges[1:])
                    if b % 8 == 0 and x - b >= 512 and
                    any(t <= b < x <= t + size and prot & 2 for t, size, _, _, prot in cache.maps)
                    and not any(cache.read(b, 512)))
    return list(addresses.values()), writable


def selectors(bb, sites, cave):
    """SBL, RPM, APPS and DSP3 share getters. DSP1/2 exist only on EUR4."""
    native = {}
    for fn in sites:
        code = bb.code(fn)
        for i, (pc, op, arg) in enumerate(code):
            if op == 'mov' and arg.startswith('w0, #0x40') and code[i + 1][1] == 'ldp':
                native[imm(arg)] = (fn, pc)
    getters, edits = {}, []
    for kind, original in enumerate(('SBL', 'RPM', 'APPS', 'DSP1', 'DSP2', 'DSP3'), 1):
        value = 0x4000 + kind
        if original in ('DSP1', 'DSP2'):
            if original == 'DSP1':
                cave.unwind.add(cave.pc, 0x02000000)
            getters[original] = cave.emit(words(movw(0, value), 0xd65f03c0))
            continue
        fn, success = native[0x4007 + ('SBL', 'RPM', 'APPS', 'DSP3').index(original)]
        getters[original] = fn
        site = sites[fn] + 4
        gate = cave.pc
        if original in ('SBL', 'DSP3'):
            cave.unwind.add(gate, frame(bb.unwind.encoding(fn)))
        cave.emit(words(0x7100041f, 0x54000061, movw(0, value)))
        cave.emit(branch(cave.pc, success + 4))
        cave.emit(words(bb.word(site)))
        cave.emit(branch(cave.pc, site + 4))
        edits.append((site, branch(site, gate)))
    return getters, max(native.values())[0], edits


def source_abi(bb, sources, last):
    """Resolve the native EUR source helpers between the last selector and cleanupFirmwareImage."""
    f = bb.starts
    folder, zipfile = sorted(sources, reverse=True)
    ctor, dtor = f[f.index(zipfile) - 4:f.index(zipfile) - 2]
    load = f[f.index(folder) + 3]
    contains, create, add, save, save_images = f[f.index(last) + 1:f.index(bb.slot('BBUEURUpdateSource', 18))]
    zip_contains = calls(bb.code(save))[0][1]
    zip_ctor, folder_ctor, _ = sorted(bb.refs['BBUEUR10UpdateSource'])
    code = bb.code(zip_ctor)
    shared = next(ref(code, i) for i, (_, op, arg) in enumerate(code)
                  if op == 'adrp' and code[i - 1][1] == 'bl' and imm(code[i - 1][2]) == bb.stubs['__Znwm'])
    folder_field = next(imm(arg) for _, op, arg in bb.code(folder_ctor)
                        if op == 'add' and arg.startswith('x') and ', x0, #' in arg)
    init = next(t for _, t in calls(code) if t in bb.starts and t in bb.refs['BBUEURSBLImage'])
    load_calls = [t for _, t in calls(bb.code(init)) if t in bb.starts]
    create_data = load_calls[load_calls.index(load) - 1]
    log = next(t for _, t in calls(bb.code(bb.slot('BBUEUR10UpdateSource', 17))) if t in bb.starts)
    dsp = min(bb.refs['BBUEURDSPImage'])
    mi = next(t for _, t in calls(bb.code(dsp)) if t in bb.refs['BBUEURMIImage'])
    elf = next(t for t in bb.refs['BBUEURELFImage'] if any(op == 'stp' and arg == 'x8, x1, [x0]'
               for _, op, arg in bb.code(t)) and any(op == 'str' and arg.startswith('w2, [x0,') for _, op, arg in bb.code(t)))
    if '__ZN15BBUEUR4HashDataC1EPhS0_S0_S0_S0_S0_S0_' in bb.symbols:
        hctor = bb.function('__ZN15BBUEUR4HashDataC1E')
        copyhash = bb.function('__ZN17BBUEUR4Programmer17handleHashesQuery')
    else:
        hctor, copyhash = sorted(bb.refs['BBUEUR4HashData'])
    size = next(imm(arg) for pc, op, arg in reversed(bb.code(copyhash))
                if pc < bb.refs['BBUEUR4HashData'][copyhash] and op == 'mov' and arg.startswith('w0, #'))
    return dict(ctor=ctor, dtor=dtor, load=load, contains=contains, create=create, add=add, save=save,
                save_images=save_images, zip_contains=zip_contains, zip_ctor=zip_ctor, shared=shared,
                folder_field=folder_field, init=init, create_data=create_data, log=log, dsp=dsp,
                mi=mi, elf=elf, hctor=hctor, size=size)


def place(caves, size, cost):
    cave = next(c for c in caves if c.pc + size <= c.end and c.space >= cost)
    cave.space -= cost
    return cave


def target_symbols(cache, bb, abi):
    # A split cache has no local nlist. Locate the internal ostream insertion
    # helper by its sentry construction, and the logging globals used by init.
    if len(cache._data) == 1:
        return local_symbols(cache)
    from project.build.macho_locations import Image
    symbols = cache.image('/usr/lib/libc++.1.dylib').exports()
    if '_gBBULogVerbosity' in bb.symbols:
        symbols.update(bb.symbols)
        symbols['__put_character_sequence'] = bb.function('__ZNSt3__124__put_character_sequence')
        return symbols
    view = Image(bb.image.data)
    put = view.anchors({'put': {'fingerprint':
        'd101c3ff a90267fa a9035ff8 a90457f6 a9054ff4 a9067bfd 910183fd aa0203f5 aa0103f4 aa0003f3'}})['put']
    symbols['__put_character_sequence'] = put
    init = bb.code(abi['init'])
    mask = next(ref(init, i) for i, (_, op, _) in enumerate(init) if op == 'adrp'
                and init[i+1][1] == 'ldr' and init[i+2][1:] == ('ldrb', 'w8, [x8]'))
    once = next(fn for fn in bb.starts if fn < abi['log'] and
                bb.read(fn, 8) == words(0xa9bf7bfd, 0x910003fd) and
                bb.word(fn+16) == 0xb100051f and bb.word(fn+36) == 0xd65f03c0
                and ref(bb.code(fn), 6) == mask)
    symbols['__Z14gBBULogMaskGetv'] = once
    symbols['_gBBULogVerbosity'] = next(ref(init, i) for i, (_, op, arg) in enumerate(init)
                                       if op == 'adrp' and init[i+1][1] == 'add'
                                       and imm(arg) == mask & ~4095)
    return symbols


def adjust_field(word, op, arg, shift):
    # BBUUpdateSource grew between the feedback/options and the EUR tail.
    # The donor's two base constructors use indexed stores to advance to fZipFile.
    if arg in ('x8, [x20], #0x20', 'xzr, [x20, #0x20]!'):
        return word + (shift << 12)
    if op == 'add' and (', x19, #' in arg or ', x0, #' in arg) and 0x20 <= imm(arg) <= 0xc8:
        return word + (shift << 10)
    if ('[x19, #' in arg or '[x0, #' in arg) and 0x20 <= imm(arg) <= 0xc8:
        if op in ('ldp', 'stp'):
            return word + ((shift // 8) << 15)
        return word + ((shift >> (word >> 30)) << 10)
    return word


def raw_lsda(binary, start):
    u = binary.unwind
    offset, = (l for f, l in struct.iter_unpack('<II', u.raw[u.rows[0][2]:u.rows[-1][2]])
               if f + binary.base == start)
    header = binary.read(binary.base + offset, 3)
    if header[1] == 0x9b:  # The CFSharedRef destructor has a catch-all type table.
        return binary.read(binary.base + offset, 3 + header[2])
    return compact_lsda(binary.image, start)[1]


class SourceLinker:
    """Lay out complete donor functions before resolving their calls and data references."""
    def __init__(self, cache, bb, old, abi, getters, split=False):
        self.bb, self.old, self.abi = bb, old, abi
        self.caves, self.vt = padding(cache, bb, split)
        self.caves.sort(key=lambda c: (abs(c.base - bb.base), c.base))
        self.names = local_symbols(old.image.cache)
        self.names.update(old.stubs)
        self.by_pc = {a: n for n, a in self.names.items()}
        self.native = target_symbols(cache, bb, abi)
        self.shift = abi['folder_field'] - 0x30
        self.blocks = {}
        self.strings = {}
        self.thunks = {}
        self.targets = {}
        self.labels = {}
        self.getters = getters
        self.plan()
        self.bind()

    def reserve(self, size, cost=0):
        cave = place(self.caves, (size + 3) & ~3, cost)
        pc = cave.emit(bytes(size))
        cave.align()
        return cave, pc

    def literal(self, raw):
        if raw not in self.strings:
            cave, pc = self.reserve(len(raw))
            self.write(cave, pc, raw)
            self.strings[raw] = pc
        return self.strings[raw]

    @staticmethod
    def write(cave, pc, data):
        offset = pc - cave.base
        cave.data[offset:offset + len(data)] = data

    def plan(self):
        old = self.old
        entries = []
        for n, a in self.names.items():
            if not n.startswith(('__ZN19BBUEUR4UpdateSource', '__ZNK19BBUEUR4UpdateSource',
                                 '__ZN18BBUEURUpdateSourceC2', '__ZN18BBUEURUpdateSourceD2',
                                 '__ZN14BBUEURSBLImageC2', '__ZNK14BBUEURRPMImage7getName',
                                 '__ZNSt3__16vectorIP14BBUEURSBLImage', '__ZNSt3__16vectorIP8BBUImage',
                                 '__ZNSt3__110shared_ptrI10BBUZipFileEC2', '__ZNSt3__110shared_ptrI10BBUZipFileED2',
                                 '__ZN3ctu9SharedRefIK8__CFData', '__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1IDn')):
                continue
            if a not in old.starts or 'UpdateSourceC1' in n:
                continue
            end = old.starts[bisect_right(old.starts, a)]
            encoding = old.unwind.encoding(a)
            lsda = raw_lsda(old, a) if encoding & 0x40000000 else b''
            entries.append((end - a, a, n, encoding, lsda))
        for size, a, n, encoding, lsda in sorted(entries, reverse=True):
            cave, pc = self.reserve(size + len(lsda), 16 if lsda else 8)
            cave.unwind.add(pc, encoding, pc + size if lsda else None)
            self.write(cave, pc, old.read(a, size) + lsda)
            self.blocks[a] = (cave, pc, size, n)
            self.targets[a] = pc
            self.labels[n] = pc

    def bind(self):
        bb, abi, old = self.bb, self.abi, self.old
        native_ctor, (guard, rtti, dtor) = exception(bb, bb.code(bb.slot('BBUEURLoader', 4)))
        _, (old_guard, _, _) = exception(old, old.code(old.slot('BBUEURLoader', 4)))
        zip_calls = [t for _, t in calls(bb.code(abi['zip_ctor'])) if t in bb.starts]
        self.data = {old_guard: guard, self.names['__ZTI13_BBUException']: rtti,
                     self.names['__ZN13_BBUExceptionD1Ev']: dtor,
                     self.names['__ZTV19BBUEUR4UpdateSource']: self.vt,
                     self.names['__ZTV18BBUEURUpdateSource']: bb.tables['BBUEURUpdateSource'] - 16,
                     self.names['__ZTV15BBUEURAppsImage']: bb.tables['BBUEURAppsImage'] - 16,
                     self.names['_gBBULogVerbosity']: self.native['_gBBULogVerbosity']}
        functions = {
            '___clang_call_terminate': zip_calls[-1],
            '__ZN10BBUZipFileD1Ev': next(t for t in zip_calls if t not in (abi['init'], zip_calls[-1])),
            '__ZN10BBUZipFile12containsFile': abi['zip_contains'],
            '__ZN14BBUEURDSPImageC1': abi['dsp'], '__ZN14BBUEURELFImageC2': abi['elf'],
            '__ZN13BBUEURMIImageC2': abi['mi'], '__ZN13BBUEURMIImageD2': bb.slot('BBUEURMIImage', 0),
            '__ZN15BBUEUR4HashDataC1': abi['hctor'],
            '__ZN13BBUDataSource10createData': abi['create_data'],
            '__ZN13_BBUExceptionC1': native_ctor, '__Z7_BBULog': abi['log'],
            '__ZN18BBUEURUpdateSource12containsFile': abi['contains'],
            '__ZN18BBUEURUpdateSource16createDataSource': abi['create'],
            '__ZN18BBUEURUpdateSource8addImage': abi['add'],
            '__ZN18BBUEURUpdateSource8saveFile': abi['save'],
            '__ZN18BBUEURUpdateSource10saveImages': abi['save_images'],
            '__ZN15BBUUpdateSourceC2': abi['ctor'], '__ZN15BBUUpdateSourceD2': abi['dtor'],
            '__ZN15BBUUpdateSource11loadOptions': abi['load']}
        if '___clang_call_terminate' in bb.symbols:
            functions['___clang_call_terminate'] = bb.symbols['___clang_call_terminate']
            functions['__ZN10BBUZipFileD1Ev'] = bb.symbols['__ZN10BBUZipFileD1Ev']
        for n, a in self.names.items():
            if n.startswith('__ZTVNSt3__120__shared_ptr_pointerIP10BBUZipFile'):
                self.data[a] = abi['shared']
            if n.startswith('__ZNK18BBUEURUpdateSource'):
                for name, target in self.getters.items():
                    if f'get{name}Type' in n:
                        self.targets[a] = target
            if a in self.targets and n.startswith('__ZNK18BBUEURUpdateSource'):
                continue
            if n in bb.stubs:
                self.targets[a] = bb.stubs[n]
            elif n in self.native and a not in self.blocks:
                self.targets[a] = self.native[n]
            elif '__put_character_sequence' in n:
                self.targets[a] = self.native['__put_character_sequence']
            for prefix, target in functions.items():
                if n.startswith(prefix):
                    self.targets[a] = target

    def address(self, value):
        if value in self.data:
            return self.data[value], False
        if value == self.names['__ZN19BBUEUR4UpdateSource17kSBLLoadAddressesE']:
            return self.literal(self.old.read(value, 8)), False
        if value < self.old.base + self.old.image.segments[0]['filesize']:
            at = self.old.image.offset(value)
            data = self.old.image.data
            return self.literal(bytes(data[at:data.index(0, at) + 1])), False
        # The donor accesses weak C++ vtables through a GOT. Bind directly to
        # the target's vtable, leaving the following address-point add intact.
        name = self.by_pc[ptr(self.old.image, value)]
        if name == '__ZTV14BBUEURRPMImage':
            return self.vt + 0x140, True
        if name == '__ZTV14BBUEURSBLImage':
            return self.bb.tables['BBUEURSBLImage'] - 16, True
        return self.native[name], True

    def relocate(self):
        for start, (cave, addr, size, n) in self.blocks.items():
            code = self.old.code(start)
            skip = set()
            if 'UpdateSource10saveImages' in n:
                # The target returns the full firmware path in x8, replacing
                # the older partition-root + relative-path string expression.
                enter = calls(code)[0][0] - 4
                done = next(p for p, t in calls(code) if self.targets.get(t) == self.abi['save_images']) - 4
                dest = addr + done - start
                site = addr + enter - start
                self.write(cave, site, words(0xd503201f) * ((dest - 8 - site) // 4))
                self.write(cave, dest - 8, self.old.read(done - 8, 4) +
                           branch(dest - 4, self.bb.stubs.get('__Z45TelephonyCapabilitiesRadioMiscGetFirmwarePathv',
                                  self.bb.stubs.get('__ZN12capabilities2bb5radio27getPersonalizedFirmwarePathEv')), True))
                skip.update(range(enter, done, 4))
                for a, op, arg in code:
                    if op == 'ldursb' and arg.endswith('[x29, #-0x59]'):
                        p = addr + a - start
                        self.write(cave, p, branch(p, p + 16))
                        skip.add(a)
            for i, (a, op, arg) in enumerate(code):
                if a in skip:
                    continue
                pc = addr + a - start
                if op in ('bl', 'b') and not start <= imm(arg) < start + size:
                    target = self.targets[imm(arg)]
                    if abs(target - pc) >= 1 << 27:
                        if target not in self.thunks:
                            host = place([c for c in self.caves if abs(c.pc - pc) < (1 << 27)], 12, 8)
                            thunk = host.emit(bytes(12))
                            self.write(host, thunk, far_tail(thunk, target))
                            host.unwind.add(thunk, 0x02000000)
                            self.thunks[target] = thunk
                        target = self.thunks[target]
                    self.write(cave, pc, branch(pc, target, op == 'bl'))
                elif op == 'adrp':
                    target, direct = self.address(ref(code, i))
                    reg = self.old.word(a) & 31
                    op2 = code[i + 1][1]
                    if direct or op2 == 'add':
                        pair = lea(reg, pc, target)
                        pair = pair[:4] + words((int.from_bytes(pair[4:], 'little') & ~31) | (self.old.word(a+4) & 31))
                    else:
                        pair = lea(reg, pc, target)[:4] + words((self.old.word(a+4) & ~(4095 << 10)) |
                                                                ((target & 4095) >> 3) << 10)
                    self.write(cave, pc, pair)
                    skip.add(a + 4)
                elif 'UpdateSource' in n:
                    w = self.old.word(a)
                    if ('copyHashData' in n and op == 'mov' and arg.startswith('w0, #')
                            and code[i + 1][1:] == ('bl', f"#{self.old.stubs['__Znwm']:#x}")):
                        w = movw(0, self.abi['size'])
                    else:
                        w = adjust_field(w, op, arg, self.shift)
                    self.write(cave, pc, words(w))

    def constructors(self, cave):
        # The shared cache has already been slid by the time a source is
        # opened. Form real pointers with ADRP in process-private writable
        # padding. Both constructors install the same Itanium ABI tables.
        bb, old = self.bb, self.old
        overrides = (0, 1, 2, 3, 4, 9, 10, 11, 16, 17)
        slots = [self.targets[old.slot('BBUEUR4UpdateSource', i)] if i in overrides
                 else bb.slot('BBUEURUpdateSource', i) for i in range(32)]
        types = {name: at for at, name in bb.typeinfo[0].items()}
        rtti = [ptr(bb.image, types['BBUEUR10UpdateSource']),
                self.literal(b'19BBUEUR4UpdateSource\0'), types['BBUEURUpdateSource']]
        rpm = [self.labels['__ZNK14BBUEURRPMImage7getNameEv'] if i == 2 else bb.slot('BBUEURMIImage', i)
               for i in range(10)]
        zip_ctor, folder_ctor = [pc for n, pc in sorted(self.labels.items())
                                 if n.startswith('__ZN19BBUEUR4UpdateSourceC2')]
        cave.unwind.add(cave.pc, 0x02000000)
        first = cave.emit(lea(15, cave.pc, zip_ctor))
        cave.emit(branch(cave.pc, cave.pc + 12))
        second = cave.emit(lea(15, cave.pc, folder_ctor))
        cave.emit(lea(9, cave.pc, self.vt))
        for offset, table in ((8, [self.vt + 0x110, *slots, *rtti]), (0x148, [types['BBUEURRPMImage'], *rpm])):
            for index, target in enumerate(table, offset // 8):
                cave.emit(lea(10, cave.pc, target))
                cave.emit(words(0xf900012a | index << 10))
        cave.emit(words(0xd61f01e0))  # br x15
        return first, second


def update_sources(cache, donor, bb, cave, sites, *, split_selectors=False):
    sources = sorted(sites.keys() & bb.refs['BBUEUR16UpdateSource'].keys())
    if split_selectors:
        getters = {}
        cave.unwind.add(cave.pc, 0x02000000)
        for i, name in enumerate(('SBL', 'RPM', 'APPS', 'DSP1', 'DSP2', 'DSP3'), 1):
            getters[name] = cave.emit(words(movw(0, 0x4000 + i), 0xd65f03c0))
        last = bb.function('__ZNK18BBUEURUpdateSource17getXblSupportType')
    else:
        getters, last, edits = selectors(bb, sites, cave)
        yield from edits
    abi = source_abi(bb, sources, last)
    link = SourceLinker(cache, bb, donor, abi, getters, split_selectors)
    link.relocate()
    size = imm(donor.code(donor.slot('BBUEUR4UpdateSource', 3))[0][2]) + 8 + link.shift
    for fn, ctor in zip(sources, link.constructors(cave)):
        yield factory(bb, cave, fn, sites[fn], size, ctor, (0, None, 1), selector=split_selectors)
    for host in link.caves:
        if host.data:
            yield from host.finish()
