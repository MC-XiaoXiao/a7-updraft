"""Recover Darwin 21's native AWDL mbuf bridge and buffer-pool contract."""
import struct

from project.analysis.native_abi import adrp_target, branch_target, match_instructions
from project.analysis.pmgr_abi import resolve


FAMILY = 'com.apple.iokit.IO80211Family'
CORE = 'com.apple.driver.AppleBCMWLANCore'


def capture_buffer_contract(image, classes):
    """Follow the buffer from the native WLAN producers to AWDL and the pool."""
    def text(bundle):
        start, size = image.section(bundle, b'__TEXT_EXEC', b'__text')
        return [(start, image.read(start, size))]

    def local(start, size):
        return [(start, image.read(start, size))]

    def unique(regions, signature):
        pc, = match_instructions(regions, signature)
        return pc

    def target(pc):
        return resolve(image, branch_target(pc, image.word(pc)))

    def field(pc):
        return (image.word(pc) >> 10 & 4095) * 8

    family, core = text(FAMILY), text(CORE)
    bridge = unique(family, 'a9ba6ffc a90167fa a9025ff8 a90357f6 a9044ff4 a9057bfd '
                    '910143fd aa0003f6 f9400008/ffc003ff f9400100/ffc003ff '
                    'b4000000/ff00001f aa0403f3 aa0303f4 aa0203f5 aa0103f8 '
                    '94000000/fc000000 b4000000/ff00001f aa0003f7')
    vif_state, vif_pool = field(bridge + 32), field(bridge + 36)
    acquire = target(bridge + 60)
    checkout = unique(local(acquire, 60), 'aa0003f4 f9400008/ffc003ff '
                      'f9400100/ffc003ff 94000000/fc000000 f9400288/ffc003ff '
                      'f9400109/ffc003ff b4000009/ff00001f f9400113')
    pool_state = field(checkout + 4)

    # The bridge borrows the mbuf chain, then gives its newly checked-out
    # buffer to the typed receiver. Nothing after the tail call owns it.
    handoff = unique(local(bridge, 0x168), 'f94002e8/ffc003ff f9000119/ffc003ff '
                     'aa1603e0 aa1703e1 aa1503e2 aa1403e3 aa1303e4 '
                     'a9457bfd a9444ff4 a94357f6 a9425ff8 a94167fa a8c66ffc '
                     '14000000/fc000000')
    typed_capture = target(handoff + 52)
    buffer_state, length = field(handoff), field(handoff + 4)
    peer = unique(local(typed_capture, 0xac), 'f9400008 f9400108/ffc003ff '
                  'aa1303e1 52800182 aa1503e3 aa1403e4 d63f0100')
    peer_slot = field(peer + 4) // 8
    peer_capture = classes['IO80211AWDLPeerManager']['slots'][peer_slot]
    pool_return = unique(local(typed_capture, 0xac), 'f9400268/ffc003ff '
                         'f9400100/ffc003ff b4000000/ff00001f aa1303e1 '
                         'a9437bfd a9424ff4 a94157f6 a8c45ff8 14000000/fc000000')
    recycle = target(pool_return + 32)
    peer_return = unique(local(peer_capture, 0x210), 'f9400268/ffc003ff '
                         'f9400100/ffc003ff b4000000/ff00001f aa1303e1 '
                         '94000000/fc000000 52800000')
    owner = field(pool_return + 4)
    if (field(pool_return), field(peer_return), field(peer_return + 4), target(peer_return + 16)) != (
            buffer_state, buffer_state, owner, recycle):
        raise ValueError('Wi-Fi capture: native buffer return paths differ')

    # The native Core feeds a pool buffer through its bounded copy and
    # length setter before transferring it to the same VIF receiver.
    producers = match_instructions(core, 'aa1303e0 94000000/fc000000 94000000/fc000000 '
                                   'b4000000/ff00001f aa0003f4 d2800001 aa0003e2/ffe0ffff '
                                   'aa1503e3 94000000/fc000000 b4000000/ff00001f '
                                   'aa1403e0 aa1503e1 94000000/fc000000 910003e3/ffc003ff '
                                   'aa1303e0 aa1403e1 52800182 52800004/ffe0001f '
                                   '94000000/fc000000')
    producers = [pc for pc in producers if target(pc + 8) == acquire
                 and target(pc + 72) == typed_capture]
    (pool_getter, copy, set_length, metadata_bytes), = {
        (target(pc + 4), target(pc + 32), target(pc + 48),
         image.word(pc + 68) >> 5 & 65535) for pc in producers
    }
    if (image.word(pool_getter), image.word(pool_getter + 4), image.word(pool_getter + 8),
            image.word(set_length), image.word(set_length + 4), image.word(set_length + 8)) != (
            image.word(bridge + 32), image.word(bridge + 36), 0xd65f03c0,
            0xf9400008 | (buffer_state // 8 << 10), 0xf9000101 | (length // 8 << 10), 0xd65f03c0):
        raise ValueError('Wi-Fi capture: native pool getter or length setter differs')
    bounds = unique(local(copy, 72), '8b01006b f940012a/ffc003ff eb0a017f '
                    '54000008/ff00001f f9400120/ffc003ff 9b080541')
    slab_capacity = field(bounds + 4)
    validate = unique(local(peer_capture, 0x160), 'aa1403e0 aa1303e1 aa1603e2 aa1503e3 '
                      '94000000/fc000000 36000000/ff00001f')
    validator = target(validate + 16)
    validation = unique(local(validator, 0x50), 'b4000001/ff00001f b4000002/ff00001f '
                        'f100007f/ffc003ff 54000009/ff00001f f940002a/ffc003ff '
                        'f9400148/ffc003ff f9400149/ffc003ff b4000009/ff00001f b100051f')
    if (image.word(validation + 8) >> 10 & 4095) + 1 != metadata_bytes:
        raise ValueError('Wi-Fi capture: native metadata producer and reader disagree')

    pool_init = unique(family, '90000009/9f00001f 3dc00120/ffc003ff 3d8003e0 '
                       'f9400009/ffc003ff a942812a f9400149/ffc003ff a901a3e9 '
                       '94000000/fc000000 f9000be0 910003e0 94000000/fc000000 '
                       'f9400268/ffc003ff f9000100/ffc003ff b5000000/ff00001f')
    if (field(pool_init + 12), field(pool_init + 44), field(pool_init + 48)) != (
            vif_state, vif_state, vif_pool):
        raise ValueError('Wi-Fi capture: native pool initializer has a different owner')
    config = adrp_target(pool_init, image.word(pool_init)) + (image.word(pool_init + 4) >> 10 & 4095) * 16
    pool_count, pool_capacity = struct.unpack('<2Q', image.read(config, 16))

    return {
        'mbuf_capture': bridge,
        'typed_capture': typed_capture,
        'producer_calls': [pc + 72 for pc in producers],
        'peer_capture_slot': peer_slot,
        'peer_capture': peer_capture,
        'metadata_bytes': metadata_bytes,
        'vif_state': vif_state,
        'vif_pool': vif_pool,
        'pool_init': pool_init,
        'pool_factory': target(pool_init + 40),
        'pool_getter': pool_getter,
        'pool_acquire': acquire,
        'pool_recycle': recycle,
        'pool_state': pool_state,
        'pool_count': pool_count,
        'pool_capacity': pool_capacity,
        'pool_bytes': classes['IO80211BufferPool']['instance_size'],
        'buffer_bytes': classes['IO80211Buffer']['instance_size'],
        'buffer_state': buffer_state,
        'buffer_owner': owner,
        'buffer_length': length,
        'buffer_view_capacity': field(validation + 24),
        'buffer_slab_capacity': slab_capacity,
        'buffer_write': copy,
        'buffer_set_length': set_length,
        'source_bindings': {'_n51_wifi_native_vif_capture13': bridge},
    }
