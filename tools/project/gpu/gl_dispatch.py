"""Route target GL streams through the 16H88 GLVM operation table."""

import struct

from gl_native import instruction_site, rules


DISPATCH_CODE = bytes.fromhex('c816018b080540f9e083009100013fd6')
EXTRACT_VALUE = 50


def _branch(site, target):
    delta = target - site
    if delta & 3 or not -(1 << 27) <= delta < (1 << 27):
        raise ValueError('GLVM dispatch branch is out of range')
    return 0x14000000 | ((delta >> 2) & 0x3ffffff)


def emit_gl_dispatch(image, data, address, special_routes, *, inserted_opcodes=(EXTRACT_VALUE,)):
    """Patch the donor table lookup and return its same-image redirect code."""
    dispatch_site = instruction_site(image, rules()['dispatch'])
    offset = image.offset(dispatch_site)
    if data[offset:offset + len(DISPATCH_CODE)] != DISPATCH_CODE:
        raise ValueError('Unexpected 16H88 GLVM dispatch instructions')
    words = []
    for opcode, handler in sorted(special_routes.items()):
        site = address + 4 * len(words)
        pages = (handler >> 12) - ((site + 8) >> 12)
        if not -(1 << 20) <= pages < (1 << 20):
            raise ValueError('GLVM handler address is out of range')
        words.extend((
            0x7100003f | (opcode << 10),  # cmp w1, #opcode
            0x54000081,  # b.ne to the next comparison
            0x90000008 | ((pages & 3) << 29) | (((pages >> 2) & 0x7ffff) << 5),  # adrp x8, handler
            0x91000108 | ((handler & 0xfff) << 10),  # add x8, x8, #page_offset
            _branch(site + 16, dispatch_site + 8),  # donor sets x0 and calls x8
        ))

    # Shared arithmetic handlers also use w1 to select their LLVM function.
    # Remove inserted wire opcodes from highest to lowest before that lookup.
    for opcode in sorted(inserted_opcodes, reverse=True):
        words.extend((
            0x7100003f | ((opcode + 1) << 10),
            0x54000043,  # b.lo past the subtraction
            0x51000421,  # sub w1, w1, #1
        ))
    words.extend((
        struct.unpack_from('<I', DISPATCH_CODE)[0],  # add x8, x22, x1, lsl #5
        _branch(address + 4 * (len(words) + 1), dispatch_site + 4),
    ))
    replacement = struct.pack('<I', _branch(dispatch_site, address))
    data[offset:offset + 4] = replacement
    return struct.pack(f'<{len(words)}I', *words), dict(
        site=hex(dispatch_site), adapter=hex(address), before=DISPATCH_CODE[:4].hex(),
        after=replacement.hex(), routes={opcode: hex(handler) for opcode, handler in sorted(special_routes.items())})
