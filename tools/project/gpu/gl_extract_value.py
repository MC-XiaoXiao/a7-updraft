"""Decode the iOS 14 GLVM extractvalue operation with the 16H88 LLVM ABI."""

from project.analysis.armv8 import Assembler


def emit_extract_value(address: int, llvm_stub: int, readers: dict) -> bytes:
    # 18H17 _glpLLVMBuildExtractValue (0x1b19328f4) reads a Value, a
    # packed u32 and an optional name. Reuse the 16H88 deserializers and
    # _strnlen stub used by _glpLLVMBuildInsertValue (0x1a2552a5c).
    return Assembler().assemble([
        'stp x22, x21, [sp, #-0x30]!',
        'stp x20, x19, [sp, #0x10]',
        'stp x29, x30, [sp, #0x20]',
        'add x29, sp, #0x20',
        'mov x19, x0',
        f'bl #{readers["value"] - address}',  # glpDeserializeLLVMValue
        'mov x20, x0',
        'mov x0, x19',
        f'bl #{readers["u32"] - address}',  # glpDeserializeuint32
        'mov w21, w0',
        'adr x22, empty_name',
        'ldr w8, [x19, #0x140]',        # serialize names
        'cbz w8, build_extract',
        'ldr x8, [x19, #0x118]',        # stream
        'ldr w9, [x19, #0x124]',        # cursor
        'ldr w1, [x19, #0x120]',        # strnlen takes the full stream size
        'add x22, x8, w9, uxtw',
        'mov x0, x22',
        f'bl #{readers["strnlen"] - address}',  # strnlen
        'ldr w8, [x19, #0x124]',
        'add w8, w0, w8',
        'add w8, w8, #1',
        'str w8, [x19, #0x124]',
        'build_extract:',
        'ldr x0, [x19, #0x10]',         # LLVM builder
        'mov x1, x20',
        'mov w2, w21',
        'mov x3, x22',
        f'bl #{llvm_stub - address}',   # LLVMBuildExtractValue
        'ldr w8, [x19, #0x138]',        # next Value slot
        'add w9, w8, #1',
        'str w9, [x19, #0x138]',
        'ldr x9, [x19, #0x150]',        # Value table
        'str x0, [x9, x8, lsl #3]',
        'ldp x29, x30, [sp, #0x20]',
        'ldp x20, x19, [sp, #0x10]',
        'ldp x22, x21, [sp], #0x30',
        'ret',
        'empty_name:',
        '.long 0',
    ])
