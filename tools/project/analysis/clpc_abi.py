"""Recover native CLPC component factories from the selected provider.

This is an intermediate binding surface, not a complete N51 CLPC driver.
Factories are identified by their actual class vtable, allocation size and
OSMetaClass argument flow. Firmware addresses and IOService slots are absent.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project.analysis.native_abi import ProviderImage, adrp_target, inspect_classes
from project.analysis.pmgr_abi import calls, words


def require(ok, message):
    if not ok:
        raise ValueError("AppleCLPC ABI: " + message)


def factory(image, executable, descriptor, vtable):
    """Find a native with... factory rather than an uninitialized alloc()."""
    candidates = []
    for start, size in executable:
        for position in range(start + 16, start + size - 12, 4):
            page, add, store = struct.unpack("<3I", image.read(position, 12))
            if (page & 0x9f00001f != 0x90000008 or add & 0xffc003ff != 0x91000108
                    or store != 0xf9000008):
                continue
            if adrp_target(position, page) + (add >> 10 & 4095) != vtable + 16:
                continue
            # Factory prologues save callee-saved input arguments, allocate,
            # construct, materialize this vtable, then initialize the object.
            for begin in range(position - 4, max(start - 1, position - 128), -4):
                first = image.word(begin)
                if first & 0xffc003e0 != 0xa98003e0 or not (first >> 15 & 0x40):
                    continue
                prefix = [image.word(begin + n * 4) for n in range(8)]
                if not any(w & 0xffc003ff == 0x910003fd for w in prefix):
                    break
                graph = calls(image, begin)
                if len(graph) < 4:
                    break
                if graph[0][2].get(0) != descriptor["instance_size"]:
                    break
                if graph[1][2].get(1) != graph[2][2].get(0) or graph[1][2].get(1) is None:
                    break
                if not graph[1][0] < position < graph[2][0]:
                    break
                candidates.append({"factory": begin, "initialize": graph[3][1],
                                   "metaclass": graph[1][2][1]})
                break
    require(len(candidates) == 1, f"{descriptor['name']}: initialized factory is absent or ambiguous")
    return candidates[0]


def component_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    abi = inspect_classes(source, kernel, directory)
    classes = {c["name"]: c for c in abi["classes"]}
    base, service = classes["AppleCLPC"], classes["IOService"]
    require(base["super"] == "IOService", "unexpected parent")
    require(classes["AppleT7000CLPC"]["super"] == "AppleCLPC", "unexpected native hardware subclass")
    image = ProviderImage(source)
    image.function_starts = sorted({a for c in classes.values() for a in c["slots"] if a})
    executable, _ = image.regions("com.apple.driver.AppleT7000CLPC")
    components = {}
    for short, name in (("framebuffer_sampler", "AppleCLPCFramebufferSampler"),
                        ("cpu_idle_sampler", "AppleCLPCCPUIdleSampler"),
                        ("cpu_perf_sampler", "AppleCLPCAppleCPUPerfSampler")):
        descriptor = classes[name]
        # inspect-abi exports the class's original vtable, independently of
        # the compiler's declarations for any reconstructed driver.
        vtable = abi["symbols"][f"__ZTV{len(name)}{name}"]
        components[short] = dict(factory(image, executable, descriptor, vtable),
                                 class_name=name, instance_size=descriptor["instance_size"])
    initialize = classes["AppleT7000CLPC"]["slots"][len(service["slots"])]
    end = min(p for p in image.function_starts if p > initialize)
    graph = calls(image, initialize, end=end)
    tag, attach = None, None
    for name, category in (("framebuffer_sampler", 2), ("cpu_idle_sampler", 0)):
        indices = [i for i, call in enumerate(graph) if call[1] == components[name]["factory"]]
        require(len(indices) == 1, f"{name}: expected one native initialization call")
        i = indices[0]
        require(i + 2 < len(graph), "incomplete native object registration")
        tagging, registration = graph[i + 1], graph[i + 2]
        require(tagging[2].get(2) == category and tagging[2].get(3) == 255,
                f"{name}: native tag contract differs")
        if tag is None:
            tag, attach = tagging[1], registration[1]
        require((tag, attach) == (tagging[1], registration[1]), "component registration helpers differ")
    perf = [call for call in graph if call[1] == components["cpu_perf_sampler"]["factory"]]
    require(len(perf) == 1 and perf[0][2].get(3) == 0, "CPU perf factory call contract differs")
    # The selected initializer reads 24-byte event entries in banks of eight.
    # Recognize all event fields relative to its +17 cursor, including the
    # optional entry name and the two distinct privilege flags.
    code = [w for _, w in words(image, components["cpu_perf_sampler"]["initialize"])]
    require(any(w & 0xffc00000 == 0x91000000 and (w >> 10 & 4095) == 24 for w in code),
            "CPU perf event stride differs")
    require(any(w & 0xffc0001f == 0xf100001f and (w >> 10 & 4095) == 8 for w in code),
            "CPU perf bank length differs")
    for opcode, offset in ((0xf8400000, -9), (0x38400000, -17), (0x38400000, -1)):
        require(any(w & 0xffe00c00 == opcode and ((w >> 12 & 511) ^ 256) - 256 == offset for w in code),
                f"CPU perf event field {offset} differs")
    symbols = {"_n51_clpc_create_" + name: c["factory"] for name, c in components.items()}
    symbols.update({"_n51_clpc_tag_object": tag, "_n51_clpc_add_object": attach})
    record = {"provider_sha256": hashlib.sha256(image.data).hexdigest(),
              "base_class": "AppleCLPC", "base_size": base["instance_size"],
              "super_virtual_count": len(service["slots"]), "virtual_count": len(base["slots"]),
              "components": components, "performance_event_bytes": 24, "events_per_bank": 8,
              "symbols": {name: hex(address) for name, address in symbols.items()},
              "status": "partial: native component bindings only; N51 object graph is not yet implemented"}
    directory.mkdir(parents=True, exist_ok=True)
    (directory / "clpc-component-bindings.json").write_text(json.dumps(record, indent=2) + "\n")
    (directory / "clpc-component-symbols.txt").write_text("".join(f"{address:x},{name}\n" for name, address in symbols.items()))
    return record
