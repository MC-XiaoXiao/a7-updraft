"""Selected runtime-property identifiers and common gamma interface contract."""
import struct
from pathlib import Path

from project.analysis.native_abi import adrp_target,branch_target,canonical_call_args,canonical_moves,match_instructions
from project.analysis.pmgr_abi import resolve

PIXEL_PROPERTIES={'ForcePixelBacklightModulation':'forcePixelBacklightModulation',
    'OverrideLPFControls':'overrideLPFControls','LPFControlValue':'LPFControlValue',
    'LPFControl2Value':'LPFControl2Value','OverrideDPBMaxSlopes':'overrideDPBMaxSlopes',
    'DPBLPFMaxSlopeValue':'DPBLPFMaxSlopeValue','DPBMaxSlopeValue':'DPBMaxSlopeValue',
    'OverrideBacklight':'overrideBacklight','BacklightValue':'backlightValue'}
COLOR_PROPERTIES={'DisplayBrightness':'IOMFBBrightnessLevel',
    'ContrastEnhancerStrength':'IOMFBContrastEnhancerStrength',
    'BrightnessCompensationEnable':'IOMFBBrightnessCompensationEnable',
    'TemperatureCompensationEnable':'IOMFBTemperatureCompensationEnable'}


def matching_slots(image,slots,offset,pattern):
    length=4*len(pattern.split())
    return [i for i,pc in enumerate(slots) if match_instructions([(pc+offset,image.read(pc+offset,length))],pattern)]


def unique_slot(image,slots,offset,pattern):
    hits=matching_slots(image,slots,offset,pattern)
    if len(hits)!=1:raise ValueError('display ABI: framebuffer method absent or ambiguous: '+pattern)
    return hits[0]


def pixel_backlight_contract(image,classes,runtime):
    slots=classes['AppleCLCD']['slots']
    parent=classes[classes['AppleDisplayPipe']['super']]
    legacy=parent['name']=='IOMobileFramebufferLegacy'
    if legacy:
        apply_slot=unique_slot(image,slots,0,'52800008/ffe0001f f8686800 b4000040 14000000/fc000000 d65f03c0')
        vblank_slot=unique_slot(image,slots,20,'39003fff b9000bff 910023e1 91003fe2 94000000/fc000000 340001a0 '
                                'b9400be1 aa1303e0 94000000/fc000000 39403fe8 34000108 52800008/ffe0001f 8b080274')
        active_slot=unique_slot(image,slots,0,f'{image.word(slots[vblank_slot]+64):08x} 38686800 d65f03c0')
        gate='f9400000/ffc003ff 7100003f 1a9f07e2 f9400008 f9407506 90000001/9f00001f 91000021/ffc003ff d2800003 d2800004 d2800005 d61f00c0'
        requests=[]
        for i in matching_slots(image,slots,0,gate):
            pc=slots[i]+20
            action=adrp_target(pc,image.word(pc))+(image.word(pc+4)>>10 & 4095)
            prop=runtime['properties']['requestPixelBacklightModulation']
            publish=runtime['publisher_slot']
            path=(f'aa0103e2 52800008/ffe0001f 38286801 f9400008 {0xf9400108|publish<<10:08x} '
                  f'{0x52800001|prop<<5:08x} d63f0100')
            if match_instructions([(action+8,image.read(action+8,28))],path):requests.append(i)
        if len(requests)!=1:raise ValueError('display ABI: Legacy pixel-backlight request gate changed')
        request_slot=requests[0]
    else:
        apply_slot,vblank_slot,active_slot,request_slot=338,339,336,267
    wrapper=slots[apply_slot]
    w=struct.unpack('<5I',image.read(wrapper,20))
    if (w[0]&0xffe0001f!=0x52800008 or w[1:3]!=(0xf8686800,0xb4000040)
        or w[3]&0xfc000000!=0x14000000 or w[4]!=0xd65f03c0):
        raise ValueError('display ABI: pixel-backlight frame interface changed')
    apply=branch_target(wrapper+12,w[3]);calls=[]
    for offset in range(0,420,4):
        word=image.word(apply+offset)
        if word&0xfc000000==0x94000000:calls.append(resolve(image,branch_target(apply+offset,word)))
    if len(calls)!=2:raise ValueError('display ABI: pixel-backlight state transitions changed')
    transition=calls[0];word=image.word(transition+88)
    if word&0xffc003ff==0x39400109:
        power_transition=(word>>10)&4095
    elif word&0xffe0001f==0x52800009 and image.word(transition+92)==0x38696909:
        power_transition=(word>>5)&65535
    else:
        raise ValueError('display ABI: pixel-backlight power transition flag changed')
    if power_transition>=parent['instance_size']:
        raise ValueError('display ABI: pixel-backlight power flag escapes common framebuffer')
    vblank=slots[vblank_slot]
    pc=vblank+(72 if image.word(vblank+64)==0x52800001 else 80)
    call=image.word(pc)
    if call&0xfc000000!=0x94000000:
        raise ValueError('display ABI: pixel-backlight provider control changed')
    control=resolve(image,branch_target(pc,call));c=struct.unpack('<23I',canonical_moves(image.read(control,92)))
    indexed=legacy and c[3]&0xffe0001f==0x52800008 and c[4]==0x38686808
    if indexed:
        external_offset=(c[3]>>5)&65535
        c=c[:3]+c[4:]
    else:
        c=c[:22]
    external,controller,provider=c[3],c[12],c[14]
    if legacy:
        external_ok=external_offset<parent['instance_size'] if indexed else external&0xffc003ff==0x39400008
        fields_ok=(external_ok and controller&0xffc003ff==0xb9400288
                   and provider&0xffc003ff==0xf9400280)
    else:
        fields_ok=(external,controller,provider)==(0x3971d408,0xb94c0e88,0xf945d280)
    if (not fields_ok or c[:11]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,external,0x34000088,
        0xa9417bfd,0xa8c24ff4,0xd65f03c0,0xaa0103f3,0xaa0003f4,0x52800081)
        or c[11]&0xfc000000!=0x94000000 or c[12:]!=(controller,0x34ffff08,
            provider,0xf9400008,0xf942b503,0xaa1303e1,0x52800022,
            0xa9417bfd,0xa8c24ff4,0xd61f0060)):
        raise ValueError('display ABI: provider modulation control is not common-state only')
    dpb=classes['DPBDriverV1']
    if image.read(dpb['slots'][45],8)!=struct.pack('<2I',0x52800000,0xd65f03c0):
        raise ValueError('display ABI: A7 DPB subtitle capability changed')
    return {'apply_slot':apply_slot,'active_slot':active_slot,'request_slot':request_slot,'vblank_slot':vblank_slot,
        'apply_evidence':hex(apply),'transition_evidence':hex(transition),'update_evidence':hex(calls[1]),
        'vblank_evidence':hex(vblank),'power_transition_field':power_transition,
        'custom_params_bytes':32,'max_subtitle_regions':0,'dpb_kind':1,
        'entries':{'pixel_control':hex(control),**{'dpb_'+name:hex(dpb['slots'][slot]) for name,slot in
            (('start',27),('dim',29),('turn_on',30),('turn_off',31),('regions',40))}},
        'h7_hardware_or_tail_imported':False}


