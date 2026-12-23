"""Recover swap completion and queue removal in the Legacy framebuffer."""
from project.analysis.native_abi import branch_target, match_instructions
from project.analysis.pmgr_abi import resolve


def one(regions, pattern, name):
    hits = match_instructions(regions, pattern)
    if len(hits) != 1:
        raise ValueError(f'display ABI: Legacy framebuffer {name} absent or ambiguous')
    return hits[0]


def legacy_completion(image, classes):
    pipe = classes['AppleDisplayPipe']
    slots = classes[pipe['super']]['slots']
    # The success entry forwards a constant true. Cancellation calls the same
    # body with false after unlinking the pending request from the wait queue.
    wrapper = ('d10083ff a9017bfd 910043fd f90007e0 f94007e0 52800028 12000101 '
               '94000000/fc000000 a9417bfd 910083ff d65f03c0')
    entry = one([(pc,image.read(pc,44)) for pc in slots],wrapper,'success wrapper')
    def callee(pc):
        return resolve(image,branch_target(pc,image.word(pc)))
    def field(pc, scale):
        return (image.word(pc)>>10 & 4095)*scale
    body = callee(entry+28)
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
        return legacy_completion_21(image, classes, pipe, slots, entry, body, callee, field)
    regions = [(body,image.read(body,2048))]
    notify = one(regions,'f9400109/ffc003ff b9400121/ffc003ff f9400109 f9400129/ffc003ff '
                 'aa0803e0 d280000a aa0a03e2 aa0a03e3 5280000b aa0b03e4 d63f0120','frame notification')
    copy = one(regions,'385df3a8 37000008/fff8001f 14000000/fc000000 f9400fe0 94000000/fc000000 '
               'f9400fe8 f9400109/ffc003ff b940012a/ffc003ff aa0a03e0 36f80000/fff8001f f9400fe8 '
               'f9400109/ffc003ff b940012a/ffc003ff b900010a/ffc003ff','surface transfer')
    release = one(regions,'f9400109/ffc003ff f940012a f940014a/ffc003ff aa0903e0 d63f0140 f9400fe8 '
                  'f900011f/ffc003ff f9400109/ffc003ff 91000101/ffc003ff f940012a f940014a/ffc003ff '
                  'aa0903e0 5280000b 12000162 d63f0140','request release and gate wake')
    pending = field(notify,8)
    if any(field(pc,8)!=pending for pc in (copy+24,copy+44,release,release+24)):
        raise ValueError('display ABI: Legacy framebuffer pending fields disagree')
    slot = slots.index(entry)
    if pipe['slots'][slot]!=entry:
        raise ValueError('display ABI: Legacy framebuffer completion owner changed')
    result = {'entry_slot':slot,'entry':hex(entry),'body':hex(body),'surface_transfer':hex(callee(copy+16)),
              'pending_field':pending,'request_frame_field':field(notify+4,4),
              'request_changed_field':field(copy+28,4),'request_background_field':field(copy+48,4),
              'background_field':field(copy+52,4),'frame_info_slot':field(notify+12,1),
              'request_release_slot':field(release+8,1),'command_gate_field':field(release+28,8),
              'waiting_queue_field':field(release+32,1),'gate_wakeup_slot':field(release+40,1),
              'evidence':{'notification':hex(notify),'surface_transfer':hex(copy),'request_release':hex(release)}}

    # Match only within the inherited cancellation method. The diagnostic
    # queue and wait queue use separate heads but the same request links.
    start = ('d10183ff a9057bfd 910143fd f81f83a0 f85f83a8 f9400109/ffc003ff '
             'f81e03a8 b5000009/ff00001f f85e03a8 f9400109/ffc003ff b4000009/ff00001f')
    cancel = one([(pc,image.read(pc,44)) for pc in slots],start,'cancel wrapper')
    regions = [(cancel,image.read(cancel,1080))]
    drain = one(regions,'f85e03a8 f9400109/ffc003ff b5000009/ff00001f f85e03a8 f9400109/ffc003ff '
                'b4000009/ff00001f f85e03a8 f9400109/ffc003ff f9000109/ffc003ff f85e03a8 '
                'f9400109/ffc003ff f9400129/ffc003ff 5280000a','wait queue head')
    links = one(regions,'f85e03a8 f9400109/ffc003ff f9400129/ffc003ff f940010a/ffc003ff '
                'f940014a/ffc003ff f9000149/ffc003ff 14000000/fc000000 f85e03a8 f9400109/ffc003ff '
                'f9400129/ffc003ff f9000109/ffc003ff','wait queue links')
    diagnostic = one(regions,'f85e03a8 f9400109/ffc003ff f81e83a9 f85e83a8 b4000008/ff00001f',
                     'diagnostic queue')
    end = one(regions,'f85e03a8 f9400101/ffc003ff aa0803e0 52800062 94000000/fc000000 f85e03a0 '
              '52800008 12000101 94000000/fc000000','unsuccessful completion')
    head, tail = field(drain+16,8), field(links+40,8)
    next_field, previous = field(links+16,8), field(links+8,8)
    slot = slots.index(cancel)
    if (pipe['slots'][slot]!=cancel or callee(end+32)!=body or head!=result['waiting_queue_field']
        or field(drain+28,8)!=head or tail!=head+8 or field(diagnostic+4,8)!=tail+8
        or any(field(pc,8)!=pending for pc in (drain+4,drain+32,drain+40,links+4,links+12,links+32,end+4))
        or field(drain+44,8)!=next_field or field(links+20,8)!=previous or field(links+36,8)!=previous
        or previous!=next_field+8 or previous+8!=classes['IOMFBSwapIORequest']['instance_size']):
        raise ValueError('display ABI: Legacy framebuffer cancellation queue disagrees with its consumer')
    result['cancellation'] = {'entry_slot':slot,'entry':hex(cancel),'drain':hex(drain),
        'waiting_head_field':head,'waiting_tail_field':tail,'request_next_field':next_field,
        'request_previous_field':previous,'diagnostic_queue_field':field(diagnostic+4,8),
        'completion_call':hex(end+32),'completion_success_argument':False,
        'scope':'Selected common framebuffer queue cancellation; no controller hardware tail'}
    return result


