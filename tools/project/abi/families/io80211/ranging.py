"""Recover the native Family ranging event intake and record extents."""
from project.abi.core import branch_target, match_instructions, resolve


def ranging_result_contract(image, graph):
    darwin = int(image.darwin_version.split()[3].split('.')[0])

    def text(bundle):
        pc, size = image.section(bundle, b'__TEXT_EXEC', b'__text')
        return [(pc, image.read(pc, size))]

    def local(pc, size):
        return [(pc, image.read(pc, size))]

    def immediate(pc):
        return (image.word(pc) >> 10) & 4095

    def call(pc):
        return resolve(image, branch_target(pc, image.word(pc)))

    core = text('com.apple.driver.AppleBCMWLANCore')

    def producer_for(size):
        # postMessage(85, &record, sizeof(record), ..., nullptr)
        site, = [pc for pc in match_instructions(core, '52800aa1')
                 if any(image.word(p) == 0x52800003 | size << 5 for p in range(pc - 8, pc + 16, 4))
                 and any(image.word(p) & 0xfffffc1f == 0xd63f0000 for p in range(pc, pc + 24, 4))]
        return next(p for p in range(site - 12, site + 12, 4)
                    if image.word(p) & 0xffc003ff == 0x910003e2)

    if darwin == 19:
        return {'record_bytes': 288, 'producer': producer_for(288)}

    # The primary and virtual dispatchers share the two ranging consumers.
    # The Skywalk dispatcher is a separate IO80211InfraInterface override.
    results = graph.query(contains_strings=['Result does not match pending peer mac'])
    notices = graph.query(contains_strings=['null authentication event data'])
    (consumer, notification_consumer), = [
        (result, notice) for result in results for notice in notices
        if graph.functions[result].callers & graph.functions[notice].callers]
    callers = graph.functions[consumer].callers & graph.functions[notification_consumer].callers
    dispatchers = graph.query(candidates=callers, not_vtable=True)
    primary, = graph.query(candidates=dispatchers, contains_strings=['APPLE80211_M_BSSID_CHANGED'])
    virtual, = set(dispatchers) - {primary}

    def intake(entry, target):
        fn = graph.functions[entry]
        site, = [pc for pc in range(entry, fn.end, 4)
                 if image.word(pc) >> 26 == 37 and branch_target(pc, image.word(pc)) == target]
        # Walk back from the call to its manager load (x0) and length comparison.
        prior = range(site - 4, entry - 1, -4)
        manager = next(pc for pc in prior if image.word(pc) & 0xffc0001f == 0xf9400000)
        length = next(pc for pc in prior if image.word(pc) & 0xffc0001f == 0xf100001f)
        return immediate(length), immediate(manager)

    (size, manager), = {intake(entry, consumer) for entry in dispatchers}
    (notice_bytes, notice_manager), = {intake(entry, notification_consumer) for entry in dispatchers}
    if notice_manager != manager or notice_bytes != 20:
        raise ValueError('Wi-Fi ranging ABI: native notification paths disagree')

    producer = producer_for(size)
    # Early producers copy the complete record. The consumer always sets
    # flags |= 0x80 and widens the channel byte at sample+28 in an eight-sample array.
    fn = graph.functions[consumer]
    body = local(consumer, fn.size)
    copy, = [pc for pc in match_instructions(body, f'{0x52800002 | size << 5:08x} 94000000/fc000000')
             if call(pc + 4) == graph.exports['_memmove']]
    pcs = range(consumer, copy, 4)
    flag, = [p for p in pcs if image.word(p) & 0xffc00000 == 0x79400000
             and image.word(p + 4) & 0xfffffc00 == 0x32190000
             and image.word(p + 8) == image.word(p) ^ 0x400000]
    flags = immediate(flag) * 2
    record = image.word(flag) >> 5 & 31
    channel, = [pc for pc in pcs if image.word(pc) & 0xffc00000 == 0x91000000
                and image.word(pc) >> 5 & 31 == record
                and any(image.word(p) & 0xffffffe0 == 0x39400000 | (image.word(pc) & 31) << 5
                        for p in (pc + 4, pc + 8))]
    samples = immediate(channel) - 28
    stride = (flags - samples) // 8
    mac, = {immediate(pc) for pc in pcs
            if all(image.word(pc + j * 4) & 0xffffffe0 ==
                   0x39400000 | (immediate(pc) + j) << 10 | record << 5 for j in range(6))}

    return {
        'record_bytes': size,
        'sample_offset': samples,
        'sample_stride': stride,
        'flags_offset': flags,
        'mac_offset': mac,
        'consumer': consumer,
        'result_copy': copy + 4,
        'producer': producer,
        'primary': primary,
        'virtual': virtual,
        'notification_bytes': notice_bytes,
        'notification_consumer': notification_consumer,
    }


def ranging_result_definitions(contract):
    fields = ('record_bytes', 'sample_offset', 'sample_stride', 'flags_offset', 'mac_offset', 'notification_bytes')
    return ''.join(f'#define N51_WLAN_RANGING_{key.upper()} {contract[key]}\n'
                   for key in fields if key in contract)
