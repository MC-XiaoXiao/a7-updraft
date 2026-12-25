"""Link the 17H35 Mesa transport to the compiled EP8 adapter after prelink."""
import struct

from .macho import MachO, branch, branch_target, u32, words

FAMILY = 'com.apple.iokit.IOBiometricFamily'
MESA = 'com.apple.driver.AppleMesaSEPDriver'
NAME = 'AppleLegacyMesaAdapter'
BUNDLE = 'com.apple.driver.' + NAME
MARKER = 0x313056414d4c3845
# These UUIDs identify the private object layout and calling convention.
ABI = {FAMILY: '42eb0474ffd23898ba2c546e2755717e', MESA: '00b343fe3bf93338a051c5530ef28e38'}


def need(condition, why):
    if not condition:
        raise ValueError('legacy Mesa: ' + why)


def check_imports(image, obj, helper):
    """Match each external pointer relocation to its named XNU export."""
    src = next(s for s in obj.segments['__DATA_CONST'].sections if s.name == '__got')
    dst = next(s for s in helper.segments['__DATA_CONST'].sections if s.name == '__got')
    start, count = obj.dysymtab[14:16]
    symbols, _, strings, _ = obj.symtab
    imports = {}
    for address, bits in struct.iter_unpack('<II', obj.data[start:start + count * 8]):
        delta = obj.segments['__TEXT'].vm + address - src.vm
        need(bits >> 24 == 0xe and 0 <= delta < dst.size and delta % 8 == 0,
             'unexpected helper relocation')
        at = strings + u32(obj.data, symbols + (bits & 0xffffff) * 16)
        name = obj.data[at:obj.data.index(b'\0', at)].decode()
        target, = struct.unpack_from('<Q', image.data, dst.off + delta)
        need(target == image.symbols[name], f'incorrect GOT binding for {name}')
        imports[name] = hex(target)
    need(src.size == dst.size == 8 * len(imports), 'incomplete helper GOT')
    return imports


