#!/usr/bin/env python3
"""Export selected dyld image imports, exports, Objective-C layouts and methods."""
import argparse
import hashlib
import json
import mmap
from pathlib import Path
import struct
from project.abi.macho import MachO


def _align(value, unit=0x1000):
    return (value + unit - 1) & -unit


def cstring(data,offset):
    return data[offset:data.find(b'\0',offset)].decode(errors='replace')


def uleb(data,offset):
    value,shift=0,0
    while True:
        byte=data[offset];offset+=1;value|=(byte&127)<<shift
        if byte<128:return value,offset
        shift+=7


class Cache:
    def __init__(self,path, *, rebase=True):
        path = Path(path)
        self.file=open(path,'rb');self.data=mmap.mmap(self.file.fileno(),0,access=mmap.ACCESS_COPY)
        self._relative_method_selector_base = None
        self._relative_method_selector_base_loaded = False
        self._files=[self.file]
        self._data=[self.data]
        self._maps=[]
        mapping_offset, = struct.unpack_from('<I', self.data, 16)
        offset, count = struct.unpack_from('<II', self.data, 0x188) if mapping_offset >= 0x190 else (0, 0)
        if count:
            # Headers through iOS 15 end before cacheSubType. Their 24-byte
            # entries contain only a UUID and VM offset, with implicit names.
            if mapping_offset <= 0x1c8:
                suffixes = [f'.{i + 1}' for i in range(count)]
            else:
                suffixes = [suffix.rstrip(b'\0').decode() for suffix, in
                            struct.iter_unpack('<24x32s', self.data[offset:offset + count * 56])]
            paths = [path.with_name(path.name + suffix) for suffix in suffixes]
        else:
            paths = sorted((item for item in path.parent.glob(path.name + '.[0-9]*')
                            if item.name[len(path.name) + 1:].isdigit()),
                           key=lambda item: int(item.suffix[1:]))
        for item in paths:
            stream=open(item,'rb')
            self._files.append(stream)
            self._data.append(mmap.mmap(stream.fileno(),0,access=mmap.ACCESS_COPY))
        self.maps=[]
        for source,data in enumerate(self._data):
            mo,mc,io,ic=struct.unpack_from('<4I',data,16)
            for i in range(mc):
                entry=struct.unpack_from('<QQQII',data,mo+i*32)
                self.maps.append(entry)
                self._maps.append((*entry,source))
        mo,mc,io,ic=struct.unpack_from('<4I',self.data,16)
        if rebase:
            self.apply_slide()
        self.images={}
        if not ic:
            # dyld_cache_header.imagesOffset/imagesCount replace the legacy
            # fields in the iOS 15 split cache.
            io,ic=struct.unpack_from('<II',self.data,0x1c0)
        for i in range(ic):
            address,mod,inode,name,_=struct.unpack_from('<QQQII',self.data,io+32*i)
            self.images[cstring(self.data,name)]=address

    def apply_slide(self):
        for source,data in enumerate(self._data):
            info, length = struct.unpack_from('<QQ', data, 56)
            if length:
                mapping = next(m for m in self._maps if m[5] == source and m[4] & 2)
                self.apply_slide_v2(data, info, mapping[2])
                continue

            # iOS 14+ stores slide info per mapping, including each iOS 15
            # subcache's mappings. Offsets belong to that subcache file.
            offset, count = struct.unpack_from('<II', data, 0x138)
            for index in range(count):
                _, _, file_offset, info, length, _, _, _ = struct.unpack_from(
                    '<6Q2I', data, offset + index * 56)
                if length:
                    self.apply_slide_v2(data, info, file_offset)

    def apply_slide_v2(self, data, info, file_offset):
        # XNU vm_shared_region.c:rebase_chain_64, slide-info version 2.
        version,page_size,starts,counts,extras,extra_count,mask,add=struct.unpack_from('<6I2Q',data,info)
        if version!=2:raise ValueError(f'expected slide v2, got {version}')
        shift=(mask&-mask).bit_length()-1-2
        def chain(page,start):
            pos=file_offset+page*page_size+start
            while True:
                raw,=struct.unpack_from('<Q',data,pos)
                delta=(raw&mask)>>shift;value=raw&(~mask&0xffffffffffffffff)
                struct.pack_into('<Q',data,pos,value+add if value else 0)
                if not delta:break
                pos+=delta
        for page in range(counts):
            start,=struct.unpack_from('<H',data,info+starts+page*2)
            if start==0x4000:continue
            if start&0x8000:
                index=start&0x3fff
                while True:
                    extra,=struct.unpack_from('<H',data,info+extras+index*2)
                    chain(page,(extra&0x3fff)*4)
                    if extra&0x8000:break
                    index+=1
            else:chain(page,start*4)

    def offset(self,address):
        return next(f+address-v for v,n,f,_,_,source in self._maps
                    if v<=address<v+n)

    def read(self,address,size):
        """Read bytes from a split cache's address space."""
        result=bytearray()
        while size:
            vm,length,file_offset,_,_,source=next(entry for entry in self._maps
                if entry[0]<=address<entry[0]+entry[1])
            count=min(size,vm+length-address)
            start=file_offset+address-vm
            result += self._data[source][start:start+count]
            address += count
            size -= count
        return bytes(result)

    def image(self,name):
        return CacheImage(self,name)

    def relative_method_selector_base(self):
        """Return the selector buffer base used by large-cache ObjC methods."""
        if self._relative_method_selector_base_loaded:
            return self._relative_method_selector_base
        self._relative_method_selector_base_loaded = True
        objc = self.image('/usr/lib/libobjc.A.dylib')
        section = next((item for item in objc.sections if item['name'] == '__objc_opt_ro'), None)
        if section is None:
            return None
        version, flags = struct.unpack('<II', self.read(section['address'], 8))
        if version < 16:
            return None
        # Apple's objc_opt_t V16 uses this field with LargeSharedCache (4).
        if not flags & 4:
            return None
        offset, = struct.unpack('<q', self.read(section['address'] + 40, 8))
        self._relative_method_selector_base = section['address'] + offset
        return self._relative_method_selector_base


