"""Split-cache BBU dispatch and local C++ symbols for 20H392 and 21H16."""
from copy import copy
import mmap
from pathlib import Path
import struct

from project.build.cellular import (BBU, MCOMMAND, RADIO, Binary, Cave, adrp, branch, calls,
                                    factory, frame, imm, instance_size, lea, loader, movw, personality,
                                    programmer_progress, words)

PRODUCT = '_TelephonyRadiosGetProduct'


def local_symbols(cache, image):
    # dyld_cache_local_symbols_entry_64.dylibOffset is relative to sharedRegionStart.
    path = Path(cache.file.name + '.symbols')
    with path.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        base, = struct.unpack_from('<Q', data, 72)
        nlist, _, strings, _, entries, count = struct.unpack_from('<6I', data, base)
        region, = struct.unpack_from('<Q', cache.data, 0xe0)
        rows = struct.iter_unpack('<QII', data[base + entries:base + entries + 16 * count])
        index, size = next((i, n) for addr, i, n in rows if region + addr == cache.images[image])
        start = base + nlist + index * 16
        result = {}
        for offset, _, _, _, value in struct.iter_unpack('<IBBHQ', data[start:start + 16 * size]):
            at = base + strings + offset
            result[data[at:data.find(b'\0', at)].decode()] = value
        return result


def selector(bb, cave, function, value):
    # The displaced BL selects an updater enum, not the radio. Leave the
    # original selector and its return value intact for all other radios.
    site, native = calls(bb.code(function))[0]
    start = cave.pc
    cave.unwind.add(start, frame(bb.unwind.encoding(function)))
    cave.emit(branch(start, bb.eur4_selector, True))
    cave.emit(words(0x7100041f, 0x54000060))
    cave.emit(branch(cave.pc, native, True))
    cave.emit(branch(cave.pc, site + 4))
    if value is None:
        code = bb.code(function)
        add = next(imm(arg) for i, (_, op, arg) in enumerate(code)
                   if op == 'b' and code[i - 3][2] == 'w1, #1')
        programmer_progress(cave, 19, add)
        pop = next(pc for pc, op, arg in code if op == 'ldp' and arg.startswith('x29, x30'))
        cave.emit(bb.read(pop, 8) + words(0xd65f03c0))
    else:
        cave.emit(words(movw(0, value)))
        cave.emit(branch(cave.pc, site + 4))
    return site, branch(site, start)


def generate(cache, donor, bb, cc):
    from project.build.eur4 import update_sources

    bb.symbols.update(local_symbols(cache, BBU))
    drivers = Binary(cache.image(MCOMMAND))
    drivers.symbols.update(local_symbols(cache, MCOMMAND))
    bb.eur4_selector = cc.stubs[RADIO]
    support, base, protocol = (Cave.header(image) for image in (cc, bb, drivers))
    site, jump, _ = personality(cc, drivers, support, bb.eur4_selector)
    yield site, jump
    for prefix, value in (('__ZN16BBUCommunication6createE', 0),
                          ('__ZN28BBUPersonalizationParameters6createE', 0),
                          ('__ZN9BBULoader19addProgressBarTimesE', 0),
                          ('__ZN13BBUProgrammer19addProgressBarTimesE', None)):
        yield selector(bb, base, bb.function(prefix), value)
    for prefix, cls, args in (('__ZN14BBUInitializer6createE', 'BBUEUR5Initializer', (0,)),
                              ('__ZN13BBUProgrammer6createE', 'BBUEUR4Programmer', (0, 1, 2)),
                              ('__ZN9BBULoader6createE', 'BBUEURLoader', (0,))):
        fn = bb.function(prefix)
        ctor, = bb.refs[cls]
        yield factory(bb, base, fn, calls(bb.code(fn))[0][0], instance_size(bb, ctor),
                      ctor, args, selector=True)
    yield from loader(bb, donor, protocol, cache.image('/usr/lib/libETLDLOADDynamic.dylib').exports())
    sources = [bb.function('__ZN15BBUUpdateSource' + suffix) for suffix in ('17createFromZipFile', '16createFromFolder')]
    sites = {fn: calls(bb.code(fn))[0][0] for fn in sources}
    yield from update_sources(cache, donor, bb, protocol, sites, split_selectors=True)
    for cave in (base, support, protocol):
        yield from cave.finish()


