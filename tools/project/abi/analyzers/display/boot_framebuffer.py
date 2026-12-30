"""Selected iOS 13 shared boot framebuffer fields, independently cross checked."""
from pathlib import Path
import struct

from project.abi.core import (
    ProviderImage, branch_target, adrp_target, canonical_moves, match_instructions, resolve,
)


def boot_framebuffer_contract(image: ProviderImage,classes: dict,current: dict,surface: dict) -> dict:
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        if image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.')):
            return boot_framebuffer_typed(image, classes, current, surface)
        return legacy_boot_framebuffer(image,classes,current,surface)
    entry=classes['IOMobileFramebuffer']['slots'][253]
    if entry!=classes['AppleDisplayPipe']['slots'][253]:
        raise ValueError('display ABI: boot consumer is not the common framebuffer initializer')
    w=struct.unpack('<71I',image.read(entry,284))
    fixed={0:0xa9bc5ff8,1:0xa90157f6,2:0xa9024ff4,3:0xa9037bfd,4:0x9100c3fd,5:0xaa0003f3,
        8:0x91030016,9:0xaa1603e0,10:0x52804f01,20:0x7100029f,21:0x7a401aa4,22:0x7a401904,
        48:0xf9001ac0,50:0xb900a6c8,
        62:0xb9400ec8,63:0xb9010668,64:0xb9019a7f,65:0xb9016274,66:0xb9016675,
        67:0xf9008a7f,68:0xb9011a74,69:0xb9011e75,70:0xf902da76}
    args=(0xaa1303e0,0xaa1603e1,0xaa1403e2,0xaa1503e3)
    if (w[56:60] not in (args,args[2:]+args[:2]) or any(w[i]!=value for i,value in fixed.items())
        or w[6]&0xffc003ff!=0xb9400014 or w[7]&0xffc003ff!=0xb9400015
        or w[19]&0xffc003ff!=0x39400268 or w[49]&0xffc003ff!=0xb9400268
        or w[61]&0xffc003ff!=0xf9000276 or w[60]&0xfc000000!=0x94000000):
        raise ValueError('display ABI: common boot surface consumer changed')
    frame=((w[6]>>10)&4095)*4;base=((w[49]>>10)&4095)*4
    if frame!=current['fields']['frame_size'] or ((w[7]>>10)&4095)*4!=frame+4:
        raise ValueError('display ABI: boot and current frame dimensions disagree')
    initialize=resolve(image,branch_target(entry+240,w[60]))
    init=struct.unpack('<12I',image.read(initialize,48))
    if (init[:9]!=(0xd10183ff,0x6d0123e9,0xa9025ff8,0xa90357f6,0xa9044ff4,
                    0xa9057bfd,0x910143fd,0xaa0103f3,0xaa0003f6)
        or init[9]&0xffc003ff!=0xb9400018 or ((init[9]>>10)&4095)*4!=base+4
        or init[10]&0xffc003ff!=0x3900001f or ((init[10]>>10)&4095)!=base+40):
        raise ValueError('display ABI: boot descriptor plane/flag layout changed')
    # Cross check the native producer clearing all 48 bytes, and its stride
    # and base stores. This reads H7 code only to verify common-parent fields;
    # none of its register addresses or hardware operations are imported.
    candidates=[]
    for start,size in image.regions(image.adbe_provider)[0]:
        code=canonical_moves(image.read(start,size))
        address=f'{0x91000260 | base<<10:08x}'
        for prefix in (address+' 3900031f/ffc003ff','38286a7f '+address):
            candidates.extend(match_instructions([(start,code)],prefix+' 52800001 52800602 94000000/fc000000'))
    if len(candidates)!=1:raise ValueError('display ABI: shared boot descriptor clear absent or ambiguous')
    producer=candidates[0]
    index=0x8b180a68 if image.word(producer)==0x38286a7f else 0x8b190a68
    code=canonical_moves(image.read(producer,512))
    def contains(words):return struct.pack('<'+'I'*len(words),*words) in code
    store=lambda offset:0xb9000116|((offset//4)<<10)
    if not contains([index,store(base+16)]) or not contains([index,store(base+32)]):
        raise ValueError('display ABI: shared boot stride/base layout changed')
    # This native flag suppresses an early queued-swap shortcut while an
    # inherited framebuffer is handed over. The same flag is set by producer.
    shortcut=classes['IOMobileFramebuffer']['slots'][274]
    s=struct.unpack('<11I',image.read(shortcut,44))
    if (s[:3]!=(0xa9be4ff4,0xa9017bfd,0x910043fd) or s[3]&0xffc003ff!=0x39400008
        or s[4]!=0x34000088 or s[5]!=0xaa0003f3 or s[6]&0xffc003ff!=0x39400008
        or s[7:]!=(0x340000a8,0x52800000,0xa9417bfd,0xa8c24ff4)):
        raise ValueError('display ABI: inherited framebuffer transition flag guard changed')
    transition=(s[6]>>10)&4095
    if not contains([0x52800028,0x39000268|(transition<<10)]):
        raise ValueError('display ABI: boot producer/consumer transition flag disagreement')
    fields={'descriptor':base,'frame_size':frame,'iboot':(w[19]>>10)&4095,
            'transition':transition,'surface':((w[61]>>10)&4095)*8}
    ranges=[(base,base+48),(frame,frame+8),(fields['iboot'],fields['iboot']+1),
            (transition,transition+1),(fields['surface'],fields['surface']+8)]
    if (surface['fields']['format']['offset']!=164 or len(set(fields.values()))!=len(fields)
        or any(begin<classes['IOService']['instance_size'] or end>classes['IOMobileFramebuffer']['instance_size']
               for begin,end in ranges)):
        raise ValueError('display ABI: boot fields escape the common framebuffer parent')
    root=classes['IOSurfaceRoot'];region=classes['IOSurfaceDeviceMemoryRegion']
    create=resolve(image,branch_target(entry+120,image.word(entry+120)))
    lookup=resolve(image,branch_target(entry+184,image.word(entry+184)))
    allocation=match_instructions([(initialize,image.read(initialize,0x290))],
        '6b0002ff 1a978008 b900ae68 f9401a60 f9400008 f9404108')
    if (region['super']!='IOSurfaceMemoryRegion'
        or create!=root['slots'][171] or lookup!=root['slots'][176]
        or image.word(entry+108)&0xffc003ff!=0xf9400260
        or image.word(entry+160)&0xffc003ff!=0xf9400260
        or len(allocation)!=1):
        raise ValueError('display ABI: boot surface/region factory or allocation size changed')
    label_page=image.word(entry+176);label_add=image.word(entry+180)
    label=adrp_target(entry+176,label_page)+((label_add>>10)&4095)
    if (label_page&0x9f00001f!=0x90000001 or label_add&0xffc003ff!=0x91000021
        or image.read(label,13)!=b'PurpleGfxMem\0'):
        raise ValueError('display ABI: boot surface reserved-region label changed')
    alloc_slot,length_slot=16,22
    allocate=region['slots'][alloc_slot];length=region['slots'][length_slot]
    if (image.word(allocate+0x54)!=0xb900aa88 or image.word(length)&0xffc003ff!=0xf9400000
        or image.word(length+4)!=0xd65f03c0):
        raise ValueError('display ABI: reserved-region allocation output or length changed')
    dictionary,=match_instructions([(lookup,image.read(lookup,116))],
        'f9400260/ffc003ff b4000200 f9400008 f9409d08 aa1403e1 d63f0100')
    reserved={'root_field':((image.word(entry+108)>>10)&4095)*8,
        'cache_field':((image.word(entry+160)>>10)&4095)*8,
        'surface_create':hex(create),'region_lookup':hex(lookup),'region_label':'PurpleGfxMem',
        'region_lookup_base_class':'IOSurfaceMemoryRegion',
        'surface_region_field':48,'surface_descriptor_field':56,
        'surface_allocation_size_field':172,'surface_allocation_offset_field':168,
        'region_allocate_slot':alloc_slot,'region_length_slot':length_slot,'region_allocate':hex(allocate),
        'root_lock_field':((image.word(lookup+24)>>10)&4095)*8,
        'root_dictionary_field':((image.word(dictionary)>>10)&4095)*8,
        'root_pending_count_field':((image.word(lookup+36)>>10)&4095)*4,
        'root_ready_count_field':((image.word(lookup+40)>>10)&4095)*4,
        'region_lock_field':((image.word(allocate+36)>>10)&4095)*8,
        'region_allocator_field':((image.word(allocate+44)>>10)&4095)*8,
        'region_length_field':((image.word(length)>>10)&4095)*8,
        'backing_descriptor_initialized_by_slot_253':False}
    return {'initializer_slot':253,'initializer':hex(entry),'surface_initializer':hex(initialize),
        'fields':fields,'descriptor_bytes':48,'descriptor_words':12,'minimum_accessed_bytes':max(e for _,e in ranges),
        'reserved_region':reserved,
        'evidence':{'native_clear':hex(producer),'shortcut_guard':hex(shortcut)},'private_aliases_added':0}


def legacy_boot_framebuffer(image,classes,current,surface):
    parent=classes['IOMobileFramebufferLegacy']
    slots=parent['slots']
    def field(pc,scale=1):return (image.word(pc)>>10 & 4095)*scale
    def callee(pc):return resolve(image,branch_target(pc,image.word(pc)))
    def matches(pc,pattern):
        return bool(match_instructions([(pc,image.read(pc,4*len(pattern.split())))],pattern))
    def check(pc,pattern):
        if not matches(pc,pattern):raise ValueError('display ABI: Legacy boot framebuffer operation changed')
    def method(offset,pattern):
        hits=[pc for pc in set(slots) if matches(pc+offset,pattern)]
        if len(hits)!=1:raise ValueError('display ABI: Legacy boot framebuffer method absent or ambiguous')
        return hits[0]
    frame=current['fields']['frame_size']
    entry=method(40,f'{0xb940010b | frame//4<<10:08x} b90017eb b90013ea {0xb940010a | (frame+4)//4<<10:08x} '
                    'b90013ea 91000100/ffc003ff d2800009/ffe0001f aa0903e1')
    check(entry+0x78,'f94007e8 3940010a/ffc003ff 3700004a 14000005 b94013e8 34000068 b94017e8 35000048 '
          '14000000/fc000000 52800020 94000000/fc000000 f81f03a0 f94007e8 f9400100/ffc003ff f85f03a2 d2800009 '
          'aa0903e1 94000000/fc000000 f9000fe0 f85f03a8 f9400109 f9401529 aa0803e0 d63f0120')
    iboot=field(entry+0x7c)
    root=field(entry+0xac,8)
    create=callee(entry+0xbc)
    def locate(pc,size,pattern):
        site,=match_instructions([(pc,image.read(pc,size))],pattern)
        return site
    pixel=locate(entry,416,'f94007e8 b9400109/ffc003ff f9400fea b9000149/ffc003ff')
    base=field(pixel+4,4)
    if field(pixel+12,4)!=surface['fields']['format']['offset']:
        raise ValueError('display ABI: boot surface pixel format field disagrees with IOSurface')
    descriptor=next(a for a in range(pixel+16,pixel+32,4) if image.word(a)&0xffc003e0==0xf9000140)
    publish=locate(entry,416,'b94017e2 b94013e3 f94007e0 94000000/fc000000 f9400fe8 f94007e9 f9000128/ffc003ff')
    initialize=callee(publish+12)
    boot_surface=field(publish+24,8)
    locate(publish,112,f'{0xf9400128|boot_surface//8<<10:08x} f9000128/ffc003ff a9437bfd')
    cache=callee(entry+0xf4)
    region_field=field(cache+0x14,8)
    lookup_call=locate(cache,92,'94000000/fc000000 f94003e8 f9000100/ffc003ff f94003e8 f9400100/ffc003ff')
    if (region_field!=field(lookup_call+8,8) or region_field!=field(lookup_call+16,8)
        or root!=field(cache+0x24,8) or root!=field(cache+0x30,8)):
        raise ValueError('display ABI: Legacy boot region cache disagrees with root')
    cell=adrp_target(cache+0x34,image.word(cache+0x34))+field(cache+0x38,1 if image.word(cache+0x38)>>22==0x244 else 8)
    label=struct.unpack('<Q',image.read(cell,8))[0]
    if image.read(label,13)!=b'PurpleGfxMem\0':raise ValueError('display ABI: reserved boot region label changed')
    lookup=callee(lookup_call)
    check(lookup+24,'f9400000/ffc003ff 94000000/fc000000 91000275/ffc003ff b9400268/ffc003ff b9400269/ffc003ff 6b09011f')
    check(lookup+80,'f9400260/ffc003ff b4000200 f9400008 f9409d08 aa1403e1 d63f0100')
    region=classes['IOSurfaceDeviceMemoryRegion']
    length_slot,alloc_slot=(field(pc) for pc in range(initialize+960,initialize+1216,4)
                            if image.word(pc)&0xffc003ff==0xf940014a and image.word(pc+8)==0xd63f0140)
    allocate,length=region['slots'][alloc_slot],region['slots'][length_slot]
    check(allocate+36,'f9400000/ffc003ff 94000000/fc000000 f9400260/ffc003ff b9400281/ffc003ff f9400008 '
          'f9405908 910023e2 d2800003 d63f0100 aa0003f5 34000060 f94007e8 b9000288/ffc003ff')
    check(length,'f9400000/ffc003ff d65f03c0')
    if region['super']!='IOSurfaceMemoryRegion' or struct.pack('<I',0xb9000128|(field(allocate+48,4)//4<<10)) not in image.read(initialize,1216):
        raise ValueError('display ABI: Legacy boot region allocation size changed')
    regions=[(pc,image.read(pc,n)) for pc,n in image.regions(image.adbe_provider)[0]]
    pattern=(f'{0x91000260 | base<<10:08x} 3900031f/ffc003ff 52800001 52800002/ffe0001f '
             f'94000000/fc000000 {0x39400268 | iboot<<10:08x}')
    hits=match_instructions(regions,pattern)
    if len(hits)!=1:raise ValueError('display ABI: Legacy boot descriptor producer absent or ambiguous')
    producer=hits[0]
    count=image.word(producer+12)>>5 & 65535
    address=locate(producer,256,'8b190e69 f9000136/ffc003ff')
    stride=locate(producer,256,'8b190a68 b9000116/ffc003ff 91000739 b9400268/ffc003ff')
    transition=field(locate(producer,336,'52800028 39000268/ffc003ff')+4)
    address_offset=field(address+4,8)-base
    stride_offset=field(stride+4,4)-base
    format_call=locate(producer,144,'aa1303e0 94000000/fc000000 b9400268/ffc003ff')
    fmt=callee(format_call+4)
    check(fmt+0xb0,'2940b169 b9000009/ffc003ff b900000a/ffc003ff b900000c/ffc003ff')
    if (field(fmt+0xb4,4)!=base or field(fmt+0xb8,4)!=base+4 or field(fmt+0xbc,4)!=base+8
        or field(stride+12,4)!=base+4 or field(initialize+0x40,4)!=base+4
        or field(address+20,8)!=base+address_offset
        or not 12<=stride_offset<address_offset<=count-8):
        raise ValueError('display ABI: boot descriptor producer and consumer disagree')
    shortcut,=(pc for pc in set(slots) if match_instructions([(pc,image.read(pc,96))],
              f'f94007e8 {0x39400109|transition<<10:08x} 37000089 f94007e8 f9400109/ffc003ff b50000a9'))
    fields={'descriptor':base,'frame_size':frame,'iboot':iboot,'transition':transition,'surface':boot_surface}
    reserved={'root_field':root,'cache_field':region_field,'surface_create':hex(create),'region_lookup':hex(lookup),
        'region_label':'PurpleGfxMem','region_lookup_base_class':'IOSurfaceMemoryRegion',
        'surface_region_field':field(entry+0xfc,8),'surface_descriptor_field':field(descriptor,8),
        'surface_allocation_size_field':field(allocate+48,4),'surface_allocation_offset_field':field(allocate+84,4),
        'region_allocate_slot':alloc_slot,'region_length_slot':length_slot,'region_allocate':hex(allocate),
        'root_lock_field':field(lookup+24,8),'root_dictionary_field':field(lookup+80,8),
        'root_pending_count_field':field(lookup+36,4),'root_ready_count_field':field(lookup+40,4),
        'region_lock_field':field(allocate+36,8),'region_allocator_field':field(allocate+44,8),
        'region_length_field':field(length,8),'backing_descriptor_initialized_by_boot_initializer':False}
    return {'initializer_slot':slots.index(entry),'initializer':hex(entry),'surface_initializer':hex(initialize),
            'fields':fields,'descriptor_bytes':count,'descriptor_words':count//4,'plane_stride_offset':stride_offset,
            'plane_address_offset':address_offset,'minimum_accessed_bytes':max(base+count,frame+8,iboot+1,transition+1,boot_surface+8),
            'reserved_region':reserved,'evidence':{'native_clear':hex(producer),'shortcut_guard':hex(shortcut)},'private_aliases_added':0}


def boot_framebuffer_typed(image, classes, current, surface):
    """Recover the Legacy boot surface setter ABI and the H7 native producer."""
    slots = classes['IOMobileFramebufferLegacy']['slots']
    def scan(regions, pattern):
        hits = match_instructions(regions, pattern)
        if len(hits) != 1:
            raise ValueError(f'display ABI: boot framebuffer expected one match for {pattern}, got {len(hits)}')
        return hits[0]
    def find(pc, size, pattern):
        return scan([(pc, image.read(pc, size))], pattern)
    def method(pattern, lookahead):
        candidates = [pc for pc in set(slots)
                      if match_instructions([(pc,image.read(pc,lookahead))], pattern)]
        if len(candidates) != 1:
            raise ValueError('display ABI: boot framebuffer virtual method absent or ambiguous')
        return candidates[0]
    def field(pc, scale=1): return ((image.word(pc) >> 10) & 4095) * scale
    def immediate(pc): return (image.word(pc) >> 5) & 65535
    def target(pc): return resolve(image, branch_target(pc, image.word(pc)))
    def ldr(offset, opcode, scale=1): return f'{opcode | (offset//scale)<<10:08x}'

    frame = current['fields']['frame_size']
    h9p=image.darwin_version.startswith('Darwin Kernel Version 23.')
    copied=h9p or image.darwin_version.startswith('Darwin Kernel Version 22.')
    if h9p:
        dimensions=ldr(frame,0xb940010a,4)+' b81543aa b81503a9 '+ldr(frame+4,0xb9400109,4)+' b81503a9'
        entry=method(dimensions,80)
        guard=find(entry,208,'f9402be8 d2800009/ffe0001f 8b090108 39400108 36000008/fff8001f')
        iboot=immediate(guard+4)
        factory=find(entry,384,'f9402be8 f9400100/ffc003ff f85603a2 d2800001 94000000/fc000000')
        root,create=field(factory+4,8),target(factory+16)
        setters=find(entry,536,'f9001be8 94000000/fc000000 aa0003e1 f9401be0 94000000/fc000000 '
                     'f9402be8 f85583a0 d2800009/ffe0001f f9001fe9 b9400101/ffc003ff 94000000/fc000000')
        cache,base=target(setters+4),field(setters+36,4)
        format_setter=target(setters+40)
    elif copied:
        dimensions=ldr(frame,0xb940010a,4)+' b81d43aa b81d03a9 '+ldr(frame+4,0xb9400109,4)+' b81d03a9'
        entry=method(dimensions,80)
        guard=find(entry,176,'f9402be8 d2800009/ffe0001f 8b090108 39400108 36000008/fff8001f')
        iboot=immediate(guard+4)
        factory=find(entry,328,'f9402be8 f9400100/ffc003ff f85e03a2 d2800001 94000000/fc000000')
        root,create=field(factory+4,8),target(factory+16)
        setters=find(entry,448,'f90017e8 94000000/fc000000 aa0003e1 f94017e0 94000000/fc000000 '
                     'f9402be8 f85d83a0 d2800009/ffe0001f f9001be9 b9400101/ffc003ff 94000000/fc000000')
        cache,base=target(setters+4),field(setters+36,4)
        format_setter=target(setters+40)
    else:
        dimensions = (ldr(frame,0xb940010a,4)+' b81e43aa b90023e9 '+
                      ldr(frame+4,0xb9400109,4)+' b90023e9')
        entry = method(dimensions, 80)
        guard = find(entry, 256, 'f9400fe8 d2800009/ffe0001f 8b090108 39400108 36000008/fff8001f')
        iboot = immediate(guard+4)
        factory = find(entry, 256, 'f81f03a0 f9400100/ffc003ff f85f03a2 d2800001 94000000/fc000000')
        root, create = field(factory+4,8), target(factory+16)
        setters = find(entry, 384, 'f90007e8 94000000/fc000000 aa0003e1 f94007e0 94000000/fc000000 '
                       'f9400fe8 f85e83a0 b9400101/ffc003ff 94000000/fc000000 f85e83a0 d2800001 94000000/fc000000')
        cache, base = target(setters+4), field(setters+28,4)
        format_setter = target(setters+32)
    find(format_setter, 8, ldr(surface['fields']['format']['offset'],0xb9000001,4)+' d65f03c0')
    if h9p:
        # The checked descriptor copy now uses a stack address directly for x3.
        publish=find(entry,768,'f85583a0 b85543a1 b85503a2 910163e3 94000000/fc000000')
        initialize=target(publish+16)
        region_get=find(publish,84,'f85583a0 94000000/fc000000 f85583a0 94000000/fc000000 f1000008')
        backing=target(region_get+4)
        region_getter=target(region_get+12)
        store=find(publish,88,'f9402be9 f85583a8 f9000128/ffc003ff')
        boot_surface=field(store+8,8)
    elif copied:
        # Darwin 22 passes a copy of the descriptor as the fourth argument.
        publish=find(entry,612,'f94023e3 f85d83a0 b85d43a1 b85d03a2 94000000/fc000000')
        initialize=target(publish+16)
        region_get=find(publish,84,'f85d83a0 94000000/fc000000 f85d83a0 94000000/fc000000 f1000008')
        backing=target(region_get+4)
        region_getter=target(region_get+12)
        store=find(publish,88,'f9402be9 f85d83a8 f9000128/ffc003ff')
        boot_surface=field(store+8,8)
    else:
        publish = find(entry, 464, 'f9400fe0 f85e83a1 b85e43a2 b94023e3 94000000/fc000000 '
                       'f9400fe9 f85e83a8 f9000128/ffc003ff')
        initialize, boot_surface = target(publish+16), field(publish+28,8)
        find(publish, 128, ldr(boot_surface,0xf9400128,8)+' f9000128/ffc003ff')
    cache_read = find(cache, 120, 'f94003e8 f9400100/ffc003ff a9417bfd 910083ff d65f03c0')
    region_field = field(cache_read+4,8)
    lookup_call = find(cache, 120, ldr(root,0xf9400100,8)+' 90000008/9f00001f f9400101/ffc003ff '
                       '94000000/fc000000 f94003e8 '+ldr(region_field,0xf9000100,8))
    cell = adrp_target(lookup_call+4,image.word(lookup_call+4)) + field(lookup_call+8,8)
    label, = struct.unpack('<Q',image.read(cell,8))
    if image.read(label,13) != b'PurpleGfxMem\0':
        raise ValueError('display ABI: reserved boot region label changed')
    lookup = target(lookup_call+12)
    counters = find(lookup, 96, 'f9400000/ffc003ff 94000000/fc000000 91000275/ffc003ff '
                    'b9400268/ffc003ff b9400269/ffc003ff 6b09011f')
    dictionary = find(lookup, 128, 'f9400260/ffc003ff b4000000/ff00001f f9400008 f9409d08 aa1403e1 d63f0100')
    if copied:
        find(initialize,84,'f9001500 b81dc3a1 b81d83a2 f9000d03')
    else:
        region_get = find(entry, 384, 'f85e83a0 94000000/fc000000 b4000000/ff00001f')
        region_getter = target(region_get+4)
    find(region_getter,8,'f9400000/ffc003ff d65f03c0')
    descriptor_getter = int(surface['functions']['descriptor'],16)
    find(descriptor_getter,8,'f9400000/ffc003ff d65f03c0')
    region_table = classes['IOSurfaceDeviceMemoryRegion']['slots']
    if copied:
        virtual_length=find(initialize,112,'f9401500 94000000/fc000000 f9400008 f9400108/ffc003ff d63f0100')
        virtual_alloc=find(backing,960,('f9400380' if h9p else 'f9400320')+' f9400008 f9400108/ffc003ff aa1303e1 d63f0100 35000000/ff00001f')
        length_slot,alloc_slot=field(virtual_length+12),field(virtual_alloc+8)
    else:
        virtual_length = find(initialize, 1536, 'f85e03a0 94000000/fc000000 f9400008 f9400108/ffc003ff d63f0100 aa0003e8')
        virtual_alloc = find(initialize, 1536, 'f85e03a0 b85d03a1 94000000/fc000000 f85e03a0 '
                             '94000000/fc000000 f85e03a1 f9400008 f9400108/ffc003ff d63f0100')
        length_slot, alloc_slot = field(virtual_length+12),field(virtual_alloc+28)
    allocate,length = region_table[alloc_slot],region_table[length_slot]
    find(length,8,'f9400000/ffc003ff d65f03c0')
    if h9p:
        # The 64-bit surface fields hold the requested size and zero-extended offset.
        alloc = find(allocate,116,'f9400000/ffc003ff 94000000/fc000000 f9400260/ffc003ff f9400281/ffc003ff '
                     'f9400008 f9405908 910023e2 d2800003 d63f0100 aa0003f5 34000000/ff00001f b9400be8 f9000288/ffc003ff')
    else:
        alloc = find(allocate, 116,'f9400000/ffc003ff 94000000/fc000000 f9400260/ffc003ff b9400281/ffc003ff '
                     'f9400008 f9405908 910023e2 d2800003 d63f0100 aa0003f5 34000000/ff00001f f94007e8 b9000288/ffc003ff')
    allocation_scale = 8 if h9p else 4
    size_field = field(alloc+12,allocation_scale)
    if copied:
        if target(virtual_length+4)!=region_getter or immediate(setters+28)!=base:
            raise ValueError('display ABI: boot descriptor or region getter disagrees')
    else:
        find(target(virtual_alloc+8), 8, ldr(size_field,0xb9000001,4)+' d65f03c0')
        if target(virtual_alloc+16) != region_getter or target(virtual_length+4) != region_getter:
            raise ValueError('display ABI: boot region getter disagrees across allocation and length')
    h7 = [(pc,image.read(pc,n)) for pc,n in image.regions(image.adbe_provider)[0]]
    # Direct stores clear the descriptor backwards. Larger base offsets
    # use paired stores through a materialized pointer.
    if h9p:
        producer=scan(h7,'4f00e400 '+' '.join(ldr(offset,0x3d800260,16)
                      for offset in range(base,base+112,16))+' 39400328')
        count=field(producer+28,16)-base+16
    elif copied:
        producer=scan(h7,f'{0x52800008 | base<<5:08x} 8b080260 52800001 52800002/ffe0001f 94000000/fc000000 39400328')
        count=immediate(producer+12)
    elif base<4096:
        producer=scan(h7,'4f00e400 '+' '.join(ldr(offset,0x3d800260,16)
                      for offset in range(base+96,base-1,-16))+' 39400328')
        count=field(producer+4,16)-base+16
    else:
        producer=scan(h7,f'{0x52800008 | base<<5:08x} 8b080268 4f00e400')
        stores=struct.unpack('<4I',image.read(producer+12,16))
        count=max(((x>>15 & 127)+2)*16 if x>>22==0x2b4 else ((x>>10 & 4095)+1)*16 for x in stores)
    flag_mov = find(producer-128,128,f'{0x52800008 | iboot<<5:08x} 8b080019')
    flag_store = find(producer,384,'52800028 39000328/ffc003ff')
    transition = immediate(flag_mov)+field(flag_store+4)
    shortcut = method(f'{0xd2800009 | transition<<5:08x} 8b090108 39400108 37000008/fff8001f',128)
    format_call = find(producer,160,'aa1303e0 94000000/fc000000 '+ldr(base+4,0xb9400268,4))
    if h9p:
        find(target(format_call+4),256,'8b09014a b9400549 '+ldr(base,0xb9000269,4)+' '+ldr(base+4,0xb9000274,4))
    else:
        find(target(format_call+4),256,'8b09016b b9400569 '+ldr(base,0xb9000269,4)+' '+ldr(base+4,0xb900026a,4))
    strides = find(producer,192,'d280001a')+4
    addresses = find(producer,256,'2a1603e8 8b1a0f69 f8000128/ffe00fff')
    stride_offset = (field(strides) if image.word(strides)>>22==0x244 else immediate(strides))-base
    disp = (image.word(addresses+8)>>12)&511
    address_offset = stride_offset + (disp if disp < 256 else disp-512)
    find(producer,300,'b83a7b77 9100075a '+ldr(base+4,0xb9400268,4))
    address=ldr(base,0x91000102) if base<4096 else f'{0xd2800009 | base<<5:08x} 8b090102'
    if h9p:
        find(entry,620,f'{0xd2800002 | count<<5:08x} f90027e2 94000000/fc000000 f9402be9 f9401feb '
             'f94023ea f94027e8 8b0b0129 f81c03aa f81b83a8 f81b03a9')
    elif copied:
        find(entry,536,f'{0xd2800002 | count<<5:08x} f9001fe2 94000000/fc000000 f94023e0 f9402be8 '
             'f9401be9 f9401fe2 8b090101 94000000/fc000000')
    else:
        find(initialize,1536,address+' d2800004 aa0403e3')
    fields = dict(descriptor=base,frame_size=frame,iboot=iboot,transition=transition,surface=boot_surface)
    reserved = dict(root_field=root,cache_field=region_field,surface_create=hex(create),region_lookup=hex(lookup),
        region_label='PurpleGfxMem',region_lookup_base_class=classes['IOSurfaceDeviceMemoryRegion']['super'],
        surface_region_field=field(region_getter,8),surface_descriptor_field=field(descriptor_getter,8),
        surface_allocation_size_field=size_field,surface_allocation_offset_field=field(alloc+48,allocation_scale),
        region_allocate_slot=alloc_slot,region_length_slot=length_slot,region_allocate=hex(allocate),
        root_lock_field=field(counters,8),root_pending_count_field=field(counters+12,4),
        root_ready_count_field=field(counters+16,4),root_dictionary_field=field(dictionary,8),
        region_lock_field=field(alloc,8),region_allocator_field=field(alloc+8,8),region_length_field=field(length,8),
        backing_descriptor_initialized_by_boot_initializer=False)
    return dict(initializer_slot=slots.index(entry),initializer=hex(entry),surface_initializer=hex(initialize),
        fields=fields,descriptor_bytes=count,descriptor_words=count//4,plane_stride_offset=stride_offset,
        plane_address_offset=address_offset,minimum_accessed_bytes=max(base+count,frame+8,iboot+1,transition+1,boot_surface+8),
        reserved_region=reserved,evidence=dict(native_clear=hex(producer),shortcut_guard=hex(shortcut)),private_aliases_added=0)


def emit_boot_framebuffer_header(contract: dict,directory: Path) -> None:
    f=contract['fields']
    header='''/* Selected native common-parent boot fields, recovered and cross checked.
 * Caller holds the native swap gate and has validated its H4 boot snapshot.
 */
#pragma once
#include <stddef.h>
#include <stdint.h>
namespace N51DisplayABI {
'''
    for name,value in f.items():header+=f'constexpr unsigned Boot_{name}_field = {value};\n'
    header+=f'constexpr unsigned Boot_descriptor_bytes = {contract["descriptor_bytes"]};\n'
    header+=f'constexpr unsigned Boot_minimum_bytes = {contract["minimum_accessed_bytes"]};\n'
    header+='''inline const void *bootSurface(const void *owner) {
    if (!owner) return nullptr;
    const void *value=nullptr;
    __builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+Boot_surface_field,sizeof(value));
    return value;
}
inline bool installBootFramebufferFields(void *owner,size_t bytes,const uint32_t (&descriptor)[12],
                                         uint32_t width,uint32_t height) {
    if (!owner || bytes<Boot_minimum_bytes || bootSurface(owner)) return false;
    auto *p=static_cast<uint8_t *>(owner);
'''
    if 'plane_address_offset' in contract:
        header+=f'''    auto *target=p+Boot_descriptor_field;
    __builtin_memset(target,0,Boot_descriptor_bytes);
    __builtin_memcpy(target,descriptor,3*sizeof(uint32_t));
    __builtin_memcpy(target+{contract["plane_stride_offset"]},descriptor+4,sizeof(uint32_t));
    uint64_t address=descriptor[8];
    __builtin_memcpy(target+{contract["plane_address_offset"]},&address,sizeof(address));
'''
    else:
        header+='    __builtin_memcpy(p+Boot_descriptor_field,descriptor,sizeof(descriptor));\n'
    header+='''
    __builtin_memcpy(p+Boot_frame_size_field,&width,sizeof(width));
    __builtin_memcpy(p+Boot_frame_size_field+4,&height,sizeof(height));
    p[Boot_iboot_field]=1;p[Boot_transition_field]=1;
    return true;
}
}
'''
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'NativeBootFramebufferABI.h').write_text(header)
