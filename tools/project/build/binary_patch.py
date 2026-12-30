"""Rehash fixed-size Mach-O edits while retaining native signature layouts.

Keep original CodeDirectory layouts and drop the stale Apple CMS. Rehash the
entitlements special slot when the caller supplies a native compatibility edit.
Modified CodeDirectory hashes must be added to the future kernel boot trustcache.
"""
import hashlib,plistlib,struct
from pathlib import Path

ALGORITHMS={1:'sha1',2:'sha256',3:'sha256',4:'sha384'}

def der_entitlements(value, *, modern=False) -> bytes:
    """Encode the plist types used by project entitlements as DER.

    iOS 16 wraps a key-sorted dictionary in an application-tagged versioned
    container. Older signatures use a SET sorted by encoded entry.
    """
    def item(tag, payload):
        size = len(payload)
        length = bytes([size]) if size < 128 else size.to_bytes((size.bit_length() + 7) // 8, 'big')
        if size >= 128:
            length = bytes([0x80 | len(length)]) + length
        return bytes([tag]) + length + payload

    def encode(v):
        if isinstance(v, bool):
            return item(1, bytes([255 if modern and v else int(v)]))
        if isinstance(v, int):
            bits = (v if v >= 0 else ~v).bit_length()
            return item(2, v.to_bytes(bits // 8 + 1, 'big', signed=True))
        if isinstance(v, str):
            return item(12, v.encode())
        if isinstance(v, list):
            return item(48, b''.join(map(encode, v)))
        if isinstance(v, dict):
            entries = [item(48, encode(k) + encode(v[k])) for k in sorted(v)]
            return item(0xb0, b''.join(entries)) if modern else item(49, b''.join(sorted(entries)))
        raise TypeError(type(v).__name__)

    return item(0x70, encode(1) + encode(value)) if modern else encode(value)


def signature_location(data):
 if data[:4]!=b'\xcf\xfa\xed\xfe':raise ValueError('expected thin arm64 Mach-O')
 pos=32
 for _ in range(struct.unpack_from('<I',data,16)[0]):
  cmd,size=struct.unpack_from('<II',data,pos)
  if cmd==0x1d:return struct.unpack_from('<II',data,pos+8)
  pos+=size
 raise ValueError('no embedded signature')

def sign(path, update_entitlements=None, *, page_shift=None):
 path=Path(path);data=bytearray(path.read_bytes());offset,capacity=signature_location(data)
 if page_shift is not None:
  from project.build.signing import resign_macho_page_size
  if update_entitlements is not None:
   values=plistlib.loads(extract_entitlements_xml(data))
   update_entitlements(values)
   data=_der_signature(data,plistlib.dumps(values,sort_keys=False),modern=True)
   update_entitlements=None
  offset,capacity=signature_location(data)
  first=struct.unpack_from('>I',data,offset+16)[0]
  if data[offset+first+39]!=page_shift:
   data=bytearray(resign_macho_page_size(data,page_shift))
   offset,capacity=signature_location(data)
 magic,length,count=struct.unpack_from('>III',data,offset)
 if magic!=0xfade0cc0:raise ValueError('not a signature superblob')
 blobs=[];hashes=[]
 for i in range(count):
  slot,relative=struct.unpack_from('>II',data,offset+12+i*8)
  size,=struct.unpack_from('>I',data,offset+relative+4)
  if slot==0x10000:continue
  blobs.append((slot,bytearray(data[offset+relative:offset+relative+size])))
 entitlements_blob=None
 if update_entitlements is not None:
  slot_index=next(i for i,(slot,_) in enumerate(blobs) if slot==5)
  entitlements=plistlib.loads(blobs[slot_index][1][8:])
  update_entitlements(entitlements)
  xml=plistlib.dumps(entitlements,sort_keys=False)
  entitlements_blob=struct.pack('>II',0xfade7171,len(xml)+8)+xml
  blobs[slot_index]=(5,entitlements_blob)
 for slot,b in blobs:
  magic=struct.unpack_from('>I',b)[0]
  if magic==0xfade0c02:
   flags,hash_offset,identifier,n_special,n_code,limit=struct.unpack_from('>6I',b,12)
   hash_size,kind,platform,page=b[36:40]
   if limit>offset:raise ValueError('code limit overlaps signature')
   if n_code!=(limit+(1<<page)-1)//(1<<page):raise ValueError('unexpected code slot count')
   struct.pack_into('>I',b,12,flags|2)
   if entitlements_blob is not None:
    digest=hashlib.new(ALGORITHMS[kind],entitlements_blob).digest()[:hash_size]
    b[hash_offset-5*hash_size:hash_offset-4*hash_size]=digest
   for n in range(n_code):
    digest=hashlib.new(ALGORITHMS[kind],data[n*(1<<page):min((n+1)*(1<<page),limit)]).digest()[:hash_size]
    b[hash_offset+n*hash_size:hash_offset+(n+1)*hash_size]=digest
   hashes.append(dict(slot=slot,type=kind,cdhash=hashlib.new(ALGORITHMS[kind],b).digest()[:20].hex()))
 cursor=12+8*len(blobs);index=bytearray();payload=bytearray()
 for slot,b in blobs:
  index+=struct.pack('>II',slot,cursor);payload+=b;cursor+=len(b)
 packed=struct.pack('>III',0xfade0cc0,cursor,len(blobs))+index+payload
 if len(packed)>capacity:raise ValueError('signature cannot fit')
 data[offset:offset+capacity]=packed+bytes(capacity-len(packed));path.write_bytes(data)
 return hashes

def verify(path):
    """Read the embedded signature header for existing diagnostics."""
    data = Path(path).read_bytes()
    offset, capacity = signature_location(data)
    magic, length, _ = struct.unpack_from('>III', data, offset)
    if magic != 0xfade0cc0 or length > capacity:
        raise ValueError('Invalid signature superblob')
    return True


def extract_entitlements_xml(data: bytes) -> bytes:
    """Return the raw XML entitlements payload (slot 5) from an embedded Mach-O signature."""
    offset, _ = signature_location(data)
    _, _, count = struct.unpack_from('>III', data, offset)
    for index in range(count):
        slot, relative = struct.unpack_from('>II', data, offset + 12 + index * 8)
        if slot == 5:
            start = offset + relative
            _, size = struct.unpack_from('>II', data, start)
            return data[start + 8:start + size]
    raise ValueError('Mach-O signature does not contain XML entitlements')


def _der_signature(data, entitlements_xml, *, modern):
    from project.dyld.image import LC_CODE_SIGNATURE, LC_SEGMENT_64, align, commands

    offset, capacity = signature_location(data)
    magic, _, count = struct.unpack_from('>III', data, offset)
    blobs = {}
    for index in range(count):
        slot, relative = struct.unpack_from('>II', data, offset + 12 + index * 8)
        start = offset + relative
        _, size = struct.unpack_from('>II', data, start)
        if slot != 0x10000:
            blobs[slot] = bytearray(data[start:start + size])

    xml_bytes = entitlements_xml if entitlements_xml is not None else bytes(blobs[5][8:])
    xml_blob = struct.pack('>II', 0xfade7171, len(xml_bytes) + 8) + xml_bytes
    encoded = der_entitlements(plistlib.loads(xml_bytes), modern=modern)
    der_blob = struct.pack('>II', 0xfade7172, len(encoded) + 8) + encoded
    blobs[5] = bytearray(xml_blob)
    blobs[7] = bytearray(der_blob)

    for blob in blobs.values():
        if struct.unpack_from('>I', blob)[0] != 0xfade0c02:
            continue
        hash_offset, _, special_count = struct.unpack_from('>III', blob, 16)
        width, kind = blob[36:38]
        growth = max(0, 7 - special_count) * width
        if growth:
            special_start = hash_offset - special_count * width
            blob[special_start:special_start] = bytes(growth)
            hash_offset += growth
            struct.pack_into('>I', blob, 4, len(blob))
            struct.pack_into('>I', blob, 16, hash_offset)
            struct.pack_into('>I', blob, 24, max(7, special_count))
        alg = ALGORITHMS[kind]
        blob[hash_offset - 5 * width:hash_offset - 4 * width] = hashlib.new(alg, xml_blob).digest()[:width]
        blob[hash_offset - 7 * width:hash_offset - 6 * width] = hashlib.new(alg, der_blob).digest()[:width]

    ordered = sorted(blobs.items())
    cursor = 12 + 8 * len(ordered)
    index_bytes = bytearray()
    for slot, blob in ordered:
        index_bytes.extend(struct.pack('>II', slot, cursor))
        cursor += len(blob)
    signature = struct.pack('>III', magic, cursor, len(ordered)) + index_bytes + b''.join(b for _, b in ordered)
    new_capacity = align(len(signature), 16)
    for pos, command, _ in commands(data):
        if command == LC_CODE_SIGNATURE:
            struct.pack_into('<I', data, pos + 12, new_capacity)
        elif command == LC_SEGMENT_64 and data[pos + 8:pos + 24].rstrip(b'\0') == b'__LINKEDIT':
            vm_size, file_offset = struct.unpack_from('<QQ', data, pos + 32)
            file_size = offset + new_capacity - file_offset
            struct.pack_into('<Q', data, pos + 48, file_size)
            struct.pack_into('<Q', data, pos + 32, max(vm_size, align(file_size, 16384)))
    data[offset:offset + capacity] = signature.ljust(new_capacity, b'\0')
    return data


def resign_der_entitlements(path: Path, entitlements_xml: bytes | None = None, *, modern=None) -> bytes:
    """Keep the XML and DER slots synchronized for the selected OS."""
    if modern is None:
        from project.build.context import RELEASE
        modern = RELEASE['major'] >= 16
    path = Path(path)
    path.write_bytes(_der_signature(bytearray(path.read_bytes()), entitlements_xml, modern=modern))
    sign(path, page_shift=12 if modern else None)
    verify(path)
    return path.read_bytes()


def patch_bytes(data, edit, offset=None, *, bounds=None):
    before = bytes.fromhex(edit['before'])
    after = bytes.fromhex(edit['after'])
    if bounds is not None or offset is None:
        start, end = bounds or (0, len(data))
        offset = data.find(before, start, end)
        if offset < 0 or data.find(before, offset + 1, end) >= 0:
            raise ValueError(f"Expected one byte match for {edit.get('section', 'image')}")
    if len(before) != len(after) or data[offset:offset + len(before)] != before:
        raise ValueError(f'Binary patch mismatch at {offset:#x}')
    return offset, after


def section_bounds(sections, section):
    segment, name = section.split('/')
    for candidate in sections:
        if (candidate['segment'], candidate['name']) == (segment, name):
            return candidate['file'], candidate['file'] + candidate['size']
    raise ValueError(f'Mach-O section is absent: {section}')


def append_dylib(data, name, sections):
    from project.dyld.image import align

    count, length = struct.unpack_from('<II', data, 16)
    start = 32 + length
    path = name.encode() + b'\0'
    size = align(24 + len(path), 8)
    first_section = min(section['file'] for section in sections if section['file'])
    if start + size > first_section or any(data[start:start + size]):
        raise ValueError('No padding for an appended Mach-O load command')
    command = struct.pack('<6I', 0xc, size, 24, 0, 0, 0) + path
    data[start:start + size] = command.ljust(size, b'\0')
    struct.pack_into('<II', data, 16, count + 1, length + size)


def _decode_w_imm(word: int, reg: int) -> int | None:
    if (word & 0xffe0001f) == (0x52800000 | reg):
        return (word >> 5) & 0xffff
    if (word & 0xff8003ff) == (0x320003e0 | reg):
        immr = (word >> 16) & 0x3f
        imms = (word >> 10) & 0x3f
        length = 5
        while length > 0 and not ((~imms) & (1 << length)):
            length -= 1
        esize = 1 << length
        s = imms & (esize - 1)
        r = immr & (esize - 1)
        welem = (1 << (s + 1)) - 1
        ror = ((welem >> r) | (welem << (esize - r))) & ((1 << esize) - 1)
        val = 0
        for shift in range(0, 32, esize):
            val |= ror << shift
        return val
    return None


def _string_xrefs(image, text: dict, needle: bytes) -> list[int]:
    from project.abi.core import adrp_target

    pos = image.data.find(needle)
    if pos < 0:
        raise ValueError(f'string not found in image: {needle!r}')
    va = image.address(pos)
    page, pg_off = va & ~0xfff, va & 0xfff
    raw = image.read(text['vm'], text['size'])
    hits = []
    for index in range(0, len(raw) - 4, 4):
        i1 = struct.unpack_from('<I', raw, index)[0]
        if (i1 & 0x9f000000) != 0x90000000:
            continue
        pc = text['vm'] + index
        if adrp_target(pc, i1) != page:
            continue
        i2 = struct.unpack_from('<I', raw, index + 4)[0]
        if (i2 & 0xffc00000) == 0x91000000 and ((i2 >> 10) & 0xfff) == pg_off and ((i2 >> 5) & 0x1f) == (i1 & 0x1f):
            hits.append(pc)
    return hits


def resolve_bluetoothd_chip_fallback(data: bytes, target_chip: str = 'BCM_43430') -> list[tuple[int, bytes]]:
    """Dynamically redirect bluetoothd's unknown-device fallback to target_chip's own alloc block."""
    from project.abi.core import adrp_target, branch_target
    from project.build.macho_locations import Image
    from project.dyld.image import function_starts, stub_symbols

    image = Image(data)
    text = image.section('__TEXT/__text')
    starts = sorted(function_starts(data))

    chip_xrefs = _string_xrefs(image, text, target_chip.encode() + b'\0')
    if len(chip_xrefs) != 1:
        raise ValueError(f'expected one xref to {target_chip}, found {len(chip_xrefs)}')
    chip_case_pc = chip_xrefs[0]
    str_fn = max(s for s in starts if s <= chip_case_pc)

    max_enum = tbl_va = jt_base = entry_size = None
    adrp_pages = {}
    for pc in range(str_fn, min(str_fn + 0x80, chip_case_pc), 4):
        w = image.word(pc)
        if (w & 0xffc003ff) == 0x7100003f:  # cmp w1, #imm12
            imm = (w >> 10) & 0xfff
            if imm < 0x100:
                max_enum = imm
        elif (w & 0x9f000000) == 0x90000000:  # adrp xD, page
            adrp_pages[w & 0x1f] = adrp_target(pc, w)
        elif (w & 0xffc00000) == 0x91000000:  # add xD, xN, #imm12
            rn = (w >> 5) & 0x1f
            if rn in adrp_pages:
                adrp_pages[w & 0x1f] = adrp_pages[rn] + ((w >> 10) & 0xfff)
        elif (w & 0x9f000000) == 0x10000000:  # adr xD, target
            disp = ((w >> 5) & 0x7ffff) << 2 | ((w >> 29) & 3)
            if disp & 0x100000:
                disp -= 0x200000
            jt_base = pc + disp
            adrp_pages[w & 0x1f] = jt_base
        elif (w & 0xffe0ec00) == 0x38606800:  # ldrb wT, [xN, xM]
            tbl_va = adrp_pages.get((w >> 5) & 0x1f)
            entry_size = 1
        elif (w & 0xffe0ec00) == 0x78606800:  # ldrh wT, [xN, xM, lsl #1]
            tbl_va = adrp_pages.get((w >> 5) & 0x1f)
            entry_size = 2
        elif (w & 0xffe0ec00) == 0xb8a06800:  # ldrsw xT, [xN, xM, lsl #2]
            tbl_va = adrp_pages.get((w >> 5) & 0x1f)
            entry_size = 4
    if None in (max_enum, tbl_va, jt_base, entry_size):
        raise ValueError(f'could not parse chipTypeToString jump table for {target_chip}')
    tbl = image.read(tbl_va, (max_enum + 1) * entry_size)
    if entry_size == 4:
        enum_matches = [
            e for e in range(max_enum + 1)
            if jt_base + struct.unpack_from('<i', tbl, e * 4)[0] == chip_case_pc
        ]
    else:
        fmt = '<B' if entry_size == 1 else '<H'
        enum_matches = [
            e for e in range(max_enum + 1)
            if jt_base + (struct.unpack_from(fmt, tbl, e * entry_size)[0] << 2) == chip_case_pc
        ]
    if len(enum_matches) != 1:
        raise ValueError(f'expected one enum for {target_chip}, found {enum_matches}')
    chip_enum = enum_matches[0]

    bt_chip_xrefs = _string_xrefs(image, text, b'BT_CHIP\0')
    if len(bt_chip_xrefs) != 1:
        raise ValueError(f'expected one xref to BT_CHIP, found {len(bt_chip_xrefs)}')
    fn_start = max(s for s in starts if s <= bt_chip_xrefs[0])
    fn_end = min(s for s in starts if s > fn_start)

    mg_one_of, = (pc for pc, sym in stub_symbols(data).items() if sym == '_MGIsDeviceOneOfType')
    branches = []
    for pc in range(fn_start, fn_end - 28, 4):
        w = image.word(pc)
        if (w & 0xfc000000) != 0x94000000 or branch_target(pc, w) != mg_one_of:
            continue
        cbz = image.word(pc + 4)
        if (cbz & 0xff00001f) != 0x34000000:
            raise ValueError(f'expected cbz w0 after MGIsDeviceOneOfType at {pc + 4:#x}')
        disp19 = (cbz >> 5) & 0x7ffff
        if disp19 & 0x40000:
            disp19 -= 0x80000
        miss_pc = pc + 4 + (disp19 << 2)
        alloc_pc = pc + 8
        w0 = image.word(alloc_pc)
        call_pc = alloc_pc + 4
        # iOS 17 loads x1 with one MOVZ and three MOVKs before allocation.
        if tuple(image.word(call_pc + i * 4) & 0xffe0001f for i in range(4)) == (
                0xd2800001, 0xf2a00001, 0xf2c00001, 0xf2e00001):
            call_pc += 16
        w1, w2, w3, w4, w5 = (image.word(call_pc + 4 * i) for i in range(5))
        if _decode_w_imm(w0, 0) is None or (w1 & 0xfc000000) != 0x94000000 or (w4 & 0xfc000000) != 0x94000000:
            raise ValueError(f'unexpected controller alloc sequence at {alloc_pc:#x}')
        if (w2 & 0xffffffe0) == 0xaa0003e0 and _decode_w_imm(w3, 1) is not None:
            obj_reg, ev = w2 & 0x1f, _decode_w_imm(w3, 1)
        elif (w3 & 0xffffffe0) == 0xaa0003e0 and _decode_w_imm(w2, 1) is not None:
            obj_reg, ev = w3 & 0x1f, _decode_w_imm(w2, 1)
        else:
            raise ValueError(f'unexpected controller ctor args at {alloc_pc:#x}')
        store_pc = branch_target(call_pc + 16, w5) if (w5 & 0xfc000000) == 0x14000000 else call_pc + 16
        ws = image.word(store_pc)
        if (ws & 0xffc00000) != 0xf9000000 or (ws & 0x1f) != obj_reg:
            raise ValueError(f'expected singleton store at {store_pc:#x}')
        branches.append(dict(pc=alloc_pc, chip_enum=ev, base_reg=(ws >> 5) & 0x1f, miss_pc=miss_pc))

    target_blocks = [b for b in branches if b['chip_enum'] == chip_enum]
    if len(target_blocks) != 1:
        raise ValueError(f'expected one controller branch for {target_chip} ({chip_enum}), found {len(target_blocks)}')
    target_block = target_blocks[0]
    last_branch = branches[-1]
    fallback_pc = last_branch['miss_pc']
    if any(b['pc'] == fallback_pc for b in branches):
        raise ValueError(f'fallback {fallback_pc:#x} resolved to an active branch')

    insns = []
    cur_pc = fallback_pc
    if last_branch['base_reg'] != target_block['base_reg']:
        insns.append(0xaa0003e0 | (last_branch['base_reg'] << 16) | target_block['base_reg'])
        cur_pc += 4
    insns.append(0x14000000 | (((target_block['pc'] - cur_pc) // 4) & 0x3ffffff))
    return [(image.offset(fallback_pc), b''.join(struct.pack('<I', x) for x in insns))]


def _cfstring_xrefs(image, text: dict, needle: bytes) -> list[int]:
    from project.abi.core import adrp_target

    pos = image.data.find(needle)
    if pos < 0:
        return []
    va = image.address(pos)
    cstr_len = len(needle.rstrip(b'\0'))
    cf_vas = set()
    for sec_name in ('__DATA_CONST/__cfstring', '__DATA/__cfstring'):
        try:
            cf = image.section(sec_name)
        except StopIteration:
            continue
        cfraw = image.read(cf['vm'], cf['size'])
        for i in range(0, len(cfraw) - 31, 32):
            ptr, length = struct.unpack_from('<QQ', cfraw, i + 16)
            if length == cstr_len and (ptr == va or (ptr & 0xffffffff) in (va & 0xffffffff, pos)):
                cf_vas.add(cf['vm'] + i)
    if not cf_vas:
        return []
    raw = image.read(text['vm'], text['size'])
    hits = []
    for index in range(0, len(raw) - 4, 4):
        i1 = struct.unpack_from('<I', raw, index)[0]
        if (i1 & 0x9f000000) != 0x90000000:
            continue
        pc = text['vm'] + index
        page = adrp_target(pc, i1)
        i2 = struct.unpack_from('<I', raw, index + 4)[0]
        if (i2 & 0xffc00000) == 0x91000000 and ((i2 >> 5) & 0x1f) == (i1 & 0x1f):
            target = page + ((i2 >> 10) & 0xfff)
            if target in cf_vas:
                hits.append(pc)
    return hits


def _encode_branch(pc: int, target: int, *, link: bool = False) -> bytes:
    delta = target - pc
    if delta % 4 or not -(1 << 27) <= delta < (1 << 27):
        raise ValueError(f'branch out of range: {pc:#x} -> {target:#x}')
    return struct.pack('<I', (0x94000000 if link else 0x14000000) | ((delta >> 2) & 0x3ffffff))


def resolve_mobileactivation_legacy_uik(data: bytes) -> list[tuple[int, bytes]] | None:
    """Dynamically redirect mobileactivationd's UIK lookup to the legacy-SEP SEA helper.

    Returns None when the image does not import _SecKeyCopySystemKey (e.g. iOS 13/14).
    Supports both the iOS 15 copy_uik(BOOL committed, BOOL *is_legacy, NSError **error)
    ABI and the iOS 16+ copy_uik(uint32_t keyType, NSData **pubKey, NSError **error)
    + security_committed_uik_is_legacy(NSError **error) split ABI.
    """
    from project.abi.core import branch_target
    from project.build.macho_locations import Image
    from project.dyld.image import function_starts, stub_symbols

    stubs = stub_symbols(data)
    sck_stubs = [pc for pc, sym in stubs.items() if sym == '_SecKeyCopySystemKey']
    if not sck_stubs:
        return None
    if len(sck_stubs) != 1:
        raise ValueError(f'expected one _SecKeyCopySystemKey stub, found {len(sck_stubs)}')
    sck_stub = sck_stubs[0]
    if not any(sym == '_IOConnectCallMethod' for sym in stubs.values()):
        raise ValueError('mobileactivationd does not import _IOConnectCallMethod')

    image = Image(data)
    text = image.section('__TEXT/__text')
    starts = sorted(function_starts(data))

    def fn_bounds(pc: int) -> tuple[int, int]:
        start = max(s for s in starts if s <= pc)
        end = next((s for s in starts if s > start), text['vm'] + text['size'])
        return start, end

    def calls_in(start: int, end: int, target: int) -> list[int]:
        raw = image.read(start, end - start)
        found = []
        for off in range(0, len(raw), 4):
            w = struct.unpack_from('<I', raw, off)[0]
            if (w & 0xfc000000) == 0x94000000 and branch_target(start + off, w) == target:
                found.append(start + off)
        return found

    uik_xrefs = _cfstring_xrefs(image, text, b'Failed to query UIK.\0')
    candidates = {}
    for pc in uik_xrefs:
        start, end = fn_bounds(pc)
        sck_calls = calls_in(start, end, sck_stub)
        if sck_calls:
            candidates[start] = (end, sck_calls)
    if len(candidates) != 1:
        raise ValueError(f'expected one copy_uik function, found {len(candidates)}')
    (copy_start, (copy_end, sck_calls)), = candidates.items()
    copy_words = [image.word(pc) for pc in range(copy_start, copy_end, 4)]

    # ABI A (iOS 15): copy_uik(BOOL committed, BOOL *is_legacy, NSError **error)
    # Checks cmp w0, #0 and clears *is_legacy (strb wzr, [xN]) before bl _SecKeyCopySystemKey.
    has_cmp_w0_zero = 0x7100001f in copy_words[:32]
    has_clear_legacy = any(
        any((image.word(pc) & 0xffc0001f) == 0x3900001f for pc in range(max(copy_start, call - 32), call, 4))
        for call in sck_calls
    )
    if has_cmp_w0_zero and has_clear_legacy:
        # orr w0, w0, #0x40000000 ; b _SecKeyCopySystemKey
        patch = struct.pack('<I', 0x32020000) + _encode_branch(copy_start + 4, sck_stub)
        return [(image.offset(copy_start), patch)]

    # ABI B (iOS 16+): copy_uik(uint32_t keyType, NSData **pubKey, NSError **error)
    # Checks cmp w0, #2 ; b.ne <sck_block>, then calls security_committed_uik_is_legacy().
    pem_fns = {fn_bounds(pc)[0] for pc in _cfstring_xrefs(image, text, b'Library/uik/uik.pem\0')}
    for idx in range(min(32, len(copy_words) - 1)):
        if copy_words[idx] != 0x7100081f:  # cmp w0, #2
            continue
        bne_pc = copy_start + (idx + 1) * 4
        bne = copy_words[idx + 1]
        if (bne & 0xff00001f) != 0x54000001:  # b.ne
            continue
        disp19 = (bne >> 5) & 0x7ffff
        if disp19 & 0x40000:
            disp19 -= 0x80000
        sck_block = bne_pc + (disp19 << 2)
        if not any(sck_block <= call < sck_block + 32 for call in sck_calls):
            continue
        is_legacy_fn = None
        for probe in range(bne_pc + 4, min(copy_end, bne_pc + 32), 4):
            w = image.word(probe)
            if (w & 0xfc000000) == 0x94000000:
                target = branch_target(probe, w)
                if target in pem_fns and target != copy_start:
                    is_legacy_fn = target
                    break
        if is_legacy_fn is not None:
            return [
                (image.offset(bne_pc), _encode_branch(bne_pc, sck_block)),
                (image.offset(is_legacy_fn), struct.pack('<II', 0x52800020, 0xd65f03c0)),
            ]

    raise ValueError(f'unrecognized copy_uik ABI at {copy_start:#x}')


def build_helper_dylib(spec: dict, output: Path, *, release: dict | None = None) -> dict:
    """Compile a declarative helper dylib for a binary patch profile."""
    import shutil
    import subprocess
    from project import ROOT
    from project.build import context

    rel = release or context.RELEASE
    sdk_ver = str(rel['sdk'])
    sdk_dir = ROOT / 'tools/sdk' / rel['sdk_source']['directory']
    min_ios = f"{rel['major']}.0"
    compiler = shutil.which('clang')
    linker = shutil.which('ld64.lld')
    if not compiler or not linker:
        raise RuntimeError('clang and ld64.lld are required to build binary patch helper dylibs')

    source = ROOT / spec['source']
    install_name = spec['install_path']
    output.parent.mkdir(parents=True, exist_ok=True)
    cmd = [
        compiler,
        f'--target=arm64-apple-ios{min_ios}',
        '-isysroot', str(sdk_dir),
        '-Wall', '-Wextra', '-Werror',
        *spec.get('cflags', []),
        f'--ld-path={linker}',
        f'-Wl,-platform_version,ios,{min_ios},{sdk_ver},-adhoc_codesign',
        '-Wl,-install_name,' + install_name,
        *spec.get('ldflags', []),
        str(source),
        '-o', str(output),
    ]
    subprocess.run(cmd, check=True)
    output.chmod(0o755)
    raw = output.read_bytes()
    from project.dyld.image import commands as macho_commands
    from project.dyld.recover import layout
    if any(kind == 0x80000034 for _, kind, _ in macho_commands(raw)):
        raise ValueError(f'helper dylib unexpectedly contains LC_DYLD_CHAINED_FIXUPS: {output}')
    if struct.unpack_from('<I', raw, 24)[0] & 0x80000000:
        raise ValueError(f'helper dylib unexpectedly sets MH_DYLIB_IN_CACHE: {output}')
    _, secs = layout(raw)
    required = spec.get('section', '__interpose')
    if not any(s['name'] == required and s['size'] > 0 for s in secs):
        raise ValueError(f'helper dylib is missing {required} section: {output}')
    return dict(path=str(output), install_path=install_name, sha256=hashlib.sha256(raw).hexdigest())


def resolve_profile(data, profile):
    from project.dyld.recover import layout

    if profile.get('strategy') == 'motion-providers':
        from project.build.macho_locations import Image
        from project.build.motion import edits
        image = Image(data)
        return profile, [(image.offset(pc), blob) for pc, blob in
                         edits(image.read, image.address(0), image.section('__TEXT/__text'), daemon=True)]
    if profile.get('strategy') == 'bluetoothd_chip_fallback':
        return profile, resolve_bluetoothd_chip_fallback(data, profile.get('target_chip', 'BCM_43430'))
    if profile.get('strategy') == 'mobileactivation_legacy_uik':
        return profile, resolve_mobileactivation_legacy_uik(data)
    if 'anchors' in profile:
        from project.build.macho_locations import resolve_recipe
        return profile, resolve_recipe(data, profile)
    for candidate in profile.get('variants', [profile]):
        patches = candidate['patches']
        sections = layout(data)[1] if any('section' in edit for edit in patches) else []
        try:
            edits = [patch_bytes(data, edit, bounds=section_bounds(sections, edit['section'])
                                 if 'section' in edit else None) for edit in patches]
        except ValueError as error:
            mismatch = error
            continue
        # Match against the unchanged image, then write only the changed span.
        # Neighbouring context windows may overlap without restoring old code.
        changes = []
        for offset, after in edits:
            original = data[offset:offset + len(after)]
            changed = [index for index, (a, b) in enumerate(zip(original, after)) if a != b]
            if changed:
                start, end = changed[0], changed[-1] + 1
                changes.append((offset + start, after[start:end]))
        return {**profile, **candidate}, changes
    raise mismatch


def apply_profile(source: Path, output: Path, profile_path: Path, *,
                  root: Path | None = None, release: dict | None = None) -> dict:
    import json
    from project.dyld.recover import layout

    data = bytearray(source.read_bytes())
    profile, edits = resolve_profile(data, json.loads(profile_path.read_text()))
    if edits is None:
        return dict(profile=str(profile_path), output=str(output), applied=False, patch_count=0)
    dependency = profile.get('append_dylib')
    for offset, after in edits:
        data[offset:offset + len(after)] = after
    if dependency:
        append_dylib(data, dependency, layout(data)[1])
    growth = profile.get('signature_growth', {}).get('bytes',
        profile.get('append_bytes', profile.get('output_size', len(data)) - profile.get('source_size', len(data))))
    if 'signature_growth' in profile:
        from project.dyld.image import commands
        for at, kind, _ in commands(data):
            if kind == 0x1d:
                capacity, = struct.unpack_from('<I', data, at + 12)
                struct.pack_into('<I', data, at + 12, capacity + growth)
            elif kind == 0x19 and data[at + 8:at + 24].rstrip(b'\0') == b'__LINKEDIT':
                length, = struct.unpack_from('<Q', data, at + 48)
                length += growth
                alignment = profile['signature_growth']['alignment']
                struct.pack_into('<Q', data, at + 48, length)
                struct.pack_into('<Q', data, at + 32, (length + alignment - 1) & -alignment)
    data.extend(bytes(growth))
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(data)
    entitlements = profile.get('entitlements')
    def update_entitlements(values):
        for key, additions in entitlements.get('append', {}).items():
            values[key].extend(additions)
        values.update(entitlements.get('set', {}))
    from project.build import context
    hashes = sign(output, update_entitlements=update_entitlements if entitlements else None,
                  page_shift=12 if (release or context.RELEASE)['major'] >= 16 else None)
    output.chmod(0o755)
    helper_result = None
    if 'helper' in profile and root is not None:
        helper_spec = profile['helper']
        helper_out = root / helper_spec['install_path'].lstrip('/')
        helper_result = build_helper_dylib(helper_spec, helper_out, release=release)
    result = dict(profile=str(profile_path), output=str(output), applied=True,
                  sha256=hashlib.sha256(output.read_bytes()).hexdigest(),
                  cdhashes=hashes, patch_count=len(edits) + (2 if dependency else 0))
    if helper_result is not None:
        result['helper'] = helper_result
    return result


def main(argv=None):
 import argparse,json
 parser=argparse.ArgumentParser(description='Apply a userland binary patch profile and rehash its native signature')
 parser.add_argument('--profile',type=Path,required=True)
 parser.add_argument('--input',type=Path,required=True)
 parser.add_argument('--output',type=Path,required=True)
 args=parser.parse_args(argv)
 print(json.dumps(apply_profile(args.input,args.output,args.profile),indent=2))
 return 0


if __name__=='__main__':
 raise SystemExit(main())
