"""Resolve reviewed Legacy Core imports against the selected providers."""
from functools import cached_property
import hashlib
import json
import struct

from project import ROOT
from project.analysis.display_abi import constructor
from project.analysis.wifi_capture_abi import capture_buffer_contract
from project.analysis.native_abi import adrp_target, branch_target, canonical_moves, match_instructions
from project.analysis.pmgr_abi import resolve, words
from project.analysis.wifi_power_abi import power_statistics_21
from project.analysis.wifi_ranging_abi import ranging_result_contract

DRIVER = ROOT / 'drivers/wifi/AppleBCMWLANCoreLegacy'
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


def write_tx_status_layout(image, directory):
    """Read the interface members and peer-info allocation from the native transmit paths."""
    family,core = tx_code_regions(image)
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
        layout, _ = tx_status_layout_21(image, family, core)
    else:
        layout = direct_tx_status_layout(image, family, core)
    if image.darwin_version.startswith('Darwin Kernel Version 20.'):
        layout['NATIVE_PRIMARY'] = 1
    (directory / 'NativeWiFiTxStatus.h').write_text(''.join(
        f'#define N51_WLAN_TX_{name} {value}\n' for name, value in layout.items()))
    return layout


def primary_tx_status_20(image):
    """Select the native primary completion, including its post-peer output wake."""
    family, _ = tx_code_regions(image)
    entry, = match_instructions(family,
        'd101c3ff a90267fa a9035ff8 a90457f6 a9054ff4 a9067bfd '
        '910183fd aa0303f6 aa0203f5 aa0103f4 aa0003f3 f940a408 '
        'b4000008/ff00001f f9414a77')
    # After the peer call, the selected family consumes its own pending-wake
    # byte and signals its native output thread. The donor tail call omits it.
    assert image.read(entry + 0x1a0, 44) == struct.pack('<11I',
        0xf940a660, 0xf9400008, 0xf940dd08, 0xaa1403e1,
        0xaa1503e2, 0xaa1603e3, 0xd63f0100, 0xf940a668,
        0x39440109, 0x34000209, 0x3904011f)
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


