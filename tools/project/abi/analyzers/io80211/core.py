"""Resolve reviewed Legacy Core imports against the selected providers."""
from functools import cached_property
import json
import struct

from project import ROOT
from project.abi.rules import RuleSolver
from project.abi.core import (
    page_operand, adrp_target, branch_target, canonical_moves, match_instructions, resolve, words,
)
from .power import power_statistics_21
from .ranging import ranging_result_contract

FAMILY = 'com.apple.iokit.IO80211Family'
RULES = ROOT / 'abi/families/io80211.json'
MEMBER_FUNCTION = '__ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvE'


def member_function_symbol(exports):
    # arm64 passes the member-pointer representation in x1/x2. Both XNU
    # implementations test w2 bit 0 and return the direct or virtual address.
    return MEMBER_FUNCTION if MEMBER_FUNCTION in exports else MEMBER_FUNCTION + 'm'


def tx_code_regions(image):
    def section(bundle):
        pc,size = image.section(bundle,b'__TEXT_EXEC',b'__text')
        return [(pc,image.read(pc,size))]
    return section('com.apple.iokit.IO80211Family'), section('com.apple.driver.AppleBCMWLANCore')


def tx_status_layout_21(image, family, core):
    """Decode the indirect VIF and peer-manager calls from both status paths."""
    def find(regions, pattern):
        pc, = match_instructions(regions, pattern)
        return pc
    def field(pc,scale=8):
        return ((image.word(pc)>>10) & 4095)*scale
    def method_after(pc,pattern):
        return find([(pc,image.read(pc,352))],pattern)

    vif = find(family,'aa0303f6 aa0203f4 aa0103f3 aa0003f5 f9400008/ffc003ff '
               'f9400109/ffc003ff b4000009/ff00001f f9400117/ffc003ff')
    primary = find(family,'aa0303f6 aa0203f5 aa0103f4 aa0003f3 f9400008/ffc003ff '
                   'b4000008/ff00001f f9400277/ffc003ff')
    mode = 'f94002e8 f9400108/ffc003ff aa1703e0 d63f0100'
    vif_mode, primary_mode = [field(method_after(pc,mode)+4) for pc in (vif,primary)]
    vif_state,vif_manager = field(vif+16),field(vif+20)
    state_manager = f'{0xf94002a8 | vif_state//8<<10:08x} {0xf9400100 | vif_manager//8<<10:08x}'
    peer = method_after(vif,state_manager+' f9400008 f9400104/ffc003ff aa1303e1 aa1403e2 aa1603e3')
    # The primary caller can continue after dispatch on Darwin 21. The A7
    # source retains its original tail-call and ownership semantics.
    account = method_after(vif,state_manager+' b4000000/ff00001f f9400008 f9400108/ffc003ff aa1303e1 aa1403e2 d63f0100')
    ifnet = method_after(vif,f'{image.word(peer):08x} f9400100/ffc003ff aa1303e1 94000000/fc000000 aa1303e0')
    wake = method_after(primary,'39400109/ffc003ff 34000009/ff00001f 3900011f/ffc003ff 90000002/9f00001f '
                        '91000042/ffc003ff aa1303e0')
    vif_wake = match_instructions([(vif,image.read(vif,200))],'f94002a8 f9400108/ffc003ff aa1503e0 d63f0100')
    primary_ifnet = method_after(primary,'f9400268 f9400108/ffc003ff aa1303e0 d63f0100 aa1703e1 aa1603e2')
    if len(vif_wake)!=3 or vif_mode!=primary_mode or field(wake,1)!=field(wake+8,1):
        raise ValueError('Wi-Fi transmit status: native wake or controller paths disagree')
    # The caller initializes a packed record and unpacks the low 18 status bits
    # followed by the 2-bit rate. The unaligned vector store defines its end.
    info = find(core,'4f00e400 3c800160/ffe00fff ad010160 ad000160 1200450b b90003eb/ffc003ff 53165d0b')
    info_bytes = ((image.word(info+4)>>12)&511)+16
    if info_bytes!=73:
        raise ValueError(f'Wi-Fi transmit status: unreviewed {info_bytes}-byte peer info')
    layout = dict(VIF_STATE=vif_state,VIF_MANAGER=vif_manager,VIF_CONTROLLER=field(vif+28),
                VIF_IFNET=field(ifnet+4),WAKE_FIELD=field(wake,1),PEER_METHOD=field(peer+12),
                ACCOUNT_METHOD=field(account+16),MODE_METHOD=vif_mode,INFO_BYTES=info_bytes,
                PRIMARY_MANAGER=field(primary+16),PRIMARY_CONTROLLER=field(primary+24),
                PRIMARY_IFNET_METHOD=field(primary_ifnet+4),
                VIF_WAKE_TEST=field(vif_wake[0]+4),VIF_WAKE_CLEAR=field(vif_wake[1]+4),
                VIF_WAKE_SIGNAL=field(vif_wake[2]+4))
    def callee(pc): return resolve(image,branch_target(pc,image.word(pc)))
    complete = method_after(vif,state_manager+' b4000000/ff00001f aa1303e1 aa1403e2 94000000/fc000000 34000000/ff00001f')
    primary_complete = method_after(primary,'f9400260/ffc003ff b4000000/ff00001f aa1403e1 aa1503e2 94000000/fc000000 aa0003f6')
    if callee(complete+20) != callee(primary_complete+16):
        raise ValueError('Wi-Fi transmit status: primary and VIF packet completion disagree')
    signal = method_after(primary,'aa1303e0 d2c00081 94000000/fc000000 aa1303e0 52800001 94000000/fc000000')
    vif_log = method_after(vif,'aa1503e0 d2c00081 94000000/fc000000 f94002a8')
    helpers = {'_n51_wifi_native_tx_packet_completion13': callee(complete+20),
               '_n51_wifi_family_native_primary_feature_log': callee(signal+8),
               '_n51_wifi_native_signal_output13': callee(signal+20),
               '_n51_wifi_native_vif_tx_log13': callee(vif_log+8)}
    return layout, helpers


