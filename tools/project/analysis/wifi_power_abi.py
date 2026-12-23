"""Recover the Darwin 21 WLAN power-report layout from its native monitor."""
import struct

from project.analysis.native_abi import branch_target, match_instructions
from project.analysis.pmgr_abi import resolve


# Channels in their Legacy record order. Each slot is a 32-bit value.
LEGACY_CHANNELS = (
    (4, 'PMAssDur|PMUnaDur|BcnLasdr|BcnMindr|BcnMaxdr|BcnAvgdr|BcnClCnt|'
        'FrtsTime|FrtsDura|Conn  Ct|Conn Dur|PwrTxDur'),
    (52, 'PwrRxDur'),
    (56, 'UsrSc Ct|UsrScDur|AscSc Ct|AscScDur|RomSc Ct|RomScDur|'
         'PNBSc Ct|PNBScDur|PNSSc Ct|PNSScDur|OtrSc Ct|OtrScDur'),
    (132, 'AwRTxDur|AwRRxDur|AwAw Dur|AwPscDur|PD3Su Ct|PD0ResCt|PPERAsCt|PPERDaCt|'
          'P ActDur|PD3SuDur|PPERSDur|PL0   Ct|PL0  Dur|PL1   Ct|PL1  Dur|PL11  Ct|'
          'PL11 Dur|PL12  Ct|PL12 Dur|PL2   Ct|PL2  Dur|DS    Ct|DS   Dur|'
          'LTR   Ct|LTR  Dur|LTRS  Ct|LTRS Dur'),
    (328, 'MIMOMiId|MIMOSiId|MIMOSiRx|MIMOMiRx|MIMO1Cha|MIMO2Cha|MIMO3Cha'),
)


def write_power_statistics_header(layout, path):
    defines = []
    for name, value in layout.items():
        if name == 'field_ranges':
            value = ', '.join(f'{{{source}, {target}, {length}}}' for source, target, length in value)
        defines.append(f'#define N51_WLAN_POWER_{name.upper()} {value}\n')
    path.write_text(''.join(defines))


def _monitor_channels(image, entry, reporter):
    channels, constants = {}, {}
    load = None
    for index, (word,) in enumerate(struct.iter_unpack('<I', image.read(entry, 0x1400))):
        if word == 0xd65f03c0:
            return channels
        register = word & 31
        opcode = word & 0xff800000
        if word & 0xffc003ff in (0xb9400262, 0xb9800262):
            load = ((word >> 10 & 4095) * 4, opcode == 0xb9800000)
        elif register in (1, 8, 21, 22) and opcode in (0xd2800000, 0xf2800000):
            shift = (word >> 21 & 3) * 16
            value = (word >> 5 & 65535) << shift
            if opcode == 0xd2800000:
                constants[register] = value
            elif register in constants:
                constants[register] = constants[register] & ~(65535 << shift) | value
        elif word == 0xb203c3e1:
            constants[1] = int.from_bytes(b'        ', 'big')
        elif word & 0xffc0001f == 0x91000001 and (base := word >> 5 & 31) in constants:
            # Some scan and MIMO IDs add a suffix to an already formed ID.
            constants[1] = constants[base] + (word >> 10 & 4095)
        elif word & 0xfc000000 == 0x94000000:
            pc = entry + index * 4
            if load is not None and 1 in constants and resolve(image, branch_target(pc, word)) == reporter:
                identifier = constants[1].to_bytes(8, 'big').decode('ascii')
                channels[identifier] = load
            load = None
            constants.pop(1, None)
            constants.pop(8, None)
    raise ValueError('Wi-Fi power ABI: native monitor extent differs')


def power_statistics_21(image, exports):
    def text(bundle):
        pc, size = image.section(bundle, b'__TEXT_EXEC', b'__text')
        return [(pc, image.read(pc, size))]

    def call(pc):
        return resolve(image, branch_target(pc, image.word(pc)))

    family = text('com.apple.iokit.IO80211Family')
    comparison = ('52800002/ffe0001f 94000000/fc000000 34000000/ff00001f '
                  'f9400000/ffc0001f b4000000/ff00001f')
    callers = [
        pc + 8 for pc in match_instructions(
            family, '910003e1 aa1303e0 ' + comparison + ' aa1303e1 94000000/fc000000')
        if call(pc + 12) == exports['_memcmp']
    ]
    callers += [
        pc + 4 for pc in match_instructions(
            family, '910003e1 ' + comparison + ' 910003e1/ffc003ff 94000000/fc000000')
        if call(pc + 8) == exports['_memcmp']
    ]
    (size, monitor), = {(image.word(pc) >> 5 & 65535, call(pc + 24)) for pc in callers}
    if len(callers) != 2:
        raise ValueError('Wi-Fi power ABI: both native 472-byte consumers are required')

    wrapper, = [pc for pc in match_instructions(
        family, 'a9be4ff4 a9017bfd 910043fd f9400013/ffc003ff b4000013/ff00001f '
        'aa1303e0 aa0203e1 94000000/fc000000 f100027f 1a9f07e0 a9417bfd a8c24ff4 d65f03c0')
        if call(pc + 28) == monitor]

    # Confirm the native Core initializes a full record before requesting
    # firmware data. The zero stores cover the space between x1 and its tail.
    core = text('com.apple.driver.AppleBCMWLANCore')
    zeroes = ('f900003f/ffc003ff 4f00e400 ' +
              ' '.join(f'{0xad000020 | (offset // 16 << 15):08x}'
                       for offset in range(size - 40, 0, -32)) + ' 3d800020 b9400057')
    producer, = match_instructions(core, zeroes)
    if (image.word(producer) >> 10 & 4095) * 8 + 8 != size:
        raise ValueError('Wi-Fi power ABI: producer and monitor record sizes differ')

    channels = _monitor_channels(image, monitor, exports['__ZN16IOSimpleReporter8setValueEyx'])
    ranges = []
    for legacy, names in LEGACY_CHANNELS:
        names = names.split('|')
        offsets = []
        for name in names:
            offset, signed = channels[name]
            if signed != name.startswith(('PM', 'Bcn', 'MIMO')):
                raise ValueError(f'Wi-Fi power ABI: {name} changed signedness')
            offsets.append(offset)
        if offsets != list(range(offsets[0], offsets[0] + 4 * len(names), 4)):
            raise ValueError('Wi-Fi power ABI: native legacy-channel range differs')
        ranges.append((legacy, offsets[0], 4 * len(names)))
    return wrapper, {'bytes': size, 'field_ranges': ranges}
