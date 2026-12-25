"""Dynamically locate and apply A7 legacy SEP/APFS compatibility across iOS 13.x.

RPC adapter thunks and compatibility design originate from CelestialSayuki and
appleiPodTouch4/n61-patcher contributors (GPL-3.0-only, commit
a17df74681800840670757671990327444d3a2ee). All target functions, call sites
and branch anchors are discovered directly from the selected mother Mach-O.
"""
import struct

from project.analysis import armv8

from .macho import MachO, adrp_add, branch, branch_target, decode_movwide, orr_mask, signed, u32, words

KEYSTORE = 'com.apple.driver.AppleSEPKeyStore'
APFS = 'com.apple.filesystems.apfs'
CRED_MGR = 'com.apple.driver.AppleSEPCredentialManager'
REQUIRED = (KEYSTORE, APFS, CRED_MGR)

MARKER = b'A7_LEGACY_SEP_V1\0'
RECEIPT = b'A7SITES\0'.ljust(32, b'\0')

# The first five thunks use BL and restore the caller frame.
# Each drops the two extra iOS 13 persona/flags parameters and calls the
# retained legacy RPC marshaler for opcodes 0x31, 0x32, 0x09, 0x0f, 0x10.
ADAPTER_TEMPLATE = bytes.fromhex(
    'ff8300d1fd7b01a9fd430091e30305aae40306aae50307aae61f42a9e82743a9e82700a900000094fd7b41a9ff830091c0035fd6'
    'ff8300d1fd7b01a9fd430091e50307aae61f42a9e82743a9e82700a900000094fd7b41a9ff830091c0035fd6'
    'ff0301d1fd7b03a9fdc30091e40306aae50307aae61f4829e8a744a9eaaf45a9ec3740f9e82700a9ea2f01a9ec1300f900000094fd7b43a9ff030191c0035fd6'
    'ff0301d1fd7b03a9fdc30091e30305aae40306aae50307aae64340b9e72740f9e82745a9ea6340b9ebb346a9ed3f40f9e82700a9ea1300b9ebb301a9ed1700f900000094fd7b43a9ff030191c0035fd6'
    'ff4301d1fd7b04a9fd030191e40306aae50307aae62b40f9e75b40b9e82746a9ea2f47a9ec3748a9ee3f49a9e82700a9ea2f01a9ec3702a9ee3f03a900000094fd7b44a9ff430191c0035fd6'
    '470000b4ff0000f900000014'  # stash_load: clear optional output, tail-call legacy
    'e20304aae30305aae40306aae50307aa00000014'  # op 0x3d: drop x2/x3
)
# (opcode, thunk offset, branch offset, expected caller counts). None means direct BL.
RPC_SPECS = (
    (0x31, 0, 36, (1,)),
    (0x32, 52, 80, (1,)),
    (0x09, 96, 144, (1, 2)),
    (0x0f, 160, 224, (1,)),
    (0x10, 240, 300, (1,)),
    (0x14, 316, 324, (1,)),
    (0x3d, 328, 344, (3,)),
    (0x1b, None, None, (1,)),
)


def _need(ok, message):
    if not ok:
        raise ValueError('legacy SEP: ' + message)


def _mov_imm_w(word):
    move = decode_movwide(word)
    if move and not (word >> 31) and not move[3] and move[2] == 0:
        return move[0], move[1]
    if word & 0xff8003e0 == 0x320003e0:
        value = orr_mask(word)
        if value is not None:
            return word & 31, value
    return None


def _func_start(data, seg_off, off):
    for pos in range(off, max(seg_off - 4, off - 0x400), -4):
        word = u32(data, pos)
        if word & 0xff0003ff == 0xd10003ff:
            if pos == seg_off:
                return pos
            prev = u32(data, pos - 4)
            if (prev in (0xd65f03c0, 0xd503201f) or prev >> 26 in (0x05, 0x25)
                    or prev & 0xffe0001f == 0xd4200000):
                return pos
    return None


def _func_end(data, seg_end, start):
    for pos in range(start + 4, min(seg_end, start + 0x500), 4):
        if u32(data, pos) == 0xd65f03c0:
            return pos + 4
    return min(seg_end, start + 0x500)


