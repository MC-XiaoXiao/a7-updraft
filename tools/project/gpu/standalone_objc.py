"""Restore locally optimized ObjC selectors in the existing A7 extraction.

DyldExtractor's selector pass skips addresses inside the image. Those direct
ADRP/ADD references cannot use the new system's selector uniquing. A nearby,
writable __objc_selrefs table lets the runtime process all selectors; individual
address/load instructions become ARM64 literal loads without changing anchors
or branch targets. Original instruction/data VM addresses stay unchanged.
"""
from collections import deque
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_OP_REG
from standalone_macho import Binding, align, read_leb

ALIASES = {
    'initWithTexture:pixelFormat:textureType:levels:slices:swizzle:':
        'initWithTexture:pixelFormat:textureType:levels:slices:a7Key00:',
    'initImplWithTexture:pixelFormat:textureType:levels:slices:swizzle:':
        'initImplWithTexture:pixelFormat:textureType:levels:slices:a7Key00:',
    'newTextureViewWithPixelFormat:textureType:levels:slices:swizzle:':
        'newTextureViewWithPixelFormat:textureType:levels:slices:a7Key00:',
    'swizzle':'a7Key00',
    'setSwizzle:':'setA7Key00:',
}

RESOURCE_SELECTORS = (
    'initWithDevice:options:args:argsSize:',
    'initWithDevice:iosurface:args:argsSize:',
    'initWithDevice:pointer:length:options:sysMemSize:vidMemSize:args:argsSize:deallocator:',
    'initWithMasterBuffer:heapIndex:bufferIndex:bufferOffset:length:args:argsSize:',
    'initWithDevice:descriptor:sysMemSize:sysMemRowBytes:vidMemSize:vidMemRowBytes:args:argsSize:',
    'initWithDevice:descriptor:sysMemPointer:sysMemSize:sysMemLength:sysMemRowBytes:args:argsSize:deallocator:',
    'initWithDevice:descriptor:iosurface:plane:field:args:argsSize:',
    'initWithMasterBuffer:heapIndex:bufferIndex:bufferOffset:length:descriptor:sysMemRowBytes:vidMemSize:vidMemRowBytes:args:argsSize:',
    'initWithDevice:size:options:args:argsSize:',
    'initWithDevice:resourceClass:resourceArgs:resourceArgsSize:options:',
)


def deoptimize_methods(image, data):
    """Let native ObjC unique/sort method names moved out of the old cache."""
    classes = set(); protocols = set(); methods = set()

    def pointer(address):
        return struct.unpack_from('<Q',data,image.offset(address))[0]

    def method_list(address):
        if not address or address in methods: return
        methods.add(address)
        offset = image.offset(address)
        flags, = struct.unpack_from('<I',data,offset)
        struct.pack_into('<I',data,offset,flags&~3)

    def protocol_list(address):
        if not address: return
        count = pointer(address)
        for index in range(count): protocol(pointer(address+8+index*8))

    def protocol(address):
        if not address or address in protocols: return
        protocols.add(address)
        protocol_list(pointer(address+16))
        for offset in (24,32,40,48): method_list(pointer(address+offset))

    def objc_class(address):
        if not address or address in classes: return
        classes.add(address)
        ro = pointer(address+32)&~7
        method_list(pointer(ro+32));protocol_list(pointer(ro+40))
        objc_class(pointer(address))

    for section in image.sections:
        if section['name'] not in ('__objc_classlist','__objc_protolist','__objc_catlist'): continue
        for offset in range(0,section['size'],8):
            address = pointer(section['address']+offset)
            if section['name']=='__objc_classlist': objc_class(address)
            elif section['name']=='__objc_protolist': protocol(address)
            else:
                method_list(pointer(address+16));method_list(pointer(address+24))
                protocol_list(pointer(address+32))
    return dict(method_lists=len(methods),protocols=len(protocols))


