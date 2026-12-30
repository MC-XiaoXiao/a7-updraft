"""Recover the selected generic color-manager ABI for the A7 backend."""
from __future__ import annotations

import struct
from pathlib import Path

from project.abi.core import (
    canonical_mov, ProviderImage, adrp_target, branch_target, match_instructions, calls, resolve,
)


HARDWARE_METHODS={
    23:'UInt32 readRegister(UInt32)',24:'void writeRegister(UInt32,UInt32)',
    27:'void resetHardware()',28:'IOReturn hardwareEntry28()',31:'IOReturn applyEncoding()',
    39:'bool describeGamma(UInt32,UInt32,void *)',
    40:'bool describeMatrix(UInt32,UInt32,UInt32,UInt8,void *)',
    41:'void programIdentity(void *,UInt32,bool)',42:'void hardwareEntry42()',
    43:'bool readBypassedWithGate(UInt32)',44:'UInt32 hardwareEntry44()',45:'UInt32 hardwareEntry45()',
    46:'bool initDriver(void *,void *,void *,void *)',
    47:'IOReturn setEncoding(UInt32,UInt32)',48:'IOReturn getEncoding(UInt32,UInt8 *)',
    49:'IOReturn setMatrix(UInt32,const UInt64 *)',50:'IOReturn getMatrix(UInt32,UInt64 *)',
    54:'UInt32 hardwareEntry54()',62:'void setCallback62(void *)',63:'void setCallback63(void *)',
    64:'UInt32 blockType()',65:'const UInt32 *matrixData(UInt32,UInt32)',66:'bool readBypassed(UInt32)',
    67:'void writeWords(void *,UInt32,UInt32,const UInt32 *)',68:'void writeWord(void *,UInt32,UInt32)',
    69:'void hardwareEntry69()',70:'void hardwareEntry70()',
    71:'void decodeMatrix(UInt64 *,const UInt32 *)',72:'void encodeMatrix(UInt32 *,const UInt64 *)',
    73:'UInt32 hardwareEntry73()',74:'UInt32 curveElements(UInt32)',
    75:'void createInputCurves()',76:'void createOutputCurves()',77:'bool pairedCurves()',
    78:'bool supportsCurve(UInt32,UInt32)',
}
CALLED_METHODS={
    15:('void registerAccess(bool)','14registerAccessEb'),
    23:('UInt32 readRegister(UInt32)','12readRegisterEj'),
    24:('void writeRegister(UInt32,UInt32)','13writeRegisterEjj'),
    33:('IOReturn setColorBypass(UInt32)','14setColorBypassEj'),
    34:('IOReturn setTransformFlag(UInt32,bool)','16setTransformFlagEjb'),
    36:('IOReturn setColorControl(SInt32,UInt32)','15setColorControlEij'),
    46:('bool initDriver(void *,void *,void *,void *)','10initDriverEPvS0_S0_S0_'),
    47:('IOReturn setEncoding(UInt32,UInt32)','11setEncodingEjj'),
    48:('IOReturn getEncoding(UInt32,UInt8 *)','11getEncodingEjPh'),
    49:('IOReturn setMatrix(UInt32,const UInt64 *)','9setMatrixEjPKy'),
    50:('IOReturn getMatrix(UInt32,UInt64 *)','9getMatrixEjPy'),
    51:('bool hasNativeState()','14hasNativeStateEv'),
}


def register_access_contract(image: ProviderImage,classes: dict,symbols: dict,fields: dict) -> dict:
    """Power permission also invalidates applied encodings and gains."""
    entry=classes['IOMFBColorManagerDriver_Impl']['slots'][15]
    w=tuple(map(canonical_mov,struct.unpack('<21I',image.read(entry,84))))
    expected=[0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3,None,None,None,
        0xd63f0100,0xd2800008,None,0x5280010a,0x52a7f00b,0x3828692a,
        0x8b08092c,None,0x91000508,0xf1000d1f,0x54ffff61,0xa9417bfd,0xa8c24ff4,0xd65f03c0]
    if (any(value is not None and actual!=value for actual,value in zip(w,expected))
        or w[4]&0x9f00001f!=0x90000008 or w[5]&0xffc003ff!=0x91000108
        or w[6]!=0xf9404508 or w[9]&0xffc003ff!=0x91000269
        or ((w[9]>>10)&4095)!=fields['applied'] or w[14]&0xffe00fff!=0xb800018b
        or ((w[14]>>12)&511)!=fields['applied_gain']-fields['applied']):
        raise ValueError('display ABI: color register access invalidation changed')
    table=adrp_target(entry+16,w[4])+((w[5]>>10)&4095)
    parent=classes['IOMFBColorManagerDriver']['slots'][15]
    if (table!=symbols['__ZTV23IOMFBColorManagerDriver']
        or struct.unpack('<Q',image.read(table+136,8))[0]!=parent
        or parent!=classes['Block']['slots'][15]
        or image.read(parent,8)!=struct.pack('<2I',0x3900c001,0xd65f03c0)):
        raise ValueError('display ABI: color register access parent changed')
    return {'slot':15,'entry':hex(entry),'permission_field':48,
            'applied_field':fields['applied'],'applied_gain_field':fields['applied_gain'],
            'channels':3,'reset_encoding':8,'reset_gain_bits':0x3f800000,
            'invalidates_on_both_transitions':True}