def _internal_callers(image, seg):
    callers = {}
    data = image.data
    for off in range(seg.off, seg.off + seg.size, 4):
        word = u32(data, off)
        if word >> 26 == 0x25:
            pc = seg.vm + (off - seg.off)
            target = branch_target(pc, word)
            if seg.vm <= target < seg.vm + seg.size:
                callers.setdefault(target, []).append(off - seg.off)
    return callers


def _find_string(image, text, needle):
    pos = image.data.find(needle, text.off, text.off + text.size)
    if pos < 0:
        return None
    start = image.data.rfind(b'\0', text.off, pos) + 1
    return text.vm + (start - text.off)


def _locate_keystore(image):
    ks = image.embedded(KEYSTORE)
    seg, text = ks.segments['__TEXT_EXEC'], ks.segments['__TEXT']
    data = image.data
    callers = _internal_callers(image, seg)
    found = {op: [] for op, _, _, _ in RPC_SPECS}

    for off in range(seg.off, seg.off + seg.size - 16, 4):
        mi = _mov_imm_w(u32(data, off))
        if not mi or mi[0] != 1 or mi[1] not in found:
            continue
        fn_off = _func_start(data, seg.off, off)
        if fn_off is None:
            continue
        rel = fn_off - seg.off
        if any(item[0] == rel for item in found[mi[1]]):
            continue
        frame = (u32(data, fn_off) >> 10) & 0xfff
        if frame < (0xb0 if mi[1] == 0x1b else 0xc0):
            continue
        is_new = any(_mov_imm_w(u32(data, pos)) == (8, 1) for pos in range(fn_off, off, 4))
        found[mi[1]].append((rel, is_new))

    rpc_targets = {}
    rpc_calls = []
    for op, thunk_off, bl_off, counts in RPC_SPECS:
        legacy = [rel for rel, is_new in found[op] if not is_new]
        modern = [rel for rel, is_new in found[op] if is_new]
        _need(len(legacy) == 1 and len(modern) == 1, f'expected one legacy/new RPC pair for opcode {op:#x}')
        sites = callers.get(seg.vm + modern[0], ())
        _need(len(sites) in counts, f'unexpected caller count {len(sites)} for RPC opcode {op:#x}')
        if thunk_off is None:
            direct = sites[0], modern[0], legacy[0]
            continue
        rpc_targets[bl_off] = legacy[0]
        for site_rel in sites:
            rpc_calls.append((site_rel, modern[0], thunk_off))

    # sel 0x68: subcommand 0xe is absent on iOS 12. Keep the cleanup branch.
    epilogues = []
    for off in range(seg.off, seg.off + seg.size - 28, 4):
        w0, w1, w2, w3, w4, w5, w6 = struct.unpack_from('<7I', data, off)
        if ((w0, w1, w2, w3) == (0x528001c3, 0xaa1503e4, 0xaa1603e5, 0xd2800007)
                and w4 >> 26 == 0x25 and w5 >> 26 == 0x25 and w6 >> 26 == 0x05):
            epilogues.append((off + 16 - seg.off, data[off + 16:off + 24]))
    _need(len(epilogues) == 1, f'expected one sel 0x68 epilogue site, got {len(epilogues)}')
    epilogue = epilogues[0]

    # Volume-mapping persona skip: cmn wN, #1; b.eq <skip> -> b <skip>.
    sva = _find_string(image, text, b'allowing identical volume mapping')
    _need(sva is not None, 'volume mapping log string not found')
    skips = []
    for off in range(seg.off, seg.off + seg.size - 8, 4):
        if adrp_add(seg.vm + (off - seg.off), u32(data, off), u32(data, off + 4)) != sva:
            continue
        for pos in range(max(seg.off, off - 0x200), off, 4):
            a, b = struct.unpack_from('<2I', data, pos)
            if a & 0xfffffc1f == 0x3100041f and b & 0xff00001f == 0x54000000:
                pc = seg.vm + (pos + 4 - seg.off)
                target = branch_target(pc, b)
                if pc < target <= seg.vm + (off - seg.off):
                    skips.append((pos + 4 - seg.off, target - seg.vm))
    _need(len(skips) == 1, f'expected one volume-mapping persona branch, got {len(skips)}')
    return rpc_targets, rpc_calls, direct, epilogue, skips[0]


