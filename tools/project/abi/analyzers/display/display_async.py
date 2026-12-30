"""Selected generic scheduler interface used by framebuffer panel lookup."""
from __future__ import annotations

import struct
from pathlib import Path

from project.abi.core import ProviderImage, canonical_mov


def asynchronous_contract(image: ProviderImage, classes: dict, symbols: dict) -> dict:
    bundle = 'com.apple.driver.AppleM2ScalerCSCDriver'
    from project.abi.graph import BundleIndex

    graph = BundleIndex(image, bundle, {'classes': classes.values(), 'symbols': symbols})
    scheduler, base = classes['IOAsynchronousScheduler'], classes['OSObject']
    instance_size = scheduler['instance_size']
    vtable = symbols['__ZTV23IOAsynchronousScheduler'] + 16
    init_slot = base['slots'].index(symbols['__ZN8OSObject4initEv'])
    indirect = image.darwin_version.startswith('Darwin Kernel Version 23.')
    if indirect:
        # The scheduler factory allocates through the metaclass before init.
        meta = '__ZN23IOAsynchronousScheduler10gMetaClassE'
        factory, = graph.query(symbols=[meta], vslots=[init_slot, 5])
        alloc, = graph.query(symbols=[meta], calls=['_OSObject_typed_operator_new', '__ZN8OSObjectC2EPK11OSMetaClass'])
        allocation = graph.functions[alloc]
    else:
        factory, = (pc for pc in graph.query(symbols=['__ZN23IOAsynchronousScheduler10gMetaClassE'],
                                             calls=['__ZN8OSObjectC2EPK11OSMetaClass'], vslots=[init_slot])
                    if vtable in graph.functions[pc].refs)
        allocation = graph.functions[factory]
    create = graph.functions[factory]
    allocator, = allocation.call_names & {'_OSObject_typed_operator_new', '__ZN8OSObjectnwEm'}
    # The default action is installed after the virtual init call.
    action_field = instance_size - 56
    body = [w for w, in struct.iter_unpack('<I', image.read(factory, create.size))]
    if indirect:
        _, init = (j for j, w in enumerate(body) if w == 0xf9400008 | init_slot << 10 | 8 << 5
                            and body[j+1] == 0xd63f0100)
        store = init + 2
    else:
        init, = (j for j, w in enumerate(body) if w & 0xffc00000 == 0xf9400000
                 and (w >> 10 & 4095) == init_slot and body[j+2] == 0xd63f0000 | (w & 31) << 5)
        store = init + 3
    if body[store] & 0xffc00000 == 0xf9000000:
        offset = (body[store] >> 10 & 4095) * 8
    else:
        offset = body[store] >> 5 & 65535
        store += 1
    size_arg = int(allocator == '_OSObject_typed_operator_new')
    size_code = ([w for w, in struct.iter_unpack('<I', image.read(allocation.start, allocation.size))]
                 if indirect else body)
    if (0x52800000 | instance_size << 5 | size_arg not in size_code
            or scheduler['super'] != 'OSObject' or len(scheduler['slots']) != len(base['slots'])
            or offset != action_field or body[store+1] & 0xfff8001f != 0x37000000):
        raise ValueError('display ABI: scheduler factory layout or default action changed')

    # Track arguments through the optional trace call and its saved registers.
    # start(self, id, a, b, c, d) tail-calls enqueue(self, NULL, id, 1, a, b, c, d).
    def forwards_default(fn):
        regs = list(range(32))
        for w, in struct.iter_unpack('<I', image.read(fn.start, fn.size)):
            w = canonical_mov(w)
            if w >> 26 == 0x05:
                break
            if w & 0xffe0ffe0 == 0xaa0003e0:
                regs[w & 31] = regs[w >> 16 & 31]
            elif w & 0x7f800000 == 0x52800000:
                regs[w & 31] = ('imm', w >> 5 & 65535)
            elif w >> 26 == 0x25:
                regs[:18] = [None] * 18
        return regs[:8] == [0, ('imm', 0), 1, ('imm', 1), 2, 3, 4, 5]

    start, = (fn.start for fn in graph.functions.values()
              if fn.tail_target in graph.functions and forwards_default(fn))
    enqueue = graph.functions[start].tail_target
    # The queue retains the scheduler while the enqueue path signals
    # interruptOccurred either directly or through a notification helper.
    submit = graph.functions[enqueue]
    retain = base['slots'].index(symbols['__ZNK8OSObject6retainEv'])
    queue, = graph.query(candidates=submit.calls, vslots=[retain], calls=['_lck_mtx_lock','_lck_mtx_unlock'])
    signal = classes['IOInterruptEventSource']['slots'].index(
        symbols['__ZN22IOInterruptEventSource17interruptOccurredEPvP9IOServicei'])
    if signal not in submit.vslots and not graph.query(candidates=submit.calls, vslots=[signal]):
        raise ValueError('display ABI: scheduler notification call changed')

    # Recover the saved arguments and the two pairs stored in the queue record.
    saved = {}
    record = {}
    for w, in struct.iter_unpack('<I', image.read(enqueue, submit.size)):
        if w & 0xffe0ffe0 == 0xaa0003e0 and w & 31 >= 19:
            saved[w & 31] = w >> 16 & 31
        elif w & 0xffc00000 == 0xa9000000 and w >> 5 & 31 != 31:
            offset = (w >> 15 & 127)*8
            record[offset] = (saved.get(w & 31), saved.get(w >> 10 & 31))
        elif w & 0xffc00000 == 0xf9000000 and w >> 5 & 31 != 31:
            record[(w >> 10 & 4095)*8] = saved.get(w & 31)
        elif w & 0xffc00000 == 0x39000000:
            record[w >> 10 & 4095] = saved.get(w & 31)
        elif w & 0xffc003ff == 0xf100001f | (w & 0x3e0):
            id_arg = saved.get(w >> 5 & 31)
    if (id_arg,record[8],record[17],record[24],record[40]) != (2,1,3,(4,5),(6,7)):
        raise ValueError('display ABI: scheduler argument or notification ABI changed')
    return {
        'bundle': bundle,
        'factory_entry': hex(factory), 'start_entry': hex(start),
        'enqueue_entry': hex(enqueue), 'queue_entry': hex(queue),
        'argument_count': 4, 'null_id_automatically_removes_entry': True,
        'queue_retains_scheduler': True, 'owns_argument_objects': False,
        'instance_size': instance_size, 'default_action_field': action_field,
        'virtual_count': len(scheduler['slots']),
        'h7_hardware_imported': False,
    }


def emit_asynchronous_header(contract: dict, directory: Path) -> dict[str, int]:
    (directory / 'NativeDisplayAsync.h').write_text('''/* Selected generic scheduler; native object remains opaque. */
#pragma once
#include <IOKit/IOReturn.h>
#include <libkern/c++/OSObject.h>
using N51DisplayAsyncAction=void (*)(void *,void *,void *,void *);
extern "C" OSObject *n51_display_async_create(N51DisplayAsyncAction);
extern "C" IOReturn n51_display_async_start(OSObject *,UInt32 *,void *,void *,void *,void *);
''')
    return {'_n51_display_async_create': int(contract['factory_entry'], 16),
            '_n51_display_async_start': int(contract['start_entry'], 16)}
