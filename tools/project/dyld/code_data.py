"""Distinguish inline words from cache-optimized external ARM64 branches.

Apple dyld StubOptimizer rewrites only split-seg __text -> __stubs BR26
call sites. Their destination is the source stub's lazy-pointer target, or an
optimized stub for the same target. The native stubs retain this declaration
after optimization as ADRP / ADD-or-LDR / BR sequences.

An unchanged branch-shaped word after an unconditional transfer, with no
native code entry or address reference, is not such a relocation when its
native destination belongs to neither the image nor its declared call targets.
This uses cache/Mach-O/ISA structures, without OS, library or offset profiles.

Source: apple-oss-distributions/dyld, dyld-832.7.3,
dyld3/shared-cache/OptimizerBranches.cpp, StubOptimizer::forEachCallSiteToAStub,
optimizeArm64Stubs and optimizeArm64CallSites. No upstream code is copied.
"""
from bisect import bisect_right
import struct

from project.dyld.image import commands
from project.dyld.edit_image import slide_page_pointers
from project.dyld.slide import slide_range


def _signed(value, width):
    return (value ^ (1 << (width-1)))-(1 << (width-1))


def _sections(data, header):
    for at, kind, _ in commands(data, header):
        if kind != 0x19:
            continue
        for index in range(struct.unpack_from('<I', data, at+64)[0]):
            section = at+72+index*80
            address, size = struct.unpack_from('<QQ', data, section+32)
            flags, _, stride = struct.unpack_from('<3I', data, section+64)
            yield address, size, flags, stride


def _executable_regions(data, header):
    return [struct.unpack_from('<QQ',data,at+24)
            for at,kind,_ in commands(data,header)
            if kind==0x19 and struct.unpack_from('<I',data,at+60)[0]&4]


def _inside(address, regions):
    return any(start<=address<start+size for start,size in regions)


def _stub_target(donor, address):
    file = donor.offset(address)
    page, low, branch = struct.unpack_from('<3I',donor.data,file)
    if page&0x9f000000!=0x90000000 or branch&0xfffffc1f!=0xd61f0000:
        return None
    base, destination = page&31,branch>>5&31
    if low&31!=destination or low>>5&31!=base:
        return None
    delta = _signed((page>>5&0x7ffff)<<2 | page>>29&3,21)<<12
    target_page = (address&~4095)+delta
    if low&0xffc00000==0x91000000:
        return target_page+(low>>10&4095)
    if low&0xffc00000==0xf9400000:
        return donor.pointer(target_page+(low>>10&4095)*8)
    return None


def native_stub_targets(donor, header):
    """Return the complete declared target set, or None for other stub forms."""
    targets = set()
    for address,size,flags,stride in _sections(donor.data,header):
        if flags&255!=8:  # S_SYMBOL_STUBS
            continue
        if stride!=12:
            return None
        for stub in range(address,address+size,stride):
            target = _stub_target(donor,stub)
            if target is None:
                return None
            targets.add(target)
    return targets


