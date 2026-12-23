"""Rehash fixed-size Mach-O edits while retaining native signature layouts.

Keep original CodeDirectory layouts and drop the stale Apple CMS. Rehash the
entitlements special slot when the caller supplies a native compatibility edit.
Modified CodeDirectory hashes must be added to the future kernel boot trustcache.
"""
import hashlib,plistlib,struct
from pathlib import Path

ALGORITHMS={1:'sha1',2:'sha256',3:'sha256',4:'sha384'}

def der_entitlements(value) -> bytes:
    """Encode the plist types used by project entitlements as DER.

    Dictionaries are sorted SETs of key/value SEQUENCEs; arrays are SEQUENCEs.
    This is the legacy DER entitlement format used by iOS 15 and ldid.
    """
    def item(tag, payload):
        size = len(payload)
        length = bytes([size]) if size < 128 else size.to_bytes((size.bit_length() + 7) // 8, 'big')
        if size >= 128:
            length = bytes([0x80 | len(length)]) + length
        return bytes([tag]) + length + payload

    if isinstance(value, bool):
        return item(1, bytes([int(value)]))
    if isinstance(value, str):
        return item(12, value.encode())
    if isinstance(value, list):
        return item(48, b''.join(der_entitlements(v) for v in value))
    if isinstance(value, dict):
        entries = [item(48, der_entitlements(k) + der_entitlements(v)) for k, v in value.items()]
        return item(49, b''.join(sorted(entries)))
    raise TypeError(type(value).__name__)

def signature_location(data):
 if data[:4]!=b'\xcf\xfa\xed\xfe':raise ValueError('expected thin arm64 Mach-O')
 pos=32
 for _ in range(struct.unpack_from('<I',data,16)[0]):
  cmd,size=struct.unpack_from('<II',data,pos)
  if cmd==0x1d:return struct.unpack_from('<II',data,pos+8)
  pos+=size
 raise ValueError('no embedded signature')

def sign(path, update_entitlements=None):
 path=Path(path);data=bytearray(path.read_bytes());offset,capacity=signature_location(data)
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


def resolve_profile(data, profile):
    from project.dyld.recover import layout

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


def apply_profile(source: Path, output: Path, profile_path: Path) -> dict:
    import json
    from project.dyld.recover import layout

    data = bytearray(source.read_bytes())
    profile, edits = resolve_profile(data, json.loads(profile_path.read_text()))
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
    hashes = sign(output, update_entitlements=update_entitlements if entitlements else None)
    output.chmod(0o755)
    return dict(profile=str(profile_path), output=str(output), sha256=hashlib.sha256(output.read_bytes()).hexdigest(),
                cdhashes=hashes, patch_count=len(edits) + (2 if dependency else 0))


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
