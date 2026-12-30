"""CLPlatformInfo switch tables in locationd and the two Cryptex images."""
import struct

from project.abi.core import adrp_target, match_instructions
from project.build.commcenter import adrp, branch
from project.dyld.image import commands


def edits(read, base, text, *, daemon=False, location=False):
    # Both layouts use signed byte displacements from the ADR before LDRSW.
    # Only replace the A7 entries. Keep every native case and the unknown
    # product logging path, including its dispatch_once calls.
    header = read(base, text['vm'] - base)
    ios17 = any(kind == 0x32 and struct.unpack_from('<I', header, at + 12)[0] == 0x110700
                for at, kind, _ in commands(header))
    start = base + ((struct.unpack_from('<I', header, 20)[0] + 47) & ~15)
    if daemon:
        # Leave the load-command padding free for LC_LOAD_DYLIB.
        start = text['vm'] - 0x80
    stubs = bytearray()
    code = [(text['vm'], read(text['vm'], text['size']))]
    if ios17:
        # 21H16 dropped the phone IDs. Cases 10 and 11 both pass NULL
        # to MGIsDeviceOfType and are unreachable. Supply the original
        # N51/N53 DT product-id bytes, keeping the two native calls.
        query, = match_instructions(code,
            'd2800000 94000000/fc000000 36000060 52800140 17ffff7a '
            'd2800000 94000000/fc000000 36000080 52800160 17ffff75')
        for site, product in ((query, 'dcd1fcb1ee141995ffe4c593b7fdce9a30b5ab01'),
                              (query + 20, '2b39375b336c27517af4d033b22b5aade4b76148')):
            stub = start + len(stubs)
            yield site, branch(site, stub)
            stubs += struct.pack('<I', 0x10000040) + branch(stub + 4, site + 4)  # adr x0, .+8
            stubs += bytes.fromhex(product)
        phones, pads, extra = (10, 11), (7, 8, 9, 13, 14, 15, 17), (16, 18)
    else:
        phones, pads, extra = (33, 34), (37, 38, 39, 43, 44, 45, 47), (46, 48)
    for caps in (False, True):
        index = 21 if location and caps else 20
        result = (20 if location else 19) if caps else 0
        # In 21H16 locationd only the capability table is within ADR range.
        direct = daemon and (caps or not ios17)
        table_ref = ('10000008/9f00001f d503201f' if direct else
                     '90000008/9f00001f 91000108/ffc003ff')
        if ios17:
            check = '540020a8' if caps else '54000cc8'
        else:
            check = '54001dc8' if caps else '54000908'
        pattern = (f'{0x7103801f | index << 5:08x} {check} {table_ref} '
                   f'10000009 {0xb8a0790a | index << 16:08x} 8b0a0129 d61f0120')
        pc, = match_instructions(code, pattern)
        insn, consumer = struct.unpack('<II', read(pc + 8, 8))
        if direct:
            table = pc + 8 + ((insn >> 5 & 0x7ffff) << 2 | (insn >> 29 & 3))
        else:
            table = adrp_target(pc + 8, insn) + (consumer >> 10 & 4095)
        epilogue = pc + 4 + ((int(check, 16) >> 5 & 0x7ffff) << 2)
        # Oscar is bit 0. The SPU factory is selected by bit 1.
        values = ({0x1202401: phones, 0x203001: pads, 0x203c01: extra} if caps
                  else {15: phones, 7: sorted(pads + extra)})
        for value, models in values.items():
            label = start + len(stubs)
            stubs += struct.pack('<I', 0x52800000 | (value & 0xffff) << 5 | result)
            if caps:
                stubs += struct.pack('<I', 0x72a00000 | (value >> 16) << 5 | result)
            stubs += branch(start + len(stubs), epilogue)
            for model in models:
                yield table + 4 * model, struct.pack('<i', label - (pc + 16))

    if daemon:
        # Keep the SPU test, the singleton store and the dispatch_once epilogue.
        # libA7Oscar publishes its constructor in the tail padding of __DATA.
        if ios17:
            factory, = match_instructions(code, '97d3e34a 37080880 97d3e348 f240041f 540008a0')
            slot = base + 0x238bff8
            store = factory + 0x11c
            call, = match_instructions(code, '97f4fe6b f9400662 1e7e1000 52800001 97b4d896')
        else:
            factory, = match_instructions(code, '97ed34b6 370804e0 97ed34b4 f240041f 54000500')
            slot = base + 0x1cefff8
            store = factory + 0xa8
            call, = match_instructions(code, '97f6a1ab f9400662 1e7e1000 52800001 97e1f1d7')
        site = factory + 12
        yield site, (struct.pack('<I', 0x36000000 | ((store + 8 - site) // 4 << 5))
                     + adrp(16, site + 4, slot)
                     + struct.pack('<III', 0xf9400210 | ((slot & 4095) // 8 << 10),
                                   0x52800000, 0xd63f0200)
                     + branch(site + 20, store))

        # The pedometer notifier calls into CLGestureService even on models
        # without capability 2. Keep the original getter and call arguments.
        stub = start + len(stubs)
        stubs += read(call + 4, 8) + branch(stub + 8, call + 12)
        yield call + 4, struct.pack('<I', 0xb4000080) + branch(call + 8, stub)
    yield start, bytes(stubs)
