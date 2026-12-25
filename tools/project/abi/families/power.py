"""Target kernelcache ABI for power drivers."""
from __future__ import annotations

from copy import copy
import hashlib
import json
from pathlib import Path
import struct

from project.abi.core import (
    ProviderContext, adrp_target, branch_target, calls,
    canonical_mov, canonical_moves, constructor, match_instructions, resolve, words,
)
from project.abi.cxx import arm_function_bindings, bind_overrides, bind_tail_slots, mangle_method


def require(ok, message):
    if not ok:
        raise ValueError("ApplePMGR ABI: " + message)


def shape(image, address, pure):
    first, second = struct.unpack("<2I", image.read(address, 8))
    if address == pure:
        return "pure"
    if first == 0xd65f03c0:
        return "ret"
    if second == 0xd65f03c0:
        if first in (0x52800000, 0xd2800000):
            return "zero"
        if first == 0x9e6703e0:  # fmov d0, xzr
            return "fpzero"
    return "body"


# 16H88 ApplePMGR's first 72 added methods, through the CPU statistics hooks.
# These distinguish pure, empty, integer/FP zero, and actual implementations.
PREFIX = (
    "pure pure body body body body body body body body ret body ret ret ret body body ret "
    "body body body body zero zero body ret ret fpzero fpzero body pure body pure ret "
    "body body body body body body ret ret ret ret ret ret body ret ret ret ret pure pure pure "
    "zero ret body body zero ret body body zero zero body body ret ret zero body ret zero"
).split()


def structors(image, executable, vtable):
    found = []
    for start, length in executable:
        for position in range(start + 12, start + length - 20, 4):
            call, page, add, store, restore, ret = struct.unpack("<6I", image.read(position - 4, 24))
            if (call & 0xfc000000 != 0x94000000 or page & 0x9f00001f != 0x90000008
                    or add & 0xffc003ff != 0x91000108 or store != 0xf9000008):
                continue
            if adrp_target(position, page) + (add >> 10 & 4095) != vtable + 16:
                continue
            begin = position - 12
            if (image.word(begin) == 0xa9bf7bfd and image.word(begin + 4) == 0x910003fd
                    and restore == 0xa8c17bfd and ret == 0xd65f03c0):
                found.append((begin, position + 20))
            # ApplePMGR's constructor also copies its native feature/register
            # defaults. Keep that whole constructor, including those copies.
            begin = position - 20
            # A large parent forms the address of its last fields in x20
            # before calling IOPMGR::IOPMGR (movz/movk/add).
            low, high, add = struct.unpack("<3I", image.read(position - 16, 12))
            if (low & 0xffe0001f == 0x52800008 and high & 0xffe0001f == 0x72a00008
                    and add == 0x8b080014):
                begin -= 12
            prologue = (0xa9be4ff4, 0xa9017bfd, 0x910043fd, 0xaa0003f3)
            epilogue = (0xa9417bfd, 0xa8c24ff4)
            # When x21 addresses the additional state block, the ctor saves
            # one more pair around the same IOPMGR constructor call.
            if position >= start + 40 and image.word(position - 8) & 0xffc003ff == 0x91000015:
                begin = position - 40
                prologue = (0xa9bd57f6, 0xa9014ff4, 0xa9027bfd, 0x910083fd, 0xaa0003f3)
                epilogue = (0xa9427bfd, 0xa9414ff4, 0xa8c357f6)
            if image.read(begin, 4 * len(prologue)) == struct.pack(f"<{len(prologue)}I", *prologue):
                for end in range(position + 12, min(start + length, position + 2048), 4):
                    if image.word(end) == 0xd65f03c0:
                        require(image.read(end - 4 * len(epilogue), 4 * len(epilogue)) == struct.pack(f"<{len(epilogue)}I", *epilogue),
                                "stateful constructor epilogue differs")
                        found.append((begin, end + 4))
                        break
    require(len(found) == 1, "abstract constructor is absent or ambiguous")
    constructor, destructor = found[0]
    require(image.word(destructor) & 0xfc000000 == 0x14000000, "abstract destructor is not a tail call")
    return constructor, destructor