def pointer_property_names(image,name):
    candidates=[]
    for start,size in image.regions('com.apple.iokit.IOMobileGraphicsFamily')[0]:
        data=image.read(start,size);prefix=struct.pack('<I',0x7101ac1f)
        at=data.find(prefix)
        while at>=0:
            if at%4==0 and at+28<=size:
                w=struct.unpack_from('<7I',data,at)
                if (w[1]&0xff00001f==0x54000008 and w[2]==0x93401c08
                    and w[3]&0x9f00001f==0x90000009 and w[4]&0xffc003ff==0x91000129
                    and w[5:]==(0xf8687920,0xd65f03c0)):
                    if start+at<name<start+at+64:candidates.append((start+at,w))
            at=data.find(prefix,at+4)
    if len(candidates)!=1:
        raise ValueError('display ABI: runtime-property name table absent or ambiguous')
    getter,w=candidates[0]
    table=adrp_target(getter+12,w[3])+((w[4]>>10)&4095)
    return table,list(struct.unpack('<108Q',image.read(table,108*8)))


def switch_property_names(image,name):
    # The publisher has special display names for grouped properties. Its ordinary
    # path returns the raw enum name through a signed-displacement jump table.
    pattern='385f73a0 94000000/fc000000 f81f83a0 14000000/fc000000 385f73a0 94000000/fc000000'
    paths=match_instructions([(name,image.read(name,0x340))],pattern)
    if len(paths)!=1:
        raise ValueError('display ABI: Legacy property name dispatch changed')
    path=paths[0]
    getter=resolve(image,branch_target(path+4,image.word(path+4)))
    prefix='d10083ff 39005fe0 39405fe8 '
    variants={36:prefix+'11020108 aa0803e1 92401c29 f103fd3f f90007e9 '
        '54000008/ff00001f 90000008/9f00001f 91000108/ffc003ff f94007eb 10000009 b8ab790a 8b0a0129 d61f0120',
        40:prefix+'11020109 aa0903e8 92401d08 f90007e8 f103fd08 '
        '54000008/ff00001f f94007eb 9000000a/9f00001f 9100014a/ffc003ff 10000008 b8ab7949 8b090108 d61f0100'}
    table_sites=[offset for offset,pattern in variants.items()
                 if match_instructions([(getter,image.read(getter,64))],pattern)]
    if resolve(image,branch_target(path+20,image.word(path+20)))!=getter or len(table_sites)!=1:
        raise ValueError('display ABI: Legacy property name jump table changed')
    table_site=getter+table_sites[0]
    table=adrp_target(table_site,image.word(table_site))+(image.word(table_site+4)>>10 & 4095)
    cases=struct.unpack('<256i',image.read(table,1024))
    pointers=[]
    for value in range(256):
        case=getter+48+cases[(value+128)&255]
        page,add,store=struct.unpack('<3I',image.read(case,12))
        if page&0x9f00001f!=0x90000008 or add&0xffc003ff!=0x91000108 or store!=0xf9000fe8:
            raise ValueError('display ABI: Legacy runtime-property string case changed')
        pointers.append(adrp_target(case,page)+(add>>10 & 4095))
    return table,pointers