def initialization_contract(image: ProviderImage,classes: dict) -> dict:
    # Generic factory: profile slot 13, then initDriver(provider, profile,
    # framebuffer, timing), release its constructor reference on failure.
    factory_words=[0xa9bc5ff8,0xa90157f6,0xa9024ff4,0xa9037bfd,0x9100c3fd,
        0xaa0303f4,0xaa0203f5,0xaa0103f6,0xaa0003f7,0xf9400028,0xf9403508,
        0xaa0103e0,0xd63f0100,0xaa0003f3,0xb40001e0,0xf9400268,0xf940b908,
        0xaa1303e0,0xaa1703e1,0xaa1603e2,0xaa1503e3,0xaa1403e4,0xd63f0100,
        0x370000c0,0xf9400268,0xf9401508,0xaa1303e0,0xd63f0100,0xd2800013,
        0xaa1303e0,0xa9437bfd,0xa9424ff4,0xa94157f6,0xa8c45ff8,0xd65f03c0]
    regions=image.regions(image.adbe_provider)[0];factories=[]
    pattern=struct.pack('<35I',*factory_words)
    for start,size in regions:
        code=image.read(start,size);at=code.find(pattern)
        while at>=0:
            if not at%4:factories.append(start+at)
            at=code.find(pattern,at+4)
    if len(factories)!=1:raise ValueError('display ABI: generic color factory absent or ambiguous')
    factory=factories[0];producers=[]
    for start,size in regions:
        code=image.read(start,size)
        for offset in range(16,len(code)-4,4):
            branch=struct.unpack_from('<I',code,offset)[0]
            if branch&0xfc000000!=0x94000000 or branch_target(start+offset,branch)!=factory:continue
            w=struct.unpack_from('<6I',code,offset-16)
            if (w[0]&0xffc003ff!=0xf9400260 or w[1]&0xffc003ff!=0xf9400261
                or w[2]&0xffc003ff!=0xf9400263 or w[3]!=0xaa1303e2
                or w[5]&0xffc003ff!=0xf9000260):
                raise ValueError('display ABI: color factory framebuffer argument changed')
            fields=dict(zip(('provider','profile','timing','color'),
                [((w[i]>>10)&4095)*8 for i in (0,1,2,5)]))
            producers.append((start+offset,fields))
    if len(producers)!=1:raise ValueError('display ABI: color factory caller absent or ambiguous')
    caller,fields=producers[0]
    parent=classes[classes['AppleDisplayPipe']['super']]
    legacy=parent['name']=='IOMobileFramebufferLegacy'
    if (len(set(fields.values()))!=4 or (fields['provider']>=parent['instance_size'] if legacy else fields['provider']!=2976)
        or any(begin<parent['instance_size'] or begin+8>classes['AppleDisplayPipe']['instance_size']
               for key,begin in fields.items() if key!='provider')):
        raise ValueError('display ABI: color creation fields escape the common framebuffer parent')
    if legacy:
        body=struct.pack('<6I',0xf9400000|(fields['color']//8<<10),0xb4000080,0xf9400008,0xf9403d02,0xd61f0040,0xd65f03c0)
        methods=[pc for pc in classes['AppleDisplayPipe']['slots'] if image.read(pc,24)==body]
        if len(methods)!=1:raise ValueError('display ABI: Legacy color register access absent or ambiguous')
        access_entry=methods[0]
    else:
        access_entry=classes['AppleDisplayPipe']['slots'][363]
    access=struct.unpack('<6I',image.read(access_entry,24))
    if (access[0]&0xffc003ff!=0xf9400000 or ((access[0]>>10)&4095)*8!=fields['color']
        or access[1:]!=(0xb4000080,0xf9400008,0xf9403d02,0xd61f0040,0xd65f03c0)):
        raise ValueError('display ABI: color creation and parent register access disagree')
    entry=classes['IOMFBColorManagerDriver_Impl']['slots'][46]
    w=struct.unpack('<31I',image.read(entry,124))
    if (w[6]!=0xaa0303f6 or w[27]!=0xaa1303e0 or w[28]!=0xaa1603e1
        or w[29]&0xfc000000!=0x94000000):
        raise ValueError('display ABI: color initializer framebuffer forwarding changed')
    helper=resolve(image,branch_target(entry+116,w[29]))
    h=struct.unpack('<7I',image.read(helper,28))
    context_field,=(8*((x>>10)&4095) for x in h if x&0xffc003ff==0xf9000001)
    primary_words=struct.unpack('<37I',image.read(entry,148))
    if (primary_words[34:36]!=(0x9108c260,0xaa1503e1)
        or primary_words[36]&0xfc000000!=0x94000000):
        raise ValueError('display ABI: color primary configuration forwarding changed')
    primary=resolve(image,branch_target(entry+144,primary_words[36]))
    p=struct.unpack('<41I',image.read(primary,164))
    selector=legacy and p[17]>>26==37
    gamut_call=39 if selector else 26
    if p[8]&0xfc000000!=0x94000000 or p[gamut_call]&0xfc000000!=0x94000000:
        raise ValueError('display ABI: color primary product/gamut calls changed')
    product=resolve(image,branch_target(primary+32,p[8]))
    gamut=resolve(image,branch_target(primary+4*gamut_call,p[gamut_call]))
    locator=struct.unpack('<47I',image.read(product,188))
    g=struct.unpack('<44I',image.read(gamut,176))
    def literal(pc,words,index):
        return adrp_target(pc+index*4,words[index])+((words[index+1]>>10)&4095)
    path=literal(product,locator,5 if legacy else 6)
    calibration_key=literal(primary,p,18 if selector else 12)
    gamut_key=literal(gamut,g,next(j for j,x in enumerate(g) if x&0x9f00001f==0x90000001))
    extra={}
    if legacy:
        resolver=resolve(image,branch_target(product+28,locator[7]))
        if image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.')):
            path_length = 256 if image.darwin_version.startswith('Darwin Kernel Version 23.') else 224
            path_code = [(resolver,image.read(resolver,path_length))]
            gamut_code = [(gamut,image.read(gamut,204))]
            path_calls = all(len(match_instructions(path_code, pattern)) == 1 for pattern in (
                'f9400101 f9400008 f940bd08 d63f0100',
                'f9400102 f9400008 f9412508 d2800004 aa0403e3 d63f0100'))
            gamut_calls = all(len(match_instructions(gamut_code, pattern)) == 1 for pattern in (
                'f9400008 f9408d08 90000001/9f00001f 91000021/ffc003ff d63f0100',
                'f94017e0 f9400008 f9405508 d63f0100'))
        else:
            walk=struct.unpack('<49I',image.read(resolver,196))
            path_calls = walk[33] == 0xf940bd29 and walk[46] == 0xf9412529
            gamut_calls = g[18] == 0xf9408d29 and g[41] == 0xf9405529
        if selector and (locator[7]&0xfc000000!=0x94000000 or not path_calls
            or p[17]&0xfc000000!=0x94000000 or p[23]!=0x9a881134 or p[26]!=0xf9408d08
            or p[40]!=0xb900aa60 or not gamut_calls
            or image.read(literal(primary,p,11),12)!=b'dfr-display\0'
            or image.read(literal(primary,p,20),29)!=b'touch-bar-calibration-matrix\0'):
            raise ValueError('display ABI: Legacy product path or calibration selection changed')
        extra={'selector_property':'dfr-display','selector_entry':hex(resolve(image,branch_target(primary+68,p[17]))),
               'alternate_calibration_property':'touch-bar-calibration-matrix','path_resolver':hex(resolver)} if selector else {'path_resolver':hex(resolver)}
    elif locator[20]!=0xf940bd08 or locator[28]!=0xf9412508 or g[18]!=0xf9405508:
        raise ValueError('display ABI: color product registry access changed')
    product_call=7 if legacy else 3
    if (image.read(path,17)!=b'../../../product\0'
        or image.read(calibration_key,27)!=b'primary-calibration-matrix\0'
        or image.read(gamut_key,22)!=b'artwork-display-gamut\0'
        or resolve(image,branch_target(gamut+4*product_call,g[product_call]))!=product):
        raise ValueError('display ABI: color product path or gamut access changed')
    return {'factory':hex(factory),'caller':hex(caller),'entry_slot':46,
            'arguments':['provider','SoC profile','framebuffer owner','timing backend'],
            'framebuffer_context_field':context_field,'parent_fields':fields,
            'product':{'primary_init':hex(primary),'locator':hex(product),'gamut_entry':hex(gamut),
                'relative_path':'../../../product','parent_slot':47,'child_path_slot':73,
                'property_slot':35,'string_bytes_slot':21,'primary_field':560,'gamut_field':728,
                'calibration_property':'primary-calibration-matrix','gamut_property':'artwork-display-gamut',**extra},
            'scope':'Creation ABI only; no native H7/controller method is called'}


def color_contract(image: ProviderImage,classes: dict,symbols: dict,block_lifecycle: tuple[int,int]) -> dict:
    base=classes['IOMFBColorManagerDriver_Impl'];abstract=classes['IOMFBColorManagerDriver']
    pure=symbols['___cxa_pure_virtual']
    if (base['super']!='IOMFBColorManagerDriver' or base['instance_size']!=1120 or len(base['slots'])!=79
        or abstract['super']!='Block' or abstract['instance_size']!=144 or len(abstract['slots'])!=47):
        raise ValueError('display ABI: generic color-manager inheritance/layout changed')
    if [i for i,a in enumerate(base['slots']) if a==pure]!=[27,*range(39,45),*range(64,79)]:
        raise ValueError('display ABI: generic color-manager hardware interface changed')
    regions=image.regions(image.adbe_provider)[0]
    def find(pattern: list[tuple[int,int]],label: str) -> list[int]:
        found=[]
        for start,size in regions:
            words=struct.unpack('<'+'I'*(size//4),image.read(start,size//4*4))
            for i in range(len(words)-len(pattern)+1):
                if all(w&mask==expected for w,(expected,mask) in zip(words[i:i+len(pattern)],pattern)):
                    found.append(start+4*i)
        if not found:raise ValueError('display ABI: native color '+label+' absent')
        return found
    def unique(pattern,label):
        found=find(pattern,label)
        if len(found)!=1:raise ValueError('display ABI: native color '+label+' ambiguous')
        return found[0]
    vtable=symbols['__ZTV28IOMFBColorManagerDriver_Impl']+16
    ctors=[]
    for a in find([(0xa9bf7bfd,0xffffffff),(0x910003fd,0xffffffff),(0x94000000,0xfc000000),
                   (0x90000008,0x9f00001f),(0x91000108,0xffc003ff),(0xf9000008,0xffffffff)],'constructor'):
        w=struct.unpack('<6I',image.read(a,24))
        if adrp_target(a+12,w[3])+((w[4]>>10)&4095)==vtable:ctors.append(a)
    if len(ctors)!=1:raise ValueError('display ABI: color base constructor absent or ambiguous')
    ctor=ctors[0];dtor=base['slots'][0]-4
    if image.word(dtor)&0xfc000000!=0x14000000 or resolve(image,dtor)!=resolve(image,block_lifecycle[1]):
        raise ValueError('display ABI: color base destructor chain changed')
    # Recover common encoding/gain views from the selected comparison helper.
    u32_index = image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.'))
    scale = [0x2a0103e8,0x8b080808] if u32_index else [0x8b010808]
    comparison = [(0x8b214008 if u32_index else 0x8b010008,0xffffffff),
        (0x39400109,0xffc003ff),(0x39400108,0xffc003ff),(0x6b08013f,0xffffffff),
        (0x54000101 if u32_index else 0x540000e1,0xffffffff),
        *((word,0xffffffff) for word in scale),(0xbd400100,0xffc003ff),(0xbd400101,0xffc003ff),
        (0x1e212000,0xffffffff),(0x1a9f17e0,0xffffffff),(0xd65f03c0,0xffffffff)]
    match=unique(comparison,'encoding/gain comparison')
    w=struct.unpack(f'<{len(comparison)}I',image.read(match,4*len(comparison)))
    fields={'requested':(w[1]>>10)&4095,'applied':(w[2]>>10)&4095,
            'applied_gain':((w[-5]>>10)&4095)*4,'requested_gain':((w[-4]>>10)&4095)*4}
    init=struct.unpack('<130I',image.read(base['slots'][46],520))
    scales=[((b>>10)&4095)*4 for a,b in zip(init,init[1:])
            if canonical_mov(a)==0x52a00028 and b&0xffc003ff==0xb9000268]
    if len(scales)!=1:raise ValueError('display ABI: native color gamma scale changed')
    fields['gamma_scale']=scales[0]
    # Generic setMatrix selects native working/default 3x3 coefficient arrays.
    setter=resolve(image,branch_target(base['slots'][49]+4,image.word(base['slots'][49]+4)))
    sw=struct.unpack('<88I',image.read(setter,352))
    matrices=[]
    for a,b,compare,select in zip(sw,sw[1:],sw[2:],sw[3:]):
        if (a&0xffc003ff!=0x91000109 or b&0xffc003ff!=0x91000108 or compare!=0x710002df
            or select not in (0x9a881121,0x9a891101)):
            continue
        offsets={9:(a>>10)&4095,8:(b>>10)&4095}
        matrices.append((offsets[(select>>5)&31],offsets[(select>>16)&31]))
    if len(matrices)!=1:raise ValueError('display ABI: native color matrix storage changed')
    fields['working_matrix'],fields['default_matrix']=matrices[0]
    callbacks=[]
    for slot in (62,63):
        w=struct.unpack('<2I',image.read(base['slots'][slot],8))
        if w[0]&0xffc003ff!=0xf9000001 or w[1]!=0xd65f03c0:
            raise ValueError('display ABI: native color callback setter changed')
        callbacks.append(((w[0]>>10)&4095)*8)
    fields['callback62'],fields['callback63']=callbacks
    # The extra interface has its own vptr. Native base methods directly
    # implement it, so a source H6 backend must replace its four entries.
    secondary=vtable+79*8
    offset=struct.unpack('<q',image.read(secondary+22*8,8))[0]
    if offset!=-104 or image.read(secondary+23*8,8)!=bytes(8):
        raise ValueError('display ABI: native color gamut secondary interface changed')
    # Recover generic helpers by their native instruction contracts.
    # Generic hardware update runs the two matrix stages with identical
    # (owner, mode, channel) arguments. The second callee applies the matrix.
    method = base['slots'][28]
    next_method = min(pc for pc in base['slots'] if pc > method)
    body = [(method, image.read(method, next_method - method))]
    pair, = [pc for args in ('aa1303e0 aa1403e1 aa1503e2', 'aa1503e2 aa1303e0 aa1403e1')
             for pc in match_instructions(body, f'{args} 94000000/fc000000 {args} 94000000/fc000000 110006d6')]
    call = pair + 7 * 4
    apply = branch_target(call, image.word(call))
    lut=unique([(0x7100043f,0xffffffff),(0x54000008,0xff00001f),(0x7100105f,0xffffffff),
        (0x54000008,0xff00001f),(0x71001c7f,0xffffffff)],'LUT selection')
    get_lut=lut-12 if image.read(lut-12,12)==struct.pack('<3I',0xd100c3ff,0xa9027bfd,0x910083fd) else lut
    # The two native initializer clients agree on allocator, object size,
    # generic constructor and storage, while their H7 curve values are ignored.
    stack_flag = image.darwin_version.startswith('Darwin Kernel Version 23.')
    gamma_ctors=[];gamma_fields=[]; gamma_views=set(); gamma_sizes=set()
    for slot in (75,76):
        a=classes['IOMFBColorManagerDriverH7']['slots'][slot]
        direct=list(calls(image,a))
        allocators = {target for _,target,_ in direct[::2]}
        if len(direct) != 4:
            raise ValueError('display ABI: native gamma allocation clients changed')
        if allocators == {symbols['__Znwm']}:
            gamma_sizes.update(args[0] for _,_,args in direct[::2])
        elif allocators == {symbols.get('_IOMallocTypeImpl')}:
            allocator, = allocators
            # The allocator's fallback loads kt_size and masks it to 24 bits.
            # A flag-selecting allocator tail-calls the allocation body.
            tail = next(pc for pc in range(allocator,allocator+64,4) if image.word(pc)>>26==5)
            if image.word(allocator) & 0xffc00000 in (0x29400000,0xb9400000):
                allocator = branch_target(tail,image.word(tail))
            load, = (pc for pc in range(allocator,allocator+112,4)
                     if image.word(pc)&0xffc003e0==0xb9400000
                     and image.word(pc+4)&0xffffffe0==0x92405c00 | (image.word(pc)&31)<<5)
            size_field = ((image.word(load) >> 10) & 4095) * 4
            for _,_,args in direct[::2]:
                gamma_views.add(args[0])
                gamma_sizes.add(image.word(args[0] + size_field) & 0xffffff)
        else:
            raise ValueError('display ABI: native gamma allocator changed')
        gamma_ctors += [resolve(image,t) for _,t,_ in direct[1::2]]
        body=struct.unpack('<51I',image.read(a,204)) if stack_flag else struct.unpack('<49I',image.read(a,196))
        if stack_flag and (body[27], body[40]) != (0x790003ff, 0x790003ff):
            raise ValueError('display ABI: native gamma stack arguments changed')
        stores=[((w>>10)&4095)*8 for w in body if w&0xffc003ff==0xf9000260]
        if len(stores)!=2 or stores[1]!=stores[0]+8:
            raise ValueError('display ABI: native gamma storage changed')
        gamma_fields.append(stores[0])
    gamma_size, = gamma_sizes
    gamma_view, = gamma_views or {None}
    if len(set(gamma_ctors))!=1:raise ValueError('display ABI: native gamma constructors disagree')
    fields['input_curves'],fields['output_curves']=gamma_fields
    gamma_ctor=gamma_ctors[0]
    prefix = (0xaa0703ea,0xaa0603e9,0xaa0103e8)
    if stack_flag:
        # H9P moves the incoming byte at [sp] through to the inner
        # constructor and clears the following byte.
        prefix += (0x394003eb,0x1280000c,0x1ac3218c,0x2a2c03e6,0x0b020067,0x390007ff,0x390003eb)
    else:
        prefix += (0x1280000b,0x1ac3216b,0x2a2b03e6,0x0b020067)
    prefix += (0xaa0a03e1,0xaa0803e2,0xaa0903e3)
    branch = gamma_ctor + 4 * len(prefix)
    if image.read(gamma_ctor,branch-gamma_ctor)!=struct.pack(f'<{len(prefix)}I',*prefix) or image.word(branch)>>26!=5:
        raise ValueError('display ABI: native gamma constructor arguments changed')
    gamma_core=resolve(image,branch_target(branch,image.word(branch)))
    core_calls=list(calls(image,gamma_core))
    if len(core_calls)!=1:raise ValueError('display ABI: native gamma initializer changed')
    gamma_init=resolve(image,core_calls[0][1])
    g=struct.unpack('<39I',image.read(gamma_init,156))
    packed=[(w>>10)&4095 for w in g if w&0xffc003ff==0x39000003]
    count=[((w>>10)&4095)*4 for a,w in zip(g,g[1:]) if a==0x1ac32448 and w&0xffc003ff==0xb9000008]
    data=[((w>>10)&4095)*8 for w in g if w&0xffc003ff==0xf9000260]
    if 0x1ac32449 in g:
        count=[((w>>10)&4095)*4 for w in g if w&0xffc003ff==0xb9000009]
        data=[((w>>10)&4095)*8 for w in g if w&0xffc003ff==0xf90002a0]
    if len(packed)!=1 or len(count)!=1 or len(data)!=1:
        raise ValueError('display ABI: native gamma data layout changed')
    if fields!={'requested':142,'applied':145,'applied_gain':152,'requested_gain':164,
                'gamma_scale':1072,'working_matrix':176,'default_matrix':416,
                'callback62':1088,'callback63':1080,'input_curves':400,'output_curves':528}:
        raise ValueError('display ABI: native color state layout changed')
    access=register_access_contract(image,classes,symbols,fields)
    return {'instance_size':1120,'virtual_count':79,'gamut_offset':-offset,'fields':fields,
            'register_access':access,
            'initialization':initialization_contract(image,classes),
            'lifecycle':{'c2':hex(ctor),'d2':hex(dtor)},
            'helpers':{'apply_matrix':hex(apply),'get_lut':hex(get_lut),'gamma_ctor':hex(gamma_ctor)},
            'gamma':{'instance_size':gamma_size,'data':data[0],'count':count[0],'packed':packed[0]},
            **({'gamma_stack_flag':True} if stack_flag else {}),
            'gamma_view':hex(gamma_view) if gamma_view is not None else None,
            'h7_hardware_reused':False}


def emit_framebuffer_backend_header(contract: dict,directory: Path) -> None:
    fields=contract['initialization']['parent_fields']
    header='''/* Common native parent backend aliases. The source controller owns
 * the references, holds the framebuffer gate and outlives every alias.
 * These helpers do not retain, release or overwrite a foreign backend.
 */
#pragma once
#include <stddef.h>
#include <stdint.h>
namespace N51DisplayABI {
'''
    for name,offset in fields.items():header+=f'constexpr unsigned Backend_{name}_field={offset};\n'
    header+=f'constexpr unsigned Backend_minimum_bytes={max(fields.values())+8};\n'
    header+='''inline const void *backendPointer(const void *owner,unsigned field) {
    const void *value=nullptr;
    __builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+field,sizeof(value));return value;
}
inline void setBackendPointer(void *owner,unsigned field,const void *value) {
    __builtin_memcpy(static_cast<uint8_t *>(owner)+field,&value,sizeof(value));
}
inline bool backendContextMatches(const void *owner,size_t bytes,const void *provider,const void *profile) {
    return owner && bytes>=Backend_minimum_bytes && provider && profile
        && backendPointer(owner,Backend_provider_field)==provider && backendPointer(owner,Backend_profile_field)==profile;
}
inline bool backendAliasesMatch(const void *owner,size_t bytes,const void *timing,const void *color) {
    return owner && bytes>=Backend_minimum_bytes && timing
        && backendPointer(owner,Backend_timing_field)==timing && backendPointer(owner,Backend_color_field)==color;
}
inline bool bindTimingBackend(void *owner,size_t bytes,const void *provider,const void *profile,const void *timing) {
    if (!backendContextMatches(owner,bytes,provider,profile) || !timing
        || backendPointer(owner,Backend_color_field)) return false;
    const void *previous=backendPointer(owner,Backend_timing_field);
    if (previous && previous!=timing) return false;
    setBackendPointer(owner,Backend_timing_field,timing);return true;
}
inline bool publishColorBackend(void *owner,size_t bytes,const void *provider,const void *profile,
                                const void *timing,const void *color) {
    if (!color || !backendContextMatches(owner,bytes,provider,profile)
        || !backendAliasesMatch(owner,bytes,timing,nullptr)) return false;
    setBackendPointer(owner,Backend_color_field,color);return true;
}
inline bool clearBackendAliases(void *owner,size_t bytes,const void *timing,const void *color) {
    if (!backendAliasesMatch(owner,bytes,timing,color)) return false;
    setBackendPointer(owner,Backend_color_field,nullptr);setBackendPointer(owner,Backend_timing_field,nullptr);return true;
}
}
'''
    (directory/'NativeFramebufferBackends.h').write_text(header)


def emit_color_facade(contract: dict,classes: dict,symbols: dict,directory: Path) -> dict:
    name='N51NativeColor';base=classes['IOMFBColorManagerDriver_Impl'];bindings={}
    header='''/* Selected generic color manager; no H7 hardware methods.
 * Storage is an ABI-only prefix, not a registered or instantiated IOKit class.
 * Its native constructor initializes the opaque interfaces in that prefix.
 * The typed gamut base lets Clang generate the source overrides and thunks.
 */
#pragma once
#include <IOKit/IOService.h>
class N51NativeColorStorage : public OSObject {
protected:
    UInt8 nativePrefix[88];
};
static_assert(sizeof(N51NativeColorStorage)==104,"native color gamut base offset");
class N51NativeColorGamut {
public:
    // No destructor slot: the native borrowed interface has four methods.
    virtual IOReturn setEncoding(UInt32,UInt32) = 0;
    virtual IOReturn getEncoding(UInt32,UInt8 *) = 0;
    virtual IOReturn setMatrix(UInt32,const UInt64 *) = 0;
    virtual IOReturn getMatrix(UInt32,UInt64 *) = 0;
};
static_assert(sizeof(N51NativeColorGamut)==8,"native color gamut interface ABI");
class N51NativeColor : public N51NativeColorStorage, public N51NativeColorGamut {
    OSDeclareAbstractStructors(N51NativeColor)
private:
    alignas(8) UInt8 nativeState[1008];
protected:
    bool init() override;
    void free() override;
'''
    for slot,suffix in [(13,'4initEv'),(14,'4freeEv')]:bindings[f'__ZN14{name}{suffix}']=base['slots'][slot]
    for slot in range(15,79):
        if slot in HARDWARE_METHODS:
            override=' override' if slot in (47,48,49,50) else ''
            header+='protected:\n    virtual '+HARDWARE_METHODS[slot]+override+f' = 0; // slot {slot}\n'
        elif slot in CALLED_METHODS:
            declaration,suffix=CALLED_METHODS[slot]
            header+=('public:\n' if slot in (15,33,34,36) else 'protected:\n')+'    virtual '+declaration+f'; // slot {slot}\n'
        else:
            method=f'inheritedSlot{slot}'
            header+=f'private:\n    virtual void {method}(); // inheritance only, slot {slot}\n'
            bindings[f'__ZN14{name}{len(method)}{method}Ev']=base['slots'][slot]
    for slot,(_,suffix) in CALLED_METHODS.items():bindings[f'__ZN14{name}{suffix}']=base['slots'][slot]
    for suffix,key in [('C2EPK11OSMetaClass','c2'),('D2Ev','d2')]:
        bindings[f'__ZN14{name}{suffix}']=int(contract['lifecycle'][key],16)
    for key in ('gMetaClass','metaClass','superClass'):
        bindings[f'__ZN14{name}{len(key)}{key}E']=symbols[f'__ZN28IOMFBColorManagerDriver_Impl{len(key)}{key}E']
    bindings[f'__ZNK14{name}12getMetaClassEv']=base['slots'][7]
    bindings[f'__ZTV14{name}']=symbols['__ZTV28IOMFBColorManagerDriver_Impl']
    header+='''protected:
    template<class T> T nativeRead(unsigned offset) const {
        T value;__builtin_memcpy(&value,reinterpret_cast<const UInt8 *>(this)+offset,sizeof(value));return value;
    }
    template<class T> void nativeWrite(unsigned offset,T value) {
        __builtin_memcpy(reinterpret_cast<UInt8 *>(this)+offset,&value,sizeof(value));
    }
'''
    fields=contract['fields']
    for key,offset in fields.items():header+=f'    static constexpr unsigned Field_{key}={offset};\n'
    header+=f'    static constexpr unsigned RegisterAccessField={contract["register_access"]["permission_field"]};\n'
    header+=f'    static constexpr unsigned GamutOffset={contract["gamut_offset"]};\n'
    header+='public:\n    void restoreForDisplay() { resetHardware(); }\n};\nstatic_assert(sizeof(N51NativeColor)==1120,"native generic color manager ABI");\n'
    allocator = ''
    size = contract['gamma']['instance_size']
    if contract.get('gamma_view'):
        bindings['_n51_gamma_allocation_view'] = int(contract['gamma_view'], 16)
        bindings['_n51_gamma_allocate'] = symbols['_IOMallocTypeImpl']
        header += 'extern "C" char n51_gamma_allocation_view;\nextern "C" void *n51_gamma_allocate(void *);\n'
        allocator = '    static void *operator new(size_t) { return n51_gamma_allocate(&n51_gamma_allocation_view); }\n'
    flag = ',UInt8 = 0' if contract.get('gamma_stack_flag') else ''
    header+=f'''class N51NativeGamma {{
    alignas(8) UInt8 nativeState[{size}];
public:
{allocator}    N51NativeGamma(UInt32,UInt32,UInt32,const UInt32 *,size_t,bool,UInt32{flag});
}};
static_assert(sizeof(N51NativeGamma)=={size},"native generic gamma ABI");
'''
    header+='''extern "C" void n51_color_apply_matrix(void *,UInt32,UInt32);
extern "C" const void *n51_color_get_lut(const void *,UInt32,UInt32,UInt32);
namespace N51ColorABI {
'''
    for key,offset in contract['gamma'].items():header+=f'constexpr unsigned Gamma_{key}={offset};\n'
    header+='}\n'
    for suffix in ('C1','C2'):
        bindings[f'__ZN14N51NativeGamma{suffix}EjjjPKjmbj' + ('h' if flag else '')]=int(contract['helpers']['gamma_ctor'],16)
    for key in ('apply_matrix','get_lut'):bindings['_n51_color_'+key]=int(contract['helpers'][key],16)
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'NativeColorBase.h').write_text(header)
    emit_framebuffer_backend_header(contract,directory)
    return {**contract,'class':name,'symbols':{n:hex(a) for n,a in bindings.items()}}