def primary_tx_status_20(native):
    """The primary completion signals the output thread after peer dispatch."""
    entry, = native.index(FAMILY).query(contains_strings=[
        'signalOutputThread from reportTransmitStatus', '/IO80211Interface.cpp'])
    return entry


def direct_tx_status_layout(image, family, core):
    setups = match_instructions(family, 'aa0303f6 aa0203f5 aa0103f3 aa0003f4 f9400008/ffc003ff '
                                        'b4000008/ff00001f f9400280/ffc003e0')
    dispatches = [pc for args in ('aa1303e1 aa1503e2', 'aa1503e2 aa1303e1')
                  for pc in match_instructions(family, 'f9400280/ffc003ff f9400008 f9400104/ffc003ff '
                                               + args + ' aa1603e3')]
    # Only the VIF path completes via its ifnet before peer dispatch.
    # The primary path can use the same argument registers.
    (setup, complete, dispatch), = [
        (start, pc, end) for end in dispatches
        for start in [max(pc for pc in setups if pc < end)]
        for pc in match_instructions([(start, image.read(start, end - start))],
                                     'f9400280/ffc003ff aa1303e1 94000000/fc000000 aa1303e0')]
    wake = [pc for owner in ('aa1303e0', 'aa1403e0') for pc in match_instructions(family,
            '39400109/ffc003ff 34000009/ff00001f 3900011f/ffc003ff '
            '90000002/9f00001f 91000042/ffc003ff ' + owner)]

    def displacement(pc, scale):
        return ((image.word(pc) >> 10) & 4095) * scale

    wake_field, = {displacement(pc, 1) for pc in wake}
    peer = displacement(dispatch, 8)
    assert displacement(setup + 16, 8) == peer
    assert all(displacement(pc + 8, 1) == wake_field for pc in wake)

    # The two paired stores clear the first 64 bytes. The final short or
    # unaligned vector store defines the end of the caller's stack record.
    stores, = match_instructions(core,
                                 'ad010120 ad000120 12004516 b90003f6/ffc003ff 53165d09')
    first, second = struct.unpack('<II', image.read(stores - 8, 8))
    if second == 0x4f00e400 and first & 0xffc003ff == 0x7900013f:
        info_size = 2 * ((first >> 10 & 4095) + 1)
    elif first == 0x4f00e400 and second & 0xfff00fff == 0x3c800120:
        info_size = (second >> 12 & 255) + 16
    else:
        raise ValueError('Wi-Fi transmit status: unknown peer-info initialization')
    if info_size not in (66, 73):
        raise ValueError(f'Wi-Fi transmit status: unreviewed {info_size}-byte peer info')

    layout = dict(VIF_MANAGER=peer, VIF_CONTROLLER=displacement(setup + 24, 8),
                  VIF_IFNET=displacement(complete, 8), WAKE_FIELD=wake_field,
                  PEER_METHOD=displacement(dispatch + 8, 8), INFO_BYTES=info_size)
    return layout


