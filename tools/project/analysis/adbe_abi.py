"""Selected-provider ABI for the generic ADBE base; no H7 hardware reuse."""
from __future__ import annotations

import struct
from pathlib import Path

from project.analysis.native_abi import canonical_call_args, ProviderImage, adrp_target


# Source names describe adapter operations, not recovered Apple symbols.
# Unused trivial hardware entries retain their original zero/no-op behavior.
H6_METHODS={
    18:'void saveRegisters()',19:'void restoreRegisters()',
    27:'UInt32 hardwareEntry27()',28:'void setOutputMode(UInt32)',29:'void hardwareEntry29()',
    32:'void setChannels(UInt32,UInt32,UInt32)',33:'UInt32 hardwareEntry33()',
    34:'void enableInterrupt()',35:'void setControl23(bool)',36:'void setControl19(bool)',
    37:'void setControl18(bool)',38:'void hardwareEntry38()',
    39:'IOReturn setFrameTiming(UInt32,UInt32,UInt32,bool,UInt32 *)',
    40:'bool timingsEnabled()',41:'UInt32 hardwareEntry41()',42:'UInt32 hardwareEntry42()',
    43:'bool hardwareCondition43()',44:'IOReturn hardwareEntry44()',
    45:'IOReturn setBlockState(UInt32,bool,bool *)',55:'void setCRCEnabled(bool)',
    56:'UInt32 readCRC()',61:'UInt32 acknowledgeInterrupt()',
    64:'void readBlockStates()',65:'void setControl31(bool)',
}
CALLED_METHODS={
    15:('void registerAccess(bool)','14registerAccessEb'),
    23:('UInt32 readRegister(UInt32)','12readRegisterEj'),
    24:('void writeRegister(UInt32,UInt32)','13writeRegisterEjj'),
    46:('UInt32 outputMode()','10outputModeEv'),
    52:('bool blockEnabled(UInt32)','12blockEnabledEj'),
    54:('bool blockSupported(UInt32)','14blockSupportedEj'),
    58:('void writeTimings(const N51ADBETiming &)','12writeTimingsERK13N51ADBETiming'),
    59:('void timings(bool)','7timingsEb'),
    60:('N51ADBETiming readTimings()','11readTimingsEv'),
    63:('bool initDriver(IOService *,void *)','10initDriverEP9IOServicePv'),
}


def timing_contract(image: ProviderImage,base: dict) -> dict:
    # These generic methods contain no absolute addresses. Verify every
    # instruction: slot 60 returns eight u32 words through hidden X8, while
    # slot 58 packs their low 16 bits into four timing registers.
    setter=[0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0103f3,0xaa0003f4,0x79400022,
        0xb9401028,0x33103d02,0xf9400008,0xf9406108,0x52800181,0xd63f0100,
        0xb9401a68,0x79401262,0x33103d02,0xf9400288,0xf9406108,0xaa1403e0,
        0x52800201,0xd63f0100,0x79401a62,0xb9401e68,0x33103d02,0xf9400288,
        0xf9406108,0xaa1403e0,0x52800281,0xd63f0100,0x79400a62,0xb9401668,
        0x33103d02,0xf9400288,0xf9406103,0xaa1403e0,0x52800301,0xa9417bfd,
        0xa8c24ff4,0xd61f0060]
    getter=[0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3,0xaa0803f4,0xf9400008,
        0xf9405d08,0x52800181,0xd63f0100,0x12003c08,0xb9000288,0x53107c08,
        0xb9001288,0xf9400268,0xf9405d08,0xaa1303e0,0x52800201,0xd63f0100,
        0x53107c08,0xb9001a88,0x12003c08,0xb9000a88,0xf9400268,0xf9405d08,
        0xaa1303e0,0x52800281,0xd63f0100,0x12003c08,0xb9000e88,0x53107c08,
        0xb9001e88,0xf9400268,0xf9405d08,0xaa1303e0,0x52800301,0xd63f0100,
        0x12003c08,0xb9000688,0x53107c08,0xb9001688,0xa9417bfd,0xa8c24ff4,0xd65f03c0]
    for slot,words in ((58,setter),(60,getter)):
        if canonical_call_args(image.read(base['slots'][slot],len(words)*4))!=struct.pack('<'+'I'*len(words),*words):
            raise ValueError('display ABI: generic ADBE timing value/call ABI changed')
    return {'setter_slot':58,'getter_slot':60,'value_bytes':32,'word_count':8,
        'return_register':'X8 indirect result pointer','registers':[12,16,20,24],
        'word_pairs':[[0,4],[2,6],[3,7],[1,5]],
        'setter':hex(base['slots'][58]),'getter':hex(base['slots'][60])}