def _locate_apfs(image):
    apfs = image.embedded(APFS)
    seg, text = apfs.segments['__TEXT_EXEC'], apfs.segments['__TEXT']
    data = image.data
    rd_hits = []
    for off in range(seg.off, seg.off + seg.size - 40, 4):
        t = adrp_add(seg.vm + (off - seg.off), u32(data, off), u32(data, off + 4))
        if not (t and text.vm <= t <= text.vm + text.size - 3):
            continue
        so = text.off + (t - text.vm)
        if data[so:so + 3] != b'rd\0':
            continue
        for delta in range(8, 0x34, 4):
            t2 = adrp_add(seg.vm + (off + delta - seg.off), u32(data, off + delta), u32(data, off + delta + 4))
            if t2 and text.vm <= t2 <= text.vm + text.size - 8:
                s2 = text.off + (t2 - text.vm)
                if data[s2:s2 + 8] == b'rootdev\0':
                    fn = _func_start(data, seg.off, off)
                    _need(fn is not None, 'apfs_is_md function prologue not found')
                    rd_hits.append(fn - seg.off)
                    break
    _need(len(rd_hits) == 1, f'expected one apfs_is_md helper, got {len(rd_hits)}')
    is_md_rel = rd_hits[0]
    callers = _internal_callers(image, seg).get(seg.vm + is_md_rel, ())
    _need(len(callers) >= 4, f'unexpected apfs_is_md caller count {len(callers)}')

    mov_sites = []
    mount_sites = []
    for rel in callers:
        off = seg.off + rel
        w1, w2, w3, w4 = struct.unpack_from('<4I', data, off + 4)
        # Call site 1 (native-8): cmp w0, #0; mov w8, #7 (MOVZ or ORR); csinc w8, w8, wzr, eq; strh w8, [sp, #0x10]
        if w1 == 0x7100001f and _mov_imm_w(w2) == (8, 7) and w3 == 0x1a9f0508 and w4 == 0x790023e8:
            mov_sites.append(rel)
        # Call site 2 (native-9): cbz w0, ...; ldr x8, [x21, #0x28]; cbz x8, ...; ldrh w9, [x19, #0x10]
        elif (w1 & 0xff00001f == 0x34000000 and w2 == 0xf94016a8
              and w3 & 0xff00001f == 0xb4000008 and w4 == 0x79402269):
            mov_sites.append(rel)
        # Call site 3 (native-10): cbz w0, <site> -> ldr x8, [x19, #0xd0]; ldr x8, [x8, #0x518]; cbz x8, ...
        elif w1 & 0xff00001f == 0x34000000:
            site_rel = rel + 4 + signed(w1 >> 5 & 0x7ffff, 19) * 4
            if 0 <= site_rel <= seg.size - 16:
                s0, s1, s2 = struct.unpack_from('<3I', data, seg.off + site_rel)
                if s0 == 0xf9406a68 and s1 == 0xf9428d08 and s2 & 0xff00001f == 0xb4000008:
                    joins = []
                    for pos in range(seg.off + site_rel, min(seg.off + seg.size - 16, seg.off + site_rel + 0x300), 4):
                        j0, j1, j2, j3 = struct.unpack_from('<4I', data, pos)
                        if j0 == 0xb90027e8 and j1 == 0x32120509 and j2 == 0x7100011f and j3 == 0x1a8903f4:
                            joins.append(pos - seg.off)
                    _need(len(joins) == 1, f'expected one apfs mount join site, got {len(joins)}')
                    mount_sites.append((site_rel, joins[0]))

    _need(len(mov_sites) == 2, f'expected two apfs_is_md override sites, got {len(mov_sites)}')
    _need(len(mount_sites) == 1, f'expected one apfs mount bypass site, got {len(mount_sites)}')
    return is_md_rel, tuple(mov_sites), mount_sites[0]


