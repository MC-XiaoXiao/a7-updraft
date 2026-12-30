"""Link target serialized OpenGL IR readers to the private 16H88 LLVM."""
import struct

from gl_constants import emit_constant
from gl_dispatch import emit_gl_dispatch
from gl_extract_value import emit_extract_value
from gl_globals import emit_global
from gl_native import native_readers
from standalone_macho import Binding


def _is_ios15(target_build, target_ios_major):
    if target_ios_major is not None:
        return int(target_ios_major) >= 15
    if not target_build:
        return False
    from project.build.releases import build_ios_major
    return build_ios_major(target_build) in (15, 16, 17)


def adapt_gl_protocol(image, data, additions, imports, *, target_build='18H17', target_ios_major=None):
    ios15 = _is_ios15(target_build, target_ios_major)
    readers = native_readers(image)
    text = next(s for s in additions if s['name'] == '__TEXT_EXEC')
    got = next(s for s in additions if s['name'] == '__DATA_DIRTY')
    stub = text['vmaddr'] + len(text['blob'])
    pointer = got['vmaddr'] + len(got['blob'])
    ordinal = image.symbols()['_LLVMBuildInsertValue']['descriptor'] >> 8
    symbols = ['_LLVMBuildExtractValue']
    if ios15:
        symbols += ['_LLVMSetGlobalConstant', '_LLVMSetInitializer', '_LLVMAddGlobalInAddressSpace']
    code, stubs = bytearray(), {}
    for index, symbol in enumerate(symbols):
        at, cell = stub + len(code), pointer + index * 8
        stubs[symbol] = at
        imports.append(Binding(cell, symbol, ordinal, 0, 1, 0))
        # ldr x16, literal; br x16. Both sections slide with GLVM.
        code.extend(struct.pack('<II', 0x58000010 | (((cell - at) // 4) << 5), 0xd61f0200))
    routes = {}
    shift = 2 if ios15 else 0
    for opcode in (28, 30):
        routes[opcode + shift] = stub + len(code)
        code.extend(emit_constant(opcode, routes[opcode + shift], readers))
    routes[50 + shift] = stub + len(code)
    code.extend(emit_extract_value(routes[50 + shift], stubs['_LLVMBuildExtractValue'], readers))
    inserted = (50,)
    if ios15:
        for opcode in (15, 16, 110):
            routes[opcode] = stub + len(code)
            code.extend(emit_global(opcode, routes[opcode], stubs, readers))
        inserted = (15, 16, 52)
    dispatch, record = emit_gl_dispatch(image, data, stub + len(code), routes,
                                         inserted_opcodes=inserted)
    code.extend(dispatch)

    text['blob'] += code
    text['sections'].append(struct.pack('<16s16sQQIIIIIIII', b'__gl_ir', b'__TEXT_EXEC',
        stub, len(code), 0, 2, 0, 0, 0x80000400, 0, 0, 0))
    got['blob'] += bytes(8 * len(symbols))
    got['sections'].append(struct.pack('<16s16sQQIIIIIIII', b'__gl_llvm', b'__DATA_DIRTY',
        pointer, 8 * len(symbols), 0, 3, 0, 0, 0, 0, 0, 0))
    return dict(target=target_build, dispatch=record, llvm_symbol='_LLVMBuildExtractValue',
                llvm_pointer=hex(pointer), llvm_ordinal=ordinal, llvm_symbols=symbols)
