#!/usr/bin/env python3
"""Recover GPU class layouts and vtables from arm64 getMetaClass code."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct

from project.abi.macho import MachO


def recover(image,details,registrations=()):
    text = Path(details).read_text()
    if text.lstrip().startswith('{'):
        classes = {c['meta_object']: c for c in json.loads(text)['classes']}
    else:
        classes={}
        for line in text.splitlines():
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
