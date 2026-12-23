"""Prove unused ARM64 address results from instructions and actual call bodies.

Calls are followed until each incoming value is read, overwritten, or returned
unchanged, except for explicit runtime ABI contracts. In particular, X8 is not
assumed to be scratch: it can carry an indirect result pointer.
"""
from functools import lru_cache


class RegisterUse:
    def __init__(self, read, pointer, call_target=lambda address: address, preserves=lambda address, reg: False):
        from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
        self.decoder = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
        self.decoder.detail = True
        self.read, self.pointer, self.call_target = read, pointer, call_target
        self.preserves = preserves
        self.active = set()

    @lru_cache(None)
    def instruction(self, address):
        return next(self.decoder.disasm(self.read(address, 4), address), None)

    @staticmethod
    def register(ins, reg):
        name = ins.reg_name(reg)
        if name in ('fp', 'lr'):
            return 29 if name == 'fp' else 30
        if name in ('sp', 'wsp'):
            return 31
        if name and name[0] in 'wx' and name[1:].isdigit():
            return int(name[1:])
        return None

    def branch_target(self, ins):
        """Resolve the cache builder's ADRP / ADD-or-LDR / BR stubs."""
        if ins.mnemonic != 'br':
            return None
        page, low = self.instruction(ins.address-8), self.instruction(ins.address-4)
        if page is None or low is None or page.mnemonic != 'adrp':
            return None
        reg = ins.operands[0].reg
        base = page.operands[0].reg
        if low.operands[0].reg != reg:
            return None
        if low.mnemonic == 'add' and low.operands[1].reg == base:
            return page.operands[1].imm+low.operands[2].imm
        if low.mnemonic == 'ldr' and low.operands[1].mem.base == base:
            return self.pointer(page.operands[1].imm+low.operands[1].mem.disp)
        return None

    @lru_cache(None)
    def incoming(self, address, register):
        """Return (unused, may_survive) for one incoming register value."""
        key = address, register
        if self.preserves(address, register):
            return True, True
        if key in self.active:
            return False, True
        self.active.add(key)
        result = self.trace(address, frozenset((register,)), follow_moves=False)
        self.active.remove(key)
        return result

    def trace(self, address, tainted, *, follow_moves=True):
        from capstone.arm64_const import ARM64_OP_REG
        pending, seen, survives = [(address, tainted)], set(), False
        while pending:
            pc, live = pending.pop()
            if not live or (pc, live) in seen:
                continue
            seen.add((pc, live))
            if all(self.preserves(pc, reg) for reg in live):
                survives = True
                continue
            ins = self.instruction(pc)
            if ins is None:
                return False, True
            reads, writes = ins.regs_access()
            reads = {self.register(ins, reg) for reg in reads}
            writes = {self.register(ins, reg) for reg in writes}
            # Capstone 4 reports MOVZ/MOVN as read-modify-write and omits
            # RET's implicit LR input. Use the instruction's actual semantics.
            if ins.mnemonic in ('movz', 'movn'):
                reads.discard(self.register(ins, ins.operands[0].reg))
            elif ins.mnemonic == 'ret':
                reads.add(self.register(ins, ins.operands[0].reg) if ins.operands else 30)
            if ins.mnemonic in ('bl', 'blr'):
                if ins.mnemonic != 'bl':
                    return False, True
                target = self.call_target(ins.operands[0].imm)
                if target is None:
                    return False, True
                after = set(live)-{30}
                for reg in live-{30}:
                    unused, preserved = self.incoming(target, reg)
                    if not unused:
                        return False, True
                    if not preserved:
                        after.discard(reg)
                pending.append((pc+4, frozenset(after)))
                continue
            if (follow_moves and ins.mnemonic == 'mov' and len(ins.operands) == 2
                    and all(op.type == ARM64_OP_REG for op in ins.operands)):
                destination, source = (self.register(ins, op.reg) for op in ins.operands)
                after = set(live)-writes
                if source in live:
                    if destination is not None:
                        after.add(destination)
            else:
                if live & reads:
                    return False, True
                after = set(live)-writes
            after = frozenset(after)
            name = ins.mnemonic
            if name == 'ret':
                survives |= bool(after)
                continue
            if name == 'br':
                target = self.branch_target(ins)
                if target is None:
                    return False, True
                pending.append((target, after))
                continue
            if name in ('brk', 'udf'):
                return False, True
            if name == 'b':
                pending.append((ins.operands[0].imm, after))
            else:
                pending.append((pc+4, after))
                if name.startswith('b.') or name in ('cbz', 'cbnz', 'tbz', 'tbnz'):
                    pending.append((ins.operands[-1].imm, after))
        return True, survives

    def dead_result(self, address):
        ins = self.instruction(address)
        reg = self.register(ins, ins.operands[0].reg)
        unused, survives = self.trace(address+4, frozenset((reg,)))
        return unused and not survives