class CoreNativeImports:
    def __init__(self, image, abi):
        self.image = image
        self.abi = abi
        self.exports = abi['symbols']
        self.classes = {record['name']: record for record in abi['classes']}
        self.rules = json.loads((DRIVER / 'CoreNativeBindings.json').read_text())
        darwin = int(self.image.darwin_version.split()[3].split('.')[0])
        if darwin in (20,21):
            def rules(version):
                return json.loads((DRIVER / f'CoreNativeBindingsDarwin{version}.json').read_text())
            variants = rules(darwin)
            previous = rules(20) if any('same_as_darwin' in v for v in variants.values()) else {}
            for reference, variant in variants.items():
                if variant.get('same_as_darwin') == 20:
                    variant = previous[reference]
                self.rules[reference].update(variant)
        self.bindings = {}
        self.text = {}

    @cached_property
    def capture_log_policy(self):
        if not self.image.darwin_version.startswith('Darwin Kernel Version 21.'):
            return None
        stream = self.classes['CCLogStream']
        assert stream['instance_size'] == 152 and len(stream['slots']) == 182
        # Both mask getters traverse the stream state and the policy pointer.
        for slot, word in ((174, 0xf9400900), (179, 0xf9400d00)):
            assert self.image.read(stream['slots'][slot], 16) == struct.pack(
                '<4I', 0xf9404808, 0xf9402d08, word, 0xd65f03c0)
        # The two scalar setters maintain the max level at policy+8.
        level = self.image.read(stream['slots'][171]+0x4c, 16)
        assert level == struct.pack('<4I', 0x29402909, 0x6b0a013f, 0x1a8ac129, 0xb9000909)
        console = self.image.read(stream['slots'][177]+0x2c, 16)
        assert console == struct.pack('<4I', 0xb9400109, 0x6b14013f, 0x1a94c129, 0x2900a514)
        return 144, 88

    @cached_property
    def capture_log_layout(self):
        if self.capture_log_policy is None:
            return None
        state, policy = self.capture_log_policy
        pipe = self.classes['CCLogPipe']
        assert pipe['instance_size'] == 152 and len(pipe['slots']) == 198
        default_log = self.role_address('capture-default-log')
        call = default_log + 0x34
        formatter = branch_target(call, self.image.word(call))
        # Reporter, stream ID, pipe and dropped-buffer counter in the native formatter.
        for offset, body in (
            (0xb0, (0xf9404668, 0xf9400100)),
            (0x1d4, (0xa948a269, 0xf9400100, 0xb9400921)),
            (0x24c, (0xf9404a68, 0xf9400114)),
            (0x258, (0xf9404a88, 0x91012100)),
        ):
            assert self.image.read(formatter+offset, 4*len(body)) == struct.pack(f'<{len(body)}I', *body)
        return {'common_state': 136, 'stream_state': state, 'policy': policy,
                'pipe': 0, 'id': 8, 'reporter': 0, 'drop_counter': 72}

    @cached_property
    def digest(self):
        return hashlib.sha256(self.image.data).hexdigest()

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
        load_state = 0xf9400008 | (state//8)<<10
        # Slot 171 now returns the workloop. The following method still
        # compares the incoming link state against the current VIF state.
        link_state = slots[172]
        assert self.workloop_slot('IO80211P2PInterface') == 171
        assert self.image.read(link_state + 36, 12) == struct.pack(
            '<3I', load_state, 0xb9405d09, 0x6b01013f)
        # Slot 176 now handles commands; the next slot still takes an mbuf
        # and records the VIF's receive ifnet before forwarding the packet.
        receive = slots[177]
        assert self.image.read(receive + 52, 12) == struct.pack(
            '<3I', load_state, 0xf9401901, 0xaa1403e0)
        site = receive + 64
        assert resolve(self.image, branch_target(site, self.image.word(site))) == self.exports['_mbuf_pkthdr_setrcvif']
        return {171: 172, 176: 177}

    @cached_property
    def native_channel_update(self):
        """Use the selected parent's channel report and ratio state together."""
        if not self.image.darwin_version.startswith(('Darwin Kernel Version 20.', 'Darwin Kernel Version 21.')):
            return None
        regions, _ = self.image.regions('com.apple.iokit.IO80211Family')
        if self.image.darwin_version.startswith('Darwin Kernel Version 21.'):
            entry, = match_instructions([(start, self.image.read(start, size)) for start, size in regions],
                'd10103ff a9024ff4 a9037bfd 9100c3fd b4000001/ff00001f aa0003f3 '
                'b9400008/ffc003ff b9400429 6b09011f 54000001/ff00001f '
                'b9400268/ffc003ff b9400829 6b09011f 54000000/ff00001f')
            tail = entry + 0xe4
            assert self.image.word(tail) & 0xfc000000 == 0x14000000
            return dict(entry=entry, ratio=branch_target(tail, self.image.word(tail)),
                        record_bytes=12, channel_words=(self.image.word(entry + 24) >> 10 & 4095) * 4)
        entry, = match_instructions([(start, self.image.read(start, size)) for start, size in regions],
            'd10143ff a90257f6 a9034ff4 a9047bfd 910103fd b4000001/ff00001f '
            'aa0103f5 aa0003f3 b9400008/ffc003ff b9400429 6b09011f 54000001/ff00001f '
            'b9400268/ffc003ff b9400aa9 6b09011f')
        tail = entry + 0xcc
        assert self.image.word(tail) & 0xfc000000 == 0x14000000
        return dict(entry=entry, ratio=branch_target(tail, self.image.word(tail)),
                    record_bytes=12, channel_words=(self.image.word(entry + 32) >> 10 & 4095) * 4)

    @cached_property
    def primary_event_transport(self):
        """Follow the primary dispatcher through its gate to the backend call."""
        upper = self.ranging_result.get('primary')
        if upper is None:
            return None
        image = self.image
        selectors = []
        for receiver, event in ((20, 19), (19, 20)):
            selectors += match_instructions([(upper, image.read(upper, 0x1000))],
                'f9400008/ffc0001f b4000008/ff00001f '
                f'aa{receiver:02x}03e0 aa{event:02x}03e1 94000000/fc000000')
        selector, = selectors
        gated = resolve(image, branch_target(selector + 16, image.word(selector + 16)))
        callback_load, = match_instructions([(gated, image.read(gated, 0x100))],
            'f9400008/fffffc1f f9400108/ffc003ff 90000002/9f00001f 91000042/ffc003ff '
            '910003e4/ffc003ff 910003e6/ffc003ff aa1503e0')
        page = callback_load + 8
        callback = adrp_target(page, image.word(page)) + (image.word(page + 4) >> 10 & 4095)
        backend, = match_instructions([(callback, image.read(callback, 0x100))],
            'f9400280/ffc003ff b4000000/ff00001f f9400008 f9400108/ffc003ff '
            'aa0003e1/ffe0ffff aa1303e2 aa0003e3/ffe0ffff d63f0100 34000000/ff00001f')
        field = (image.word(backend) >> 10 & 4095) * 8
        method = (image.word(backend + 12) >> 10 & 4095) * 8
        assert field == (image.word(selector) >> 10 & 4095) * 8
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

        gated, lower = call(upper + 0x114), call(upper + 0x12c)
        page = gated + 0x78
        assert image.word(page) & 0x9f00001f == 0x90000002
        callback = adrp_target(page, image.word(page)) + displacement(page + 4, 0x91000042, 1)
        assert call(callback + 0xa0) == lower

        controller = displacement(upper + 0x38, 0xf9400108, 8)
        backend = displacement(upper + 0xfc, 0xf9400108, 8)
        name = displacement(upper + 0x68, 0x91000101, 1)
        assert name == virtual_id - 16
        assert displacement(upper + 0x34, 0xf9400008, 8) == state
        assert displacement(callback + 0x68, 0xf9400288, 8) == state
        assert displacement(callback + 0x6c, 0xf9400100, 8) == backend
        assert displacement(gated + 0x38, 0xf9400115, 8) == controller
        assert displacement(lower + 0x54, 0xf9400104, 8) == controller
        assert displacement(lower + 0x5c, 0x91000100, 1) == name
        flag = displacement(lower + 0x200, 0xb9400109, 4)
        assert displacement(lower + 0x234, 0xb9000109, 4) == flag
        log_stream = displacement(upper + 0x3c, 0xf9400100, 8)
        assert displacement(upper + 0x84, 0xf9400100, 8) == log_stream
        mask = call(upper + 0x48)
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
            'log_blob': call(upper + 0xa0),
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

    def selected_import(self, entry):
        name = entry['symbol']
        if name in self.allocation_imports:
            return dict(entry, symbol=self.allocation_imports[name])
        return entry

    def address(self, entry):
        if entry['symbol'] == MEMBER_FUNCTION + 'm':
            return self.exports[member_function_symbol(self.exports)]
        if entry['symbol'] in self.exports or 'address' not in entry:
            return self.exports[entry['symbol']]
        if 'native_parent_slot' in entry:
            return self.classes['IO80211Controller']['slots'][self.controller_slot(entry['native_parent_slot'])]
        # The reference VA identifies the reviewed import in the evidence.
        # The selected image's address comes from the corresponding rule.
        return self.reference_address(entry['address'])

    def reference_address(self, reference):
        if reference not in self.bindings:
            self.bindings[reference] = self._resolve(reference, self.rules[reference])
        return self.bindings[reference]

    def role_address(self, role):
        reference, = (reference for reference, rule in self.rules.items() if rule.get('role') == role)
        return self.reference_address(reference)

    @cached_property
    def association_completion(self):
        """Follow the native Core's association notification into IO80211Family."""
        image = self.image
        if not image.darwin_version.startswith(('Darwin Kernel Version 20.', 'Darwin Kernel Version 21.')):
            return None
        slot = self.controller_slot(255)
        getter = self.classes['IO80211Controller']['slots'][slot]
        load, page, add, cast = struct.unpack('<4I', image.read(getter, 16))
        if (load & 0xffc003ff != 0xf9400000 or page & 0x9f00001f != 0x90000001
                or add & 0xffc003ff != 0x91000021 or cast & 0xfc000000 != 0x14000000
                or adrp_target(getter + 4, page) + (add >> 10 & 4095)
                != self.exports['__ZN16IO80211Interface10gMetaClassE']
                or resolve(image, branch_target(getter + 12, cast))
                != self.exports['__ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass']):
            raise ValueError('Wi-Fi Core ABI: association receiver getter differs')

        # Copy exactly six bytes, fetch the primary interface, pass BSSID and
        # flag 1, then continue without consuming the Family call's result.
        family, core = tx_code_regions(image)
        call_shape = ('b9400289 79400a8a 7900010a/ffc003ff b9000109/ffc003ff '
                      f'f9400328 f9400100/ffc003ff f9400008 {0xf9400108 | slot << 10:08x} '
                      'd63f0100 aa1403e1 52800022 94000000/fc000000 14000000/fc000000')
        callers = match_instructions(core, call_shape)
        if len(callers) != 1:
            raise ValueError('Wi-Fi Core ABI: association completion caller absent or ambiguous')
        call = callers[0] + 44
        continuation = branch_target(call + 4, image.word(call + 4))
        if image.word(continuation) != 0xaa1303e0:
            raise ValueError('Wi-Fi Core ABI: association completion return use differs')
        stub = branch_target(call, image.word(call))
        _, stubs = image.regions('com.apple.driver.AppleBCMWLANCore')
        if not any(start <= stub <= start + size - 12 and (stub - start) % 12 == 0 for start, size in stubs):
            raise ValueError('Wi-Fi Core ABI: association completion must use a native import stub')
        entry = resolve(image, stub)
        notification = ('d10603ff a9146ffc a91557f6 a9164ff4 a9177bfd 9105c3fd '
                        '90000008/9f00001f f9400108/ffc003ff f9400108 f81c83a8 '
                        'b4000501 aa0203f5 aa0103f4 aa0003f3 '
                        '52800061 d2800002 d2800003 94000000/fc000000 aa1303e0 '
                        '52800401 d2800002 d2800003 94000000/fc000000')
        if (entry not in match_instructions(family, notification)
                or branch_target(entry + 68, image.word(entry + 68))
                != branch_target(entry + 88, image.word(entry + 88))):
            raise ValueError('Wi-Fi Core ABI: association completion notification entry differs')
        return {'entry': entry, 'caller': call, 'stub': stub, 'primary_interface_slot': slot}

    @cached_property
    def primary_mic_notification(self):
        """Recover the stock terminal call for primary events 5 and 6."""
        image = self.image
        family = 'com.apple.iokit.IO80211Family'

        def page_add(pc):
            page, add = struct.unpack('<II', image.read(pc, 8))
            return adrp_target(pc, page) + (add >> 10 & 4095)

        def callee(pc):
            word = image.word(pc)
            assert word & 0xfc000000 == 0x94000000
            return resolve(image, branch_target(pc, word))

        post = self.ranging_result['primary']
        dispatch, = match_instructions([(post, image.read(post, 0xa00))],
            '51000688 7100491f 54000008/ff00001f 90000009/9f00001f '
            '91000129/ffc003ff 1000000a/9f00001f 3868692b 8b0b094a d61f0140')
        table = page_add(dispatch + 12)
        adr = dispatch + 20
        word = image.word(adr)
        relative = (word >> 29 & 3) | (word >> 5 & 0x7ffff) << 2
        base = adr + (relative ^ 0x100000) - 0x100000
        offset5, offset6 = image.read(table + 4, 2)
        assert offset5 == offset6
        case = base + 4 * offset5
        skip = (base - (case + 4)) // 4 & 0x7ffff
        assert image.read(case, 12) == struct.pack('<III', 0xf9412660, 0xb4000000 | skip << 5, 0xaa1403e1)
        assert branch_target(case + 16, image.word(case + 16)) == base
        target = callee(case + 12)
        assert self.references_literal(family, target, {'offset': 0x5c, 'text': '%s: %s TKIP MIC failure reported!\n'})

        # The primary interface publishes the native RSNSupplicant at +0x248.
        # Its allocation size, metaclass and address-point slot 7 all come from the selected Family.
        receiver = self.classes['RSNSupplicant']
        regions, _ = image.regions(family)
        text = [(start, image.read(start, size)) for start, size in regions]
        allocation = 0x52800000 | receiver['instance_size'] << 5
        factory, = match_instructions(text, f'{allocation:08x} 94000000/fc000000 aa0003f6 '
            '90000017/9f00001f 910002f7/ffc003ff aa1703e1 94000000/fc000000 '
            '90000008/9f00001f 91000108/ffc003ff 91004108 f9000008 aa1703e0 '
            '94000000/fc000000 f9012676 f9417e68 39402508 53030d04 aa1603e0 aa1303e1')
        assert page_add(factory + 12) == receiver['meta_object']
        assert callee(factory + 24) == self.exports['__ZN8OSObjectC2EPK11OSMetaClass']
        assert callee(factory + 48) == self.exports['__ZNK11OSMetaClass19instanceConstructedEv']
        vtable = page_add(factory + 28) + 16
        assert struct.unpack('<Q', image.read(vtable + 7 * 8, 8))[0] == receiver['slots'][7]
        return target

    @cached_property
    def capture_buffer(self):
        return capture_buffer_contract(self.image, self.classes)

    @cached_property
    def vif_debug_list(self):
        """Find the native staged-request method and the formatter it calls."""
        if not any(rule.get('vif_debug_list') for rule in self.rules.values()):
            return None
        family = 'com.apple.iokit.IO80211Family'
        regions, _ = self.image.regions(family)
        text = [(start, self.image.read(start, size)) for start, size in regions]
        # Frame and zero initialization, followed by the native staged reads.
        signature = ('d10303ff a90957f6 a90a4ff4 a90b7bfd 9102c3fd '
                     '90000008/9f00001f f9400108/ffc003ff f9400108 f81d83a8 '
                     'f90043ff 4f00e400 ad0303e0 ad0203e0 ad0103e0 b4000001/ff00001f '
                     'aa0103f3 f942ec28 d360fd09 b5000009/ff00001f f942e669 d360fd2a '
                     'b500000a/ff00001f f942f26a f9001fea')
        methods = set(match_instructions(text, signature))
        slots = self.classes['IO80211VirtualInterface']['slots']
        slot, = [index for index, method in enumerate(slots) if method in methods]
        method = slots[slot]
        assert self.classes['IO80211P2PInterface']['slots'][slot] == method
        # The list command passes a format literal, variadic argument on the
        # stack, and the address of a zero-initialized 104-byte context.
        call = ('f90003e8 90000001/9f00001f 91000021/ffc003ff '
                '910083e0 94000000/fc000000')
        body = self.image.read(method, 4 * len(words(self.image, method)))
        site, = match_instructions([(method, body)], call)
        assert self.references_literal(family, site, {'offset': 4, 'text': '%s\n'})
        return slot, branch_target(site + 16, self.image.word(site + 16))

    def _resolve(self, reference, rule):
        if rule.get('primary_mic_notification'):
            return self.primary_mic_notification
        if rule.get('vif_debug_list'):
            return self.vif_debug_list[1]
        if 'capture_bridge' in rule:
            return self.capture_buffer[rule['capture_bridge']]
        if 'power_report_wrapper' in rule:
            return self.power_statistics_21[0]
        if rule.get('ranging_result'):
            return self.ranging_result['consumer']
        if 'incompatible' in rule:
            raise ValueError(f"Wi-Fi Core ABI: {rule['incompatible']}")
        if 'virtual_accessor' in rule:
            return self.virtual_accessors[rule['virtual_accessor']]
        if 'symbol' in rule:
            return self.exports[rule['symbol']]
        if 'vtable' in rule:
            owner, slot = rule['vtable']
            if owner == 'IO80211Controller':
                slot = self.controller_slot(slot)
            return self.classes[owner]['slots'][slot]
        if 'structor' in rule:
            owner, index = rule['structor']
            regions, _ = self.image.regions('com.apple.iokit.IO80211Family')
            vtable = self.exports[f'__ZTV{len(owner)}{owner}']
            return constructor(self.image, regions, vtable)[index]
        if 'filter_group' in rule:
            return self.filter_groups[rule['filter_group']]
        bundle = rule['provider']
        if bundle not in self.text:
            regions, _ = self.image.regions(bundle)
            self.text[bundle] = [(start, canonical_moves(self.image.read(start, size))) for start, size in regions]
        matches = match_instructions(self.text[bundle], rule['instructions'])
        if 'alternate_instructions' in rule:
            matches += match_instructions(self.text[bundle], rule['alternate_instructions'])
        if 'called_from' in rule:
            caller_rule = rule['called_from']
            caller = self.reference_address(caller_rule['reference'])
            call_site, = match_instructions([(caller, self.image.read(caller, caller_rule['bytes']))],
                                            caller_rule['instructions'])
            site = call_site + 4*caller_rule['call_word']
            target = resolve(self.image, branch_target(site, self.image.word(site)))
            matches = [pc for pc in matches if pc == target]
        for index, expected in rule.get('controller_dispatch', {}).items():
            slot = self.workloop_slot('IO80211Controller') if expected == 'workloop' else self.controller_slot(expected)
            matches = [pc for pc in matches if (self.image.word(pc+4*int(index)) >> 10 & 4095) == slot]
        if 'literal' in rule:
            matches = [pc for pc in matches if self.references_literal(bundle,pc,rule['literal'])]
        if len(matches) != 1:
            raise ValueError(f'Wi-Fi Core ABI: {bundle} import {reference} has {len(matches)} matches')
        address = matches[0]
        if 'data_address' in rule:
            address += rule['data_address']
            page, add = struct.unpack('<2I', self.image.read(address, 8))
            return adrp_target(address, page) + (add >> 10 & 4095)
        return address

    @cached_property
    def ranging_result(self):
        return ranging_result_contract(self.image, self.exports)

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
