"""Common iOS 13 display-pipe IRQ helpers used by the source H4 handler.

The H4 event order remains source-owned. These helpers implement framework
policy and request bookkeeping, not the H7 interrupt or register sequence.
"""
from __future__ import annotations

import struct
from pathlib import Path

from project.analysis.native_abi import canonical_call_args, ProviderImage, adrp_target, branch_target
from project.analysis.pmgr_abi import resolve
from project.analysis.legacy_interrupt_abi import legacy_interrupt_contract


def interrupt_support_contract(image: ProviderImage, classes: dict, restore: dict,symbols: dict,swap_completion: dict) -> dict:
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        return legacy_interrupt_contract(image,classes,restore,symbols,swap_completion)
    regions, _ = image.regions('com.apple.driver.AppleH7ADBE0')
    iomfb_regions, _ = image.regions('com.apple.iokit.IOMobileGraphicsFamily')

    def locate(label: str, words: list[int | None],ranges=None) -> tuple[int, tuple[int, ...]]:
        # Locate the concrete instruction prefix, then check the required
        # body span rather than selecting a nearby unnamed function.
        prefix_words=[]
        for word in words[:6]:
            if word is None:break
            prefix_words.append(word)
        prefix = struct.pack('<'+'I'*len(prefix_words), *prefix_words)
        matches = []
        for start, size in regions if ranges is None else ranges:
            data = canonical_call_args(image.read(start, size))
            offset = data.find(prefix)
            while offset >= 0:
                if offset % 4 == 0 and offset + len(words) * 4 <= size:
                    actual = struct.unpack('<' + 'I' * len(words),
                                           data[offset:offset + len(words) * 4])
                    if all(expected is None or expected == value
                           for expected, value in zip(words, actual)):
                        matches.append((start + offset, actual))
                offset = data.find(prefix, offset + 4)
        if len(matches) != 1:
            raise ValueError(f'display ABI: common IRQ {label} absent or ambiguous')
        return matches[0]

    schedule, s = locate('vblank scheduling predicate', [
        0xa9be4ff4, 0xa9017bfd, 0x910043fd, 0xb94c2008, 0x35000208, 0xaa0003f3,
        0xf945a408, 0xb50001a8, 0xf9456e68, 0xb5000168, 0xb94e2268, 0x35000128,
        0xf9400268, 0xf9454108, 0xaa1303e0, 0xd63f0100, 0x37000080, 0xaa1303e0,
        0x9400000b, 0x360000a0, 0x52800000, 0xa9417bfd, 0xa8c24ff4, 0xd65f03c0,
        0x52823608, 0x38686a68, 0x7100011f, 0x1a9f17e0, 0x17fffff9])
    cache, c = locate('memory cache update', [
        0xa9be4ff4, 0xa9017bfd, 0x910043fd, 0xaa0003f3, 0xf9400008, 0xf944d108,
        0xd63f0100, 0x34000100, 0x3976e268, 0x340000e8, 0xaa1303e0, 0x52800001,
        None, 0xaa0003e8, 0x14000002, 0x52800008, 0x39784269, 0x7100013f,
        0x1a9f07e0, 0x370000a8, 0x34000089, 0x3976ea68, 0x7100011f, 0x1a9f07e0,
        0x39783e68, 0x6b00011f, 0x54000260, 0x39383e60, None, 0xaa0003e2,
        0xf9400268, 0xf9406508, None, None, 0xaa1303e0, 0xd63f0100,
        0xf9400268, 0xf9447508, 0xaa1303e0, 0xd63f0100, 0x370000a0, 0xf9456e68,
        0xb5000068, 0xf9456a68, 0xb4000088, 0xa9417bfd, 0xa8c24ff4, 0xd65f03c0,
        0xf9400268, 0xf944a103, 0xaa1303e0, 0x52800021, 0xd2800002, 0xa9417bfd,
        0xa8c24ff4, 0xd61f0060])
    recover, _ = locate('missed packet recovery', [
        0xa9be4ff4, 0xa9017bfd, 0x910043fd, 0xaa0003f3, 0xf9400008, 0xf944d908,
        0xd63f0100, 0xf9456a68, 0xb4000248, 0xb94c0e69, 0x34000209, 0x52800049,
        0xb9028509, 0xb9018d1f, 0xf9400268, 0xf944dd08, 0xaa1303e0, 0x52800021,
        0xd63f0100, 0xf9400268, 0xf944d502, 0xaa1303e0, 0x52800021, 0xa9417bfd,
        0xa8c24ff4, 0xd61f0040, 0xa9417bfd, 0xa8c24ff4, 0xd65f03c0])
    idle, i = locate('idle timer update', [
        0xa9be4ff4, 0xa9017bfd, 0x910043fd, 0x52924008, 0x8b080013, 0xf9400260,
        0xb4000160, 0xf9400008, 0xf9409d08, 0xd63f0100, 0xf9400260, 0xf9400008,
        0xf9407902, 0x52800181, 0xa9417bfd, 0xa8c24ff4, 0xd61f0040,
        0xa9417bfd, 0xa8c24ff4, 0xd65f03c0])
    frame_start=classes['AppleDisplayPipe']['slots'][277]
    f=struct.unpack('<19I',image.read(frame_start,76))
    if (f[:8]!=(0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,0xaa0103f3,0xaa0003f4,0x52800015,0x12001ea1)
        or f[8:10] not in ((0xaa1303e2,0xaa1403e0),(0xaa1403e0,0xaa1303e2))
        or f[10:]!=(0x94000009,0x110006b5,0x12001ea8,0x7100151f,0x54ffff23,0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd65f03c0)):
        raise ValueError('display ABI: common frame-start idle accounting changed')
    update=branch_target(frame_start+40,f[10])
    u=struct.unpack('<31I',image.read(update,124))
    # The compiler saves self and the counter index in either x19/x20 order.
    if u[5:7]==(0xaa0103f4,0xaa0003f3):
        index,args=0x8b345268,(0xaa1403e1,0xaa1303e0)
    elif u[5:7]==(0xaa0103f3,0xaa0003f4):
        index,args=0x8b335288,(0xaa1403e0,0xaa1303e1)
    else:
        raise ValueError('display ABI: frame-start counter operands changed')
    if (u[9:13]!=(index,0xb90dc11f,0x1400000e,0x340001b5) or u[13:15]!=args or u[17:19]!=args
        or u[15]&0xfc000000!=0x94000000
        or u[19]&0xfc000000!=0x94000000
        or branch_target(update+76,u[19])!=branch_target(cache+48,c[12])
        or u[21:25]!=(index,0xb94dc109,0x11000529,0xb90dc109)
        or ((u[10]>>10)&4095)*4!=restore['idle_counter_field']):
        raise ValueError('display ABI: frame-start counters and idle policy disagree')
    account,a=locate('vblank accounting',[
        0xd10103ff,0xa90157f6,0xa9024ff4,0xa9037bfd,0x9100c3fd,0xaa0103f5,
        0xaa0003f3,0xb201f3e8,0xf90007e8,0xf9400008,0xf943c508,0xd63f0100,
        0xaa0003f4,0xa9492668,0x91000508,0xf9004a68,0xb9408a68,0x11000508,
        0xb9008a68,0xb4000089,0xd2800008,0xcb090289,0x14000009,0x2a1503e1,
        0xf9400268,0xf943cd08,0x910023e2,0xaa1303e0,0xd63f0100,0x52800028,
        0xf94007e9,0xa909a674,0xf9064a68,0xf9405e68,0xcb080288,0xa90b5268,
        0xa9437bfd,0xa9424ff4,0xa94157f6,0x910103ff,0xd65f03c0],iomfb_regions)
    completion,d=locate('vblank completion dispatch',[0xb94d9008,0x34000048,None,None],iomfb_regions)
    if any(d[index]&0xfc000000!=0x14000000 for index in (2,3)):
        raise ValueError('display ABI: vblank completion targets changed')
    delivery=branch_target(completion+12,d[3])
    q=struct.unpack('<34I',canonical_call_args(image.read(delivery,136)))
    if (q[:11]!=(0xd10183ff,0xa90357f6,0xa9044ff4,0xa9057bfd,0x910143fd,
                 0xaa0303f6,0xaa0203f5,0xaa0103f4,0xaa0003f3,0xb4000342,0xb40003f6)
        or q[11:21]!=(0x92407e88,0xd360fe89,0xa90027e8,0x92407ea8,0xd360fea9,
                      0xa90127e8,0x92407ec8,0xd360fec9,0xa90227e8,0xf945a673)
        or q[23:27]!=(0x910003e2,0x52800001,0x528000c3,0x52800024)
        or q[27]&0xfc000000!=0x94000000 or q[28:34]!=(0xf9400273,0xb5ffff33,
            0xa9457bfd,0xa9444ff4,0xa94357f6,0x910183ff)):
        raise ValueError('display ABI: vblank callback tuple or queue changed')
    trace,t=locate('frame timestamp trace',[
        0xd10083ff,0xa9017bfd,0x910043fd,0xd2800009,0x5280000a,0xf90007ff,
        0x52823508,0x8b080008,0xc8dffd08,0x9121000b,0x910023ec,
        0x7100055f,0x540000c8,0xf869696d,0xb400008d,0xb9400dad,0xb82a598d,
        0x1100054a,0x91002129,0xf100613f,0x54fffee1])
    swap_trace,st=locate('swap completion trace',[
        0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,0xf9456808,0xb4000448,
        None,None,0x394002a9,0x52800136,0x6a16013f,0x54000380,0xaa0003f3,
        0x52800994,0x72a63014,0xb9416501,0xf9409908,0xd360fd02,0x92407d03,
        0x52800980,0x72a63000,0xd2800004,0xd2800005,None,0x394002a8,
        0x6a16011f,0x540001a0,0xf9456a68,0xb9416501,0xf9409d08,0xd360fd02,
        0x92407d03,0x11033280,0xd2800004,0xd2800005,0xa9427bfd,0xa9414ff4,
        0xa8c357f6,None,0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd65f03c0])
    if (st[6]&0x9f00001f!=0x90000015 or st[7]&0xffc003ff!=0xf94002b5
        or st[23]&0xfc000000!=0x94000000 or st[38]&0xfc000000!=0x14000000
        or resolve(image,branch_target(swap_trace+92,st[23]))!=symbols['_kernel_debug']
        or resolve(image,branch_target(swap_trace+152,st[38]))!=symbols['_kernel_debug']):
        raise ValueError('display ABI: common swap trace endpoints changed')
    debug_cell=adrp_target(swap_trace+24,st[6])+((st[7]>>10)&4095)*8
    debug_flags=struct.unpack('<Q',image.read(debug_cell,8))[0]
    clock=classes['AppleDisplayPipe']['slots'][241]
    if resolve(image,clock)!=symbols['_mach_continuous_time']:
        raise ValueError('display ABI: framebuffer clock is not continuous time')
    main=classes['AppleDisplayPipe']['slots'][183]
    if (main!=classes['IOMobileFramebuffer']['slots'][183]
        or image.read(main,8)!=struct.pack('<2I',0x3971b800,0xd65f03c0)):
        raise ValueError('display ABI: main-display IRQ predicate changed')
    frame_info=classes['AppleDisplayPipe']['slots'][210]
    info=struct.unpack('<47I',canonical_call_args(image.read(frame_info,188)))
    if info[5:7]==(0xaa0103f4,0xaa0003f3):
        vtable,receiver,args=0xf9400268,0xaa1303e0,(0xaa1403e1,0xaa1303e0)
    elif info[5:7]==(0xaa0103f3,0xaa0003f4):
        vtable,receiver,args=0xf9400288,0xaa1403e0,(0xaa1403e0,0xaa1303e1)
    else:
        raise ValueError('display ABI: frame-info operands changed')
    if (frame_info!=classes['IOMobileFramebuffer']['slots'][210]
        or info[:5]!=(0xd10143ff,0xa90257f6,0xa9034ff4,0xa9047bfd,0x910103fd)
        or info[11:36]!=(0x2a0103e8,0xf90003e8,0x2a0203e8,0x2a0303e9,0xa900a7e8,
            0xf9459c15,0xb40001d5,vtable,0xf940f508,receiver,0xd2800001,
            0xd63f0100,0x910062a0,0x910003e2,0x52800001,0x52800063,0x52800024,
            info[28],0xf94002b5,0xb5fffe95,vtable,0xf9449d08,*args,0xd63f0100)
        or info[28]&0xfc000000!=0x94000000
        or resolve(image,branch_target(frame_info+112,info[28]))
            !=resolve(image,branch_target(delivery+108,q[27]))):
        raise ValueError('display ABI: frame-info tuple or native async delivery changed')
    # These are adapter names for the two controller virtuals in the original
    # IRQ call chain. Their default parent bodies do not implement a controller.
    power=classes['AppleDisplayPipe']['slots'][252]
    pipe_event=classes['AppleDisplayPipe']['slots'][339]
    if (image.read(power,8)!=struct.pack('<2I',0x52800000,0xd65f03c0)
        or image.word(pipe_event)!=0xd65f03c0):
        raise ValueError('display ABI: default controller IRQ hooks changed')
    # Successful completion publishes the request's frame identifier. H4
    # samples that live identifier at the end of its IRQ for the next CRC.
    completed=[];body=int(swap_completion['body'],16)
    for offset in range(0,2048-16,4):
        w=struct.unpack('<4I',image.read(body+offset,16))
        if (w[0]&0xffc003ff==0xb9400008 and ((w[0]>>10)&4095)*4==380
            and w[1]&0xff00001f==0x35000008 and w[2]&0xffc003ff==0xb9400008
            and ((w[2]>>10)&4095)*4==swap_completion['request_frame_field']
            and w[3]&0xffc003ff==0xb9000268):
            completed.append(((w[3]>>10)&4095)*4)
    if len(completed)!=1 or not classes['IOService']['instance_size']<=completed[0]<classes['IOMobileFramebuffer']['instance_size']:
        raise ValueError('display ABI: completed frame sequence absent or ambiguous')
    if (c[12] & 0xfc000000 != 0x94000000 or c[28] & 0xfc000000 != 0x94000000
        or c[32] & 0x9f00001f != 0x90000001 or c[33] & 0xffc003ff != 0x91000021
        or resolve(image, branch_target(cache + 112, c[28]))
            != resolve(image, int(restore['boolean_factory_entry'], 16))):
        raise ValueError('display ABI: common IRQ cache callees changed')
    key = adrp_target(cache + 128, c[32]) + ((c[33] >> 10) & 4095)
    if image.read(key, 14) != b'MemCacheState\0':
        raise ValueError('display ABI: common IRQ memory cache property changed')
    # Recover the common-parent state touched by the two update routines.
    common = classes['AppleDisplayPipe']['instance_size']
    base = classes['IOMobileFramebuffer']['instance_size']
    cache_fields = [(c[index] >> 10) & 4095 for index in (8, 16, 21, 24, 27)]
    timer = (i[3] >> 5) & 65535
    if any(field < base or field >= common for field in cache_fields) or not (base <= timer <= common - 8):
        raise ValueError('display ABI: common IRQ fields escape parent')
    return {
        'schedule_entry': hex(schedule),
        'recover_entry': hex(recover),
        'cache_entry': hex(cache), 'idle_entry': hex(idle),
        'schedule_auxiliary_entry': hex(branch_target(schedule + 72, s[18])),
        'cache_policy_entry': hex(branch_target(cache + 48, c[12])),
        'cache_fields': cache_fields, 'idle_timer_field': timer,
        'frame_start_slot':277,'frame_start_entry':hex(frame_start),'frame_update_entry':hex(update),
        'vblank_account_entry':hex(account),'vblank_completion_entry':hex(completion),
        'vblank_delivery_entry':hex(delivery),'vblank_async_entry':hex(resolve(image,branch_target(delivery+108,q[27]))),
        'vblank_sequence_field':((a[13]>>15)&127)*8,
        'vblank_arguments_field':((a[15]>>10)&4095)*8,
        'vblank_callbacks_field':((q[20]>>10)&4095)*8,
        'vblank_timestamp_field':(t[6]>>5)&65535,'frame_trace_entry':hex(trace),
        'swap_trace_entry':hex(swap_trace),'trace_debug_flags':hex(debug_flags),
        'vblank_clock_entry':hex(clock),'clock_domain':'mach_continuous_time',
        'main_display_slot':183,'main_display_field':3182,
        'frame_info_slot':210,'frame_info_entry':hex(frame_info),
        'frame_info_callbacks_field':((info[16]>>10)&4095)*8,
        'frame_info_crc_ready_slot':((info[32]>>10)&4095),
        'frame_info_async_entry':hex(resolve(image,branch_target(frame_info+112,info[28]))),
        'controller_power_update_slot':252,'frame_program_slot':248,'pipe_frame_event_slot':339,
        'completed_frame_field':completed[0],
        'h7_hardware_imported': False,
    }