class CoreNativeImports(RuleSolver):
    def __init__(self, image, abi):
        super().__init__(image, abi)
        spec = json.loads(RULES.read_text())
        self.chip_statistics = spec['chip_statistics']
        self.rules = spec['bindings']
        for rule in self.rules.values():
            for variant in rule.pop('variants', ()):
                if variant['darwin'] == self.darwin:
                    rule.update(variant)
        self._spec_bindings = self.rules
        self.bindings = {}

    @cached_property
    def capture_log_policy(self):
        if not self.image.darwin_version.startswith('Darwin Kernel Version 21.'):
            return None
        slots = self.classes['CCLogStream']['slots']
        # Both mask getters traverse the same stream state and policy.
        layout, = {tuple((op >> 10 & 4095) * 8 for _, op in words(self.image, slots[slot])[:2])
                   for slot in (174, 179)}
        return layout

    @cached_property
    def capture_log_layout(self):
        graph = self.index('com.apple.driver.corecapture')
        default_log = graph.functions[self.role_address('capture-default-log')]
        formatter = graph.functions[default_log.calls[0]]
        ops = [self.image.word(pc) for pc in range(formatter.start, formatter.end, 4)]
        if self.capture_log_policy is None:
            policy, = {(op >> 10 & 4095) * 8 for _, op in words(self.image, self.classes['CCLogStream']['slots'][174])[:1]}
            pipe, _, drop = next((a, b, c) for a, b, c in zip(ops, ops[1:], ops[2:])
                if a & 0xffc003e0 == 0xf9400260 and b & 0xff00001f == 0xb4000000 | (a & 31)
                and c & 0xffc003ff == 0x91000000 | (a & 31) << 5)
            pipe_offset = (pipe >> 10 & 4095) * 8
            ident, = {(op >> 10 & 4095) * 4 for op in ops if op & 0xffc003ff == 0xb9400261}
            reporter, = {(op >> 10 & 4095) * 8 for op in ops
                         if op & 0xffc003ff == 0xf9400260 and (op >> 10 & 4095) * 8 != pipe_offset}
            return {'common_state': 0, 'stream_state': 0, 'policy': policy,
                    'pipe': pipe_offset, 'id': ident,
                    'reporter': reporter, 'drop_counter': drop >> 10 & 4095}
        state, policy = self.capture_log_policy
        # The paired common/stream state load feeds pipe (x0) and stream ID (w1).
        pair, pipe, ident = next((a, b, c) for a, b, c in zip(ops, ops[1:], ops[2:])
            if a & 0xffc00000 == 0xa9400000 and b & 0xffc003ff == 0xf9400000 | (a >> 10 & 31) << 5
            and c & 0xffc003ff == 0xb9400001 | (a & 31) << 5)
        common = (pair >> 15 & 127) * 8
        reporter, = {(b >> 10 & 4095) * 8 for a, b in zip(ops, ops[1:])
                     if a & 0xfffffc00 == 0xf9400000 | common << 7
                     and b & 0xffc003ff == 0xf9400000 | (a & 31) << 5}
        drop, = {b >> 10 & 4095 for a, b in zip(ops, ops[1:])
                 if a & 0xfffffc00 == 0xf9400000 | state << 7
                 and b & 0xffc003ff == 0x91000000 | (a & 31) << 5}
        return {'common_state': common, 'stream_state': state, 'policy': policy,
                'pipe': (pipe >> 10 & 4095) * 8, 'id': (ident >> 10 & 4095) * 4,
                'reporter': reporter, 'drop_counter': drop}

    @cached_property
    def controller_slot_insertions(self):
        """Locate added methods using the selected controller's dispatch bodies."""
        slots = self.classes['IO80211Controller']['slots']
        forwarding = (struct.pack('<6I',0xaa0003e2,0xf9400288,0xf942b505,0xaa1403e0,0xaa1303e1,0x52800003),
                      struct.pack('<6I',0xf9400288,0xf942b505,0xaa0003e2,0x52800003,0xaa1403e0,0xaa1303e1))
        after, = [i for i, pc in enumerate(slots) if self.image.read(pc+28,24) in forwarding]
        before, = [i for i in range(after-3,after)
                   if canonical_moves(self.image.read(slots[i],8)) == struct.pack('<II',0x52802000,0xd65f03c0)]
        count = after-before-1
        if any(self.image.read(pc,8) != struct.pack('<II',0x52800000,0xd65f03c0)
               for pc in slots[before+1:after]):
            raise ValueError('Wi-Fi Core ABI: unexpected methods before interface forwarding')
        earlier = ()
        if self.image.darwin_version.startswith('Darwin Kernel Version 21.'):
            # The original packet forwarder follows the new workloop pair.
            # A null-returning method also precedes the original 0x100 default.
            packet = struct.pack('<4I', 0xaa0203e1, 0xf9400008, 0xf943a102, 0xd61f0040)
            packet_slot, = [index for index, pc in enumerate(slots) if self.image.read(pc, 16) == packet]
            workloop = self.image.word(slots[packet_slot - 1])
            assert workloop & 0xffc003ff == 0xf9400000
            creator = slots[packet_slot - 2]
            assert self.image.word(creator + 20) == (workloop & 0x003ffc00) | 0xf9000260
            assert self.image.read(slots[before-1], 8) == struct.pack('<II', 0xd2800000, 0xd65f03c0)
            earlier = ((packet_slot-2, 2), (before-3, 1))
        added = sum(size for _, size in earlier)
        # The 298-slot controller gained a method immediately before the
        # large stack-frame method at reference slot 291.
        if len(slots) == 297 and self.image.read(slots[290], 32) == struct.pack(
                '<8I', 0xd10203ff, 0xa9026ffc, 0xa90367fa, 0xa9045ff8,
                0xa90557f6, 0xa9064ff4, 0xa9077bfd, 0x9101c3fd):
            return ((291, -1),)
        if count + added != len(slots)-298:
            raise ValueError('Wi-Fi Core ABI: unexpected controller virtual count')
        return (*earlier, (before+1-added, count))

    def controller_slot(self, previous):
        return previous + sum(count for begin, count in self.controller_slot_insertions if previous >= begin)

    @cached_property
    def virtual_interface_prefix_slots(self):
        _, _, state = self.interface_layout
        if not state:
            return {}
        slots = self.classes['IO80211P2PInterface']['slots']
        graph = self.index(FAMILY)
        link, = graph.query(candidates=slots, calls=['_ifnet_event', '_ifnet_family'])
        receive, = graph.query(candidates=slots, calls=['_mbuf_pkthdr_setrcvif'])
        return {171: slots.index(link), 176: slots.index(receive)}

    @cached_property
    def native_channel_update(self):
        """Use the selected parent's channel report and ratio state together."""
        if not self.image.darwin_version.startswith(('Darwin Kernel Version 20.', 'Darwin Kernel Version 21.')):
            return None
        graph = self.index(FAMILY)
        entry, = graph.query(strings=['setInfraChannel'])
        fn = graph.functions[entry]
        channel = next(op for _, op in words(self.image, entry) if op & 0xffc003e0 == 0xb9400000)
        return dict(entry=entry, ratio=fn.tail_target, record_bytes=12,
                    channel_words=(channel >> 10 & 4095) * 4)

    def event_paths(self, upper):
        # Both dispatchers pass a callback to the command gate. That callback
        # and the ungated arm call the same wire-message routine.
        graph = self.index(FAMILY)
        calls = graph.functions[upper].calls
        lower, = graph.query(candidates=calls, strings=['IO80211InterfacePostMessage'])
        path, = [(gate, callback, lower) for gate in set(calls) & graph.functions.keys()
                 for callback in graph.functions[gate].refs if callback in graph.functions[lower].callers]
        return path

    @cached_property
    def primary_event_transport(self):
        """Follow the primary dispatcher through its gate to the backend call."""
        upper = self.ranging_result.get('primary')
        if upper is None:
            return None
        image = self.image
        gated, callback, _ = self.event_paths(upper)
        backend, = match_instructions([(callback, image.read(callback, 0x100))],
            'f9400280/ffc003ff b4000000/ff00001f f9400008 f9400108/ffc003ff '
            'aa0003e1/ffe0ffff aa1303e2 aa0003e3/ffe0ffff d63f0100 34000000/ff00001f')
        field = (image.word(backend) >> 10 & 4095) * 8
        method = (image.word(backend + 12) >> 10 & 4095) * 8
        result = dict(upper=upper, gated=gated, callback=callback, backend=field, method=method,
                      backend_load=backend, method_load=backend + 12)
        if image.darwin_version.startswith('Darwin Kernel Version 20.'):
            peer, = match_instructions([(upper, image.read(upper, 0x1000))],
                'f9400288/ffc003ff f9400108/ffc003ff b4000008/ff00001f '
                'f9400100/ffc003ff f9400008 f9400108/ffc003ff d63f0100')
            result['peer_event'] = dict(entry=peer,
                vif=(image.word(peer + 4) >> 10 & 4095) * 8,
                backend=(image.word(peer + 12) >> 10 & 4095) * 8,
                method=(image.word(peer + 20) >> 10 & 4095) * 8)
        return result

    @cached_property
    def virtual_event_transport(self):
        """Read the ordinary VIF event fields and dispatch from their native uses."""
        _, virtual_id, state = self.interface_layout
        if not state:
            if not self.image.darwin_version.startswith('Darwin Kernel Version 20.'):
                return None
            return self._inline_virtual_event_transport(virtual_id)
        image = self.image
        upper = self.ranging_result['virtual']

        def displacement(pc, opcode, scale):
            word = image.word(pc)
            assert word & 0xffc003ff == opcode
            return (word >> 10 & 4095) * scale

        def call(pc):
            word = image.word(pc)
            assert word & 0xfc000000 == 0x94000000
            return resolve(image, branch_target(pc, word))

        graph = self.index(FAMILY)
        dispatch = graph.functions[upper]
        gated, callback, lower = self.event_paths(upper)
        controller = displacement(upper + 0x38, 0xf9400108, 8)
        backend = displacement(callback + 0x6c, 0xf9400100, 8)
        name = displacement(lower + 0x5c, 0x91000100, 1)
        assert name == virtual_id - 16
        assert displacement(upper + 0x34, 0xf9400008, 8) == state
        assert displacement(callback + 0x68, 0xf9400288, 8) == state
        assert displacement(gated + 0x38, 0xf9400115, 8) == controller
        assert displacement(lower + 0x54, 0xf9400104, 8) == controller
        flag = displacement(lower + 0x200, 0xb9400109, 4)
        assert displacement(lower + 0x234, 0xb9000109, 4) == flag
        log_stream = displacement(upper + 0x3c, 0xf9400100, 8)
        mask, _, log_blob = dispatch.calls[:3]
        stream_state, policy = self.capture_log_policy
        assert displacement(mask, 0xf9400008, 8) == stream_state
        assert displacement(mask + 4, 0xf9400108, 8) == policy
        assert displacement(mask + 8, 0xf9400108, 8) == 32

        gate = displacement(gated + 0x74, 0xf9400108, 8)
        diagnostic = displacement(lower + 0x1e0, 0xf9400108, 8)
        interface_error = displacement(lower + 0x174, 0xf9400108, 8)
        controller_error = displacement(lower + 0x2a8, 0xf9400108, 8)
        assert (gate, diagnostic, controller_error) == tuple(
            8 * self.controller_slot(slot) for slot in (168, 282, 142))
        assert interface_error == controller_error
        assert call(lower + 0x6c) == self.role_address('wire-event-delivery')
        assert call(lower + 0x2c4) == self.role_address('wire-event-log')
        return {
            'state': state,
            'fields': {'backend pointer': backend, 'inline name address': name,
                       'controller pointer': controller, 'post-error UInt32 flag': flag},
            'direct': {'controller log stream': log_stream,
                       'backend event virtual': displacement(callback + 0x78, 0xf9400108, 8),
                       'interface error-string virtual': interface_error,
                       'controller error-string virtual': controller_error,
                       'controller diagnostic virtual': diagnostic, 'controller gated-action virtual': gate},
            'log_blob': log_blob,
        }

    def _inline_virtual_event_transport(self, virtual_id):
        """Recover Darwin 20's inline VIF fields from its three delivery paths."""
        image = self.image
        upper = self.ranging_result['virtual']

        def displacement(pc, opcode, scale):
            word = image.word(pc)
            assert word & 0xffc003ff == opcode
            return (word >> 10 & 4095) * scale

        def call(pc):
            word = image.word(pc)
            assert word & 0xfc000000 == 0x94000000
            return resolve(image, branch_target(pc, word))

        gated, lower = call(upper + 0xf8), call(upper + 0x110)
        page = gated + 0x74
        assert image.word(page) & 0x9f00001f == 0x90000002
        callback = adrp_target(page, image.word(page)) + displacement(page + 4, 0x91000042, 1)
        assert call(callback + 0x9c) == lower
        controller = displacement(upper + 0x34, 0xf9400008, 8)
        backend = displacement(upper + 0xe0, 0xf94002c8, 8)
        name = displacement(upper + 0x58, 0x910002c1, 1)
        assert name == virtual_id - 16
        assert displacement(callback + 0x68, 0xf9400280, 8) == backend
        assert displacement(gated + 0x34, 0xf9400015, 8) == controller
        assert displacement(lower + 0x88, 0xf9400284, 8) == controller
        assert displacement(lower + 0x90, 0x91000280, 1) == name
        flag = displacement(lower + 0x1e4, 0xb9400288, 4)
        assert displacement(lower + 0x214, 0xb9000288, 4) == flag
        log_stream = displacement(upper + 0x38, 0xf9400108, 8)
        assert displacement(upper + 0x74, 0xf9400100, 8) == log_stream
        gate = displacement(gated + 0x70, 0xf9400108, 8)
        diagnostic = displacement(lower + 0x1c8, 0xf9400108, 8)
        interface_error = displacement(lower + 0x160, 0xf9400108, 8)
        controller_error = displacement(lower + 0x284, 0xf9400108, 8)
        assert (gate, diagnostic, controller_error) == tuple(
            8 * self.controller_slot(slot) for slot in (168, 282, 142))
        assert interface_error == controller_error
        assert call(lower + 0xa0) == self.role_address('wire-event-delivery')
        assert call(lower + 0x2a0) == self.role_address('wire-event-log')
        return {
            'state': 0,
            'fields': {'backend pointer': backend, 'inline name address': name,
                       'controller pointer': controller, 'post-error UInt32 flag': flag},
            'direct': {'controller log stream': log_stream,
                       'backend event virtual': displacement(callback + 0x74, 0xf9400108, 8),
                       'interface error-string virtual': interface_error,
                       'controller error-string virtual': controller_error,
                       'controller diagnostic virtual': diagnostic, 'controller gated-action virtual': gate},
            'log_blob': call(upper + 0x90),
        }

    @cached_property
    def interface_layout(self):
        # postMessage matches the requested ID first against the primary
        # interface, then against each virtual interface of the controller.
        parent = self.classes['IO80211Controller']
        entry = self.classes['AppleBCMWLANCore']['slots'][len(parent['slots'])-1]
        indirect = self.image.darwin_version.startswith('Darwin Kernel Version 21.')
        length = 0x240 if indirect else 0x180
        code = self.image.read(entry, length)
        words = [word for word, in struct.iter_unpack('<I', code)]
        offsets = [(load>>10 & 4095)*4 for ptr,guard,load,compare,branch in
                   zip(words,words[1:],words[2:],words[3:],words[4:])
                   if ptr&0xffc003ff == 0xf9400268 and guard&0xff00001f == 0xb4000008
                   and load&0xffc003ff == 0xb9400109 and compare&0xffe0ffff == 0x6b00013f
                   and branch&0xff000010 == 0x54000000]
        primary = offsets[0]
        if indirect:
            # The four virtual interfaces use one imported ID getter. The
            # primary and Skywalk checks keep reading their own inline fields.
            calls = match_instructions([(entry, code)], 'f9400260/ffc003ff b4000000/ff00001f '
                                       '94000000/fc000000 6b19001f 54000000/ff000010')
            assert len(calls) == 4
            target, = {resolve(self.image, branch_target(pc + 8, self.image.word(pc + 8))) for pc in calls}
            state, field, ret = struct.unpack('<3I', self.image.read(target, 12))
            assert state & 0xffc003ff == 0xf9400008 and field & 0xffc003ff == 0xb9400100
            assert ret == 0xd65f03c0
            return primary, (field >> 10 & 4095) * 4, (state >> 10 & 4095) * 8
        virtual, = {offset for offset in offsets if offsets.count(offset)>1}
        return primary, virtual, 0

    def workloop_slot(self, owner):
        service = self.classes['IOService']['slots']
        index = service.index(self.exports['__ZNK9IOService11getWorkLoopEv'])
        if not self.interface_layout[2]:
            return index
        entry = self.classes[owner]['slots'][index]
        obj, method, branch = struct.unpack('<3I', self.image.read(entry, 12))
        assert obj == 0xf9400008 and method & 0xffc003ff == 0xf9400101 and branch == 0xd61f0020
        return method >> 10 & 4095

    def _virtual_workloop(self, state, controller_field):
        # Bind the actual VIF body that forwards the controller's workloop.
        vif = self.classes['IO80211P2PInterface']['slots']
        address = vif[self.workloop_slot('IO80211P2PInterface')]
        controller_slot = self.workloop_slot('IO80211Controller')
        instructions = (state, 0xf9400100 | (controller_field//8)<<10, 0xb4000080,
                        0xf9400008, 0xf9400101 | controller_slot<<10, 0xd61f0020, 0xd65f03c0)
        assert self.image.read(address, 28) == struct.pack('<7I', *instructions)
        return address

    @cached_property
    def virtual_accessors(self):
        # The native WLAN client imports all three helpers. Its interface
        # name occupies the 16 bytes immediately before the ID in postMessage.
        _, virtual_id, state_offset = self.interface_layout
        name = virtual_id - 16
        ifnet = name - 8
        controller = ifnet - 8
        result = {}
        if state_offset:
            state = 0xf9400008 | (state_offset//8)<<10
            bodies = {'name': (state, 0x91000100 | name<<10, 0xd65f03c0),
                      'ifnet': (state, 0xf9400100 | (ifnet//8)<<10, 0xd65f03c0)}
            result['workloop'] = self._virtual_workloop(state, controller)
        else:
            bodies = {'name': (0x91000000 | name<<10, 0xd65f03c0),
                      'ifnet': (0xf9400000 | (ifnet//8)<<10, 0xd65f03c0),
                      'workloop': (0xf9400000 | (controller//8)<<10, 0xb4000080,
                                   0xf9400008, 0xf941bd01, 0xd61f0020, 0xd65f03c0)}
        _, stubs = self.image.regions('com.apple.driver.AppleBCMWLANCore')
        imports = {resolve(self.image, pc) for start, length in stubs
                   for pc in range(start,start+length,12)}
        for field, words in bodies.items():
            body = struct.pack('<'+'I'*len(words),*words)
            result[field], = [pc for pc in imports if self.image.read(pc,len(body)) == body]
        return result

    @cached_property
    def allocation_imports(self):
        if '_kern_os_malloc' in self.exports:
            return {}
        # Both A7 allocations request the same nonzero 1088-byte record.
        # Darwin 21's global operator new/delete pair uses the zeroed libkern heap.
        return {'_kern_os_malloc': '__Znwm', '_kern_os_free': '__ZdlPv'}

    def reference_address(self, reference):
        if reference not in self.bindings:
            self.bindings[reference] = self._resolve(reference, self.rules[reference])
        return self.bindings[reference]

    def role_address(self, role):
        reference, = (reference for reference, rule in self.rules.items() if rule.get('role') == role)
        return self.reference_address(reference)

    @cached_property
    def core_imports(self):
        _, stubs = self.image.regions('com.apple.driver.AppleBCMWLANCore')
        return {resolve(self.image, pc) for base, size in stubs for pc in range(base, base + size, 12)}

    @cached_property
    def association_completion(self):
        """Follow the native Core's association notification into IO80211Family."""
        image = self.image
        if not image.darwin_version.startswith(('Darwin Kernel Version 20.', 'Darwin Kernel Version 21.')):
            return None
        graph = self.index(FAMILY)
        # The exported notification and willRoam share an indexed range.
        # Resolve the actual Core import within it, not the preceding local entry.
        start, = graph.query(strings=['willRoam'], call_addrs=[self.ranging_result['primary']])
        entry, = [target for target in self.core_imports if start <= target < graph.functions[start].end]
        return {'entry': entry, 'primary_interface_slot': self.controller_slot(255)}

    @cached_property
    def vif_debug_list(self):
        """Find the native staged-request method and the formatter it calls."""
        if not any(rule.get('vif_debug_list') for rule in self.rules.values()):
            return None
        graph = self.index(FAMILY)
        method, = graph.query(strings=['%s\n'], vtable_class='IO80211VirtualInterface')
        slot = self.classes['IO80211VirtualInterface']['slots'].index(method)
        formatter, = graph.query(candidates=graph.functions[method].calls, calls=['_copyout', '_vsnprintf'])
        return slot, formatter

    def _resolve(self, reference, rule):
        image = self.image
        if rule.get('wire_logger'):
            wire = self.index(FAMILY).functions[self.role_address('wire-event-delivery')]
            return wire.calls[-2]
        if 'scan_method' in rule:
            return self.scan_methods[rule['scan_method']]
        if rule.get('channel_action'):
            error, = self.index(FAMILY).query(strings=['updateChannelPropertyStatic'],
                                               contains_strings=['/IO80211Interface.cpp'])
            return error - 8  # cbz receiver, error; tail-call updateChannelProperty
        if rule.get('payload_dump'):
            graph = self.index(FAMILY)
            entry, = graph.query(candidates=graph.functions[self.ranging_result['primary']].calls,
                                 strings=['%02x ', '%s\n'])
            return entry
        if rule.get('ampdu_statistics'):
            # Leaf controller forwarders are not all graph seeds. Follow the
            # manager tail call and identify its counter label before return.
            entries = [x for x in self.core_imports
                       if image.word(x) & 0xffc003ff == 0xf9400000
                       and image.word(x + 4) & 0xff00001f == 0xb4000000
                       and image.word(x + 8) >> 26 == 5]
            label = b'MPDU in AMPDU\0'

            def reports_ampdu(pc):
                while image.word(pc) != 0xd65f03c0:
                    op = image.word(pc)
                    if op & 0x9f000000 == 0x90000000 and image.word(pc + 4) & 0xffc00000 == 0x91000000:
                        addr = page_operand(op, image.word(pc + 4), pc)
                        if addr is not None and image.read(addr, len(label)) == label:
                            return True
                    pc += 4
                return False

            entry, = [x for x in entries if reports_ampdu(branch_target(x + 8, image.word(x + 8)))]
            return entry
        if rule.get('medium_factory'):
            graph = self.index(rule['provider'])
            start, = graph.query(symbols=['__ZN15IONetworkMedium10gMetaClassE'], strings=['%08x'])
            entry, = [target for target in self.core_imports if start <= target < graph.functions[start].end]
            return entry
        if rule.get('mbuf_capture'):
            # A non-exported entry follows the preceding stack-check failure.
            graph = self.index(rule['provider'])
            start, = graph.query(strings=['mbuf alloc for bpf_tap fail\n'])
            fn = graph.functions[start]
            entry, = [pc + 4 for pc in range(start, fn.end - 4, 4) if image.word(pc) >> 26 == 37
                      and resolve(image, branch_target(pc, image.word(pc))) == self.exports['___stack_chk_fail']]
            return entry
        if rule.get('capture_release'):
            graph = self.index(rule['provider'])
            callers = graph.query(contains_strings=['Dropping log of size'])
            entry, = set.intersection(*(set(graph.query(candidates=graph.functions[x].calls, max_calls=1))
                                        for x in callers))
            return entry
        if rule.get('primary_dequeue'):
            graph = self.index(FAMILY)
            vif = self.reference_address('_n51_wifi_native_vif_dequeue13')
            slot, = graph.functions[vif].vslots
            entry, = match_instructions(self._raw_code(FAMILY),
                f'f940a400 b4000000/ff00001f f9400008 {0xf9400102 | slot << 10:08x} d61f0040')
            return entry
        if rule.get('vif_debug_list'):
            return self.vif_debug_list[1]
        if 'power_report_wrapper' in rule:
            return self.power_statistics_21[0]
        if rule.get('ranging_result'):
            return self.ranging_result['consumer']
        if 'incompatible' in rule:
            raise ValueError(f"Wi-Fi Core ABI: {rule['incompatible']}")
        if 'virtual_accessor' in rule:
            return self.virtual_accessors[rule['virtual_accessor']]
        if 'alias' in rule:
            return self.reference_address(rule['alias'])
        if 'filter_group' in rule:
            return self.filter_groups[rule['filter_group']]
        if 'vtable' in rule and rule['vtable'][0] == 'IO80211Controller':
            return self.classes['IO80211Controller']['slots'][self.controller_slot(rule['vtable'][1])]
        if not any(k in rule for k in ('controller_dispatch', 'literal')):
            return self.resolve_one(reference, rule)
        bundle = rule['provider']
        matches = self._match_rule(reference, rule)
        for index, expected in rule.get('controller_dispatch', {}).items():
            slot = self.workloop_slot('IO80211Controller') if expected == 'workloop' else self.controller_slot(expected)
            matches = [pc for pc in matches if (self.image.word(pc+4*int(index)) >> 10 & 4095) == slot]
        if 'literal' in rule:
            matches = [pc for pc in matches if self.references_literal(bundle,pc,rule['literal'])]
        if len(matches) != 1:
            raise ValueError(f'Wi-Fi Core ABI: {bundle} import {reference} has {len(matches)} matches')
        return matches[0]

    @cached_property
    def ranging_result(self):
        return ranging_result_contract(self.image, self.index(FAMILY))

    def references_literal(self, bundle, pc, rule):
        if 'branch' in rule:
            site = pc + 4*rule['branch']
            pc = branch_target(site,self.image.word(site))
        site = pc + rule['offset']
        page, add = struct.unpack('<II',self.image.read(site,8))
        if page&0x9f000000 != 0x90000000 or add&0xffc00000 != 0x91000000 or (page&31) != (add>>5&31):
            return False
        address = adrp_target(site,page) + (add>>10 & 4095)
        start, size = self.image.section(bundle,b'__TEXT',b'__cstring')
        expected = rule['text'].encode()+b'\0'
        return start <= address <= start+size-len(expected) and self.image.read(address,len(expected)) == expected

    def chip_statistics_bytes(self, reporter):
        # Follow the WLAN producer that allocates a record and reports it with
        # selector 19. The producer passes the allocation in x2.
        image = self.image
        regions, _ = image.regions('com.apple.driver.AppleBCMWLANCore')
        text = [(start, image.read(start, length)) for start, length in regions]
        descriptor = ('390053ff 52800268 b90013e8 910043e1 '
                      'aa0003e0/ffe0ffff aa0003e2/ffe0ffff d2800003 94000000/fc000000')

        def target(site):
            return resolve(image, branch_target(site, image.word(site)))

        reports = [site + 28 for site in match_instructions(text, descriptor)
                   if target(site + 28) == reporter]
        sizes = set()
        for report in reports:
            # Darwin 19 calls IOMalloc(total), then memset(buffer, 0, total).
            # Darwin 20 passes total in w1 to its zero-initializing owner.
            window = [(report - 96, image.read(report - 96, 96))]
            inline = ('52800000/ffe0001f 94000000/fc000000 b4000000/ff00001f '
                      'aa0003f3 52800001 52800002/ffe0001f 94000000/fc000000')
            owned = ('910103e0 52800001/ffe0001f 94000000/fc000000 f94023f6 '
                     'b4000016/ff00001f aa1403e0 aa1503e1 aa1603e2')
            zeroed = ('52800000/ffe0001f 94000000/fc000000 a9044fe0 '
                      '52800088 b90053e8 b4000000/ff00001f aa0003f6')
            for site in match_instructions(window, inline):
                size = image.word(site) >> 5 & 0xffff
                if (target(site + 4) == self.exports['_IOMalloc']
                        and target(site + 24) == self.exports['_memset']
                        and image.word(site + 20) >> 5 & 0xffff == size):
                    sizes.add(size)
            for site in match_instructions(window, owned):
                alloc = target(site + 8)
                if (target(alloc + 24) == self.exports['_IOMalloc']
                        and image.read(alloc + 44, 8) == struct.pack('<II', 0x52800001, 0xaa1403e2)
                        and target(alloc + 52) == self.exports['_memset']):
                    sizes.add(image.word(site + 4) >> 5 & 0xffff)
            for site in match_instructions(window, zeroed):
                if target(site + 4) == self.exports.get('_IOMallocZeroData'):
                    sizes.add(image.word(site) >> 5 & 0xffff)
        size, = sizes
        return size

    @cached_property
    def power_statistics_21(self):
        return power_statistics_21(self.image, self.exports)

    def power_statistics_layout(self, wrapper):
        if self.image.darwin_version.startswith('Darwin Kernel Version 21.'):
            native_wrapper, layout = self.power_statistics_21
            assert wrapper == native_wrapper
            return layout
        image = self.image
        monitor = branch_target(wrapper + 20, image.word(wrapper + 20))
        regions, _ = image.regions('com.apple.iokit.IO80211Family')
        text = [(start, image.read(start, length)) for start, length in regions]
        # The Family compares one complete record with an equally sized zero
        # record before passing it to the same monitor as the controller.
        pattern = ('910023e0 52800001/ffe0001f 94000000/fc000000 910003e0/ffc003ff '
                   '910023e1 52800002/ffe0001f 94000000/fc000000 34000000/ff00001f '
                   'f9400260/ffc003ff b4000000/ff00001f 910003e1/ffc003ff 94000000/fc000000')
        site, = [pc for pc in match_instructions(text, pattern)
                 if branch_target(pc + 44, image.word(pc + 44)) == monitor]
        size = image.word(site + 20) >> 5 & 65535
        assert image.word(site + 4) >> 5 & 65535 == size
        for offset, name in ((8, '_bzero'), (24, '_memcmp')):
            assert resolve(image, branch_target(site + offset, image.word(site + offset))) == self.exports[name]

        layout = {'bytes': size}
        # Each run begins at the UInt32 load immediately before its IOReport
        # channel ID. Both releases use MOVZ and three MOVKs to form that ID.
        for name, channel in (('rx', b'PwrRxDur'), ('scan', b'UsrSc Ct'), ('hsic', b'HSusp Ct')):
            value = int.from_bytes(channel, 'big')
            moves = [opcode | (value >> shift & 65535) << 5 for shift, opcode in
                     ((0, 0xd2800001), (16, 0xf2a00001), (32, 0xf2c00001), (48, 0xf2e00001))]
            pattern = 'b9400262/ffc003ff ' + ' '.join(f'{op:08x}' for op in moves) + ' 94000000/fc000000'
            site, = match_instructions(text, pattern)
            layout[name] = (image.word(site) >> 10 & 4095) * 4
        return layout

    @cached_property
    def filter_groups(self):
        # The native override inspects the wake and network filter groups in
        # that order. Capture its two GOT loads before either group decision.
        entry = self.classes['AppleBCMWLANCore']['slots'][190]
        instructions = struct.unpack('<32I', self.image.read(entry, 128))
        matches = []
        for index, (page, load, dereference) in enumerate(zip(instructions, instructions[1:], instructions[2:])):
            if page & 0x9f00001f == 0x90000008 and load & 0xffc003ff == 0xf9400108 and dereference == 0xf9400101:
                cell = adrp_target(entry + index * 4, page) + (load >> 10 & 4095) * 8
                matches.append(struct.unpack('<Q', self.image.read(cell, 8))[0])
        if len(matches) != 2:
            raise ValueError('Wi-Fi Core ABI: filter group cells are absent or ambiguous')
        return dict(zip(('wake', 'network'), matches))

    @cached_property
    def scan_methods(self):
        graph = self.index(FAMILY)
        done = graph.functions[self.reference_address('_n51_wifi_family_native_primary_association_state')]
        getter = self.controller_slot(255)
        entry, = graph.query(candidates=done.calls, vslots=[getter])
        fn = graph.functions[entry]
        # The metric != 3 arm restores state and rejoins the VIF dispatch.
        image = self.image
        cmp, = [p for p in range(entry, fn.end, 4) if image.word(p) & 0xfffffc1f == 0x71000c1f]
        restore = branch_target(cmp + 8, image.word(cmp + 8))
        vif = branch_target(cmp + 12, image.word(cmp + 12))
        body = words(image, vif)
        # A single interface tail-calls the scan method. With two interfaces
        # the first call returns to load the second receiver.
        call, = {branch_target(pc, op) for pc, op in body if op >> 26 in (5, 37)}
        loads = [(op >> 10 & 4095) * 8 for _, op in body if op & 0xffc0001f == 0xf9400000]
        layout = {'PRIMARY_GETTER': getter * 8, 'PRIMARY_SCAN_VIF': loads[0],
                  'PRIMARY_SCAN_METRIC': (image.word(cmp - 4) >> 10 & 4095) * 4}
        if self.darwin == 20 and len(loads) == 2:
            layout['PRIMARY_SCAN_VIF_SECOND'] = loads[1]
        monitor = cmp - 12
        if self.darwin == 21:
            layout['PRIMARY_MONITOR_STATE'] = (image.word(cmp - 8) >> 10 & 4095) * 8
            monitor -= 4
        layout['PRIMARY_MONITOR'] = (image.word(monitor) >> 10 & 4095) * 8
        return dict(restore=restore, vif=call, layout=layout)


def primary_scan_metric_layout(native_imports: CoreNativeImports) -> dict:
    return native_imports.scan_methods['layout']
