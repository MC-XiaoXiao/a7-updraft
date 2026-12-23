"""Discover the reset vector, translation controls and the stock KPI universe."""
import re
import struct

from project.analysis.native_abi import inspect_classes
from .macho import adrp_add, decode_movwide, u32
from .models import MotherKernelInfo


def reset_base(image):
    va = image.entry & ~4095
    pos = image.va_to_off(va, 0x414)
    oslar, daif, page, add, vbar = struct.unpack_from('<5I', image.data, pos + 0x400)
    if (u32(image.data, pos) != 0x14000100 or (oslar, daif) != (0xd510109f, 0xd5034fdf)
            or adrp_add(va + 0x408, page, add) is None or vbar != 0xd518c000 | (add & 31)):
        raise ValueError(f'invalid reset vector at {va:#x}')
    return va


def tcr_sites(image):
    """Return (MSR offset, value source offset, value, source kind) per TCR_EL1 write."""
    code = image.segments['__TEXT_EXEC']
    data = image.data
    sites = []
    for match in re.compile(rb'[\x40-\x5f]\x20\x18\xd5').finditer(data, code.off, code.off + code.size):
        off = match.start()
        if off % 4:
            continue
        reg = data[off] & 31
        a, b, c, d = struct.unpack_from('<4I', data, off - 16)
        if d & 0xffc0001f == 0xf9400000 | reg and d >> 5 & 31 == c & 31:
            va = adrp_add(image.off_to_va(off - 12), b, c)
            addr = va + (d >> 10 & 4095) * 8
            const = image.segments['__DATA_CONST']
            if not const.vm <= addr <= const.vm + const.size - 8:
                raise ValueError('restore TCR outside __DATA_CONST')
            at = image.va_to_off(addr)
            sites.append((off, at, struct.unpack_from('<Q', data, at)[0], 'restore'))
        elif (b, c, d & 0xff00001f, reg) == (0xca404001, 0x92401421, 0xb5000001, 0):
            # set_tcr(x0) checks T0SZ == T1SZ. No immediate is encoded in this function.
            sites.append((off, None, None, 'argument'))
        else:
            value = 0
            lanes = {}
            for pos in range(off - 4, off - 20, -4):
                word = u32(data, pos)
                move = decode_movwide(word)
                if not move or move[0] != reg or not word >> 31:
                    break
                _, imm, shift, keep = move
                if shift not in lanes:
                    lanes[shift] = pos
                    value |= imm << shift
                if not keep:
                    break
            if 32 not in lanes or not {0, 16} <= lanes.keys():
                raise ValueError(f'unresolved TCR_EL1 write at {image.off_to_va(off):#x}')
            sites.append((off, lanes[32], value, 'immediate'))
    return tuple(sites)


def identity(image):
    banner = re.search(rb'Darwin Kernel Version [^\0]+', image.data)[0].decode()
    version, soc = re.search(r'xnu-([\d.]+)[^/]+/\w*ARM64_(\w+)', banner).groups()
    return banner, tuple(map(int, version.split('.'))), soc


def identify(image, source, directory):
    banner, version, soc = identity(image)
    sites = tcr_sites(image)
    tcr, = [value for _, _, value, kind in sites if kind == 'restore']
    for _, _, value, _ in sites:
        if value is None:
            continue
        tg = (value >> 14 & 3, value >> 30 & 3)
        if tg != (0, 2):
            raise ValueError(f'{soc}: {"16KB" if tg == (2, 1) else "non-4KB"} '
                             f'TCR_EL1 TG0={tg[0]} TG1={tg[1]}, A7 requires 4KB')
    reset = reset_base(image)
    records = inspect_classes(source, source, directory)['classes']
    summary = dict(count=len(records), with_vtable=sum(bool(c['slots']) for c in records),
                   with_parent=sum(bool(c['super']) for c in records),
                   instance_sizes={c['name']: c['instance_size'] for c in records
                                   if c['name'] in ('OSObject', 'IOService', 'IOUserClient', 'OSMetaClass')})
    return MotherKernelInfo(image.mother_id, banner, version, soc, 4096, tcr, image.entry, reset,
                            image.segments['__TEXT'].vm, image.vm_span, len(image.symbols),
                            tuple(k['CFBundleIdentifier'] for k in image.kexts), summary)