def selectors(image, data, *, texture_bridge=False, resource_bridge=False):
    method_record = deoptimize_methods(image,data)
    references = next((s for s in image.sections if s['name']=='__objc_selrefs'),None)
    if not references: raise ValueError('Expected original ObjC selector references')
    aliases = dict(ALIASES) if texture_bridge else {}
    if resource_bridge:
        aliases.update((selector, selector.replace('args:', 'a7rg:').replace('Args:', 'A7rg:'))
                       for selector in RESOURCE_SELECTORS)
    for old,new in aliases.items():
        if len(old)!=len(new): raise ValueError('Selector aliases must preserve string addresses')
        data[:] = data.replace(old.encode()+b'\0',new.encode()+b'\0')
    names = {};values = [];by_name = {};old_slots = {}

    def string(address):
        try:
            offset = image.offset(address);end = data.index(0,offset)
            return bytes(data[offset:end]).decode()
        except (StopIteration,ValueError,UnicodeDecodeError): return None

    def insert(address):
        name = string(address)
        if name is None: raise ValueError(f'Unmapped selector {address:#x}')
        if name not in by_name: by_name[name] = len(values);values.append(address)
        names[address] = by_name[name]
        return by_name[name]

    for offset in range(0,references['size'],8):
        address = references['address']+offset
        old_slots[address] = insert(struct.unpack_from('<Q',data,image.offset(address))[0])
    methnames = [s for s in image.sections if s['name']=='__objc_methname']

    def selector(address):
        if address in names: return names[address]
        if any(s['address']<=address<s['address']+s['size'] for s in methnames):
            return insert(address)
        return None

    def memory_selector(address):
        if address in old_slots: return old_slots[address]
        try: pointer, = struct.unpack_from('<Q',data,image.offset(address))
        except (StopIteration,struct.error): return None
        return selector(pointer)

    code = next(s for s in image.sections if s['name']=='__text')
    decoder = Cs(CS_ARCH_ARM64,CS_MODE_ARM);decoder.detail = True;decoder.skipdata = True
    instructions = list(decoder.disasm(bytes(data[code['offset']:code['offset']+code['size']]),code['address']))
    addresses = {i.address:j for j,i in enumerate(instructions)}
    starts = {0};entries = {0}
    for command,position,_ in image.commands:
        if command!=0x26: continue
        offset,size = struct.unpack_from('<2I',data,position+8)
        end = offset+size;address = image.segments[0]['vmaddr']
        while offset<end:
            delta,offset = read_leb(data,offset)
            if not delta: break
            address += delta
            if address in addresses: starts.add(addresses[address]);entries.add(addresses[address])
    branches = {'b','br','ret','cbz','cbnz','tbz','tbnz'}
    for index,i in enumerate(instructions):
        if i.mnemonic in branches or i.mnemonic.startswith('b.'):
            if index+1<len(instructions): starts.add(index+1)
            if i.id and i.operands and i.operands[-1].type==ARM64_OP_IMM:
                target = addresses.get(i.operands[-1].imm)
                if target is not None: starts.add(target)
        elif i.mnemonic=='bl':
            target = addresses.get(i.operands[0].imm)
            if target is not None: starts.add(target);entries.add(target)
    limits = sorted(starts)+[len(instructions)]
    blocks = [(limits[j],limits[j+1]) for j in range(len(limits)-1)]
    block_for = {i:block for block,(first,last) in enumerate(blocks) for i in range(first,last)}
    successors = [];predecessors = [set() for _ in blocks]
    for block,(first,last) in enumerate(blocks):
        ins = instructions[last-1];next_blocks = set()
        if ins.mnemonic not in ('b','br','ret') and block+1<len(blocks): next_blocks.add(block+1)
        if ins.id and ins.operands and (ins.mnemonic in branches or ins.mnemonic.startswith('b.')):
            operand = ins.operands[-1]
            if operand.type==ARM64_OP_IMM and operand.imm in addresses:
                next_blocks.add(block_for[addresses[operand.imm]])
        successors.append(next_blocks)
        for next_block in next_blocks: predecessors[next_block].add(block)

    def reg(register):
        name = decoder.reg_name(register)
        return 'x'+name[1:] if name.startswith('w') else name

    def transfer(ins,state,patches=None):
        if not ins.id: state.clear();return
        old = state.copy();ops = ins.operands
        for register in ins.regs_access()[1]: state.pop(reg(register),None)
        result = destination = slot = None
        if ins.mnemonic in ('adrp','adr') and len(ops)==2:
            destination = reg(ops[0].reg);result = ops[1].imm
            if ins.mnemonic=='adr': slot = selector(result)
        elif ins.mnemonic in ('add','sub') and len(ops)==3 and ops[2].type==ARM64_OP_IMM:
            source = old.get(reg(ops[1].reg))
            if source is not None:
                amount = ops[2].imm<<ops[2].shift.value
                result = source+amount if ins.mnemonic=='add' else source-amount
                destination = reg(ops[0].reg);slot = selector(result)
        elif ins.mnemonic=='mov' and len(ops)==2 and ops[1].type==ARM64_OP_REG:
            destination = reg(ops[0].reg);result = old.get(reg(ops[1].reg))
            if result is not None: slot = selector(result)
        elif ins.mnemonic=='ldr' and len(ops)==2 and ops[0].type==ARM64_OP_REG and decoder.reg_name(ops[0].reg).startswith('x'):
            target = None
            if ops[1].type==ARM64_OP_MEM and not ops[1].mem.index:
                source = old.get(reg(ops[1].mem.base))
                if source is not None: target = source+ops[1].mem.disp
            elif ops[1].type==ARM64_OP_IMM: target = ops[1].imm
            if target is not None:
                slot = memory_selector(target);destination = reg(ops[0].reg)
        if result is not None and destination is not None: state[destination] = result
        if patches is not None and slot is not None and destination[1:].isdigit():
            # Literal LDR changes only the same destination as the replaced
            # instruction. Its former ADRP anchor and all other users survive.
            patches[ins.address] = (int(destination[1:]),slot)
        if ins.mnemonic in ('bl','blr'):
            for j in range(19): state.pop('x'+str(j),None)

    incoming = [{} for _ in blocks];outgoing = [None for _ in blocks]
    queue = deque(range(len(blocks)));queued = set(queue)
    while queue:
        block = queue.popleft();queued.remove(block)
        parents = [outgoing[p] for p in predecessors[block] if outgoing[p] is not None]
        state = dict(parents[0]) if parents and blocks[block][0] not in entries else {}
        for parent in parents[1:]: state = {k:v for k,v in state.items() if parent.get(k)==v}
        incoming[block] = state.copy()
        first,last = blocks[block]
        for ins in instructions[first:last]: transfer(ins,state)
        if outgoing[block]!=state:
            outgoing[block] = state
            for child in successors[block]:
                if child not in queued: queue.append(child);queued.add(child)
    patches = {}
    for block,(first,last) in enumerate(blocks):
        state = incoming[block].copy()
        for ins in instructions[first:last]: transfer(ins,state,patches)
    text = next(s for s in image.segments if s['name']=='__TEXT')
    vm = text['vmaddr']+align(text['vmsize'])
    pool = b''.join(struct.pack('<Q',pointer) for pointer in values)
    for address,(destination,slot) in patches.items():
        delta = vm+slot*8-address
        if delta&3 or not -(1<<20)<=delta<(1<<20):
            raise ValueError(f'Selector pool is out of ARM64 literal range at{address:#x}')
        instruction = 0x58000000 | (((delta>>2)&0x7ffff)<<5) | destination
        struct.pack_into('<I',data,image.offset(address),instruction)
    # ObjC consumes one selector section. Keep the old cells as a private table:
    # the plugin initializer canonicalizes those too, including references whose
    # address flow crosses a computed branch or stack spill.
    for cmd,position,_ in image.commands:
        if cmd!=0x19: continue
        count, = struct.unpack_from('<I',data,position+64)
        for index in range(count):
            section = position+72+80*index
            if data[section:section+16].rstrip(b'\0')==b'__objc_selrefs':
                data[section:section+16] = b'__a7_selrefs'.ljust(16,b'\0')
    initializer_vm = vm+align(len(pool)+16)
    import_vm = vm+len(pool)
    # A native mod_init_func tail-calls the source helper with this image's
    # header. It runs after ObjC image registration and before dlopen returns;
    # each plugin gets its own call even when the helper is already loaded.
    delta = text['vmaddr']-initializer_vm
    if not -(1<<20)<=delta<(1<<20): raise ValueError('Plugin header outside ADR range')
    adr = 0x10000000 | ((delta&3)<<29) | (((delta>>2)&0x7ffff)<<5)
    displacement = import_vm-(initializer_vm+4)
    load = 0x58000010 | (((displacement>>2)&0x7ffff)<<5)
    initializer = struct.pack('<4I',adr,load,0xd61f0200,0xd503201f)
    pool += struct.pack('<2Q',0,initializer_vm)
    section = struct.pack('<16s16sQQIIIIIIII',b'__objc_selrefs',b'__DATA_DIRTY',vm,import_vm-vm,0,3,0,0,0x10000005,0,0,0)
    init_section = struct.pack('<16s16sQQIIIIIIII',b'__mod_init_func',b'__DATA_DIRTY',import_vm+8,8,0,3,0,0,9,0,0,0)
    code_section = struct.pack('<16s16sQQIIIIIIII',b'__a7_init',b'__TEXT_EXEC',initializer_vm,len(initializer),0,2,0,0,0x80000400,0,0,0)
    additions = [dict(name='__DATA_DIRTY',vmaddr=vm,vmsize=align(len(pool)),prot=3,blob=pool,sections=[section,init_section]),
        dict(name='__TEXT_EXEC',vmaddr=initializer_vm,vmsize=align(len(initializer)),prot=5,blob=initializer,sections=[code_section])]
    ordinal = 1+sum(c in (0xc,0x80000018,0x8000001f,0x80000023,0x20) for c,_,_ in image.commands)
    imports = [Binding(import_vm,'_agx_a7_plugin_initialize',ordinal,0,1,0)]
    image.data = bytes(data)
    rebases = {vm+8*j for j in range(len(values))}|{import_vm+8}
    return additions,rebases,imports,dict(**method_record,selector_patches=len(patches),selectors=len(values),
        aliases=list(aliases.items()))