def legacy_completion_21(image, classes, pipe, slots, entry, body, callee, field):
    regions = [(body, image.read(body, 2048))]
    notify = one(regions, 'f94013e0 f9400008/ffc003ff b9400101/ffc003ff f9400008 f9400108/ffc003ff '
                 'd2800003 aa0303e2 52800004 d63f0100', 'frame notification')
    copy = one(regions, '385cf3a8 36000008/fff8001f 14000000/fc000000 f94013e0 94000000/fc000000 '
               'f94013e8 f9400108/ffc003ff b9400108/ffc003ff aa0803e0 aa0003e8 36f80008/fff8001f '
               '14000000/fc000000 f94013e9 f9400128/ffc003ff b9400108/ffc003ff b9000128/ffc003ff',
               'surface transfer')
    release = one(regions, 'f94013e8 f9400100/ffc003ff f9400008 f9400108/ffc003ff d63f0100 f94013e8 '
                  'f900011f/ffc003ff f9400100/ffc003ff 91000101/ffc003ff f9400008 f9400108/ffc003ff '
                  '52800009 12000122 d63f0100', 'request release and gate wake')
    pending = field(notify + 4, 8)
    if any(field(pc, 8) != pending for pc in (copy + 24, copy + 52, release + 4, release + 24)):
        raise ValueError('display ABI: Legacy framebuffer pending fields disagree')
    slot = slots.index(entry)
    if pipe['slots'][slot] != entry:
        raise ValueError('display ABI: Legacy framebuffer completion owner changed')
    head = field(release + 32, 1)

    start = ('d10183ff a9057bfd 910143fd f81f83a0 f85f83a8 f81e03a8 f9400108/ffc003ff '
             'b50000c8 14000001 f85e03a8 f9400108/ffc003ff b4000008/ff00001f')
    cancel = one([(pc, image.read(pc, 48)) for pc in slots], start, 'cancel wrapper')
    regions = [(cancel, image.read(cancel, 1080))]
    diagnostic = one(regions, 'b201f3e9 f81e83a9 f81e83bf f9400108/ffc003ff f81e83a8', 'diagnostic queue')
    links = one(regions, 'f85e03a9 f9400128/ffc003ff f9400108/ffc003ff f9400129/ffc003ff '
                'f9400129/ffc003ff f9000128/ffc003ff 14000000/fc000000 f85e03a9 f9400128/ffc003ff '
                'f9400108/ffc003ff f9000128/ffc003ff', 'wait queue links')
    end = one(regions, 'f85e03a0 f9400001/ffc003ff 52800062 94000000/fc000000 14000001 14000001 '
              'f85e03a0 52800008 12000101 94000000/fc000000', 'unsuccessful completion')
    drain = one(regions, 'f85e03a9 f9400128/ffc003ff f9000128/ffc003ff 14000001 14000001 f85e03a8 '
                'f9400108/ffc003ff f9400108/ffc003ff 52800009', 'wait queue head')
    tail = field(links + 40, 8)
    next_field, previous = field(links + 16, 8), field(links + 8, 8)
    cancel_slot = slots.index(cancel)
    if (pipe['slots'][cancel_slot] != cancel or callee(end + 36) != body
        or field(cancel + 24, 8) != pending or field(cancel + 40, 8) != head
        or field(drain + 4, 8) != head or tail != head + 8 or field(diagnostic + 12, 8) != tail + 8
        or any(field(pc, 8) != pending for pc in (drain + 8, drain + 24, links + 4,
                                                 links + 12, links + 32, end + 4))
        or field(drain + 28, 8) != next_field or field(links + 20, 8) != previous
        or field(links + 36, 8) != previous or previous != next_field + 8
        or previous + 8 != classes['IOMFBSwapIORequest']['instance_size']):
        raise ValueError('display ABI: Legacy framebuffer cancellation queue disagrees with its consumer')
    return {'entry_slot': slot, 'entry': hex(entry), 'body': hex(body), 'surface_transfer': hex(callee(copy + 16)),
            'pending_field': pending, 'request_frame_field': field(notify + 8, 4),
            'request_changed_field': field(copy + 28, 4), 'request_background_field': field(copy + 56, 4),
            'background_field': field(copy + 60, 4), 'frame_info_slot': field(notify + 16, 1),
            'request_release_slot': field(release + 12, 1), 'command_gate_field': field(release + 28, 8),
            'waiting_queue_field': head, 'gate_wakeup_slot': field(release + 40, 1),
            'evidence': {'notification': hex(notify), 'surface_transfer': hex(copy), 'request_release': hex(release)},
            'cancellation': {'entry_slot': cancel_slot, 'entry': hex(cancel), 'drain': hex(drain),
                             'waiting_head_field': head, 'waiting_tail_field': tail, 'request_next_field': next_field,
                             'request_previous_field': previous, 'diagnostic_queue_field': field(diagnostic + 12, 8),
                             'completion_call': hex(end + 36), 'completion_success_argument': False,
                             'scope': 'Selected common framebuffer queue cancellation; no controller hardware tail'}}