def products17(util, cave):
    # 21H16's last failed model comparison leaves the parsed model in x13.
    # Keep the hardware config already stored by DetermineRadio. Rejoin its
    # radio 1 / Qualcomm vendor 1 arm with the 16H88 N51/N53 product numbers.
    fn = util.function('__TelephonyRadiosDetermineRadio')
    code = util.code(fn)
    product = util.symbols['_sTelephonyProduct']
    offset = product & 4095
    unknown = next(pc - 4 for pc, op, arg in code
                   if op == 'str' and arg == f'wzr, [x9, #{offset:#x}]')
    common = next(pc - 8 for pc, op, arg in code if op == 'mov' and arg == 'w9, #1')
    start = cave.pc
    cave.unwind.add(start, frame(util.unwind.encoding(fn)))
    cave.emit(words(0xf94001aa))  # ldr x10, [x13]
    for model, number in ((51, 15), (53, 16)):
        # TelephonyUtilParseHardwareModel stores uint32 number, then 'N\0\0\0'.
        cave.emit(words(movw(11, model), 0xf2c009cb, 0xeb0b015f, 0x54000061, movw(9, number)))
        cave.emit(branch(cave.pc, common))
    cave.emit(adrp(9, cave.pc, product))
    cave.emit(branch(cave.pc, unknown + 4))
    return unknown, branch(unknown, start)


def capabilities17(cap, cave):
    # Replace only the computation inside each lazy initializer. The guard,
    # cache store and release remain in the stock getter. Some helpers return
    # w0, while inlined switches put the value directly in w8/x8.
    for name, value, reg in (
            ('2ct18getRadioModuleType', 2, 0),           # kWithBaseband
            ('2ct23getBasebandBootStrategy', 1, 0),     # kAlwaysOn
            ('2ct23getCarrierBundleBaseDir', 0, 0),     # iPhone
            ('2ct24supportedPDPContextCount', 5, 0),
            ('2ct28getSignalStrengthPersonality', 1, 8),  # kMav7
            ('5radio6chipID', 0xabcd77, 0),
            ('3ipc12typeInternal', 0xd, 8),             # router, HSIC, UART
            ('3ipc16QMIInstanceCount', 6, 8),
            ('3ipc21supportsUnifiedQMuxV2', 0, 8)):
        fn = cap.function('__ZN12capabilities' + name + 'Ev')
        code = cap.code(fn)
        site, native = calls(code)[1]
        store = next(code[i - 2][0] for i, (pc, op, _) in enumerate(code)
                     if pc > site and op in ('str', 'strb'))
        start = cave.pc
        cave.unwind.add(start, frame(cap.unwind.encoding(site)))
        cave.emit(branch(start, cap.stubs[PRODUCT], True))
        cave.emit(words(0x51003c08, 0x7100051f, 0x54000069))  # product - 15 <= 1
        cave.emit(branch(cave.pc, native, True))
        cave.emit(branch(cave.pc, site + 4))
        cave.emit(words(movw(reg, value & 0xffff)))
        if value >> 16:
            cave.emit(words(0x72a00000 | (value >> 16) << 5 | reg))
        cave.emit(branch(cave.pc, store))
        yield site, branch(site, start)

    # Radio 1 has empty firmware strings in 21H16. ABM and BBU append
    # firmwarePathSuffix to the personalized directory returned by the OS.
    # Construct each donor string with the getter's own libc++ constructor.
    for name, value in (('13sFirmwarePath', b'/usr/local/standalone/firmware/Baseband/Mav7Mav8'),
                        ('15sFirmwarePrefix', b'Mav7Mav8-'),
                        ('19sFirmwarePathSuffix', b'/Mav7Mav8')):
        code = cap.code(cap.function('__ZN12capabilities5radioL' + name + 'Ev'))
        call, ctor = calls(code)[0]
        site = call - 12  # adrp x1, empty string
        empty = next(imm(arg) for pc, _, arg in code if pc == site)
        pop = next(pc for pc, op, arg in code if op == 'ldp' and arg.startswith('x29, x30'))
        literal = cave.emit(value + b'\0')
        cave.align()
        start = cave.pc
        cave.unwind.add(start, frame(cap.unwind.encoding(site)))
        cave.emit(branch(start, cap.stubs[PRODUCT], True))
        cave.emit(words(0x51003c08, 0x7100051f, 0x54000069))
        cave.emit(adrp(1, cave.pc, empty))
        cave.emit(branch(cave.pc, site + 4))
        cave.emit(lea(1, cave.pc, literal))
        cave.emit(words(cap.word(call - 4)))  # mov x0, x19
        cave.emit(branch(cave.pc, ctor, True))
        cave.emit(branch(cave.pc, pop))
        yield site, branch(site, start)