def runtime_properties(image,classes):
    pipe=classes['AppleDisplayPipe']
    legacy=pipe['super']=='IOMobileFramebufferLegacy'
    signature=(0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,0xaa0203f5,0xaa0103f4,0xaa0003f3,0xaa0103e0)
    if legacy:
        entries=[pc for pc in set(pipe['slots']) if image.read(pc,32)==struct.pack('<8I',*signature)]
        if len(entries)!=1:
            raise ValueError('display ABI: Legacy runtime-property publisher absent or ambiguous')
        publisher=entries[0]
    else:
        publisher=pipe['slots'][352]
    p=struct.unpack('<19I',image.read(publisher,76))
    if p[:8]!=signature or any(p[i]&0xfc000000!=0x94000000 for i in (8,18)):
        raise ValueError('display ABI: common runtime-property publication changed')
    name=resolve(image,branch_target(publisher+72,p[18]))
    table,pointers=switch_property_names(image,name) if legacy else pointer_property_names(image,name)
    wanted=('requestPixelBacklightModulation','enableGammaCorrection','enableDither',
            'enableDarkEnhancer','enableADBEColorManager','enable2DTemperatureCorrection','brightnessCorrection','ESDThresholdMS',
            'enableAmbientLightSensorStatistics','enableSubPixelLayoutCompensation','enablePLCMode',
            *PIXEL_PROPERTIES.values(),*COLOR_PROPERTIES.values())
    framework_names=('maxAverageBpp','maxPeakBpp','DebugUInt32','DisableDisplayOptimize','EnableEven60FPSFrames')
    added_names=('brightnessCorrectionB','enableLatLeakComp','enableHighGrayOD','enableDBMMode',
                 'overdriveCompCutoff','AOTEnable','VSHHistVal')
    identifiers={label:[] for label in (*wanted,*framework_names,*added_names)}
    for value,address in enumerate(pointers):
        label=image.read(address,96).split(b'\0',1)[0].decode()
        if label in identifiers:identifiers[label].append(value)
    if any(not values for values in identifiers.values()):
        raise ValueError('display ABI: required runtime-property names are absent')
    # Some labels are aliases (22 and 23 share a name in 17H35). Recover
    # the identifier used by the actual bootstrap client rather than choose
    # one of the matching strings.
    bootstrap=[]
    # The indexed form loads each flag separately instead of keeping the
    # flag base in x21. Match the six property IDs to their common callee.
    for start,size in image.regions('com.apple.driver.AppleH7ADBE0')[0]:
        data=image.read(start,size)
        for site in match_instructions([(start,data)],'f9400008 f940d108 52800161 d63f0100'):
            indexed=image.word(site-28)==0xa9be4ff4
            entry=site-(28 if indexed else 40)
            w=struct.unpack('<57I',canonical_moves(image.read(entry,228)))
            if indexed:
                if (w[:4]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3)
                    or w[6]!=0xf947ca60 or w[13]!=0x38686a62 or w[24]!=0x52800002 or w[43]!=0x52800002):
                    continue
                positions=(14,25,54,39,33,42)
                calls=(16,27,36,41,45,56)
            else:
                if (w[:5]!=(0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,0xaa0003f3)
                    or w[6]!=0x8b080015 or (w[9]&0xffc003ff!=0xf9400260 if legacy else w[9]!=0xf947ca60)
                    or w[26]!=0x52800002 or w[45]!=0x52800002):
                    continue
                positions=(17,28,55,41,37,44)
                calls=(18,29,38,42,46,56)
            if (all(w[i]&0xffe0001f==0x52800001 for i in positions)
                and all(w[i]&0xfc000000==0x94000000 for i in calls)):
                values={label:(w[i]>>5)&65535 for label,i in zip(wanted,positions)}
                callees={resolve(image,branch_target(entry+4*i,w[i])) for i in calls}
                if len(callees)==1 and all(value in identifiers[label] for label,value in values.items()):
                    bootstrap.append((entry,values))
    if len(bootstrap)!=1:raise ValueError('display ABI: runtime bootstrap property client absent or ambiguous')
    bootstrap_entry,properties=bootstrap[0]
    for label in ('brightnessCorrection','ESDThresholdMS','enableAmbientLightSensorStatistics',
                  'enableSubPixelLayoutCompensation','enablePLCMode',*PIXEL_PROPERTIES.values(),*COLOR_PROPERTIES.values()):
        if len(identifiers[label])!=1:
            raise ValueError('display ABI: '+label+' identifier is ambiguous')
        properties[label]=identifiers[label][0]
    if any(len(identifiers[label])!=1 for label in (*framework_names,*added_names)):
        raise ValueError('display ABI: framework runtime-property identifier is ambiguous')
    return {'publisher_slot':pipe['slots'].index(publisher),'publisher_entry':hex(publisher),'property_name_entry':hex(name),
            'bootstrap_client_entry':hex(bootstrap_entry),
            ('property_name_jump_table' if legacy else 'property_name_table'):hex(table),'properties':properties,
            'framework_passthrough_properties':{label:identifiers[label][0] for label in framework_names},
            'ios13_added_properties':{label:identifiers[label][0] for label in added_names}}


def legacy_color_methods(image,classes,runtime):
    slots=classes['AppleMobileADBE0']['slots']
    def unique(offset,pattern):
        return unique_slot(image,slots,offset,pattern)
    control='f9400000/ffc003ff b40000a0 f9400008 f9409103 {} d61f0060 528058e0 72bc0000 d65f03c0'
    api={'control2':unique(0,control.format('52800042')),'control3':unique(0,control.format('52800062')),
         'brightness':unique(124,'f9400268/ffc003ff b40000a8 91000100/ffc003ff aa1403e1 52800002 94000000/fc000000'),
         'options':unique(32,'aa0103f3 aa0003f4 d2800018 f9400015/ffc003ff f9400016/ffc003ff f9400017/ffc003ff '
                            '528058e8 72bc0008 2a0203fa'),'bypass':unique(12,'aa0103f3 aa0003f4 52800008/ffe0001f f8686800 '
                            'b4000000/ff00001f 52000261 f9400008 f9406d08 52800022 d63f0100')}
    gamma=unique(0x4c,'52800008/ffe0001f 8b080299 37000016/ff00001f 39400328/ffc003ff 6b13011f')
    apply=unique(24,'f9400008 f9400108/ffc003ff d63f0100 f9400268/ffc003ff f9400108/ffc003ff f9400269/ffc003ff 9100e12a')
    clear=unique(0,'f9400008/ffc003ff b4000048 3900011f/ffc003ff 52800000 d65f03c0')
    correction=[]
    for i,pc in enumerate(slots):
        gate='f9400000/ffc003ff 2a0103e2 f9400008 f9407506 90000001/9f00001f 91000021/ffc003ff d2800003 d2800004 d2800005 d61f00c0'
        if not match_instructions([(pc,image.read(pc,40))],gate):continue
        action=adrp_target(pc+16,image.word(pc+16))+(image.word(pc+20)>>10 & 4095)
        publisher=runtime['publisher_slot']
        prop=runtime['properties']['brightnessCorrection']
        call=f'b9000114 f9400268 {0xf9400108|publisher<<10:08x} aa1303e0 {0x52800001|prop<<5:08x} aa1403e2 d63f0100'
        if match_instructions([(action+76,image.read(action+76,28))],call):correction.append(i)
    if len(correction)!=1:
        raise ValueError('display ABI: Legacy brightness correction gate absent or ambiguous')
    return api,gamma,apply,clear,correction[0]


