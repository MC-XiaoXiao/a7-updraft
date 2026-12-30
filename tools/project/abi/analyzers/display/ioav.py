"""Recover the selected internal-display IOAV prefix and reuse its methods."""
from pathlib import Path

from project.abi.core import adrp_target, branch_target, match_instructions, resolve


def paired_initializer(image, entry, initialize):
    pair=image.word(entry+0x40);mode=image.word(entry+0x3c)
    stores=[image.word(entry+offset) for offset in (0x50,0x5c,0x9c)]
    if (pair&0xffc07fff!=0xa900527f or mode&0xffc003ff!=0xb9000276
        or any(w&0xffc003ff!=0xf9000260 for w in stores)
        or image.word(entry+0x94)!=0xd2800000
        or image.word(entry+0x98)&0xfc000000!=0x94000000):
        raise ValueError('display ABI: IOAV common initialization fields changed')
    active=((pair>>15)&127)*8
    fields={'active':active,'provider':active+8,'mode':((mode>>10)&4095)*4}
    for name,word in zip(('gate','loop','serializer'),stores):fields[name]=((word>>10)&4095)*8
    notification=adrp_target(entry+0x108,image.word(entry+0x108))
    add=image.word(entry+0x10c)
    if (image.word(entry+0x108)&0x9f00001f!=0x90000016 or add&0xffc003ff!=0x910002d6):
        raise ValueError('display ABI: IOAV notification callback changed')
    notification+=(add>>10)&4095
    # The native subclass installs callback/context immediately after common
    # initialization. N51 has neither KSF callback nor callback context.
    callback_store=image.word(initialize+52)
    if callback_store&0xffc07fff!=0xa9004eb4:
        raise ValueError('display ABI: IOAV internal callback fields changed')
    fields['callback']=((callback_store>>15)&127)*8;fields['context']=fields['callback']+8
    # Native matching notification queries the interface mode before enqueue.
    query=image.word(notification+0x38)
    if (image.word(notification+0x34)!=0xf9400008
        or query&0xffc003ff!=0xf9400108
        or image.word(notification+0x3c)!=0xd63f0100):
        raise ValueError('display ABI: IOAV interface mode query changed')
    return fields, notification, entry+0x98, (query>>10)&4095


def stack_initializer(image, entry, initialize):
    # Same fields, but separate stores through a saved this pointer.
    def non_sp_stores(start, limit):
        out = []
        for off in range(0, limit, 4):
            pc = start + off
            w = image.word(pc)
            if w == 0xd65f03c0:
                break
            if (w & 0x3b000000) == 0x39000000 and ((w >> 22) & 3) == 0:
                rn = (w >> 5) & 31
                sz = 1 << (w >> 30)
                uimm = ((w >> 10) & 4095) * sz
                if rn != 31 and 16 <= uimm <= 72:
                    out.append((pc, sz, uimm))
        return out

    entry_stores = non_sp_stores(entry, 0x180)
    init_stores = non_sp_stores(initialize, 0x100)
    if len(entry_stores) != 6 or len(init_stores) != 2:
        raise ValueError('display ABI: IOAV field store count changed')
    names = ('mode', 'active', 'provider', 'gate', 'loop', 'serializer')
    fields = {name: off for name, (_, _, off) in zip(names, entry_stores)}
    fields['callback'], fields['context'] = init_stores[0][2], init_stores[1][2]
    ser_pc = entry_stores[5][0]
    factory_call = next(pc for pc in range(ser_pc - 4, entry, -4) if (image.word(pc) >> 26) == 0x25)
    callbacks = set()
    for off in range(0, 0x2c0, 4):
        pc = entry + off
        w = image.word(pc)
        if w == 0xd65f03c0:
            break
        if (w & 0x9f000000) == 0x90000000:
            w2 = image.word(pc + 4)
            if (w2 & 0xffc00000) == 0x91000000 and ((w2 >> 5) & 31) == (w & 31):
                target = adrp_target(pc, w) + ((w2 >> 10) & 4095)
                if entry < target < entry + 0x1000:
                    callbacks.add(target)
    if len(callbacks) != 1:
        raise ValueError('display ABI: IOAV matching notification callback absent or ambiguous')
    notification = callbacks.pop()
    pattern = ('f9400109 f9400129/ffc003ff aa0803e0 d63f0120 f9400be8 '
               'b940010a/ffc003ff 6b0a0000/ffffffe0')
    hits = match_instructions([(notification, image.read(notification, 0x100))], pattern)
    if len(hits) != 1 or (image.word(hits[0]+20)>>10 & 4095)*4 != fields['mode']:
        raise ValueError('display ABI: IOAV interface mode comparison changed')
    return fields, notification, factory_call, image.word(hits[0]+4)>>10 & 4095