def initialization_contract(image: ProviderImage,classes: dict,symbols: dict) -> dict:
    entry=classes['ADBE0Driver_Impl']['slots'][63]
    expected=[0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0203f4,0xaa0003f3,
        None,None,0xf9406d08,0x52800023,0xd63f0100,0x34000160,0xf9400268,
        0xf9410908,0xaa1303e0,0xaa1403e1,0xd63f0100,0xf9400268,0xf9410108,
        0xaa1303e0,0xd63f0100,0x52800020,0xa9417bfd,0xa8c24ff4,0xd65f03c0]
    page = expected.index(None)
    if image.read(entry,4) == struct.pack('<I',0xa9bd57f6):
        # The initializer keeps the Block return value in x21 across the
        # two hardware calls, then returns it on both paths.
        expected = [0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,*expected[3:10],
                    0xaa0003f5,0x34000140,*expected[11:20],0xaa1503e0,
                    0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd65f03c0]
        page = expected.index(None)
    words = struct.unpack(f'<{len(expected)}I',canonical_call_args(image.read(entry,4*len(expected))))
    if (any(value is not None and word!=value for word,value in zip(words,expected))
        or words[page]&0x9f00001f!=0x90000008 or words[page+1]&0xffc003ff!=0x91000108):
        raise ValueError('display ABI: ADBE provider/profile initialization changed')
    table=adrp_target(entry+4*page,words[page])+((words[page+1]>>10)&4095)
    if table!=symbols['__ZTV5Block']:
        raise ValueError('display ABI: ADBE initializer no longer calls generic Block')
    target=struct.unpack('<Q',image.read(table+216,8))[0]
    if target!=classes['Block']['slots'][25]:
        raise ValueError('display ABI: ADBE generic Block initializer slot changed')
    return {'entry':hex(entry),'block_initializer':hex(target),'block_type':1,
        'profile_support_slot':66,'read_hardware_states_slot':64,
        'arguments':['provider','SoC profile'],'register_mapping':'Selected by the profile blockIndex(1)'}


def adbe_contract(image: ProviderImage,classes: dict,symbols: dict,lifecycle: tuple[int,int]) -> dict:
    base=classes['ADBE0Driver_Impl'];pure=symbols['___cxa_pure_virtual']
    if (base['super']!='ADBE0Driver' or base['instance_size']!=96 or len(base['slots'])!=67
        or classes['ADBE0Driver']['super']!='Block' or classes['ADBE0Driver']['instance_size']!=56
        or classes['Block']['super']!='OSObject' or classes['Block']['instance_size']!=56
        or classes['OSObject']['instance_size']!=16 or len(classes['OSObject']['slots'])!=15):
        raise ValueError('display ABI: generic ADBE inheritance/layout changed')
    abstract=[s for s,address in enumerate(base['slots']) if address==pure]
    if abstract!=[27,28,29,*range(32,45),55,56,61,64,65]:
        raise ValueError('display ABI: generic ADBE hardware interface changed')
    if image.read(base['slots'][15],8)!=struct.pack('<2I',0x3900c001,0xd65f03c0):
        raise ValueError('display ABI: generic ADBE register access setter changed')
    for slot in (17,30,31,51):
        if image.read(base['slots'][slot],4)!=struct.pack('<I',0xd65f03c0):
            raise ValueError('display ABI: inherited ADBE no-op changed')
    for slot in (16,50):
        if image.read(base['slots'][slot],12)!=struct.pack('<3I',0x528058e0,0x72bc0000,0xd65f03c0):
            raise ValueError('display ABI: inherited ADBE unsupported entry changed')
    # Real getter: LDRB W0,[X0,X1+imm] expressed as ADD; no legacy field pins.
    support=struct.unpack('<3I',image.read(base['slots'][54],12))
    if support[0] not in (0x8b010008, 0x8b214008) or support[1]&0xffc003ff!=0x39400100 or support[2]!=0xd65f03c0:
        # This provider uses register-offset immediate LDRB: ADD X8,X0,X1;
        # LDRB W0,[X8,#support]; RET.
        raise ValueError('display ABI: ADBE block support getter changed')
    support_offset=(support[1]>>10)&4095
    code=image.read(base['slots'][45],104)
    words=struct.unpack('<26I',code)
    # The selected generic setter owns the software bitmask. Locate the
    # load/store pair and reject disagreement with the register-free getter.
    loads=[((w>>10)&4095)*8 for w in words if w&0xffc003ff==0xf9400289]
    stores=[((w>>10)&4095)*8 for w in words if w&0xffc003ff==0xf9000289]
    if len(loads)!=1 or loads!=stores:
        raise ValueError('display ABI: ADBE block-state mask changed')
    clear=struct.unpack('<3I',image.read(base['slots'][62],12))
    if clear[0]&0xffc003ff!=0x91000001 or clear[1]!=0x52800000 or clear[2]&0xfc000000!=0x14000000:
        raise ValueError('display ABI: ADBE interrupt accumulator changed')
    fields={'block_mask':loads[0],'support':support_offset,'interrupt':(clear[0]>>10)&4095}
    if (fields!={'block_mask':56,'support':72,'interrupt':92}
        or base['slots'][23]!=classes['Block']['slots'][23]
        or base['slots'][24]!=classes['Block']['slots'][24]):
        raise ValueError('display ABI: ADBE common fields or register access changed')
    return {'native_class':'ADBE0Driver_Impl','instance_size':96,'virtual_count':67,
            'abstract_slots':abstract,'fields':fields,
            'timing':timing_contract(image,base),
            'initialization':initialization_contract(image,classes,symbols),
            'lifecycle':{'c2':hex(lifecycle[0]),'d2':hex(lifecycle[1])},
            'h7_hardware_reused':False}


