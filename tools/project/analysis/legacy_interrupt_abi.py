"""Interrupt bookkeeping shared by the 18H17 Legacy framebuffer and H4."""
import struct

from project.analysis.native_abi import adrp_target, branch_target, match_instructions
from project.analysis.pmgr_abi import resolve


def legacy_interrupt_contract(image,classes,restore,symbols,swap):
    pipe=classes['AppleDisplayPipe']['slots']
    framebuffer=classes['IOMobileFramebufferLegacy']
    parent=framebuffer['slots']
    indirect_bytes=framebuffer['instance_size']>4095
    h7=[(pc,image.read(pc,size)) for pc,size in image.regions('com.apple.driver.AppleH7ADBE0')[0]]
    family=image.regions('com.apple.iokit.IOMobileGraphicsFamily')[0]
    def one(regions,pattern,label):
        hits=match_instructions(regions,pattern)
        if len(hits)!=1:
            raise ValueError(f'display ABI: Legacy IRQ {label} absent or ambiguous')
        return hits[0]
    def expect(pc,pattern):
        one([(pc,image.read(pc,4*len(pattern.split())))],pattern,'instruction sequence')
    def callee(pc):
        return resolve(image,branch_target(pc,image.word(pc)))
    def field(pc,scale=1):
        return (image.word(pc)>>10 & 4095)*scale
    def shared_calls(offset,*patterns):
        hits=[pc for pattern in patterns for pc in match_instructions(h7,pattern)
              if any(base<=callee(pc+offset)<base+n for base,n in family)]
        refs={callee(pc+offset) for pc in hits}
        if len(hits)<2 or len(refs)!=1:
            raise ValueError('display ABI: Legacy vblank hardware callers disagree')
        return hits,refs.pop()
    schedule=one(h7,'a9be4ff4 a9017bfd 910043fd b9400008/ffc003ff 35000208 aa0003f3 '
        'f9400008/ffc003ff b50001a8 f9400268/ffc003ff b5000168 b9400268/ffc003ff 35000128 '
        'f9400268 f9400108/ffc003ff aa1303e0 d63f0100 37000080 aa1303e0 94000000/fc000000 '
        '360000a0 52800000 a9417bfd a8c24ff4 d65f03c0 52800008/ffe0001f 38686a68 7100011f '
        '1a9f17e0 17fffff9','scheduling predicate')
    recover=one(h7,'a9be4ff4 a9017bfd 910043fd aa0003f3 f9400008 f9400108/ffc003ff d63f0100 '
        'f9400268/ffc003ff b4000248 b9400269/ffc003ff 34000209 52800049 b9000109/ffc003ff '
        'b900011f/ffc003ff f9400268 f9400108/ffc003ff aa1303e0 52800021 d63f0100 f9400268 '
        'f9400102/ffc003ff aa1303e0 52800021 a9417bfd a8c24ff4 d61f0040','missed packet recovery')
    cache_publish=('94000000/fc000000 aa0003e2 f9400268 f9406508 90000001/9f00001f '
        '91000021/ffc003ff aa1303e0 d63f0100')
    if indirect_bytes:
        cache=one(h7,'a9be4ff4 a9017bfd 910043fd aa0003f3 52800008/ffe0001f 8b080014 '
            'f9400008 f9400108/ffc003ff d63f0100 34000100 39400288 340000e8 aa1303e0 52800001 '
            '94000000/fc000000 aa0003e8 14000002 52800008 39400289/ffc003ff 7100013f 1a9f07e0 '
            '340000a9 37000088 39400288/ffc003ff 7100011f 1a9f07e0 39400288/ffc003ff 6b00011f '
            '54000260 39000280/ffc003ff '+cache_publish,'memory cache publication')
        cache_base=image.word(cache+16)>>5 & 65535
        cache_policy=callee(cache+56)
        active,store,publish=26,29,30
        cache_fields=[cache_base+field(cache+4*i) for i in (10,18,23,26,29)]
    else:
        cache=one(h7,'a9be4ff4 a9017bfd 910043fd aa0003f3 f9400008 f9400108/ffc003ff d63f0100 '
            '34000100 39400268/ffc003ff 340000e8 aa1303e0 52800001 94000000/fc000000 aa0003e8 '
            '14000002 52800008 39400269/ffc003ff 7100013f 1a9f07e0 370000a8 34000089 '
            '39400268/ffc003ff 7100011f 1a9f07e0 39400268/ffc003ff 6b00011f 54000260 '
            '39000260/ffc003ff '+cache_publish,'memory cache publication')
        cache_policy=callee(cache+48)
        active,store,publish=24,27,28
        cache_fields=[field(cache+4*i) for i in (8,16,21,24,27)]
    idle=one(h7,'a9be4ff4 a9017bfd 910043fd 52800008/ffe0001f 8b080013 f9400260 b4000160 '
        'f9400008 f9409d08 d63f0100 f9400260 f9400008 f9407902 52800181 a9417bfd a8c24ff4 '
        'd61f0040 a9417bfd a8c24ff4 d65f03c0','idle timer')
    key_page=cache+4*(publish+4)
    key=adrp_target(key_page,image.word(key_page))+field(key_page+4)
    if (image.read(key,14)!=b'MemCacheState\0' or field(cache+4*active)!=field(cache+4*store)
        or callee(cache+4*publish)!=resolve(image,int(restore['boolean_factory_entry'],16))
        or [cache_fields[i] for i in (3,0,2)]!=restore['memory_cache_fields']
        or field(recover+28,8)!=swap['pending_field'] or field(schedule+32,8)!=swap['waiting_queue_field']):
        raise ValueError('display ABI: Legacy IRQ parent state disagrees with its owner')
    frame_start=one([(pc,image.read(pc,76)) for pc in pipe],
        'a9bd57f6 a9014ff4 a9027bfd 910083fd aa0103f3 aa0003f4 52800016 12001ed5 aa1403e0 '
        'aa1503e1 aa1303e2 94000000/fc000000 110006d6 710012bf 54ffff23 a9427bfd a9414ff4 '
        'a8c357f6 d65f03c0','five idle counters')
    update=callee(frame_start+44)
    expect(update+36,'8b335288 b900011f/ffc003ff 1400000e 340001b5 aa1403e0 aa1303e1 '
        '94000000/fc000000 34000120 aa1403e0 aa1303e1 94000000/fc000000 370000a0 '
        '8b335288 b9400109/ffc003ff 11000529 b9000109/ffc003ff')
    if (any(field(update+off,4)!=restore['idle_counter_field'] for off in (40,88,96))
        or callee(update+76)!=cache_policy or callee(update+120)!=int(restore['idle_apply_entry'],16)):
        raise ValueError('display ABI: Legacy frame-start counters and cache policy disagree')
    if indirect_bytes:
        trace=one(h7,'d10143ff a9015ff8 a90257f6 a9034ff4 a9047bfd 910103fd d2800014 52800015 '
            'f90007ff 52800008/ffe0001f 8b080008 c8dffd13 91000016/ffc003ff 910023f7 f8746ac0 '
            'f100001f 7a421aa2 54000088 94000000/fc000000 b8355ae0 110006b5 91002294 f100829f '
            '54fffee1','frame timestamp')
        expect(trace+144,'a9447bfd a9434ff4 a94257f6 a9415ff8 910143ff 14000000/fc000000 '
            'a9447bfd a9434ff4 a94257f6 a9415ff8 910143ff d65f03c0')
        timestamp=trace+36
    else:
        trace=one(h7,'d10083ff a9017bfd 910043fd d2800009 5280000a f90007ff 52800008/ffe0001f '
            '8b080008 c8dffd08 9100000b/ffc003ff 910023ec 7100055f 540000c8 f869696d b400008d '
            'b9400dad b82a598d 1100054a 91002129 f100613f 54fffee1','frame timestamp')
        timestamp=trace+24
    swap_trace=one(h7,'a9bd57f6 a9014ff4 a9027bfd 910083fd f9400008/ffc003ff b4000448 '
        '90000015/9f00001f f94002b5/ffc003ff 394002a9 52800136 6a16013f 54000380 aa0003f3 '
        '52800994 72a63014 b9400101/ffc003ff f9400108/ffc003ff d360fd02 92407d03 52800980 '
        '72a63000 d2800004 d2800005 94000000/fc000000','swap trace')
    cell=adrp_target(swap_trace+24,image.word(swap_trace+24))+field(swap_trace+28,8)
    if (field(swap_trace+16,8)!=swap['pending_field'] or field(swap_trace+60,4)!=swap['request_frame_field']
        or callee(swap_trace+92)!=symbols['_kernel_debug'] or callee(swap_trace+152)!=symbols['_kernel_debug']):
        raise ValueError('display ABI: Legacy trace endpoints changed')

    # The hardware supplies an interval to the account method, and forwards
    # three adjacent 64-bit words to completion. Follow both native callers.
    refs,account=shared_calls(24,'f9400268 f9400108/ffc003ff aa1303e0 d63f0100 aa0003e1 '
                             'aa1303e0 94000000/fc000000')
    interval={field(pc+4) for pc in refs}
    delivery_refs,complete=shared_calls(12,
        'a9400a61/ffc07fff f9400263/ffc003ff aa1303e0 94000000/fc000000',
        'a9400a81/ffc07fff f9400283/ffc003ff aa1403e0 94000000/fc000000')
    if indirect_bytes:
        expect(account+44,'f9400008 f9400108/ffc003ff d63f0100 f94003e8 f9000fe0 f9400109/ffc003ff '
            '91000529 f9000109/ffc003ff b9400109/ffc003ff 11000529 b9000109/ffc003ff f9400108/ffc003ff')
        expect(account+136,'f94003e0 b85f43a8 aa0803e1 f9400008 f9400108/ffc003ff 910043e2 d63f0100')
        seq_load,seq_store,prev_load,clock_load=64,72,88,48
    else:
        expect(account+40,'f9400109 f9400129/ffc003ff aa0803e0 f90003e8 d63f0120 f9000fe0 f94003e8 '
            'f9400109/ffc003ff 91000529 f9000109/ffc003ff b940010a/ffc003ff 1100054a b900010a/ffc003ff f9400109/ffc003ff')
        expect(account+136,'b85f43a8 aa0803e1 f94003e9 f940012a f940014a/ffc003ff aa0903e0 910043e2 d63f0140')
        seq_load,seq_store,prev_load,clock_load=68,76,92,44
    sequence=field(account+seq_load,8)
    if (len(interval)!=1 or field(account+seq_store,8)!=sequence or field(account+prev_load,8)!=sequence+8
        or any(((image.word(pc)>>15 & 127)*8,field(pc+4,8))!=(sequence,sequence+16) for pc in delivery_refs)):
        raise ValueError('display ABI: Legacy vblank account and completion arguments disagree')
    clock_slot=field(account+clock_load)
    clock=pipe[clock_slot]
    if image.word(clock)>>26!=0b000101:
        raise ValueError('display ABI: Legacy framebuffer clock dispatch changed')
    target=callee(clock)
    for _ in range(2):
        expect(target,'a9bf7bfd 910003fd 94000000/fc000000 a8c17bfd d65f03c0')
        target=callee(target+8)
    ticks_slot=field(account+152)
    expect(pipe[ticks_slot],'aa0103e0 aa0203e1 14000000/fc000000')
    if target!=symbols['_mach_continuous_time'] or callee(pipe[ticks_slot]+8)!=symbols['_nanoseconds_to_absolutetime']:
        raise ValueError('display ABI: Legacy framebuffer time domain changed')
    words='f85f03a9 92407d29 f90007e9 f85f03a9 d360fd29 f9000be9 f85e83a9 '
    words+=('92407d29 f9000fe9 f85e83a9 d360fd29 f90013e9 f85e03a9 92407d29 f90017e9 '
        'f85e03a9 d360fd29 f9001be9 ')
    if indirect_bytes:
        expect(complete+28,'f85f83a0 f9400be1 f94007e2 f94003e3 94000000/fc000000 a9427bfd 9100c3ff d65f03c0')
        deliver=callee(complete+44)
        expect(deliver+196,words+'f9400108/ffc003ff f81d83a8 14000001 f85d83a8 b40002c8 14000001 '
            'f85d83a8 91006100 52800001 910023e2 528000c3 52800024 94000000/fc000000')
        callback_load,async_call=268,316
    else:
        expect(complete+84,'f85f03a1 f9400fe2 f9400be3 f94007e0 94000000/fc000000 a9437bfd 910103ff d65f03c0')
        deliver=callee(complete+100)
        expect(deliver+188,words+'f94003e9 f940012a/ffc003ff f81d83aa f85d83a8 b4000268 '
            'f85d83a8 91006100 52800009 aa0903e1 910023e2 528000c3 52800024 94000000/fc000000')
        callback_load,async_call=264,308
    callbacks=field(deliver+callback_load,8)
    async_entry=callee(deliver+async_call)
    if callbacks!=field(schedule+24,8):
        raise ValueError('display ABI: Legacy IRQ callback list disagrees with scheduling')
    common_methods=set(parent)&set(pipe)-{symbols['___cxa_pure_virtual']}
    if indirect_bytes:
        info_ranges=[(pc+92,image.read(pc+92,40)) for pc in common_methods]
        info_tuple=one(info_ranges,'b85d43a9 f81e03a9 b85d03a9 f81e83a9 b85cc3a9 f81f03a9 '
            'f9400108/ffc003ff f90023e8 14000001 f94023e8','frame info tuple')
        info=info_tuple-92
        expect(info+240,'f94023e8 91006100 52800001 d10083a2 52800063 52800024 94000000/fc000000')
        expect(info+320,'f9401be0 b85d43a1 f9400008 f9400108/ffc003ff d63f0100')
        info_callbacks,info_call,info_crc=116,264,332
    else:
        info_ranges=[(pc+88,image.read(pc+88,48)) for pc in common_methods]
        info_tuple=one(info_ranges,'b85d43aa aa0a03e9 f81e03a9 b85d03aa aa0a03e9 f81e83a9 '
            'b85cc3aa aa0a03e9 f81f03a9 f9400109/ffc003ff f81c03a9 f90023e8','frame info tuple')
        info=info_tuple-88
        expect(info+260,'f85c03a8 91006100 5280000b aa0b03e1 d10083a2 52800063 52800024 94000000/fc000000')
        expect(info+332,'b85d43a1 f94023e8 f9400109 f9400129/ffc003ff aa0803e0 d63f0120')
        info_callbacks,info_call,info_crc=124,288,344
    if info not in parent or callee(info+info_call)!=async_entry:
        raise ValueError('display ABI: Legacy frame information delivery disagrees with vblank')
    body=int(swap['body'],16)
    if indirect_bytes:
        main_store=one(h7,'4f000420 3d8002c0 390002df/ffc003ff b900027f/ffc003ff 390002d5/ffc003ff',
                       'initial main display flag')
        base=one([(main_store-132,image.read(main_store-132,76))],
            '91000276/ffc003ff 52800008/ffe0001f 8b080268 7900111f f900011f','main display base')
        main_field=field(base)+field(main_store+16)
        main=one([(pc,image.read(pc,88)) for pc in parent],
            'd10083ff f9000fe0 f9400fe8 f90007e8 '+f'{0xd2800009 | main_field<<5:08x} '
            '8b090108 39400108 52800009 b90017e9 36000128 14000001 f94007e8 d2800009/ffe0001f '
            '8b090108 39400108 52000108 b90017e8 14000001 b94017e8 12000100 910083ff d65f03c0',
            'main display getter')
        frame=one([(body,image.read(body,1536))],
            'f94013e8 f9400109/ffc003ff b9400129/ffc003ff b9000109/ffc003ff f9400108/ffc003ff '
            'b9400108/ffc003ff 71001108 540000c1','completed frame sequence')
        pending_load,request_frame,frame_store=4,8,12
    else:
        main_store=one(h7,'4f000420 3d8002c0 3900027f/ffc003ff b900027f/ffc003ff 39000275/ffc003ff',
                       'initial main display flag')
        main_field=field(main_store+16)
        main=one([(pc,image.read(pc,28)) for pc in parent],
            f'd10043ff f90007e0 f94007e8 {0x39400109 | main_field<<10:08x} 12000120 910043ff d65f03c0',
            'main display getter')
        frame=one([(body,image.read(body,1536))],'f9400109/ffc003ff b940012a/ffc003ff 528001eb 6b0a016a '
            '54000181 f9400fe8 f9400109/ffc003ff b940012a/ffc003ff b900010a/ffc003ff f9400109/ffc003ff '
            'b940012a/ffc003ff 7100115f','completed frame sequence')
        pending_load,request_frame,frame_store=24,28,32
    if field(frame+pending_load,8)!=swap['pending_field'] or field(frame+request_frame,4)!=swap['request_frame_field']:
        raise ValueError('display ABI: Legacy completed frame ownership changed')
    return {'schedule_entry':hex(schedule),'schedule_auxiliary_entry':hex(callee(schedule+72)),
        'recover_entry':hex(recover),'cache_entry':hex(cache),'cache_policy_entry':hex(cache_policy),
        'cache_fields':cache_fields,'idle_entry':hex(idle),
        'idle_timer_field':image.word(idle+12)>>5 & 65535,'frame_start_slot':pipe.index(frame_start),
        'frame_start_entry':hex(frame_start),'frame_update_entry':hex(update),
        'vblank_account_entry':hex(account),'vblank_completion_entry':hex(complete),
        'vblank_delivery_entry':hex(deliver),'vblank_async_entry':hex(async_entry),'vblank_sequence_field':sequence,
        'vblank_arguments_field':sequence,'vblank_callbacks_field':callbacks,'frame_trace_entry':hex(trace),
        'vblank_timestamp_field':image.word(timestamp)>>5 & 65535,'swap_trace_entry':hex(swap_trace),
        'trace_debug_flags':hex(struct.unpack('<Q',image.read(cell,8))[0]),'vblank_clock_entry':hex(clock),
        'clock_domain':'mach_continuous_time','clock_slot':clock_slot,'interval_slot':interval.pop(),
        'main_display_slot':parent.index(main),'main_display_field':main_field,'frame_info_slot':parent.index(info),
        'frame_info_entry':hex(info),'frame_info_callbacks_field':field(info+info_callbacks,8),
        'frame_info_crc_ready_slot':field(info+info_crc),'frame_info_async_entry':hex(async_entry),
        'completed_frame_field':field(frame+frame_store,4),'h7_hardware_imported':False,
        **({'frame_trace_preserve_x24':True} if indirect_bytes else {})}