def stack_initializer_arm64_15(image, entry, initialize):
    # The compiler reloads this from the stack into x0 for the initial
    # fields, then x8 for each factory result.
    def match(pc, signature):
        end = pc
        while image.word(end) != 0xd65f03c0:
            end += 4
        hit, = match_instructions([(pc, image.read(pc, end - pc))], signature)
        return hit

    def field(pc, width):
        return ((image.word(pc) >> 10) & 4095) * width

    state = match(entry, 'b9000008/ffc003ff d2800001 f900001f/ffc003ff f85e83a8 f9000008/ffc003ff')
    fields = {'mode': field(state, 4), 'active': field(state + 8, 8),
              'provider': field(state + 16, 8)}
    store = 'f94003e8/ffc003ff f9000100/ffc003ff f9400108/ffc003ff b5000008/ff00001f'
    if image.darwin_version.startswith(('Darwin Kernel Version 22.', 'Darwin Kernel Version 23.')):
        store='f94003e8/ffc003ff f9000100/ffc003ff f9400108/ffc003ff f1000108 1a9f07e8 37000008/fff8001f'
    gate = state + 20
    loop = next(pc for pc in range(gate+4,gate+80,4) if image.word(pc)>>26==37)
    factory = match(entry, 'd2800000 94000000/fc000000 ' + store) + 4
    for name, pc in (('gate', gate), ('loop', loop), ('serializer', factory)):
        fields[name] = field(pc + 8, 8)
    callbacks = match(initialize, 'f94003e9/ffc003ff f94003e8/ffc003ff f9000128/ffc003ff '
                      'f94003e8/ffc003ff f9000128/ffc003ff 52800028')
    fields['callback'] = field(callbacks + 8, 8)
    fields['context'] = field(callbacks + 16, 8)
    notification_ref = ('90000009/9f00001f 91000129/ffc003ff f90003e9/ffc003ff f81f03a0'
                        if image.darwin_version.startswith('Darwin Kernel Version 23.') else
                        '9000000a/9f00001f 9100014a/ffc003ff f90003ea/ffc003ff f81f03a0')
    pc = match(entry, notification_ref)
    notification = adrp_target(pc, image.word(pc)) + ((image.word(pc + 4) >> 10) & 4095)
    query = match(notification, 'f9400008 f9400108/ffc003ff d63f0100 '
                  'f94003e8/ffc003ff b9400108/ffc003ff 6b080008')
    if field(query + 16, 4) != fields['mode']:
        raise ValueError('display ABI: IOAV interface mode comparison changed')
    return fields, notification, factory, field(query + 4, 1)


def frequency_entry(image, gate_field):
    # The mobile timing backend writes the new frequency on the stack. The
    # controller passes it to IOAV only when it differs from its cached value.
    regions = [(pc, image.read(pc, size)) for pc, size in image.regions(image.adbe_provider)[0]]
    pattern = ('b94002a8/ffc003ff b9401fe1 6b01011f 54000000/ff00001f f94002a0 '
               '94000000/fc000000 34000000/ff00001f')
    indexed = ('b9400288 b85ec3a1 6b01011f 54000000/ff00001f 52800008/ffe0001f f8686a60 '
               '94000000/fc000000 34000000/ff00001f')
    hits = [pc+offset for body,offset in ((pattern,20),(indexed,24)) for pc in match_instructions(regions,body)]
    if len(hits) != 1:
        raise ValueError('display ABI: mobile display frequency notification absent or ambiguous')
    call = hits[0]
    entry = resolve(image,branch_target(call,image.word(call)))
    if image.word(entry + 24) == 0xf90007e8 and image.word(entry) == 0xd10143ff:
        body = [(entry, image.read(entry, 160))]
        gate, = match_instructions(body, 'f90007e8 f9400109/ffc003ff f9000be9 f9400108 f9404d08')
        command, = match_instructions(body, 'f9400008 f9407508 d2800005 aa0503e3 aa0503e4 d63f0100')
        load = image.word(gate + 4)
    elif image.word(entry) == 0xd10143ff:
        load = image.word(entry+24)
        if (load & 0xffc003ff != 0xf9400109 or image.word(entry+32) != 0xf9404d4a
                or image.word(entry+120) != 0xf940756b or image.word(entry+148) != 0xd63f0160):
            raise ValueError('display ABI: IOAV frequency action or command gate method changed')
    else:
        load = image.word(entry+16)
        if load & 0xffc003ff != 0xf9400014 or image.word(entry+48) != 0xf9407506:
            raise ValueError('display ABI: IOAV frequency command gate method changed')
    if (load>>10 & 4095)*8 != gate_field:
        raise ValueError('display ABI: IOAV frequency and initialization gate fields differ')
    return entry