def controller_runtime_contract(image,classes,symbols):
    runtime=runtime_properties(image,classes)
    properties=runtime['properties']
    # A color gamma interface at +96 uses the same generic state getter
    # for presence and enabled state. No H7 hardware method is imported.
    color=classes['IOMFBColorManagerDriver_Impl']
    vtable=symbols['__ZTV'+str(len(color['name']))+color['name']]
    offsets=[]
    for index in range(len(color['slots'])+2,len(color['slots'])+45):
        offset,rtti=struct.unpack('<qQ',image.read(vtable+8*index,16))
        if offset==-96 and rtti==0:offsets.append(vtable+8*(index+2))
    if len(offsets)!=1:raise ValueError('display ABI: common color gamma interface changed')
    gain_interfaces=[]
    for index in range(len(color['slots'])+2,len(color['slots'])+45):
        offset,rtti=struct.unpack('<qQ',image.read(vtable+8*index,16))
        if offset==-88 and rtti==0:gain_interfaces.append(vtable+8*(index+2))
    if len(gain_interfaces)!=1:raise ValueError('display ABI: common color gain interface changed')
    gain_getter,gain_present,gain_setter=struct.unpack('<3Q',image.read(gain_interfaces[0],24))
    gain_words=struct.unpack('<2I',image.read(gain_setter,8))
    if (canonical_moves(image.read(gain_present,8))!=struct.pack('<2I',0x52800020,0xd65f03c0)
        or gain_words[0]!=0xd1016000 or gain_words[1]&0xfc000000!=0x14000000
        or image.read(gain_getter,8)!=struct.pack('<2I',0xb943d800,0xd65f03c0)):
        raise ValueError('display ABI: common color gain accessors changed')
    present,enabled,setter=struct.unpack('<3Q',image.read(offsets[0],24))
    table_getter,table_setter=struct.unpack('<2Q',image.read(offsets[0]+24,16))
    gamma_table=gamma_table_contract(image,classes,symbols,table_getter,table_setter)
    a,b=struct.unpack('<2I',image.read(present,8))
    c,d=struct.unpack('<2I',image.read(color['slots'][51],8))
    if (a&0xffc003ff!=0x39400000 or c&0xffc003ff!=0x39400000
        or b!=0xd65f03c0 or d!=b or ((a>>10)&4095)+96!=((c>>10)&4095)
        or image.read(enabled,12)!=struct.pack('<3I',0xf85a0c08,0xf940cd01,0xd61f0020)):
        raise ValueError('display ABI: common color gamma interface getters disagree')
    parent=classes[classes['AppleDisplayPipe']['super']]
    legacy=parent['name']=='IOMobileFramebufferLegacy'
    gamma_args=((0xf9400268,0xf940bd08,0x7100029f,0x528000a9,0x1a9f1122) if legacy else
                (0x7100029f,0x528000a8,0x1a9f1102,0xf9400268,0xf940bd08))
    if canonical_call_args(image.read(setter,100))!=struct.pack('<25I',0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0103f4,
        0xaa0003f3,0xf85a0e68,0xf940cd08,0xaa1303e0,0xd63f0100,0x34000160,*gamma_args,0xaa1303e0,0x52800001,0xd63f0100,
        0x52800000,0x14000003,0x528058e0,0x72bc0000,0xa9417bfd,0xa8c24ff4,0xd65f03c0):
        raise ValueError('display ABI: common color gamma update interface changed')
    if legacy:
        api,gamma,apply,clear,correction=legacy_color_methods(image,classes,runtime)
    else:
        api={'control2':234,'control3':235,'brightness':236,'options':239,'bypass':240}
        gamma,apply,clear,correction=372,233,256,204
    slots=classes['AppleMobileADBE0']['slots']
    gamma_entry=slots[gamma]
    g=struct.unpack('<128I',canonical_moves(image.read(gamma_entry,512)))
    if g[20]==0x38686a68:
        # Indexed store of true, with the field offset in w8.
        fields=[g[i]>>5 & 65535 for i in range(len(g)-2) if g[i]&0xffe0001f==0x52800008
                and g[i+1:i+3]==(0x52800029,0x38286a69)]
    else:
        fields=[g[19]>>5 & 65535] if (g[19]&0xffe0001f==0x52800008 and g[20]==0x8b080299
            and any(g[i:i+2]==(0x52800028,0x39000328) for i in range(len(g)-1))) else []
    if len(fields)!=1:
        raise ValueError('display ABI: runtime color state-change flag changed')
    changed,=fields
    if not parent['instance_size']<=changed<classes['AppleDisplayPipe']['instance_size']:
        raise ValueError('display ABI: color state-change flag escapes common parent')
    brightness=slots[api['brightness']]
    client=brightness+(116 if image.word(brightness+116)&0xffc003ff==0xf9400268 else 124)
    cb=struct.unpack('<6I',image.read(client,24))
    if (cb[0]&0xffc003ff!=0xf9400268 or cb[1]!=0xb40000a8
        or cb[2]&0xffc003ff!=0x91000100 or cb[3:5]!=(0xaa1403e1,0x52800002)
        or cb[5]&0xfc000000!=0x94000000):
        raise ValueError('display ABI: color display-brightness interface changed')
    brightness_interface=(cb[2]>>10)&4095
    if not 104<=brightness_interface<color['instance_size']-16:
        raise ValueError('display ABI: color brightness interface escapes native color state')
    apply_state,clear_state=slots[apply],slots[clear]
    apply_words=struct.unpack('<30I',image.read(apply_state,120))
    clear_words=struct.unpack('<5I',image.read(clear_state,20))
    state_field=((apply_words[4]>>10)&4095)*8
    color_field=((apply_words[11]>>10)&4095)*8
    state_layout=(apply_words[7],apply_words[10],clear_words[2])
    # The newer state object inserts a slot before apply and an eight-byte
    # member before both fields that the native state methods access.
    layouts={(0xf9404508,0xf9403508,0x3900c11f),(0xf9404908,0xf9403908,0x3900e11f)}
    if (apply_words[4]&0xffc003ff!=0xf9400000
        or apply_words[9]&0xffc003ff!=0xf9400268
        or state_field!=((apply_words[9]>>10)&4095)*8
        or apply_words[11]&0xffc003ff!=0xf9400269
        or state_layout not in layouts
        or apply_words[6:10]!=(0xf9400008,apply_words[7],0xd63f0100,
                              0xf9400268|((state_field//8)<<10))
        or apply_words[12]!=0x9100e12a
        or clear_words!=(0xf9400008|((state_field//8)<<10),0xb4000048,
                         clear_words[2],0x52800000,0xd65f03c0)
        or not 0<state_field<classes['AppleDisplayPipe']['instance_size']-8
        or not 0<color_field<classes['AppleDisplayPipe']['instance_size']-8):
        raise ValueError('display ABI: common color state apply/clear contract changed')
    return {**runtime,'color_gamma_interface_field':96,'color_gamma_state_field':(c>>10)&4095,
        'color_gamma_state_slot':51,'color_gamma_presence_and_enabled_getters_equivalent':True,
        'color_state_apply_entry':hex(apply_state),'color_state_clear_entry':hex(clear_state),
        'color_state_object_field':state_field,'color_state_backend_field':color_field,
        'color_set_gamma_entry':hex(setter),'color_state_changed_field':changed,
        'color_gain_interface_field':88,'color_gain_present_entry':hex(gain_present),
        'color_set_gain_entry':hex(gain_setter),'brightness_correction_slot':correction,
        'color_get_gain_entry':hex(gain_getter),'pixel_backlight':pixel_backlight_contract(image,classes,runtime),
        'color_brightness_interface_field':brightness_interface,
        'color_update_brightness_entry':hex(resolve(image,branch_target(client+20,cb[5]))),
        'color_api_slots':api,
        'gamma_setter_evidence':hex(gamma_entry),
        'gamma_table':gamma_table,
        'contrast_strength':contrast_strength_contract(image,classes,symbols,properties),
        'state_query':pixel_backlight_state_contract(image,classes,symbols),
        'h7_hardware_or_tail_imported':False}


def pixel_backlight_state_contract(image,classes,symbols):
    slots=classes['AppleCLCD']['slots']
    legacy=classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy'
    slot=unique_slot(image,slots,0,'a9bd57f6 a9014ff4 a9027bfd 910083fd aa0103f3 aa0003f5 '
                     '90000008/9f00001f 91000108/ffc003ff f9400108/ffc003ff d63f0100 52800040') if legacy else 284
    entry=slots[slot]
    indexed=image.word(entry+60)==0x38686aa8
    count=62 if indexed else 61
    q=struct.unpack(f'<{count}I',canonical_moves(image.read(entry,4*count)))
    if indexed:
        mode=q[14]>>5 & 65535
        state=(0x38686aa8,0x340001a8,0x52800009 | (mode-1)<<5,0x38696aa9)
        active=(0x52800008 | (mode+36)<<5,0x38686aa0)
    else:
        state=(0x8b0802b5,0x394006a8,0x34000188,0x394002a9)
        active=(0x394096a0,)
    shift=int(indexed)
    if (q[:6]!=(0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,0xaa0103f3,0xaa0003f5)
        or q[6]&0x9f00001f!=0x90000008 or q[7]&0xffc003ff!=0x91000108
        or q[8:11]!=(0xf9400108|((slot+2)<<10),0xd63f0100,0x52800040)
        or q[11]&0xfc000000!=0x94000000
        or resolve(image,branch_target(entry+44,q[11]))!=symbols['__ZN12OSDictionary12withCapacityEj']
        or q[12:14]!=(0xb40001a0,0xaa0003f4)
        or q[14]&0xffe0001f!=0x52800008
        or q[15:23]!=(*state,
                       0x7100013f,0x1a9f07e9,0x7100051f,0x1a9f17e8)
        or q[23] not in (0x2a090100,0x2a080120)
        or q[24:30]!=(0x14000006,0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd65f03c0,0x52800000)
        or q[31:34]!=(0xaa0003e2,0xf9400288,0xf9408108)
        or q[36:39+shift]!=(0xaa1403e0,0xd63f0100,*active)
        or q[40+shift:43+shift]!=(0xaa0003e2,0xf9400288,0xf9408108)
        or q[45+shift:49+shift]!=(0xaa1403e0,0xd63f0100,0xf9400268,0xf9408108)
        or q[51+shift:]!=(0xaa1303e0,0xaa1403e2,0xd63f0100,0xf9400288,0xf9401501,
                    0xaa1403e0,0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd61f0020)):
        raise ValueError('display ABI: CLCD MIE state query changed')
    parent_table=adrp_target(entry+24,q[6])+((q[7]>>10)&4095)
    parent=struct.unpack('<Q',image.read(parent_table+8*(slot+2),8))[0]
    if parent!=classes['AppleDisplayPipe']['slots'][slot]:
        raise ValueError('display ABI: CLCD state query no longer preserves the common parent')
    for index in (30,39+shift):
        if (q[index]&0xfc000000!=0x94000000
            or resolve(image,branch_target(entry+index*4,q[index]))!=symbols['__ZN9OSBoolean11withBooleanEb']):
            raise ValueError('display ABI: CLCD state query boolean factory changed')
    keys=[]
    for index in (34,43+shift,49+shift):
        if q[index]&0x9f00001f!=0x90000001 or q[index+1]&0xffc003ff!=0x91000021:
            raise ValueError('display ABI: CLCD state key addressing changed')
        address=adrp_target(entry+index*4,q[index])+((q[index+1]>>10)&4095)
        keys.append(image.read(address,16).split(b'\0',1)[0].decode())
    if keys!=['enabled','active','MIE']:
        raise ValueError('display ABI: CLCD state dictionary keys changed')
    return {'slot':slot,'entry':hex(entry),'parent_entry':hex(parent),
        'keys':keys,'dictionary_capacity':2,'mode_forced_on':1,
        'enabled':'mode != 0 && (mode == 1 || request)',
        'active':'current PixelBacklightState.active','native_clcd_tail_imported':False}


def contrast_strength_contract(image,classes,symbols,properties):
    function=classes['AppleCLCDSetContrastEnhancerStrengthFunction']
    entry=function['slots'][16]
    w=struct.unpack('<7I',image.read(entry,28))
    if (function['super']!='AppleARMFunction' or function['instance_size']!=48
        or function['vtable_slots']!=17
        or w[:3]!=(0xb4000081,0xf9401400,0xb9400021)
        or w[3]&0xfc000000!=0x14000000
        or w[4:]!=(0x52805840,0x72bc0000,0xd65f03c0)):
        raise ValueError('display ABI: contrast-strength function forwarding changed')
    setter=branch_target(entry+12,w[3]);s=struct.unpack('<41I',canonical_moves(image.read(setter,164)))
    if (s[:4]!=(0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd)
        or s[5:12]!=(0x8b080016,0xf94002c8,0xb4000388,0xaa0103f3,
                       0xaa0003f4,0x2a0103e0,0x52800401)
        or s[12]&0xfc000000!=0x94000000
        or resolve(image,branch_target(setter+48,s[12]))!=symbols['__ZN8OSNumber10withNumberEyj']
        or s[13:16]!=(0xb40001c0,0xaa0003f5,0x52800000|(properties['IOMFBContrastEnhancerStrength']<<5))
        or s[16]&0xfc000000!=0x94000000
        or s[17:]!=(0xaa0003e1,0xf9400288,0xf9406508,0xaa1403e0,0xaa1503e2,
             0xd63f0100,0xf94002a8,0xf9401508,0xaa1503e0,0xd63f0100,
             0xf94002c0,0xf9400008,0xf9407902,0xaa1303e1,0xa9427bfd,
             0xa9414ff4,0xa8c357f6,0xd61f0040,0x52805800,0x72bc0000,
             0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd65f03c0)):
        raise ValueError('display ABI: contrast-strength publication or backend dispatch changed')
    aap=classes['AAPDriverPreH8'];aap_entry=aap['slots'][30]
    a=struct.unpack('<20I',canonical_moves(image.read(aap_entry,80)))
    slots=classes['AppleCLCD']['slots']
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        valid=a[:12]==(0xf9402008,0xf9400009,0xf9408929,0x93407c22,0xf940010a,0xf9407546,
                       0xaa0803e0,0xaa0903e1,0xd2800003,0xd2800004,0xd2800005,0xd61f00c0)
        slot=unique_slot(image,slots,12,'528a0c28 72a82888 6b08003f 540001c1')
    else:
        valid=(a[:8]==(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0103f3,
                       0xf9402014,0x52802201,0x52800022,0xd2800003)
            and a[8]&0xfc000000==0x94000000
            and resolve(image,branch_target(aap_entry+32,a[8]))==symbols['__ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm']
            and a[9:]==(0xaa0003e1,0x93407e62,0xf9400288,0xf9407506,0xaa1403e0,
             0xd2800003,0xd2800004,0xd2800005,0xa9417bfd,0xa8c24ff4,0xd61f00c0))
        slot=337
    if aap_entry!=classes['AAPDriver_Impl']['slots'][30] or not valid:
        raise ValueError('display ABI: A7 contrast-strength gate changed')
    query=slots[slot];q=struct.unpack('<8I',image.read(query,32))
    if (q[3:7]!=(0x528a0c28,0x72a82888,0x6b08003f,0x540001c1)
        and q[:4]!=(0x528a0c28,0x72a82888,0x6b08003f,0x540000a1)):
        raise ValueError('display ABI: contrast-strength function tag changed')
    return {'query_slot':slot,'query_entry':hex(query),'tag':0x41445061,
        'function_entry':hex(entry),'function_slot':16,'source_owner_field':40,
        'setter_evidence':hex(setter),'property':properties['IOMFBContrastEnhancerStrength'],
        'aap_slot':30,'aap_entry':hex(aap_entry),'native_clcd_tail_imported':False}


def legacy_gamma_table(image,classes,symbols,writer):
    def matches(pc,pattern):
        return bool(match_instructions([(pc,image.read(pc,4*len(pattern.split())))],pattern))
    def callee(pc):
        return resolve(image,branch_target(pc,image.word(pc)))
    prefix='d100c3ff a9027bfd 910083fd f81f83a0 381f73a1 b90013e2 b9000fe3 b9400fe8 '
    tail=' b8297808 a9427bfd 9100c3ff d65f03c0'
    writers=('f85f83a0 385f73a1 b9000be8 94000000/fc000000 b98013e9 b9400be8',
             'b9000be8 f85f83a0 385f73a1 94000000/fc000000 b9400be8 b98013e9')
    if not any(matches(writer,prefix+middle+tail) for middle in writers):
        raise ValueError('display ABI: Legacy gamma channel writer changed')
    accessor=callee(writer+0x2c)
    if not matches(accessor,'d10083ff a9017bfd 910043fd f90007e0 39001fe1 f94007e0 39401fe1 '
                   '94000000/fc000000 a9417bfd 910083ff d65f03c0'):
        raise ValueError('display ABI: Legacy gamma channel accessor changed')
    choose=callee(accessor+0x1c)
    original='d10083ff f9000be0 39003fe1 39403fe8 aa0803e9 f1000d3f f90003e9 540002a8 '
    if matches(choose,original+
                   '90000008/9f00001f 91000108/ffc003ff f94003eb 10000009 b8ab790a 8b0a0129 d61f0120 '
                   'f9400be8 f9000fe8 1400000c f9400be8 91000108/ffc003ff f9000fe8 14000008 '
                   'f9400be8 91000108/ffc003ff f9000fe8 14000004 f9000fff 14000002 f9000fff f9400fe0 910083ff d65f03c0'):
        table_pc,first,second=choose+32,choose+76,choose+92
    elif matches(choose,'d10083ff f9000be0 39003fe1 39403fe8 71000109 aa0903e8 92401d08 f90003e8 '
                  'f1000d08 540002a8 f94003eb 9000000a/9f00001f 9100014a/ffc003ff 10000008 b8ab7949 8b090108 d61f0100 '
                  'f9400be8 f9000fe8 1400000d f9400be8 91000108/ffc003ff f9000fe8 14000009 '
                  'f9400be8 91000108/ffc003ff f9000fe8 14000005 f9000fff 14000003 f9000fff 14000001 f9400fe0 910083ff d65f03c0'):
        table_pc,first,second=choose+44,choose+84,choose+100
    else:
        raise ValueError('display ABI: Legacy gamma channel selection changed')
    table=adrp_target(table_pc,image.word(table_pc))+(image.word(table_pc+4)>>10 & 4095)
    stride=image.word(first)>>10 & 4095
    if struct.unpack('<4i',image.read(table,16))!=(16,28,44,60) or (image.word(second)>>10 & 4095)!=2*stride:
        raise ValueError('display ABI: Legacy gamma channel table or strides changed')
    entries={}
    saved_fields={}
    slots=classes['AppleMobileADBE0']['slots']
    for slot,pc in enumerate(slots):
        if not matches(pc,'d10083ff a9017bfd 910043fd b4000001/ff00001f aa0103e2 f9400000/ffc003ff '
                       'f9400008 f9407506 90000001/9f00001f 91000021/ffc003ff'):
            continue
        action=adrp_target(pc+32,image.word(pc+32))+(image.word(pc+36)>>10 & 4095)
        if matches(action+28,'52800008/ffe0001f 8b080281 aa1303e0 52800002/ffe0001f 94000000/fc000000'):
            role,field,size,call='get',28,40,44
        elif matches(action+16,'52800008/ffe0001f 8b080000 52800002/ffe0001f 94000000/fc000000 '
                     'f9400268 f9400101/ffc003ff aa1303e0 a9417bfd a8c24ff4 d61f0020'):
            role,field,size,call='set',16,24,28
        else:
            continue
        if (image.word(action+size)>>5 & 65535)!=3*stride or callee(action+call)!=symbols['_memcpy']:
            continue
        if role in entries:raise ValueError('display ABI: ambiguous public gamma table method')
        entries[role]=slot
        saved_fields[role]=image.word(action+field)>>5 & 65535
        if role=='set':entries['apply']=image.word(action+36)>>10 & 4095
    if set(entries)!={'get','set','apply'} or saved_fields['get']!=saved_fields['set'] or stride!=257*4:
        raise ValueError('display ABI: public gamma table transfers disagree')
    return {'public_getter_slot':entries['get'],'public_setter_slot':entries['set'],'apply_slot':entries['apply']}


def gamma_table_contract(image,classes,symbols,color_getter,color_setter):
    read=struct.unpack('<2I',image.read(color_getter,8))
    if (read[0]!=0xd1018000 or read[1]&0xfc000000!=0x14000000
        or image.read(color_setter,12)!=struct.pack('<3I',0x528058e0,0x72bc0000,0xd65f03c0)):
        raise ValueError('display ABI: color gamma table interface changed')
    getter=resolve(image,branch_target(color_getter+4,read[1]))
    body=[(getter,image.read(getter,256))]
    utilities=[]
    for args in ('aa1303e0 aa1503e1 aa1703e2','aa1503e1 aa1703e2 aa0003e3 aa1303e0'):
        for site in match_instructions(body,args+' 94000000/fc000000'):
            call=site+4*len(args.split())
            utilities.append(resolve(image,branch_target(call,image.word(call))))
    if len(utilities)!=1:raise ValueError('display ABI: gamma channel table writer changed')
    public={'public_getter_slot':197,'public_setter_slot':198}
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        public=legacy_gamma_table(image,classes,symbols,utilities[0])
    elif image.read(utilities[0],40)!=struct.pack('<10I',0x91202008,0x91101009,0x7100003f,
        0x9a8013ea,0x7100043f,0x9a8a0129,0x7100083f,0x9a890108,0xb822d903,0xd65f03c0):
        raise ValueError('display ABI: gamma table channel strides changed')
    dpb=classes['DPBDriverV1'];table=symbols['__ZTV11DPBDriverV1']+8*(len(dpb['slots'])+4)
    adjustment,rtti=struct.unpack('<qQ',image.read(table-16,16))
    if (adjustment,rtti)!=(-64,0):raise ValueError('display ABI: DPB gamma interface adjustment changed')
    dpb_getter,dpb_setter=struct.unpack('<2Q',image.read(table+24,16))
    for entry in (dpb_getter,dpb_setter):
        w=struct.unpack('<2I',image.read(entry,8))
        if w[0]!=0xd1010000 or w[1]&0xfc000000!=0x14000000:
            raise ValueError('display ABI: DPB gamma table forwarding changed')
    return {'bytes':3*257*4,'channels':3,'samples_per_channel':257,
        'channel_stride':1028,'channel_writer':hex(utilities[0]),
        **public,
        'entries':{'dpb_get_gamma_table':hex(dpb_getter),'dpb_set_gamma_table':hex(dpb_setter),
            'color_get_gamma_table':hex(color_getter),'color_set_gamma_table':hex(color_setter)}}


def emit_controller_runtime_header(contract,directory: Path):
    header='''/* Runtime identifiers recovered by name from the selected iOS 13 image. */
#pragma once
#include <IOKit/IOService.h>
namespace N51H4 { struct GammaTable; }
namespace N51ControllerRuntimeABI {
enum Property : uint32_t {
'''
    for label,value in contract['properties'].items():
        if label in ('requestPixelBacklightModulation','enableGammaCorrection','enableDither',
                     'enableDarkEnhancer','enableADBEColorManager','enable2DTemperatureCorrection'):
            header+=f'    {label[0].upper()+label[1:]}={value},\n'
    header+='};\nconstexpr uint32_t BrightnessCorrection='+str(contract['properties']['brightnessCorrection'])+''';
constexpr uint32_t ESDThresholdMS='''+str(contract['properties']['ESDThresholdMS'])+''';
constexpr uint32_t EnableAmbientLightSensorStatistics='''+str(contract['properties']['enableAmbientLightSensorStatistics'])+''';
constexpr uint32_t EnableSubPixelLayoutCompensation='''+str(contract['properties']['enableSubPixelLayoutCompensation'])+''';
constexpr uint32_t EnablePLCMode='''+str(contract['properties']['enablePLCMode'])+''';
constexpr unsigned ColorGammaInterfaceField='''+str(contract['color_gamma_interface_field'])+''';
constexpr unsigned ColorGainInterfaceField='''+str(contract['color_gain_interface_field'])+''';
constexpr unsigned ColorBrightnessInterfaceField='''+str(contract['color_brightness_interface_field'])+''';
inline void markColorStateChanged(void *owner) {
    const uint8_t value=1;
    __builtin_memcpy(static_cast<uint8_t *>(owner)+'''+str(contract['color_state_changed_field'])+''',&value,1);
}
'''+f'constexpr uint32_t ContrastEnhancerFunctionTag={contract["contrast_strength"]["tag"]};\n'+''.join(f'constexpr uint32_t {name}={contract["properties"][label]};\n'
    for name,label in {**PIXEL_PROPERTIES,**COLOR_PROPERTIES}.items())+'''
inline bool pixelBacklightPowerTransition(const void *owner) {
    bool value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+'''+str(
        contract['pixel_backlight']['power_transition_field'])+''',1);return value;
}
}
namespace N51H4 { struct PixelBacklightParams; }
extern "C" void n51_controller_pixel_control(void *,bool);
extern "C" bool n51_controller_dpb_start(OSObject *,UInt32,UInt32);
extern "C" bool n51_controller_dpb_dim(OSObject *,UInt32 *,bool *);
extern "C" void n51_controller_dpb_turn_on(OSObject *,N51H4::PixelBacklightParams *);
extern "C" void n51_controller_dpb_turn_off(OSObject *,bool,N51H4::PixelBacklightParams *);
extern "C" IOReturn n51_controller_dpb_regions(OSObject *,const void *,UInt32);
extern "C" UInt32 n51_controller_color_get_gain(void *);
extern "C" void n51_controller_color_update_brightness(void *,UInt32,bool);
extern "C" IOReturn n51_controller_color_set_gamma(void *,bool);
extern "C" bool n51_controller_color_gain_present(void *);
extern "C" IOReturn n51_controller_color_set_gain(void *,UInt32);
class N51NativeDisplayPipe;
extern "C" IOReturn n51_controller_apply_color_state(N51NativeDisplayPipe *);
extern "C" IOReturn n51_controller_clear_color_state(N51NativeDisplayPipe *);
extern "C" IOReturn n51_controller_aap_strength(OSObject *,UInt32);
extern "C" IOReturn n51_controller_dpb_get_gamma_table(void *,N51H4::GammaTable *);
extern "C" IOReturn n51_controller_dpb_set_gamma_table(void *,const N51H4::GammaTable *);
extern "C" IOReturn n51_controller_color_get_gamma_table(void *,N51H4::GammaTable *);
extern "C" IOReturn n51_controller_color_set_gamma_table(void *,const N51H4::GammaTable *);
'''
    directory.joinpath('NativeControllerRuntime.h').write_text(header)
