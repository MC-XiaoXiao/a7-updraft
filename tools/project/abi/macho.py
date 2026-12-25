from pathlib import Path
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