def layout(image, source, directory):
    mother = MachO(source.read_bytes())
    native, linked = {}, {}
    for name, uuid in ABI.items():
        original, final = mother.embedded(name), image.embedded(name)
        need(original.uuid == final.uuid == uuid, f'unsupported {name} ABI')
        native[name] = original.segments['__TEXT_EXEC']
        linked[name] = final.segments['__TEXT_EXEC']

    def find(name, *pattern):
        seg = native[name]
        seq = words(*pattern)
        start, end = seg.off, seg.off + seg.size
        pos = mother.data.find(seq, start, end)
        need(pos >= start and pos % 4 == 0 and mother.data.find(seq, pos + 1, end) < 0,
             f'non-unique {name} anchor {seq.hex()}')
        return linked[name].vm + pos - start

    def original_word(name, pc):
        off = native[name].off + pc - linked[name].vm
        return u32(mother.data, off)

    def callee(name, pc):
        op = original_word(name, pc)
        need(op >> 26 == 0x25, f'expected BL at {pc:#x}')
        target = branch_target(pc, op)
        seg = linked[name]
        need(seg.vm <= target < seg.vm + seg.size, f'nonlocal BL at {pc:#x}')
        return target

    path = directory / (NAME + '.kext') / NAME
    need(path.is_file(), f'missing helper symbols in {path}')
    obj = MachO(path.read_bytes(), standalone_kext=True)
    helper = image.embedded(BUNDLE)
    need(obj.uuid == helper.uuid, 'linked helper UUID differs')
    for name, prot in [('__TEXT', 1), ('__TEXT_EXEC', 5), ('__DATA', 3)]:
        need(helper.segments[name].prot == prot, f'{name} permissions')

    def symbol(name, section='__text'):
        def lookup(m):
            return next(s for seg in m.segments.values() for s in seg.sections if s.name == section)
        a, b = lookup(obj), lookup(helper)
        delta = obj.symbols['_lm' + name] - a.vm
        need(0 <= delta < a.size == b.size and a.segment == b.segment, f'{name} outside {section}')
        return b.vm + delta

    # Discover service callbacks from stock call sites independently of hook destinations.
    tx = find(FAMILY, 0xa908227a, 0xb9009a77, 0x32000308, 0xb900a268, 0xa9450a61, 0xaa1b03e0) + 24
    rx = find(FAMILY, 0xa90203e9, 0x910023e3, 0xaa0803e0) + 12
    disable = find(FAMILY, 0x52800042, 0x9400012b, 0xf940ba60) + 12
    wake = find(FAMILY, 0x3900029f, 0xb9001eb3, 0xf9400800) + 12
    send = find(FAMILY, 0xb40003a0, 0xaa1303e1) + 8
    table = symbol('Dispatch', '__data')
    dispatch = dict(self=table, send=callee(FAMILY, send), wake=callee(FAMILY, wake),
                    receive=callee(FAMILY, rx), disable=callee(FAMILY, disable))
    need(dispatch['wake'] == find(FAMILY, 0xaa0003e1, 0xf9400800, 0xf9400008, 0xf9408503,
                                  0x52800002, 0xd61f0060), 'wrong wake primitive')
    need(dispatch['send'] == find(FAMILY, 0xd10183ff, 0xa9044ff4, 0xa9057bfd,
                                  0x910143fd, 0xaa0103f4, 0xf81e83a1), 'wrong raw sender')
    changes, hooks, context = [], {}, {}

    def edit(name, pc, op):
        changes.append((pc, words(original_word(name, pc)), words(op)))

    def hook(name, pc, function):
        callee(name, pc)
        target = symbol(function)
        edit(name, pc, branch(pc, target, link=True))
        hooks[hex(pc)] = dict(entry=function, target=hex(target))

    hook(FAMILY, tx, 'Pack')
    hook(FAMILY, tx + 20, 'Send')
    hook(FAMILY, rx, 'Receive')
    hook(FAMILY, disable, 'Disable')
    for req in (0x26, 0x72):
        site = find(MESA, 0xaa0103e3, 0xf940b800, 0x52800001 | req << 5, 0x52800002) + 16
        hook(MESA, site, 'Token')

    # Carry the exact live halfword/type in w1 without per-device scratch globals.
    cat = find(MESA, 0x79400348, 0x340080e8, 0xaa1403e0, 0x52800541) + 12
    edit(MESA, cat, 0x32100101)  # orr w1, w8, #0x10000
    context[hex(cat)] = '0x2a:w8'
    transact = callee(MESA, cat + 28)
    for cmd, distance in ((0x4a, 5), (0x4b, 5), (0x4e, 3), (0x4f, 4), (0x53, 5)):
        pc = find(MESA, 0xaa1403e0, 0x52800001 | cmd << 5) + 4
        need(callee(MESA, pc + 4 * distance) == transact, 'SeaCookie wrapper changed')
        edit(MESA, pc, 0x11000261 | cmd << 14)  # add w1, w19, #(cmd << 4)
        context[hex(pc)] = f'{cmd:#x}:w19'
    changes.append((table, struct.pack('<Q', MARKER) + bytes(40),
                    struct.pack('<6Q', MARKER, *dispatch.values())))
    return changes, dict(applied=True, hooks=hooks, context=context, imports=check_imports(image, obj, helper),
                         dispatch={k: hex(v) for k, v in dispatch.items()})


def audit(image, source, directory, *, before_adapters=False):
    changes, report = layout(image, source, directory)
    for pc, before, after in changes:
        expected = before if before_adapters else after
        off = image.va_to_off(pc, len(expected))
        need(image.data[off:off + len(expected)] == expected, f'linked bytes differ at {pc:#x}')
    if before_adapters:
        return dict(applied=False, imports=report["imports"])
    return report


def apply(path, source, directory):
    image = MachO(bytearray(path.read_bytes()))
    changes, _ = layout(image, source, directory)
    for pc, before, after in changes:
        off = image.va_to_off(pc, len(before))
        need(image.data[off:off + len(before)] == before, f'original bytes differ at {pc:#x}')
        image.data[off:off + len(after)] = after
    report = audit(image, source, directory)
    path.write_bytes(image.data)
    return report