def emit_interrupt_header(contract: dict,directory: Path) -> None:
    trace_adapter='#define N51_DISPLAY_NATIVE_TRACE_PRESERVE_X24 1\n' if contract.get('frame_trace_preserve_x24') else ''
    directory.joinpath('NativeInterruptABI.h').write_text('''/* Selected iOS 13 common IRQ state. */
#pragma once
#include <stdint.h>
'''+trace_adapter+'''namespace N51DisplayABI {
constexpr unsigned Interrupt_callbacks_field='''+str(contract['vblank_callbacks_field'])+''';
constexpr unsigned Interrupt_completed_frame_field='''+str(contract['completed_frame_field'])+''';
struct VblankArguments { uint64_t sequence,timestamp,interval; };
inline VblankArguments vblankArguments(const void *owner) {
    VblankArguments value;
    __builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+'''
        +str(contract['vblank_arguments_field'])+''',sizeof(value));return value;
}
inline bool vblankCompletionArmed(const void *owner) {
    uintptr_t queue;
    __builtin_memcpy(&queue,static_cast<const uint8_t *>(owner)+'''
        +str(contract['vblank_callbacks_field'])+''',sizeof(queue));return queue!=0;
}
inline void setVblankTimestamp(void *owner,uint64_t value) {
    __builtin_memcpy(static_cast<uint8_t *>(owner)+'''
        +str(contract['vblank_timestamp_field'])+''',&value,sizeof(value));
}
inline uint32_t completedFrameSequence(const void *owner) {
    uint32_t value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+'''
        +str(contract['completed_frame_field'])+''',sizeof(value));return value;
}
}
''')
