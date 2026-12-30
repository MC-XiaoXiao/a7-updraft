"""Target kernelcache ABI for power drivers."""
from __future__ import annotations

from copy import copy
import hashlib
import json
from pathlib import Path
import struct

from project.abi.core import (
    ProviderContext, adrp_target, branch_target, calls, canonical_mov, resolve, words,
)
from project.abi.cxx import mangle_method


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
            if (high & 0xffc003ff == 0x91400008 and add & 0xffc003ff == 0x91000114):
                # Darwin 22 addresses the final state with two ADD immediates.
                begin -= 8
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
    t8010 = "AppleT8010PMGR" in classes
    indexed_tvm = t8010 or "AppleS8000PMGR" in classes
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
    if indexed_tvm:
        prefix[13:13] = ["body"] * 3
        prefix[21] = "body"
        prefix[38:38] = ["ret"]
        prefix[42:42] = ["ret"]
        prefix[44:44] = ["ret"]
        prefix.insert(54, "zero")
    if t8010:
        prefix.insert(22, "body")
    require([shape(image, a, tail[0]) for a in tail[:len(prefix)]] == prefix,
            "native virtual prefix differs from the recovered contract")
    sibling = classes["AppleT8010PMGR" if t8010 else "AppleS8000PMGR" if indexed_tvm else "AppleT7000PMGR"]["slots"][inherited:]
    # Recover two common mapping helpers from the native hardware subclass.
    mapping = calls(image, sibling[0])
    # The last helper is a tail branch, unlike its preceding BL.
    require(len(mapping) == (10 if t8010 else 6 if indexed_tvm else 2) and mapping[0][2].get(1) == 0 and mapping[0][2].get(2) == 0
            and mapping[1][1] == mapping[0][1] and mapping[1][2].get(2) == 1,
            "register-map setter call does not match")
    map_helper = mapping[0][1]
    cpu_map = mapping[2 if indexed_tvm else 1][2][1]
    offsets = calls(image, sibling[1])
    require(offsets and all(c[1] == offsets[0][1] for c in offsets), "offset-map setter differs")
    if indexed_tvm:
        # S8000 maps groups 0, 1, 3, then the two consecutive map-0 misc/clock
        # groups (8 and 9 in 20H392) before the CPU-bank offset group.
        require(len(offsets) >= 5 and offsets[3][2].get(2) == 0 and offsets[4][2].get(2) == 0
                and offsets[4][2][1] == offsets[3][2][1] + 1,
                "S8000 offset-map clock pair differs")
        clock_map = offsets[3][2][1]
    else:
        clock_map, = [args[1] for _, _, args in offsets if args.get(3) == 0x30000]
    # Native A8 and N51 both perform the two retention writes, base init,
    # and shared 64-bit CPU bank setup in this order.
    hardware = calls(image, sibling[8])
    if t8010:
        read32, write32, init_hw = (call[1] for call in hardware[:3])
        # T8010 decodes the physical CPU-bank address in its own virtuals.
        # Their final branches enter the indexed ApplePMGR 64-bit accessors.
        def mapped_access(slot, offset):
            pc = sibling[slot - inherited] + offset
            return resolve(image, branch_target(pc, image.word(pc)))
        read64 = mapped_access(345, 0x15c)
        write64 = mapped_access(346, 0x164)
    elif indexed_tvm:
        read64, write64, init_hw = (call[1] for call in hardware[:3])
        read32, write32 = (call[1] for call in calls(image, sibling[37])[:2])
    else:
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
            if not indexed_tvm or following[2] == (0x390022c8 if t8010 else 0x390006c8):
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
    if indexed_tvm:
        clock_shift += 4 if t8010 else 3
    pending_slot = 62 if t8010 else 61 if indexed_tvm else 52 + clock_shift
    if t8010:
        # The jump table is indexed by domain - 1. Its second case reads
        # 0xf20020 through slot 345 and extracts bit 31.
        entry = sibling[pending_slot]
        table = adrp_target(entry + 36, image.word(entry + 36)) + (image.word(entry + 40) >> 10 & 4095)
        cpu_domain = image.read(table, 4).index(0) + 1
        require(image.read(entry + 64, 24) == struct.pack("<6I", 0xf9456508, 0xaa1303e0,
                0x52800401, 0x72a01e41, 0xd63f0100, 0xd35f7c00), "CPU domain dispatch differs")
    else:
        pending = calls(image, sibling[pending_slot])
        require(any(c[1] == read64 and c[2].get(1) == cpu_map and c[2].get(2) == 32 for c in pending),
                "CPU pending-state register contract differs")
        comparisons = [w >> 10 & 4095 for _, w in words(image, sibling[pending_slot]) if w & 0xffc003ff == 0x7100003f]
        require(comparisons, "CPU domain comparison is missing")
        cpu_domain = comparisons[0]
    if t8010:
        power, wait = 100, 108
        require(image.read(sibling[wait] + 36, 24) == struct.pack("<6I", 0xf9456508, 0xaa1303e0,
                0x52800401, 0x72a01e41, 0xd63f0100, 0x37ffff40), "CPU performance wait callback differs")
    elif indexed_tvm:
        power, wait = 94, 102
    elif extra_empty_hook:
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
    if not t8010:
        wait_calls = calls(image, sibling[wait])
        require(len(wait_calls) == (6 if indexed_tvm else 1) and wait_calls[0][1] == read64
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
        41 if t8010 else 40 if indexed_tvm else 34 + clock_shift: ("void enableTVM(UInt32, bool, bool, UInt32)" if indexed_tvm else
                                            "void enableTVM(UInt32, bool, bool)", "enableTVM", "jbbj" if indexed_tvm else "jbb"),
        pending_slot - 1: ("void setPerfState(UInt32, UInt32, bool)", "setPerfState", "jjb"),
        pending_slot: ("bool perfStateChangePending(UInt32)", "perfStateChangePending", "j"),
        pending_slot + 1: ("UInt32 getPerfStateTableIndex(UInt32, UInt32)", "getPerfStateTableIndex", "jj"),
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
#define NATIVE_PMGR_TVM_INDEX {int(indexed_tvm)}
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