def _locate_cred_mgr(image):
    cm = image.embedded(CRED_MGR)
    seg, text = cm.segments['__TEXT_EXEC'], cm.segments['__TEXT']
    data = image.data
    has_locker = _find_string(image, text, b'isLockerAvailable') is not None
    sites = []
    for off in range(seg.off, seg.off + seg.size - 8, 4):
        w0, w1 = struct.unpack_from('<2I', data, off)
        if _mov_imm_w(w0) == (0, 7) and w1 >> 26 == 0x25:
            pc = seg.vm + (off + 4 - seg.off)
            target = branch_target(pc, w1)
            if seg.vm <= target < seg.vm + seg.size:
                sites.append((off + 4 - seg.off, target - seg.vm))
    if not has_locker:
        _need(not sites, 'unexpected SEP locker query without isLockerAvailable')
        return 'absent', ()
    _need(sites, 'isLockerAvailable string present without property-7 queries')
    _need(len({tgt for _, tgt in sites}) == 1, 'multiple SEP property-7 query helpers')
    if len(sites) == 1:
        # iOS 13.4+: standalone isLockerAvailable() helper; return 0 at prologue.
        fn = _func_start(data, seg.off, seg.off + sites[0][0])
        _need(fn is not None, 'isLockerAvailable prologue not found')
        end = _func_end(data, seg.off + seg.size, fn)
        _need(end - fn <= 0x70 and struct.unpack_from('<2I', data, fn) == (0xd10083ff, 0xa9017bfd),
              'unexpected isLockerAvailable function layout')
        return 'function', (fn - seg.off,)
    # iOS 13.2-13.3: inlined getSEPProperty(7, ...) calls; replace BL with mov w0, #1 (error -> unavailable).
    return 'inline', tuple(sites)


def discover(source):
    image = MachO(source.read_bytes())
    bundles = {k['CFBundleIdentifier'] for k in image.kexts}
    _need(set(REQUIRED) <= bundles, 'required SEP/APFS providers are missing from source')
    rpc_targets, rpc_calls, direct, epilogue, persona_skip = _locate_keystore(image)
    is_md_rel, apfs_movs, apfs_mount = _locate_apfs(image)
    cred_mode, cred_sites = _locate_cred_mgr(image)
    return dict(rpc_targets=rpc_targets, rpc_calls=rpc_calls, direct=direct, epilogue=epilogue,
                persona_skip=persona_skip,
                is_md_rel=is_md_rel, apfs_movs=apfs_movs, apfs_mount=apfs_mount,
                cred_mode=cred_mode, cred_sites=cred_sites)


def layout(kernel, images, plan):
    _need(set(REQUIRED) <= images.keys(), 'required SEP/APFS providers are missing from linked image')
    ks_seg = next(s for s in images[KEYSTORE].segments if s['name'] == '__TEXT_EXEC')
    apfs_seg = next(s for s in images[APFS].segments if s['name'] == '__TEXT_EXEC')
    cm_seg = next(s for s in images[CRED_MGR].segments if s['name'] == '__TEXT_EXEC')

    cave = armv8.align(ks_seg['vm'] + ks_seg['vmsize'], 16)
    envelope = next(s for s in kernel.segments if s['name'] == '__PLK_TEXT_EXEC')
    boundary = min([s['vm'] for im in images.values() for s in im.segments
                    if s['vmsize'] and s['vm'] >= cave]
                   + [envelope['vm'] + envelope['size']])
    tag = MARKER + RECEIPT
    _need(cave + len(ADAPTER_TEMPLATE) + len(tag) <= boundary and kernel.executable(cave),
          'no unclaimed executable padding for RPC adapters')

    body = bytearray(ADAPTER_TEMPLATE)
    for bl_off, legacy_rel in plan['rpc_targets'].items():
        struct.pack_into('<I', body, bl_off, branch(cave + bl_off, ks_seg['vm'] + legacy_rel,
                                                    link=u32(body, bl_off) == 0x94000000))

    changes = []
    ks_vm = ks_seg['vm']
    for site_rel, modern_rel, thunk_off in plan['rpc_calls']:
        addr = ks_vm + site_rel
        changes.append(dict(owner=KEYSTORE, address=addr, offset=kernel.offset(addr, 4),
                            before=words(branch(addr, ks_vm + modern_rel, link=True)),
                            after=words(branch(addr, cave + thunk_off, link=True))))
    site, modern, legacy = plan['direct']
    addr = ks_vm + site
    changes.append(dict(owner=KEYSTORE, address=addr, offset=kernel.offset(addr, 4),
                        before=words(branch(addr, ks_vm + modern, link=True)),
                        after=words(branch(addr, ks_vm + legacy, link=True))))
    site, before = plan['epilogue']
    addr = ks_vm + site
    changes.append(dict(owner=KEYSTORE, address=addr, offset=kernel.offset(addr, 8),
                        before=before, after=words(0x52800000, 0xd503201f)))
    skip_rel, skip_target_rel = plan['persona_skip']
    skip_addr = ks_vm + skip_rel
    changes.append(dict(owner=KEYSTORE, address=skip_addr, offset=kernel.offset(skip_addr, 4),
                        before=words(branch(skip_addr, ks_vm + skip_target_rel, cond=0)),
                        after=words(branch(skip_addr, ks_vm + skip_target_rel))))

    apfs_vm = apfs_seg['vm']
    is_md_va = apfs_vm + plan['is_md_rel']
    for site_rel in plan['apfs_movs']:
        addr = apfs_vm + site_rel
        changes.append(dict(owner=APFS, address=addr, offset=kernel.offset(addr, 4),
                            before=words(branch(addr, is_md_va, link=True)),
                            after=words(0x52800020)))  # mov w0, #1
    mount_rel, join_rel = plan['apfs_mount']
    mount_addr = apfs_vm + mount_rel
    changes.append(dict(owner=APFS, address=mount_addr, offset=kernel.offset(mount_addr, 8),
                        before=words(0xf9406a68, 0xf9428d08),
                        after=words(0x52800008, branch(mount_addr + 4, apfs_vm + join_rel))))

    cm_vm = cm_seg['vm']
    if plan['cred_mode'] == 'function':
        addr = cm_vm + plan['cred_sites'][0]
        changes.append(dict(owner=CRED_MGR, address=addr, offset=kernel.offset(addr, 8),
                            before=words(0xd10083ff, 0xa9017bfd),
                            after=words(0x52800000, 0xd65f03c0)))  # mov w0, #0; ret
    elif plan['cred_mode'] == 'inline':
        for site_rel, helper_rel in plan['cred_sites']:
            addr = cm_vm + site_rel
            changes.append(dict(owner=CRED_MGR, address=addr, offset=kernel.offset(addr, 4),
                                before=words(branch(addr, cm_vm + helper_rel, link=True)),
                                after=words(0x52800020)))  # mov w0, #1

    return changes, cave, bytes(body) + tag


