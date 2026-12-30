"""Select an iPhone routing profile without changing the A7 VAD tuning names."""
from bisect import bisect_right
from itertools import pairwise, takewhile
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_REG_W0, ARM64_REG_W1, ARM64_REG_XZR

from project.build.binary_patch import _string_xrefs
from project.build.macho_locations import Image
from project.dyld.image import function_starts, stub_symbols
from project.stock_patch.macho import branch_target


def _move(ins):
    return ins.mnemonic in ('mov', 'movz') and ins.operands[1].type == ARM64_OP_IMM


class VirtualAudio(Image):
    def __init__(self, data):
        super().__init__(data)
        self.text = self.section('__TEXT/__text')
        self.starts = list(function_starts(data))
        self.stubs = stub_symbols(data)
        self.cs = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
        self.cs.detail = True
        self.cs.skipdata = True

    def code(self, pc):
        end = self.starts[bisect_right(self.starts, pc)]
        return self.cs.disasm(self.read(pc, end - pc), pc)

    def function(self, message):
        pos = self.data.index(message)
        literal = self.data[self.data.rindex(b'\0', 0, pos) + 1:self.data.index(b'\0', pos) + 1]
        ref, = _string_xrefs(self, self.text, literal)
        return self.starts[bisect_right(self.starts, ref) - 1]

    def handlers(self, database):
        if b'Could not find iOS routing handlers' in self.data:
            return self.function(b'Could not find iOS routing handlers')
        # The combined routing initializer calls the two factories in sequence.
        start = self.text['vm']
        words = struct.iter_unpack('<I', self.read(start, self.text['size']))
        call = next(pc for pc, (word,) in zip(range(start, start + self.text['size'], 4), words)
                    if branch_target(pc, word) == database)
        return next(i.operands[0].imm for i in self.code(call + 4) if i.mnemonic == 'bl')

    def dispatch(self, pc):
        return list(takewhile(lambda i: i.mnemonic != 'br', self.code(pc)))

    def switch(self, pc):
        """Decode the bounded product switch, excluding branches to its default."""
        code = self.dispatch(pc)
        bound = next(j for j, i in enumerate(code) if i.mnemonic == 'b.hi')
        bias, compare, default = code[bound - 2:bound + 1]
        first = bias.operands[2].imm if bias.mnemonic == 'sub' else 0
        count = compare.operands[1].imm + 1
        addresses = {}
        for i in code[bound + 1:]:
            op = i.operands
            if i.mnemonic in ('adrp', 'adr'):
                addresses[op[0].reg] = op[1].imm
            elif i.mnemonic == 'add' and op[1].reg in addresses and op[2].type == ARM64_OP_IMM:
                addresses[op[0].reg] = addresses[op[1].reg] + op[2].imm
            elif i.mnemonic in ('ldrb', 'ldrh', 'ldrsw'):
                table = addresses[op[1].mem.base]
                fmt = {'ldrb': 'B', 'ldrh': 'H', 'ldrsw': 'i'}[i.mnemonic]
        # arm64 uses instruction indices, arm64e uses signed byte displacements.
        base = addresses[code[-1].operands[1].reg]
        scale = 1 << code[-1].operands[2].shift.value
        entries = struct.unpack(f'<{count}{fmt}', self.read(table, count * struct.calcsize(fmt)))
        cases = {n: base + scale * delta for n, delta in enumerate(entries, first)}
        return {n: addr for n, addr in cases.items() if addr != default.operands[0].imm}

    def path(self, pc):
        """Follow shared case tails, including tail calls to routing constructors."""
        while True:
            i = next(self.cs.disasm(self.read(pc, 4), pc))
            yield i
            if i.mnemonic.startswith('ret'):
                return
            pc = i.operands[0].imm if i.mnemonic == 'b' else pc + i.size

    def products(self, formatter):
        # Unsuffixed boards store a zero third argument to "%c%d%c".
        products = {}
        for n, pc in self.switch(formatter).items():
            case = self.path(pc)
            suffix = next(case)
            if suffix.mnemonic == 'str' and suffix.operands[0].reg == ARM64_REG_XZR:
                moves = (i.operands[1].imm for i in case if _move(i))
                number, letter = next(moves), next(moves)
                products[chr(letter) + str(number)] = n
        return products

    def selector(self, transducers, product):
        # Follow the transducer factory's getter through its optional cached wrapper.
        getter = next(i.operands[0].imm for i in reversed(self.dispatch(transducers)) if i.mnemonic == 'bl')
        while True:
            call = next(i.operands[0].imm for i in self.code(getter) if i.mnemonic == 'bl'
                        and self.stubs.get(i.operands[0].imm) in (None, '_MGGetProductType'))
            if call in self.stubs:
                break
            getter = call
        return next(i for i in self.code(getter) if _move(i) and i.operands[0].reg == ARM64_REG_W0
                    and i.operands[1].imm == product)

    def has_corespeech(self, constructor):
        # Some constructors form 'cspr' by adding a delta to another category.
        category = int.from_bytes(b'cspr', 'big')
        values = {}
        for i in self.code(constructor):
            if _move(i):
                values[i.operands[0].reg] = i.operands[1].imm
            elif i.mnemonic == 'movk':
                dst, imm = i.operands
                shift = imm.shift.value
                values[dst.reg] = (values.get(dst.reg, 0) & ~(0xffff << shift)) | (imm.imm << shift)
                if values[dst.reg] == category:
                    return True
            elif i.mnemonic == 'add' and i.operands[2].type == ARM64_OP_IMM:
                _, src, imm = i.operands
                if values.get(src.reg, 0) + (imm.imm << imm.shift.value) == category:
                    return True
        return False

    def donors(self, products, supported, routes, formatter):
        for name in ('n69', 'n71', 'd79'):
            donor = products.get(name)
            if donor not in supported:
                continue
            path = self.path(routes[donor])
            for arg, call in pairwise(path):
                if (call.mnemonic == 'bl' and call.operands[0].imm == formatter and _move(arg)
                        and arg.operands[0].reg == ARM64_REG_W1 and arg.operands[1].imm == donor):
                    constructor = next(i.operands[0].imm for i in path if i.mnemonic == 'bl'
                                       and i.operands[0].imm not in self.stubs)
                    if self.has_corespeech(constructor):
                        yield donor, arg
                    break


def patch(data, board):
    image = VirtualAudio(data)
    formatter = image.function(b'%c%d%c')
    products = image.products(formatter)
    product = products[board.lower()]
    database = image.function(b'Unknown product ID')
    transducers = image.function(b'Unknown Transducer Database')
    routes = image.switch(database)
    handlers = image.switch(image.handlers(database))
    supported = routes.keys() & handlers.keys() & image.switch(transducers).keys()
    if product in supported:
        return None

    selector = image.selector(transducers, product)
    donor, tuning = next(image.donors(products, supported, routes, formatter))
    output = bytearray(data)
    for ins, value in ((selector, donor), (tuning, products['n51'])):
        word = image.word(ins.address) & ~(0xffff << 5) | value << 5
        struct.pack_into('<I', output, image.offset(ins.address), word)
    return output
