#!/usr/bin/env python3
"""Recover GPU class layouts and vtables from arm64 getMetaClass code."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct


class MachO:
    def __init__(self, path):
        self.path=Path(path)
        self.data=self.path.read_bytes()
        self.segments=[]
        self.sections=[]
        self.commands=[]
        pos=32
        for _ in range(struct.unpack_from('<I',self.data,16)[0]):
            cmd,size=struct.unpack_from('<II',self.data,pos)
            self.commands.append((cmd,pos,size))
            if cmd==0x19:
                s=struct.unpack_from('<II16sQQQQiiII',self.data,pos)
                self.segments.append({'name':s[2].rstrip(b'\0').decode(),'vmaddr':s[3],
                                      'vmsize':s[4],'fileoff':s[5],'filesize':s[6],'prot':s[8]})
                for i in range(s[9]):
                    q=struct.unpack_from('<16s16sQQIIIIIIII',self.data,pos+72+80*i)
                    self.sections.append({'name':q[0].rstrip(b'\0').decode(),
                                          'segment':q[1].rstrip(b'\0').decode(),
                                          'address':q[2],'size':q[3],'offset':q[4],
                                          'flags':q[8],'reserved1':q[9],'reserved2':q[10]})
            pos+=size
        self.cs=None

    def offset(self,address):
        return next(s['fileoff']+address-s['vmaddr'] for s in self.segments
                    if s['vmaddr']<=address<s['vmaddr']+s['filesize'])

    def read(self,address,size):
        p=self.offset(address)
        return self.data[p:p+size]

    def pointer(self,address):
        return struct.unpack('<Q',self.read(address,8))[0]

    def executable(self,address):
        return any(s['prot']&4 and s['vmaddr']<=address<s['vmaddr']+s['filesize'] for s in self.segments)

    def insns(self,address,size):
        if getattr(self,'cs',None) is None:
            from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
            self.cs=Cs(CS_ARCH_ARM64,CS_MODE_ARM)
            self.cs.detail=True
        return self.cs.disasm(self.read(address,size),address)

    def symbols(self):
        result={}
        for cmd,pos,_ in self.commands:
            if cmd!=2:continue
            _,_,symoff,nsyms,stroff,strsize=struct.unpack_from('<6I',self.data,pos)
            strings=self.data[stroff:stroff+strsize]
            for i in range(nsyms):
                n,t,sec,desc,value=struct.unpack_from('<IBBHQ',self.data,symoff+16*i)
                name=strings[n:strings.find(b'\0',n)].decode(errors='replace')
                if name:result[name]={'address':value,'type':t,'section':sec,'descriptor':desc}
        return result

    def getter(self,address):
        """Resolve only a straight-line x0 constant followed by RET."""
        from capstone.arm64 import ARM64_OP_IMM
        regs={}
        for ins in self.insns(address,24):
            op=ins.operands
            if ins.mnemonic=='ret':return regs.get('x0')
            if ins.mnemonic in ('adr','adrp'):
                regs[ins.reg_name(op[0].reg)]=op[1].imm&0xffffffffffffffff
            elif ins.mnemonic=='add' and op[2].type==ARM64_OP_IMM:
                dest,base=ins.reg_name(op[0].reg),ins.reg_name(op[1].reg)
                if base not in regs:return
                regs[dest]=regs[base]+op[2].imm
            elif ins.mnemonic!='nop':return


def recover(image,details,registrations=()):
    classes={}
    for line in Path(details).read_text().splitlines():
        m=re.match(r'class (\S+) : (\S+), meta=(0x[0-9a-f]+), registration=(0x[0-9a-f]+), .*instance-size=(\d+)',line)
        if m:
            name,parent,meta,reg,size=m.groups()
            classes[int(meta,16)]={'name':name,'super':parent,'meta_object':int(meta,16),
                                   'registration':int(reg,16),'instance_size':int(size)}
    for entry in registrations:
        c={k:(int(v,16) if k in ('meta_object','registration') else v) for k,v in entry.items()}
        classes[c['meta_object']]=c
    getters={}
    for s in image.segments:
        if s['prot']&4 or not s['filesize']:continue
        words=struct.unpack_from('<'+'Q'*(s['filesize']//8),image.data,s['fileoff'])
        for i in range(2,len(words)-8):
            if words[i-2] or words[i-1] or not image.executable(words[i+2]):continue
            function=words[i+7]
            if function not in getters:
                getters[function]=image.getter(function) if image.executable(function) else None
            meta=getters[function]
            if meta not in classes:continue
            values=[]
            for index in range(i,len(words)):
                value=words[index]
                if not image.executable(value) and not (index<i+2 and value==0):break
                values.append(value)
            c=classes[meta]
            c['vtable']=s['vmaddr']+8*(i-2)
            c['vtable_slots']=len(values)
            c['slots']=values
            c['get_meta_class']=function
    return list(classes.values())


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('image',type=Path)
    p.add_argument('details',type=Path)
    p.add_argument('--original',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--registrations',type=Path,help='Additional class registrations recovered from native initializer calls')
    a=p.parse_args()
    image=MachO(a.image)
    registrations=json.loads(a.registrations.read_text())['classes'] if a.registrations else []
    classes=recover(image,a.details,registrations)
    selected=[c for c in classes if c['name'].startswith(('IOAccel','IOGraphicsAccel','AGX'))]
    names={c['name']:{k:v for k,v in c.items() if k!='name'} for c in selected}
    obj={'architecture':'arm64','image_sha256':hashlib.sha256(a.original.read_bytes()).hexdigest(),
         'analysis_image_sha256':hashlib.sha256(image.data).hexdigest(),
         'evidence':'OSMetaClass registration arguments and vtable slot 7 returning that meta object',
         'classes':names,'required_symbols':[],
         'unrecovered_vtables':[c['name'] for c in selected if 'vtable' not in c]}
    if a.registrations:
        obj['registration_supplement']={'path':str(a.registrations),
                                        'sha256':hashlib.sha256(a.registrations.read_bytes()).hexdigest()}
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(obj,indent=2)+'\n')
    print(a.output,len(names),'classes',len(obj['unrecovered_vtables']),'unrecovered')

if __name__=='__main__':main()
