"""Read 19H422 GL global operations using the retained 16H88 LLVM context."""
from project.analysis.armv8 import Assembler



def emit_global(opcode, address, stubs, readers):
    # 19H422 0x1c09384b4/0x1c09384e8 consume Value+u32 or Value+Value,
    # respectively. Neither operation allocates another Value table slot.
    if opcode in (15, 16):
        reader = readers["u32"] if opcode == 15 else readers["value"]
        target = stubs['_LLVMSetGlobalConstant' if opcode == 15 else '_LLVMSetInitializer']
        return Assembler().assemble(f'''
            stp x20, x19, [sp, #-0x20]!
            stp x29, x30, [sp, #0x10]
            add x29, sp, #0x10
            mov x19, x0
            bl #{readers["value"] - address}
            mov x20, x0
            mov x0, x19
            bl #{reader - address}
            mov x1, x0
            mov x0, x20
            ldp x29, x30, [sp, #0x10]
            ldp x20, x19, [sp], #0x20
            b #{target - address}
        '''.splitlines())

    # 19H422 0x1c093a850: Type, optional name, address space. The original
    # marks the new global constant before appending it to the Value table.
    return Assembler().assemble(f'''
        stp x22, x21, [sp, #-0x30]!
        stp x20, x19, [sp, #0x10]
        stp x29, x30, [sp, #0x20]
        add x29, sp, #0x20
        mov x19, x0
        bl #{readers["type"] - address}
        mov x20, x0
        ldr w8, [x19, #0x140]
        cbz w8, unnamed
        ldr x8, [x19, #0x118]
        ldr w9, [x19, #0x124]
        add x21, x8, x9
        ldr w1, [x19, #0x120]
        mov x0, x21
        bl #{readers["strnlen"] - address}
        ldr w8, [x19, #0x124]
        add w8, w0, w8
        add w8, w8, #1
        str w8, [x19, #0x124]
        b read_address_space
    unnamed:
        adr x21, empty_name
    read_address_space:
        mov x0, x19
        bl #{readers["u32"] - address}
        mov x3, x0
        ldr x0, [x19, #8]
        mov x1, x20
        mov x2, x21
        bl #{stubs['_LLVMAddGlobalInAddressSpace'] - address}
        mov x20, x0
        mov w1, #1
        bl #{stubs['_LLVMSetGlobalConstant'] - address}
        ldr w8, [x19, #0x138]
        add w9, w8, #1
        str w9, [x19, #0x138]
        ldr x9, [x19, #0x150]
        str x20, [x9, x8, lsl #3]
        ldp x29, x30, [sp, #0x20]
        ldp x20, x19, [sp, #0x10]
        ldp x22, x21, [sp], #0x30
        ret
    empty_name:
        .long 0
    '''.splitlines())