def emit_adbe_facade(contract: dict,classes: dict,symbols: dict,directory: Path) -> dict:
    name='N51NativeADBE0';base=classes['ADBE0Driver_Impl'];bindings={}
    header='''/* Selected iOS 13 generic ADBE base only; no H7 controller methods.
 * Private inheritance-only entries cannot be invoked from source.
 */
#pragma once
#include <IOKit/IOService.h>
#include <libkern/OSAtomic.h>
struct N51ADBETiming {
    UInt32 words[8]={};
    UInt32 width() const { return words[0]; }
    UInt32 height() const { return words[4]; }
};
static_assert(sizeof(N51ADBETiming)==32,"native ADBE timing value ABI");
class N51NativeADBE0 : public OSObject {
    OSDeclareAbstractStructors(N51NativeADBE0)
private:
    // OSObject has four bytes of tail padding. They belong to its native
    // base, and must not shift this opaque state or the concrete H6 tail.
    alignas(8) UInt8 nativeState[80];
protected:
'''
    for slot,(declaration,suffix) in {13:('bool init() override','4initEv'),14:('void free() override','4freeEv')}.items():
        header+='    '+declaration+';\n';bindings[f'__ZN{len(name)}{name}{suffix}']=base['slots'][slot]
    for slot in range(15,67):
        if slot in H6_METHODS:
            header+='protected:\n    virtual '+H6_METHODS[slot]+f' = 0; // slot {slot}\n'
        elif slot in CALLED_METHODS:
            declaration,suffix=CALLED_METHODS[slot]
            header+=('public:\n' if slot in (15,46,52,58,60) else 'protected:\n')+'    virtual '+declaration+f'; // slot {slot}\n'
            bindings[f'__ZN{len(name)}{name}{suffix}']=base['slots'][slot]
        else:
            method=f'inheritedSlot{slot}'
            header+=f'private:\n    virtual void {method}(); // inheritance only, slot {slot}\n'
            bindings[f'__ZN{len(name)}{name}{len(method)}{method}Ev']=base['slots'][slot]
    for label,key in [('C2EPK11OSMetaClass','c2'),('D2Ev','d2')]:
        bindings[f'__ZN{len(name)}{name}{label}']=int(contract['lifecycle'][key],16)
    for key in ('gMetaClass','metaClass','superClass'):
        bindings[f'__ZN{len(name)}{name}{len(key)}{key}E']=symbols[f'__ZN16ADBE0Driver_Impl{len(key)}{key}E']
    bindings[f'__ZNK{len(name)}{name}12getMetaClassEv']=base['slots'][7]
    bindings[f'__ZTV{len(name)}{name}']=symbols['__ZTV16ADBE0Driver_Impl']
    # A qualified call reaches the actual common native setter; the H6
    # override supplies only the register transaction after this bookkeeping.
    bindings[f'__ZN{len(name)}{name}13setBlockStateEjbPb']=base['slots'][45]
    mask,interrupt=(contract['fields'][key] for key in ('block_mask','interrupt'))
    header+=f'''public:
    // initDriver takes the SoC profile; Block maps its selected register bank.
    bool initialize(IOService *provider,void *profile) {{
        return provider && profile && initDriver(provider,profile);
    }}
    bool timingsActive() {{ return timingsEnabled(); }}
    void stopTimings() {{ timings(false); }}
    IOReturn updateFrameTiming(UInt32 porch,UInt32 extra,UInt32 total,bool idle,UInt32 *frequency) {{
        return setFrameTiming(porch,extra,total,idle,frequency);
    }}
    void finishBlockStartup() {{ inheritedSlot48(); }}
    void finishScanoutStartup() {{ hardwareEntry29();setOutputMode(0); }}
    void forceBlock(UInt32 block) {{ (void)setBlockState(block,true,nullptr); }}
    IOReturn setBlockEnabled(UInt32 block,bool enabled) {{ return setBlockState(block,enabled,nullptr); }}
    UInt32 controllerCRC() {{ return readCRC(); }}
    void enableCRC(bool value) {{ setCRCEnabled(value); }}
protected:
    void markNativeBlockEnabled(UInt32 block) {{
        UInt64 value;auto *cell=reinterpret_cast<UInt8 *>(this)+{mask};
        __builtin_memcpy(&value,cell,sizeof(value));value|=UInt64(1)<<block;
        __builtin_memcpy(cell,&value,sizeof(value));
    }}
    void recordNativeInterrupt(UInt32 status) {{
        OSBitOrAtomic(status,reinterpret_cast<volatile UInt32 *>(reinterpret_cast<UInt8 *>(this)+{interrupt}));
    }}
}};
static_assert(sizeof(N51NativeADBE0)==96,"native generic ADBE ABI");
'''
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'NativeADBE0Base.h').write_text(header)
    return {**contract,'class':name,'symbols':{n:hex(a) for n,a in bindings.items()}}
