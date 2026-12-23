"""Recover the native Family ranging event intake and record extents."""
from project.analysis.native_abi import branch_target, match_instructions
from project.analysis.pmgr_abi import resolve


def ranging_result_contract(image, exports):
    darwin = int(image.darwin_version.split()[3].split('.')[0])

    def text(bundle):
        pc, size = image.section(bundle, b'__TEXT_EXEC', b'__text')
        return [(pc, image.read(pc, size))]

    def local(pc, size):
        return [(pc, image.read(pc, size))]

    def immediate(pc, shift):
        return (image.word(pc) >> shift) & 4095

    def call(pc):
        return resolve(image, branch_target(pc, image.word(pc)))

    core = text('com.apple.driver.AppleBCMWLANCore')
    if darwin == 19:
        producer, = [pc for args in ('aa1303e0 52800aa1', '52800aa1 aa0503e0')
                     for pc in match_instructions(core, f'910003e2/ffc003ff {args} 52802403 d2800005 d63f0100')]
        return {'record_bytes': 288, 'producer': producer}

    # The primary and virtual post paths must pass the same complete record
    # to the same ranging manager.
    family = text('com.apple.iokit.IO80211Family')
    primary, = match_instructions(family, (
        'd10243ff a9055ff8 a90657f6 a9074ff4 a9087bfd 910203fd ' if darwin == 20 else
        'd10203ff a90557f6 a9064ff4 a9077bfd 9101c3fd ') +
        '90000008/9f00001f f9400108/ffc003ff f9400108 f80003a8/ffe00fff '
        'a9020be3 f100007f 1a9f07e8 f100005f 1a9f17e9')
    primary_case, = match_instructions(local(primary, 0xa00),
        'f94017e1 b4000081 f94013e8 f100011f/ffc003ff 54000001/ff00001f '
        'f9400008/ffc0001f f9400100/ffc003ff 94000000/fc000000')
    manager = immediate(primary_case + 24, 10)
    consumer = call(primary_case + 28)
    size = immediate(primary_case + 12, 10)

    virtual = 'd10143ff a90257f6 a9034ff4 a9047bfd 910103fd aa0303f3 aa0203f4 aa0103f5 aa0003f6'
    virtual_case = ('b4000014/ff00001f f100027f/ffc003ff 54000001/ff00001f '
                    'f94002c8/ffc003ff ')
    if darwin == 21:
        virtual_case += 'f9400108/ffc003ff '
    virtual_case += 'f9400100/ffc003ff aa1403e1 94000000/fc000000'
    matches = [(entry, pc) for entry in match_instructions(family, virtual)
               for pc in match_instructions(local(entry, 0x100), virtual_case)
               if call(pc + (28 if darwin == 21 else 24)) == consumer]
    (virtual, virtual_case), = matches
    if immediate(virtual_case + 4, 10) != size or immediate(virtual_case + (20 if darwin == 21 else 16), 10) != manager:
        raise ValueError('Wi-Fi ranging ABI: native Family report paths disagree')

    # The adjacent message-84 branches consume the original non-null pointer
    # only when the caller supplies the reviewed 20-byte notification.
    notice_primary, = match_instructions(local(primary_case + 32, 0x40),
        'f94017e1 b4000001/ff00001f f94013e8 f100511f 54000001/ff00001f '
        'f9400008/ffc0001f f9400100/ffc003ff 94000000/fc000000')
    selector, = match_instructions(local(primary, 0xa00),
        ('7101527f' if darwin == 20 else '7101529f') + ' 54000000/ff00001f')
    displacement = (image.word(selector + 4) >> 5) & 0x7ffff
    if displacement & 0x40000:
        displacement -= 0x80000
    if selector + 4 + 4 * displacement != notice_primary:
        raise ValueError('Wi-Fi ranging ABI: primary notification dispatch differs')

    notice_layout = 'f94002c8/ffc003ff '
    if darwin == 21:
        notice_layout += 'f9400108/ffc003ff '
    notice_virtual, = match_instructions(local(virtual_case - 0x40, 0x40),
        '710152bf 54000001/ff00001f b4000014/ff00001f f100527f 54000001/ff00001f '
        + notice_layout + 'f9400100/ffc003ff aa1403e1 94000000/fc000000')
    notification_consumer = call(notice_primary + 28)
    notice_virtual_call = notice_virtual + (36 if darwin == 21 else 32)
    if (call(notice_virtual_call) != notification_consumer
            or immediate(notice_primary + 24, 10) != manager
            or immediate(notice_virtual_call - 8, 10) != manager):
        raise ValueError('Wi-Fi ranging ABI: native notification paths disagree')
    reads = ('3840cea8 394006a9 39400aaa 39400eab 394012ac 394016ad 297f3eae')
    alternate, = match_instructions(local(notification_consumer, 0x100),
        'aa1403e1 a9497bfd a9484ff4 a94757f6 a9465ff8 910283ff 14000000/fc000000')
    if not all(match_instructions(local(entry, 0xd0), reads)
               for entry in (notification_consumer, call(alternate + 24))):
        raise ValueError('Wi-Fi ranging ABI: native notification reads differ')

    producer, = [pc for pc in match_instructions(core,
        '910003e2/ffc003ff aa1403e0 52800aa1 52800003/ffe0001f d2800005 d63f0100')
        if image.word(pc + 12) >> 5 & 65535 == size]
    repack, = match_instructions(local(producer - 0xa0, 0xa0),
        '910003e8/ffc003ff 91000100/ffc003ff 794003e8/ffc003ff 32120108 '
        '790003e8/ffc003ff 390003e0/ffc003e0 390003e0/ffc003e0 '
        '910003e1/ffc003ff 52800002/ffe0001f 94000000/fc000000')
    record = immediate(producer, 10)
    samples = immediate(repack + 4, 10)
    flags = immediate(repack + 8, 10) * 2 - record
    stride = (image.word(repack + 32) >> 5 & 65535) // 8
    if (immediate(repack, 10) != record or flags != samples + 8 * stride
            or call(repack + 36) != exports['_memmove']):
        raise ValueError('Wi-Fi ranging ABI: native sample repack differs')

    copy, = [pc for pc in match_instructions(local(consumer, 0x450),
        'aa1503e1 52800002/ffe0001f 94000000/fc000000 f9400288/ffc003ff b9400509 11000529 b9000509')
        if call(pc + 8) == exports['_memmove'] and image.word(pc + 4) >> 5 & 65535 == size]
    peer, = match_instructions(local(consumer, 0x330),
        '394002a8/ffc003ff 394002aa/ffc003ff 394002ab/ffc003ff 394002ac/ffc003ff '
        '394002ad/ffc003ff 394002ae/ffc003ff 92401d29')
    mac = immediate(peer, 10)

    return {
        'record_bytes': size,
        'sample_offset': samples,
        'sample_stride': stride,
        'flags_offset': flags,
        'mac_offset': mac,
        'consumer': consumer,
        'result_copy': copy + 8,
        'producer': producer,
        'primary': primary,
        'virtual': virtual,
        'notification_bytes': immediate(notice_primary + 12, 10),
        'notification_consumer': notification_consumer,
    }


def ranging_result_definitions(contract):
    fields = ('record_bytes', 'sample_offset', 'sample_stride', 'flags_offset', 'mac_offset', 'notification_bytes')
    return ''.join(f'#define N51_WLAN_RANGING_{key.upper()} {contract[key]}\n'
                   for key in fields if key in contract)