def pmgr(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    abi = ctx.abi
    classes = ctx.classes
    base, service = classes["ApplePMGR"], classes["IOService"]
    require(base["super"] in ("IOService", "IOPMGR"), "unexpected parent class")
    parent = classes[base["super"]]
    io_pmgr = parent["name"] == "IOPMGR"
    image = copy(ctx.image)
    image.function_starts = sorted({a for c in classes.values() for a in c["slots"] if a})
    inherited = len(parent["slots"])
    tail = base["slots"][inherited:]
    require(len(tail) >= 79 and tail[0] == tail[1], "incomplete native interface")
    prefix = PREFIX.copy()
    if io_pmgr:
        if shape(image, tail[10], tail[0]) == "body":
            prefix[10] = "body"
        prefix.insert(22, "body")
    extra_empty_hook = io_pmgr and shape(image, tail[11], tail[0]) == "ret"
    if extra_empty_hook:
        # The extra empty hook precedes the ISP and CPU callbacks. Later
        # additions lie beyond the last sequentially matched N51 override.
        prefix.insert(11, "ret")
        perf_hooks, = (i for i in range(len(prefix) - 2) if prefix[i:i + 3] == ["pure"] * 3)
        prefix = prefix[:perf_hooks + 3]
    require([shape(image, a, tail[0]) for a in tail[:len(prefix)]] == prefix,
            "native virtual prefix differs from the recovered contract")
    sibling = classes["AppleT7000PMGR"]["slots"][inherited:]
    # Recover two common mapping helpers from the native hardware subclass.
    mapping = calls(image, sibling[0])
    # The last helper is a tail branch, unlike its preceding BL.
    require(len(mapping) == 2 and mapping[0][2].get(1) == 0 and mapping[0][2].get(2) == 0
            and mapping[1][1] == mapping[0][1] and mapping[1][2].get(2) == 1,
            "register-map setter call does not match")
    map_helper = mapping[0][1]
    cpu_map = mapping[1][2][1]
    offsets = calls(image, sibling[1])
    require(offsets and all(c[1] == offsets[0][1] for c in offsets), "offset-map setter differs")
    clock_map, = [args[1] for _, _, args in offsets if args.get(3) == 0x30000]
    # Native A8 and N51 both perform the two retention writes, base init,
    # and shared 64-bit CPU bank setup in this order.
    hardware = calls(image, sibling[8])
    require(len(hardware) == 10, "hardware-init helper call graph differs")
    order = [c[1] for c in hardware]
    read32, write32, init_hw, read64, write64 = order[0], order[1], order[4], order[5], order[7]
    require(order == [read32, write32, read32, write32, init_hw, read64, read64, write64, read64, write64],
            "hardware-init helper ordering differs")
    require(init_hw == tail[8], "hardware init does not delegate to its native base")
    # The 32-bit default-map wrapper must dispatch to the selected base's
    # readReg32/writeReg32 virtuals. Recover their indices from its LDR.
    def register_virtual(address, register):
        code = words(image, address)
        ldr = [w for _, w in code if w & 0xffc003ff == (0xf9400100 | register)]
        require(len(ldr) == 1, "default-map register wrapper is ambiguous")
        index = ldr[0] >> 10 & 4095
        require(inherited <= index < len(base["slots"]), "register dispatch lies outside base interface")
        return index
    read_index = register_virtual(read32, 4 if io_pmgr else 3)
    write_index = register_virtual(write32, 5 if io_pmgr else 4)
    require(write_index == read_index + 1, "read/write register virtuals are not adjacent")
    # Select the feature controlling the shared voltage transition path from
    # a native initDriver call followed by CBZ / MOV #1 / STRB, not a feature ID pin.
    driver_words = dict(words(image, sibling[2]))
    features = []
    for position, target, registers in calls(image, sibling[2]):
        following = [driver_words.get(position + n * 4, 0) for n in (1, 2, 3, 4)]
        direct = canonical_mov(following[1]) == 0x52800028 and following[2] & 0xffc0001f == 0x39000008
        indexed = (following[1] & 0xffe0001f == 0x52800008 and canonical_mov(following[2]) == 0x52800029
                   and following[3] == 0x38286a69)
        if following[0] & 0x7f00001f == 0x34000000 and (direct or indexed) and registers.get(1) is not None:
            features.append((target, registers[1]))
    require(len(features) == 1, "voltage-transition feature is absent or ambiguous")
    get_feature, voltage_feature = features[0]
    # Recover the provider clock getter from the native initDriver's final
    # virtual call. Its index comes from the selected provider, not this tool.
    clock_indices = []
    for p, w in driver_words.items():
        if (w == 0xf9400008 and driver_words.get(p + 4, 0) & 0xffc003ff == 0xf9400108
                and driver_words.get(p + 8) == 0x52800001 and driver_words.get(p + 12) == 0xd63f0100):
            clock_indices.append(driver_words[p + 4] >> 10 & 4095)
    require(len(clock_indices) == 1, "provider clock call is absent or ambiguous")
    device = classes["AppleARMIODevice"]
    require(len(service["slots"]) <= clock_indices[0] < len(device["slots"]), "provider clock index lies outside interface")
    get_clock = device["slots"][clock_indices[0]]
    # A8 and A7 share the CPU domain and CPU bank pending-bit convention.
    # An extra ApplePMGR method precedes the ISP clock hook on IOPMGR.
    clock_shift = int(io_pmgr) + int(extra_empty_hook)
    pending_slot = 52 + clock_shift
    pending = calls(image, sibling[pending_slot])
    require(any(c[1] == read64 and c[2].get(1) == cpu_map and c[2].get(2) == 32 for c in pending),
            "CPU pending-state register contract differs")
    comparisons = [w >> 10 & 4095 for _, w in words(image, sibling[pending_slot]) if w & 0xffc003ff == 0x7100003f]
    require(comparisons, "CPU domain comparison is missing")
    cpu_domain = comparisons[0]
    if extra_empty_hook:
        # The T7000 estimate starts by converting x1 and computing the
        # voltage product. The wait loop reads the CPU bank and tests bit 31.
        estimate = bytes.fromhex("2200239e4008201e2208211e4108211e")
        power, = [i for i, pc in enumerate(sibling[:len(tail)]) if image.read(pc, len(estimate)) == estimate]
        wait, = [i for i, pc in enumerate(sibling[:len(tail)]) if image.word(tail[i]) == 0xd65f03c0
                 and image.word(pc) == 0xa9be4ff4 and
                 any(w & 0xfff8001f == 0x37f80000 for _, w in words(image, pc))]
    else:
        logical = list(range(len(tail)))
        conversion = bytes.fromhex("68298bd2c810a7f2c8bad8f2a88de6f2287cc89b00fd4bd3c0035fd6")
        if image.read(tail[72 + clock_shift], len(conversion)) == conversion:
            logical.remove(72 + clock_shift)
        # 18H17 adds one method after the conversion and five before the wait hooks.
        power, wait = (logical[75], logical[83]) if io_pmgr else (logical[73], logical[76])
    require(shape(image, tail[power], tail[0]) == "zero" and shape(image, tail[wait], tail[0]) == "ret",
            "power/wait base hooks differ")
    wait_calls = calls(image, sibling[wait])
    require(len(wait_calls) == 1 and wait_calls[0][1] == read64
            and wait_calls[0][2].get(1) == cpu_map and wait_calls[0][2].get(2) == 32,
            "CPU performance wait callback differs")
    # Only methods reconstructed for N51 receive semantic declarations here.
    # Other declarations are opaque links to native functions, never stubs.
    declarations = {
        0: ("void initRegisterMappings()", "initRegisterMappings", "v"),
        1: ("void initRegisterOffsets()", "initRegisterOffsets", "v"),
        2: ("void initDriver(IOService *)", "initDriver", "P9IOService"),
        8: ("void initHardware()", "initHardware", "v"),
        22 + clock_shift: ("UInt32 getISPRefClockFrequency(UInt32, UInt32, UInt32)", "getISPRefClockFrequency", "jjj"),
        30 + clock_shift: ("void enablePowerGating(bool)", "enablePowerGating", "b"),
        32 + clock_shift: ("void enableCPUVoltageManagement(bool)", "enableCPUVoltageManagement", "b"),
        34 + clock_shift: ("void enableTVM(UInt32, bool, bool)", "enableTVM", "jbb"),
        51 + clock_shift: ("void setPerfState(UInt32, UInt32, bool)", "setPerfState", "jjb"),
        pending_slot: ("bool perfStateChangePending(UInt32)", "perfStateChangePending", "j"),
        53 + clock_shift: ("UInt32 getPerfStateTableIndex(UInt32, UInt32)", "getPerfStateTableIndex", "jj"),
        power: ("UInt64 estimatePower(UInt64, float, float)", "estimatePower", "yff"),
        wait: ("void waitCPUPerfStateChange()", "waitCPUPerfStateChange", "v"),
    }
    symbols, virtual_lines = {}, []
    for i, address in enumerate(tail):
        declaration, name, parameters = declarations.get(i, (f"void retainedNativeMethod_{i}()", f"retainedNativeMethod_{i}", "v"))
        virtual_lines.append("    virtual " + declaration + ";")
        symbols[mangle_method("ApplePMGR", name, "E" + parameters)] = address
    # Inherited IOService overrides retain their original ApplePMGR bodies.
    overrides = {
        "4initEP12OSDictionary": "4initEP12OSDictionary",
        "5startEP9IOService": "5startEPS_", "4stopEP9IOService": "4stopEPS_",
        "15configureReportEP19IOReportChannelListjPvS2_": "15configureReportEP19IOReportChannelListjPvS2_",
        "12updateReportEP19IOReportChannelListjPvS2_": "12updateReportEP19IOReportChannelListjPvS2_",
        "20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_": "20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_",
    }
    for child_name, parent_name in overrides.items():
        address = abi["symbols"]["__ZN9IOService" + parent_name]
        indices = [i for i, v in enumerate(service["slots"]) if v == address]
        require(len(indices) == 1, "IOService override index is ambiguous")
        symbols["__ZN9ApplePMGR" + child_name] = base["slots"][indices[0]]
    if io_pmgr:
        # IOPMGR.h declares the CPU power hooks in this order. The two-argument
        # enableCPUCore remains inherited. Every other entry comes from ApplePMGR.
        hooks = [
            ("enableCPUCore", "unsigned int", "j"), ("disableCPUCore", "unsigned int", "j"),
            ("enableCPUCluster", "unsigned int", "j"), ("disableCPUCluster", "unsigned int", "j"),
            ("initCPUIdle", "ml_processor_info_t *", "P17ml_processor_info"),
            ("enterCPUIdle", "UInt64 *", "Py"), ("exitCPUIdle", "UInt64 *", "Py"),
            ("updateCPUIdle", "UInt64 *", "Py"),
        ]
        for (name, arg, encoding), address in zip(hooks, base["slots"][inherited - len(hooks):inherited], strict=True):
            virtual_lines.append(f"    void {name}({arg}) override;")
            symbols[mangle_method("ApplePMGR", name, "E" + encoding)] = address
        virtual_lines.append("    IOReturn setProperties(OSObject *) override;")
        slot = service['slots'].index(abi['symbols']['__ZN15IORegistryEntry13setPropertiesEP8OSObject'])
        symbols['__ZN9ApplePMGR13setPropertiesEP8OSObject'] = base['slots'][slot]
    for hook in ("powerStateWillChangeTo", "powerStateDidChangeTo"):
        name = f"{len(hook)}{hook}"
        slot = service["slots"].index(abi["symbols"][f"__ZN9IOService{name}EmmPS_"])
        if base["slots"][slot] != parent["slots"][slot]:
            virtual_lines.append(f"    IOReturn {hook}(IOPMPowerFlags, unsigned long, IOService *) override;")
            symbols[f"__ZN9ApplePMGR{name}EmmP9IOService"] = base["slots"][slot]
    executable, _ = image.regions("com.apple.driver.ApplePMGR")
    constructor, destructor = structors(image, executable, abi["symbols"]["__ZTV9ApplePMGR"])
    symbols.update({"__ZN9ApplePMGRC2EPK11OSMetaClass": constructor, "__ZN9ApplePMGRD2Ev": destructor})
    for name, address in {"map_registers": map_helper, "map_offsets": offsets[0][1],
                          "read32": read32, "write32": write32, "read64": read64,
                          "read_mapped32": base["slots"][read_index],
                          "write64": write64, "feature": get_feature, "clock": get_clock}.items():
        symbols["_n51_pmgr_" + name] = address
    directory.mkdir(parents=True, exist_ok=True)
    preamble = f'''/* Generated native declarations. Opaque retained methods only link to stock code. */
#pragma once
#include <IOKit/{parent['name']}.h>
#define NATIVE_PMGR_INDEXED_IO {int(io_pmgr)}
#define NATIVE_PMGR_CPU_MAP {cpu_map}
#define NATIVE_PMGR_CLOCK_MAP {clock_map}
#define NATIVE_PMGR_CPU_DOMAIN {cpu_domain}
#define NATIVE_PMGR_VOLTAGE_FEATURE {voltage_feature}
static_assert(sizeof(IOService) == {service['instance_size']}, "selected IOService layout differs");
class ApplePMGR : public {parent['name']} {{
    OSDeclareAbstractStructors(ApplePMGR)
    UInt8 nativeState[{base['instance_size']} - sizeof({parent['name']})];
public:
    bool init(OSDictionary *) override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *) override;
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *) override;
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
'''
    (directory / "NativePMGR.h").write_text(preamble + "\n".join(virtual_lines) +
        f'\n}};\nstatic_assert(sizeof(ApplePMGR) == {base["instance_size"]}, "selected ApplePMGR layout differs");\n')
    record = {"provider_sha256": hashlib.sha256(image.data).hexdigest(),
              "instance_size": base["instance_size"],
              "classes": {"IOService": {"virtual_count": len(service["slots"])},
                          "ApplePMGR": {"virtual_count": len(base["slots"])}},
              "parent": parent["name"],
              "cpu_map": cpu_map, "clock_map": clock_map, "cpu_domain": cpu_domain, "voltage_feature": voltage_feature,
              "symbols": {name: hex(address) for name, address in symbols.items()}}
    (directory / "pmgr-bindings.json").write_text(json.dumps(record, indent=2) + "\n")
    (directory / "pmgr-symbols.txt").write_text("\n".join(f"{address:x},{name}" for name, address in symbols.items()) + "\n")
    return {**record, 'bindings': symbols}


def soc_tuner(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    abi = ctx.abi
    classes = ctx.classes
    base = classes["AppleSOCTuner"]
    inherited = classes[base["super"]]
    tail = base["slots"][len(inherited["slots"]):]
    native = ctx.image
    extra_hooks = len(tail) == 7
    if len(tail) != 5 and not (extra_hooks and all(native.word(pc) == 0xd65f03c0
                                                   for pc in tail[4:-1])):
        raise ValueError("selected AppleSOCTuner private hook layout differs")
    if native.read(tail[-1], 8) != struct.pack("<2I", 0x2a0103e0, 0xd65f03c0):
        raise ValueError("selected AppleSOCTuner MCC name getter differs")
    identifier = "com.apple.driver.AppleT7000SOCTuner"
    executable, stubs = native.regions(identifier)
    inside = lambda address, ranges: any(start <= address < start + size for start, size in ranges)
    candidates = [c for c in classes.values() if c["super"] == "AppleSOCTuner"
                  and c["slots"][len(inherited["slots"]) + 1] != tail[1]]
    recovered = []
    for candidate in candidates:
        address = candidate["slots"][len(inherited["slots"]) + 1]
        if not inside(address, executable):
            continue
        calls = []
        for position in range(address, address + 4096, 4):
            word = native.word(position)
            if word == 0xd65f03c0:
                break
            if word & 0xfc000000 == 0x94000000:
                target = branch_target(position, word)
                if inside(target, executable) and not inside(target, stubs):
                    calls.append(target)
        helpers = list(dict.fromkeys(calls))
        if len(helpers) != 4 or [helpers.index(c) for c in calls] != [0, 1, 0, 2, 2, 3]:
            continue
        # Device count must be a field getter. The device-state helper must
        # delegate to its retained provider. No guessed nearest functions.
        if native.word(helpers[0]) & 0xffc003ff != 0xb9400000 or native.word(helpers[0] + 4) != 0xd65f03c0:
            continue
        if native.word(helpers[1]) & 0xffc003ff != 0xf9400000 or native.word(helpers[1] + 4) & 0xfc000000 != 0x14000000:
            continue
        recovered.append(helpers)
    if not recovered or any(value != recovered[0] for value in recovered):
        raise ValueError("stock SoC tuner helper call graph is absent or ambiguous")
    names = ("device_count", "set_device_state", "set_fb_cache", "set_mcc_config")
    symbols = {"_n51_tuner_" + name: address for name, address in zip(names, recovered[0])}
    if extra_hooks:
        for index, address in enumerate(tail[4:-1]):
            symbols[f"__ZN13AppleSOCTuner11nativeHook{index}Ev"] = address
    # The declaration retains these native IOService overrides. Bind every
    # inherited implementation so the source vtable cannot fall back to the
    # IOService body merely because the provider stripped its method name.
    overrides = (
        ('12updateReportEP19IOReportChannelListjPvS2_', '12updateReportEP19IOReportChannelListjPvS2_'),
        ('15configureReportEP19IOReportChannelListjPvS2_', '15configureReportEP19IOReportChannelListjPvS2_'),
        ('5startEPS_', '5startEP9IOService'),
        ('4stopEPS_', '4stopEP9IOService'),
        ('20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_', '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'),
        ('7messageEjPS_Pv', '7messageEjP9IOServicePv'),
    )
    pairs = [('__ZN9IOService' + original, '__ZN13AppleSOCTuner' + local) for original, local in overrides]
    symbols.update(bind_overrides(base, inherited, ctx.exports, pairs, validate_against=inherited))
    # Recover the abstract base constructor by its vtable materialization.
    vtable = abi["symbols"]["__ZTV13AppleSOCTuner"] + 16
    constructors = []
    for start, length in executable:
        for position in range(start + 12, start + length - 20, 4):
            words = struct.unpack("<6I", native.read(position - 4, 24))
            call, page, add, store, restore, ret = words
            if (call & 0xfc000000 != 0x94000000 or page & 0x9f00001f != 0x90000008
                    or add & 0xffc003ff != 0x91000108 or store != 0xf9000008
                    or restore != 0xa8c17bfd or ret != 0xd65f03c0):
                continue
            if adrp_target(position, page) + (add >> 10 & 4095) != vtable:
                continue
            begin = position - 12
            if native.word(begin) == 0xa9bf7bfd and native.word(begin + 4) == 0x910003fd:
                constructors.append((begin, position + 20))
    if len(constructors) != 1:
        raise ValueError("AppleSOCTuner abstract constructor could not be recovered uniquely")
    constructor, destructor = constructors[0]
    if native.word(destructor) & 0xfc000000 != 0x14000000:
        raise ValueError("AppleSOCTuner abstract destructor does not match its tail-call contract")
    symbols["__ZN13AppleSOCTunerC2EPK11OSMetaClass"] = constructor
    symbols["__ZN13AppleSOCTunerD2Ev"] = destructor
    directory.mkdir(parents=True, exist_ok=True)
    (directory / "NativePlatformLayout.h").write_text(
        "/* Generated from the selected provider's OSMetaClass. */\n#pragma once\n"
        f"#define NATIVE_TUNER_EXTRA_HOOKS {int(extra_hooks)}\n"
        f"#define NATIVE_IO_SERVICE_SIZE {inherited['instance_size']}\n"
        f"#define NATIVE_APPLE_SOC_TUNER_SIZE {base['instance_size']}\n")
    (directory / "native-symbols.txt").write_text("\n".join(f"{address:x},{name}" for name, address in symbols.items()) + "\n")
    record = {"provider": str(source.resolve()), "provider_sha256": hashlib.sha256(native.data).hexdigest(),
              "super": base["super"], "size": base["instance_size"],
              "classes": {"IOService": {"virtual_count": len(inherited["slots"])},
                          "AppleSOCTuner": {"virtual_count": len(base["slots"])}},
              "evidence": "OSMetaClass size, subclass helper call graph and constructor vtable materialization",
              "symbols": {name: hex(address) for name, address in symbols.items()}}
    (directory / "native-bindings.json").write_text(json.dumps(record, indent=2) + "\n")
    return {**record, 'bindings': symbols}


# Methods appended to the AppleARMFunction primary vtable.
CHARGER_METHODS = [
    ('bool', 'startCharger', 'IOService *', 'EP9IOService'),
    ('IOReturn', 'enableStatusInterrupts', 'bool', 'Eb'),
    ('IOReturn', 'enableErrorInterrupts', 'bool', 'Eb'),
    ('IOReturn', 'unsupportedControl', 'UInt32', 'Ej'),
    ('IOReturn', 'enableEOCInterrupt', 'bool', 'Eb'),
    ('bool', 'registerCallback', 'void (*)(void *, void *, UInt32), void *', 'EPFvPvS0_jES0_'),
    ('OSSet *', 'copyAdapterTypes', 'bool', 'Eb'),
    ('bool', 'externalConnected', '', 'Ev'),
    ('IOReturn', 'getChargerStatus', 'bool *, bool *, bool *, const char **', 'EPbS0_S0_PPKc'),
    ('void', 'nativeSlot26', '', 'Ev'),
    ('IOReturn', 'setInputCurrent', 'UInt32', 'Ej'),
    ('UInt32', 'inputCurrentSetting', 'UInt32, UInt32 *, UInt32 *', 'EjPjS0_'),
    ('UInt32', 'maxInputCurrent', '', 'Ev'),
    ('UInt32', 'rampInputCurrent', 'UInt32, UInt32, UInt32', 'Ejjj'),
    ('IOReturn', 'nativeSlot31', 'UInt32', 'Ej'),
    ('IOReturn', 'setChargeCurrentLimit', 'UInt32, UInt32', 'Ejj'),
    ('IOReturn', 'resetCharger', '', 'Ev'),
    ('IOReturn', 'resetEndOfCharge', 'UInt32', 'Ej'),
    ('IOReturn', 'unsupportedEOC', 'UInt32', 'Ej'),
    ('UInt32', 'getChargeCurrent', '', 'Ev'),
    ('UInt32', 'nativeSlot37', '', 'Ev'),
    ('IOReturn', 'readVBUS', 'SInt32 *', 'EPi'),
    ('IOReturn', 'readChargerTemperature', 'SInt32 *', 'EPi'),
    ('IOReturn', 'readInputVoltage', 'SInt32 *', 'EPi'),
    ('IOReturn', 'readInputCurrent', 'SInt32 *', 'EPi'),
    ('IOReturn', 'readBatteryVoltage', 'SInt32 *', 'EPi'),
    ('void', 'nativeSlot43', 'OSDictionary *', 'EP12OSDictionary'),
    ('void', 'setDebugProperties', 'OSDictionary *', 'EP12OSDictionary'),
    ('OSObject *', 'copyDebugProperty', 'const char *', 'EPKc'),
]


def charger_bindings(image, ctx, directory):
    abi, classes = ctx.abi, ctx.classes
    base = classes['AppleARMFunctionCharger']
    parent = classes[base['super']]
    regions, _ = image.regions('com.apple.driver.AppleARMPMU')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV23AppleARMFunctionCharger'])
    prefix = '__ZN23AppleARMFunctionCharger'
    symbols = {prefix + 'C2EPK11OSMetaClass': c2, prefix + 'D2Ev': d2,
               prefix + '12callFunctionEPvS0_S0_': base['slots'][len(parent['slots']) - 1]}
    # The family stores the value in its state, then sends event 2 through
    # callback(target, this, event). D2207 calls it from resetEndOfCharge.
    start, size = image.section('com.apple.driver.AppleARMPMU', b'__TEXT_EXEC', b'__text')
    code = [(start, canonical_moves(image.read(start, size)))]
    def callbacks(prefix):
        return [pc for args in ('aa0803e1 52800042', '52800042 aa0803e1')
                for pc in match_instructions(code, prefix + args + ' d61f0060 d65f03c0')]

    separate = callbacks(
        'f9400009/ffc003ff b9000121/ffc003ff f9400003/ffc003ff b4000003/ff00001f '
        'aa0003e8 f9400000/ffc003ff ')
    paired = callbacks(
        'a9400c09/ffc07fff b9000121/ffc003ff b4000003/ff00001f '
        'aa0003e8 f9400000/ffc003ff ')
    helper, = separate + paired
    if paired:
        state = ((image.word(helper) >> 15) & 0x7f) * 8
        callback, target = state + 8, ((image.word(helper + 16) >> 10) & 4095) * 8
    else:
        state, callback, target = [((image.word(helper + offset) >> 10) & 4095) * 8
                                   for offset in (0, 8, 20)]
    layout = {name: offset - parent['instance_size'] for name, offset in
              [('chargerState', state), ('callback', callback), ('callbackTarget', target)]}
    state_field = ((image.word(helper + 4) >> 10) & 4095) * 4
    header = '''/* Generated from the selected AppleARMPMU charger provider. */
#pragma once
#include "NativeARMFunction.h"
#include <libkern/c++/OSSet.h>
#include <libkern/c++/OSDictionary.h>
class AppleARMFunctionCharger : public AppleARMFunction {
    OSDeclareAbstractStructors(AppleARMFunctionCharger)
protected:
'''
    header += f'    struct {{ UInt8 prefix[{state_field}]; UInt32 endOfCharge; }} *chargerState;\n'
    header += '''
    void (*callback)(void *, void *, UInt32);
    void *callbackTarget;
public:
    IOReturn callFunction(void *, void *, void *) override;
'''
    pure = abi['symbols']['___cxa_pure_virtual']
    bindings, lines = bind_tail_slots(base['name'], base['slots'], len(parent['slots']), CHARGER_METHODS, pure)
    symbols.update(bindings)
    header += '\n'.join(lines) + '\n'
    header += '''#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
    static void assertNativeLayout() {
'''
    for name, delta in layout.items():
        header += (f'        static_assert(__builtin_offsetof(AppleARMFunctionCharger, {name}) == '
                   f'sizeof(AppleARMFunction) + {delta}, "native {name}");\n')
    header += '''
    }
#pragma clang diagnostic pop
};
'''
    header += (f'static_assert(sizeof(AppleARMFunctionCharger) == sizeof(AppleARMFunction) + '
               f'{base["instance_size"] - parent["instance_size"]}, "native charger layout");\n')
    (directory / 'NativeD2045Charger.h').write_text(header)
    return symbols, {'super': base['super'], 'size': base['instance_size'],
                     'virtual_count': len(base['slots']), 'after_parent': layout,
                     'end_of_charge_in_state': state_field, 'end_of_charge_helper': hex(helper)}


def rtc_bindings(image, ctx, directory):
    abi, classes = ctx.abi, ctx.classes
    service, base = classes['IOService'], classes['AppleARMRTC']
    regions, _ = image.regions('com.apple.driver.AppleARMPlatform')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV11AppleARMRTC'])
    prefix = '__ZN11AppleARMRTC'
    symbols = {prefix + 'C2EPK11OSMetaClass': c2, prefix + 'D2Ev': d2}
    methods = [
        ('__ZN9IOService4initEP12OSDictionary', '4initEP12OSDictionary'),
        ('__ZN9IOService4freeEv', '4freeEv'),
        ('__ZN9IOService5startEPS_', '5startEP9IOService'),
        ('__ZN9IOService4stopEPS_', '4stopEP9IOService'),
        ('__ZN15IORegistryEntry13setPropertiesEP8OSObject', '13setPropertiesEP8OSObject'),
        ('__ZN9IOService20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_',
         '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'),
    ]
    pairs = [(original, prefix + local) for original, local in methods]
    symbols.update(bind_overrides(base, service, abi['symbols'], pairs, validate_against=service))
    tail = [
        ('bool', 'handleStart', 'IOService *', 'EP9IOService'),
        ('bool', 'getCurrentDateTime', 'void *', 'EPv'),
        ('bool', 'setCurrentDateTime', 'const void *', 'EPKv'),
        ('IOReturn', 'setAlarm', 'const void *', 'EPKv'),
        ('void', 'disableAlarm', '', 'Ev'),
        ('UInt64', 'getGMTTimeOfDay', '', 'Ev'),
        ('void', 'setGMTTimeOfDay', 'UInt64', 'Ey'),
        ('void', 'getUTCTimeOfDay', 'UInt64 *, UInt32 *', 'EPyPj'),
        ('void', 'setUTCTimeOfDay', 'UInt64, UInt32', 'Eyj'),
    ]
    header = '''/* Generated from the selected native iOS 13 AppleARMRTC. */
#pragma once
#include <IOKit/IOService.h>
#include <IOKit/IOLocks.h>
class AppleARMRTC : public IOService {
    OSDeclareAbstractStructors(AppleARMRTC)
protected:
'''
    header += f'    UInt8 nativeState[{base["instance_size"] - service["instance_size"]}];\n'
    header += '''public:
    bool init(OSDictionary *) override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    void free() override;
    IOReturn setProperties(OSObject *) override;
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
'''
    pure = abi['symbols']['___cxa_pure_virtual']
    bindings, lines = bind_tail_slots(base['name'], base['slots'], len(service['slots']), tail, pure)
    symbols.update(bindings)
    header += '\n'.join(lines) + '\n'
    header += '};\n'
    header += f'static_assert(sizeof(AppleARMRTC) == {base["instance_size"]}, "native RTC layout");\n'
    image.function_starts = sorted({v for c in classes.values() for v in c['slots']})
    # getGMTTimeOfDay calls getCurrentDateTime virtually, then the native
    # calendar-to-epoch helper directly. Bind that helper from this provider.
    (conversion,) = calls(image, base['slots'][len(service['slots']) + 5])
    symbols['_n51_rtc_date_to_seconds'] = conversion[1]
    header += 'extern "C" UInt64 n51_rtc_date_to_seconds(const void *);\n'
    (directory / 'NativeD2045RTC.h').write_text(header)
    return symbols, {'super': base['super'], 'size': base['instance_size'],
                     'virtual_count': len(base['slots'])}


def pwm_bindings(image, ctx, directory):
    abi, classes = ctx.abi, ctx.classes
    base, service = classes['AppleARMPWM'], classes['IOService']
    regions, _ = image.regions('com.apple.driver.AppleARMPlatform')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV11AppleARMPWM'])
    prefix = '__ZN11AppleARMPWM'
    symbols = {prefix + 'C2EPK11OSMetaClass': c2, prefix + 'D2Ev': d2}
    pairs = [('__ZN9IOService5startEPS_', prefix + '5startEP9IOService')]
    for suffix in ('15configureReportEP19IOReportChannelListjPvS2_',
                   '12updateReportEP19IOReportChannelListjPvS2_',
                   '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'):
        pairs.append(('__ZN9IOService' + suffix, prefix + suffix))
    symbols.update(bind_overrides(base, service, abi['symbols'], pairs, validate_against=service))
    methods = [
        ('void', 'createChildNubs', 'IORegistryEntry *', 'EP15IORegistryEntry'),
        ('UInt64', 'getFrequency', '', 'Ev'),
        ('IOReturn', 'startPWM', 'const UInt8 *, UInt64, UInt64, UInt32', 'EPKhyyj'),
        ('IOReturn', 'startPWM', 'const UInt8 *, UInt64, UInt64, UInt64, UInt32', 'EPKhyyyj'),
        ('IOReturn', 'stopPWM', '', 'Ev'),
        ('IOReturn', 'enablePWM', 'const UInt8 *, bool', 'EPKhb'),
        *[('IOReturn', f'nativePWM{i}', '', 'Ev') for i in range(6,14)],
    ]
    header = '''/* Generated from the selected native iOS 13 AppleARMPWM. */
#pragma once
#include <IOKit/IOService.h>
class AppleARMPWM : public IOService {
    OSDeclareAbstractStructors(AppleARMPWM)
public:
    bool start(IOService *) override;
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *) override;
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *) override;
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
'''
    pure = abi['symbols']['___cxa_pure_virtual']
    bindings, lines = bind_tail_slots(base['name'], base['slots'], len(service['slots']), methods, pure)
    symbols.update(bindings)
    header += '\n'.join(lines) + '\n'
    header += '};\n'
    header += f'static_assert(sizeof(AppleARMPWM) == {base["instance_size"]}, "native PWM layout");\n'
    (directory / 'NativeD2045PWM.h').write_text(header)
    return symbols, {'super': base['super'], 'size': base['instance_size'],
                     'virtual_count': len(base['slots'])}


def d2045_pmu(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    abi = ctx.abi
    classes = ctx.classes
    image = copy(ctx.image)
    base = classes['AppleDialogPMU']
    parent = classes['IOInterruptController']
    service = classes['IOService']
    regions, _ = image.regions('com.apple.driver.AppleDialogPMU')
    c2, d2 = constructor(image, regions, abi['symbols']['__ZTV14AppleDialogPMU'])
    prefix = '__ZN14AppleDialogPMU'
    symbols = {prefix + 'C2EPK11OSMetaClass': c2, prefix + 'D2Ev': d2}
    pairs = [
        ('__ZN9IOService4freeEv', prefix + '4freeEv'),
        ('__ZNK15IORegistryEntry12copyPropertyEPKc', '__ZNK14AppleDialogPMU12copyPropertyEPKc'),
        ('__ZN9IOService5startEPS_', prefix + '5startEP9IOService'),
        ('__ZNK9IOService11getWorkLoopEv', '__ZNK14AppleDialogPMU11getWorkLoopEv'),
        ('__ZN9IOService13setPowerStateEmPS_', prefix + '13setPowerStateEmP9IOService'),
    ]
    symbols.update(bind_overrides(base, service, ctx.exports, pairs, validate_against=parent))
    # These names describe the recovered interface; optional framework entries
    # stay bound to their original implementations and are never replaced.
    tail = [
        ('IOReturn', 'readRegisters', 'UInt32, void *, UInt32', 'EjPvj'),
        ('IOReturn', 'writeRegisters', 'UInt32, const void *, UInt32', 'EjPKvj'),
        ('OSObject *', 'copyDebugProperty', 'const char *', 'EPKc'),
        ('void', 'setDebugProperties', 'OSDictionary *', 'EP12OSDictionary'),
        ('IOReturn', 'testMode', 'bool, bool', 'Ebb'),
        ('IOReturn', 'readADCGated', 'UInt32, UInt32, UInt32 *', 'EjjPj'),
        ('void', 'nativeOption6', '', 'Ev'),
        ('void', 'nativeOption7', '', 'Ev'),
        ('void', 'nativeOption8', '', 'Ev'),
        ('bool', 'finishStart', 'IOService *', 'EP9IOService'),
        ('IOReturn', 'readEvents', 'UInt8 *', 'EPh'),
        ('const UInt8 *', 'getConfig', 'IOService *', 'EP9IOService'),
        ('IOReturn', 'readCurrent', 'UInt32, SInt32 *', 'EjPi'),
        ('IOReturn', 'readVoltage', 'UInt32, SInt32 *', 'EjPi'),
        ('IOReturn', 'readTemperature', 'UInt32, SInt32 *', 'EjPi'),
        ('IOReturn', 'accumulatedGated', 'UInt8, UInt64 *', 'EhPy'),
        ('IOReturn', 'setPowerStateGated', 'unsigned long', 'Em'),
        ('IOReturn', 'shutdownGated', '', 'Ev'),
        ('bool', 'restartGated', 'bool', 'Eb'),
    ]
    bindings, lines = bind_tail_slots(base['name'], base['slots'], len(parent['slots']), tail)
    symbols.update(bindings)
    header = '''/* Generated from the selected native iOS 13 AppleDialogPMU provider. */
#pragma once
#include <IOKit/IOInterruptController.h>
#include <libkern/c++/OSDictionary.h>
#include <IOKit/IOCommandGate.h>
#include <IOKit/IOWorkLoop.h>
#include <IOKit/IOLib.h>
#include "NativeARMFunction.h"
class AppleDialogPMU : public IOInterruptController {
    OSDeclareAbstractStructors(AppleDialogPMU)
protected:
    UInt32 debugFlags;
    bool debugWake;
    UInt8 reserved165[3];
    IOCommandGate *commandGate;
    bool halting;
    UInt8 reserved177[3];
    UInt32 interruptHack;
    UInt32 adcState;
    UInt8 adcMode;
    bool adcSleeping;
    UInt8 reserved190[2];
    void *traceBuffer;
    const UInt8 *pmuConfig;
    IOWorkLoop *nativeLoop;
    IOService *iic;
    IOLock *registerLock;
    void *registerThread;
    UInt64 reserved240;
    AppleDialogPMU *proxy;
    bool hasPanicReset;
    UInt8 reserved257[7];
public:
    void free() override;
    OSObject *copyProperty(const char *) const override;
    bool start(IOService *) override;
    IOWorkLoop *getWorkLoop() const override;
    IOReturn setPowerState(unsigned long, IOService *) override;
'''
    header += '\n'.join(lines) + '\n'
    header += '#pragma clang diagnostic push\n#pragma clang diagnostic ignored "-Winvalid-offsetof"\n'
    header += '    static void assertNativeLayout() {\n'
    for member, offset in [('commandGate', 168), ('halting', 176), ('adcState', 184),
                           ('traceBuffer', 192), ('pmuConfig', 200), ('nativeLoop', 208),
                           ('iic', 216), ('registerLock', 224), ('registerThread', 232),
                           ('proxy', 248), ('hasPanicReset', 256)]:
        header += f'        static_assert(__builtin_offsetof(AppleDialogPMU, {member}) == {offset}, "native {member} offset");\n'
    header += '    }\n#pragma clang diagnostic pop\n'
    header += '};\n'
    for name in ('IOService', 'IOInterruptController', 'AppleDialogPMU'):
        header += f'static_assert(sizeof({name}) == {classes[name]["instance_size"]}, "native {name} layout");\n'
    function_symbols, function_class = arm_function_bindings(image, abi, directory)
    symbols.update(function_symbols)
    charger_symbols, charger_class = charger_bindings(image, ctx, directory)
    symbols.update(charger_symbols)
    rtc_symbols, rtc_class = rtc_bindings(image, ctx, directory)
    symbols.update(rtc_symbols)
    pwm_symbols, pwm_class = pwm_bindings(image, ctx, directory)
    symbols.update(pwm_symbols)
    image.function_starts = sorted({v for c in classes.values() for v in c['slots']})
    start_index = service['slots'].index(abi['symbols']['__ZN9IOService5startEPS_'])
    watchdog = classes.get('AppleS5L8960XWatchDogTimer') or classes['AppleARMWatchdogTimer']
    factory = []
    for _, target, args in calls(image, watchdog['slots'][start_index]):
        if args.get(1):
            try:
                key = image.read(args[1], len(b'function-panic_halt_helper\0'))
            except ValueError:
                continue
            if key == b'function-panic_halt_helper\0':
                factory.append(target)
    (factory_address,) = factory
    symbols['_n51_pmu_function_with_provider'] = factory_address
    symbols['_n51_pmu_iic_polled'] = classes['AppleARMIICDevice']['slots'][len(service['slots']) + 3]
    header += 'extern "C" AppleARMFunction *n51_pmu_function_with_provider(IOService *, const char *);\n'
    header += 'extern \"C\" IOReturn n51_pmu_iic_polled(IOService *, UInt32);\n'
    (directory / 'NativeD2045PMU.h').write_text(header)
    (directory / 'd2045-pmu-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in symbols.items()))
    record = {
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'classes': {n: {'super': classes[n]['super'], 'size': classes[n]['instance_size'],
                        'virtual_count': len(classes[n]['slots'])}
                    for n in ('IOService', 'IOInterruptController', 'AppleDialogPMU', 'AppleD2207PMU')},
        'symbols': {n: hex(a) for n, a in symbols.items()},
        'scope': 'Native AppleDialogPMU transport, locking and framework; reconstructed D2045 hardware subclass',
    }
    record['classes']['AppleARMFunction'] = function_class
    record['classes']['AppleARMFunctionCharger'] = charger_class
    record['classes']['AppleARMRTC'] = rtc_class
    record['classes']['AppleARMPWM'] = pwm_class
    (directory / 'd2045-pmu-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return {**record, 'bindings': symbols}


def d2089_pmu(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    image = ctx.image
    classes = ctx.classes
    service = classes['IOService']
    iic = classes['AppleARMIICDevice']
    # 16H88 AppleDialogPMU::_getIICTransferDuration dispatches through the
    # second AppleARMIICDevice tail entry, copying four 32-bit bus fields.
    symbols = {'_d2089_iic_bus_info': iic['slots'][len(service['slots']) + 1]}
    sensor_start, sensor_size = image.section('com.apple.driver.AppleEmbeddedTempSensor', b'__TEXT_EXEC', b'__text')
    start, size = image.section('com.apple.driver.AppleD2207PMU', b'__TEXT_EXEC', b'__text')
    _, stubs = image.regions('com.apple.driver.AppleD2207PMU')
    sensor_calls = set()
    for offset, (word,) in enumerate(struct.iter_unpack('<I', image.read(start, size))):
        if word & 0x7c000000 != 0x14000000:
            continue
        immediate = word & 0x3ffffff
        if immediate & 0x2000000:
            immediate -= 0x4000000
        target = start + 4 * offset + 4 * immediate
        if any(a <= target < a + n for a, n in stubs):
            target = resolve(image, target)
        if sensor_start <= target < sensor_start + sensor_size:
            sensor_calls.add(target)
    factory, = sensor_calls
    symbols['_d2089_register_sensor'] = factory
    (directory / 'd2089-pmu-symbols.txt').write_text(
        ''.join(f'{a:x},{n}\n' for n, a in symbols.items()))
    (directory / 'NativeD2089Extras.h').write_text('''/* Selected native provider entry points. */
#pragma once
#include "NativeD2045PMU.h"
extern "C" IOReturn d2089_iic_bus_info(IOService *, UInt32 *);
extern "C" IOService *d2089_register_sensor(IOService *, IOService *, UInt32,
    const char *, const char *, IOReturn (*)(OSObject *, UInt32, SInt32 *), UInt32);
''')
    record = {'classes': {c['name']: {'virtual_count': len(c['slots'])} for c in (service, iic)},
              'symbols': {n: hex(a) for n, a in symbols.items()}}
    record['scope'] = 'D2089 hardware backend on selected AppleDialogPMU, ARMFunction, charger, RTC and sensor providers'
    (directory / 'd2089-pmu-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return {**record, 'bindings': symbols}