class CacheImage(MachO):
    def __init__(self,cache,name):
        self.cache=cache;self.name=name;self.base=cache.images[name]
        header=bytearray(cache.read(self.base,32))
        command_bytes,=struct.unpack_from('<I',header,20)
        raw=bytearray(header+cache.read(self.base+32,command_bytes))
        original=[];pos=32
        for _ in range(struct.unpack_from('<I',raw,16)[0]):
            command,size=struct.unpack_from('<II',raw,pos)
            original.append((command,pos,size));pos+=size
        segments=[]
        for command,pos,size in original:
            if command!=0x19:continue
            values=struct.unpack_from('<II16sQQQQiiII',raw,pos)
            sections=[]
            for index in range(values[9]):
                at=pos+72+80*index
                sections.append((at,struct.unpack_from('<16s16sQQIIIIIIII',raw,at)))
            segments.append(dict(command=pos,name=values[2].rstrip(b'\0').decode(),
                vmaddr=values[3],vmsize=values[4],fileoff=values[5],filesize=values[6],
                prot=values[8],sections=sections))
        text=next(segment for segment in segments if segment['vmaddr']<=self.base<
                  segment['vmaddr']+segment['vmsize'])
        cursor=text['filesize']
        for segment in segments:
            segment['new_fileoff']=0 if segment is text else _align(cursor)
            if segment['filesize']:
                cursor=segment['new_fileoff']+segment['filesize']

        def remap(offset):
            if not offset:return 0
            candidates=[segment for segment in segments
                        if segment['fileoff']<=offset<=segment['fileoff']+segment['filesize']]
            if not candidates:
                raise ValueError(f'Cache image offset is outside its segments: {offset:#x}')
            segment=next((item for item in candidates if item['name']=='__LINKEDIT'), candidates[0])
            return segment['new_fileoff']+offset-segment['fileoff']

        for segment in segments:
            pos=segment['command']
            struct.pack_into('<Q',raw,pos+40,segment['new_fileoff'])
            for at,q in segment['sections']:
                if q[4]:
                    offset=segment['new_fileoff']+q[2]-segment['vmaddr']
                    struct.pack_into('<I',raw,at+48,offset)
                if q[6]:struct.pack_into('<I',raw,at+56,remap(q[6]))
        for command,pos,size in original:
            if command in (0x22,0x80000022):fields=(8,16,24,32,40)
            elif command in (0x1d,0x1e,0x26,0x29,0x2b,0x80000033,0x80000034):fields=(8,)
            elif command==2:fields=(8,16)
            elif command==0xb:fields=(32,40,48,56,64,72)
            else:fields=()
            for field in fields:
                value,=struct.unpack_from('<I',raw,pos+field)
                if value:struct.pack_into('<I',raw,pos+field,remap(value))
        self.data=bytearray(max(len(raw),cursor))
        for segment in segments:
            if segment['filesize']:
                start=segment['new_fileoff']
                self.data[start:start+segment['filesize']]=cache.read(
                    segment['vmaddr'],segment['filesize'])
        self.data[:len(raw)]=raw
        self.commands=[];self.sections=[];self.segments=[];self.libraries=[]
        self.versions={};pos=32
        for _ in range(struct.unpack_from('<I',self.data,16)[0]):
            command,size=struct.unpack_from('<II',self.data,pos)
            self.commands.append((command,pos,size))
            if command==0x19:
                s=struct.unpack_from('<II16sQQQQiiII',self.data,pos)
                self.segments.append({'name':s[2].rstrip(b'\0').decode(),'vmaddr':s[3],
                    'vmsize':s[4],'fileoff':s[5],'filesize':s[6],'prot':s[8]})
                for index in range(s[9]):
                    q=struct.unpack_from('<16s16sQQIIIIIIII',self.data,pos+72+80*index)
                    self.sections.append({'name':q[0].rstrip(b'\0').decode(),'segment':q[1].rstrip(b'\0').decode(),
                        'address':q[2],'size':q[3],'offset':q[4]})
            elif command in (0xc,0xd,0x80000018,0x8000001f,0x80000023):
                _,_,off,stamp,current,compat=struct.unpack_from('<6I',self.data,pos)
                lib={'path':cstring(self.data,pos+off),'kind':hex(command),'current_version':current,'compatibility_version':compat}
                if command==0xd:self.versions=lib
                else:self.libraries.append(lib)
            pos+=size

    def offset(self,address):
        return next(s['fileoff']+address-s['vmaddr'] for s in self.segments
                    if s['vmaddr']<=address<s['vmaddr']+s['filesize'])

    def read(self,address,size):
        return self.cache.read(address,size)

    def string(self,address):
        if not address:
            return ''
        data=bytearray()
        while 0 not in data:
            data += self.cache.read(address+len(data),0x1000)
        return data[:data.index(0)].decode(errors='replace')

    def pointer(self,address):
        value,=struct.unpack('<Q',self.read(address,8))
        return value

    def exports(self):
        offset,length=0,0
        for cmd,pos,_ in self.commands:
            if cmd==0x80000022:
                offset,length=struct.unpack_from('<II',self.data,pos+40)
            elif cmd==0x80000033:
                offset,length=struct.unpack_from('<II',self.data,pos+8)
        exports={}
        if not length:
            return {n:s['address'] for n,s in self.symbols().items() if s['type']&1 and s['section']}
        def visit(node,prefix):
            end,pos=uleb(self.data,offset+node)
            terminal_end=pos+end
            if end:
                flags,pos=uleb(self.data,pos)
                if flags&8:
                    ordinal,pos=uleb(self.data,pos)
                    exports[prefix]={'reexport_ordinal':ordinal,'imported_name':cstring(self.data,pos) or prefix}
                else:
                    address,pos=uleb(self.data,pos)
                    exports[prefix]=self.base+address
            pos=terminal_end;count=self.data[pos];pos+=1
            for _ in range(count):
                edge=cstring(self.data,pos);pos+=len(edge.encode())+1
                child,pos=uleb(self.data,pos);visit(child,prefix+edge)
        visit(0,'')
        return exports

    def method_lists(self, methods):
        if methods & 1:
            # 21H16 class_ro_t can point to a relative list of lists. Each
            # signed displacement is relative to its own image-index entry.
            base = methods - 1
            stride, count = struct.unpack('<II', self.read(base, 8))
            for index in range(count):
                entry = base + 8 + index * stride
                relative, = struct.unpack('<q', self.read(entry, 8))
                yield entry + (relative >> 16)
        elif methods:
            yield methods

    def class_info(self,pointer):
        isa,parent,cache,vtable,bits=struct.unpack('<5Q',self.read(pointer,40))
        ro=bits&~7
        flags,start,size,reserved=struct.unpack('<4I',self.read(ro,16))
        layout,name,methods,protocols,ivars,weak,properties=struct.unpack('<7Q',self.read(ro+16,56))
        result={'name':self.string(name),'instance_start':start,'instance_size':size,
                'address':hex(pointer),'super_address':hex(parent),'isa_address':hex(isa),'methods':[],'ivars':[]}
        for method_list in self.method_lists(methods):
            entsize,count=struct.unpack('<II',self.read(method_list,8))
            for i in range(count):
                address=method_list+8+i*(entsize&0xfffc)
                if entsize&0x80000000:
                    n,t,imp=struct.unpack('<3i',self.read(address,12))
                    if entsize & 0x40000000:
                        base = self.cache.relative_method_selector_base()
                        selector = (base + (n & 0xffffffff)) if base is not None else address + n
                    else:
                        selector = self.pointer(address + n)
                    types = address + 4 + t
                    result['methods'].append({'selector':self.string(selector),'types':self.string(types),'imp':hex(address+8+imp)})
                else:
                    n,t,imp=struct.unpack('<3Q',self.read(address,24))
                    result['methods'].append({'selector':self.string(n),'types':self.string(t),'imp':hex(imp)})
        if ivars:
            entsize,count=struct.unpack('<II',self.read(ivars,8))
            for i in range(count):
                o,n,t,align,size=struct.unpack('<3Q2I',self.read(ivars+8+i*entsize,32))
                result['ivars'].append({'name':self.string(n),'types':self.string(t),
                    'offset':struct.unpack('<I',self.read(o,4))[0] if o else None,'size':size,'alignment_log2':align})
        return result

    def classes(self):
        section=next((s for s in self.sections if s['name']=='__objc_classlist'),None)
        if not section:return {}
        classes={}
        for off in range(0,section['size'],8):
            address=self.pointer(section['address']+off)
            info=self.class_info(address)
            info['class_methods']=self.class_info(int(info['isa_address'],16))['methods']
            if int(info['super_address'],16):
                parent=self.class_info(int(info['super_address'],16))
                info['super']=parent['name']
            classes[info.pop('name')]=info
        return classes


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('cache',type=Path);p.add_argument('images',nargs='+')
    p.add_argument('--output',type=Path,required=True)
    a=p.parse_args();cache=Cache(a.cache);a.output.mkdir(parents=True,exist_ok=True)
    for name in a.images:
        im=cache.image(name);sy=im.symbols()
        imports={n:{'ordinal':s['descriptor']>>8,'weak':bool(s['descriptor']&0x40)} for n,s in sy.items() if s['type']==1 and not s['section']}
        result={'architecture':'arm64','image':name,'cache_uuid':bytes(cache.data[88:104]).hex(),
                'base':hex(im.base),'libraries':im.libraries,'version':im.versions,
                'required_symbols':list(imports),'imports':imports,'exports':im.exports(),'classes':im.classes()}
        file=a.output/(Path(name).name+'-abi.json');file.write_text(json.dumps(result,indent=2)+'\n')
        print(file,len(imports),'imports',len(result['exports']),'exports',len(result['classes']),'classes')

if __name__=='__main__':main()
