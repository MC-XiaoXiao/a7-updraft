"""Read 18H17 GL constants into the original 16H88 LLVM call sites."""

from project.analysis.armv8 import Assembler


CONST_INT = 0x1c
CONST_REAL = 0x1e

# Both handlers use the donor type table and resume in their original frame.

INT_FRAME = '''
    stp x22, x21, [sp, #-0x30]!
    stp x20, x19, [sp, #0x10]
    stp x29, x30, [sp, #0x20]
    add x29, sp, #0x20
'''

REAL_FRAME = '''
    stp x20, x19, [sp, #-0x20]!
    stp x29, x30, [sp, #0x10]
    add x29, sp, #0x10
'''

# The sign flag precedes the compact payload. For an extended value, bits
# 1..3 of its prefix hold the byte count minus one and bit 0 extends with ones.
# The LLVM sign flag and the encoding's extension bit are independent.
# As in 18H17, widths five through seven advance past the low four bytes
# before checking the rest. Load the payload backwards to assemble it little-endian.
READ_INT = '''
    ldr w8, [x19, #0x124]
    ldr w9, [x19, #0x120]
    cmp w8, w9
    b.hs read_error
    ldr x10, [x19, #0x118]
    ldrb w2, [x10, x8]
    add x8, x8, #1
    str w8, [x19, #0x124]
    cmp x8, x9
    b.hs read_error
    ldrb w11, [x10, x8]
    add x8, x8, #1
    str w8, [x19, #0x124]
    mov w1, w11
    tbz w11, #7, llvm_call

    ubfx w12, w11, #1, #3
    add x13, x8, x12
    add x13, x13, #1
    cmp w12, #4
    b.lo payload_limit
    cmp w12, #7
    b.eq payload_limit
    add x14, x8, #4
    cmp x14, x9
    b.hi read_error
    str w14, [x19, #0x124]
payload_limit:
    cmp x13, x9
    b.hi read_error

    lsl w14, w12, #3
    mov x12, #-0x100
    lsl x12, x12, x14
    tst w11, #1
    csel x11, x12, xzr, ne
    mov x1, #0
    mov x14, x13
read_payload:
    sub x14, x14, #1
    ldrb w15, [x10, x14]
    orr x1, x15, x1, lsl #8
    cmp x14, x8
    b.hi read_payload
    orr x1, x1, x11
    str w13, [x19, #0x124]
'''

# The stock 18H17 reader loads a double directly from the stream. The donor
# call site already accepts a double and only its former stream reader changes.
READ_REAL = '''
    ldr w8, [x19, #0x124]
    add x9, x8, #8
    ldr w10, [x19, #0x120]
    cmp x9, x10
    b.hi read_error
    ldr x10, [x19, #0x118]
    ldr d0, [x10, x8]
    str w9, [x19, #0x124]
'''

HANDLERS = {
    CONST_INT: (INT_FRAME, READ_INT, "int_call"),
    CONST_REAL: (REAL_FRAME, READ_REAL, "real_call"),
}


def emit_constant(opcode: int, address: int, readers: dict) -> bytes:
    frame, reader, call_name = HANDLERS[opcode]
    llvm_call = readers[call_name]
    # Keystone assembles at zero. External targets are offsets from this body.
    source = f'''{frame}
    mov x19, x0
    bl #{readers["type"] - address:#x}
    {reader}
llvm_call:
    b #{llvm_call - address:#x}
read_error:
    b #{readers["error"] - address:#x}
'''
    return Assembler().assemble(source.splitlines())