def _native_entries(audit, header, regions):
    from project.dyld.recover import _function_starts
    donor,data = audit.donor,audit.donor.data
    roots = set(_function_starts(data,header))
    pages = set()
    for address,size,flags,_ in _sections(data,header):
        if not flags&0x80000400:  # PURE_INSTRUCTIONS or SOME_INSTRUCTIONS
            continue
        file = donor.offset(address)
        for offset in range(0,size&~3,4):
            word = struct.unpack_from('<I',data,file+offset)[0]
            pc = address+offset
            if word&0x7c000000==0x14000000:
                roots.add(pc+(_signed(word&0x3ffffff,26)<<2))
            elif word&0x7e000000==0x36000000:
                roots.add(pc+(_signed(word>>5&0x3fff,14)<<2))
            elif word&0x7e000000==0x34000000 or word&0xff000010==0x54000000:
                roots.add(pc+(_signed(word>>5&0x7ffff,19)<<2))
            elif word&0x9f000000 in (0x10000000,0x90000000):
                immediate = _signed((word>>5&0x7ffff)<<2 | word>>29&3,21)
                if word&0x9f000000==0x90000000:
                    pages.add((pc&~4095)+(immediate<<12))
                else:
                    roots.add(pc+immediate)
            elif word&0x3b000000==0x18000000:
                roots.add(pc+(_signed(word>>5&0x7ffff,19)<<2))
    for at,kind,_ in commands(data,header):
        if kind!=2:
            continue
        start,count = struct.unpack_from('<II',data,at+8)
        for index in range(count):
            _,kind,section,_,value = struct.unpack_from('<IBBHQ',data,start+index*16)
            if not kind&0xe0 and kind&0xe==0xe and section:
                roots.add(value)
    # Decode the donor's real slide chains, not reconstructed rebase streams:
    # missing reconstruction records must not turn native pointers into gaps.
    slide,_ = slide_range(data)
    page_size = struct.unpack_from('<I',data,slide+4)[0]
    maps_at,count = struct.unpack_from('<II',data,16)
    rw = next(struct.unpack_from('<3Q2I',data,maps_at+index*32)
              for index in range(count)
              if struct.unpack_from('<I',data,maps_at+index*32+28)[0]==3)
    rw_address,rw_size,_ = rw[:3]
    pointer_pages = set()
    ranges = []
    for address,size,_,_ in _sections(data,header):
        start,end = max(address,rw_address),min(address+size,rw_address+rw_size)
        if start<end:
            ranges.append((donor.offset(start),donor.offset(end-1)+1))
            pointer_pages.update(range((start-rw_address)//page_size,(end-1-rw_address)//page_size+1))
    for page in pointer_pages:
        for file,value in slide_page_pointers(data,page).items():
            if any(start<=file<end for start,end in ranges):
                value &= 0x00ffffffffffffff
                if _inside(value,regions):roots.add(value)
    return roots,pages


def _forwarding_stub(donor,address,images):
    bases = [base for base,_ in images]
    index = bisect_right(bases,address)-1
    if index<0:
        return False,None
    _,header = images[index]
    for start,size,flags,stride in _sections(donor.data,header):
        if flags&255==8 and start<=address<start+size:
            if stride!=12 or (address-start)%stride:
                return True,None
            return True,_stub_target(donor,address)
    return False,None


def unlinked_branch_words(audit,references):
    """Identify unchanged external BR26-shaped words that are not call sites.

    Nonzero legacy branch pools need their own forwarding metadata and remain
    outside this proof. Unknown native stub encodings likewise do not establish
    a complete declaration set. Neither case is selected by OS version.
    """
    donor,data = audit.donor,audit.data
    local = _executable_regions(data,0)
    references = [ref for ref in references if ref[3]=='branch' and not _inside(ref[2],local)]
    if not references:
        return []
    header = donor.offset(donor.images[audit.relative])
    _,pool_count = struct.unpack_from('<II',donor.data,112)
    if pool_count:
        return []
    targets = native_stub_targets(donor,header)
    if targets is None:
        return []
    regions = _executable_regions(donor.data,header)
    roots,pages = _native_entries(audit,header,regions)
    images = sorted((address,donor.offset(address)) for address in set(donor.images.values()))
    result = []
    for file,pc,target,kind in references:
        if kind!='branch':
            continue
        native_pc = audit.old_address(pc)
        if native_pc is None or native_pc in roots or native_pc&~4095 in pages:
            continue
        native_file = donor.offset(native_pc)
        word = struct.unpack_from('<I',data,file)[0]
        native_word = struct.unpack_from('<I',donor.data,native_file)[0]
        if word!=native_word:
            continue
        previous = struct.unpack_from('<I',donor.data,native_file-4)[0]
        if not (previous&0xfc000000==0x14000000 or previous&0xfffffc1f in (0xd61f0000,0xd65f0000)):
            continue
        if data[file-4:file]!=donor.data[native_file-4:native_file]:
            continue
        native_target = native_pc+(_signed(word&0x3ffffff,26)<<2)
        if _inside(native_target,regions) or native_target in targets:
            continue
        forwarding,final = _forwarding_stub(donor,native_target,images)
        if forwarding and (final is None or final in targets):
            continue
        result.append(dict(file=file,source=pc,target=target,kind=kind,
                           donor_site=native_pc,donor_target=native_target,
                           native_stub_targets=len(targets),
                           reason='unchanged terminal-following word outside native entries and declared call targets'))
    return result
