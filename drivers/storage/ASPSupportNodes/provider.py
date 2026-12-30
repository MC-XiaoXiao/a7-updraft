"""Resolve IONANDBlockDevice's parent from the native or rebuilt storage family."""
from dataclasses import replace
import json
from pathlib import Path

from project import ROOT
from project.abi.core import MachOFile, darwin_major
from project.abi.relink import _extract_and_strip_spec
from project.abi.spec import SpecResolver


def resolve(source, kernel, directory, ctx):
    spec = json.loads(Path(__file__).with_name('ABI.json').read_text())
    if darwin_major(ctx.image) == 23:
        family = MachOFile(ROOT / spec['legacy_provider'])
        _, donor = _extract_and_strip_spec(family.data)
        name = 'EncryptingBlockStorageDevice'
        table = next(v for v in donor['vtables'] if v['class'] == name)
        parent = ctx.classes[table['parent']]
        # Only object-relative symbols name rebuilt methods. Native slots keep
        # their target addresses so relink_binary can bind them normally.
        methods = {int(k): family.symbols[sym] for k, sym in table['overrides'].items()}
        slots = list(parent['slots'])
        for index, address in methods.items():
            if index < table['old_parent_slots']:
                slots[index] = address
            else:
                slots.append(address)
        device = dict(name=name, super=parent['name'], instance_size=table['instance_size'],
                      slots=slots, vtable_slots=len(slots))
        ctx = replace(ctx, classes={**ctx.classes, name: device},
                      exports={**ctx.exports, **family.symbols})
    return SpecResolver(spec, source, kernel, directory, ctx).run()
