#!/usr/bin/env python3
"""Export the mother firmware's standalone arm64 GL bundle ABI."""
import argparse
import hashlib
import json
from pathlib import Path
import struct
from dyld_abi import CacheImage,cstring
from kernel_abi import MachO


class StandaloneImage(MachO):
    exports=CacheImage.exports

    def __init__(self,path):
        super().__init__(path)
        self.base=self.segments[0]['vmaddr']
        self.libraries=[]
        for cmd,pos,size in self.commands:
            if cmd not in (0xc,0x80000018,0x8000001f,0x80000023):continue
            _,_,off,stamp,current,compat=struct.unpack_from('<6I',self.data,pos)
            self.libraries.append({'path':cstring(self.data,pos+off),'kind':hex(cmd),
                'current_version':current,'compatibility_version':compat})


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('image',type=Path);p.add_argument('--output',type=Path,required=True)
    a=p.parse_args();image=StandaloneImage(a.image)
    symbols=image.symbols()
    imports={n:{'ordinal':s['descriptor']>>8,'weak':bool(s['descriptor']&0x40)}
             for n,s in symbols.items() if s['type']==1 and not s['section']}
    record={'bundle_identifier':'com.apple.AGXGLDriver','architecture':'arm64','build':'17H35',
        'image_sha256':hashlib.sha256(image.data).hexdigest(),'libraries':image.libraries,
        'required_symbols':list(imports),'imports':imports,'exports':image.exports(),
        'classes':{},'note':'Standalone C GL bundle; no __objc_classlist in this binary'}
    a.output.write_text(json.dumps(record,indent=2)+'\n')
    print(a.output,len(imports),'imports',len(record['exports']),'exports')

if __name__=='__main__':main()