def audit(data, kernel, images, source, *, required=False, plan=None):
    if MARKER not in data:
        _need(not required, 'compatibility adapters are missing')
        return {'applied': False}
    _need(data.count(MARKER) == 1, 'duplicate compatibility marker')
    plan = plan if plan is not None else discover(source)
    changes, cave, body = layout(kernel, images, plan)
    code_len = len(ADAPTER_TEMPLATE)
    offset = kernel.offset(cave, len(body))
    _need(data[offset:offset + len(body) - len(RECEIPT)] == body[:-len(RECEIPT)],
          'RPC adapters differ from regenerated code')
    for change in changes:
        off = change['offset']
        _need(data[off:off + len(change['after'])] == change['after'],
              f"patch mismatch at {change['address']:#x}")
    decoder = armv8.Decoder()
    _need(all(decoder.decode(word[0]) for word in struct.iter_unpack('<I', body[:code_len])),
          'RPC adapters contain unsupported instructions')
    return dict(applied=True, dynamic=True, cred_locker_mode=plan['cred_mode'],
                patch_count=len(changes), adapter_address=hex(cave), adapter_bytes=code_len,
                providers=sorted(REQUIRED))


def stock_context(data):
    # Stock split segments use outer VM mappings. KPI pseudo-images have no kmod.
    from types import SimpleNamespace
    from project.analysis.verify_kernelcache import Image

    stock = MachO(data)
    images = {}
    for record in stock.kexts:
        if record.get('_PrelinkKmodInfo'):
            name = record['CFBundleIdentifier']
            images[name] = SimpleNamespace(segments=[vars(seg) for seg in stock.embedded(name).segments.values()])
    return data, Image(data), images


def apply(path, source):
    plan = discover(source)
    data = path.read_bytes()
    data, kernel, images = stock_context(data) if data == source.read_bytes() else armv8.context(path)
    _need(MARKER not in data, 'image is already patched')
    changes, cave, body = layout(kernel, images, plan)
    result = bytearray(data)
    offset = kernel.offset(cave, len(body))
    _need(not any(data[offset:offset + len(body)]), 'adapter padding is not zero')
    for change in changes:
        off = change['offset']
        _need(data[off:off + len(change['before'])] == change['before'],
              f"unexpected original bytes at {change['address']:#x}")
        result[off:off + len(change['after'])] = change['after']
    result[offset:offset + len(body)] = body
    report = audit(result, kernel, images, source, required=True, plan=plan)
    path.write_bytes(result)
    return report