def generate17(cache, donor, bb, cc):
    from project.build.eur4 import update_sources

    util = Binary(cache.image('/usr/lib/libTelephonyUtilDynamic.dylib'))
    cap = Binary(cache.image('/usr/lib/libTelephonyCapabilities.dylib'))
    for binary in (bb, util, cap):
        binary.symbols.update(local_symbols(cache, binary.image.name))
    # The single compact-unwind page in TelephonyCapabilities has no slack.
    # WirelessInsights has the same C++ personality and is in BL range.
    host = Binary(cache.image('/System/Library/PrivateFrameworks/WirelessInsights.framework/WirelessInsights'))
    models, capabilities, base, protocol = map(Cave.header, (util, host, bb, cc))
    yield products17(util, models)
    yield from capabilities17(cap, capabilities)

    # Radio 1 is also returned for J128 in 21H16. Only products 15/16
    # need EUR4. Vendor 1 already selects BBUEURInitializer, EUR4 parameters
    # and the native 1000 ms loader progress item.
    bb.eur4_selector = base.pc
    base.unwind.add(base.pc, 0x04000000)
    base.emit(words(0xa9bf7bfd, 0x910003fd))
    base.emit(branch(base.pc, bb.stubs[PRODUCT], True))
    base.emit(words(0x51003c08, 0x7100051f, 0x1a9f87e0, 0xa8c17bfd, 0xd65f03c0))

    fn = bb.function('__ZN13BBUProgrammer19addProgressBarTimesE')
    site, native = calls(bb.code(fn))[0]
    start = base.pc
    base.unwind.add(start, frame(bb.unwind.encoding(fn)))
    base.emit(branch(start, bb.eur4_selector, True))
    base.emit(words(0x7100041f, 0x54000060))
    base.emit(branch(base.pc, native, True))
    base.emit(branch(base.pc, site + 4))
    programmer_progress(base, 19, bb.function('__ZN11BBUFeedback18addProgressBarItemE'))
    # The first epilogue tail-calls EUR20. Use the three LDPs ending in RET.
    pop = next(pc - 12 for pc, op, _ in bb.code(fn) if op == 'ret')
    base.emit(branch(base.pc, pop))
    yield site, branch(site, start)

    for prefix, cls, args in (('__ZN13BBUProgrammer6createE', 'BBUEUR4Programmer', (0, 1, 2)),
                              ('__ZN9BBULoader6createE', 'BBUEURLoader', (0,))):
        fn = bb.function(prefix)
        ctor, = bb.refs[cls]
        yield factory(bb, base, fn, calls(bb.code(fn))[0][0], instance_size(bb, ctor),
                      ctor, args, selector=True)
    yield from loader(bb, donor, protocol, cache.image('/usr/lib/libETLDLOADDynamic.dylib').exports())

    # The folder factory first calls the path existence predicate. Both
    # factories call the same updater selector after that check.
    zipfile = bb.function('__ZN15BBUUpdateSource17createFromZipFile')
    folder = bb.function('__ZN15BBUUpdateSource16createFromFolder')
    site, select = calls(bb.code(zipfile))[0]
    sites = {zipfile: site, folder: next(p for p, t in calls(bb.code(folder)) if t == select)}
    # C1 duplicates the folder C2 body in this build. source_abi uses the
    # two base constructors and destructor as its vtable references.
    del bb.refs['BBUEUR10UpdateSource'][bb.function('__ZN20BBUEUR10UpdateSourceC1ERN')]
    bb.stubs['__Z45TelephonyCapabilitiesRadioMiscGetFirmwarePathv'] = (
        bb.stubs['__ZN12capabilities5radio24personalizedFirmwarePathEv'])
    # BBU now has two unwind personalities. EUR4 landing pads use slot 1
    # (__gxx_personality_v0). Expose just that slot to eur4.padding's
    # single-personality lookup, leaving the actual BBU table intact.
    cpp = copy(bb)
    cpp.unwind = copy(bb.unwind)
    raw = bb.unwind.raw
    cpp.unwind.raw = raw[:16] + words(1) + raw[20:]
    yield from update_sources(cache, donor, cpp, protocol, sites, split_selectors=True)
    for cave in (models, capabilities, base, protocol):
        yield from cave.finish()