def ioav_contract(image,classes,symbols,lifecycle,asynchronous):
    base=classes['IOAVHandler'];internal=classes['IOAVHandlerInternalDisplay']
    if (base['instance_size']!=64 or internal['instance_size']!=80
        or len(base['slots'])!=21 or len(internal['slots'])!=22
        or internal['slots'][14]!=base['slots'][14]):
        raise ValueError('display ABI: IOAV handler inheritance changed')
    entry=base['slots'][15]
    extract = stack_initializer if image.word(entry) == 0xd102c3ff else paired_initializer
    if image.word(entry) == 0xd10283ff:
        extract = stack_initializer_arm64_15
    fields,notification,call,mode_slot=extract(image,entry,internal['slots'][21])
    if (sorted(fields.values())!=[16,24,32,40,48,56,64,72]
        or fields['context']+8!=internal['instance_size']):
        raise ValueError('display ABI: IOAV fields overlap or escape native prefix')
    factory=resolve(image,branch_target(call,image.word(call)))
    if factory!=int(asynchronous['factory_entry'],16):
        raise ValueError('display ABI: IOAV no longer uses the common asynchronous scheduler')
    if mode_slot>=len(classes['IOAVVideoInterface']['slots']):
        raise ValueError('display ABI: IOAV interface mode escapes its vtable')
    return {'native_class':internal['name'],'instance_size':internal['instance_size'],
        'virtual_count':len(internal['slots']),'fields':fields,'initialize':hex(entry),
        'notification':hex(notification),'scheduler_factory':hex(factory),
        'frequency_entry':hex(frequency_entry(image,fields['gate'])),
        'scheduler_class':'IOAsynchronousScheduler','interface_mode_slot':mode_slot,
        'lifecycle':{'c2':hex(lifecycle[0]),'d2':hex(lifecycle[1])},
        'scope':'Native IOAV interface handling; source owns provider, notifications and queued arguments'}


def emit_ioav_facade(contract,classes,symbols,directory: Path):
    name='N51NativeIOAV';base=classes[contract['native_class']];bindings={}
    header='''/* Generated from the selected internal-display IOAV ABI. */
#pragma once
#include <IOKit/IOService.h>
#include <IOKit/IOCommandGate.h>
extern "C" IOReturn n51_controller_ioav_frequency(OSObject *,UInt32);
class N51NativeIOAV : public OSObject {
    OSDeclareDefaultStructors(N51NativeIOAV)
    alignas(8) UInt8 nativeState['''+str(base['instance_size'])+''' - sizeof(OSObject)];
protected:
    bool init() override;
    void free() override;
'''
    for slot,suffix in ((13,'4initEv'),(14,'4freeEv')):
        bindings[f'__ZN{len(name)}{name}{suffix}']=base['slots'][slot]
    for slot in range(15,contract['virtual_count']):
        typed={16:('interfaceMatched','virtual void interfaceMatched(IOService *);','16interfaceMatchedEP9IOService'),
               17:('interfaceTerminated','virtual void interfaceTerminated(IOService *);','19interfaceTerminatedEP9IOService'),
               20:('disconnectInterface','virtual IOReturn disconnectInterface();','19disconnectInterfaceEv')}
        if slot in typed:
            method,declaration,suffix=typed[slot]
            header+='    '+declaration+f' // native slot {slot}\n'
            bindings[f'__ZN{len(name)}{name}{suffix}']=base['slots'][slot]
            continue
        method=f'inheritedSlot{slot}'
        header+=f'    virtual void {method}(); // inheritance only, slot {slot}\n'
        bindings[f'__ZN{len(name)}{name}{len(method)}{method}Ev']=base['slots'][slot]
    header+='};\n'+f'static_assert(sizeof(N51NativeIOAV)=={base["instance_size"]},"native IOAV prefix");\n'
    bindings['_n51_controller_ioav_frequency']=int(contract['frequency_entry'],16)
    for suffix,key in (('C2EPK11OSMetaClass','c2'),('D2Ev','d2')):
        bindings[f'__ZN{len(name)}{name}{suffix}']=int(contract['lifecycle'][key],16)
    for key in ('gMetaClass','metaClass','superClass'):
        bindings[f'__ZN{len(name)}{name}{len(key)}{key}E']=symbols[f'__ZN26IOAVHandlerInternalDisplay{len(key)}{key}E']
    bindings[f'__ZNK{len(name)}{name}12getMetaClassEv']=base['slots'][7]
    bindings[f'__ZTV{len(name)}{name}']=symbols['__ZTV26IOAVHandlerInternalDisplay']
    header+='''namespace N51IOAVABI {
template<class T> T read(const void *owner,unsigned offset) {
    T value;__builtin_memcpy(&value,static_cast<const UInt8 *>(owner)+offset,sizeof(value));return value;
}
template<class T> void write(void *owner,unsigned offset,T value) {
    __builtin_memcpy(static_cast<UInt8 *>(owner)+offset,&value,sizeof(value));
}
inline void clear(void *owner) {
    __builtin_memset(static_cast<UInt8 *>(owner)+sizeof(OSObject),0,sizeof(N51NativeIOAV)-sizeof(OSObject));
}
'''
    header+=f'''inline UInt32 interfaceMode(IOService *interface) {{
    using Query=UInt32 (*)(IOService *);
    const Query *table;__builtin_memcpy(&table,static_cast<void *>(interface),sizeof(table));
    return table[{contract['interface_mode_slot']}](interface);
}}
'''
    for key,offset in contract['fields'].items():header+=f'constexpr unsigned {key}={offset};\n'
    header+='}\n'
    directory.joinpath('NativeIOAV.h').write_text(header)
    return {**contract,'symbols':{key:hex(value) for key,value in bindings.items()}}
