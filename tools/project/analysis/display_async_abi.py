"""Selected generic scheduler interface used by framebuffer panel lookup."""
from __future__ import annotations

import struct
from pathlib import Path

from project.analysis.native_abi import ProviderImage, adrp_target, branch_target, canonical_mov
from project.analysis.pmgr_abi import resolve


def asynchronous_contract(image: ProviderImage, classes: dict, symbols: dict) -> dict:
    bundle = 'com.apple.driver.AppleM2ScalerCSCDriver'
    regions, _ = image.regions(bundle)

    def locate(label, prefix, args=None):
        pattern = struct.pack('<' + 'I' * len(prefix), *prefix)
        matches = []
        for start, size in regions:
            data = image.read(start, size)
            offset = data.find(pattern)
            while offset >= 0:
                if offset % 4 == 0 and (args is None or
                        {canonical_mov(w) for w in struct.unpack_from('<2I', data, offset + len(pattern))} == args):
                    matches.append(start + offset)
                offset = data.find(pattern, offset + 4)
        if len(matches) != 1:
            raise ValueError(f'display ABI: scheduler {label} absent or ambiguous')
        return matches[0]

    scheduler, base = classes['IOAsynchronousScheduler'], classes['OSObject']
    instance_size = scheduler['instance_size']
    typed_allocator = image.darwin_version.startswith('Darwin Kernel Version 21.')
    if typed_allocator:
        factory = locate('factory', [0xa9bd57f6, 0xa9014ff4, 0xa9027bfd, 0x910083fd,
            0xaa0003f4, 0x52801040, 0x52800321, 0xd2800002, 0xd2800003])
        allocation = factory + 52
        if (image.word(allocation - 4) != 0x52800001 | (instance_size << 5)
            or image.word(allocation) >> 26 != 0x25
            or resolve(image, branch_target(allocation, image.word(allocation))) != symbols['_OSObject_typed_operator_new']):
            raise ValueError('display ABI: scheduler typed allocation changed')
        table_index, meta_index, init_index = 19, 15, 24
    else:
        factory = locate('factory', [0xd10103ff, 0xa90157f6, 0xa9024ff4,
            0xa9037bfd, 0x9100c3fd, 0xaa0003f4, 0x52800000 | (instance_size << 5)])
        table_index, meta_index, init_index = 13, 9, 19
    f = struct.unpack('<44I', image.read(factory, 176))
    vtable = adrp_target(factory + 4 * table_index, f[table_index]) + ((f[table_index + 1] >> 10) & 4095)
    metaclass = adrp_target(factory + 4 * meta_index, f[meta_index]) + ((f[meta_index + 1] >> 10) & 4095)
    # Small queues address the action field directly. Large queues load its
    # displacement into w8. Both store the input action 56 bytes from the end.
    action_field = instance_size - 56
    if action_field < 0x8000:
        store = (0xf9000274 | ((action_field // 8) << 10),)
    else:
        store = (0x52800008 | (action_field << 5), 0xf8286a74)
    store_index = init_index + 4
    if (scheduler['super'] != 'OSObject'
        or len(scheduler['slots']) != len(base['slots'])
        or vtable != symbols['__ZTV23IOAsynchronousScheduler'] + 16
        or metaclass != symbols['__ZN23IOAsynchronousScheduler10gMetaClassE']
        or f[table_index + 2] != 0xf9000008
        or f[init_index:store_index] != (0xf9400268, 0xf9403508, 0xaa1303e0, 0xd63f0100)
        or f[store_index:store_index + len(store)] != store
        or f[store_index + len(store)] & 0xfff8001f != 0x37000000):
        raise ValueError('display ABI: scheduler factory layout or default action changed')
    if typed_allocator:
        start = locate('default action start', [0xa9bc5ff8, 0xa90157f6, 0xa9024ff4, 0xa9037bfd,
            0x9100c3fd, 0xaa0503f3, 0xaa0403f4, 0xaa0303f5, 0xaa0203f6, 0xaa0103f7, 0xaa0003f8,
            0x52801100, 0x52801761, 0xd2800002, 0xaa1703e3])
        forward = struct.unpack('<8I', image.read(start + 64, 32))
        if forward != (0xaa1803e0, 0xd2800001, 0xaa1703e2, 0x52800023,
                       0xaa1603e4, 0xaa1503e5, 0xaa1403e6, 0xaa1303e7):
            raise ValueError('display ABI: scheduler default action forwarding changed')
        tail_pc = start + 112
    else:
        start = locate('default action start', [0xaa0503e7, 0xaa0403e6,
            0xaa0303e5, 0xaa0203e4, 0xaa0103e2], args={0xd2800001, 0x52800023})
        tail_pc = start + 28
    tail = image.word(tail_pc)
    if tail & 0xfc000000 != 0x14000000:
        raise ValueError('display ABI: scheduler start no longer delegates to enqueue')
    enqueue = branch_target(tail_pc, tail)
    q = struct.unpack('<63I', image.read(enqueue, 252))
    # ID pointer controls automatic removal. Action and all four arguments
    # are stored verbatim; the event source starts execution asynchronously.
    if typed_allocator:
        queue_call, retain_indices = 39, (38,)
        if (q[7:15] != (0xaa0703f4, 0xaa0603f5, 0xaa0503f6, 0xaa0403f7,
                        0xaa0303f9, 0xaa0203fb, 0xaa0103fa, 0xaa0003f3)
            or q[30:39] != (0xf100037f, 0x1a9f17e8, 0x39004b08, 0x39004719,
                            0xf900071a, 0xa901db17, 0xa902d315, 0xaa1303e0, 0xaa1803e1)
            or q[50:53] != (0x39404708, 0x34000068, 0xaa1303e0)
            or q[53] >> 26 != 0x25):
            raise ValueError('display ABI: scheduler argument or notification ABI changed')
        signal = branch_target(enqueue + 53 * 4, q[53])
        if struct.unpack('<8I', image.read(signal + 44, 32)) != (
            0xf9400008, 0xf9407d04, 0xd2800001, 0xd2800002, 0x52800003,
            0xa9417bfd, 0xa8c24ff4, 0xd61f0080):
            raise ValueError('display ABI: scheduler notification call changed')
    else:
        queue_call, retain_indices = 33, (33, 36, 40)
        if (q[:15] != (0xa9ba6ffc, 0xa90167fa, 0xa9025ff8, 0xa90357f6,
                   0xa9044ff4, 0xa9057bfd, 0x910143fd, 0xaa0703f5,
                   0xaa0603f6, 0xaa0503f7, 0xaa0403f8, 0xaa0303f9,
                   0xaa0203fb, 0xaa0103fa, 0xaa0003f3)
            or q[24:31] != (0xf100037f, 0x1a9f17e8, 0x39004a88,
                        0x39004699, 0xf900069a, 0xa901de98, 0xa902d696)
            or not any(q[i:i+2] == (0xf9400008, 0xf9407d08)
                       and set(q[i+2:i+5]) == {0xd2800001, 0xd2800002, 0x52800003}
                       and q[i+5] == 0xd63f0100 for i in (48, 49))):
            raise ValueError('display ABI: scheduler argument or notification ABI changed')
    if q[queue_call] >> 26 != 0x25:
        raise ValueError('display ABI: scheduler enqueue no longer calls queue')
    queue = branch_target(enqueue + 4 * queue_call, q[queue_call])
    queue_words = struct.unpack('<58I', image.read(queue, 232))
    # checkAndQueueArgument retains the scheduler for every queued entry.
    if not any(queue_words[i:i+4] == (0xf9400268, 0xf9401108, 0xaa1303e0, 0xd63f0100)
               for i in retain_indices):
        raise ValueError('display ABI: queued scheduler ownership changed')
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
