"""Bind the retained AppleARMIODevice clock API from the selected provider."""
import hashlib
import json
from pathlib import Path
import struct

from project.analysis.native_abi import ProviderImage, inspect_classes
from project.analysis.pmgr_abi import calls, words


def usb_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    abi = inspect_classes(source, kernel, directory)
    classes = {c["name"]: c for c in abi["classes"]}
    service, device = classes["IOService"], classes["AppleARMIODevice"]
    if device["super"] != "IOService":
        raise ValueError("USB ABI: unexpected AppleARMIODevice parent")
    image = ProviderImage(source)
    image.function_starts = sorted({a for c in classes.values() for a in c["slots"] if a})
    candidates = []
    for address in device["slots"][len(service["slots"]):]:
        # Native clockGate emits IOKit trace 0x05070000. Power/system gating
        # use different trace IDs. Its final dispatch remains native.
        if any(call[2].get(0) == 0x05070000 for call in calls(image, address)):
            code = words(image, address)
            platform = classes["AppleS5L8960XIO"]
            dispatches = [w >> 10 & 4095 for _, w in code
                          if w & 0xffc003e0 == 0xf9400100 and
                          len(service["slots"]) <= (w >> 10 & 4095) < len(platform["slots"])]
            if len(dispatches) != 1:
                raise ValueError("USB ABI: clock dispatch is absent or ambiguous")
            candidates.append(address)
    if len(candidates) != 1:
        raise ValueError("USB ABI: clockGate could not be recovered uniquely")
    symbols = {"_n51_usb_set_clock": candidates[0]}
    nub = classes["AppleEmbeddedUSBNub"]
    clock_slot = len(service["slots"]) + 2
    power_slot = clock_slot + 1
    # The native OTG driver's start/stop calls these boolean nub methods.
    # Both tail-call the arbiter path with this nub's DT clock-mask.
    for slot, dispatch in ((clock_slot, 172), (power_slot, 173)):
        body = struct.unpack("<8I", image.read(nub["slots"][slot], 32))
        if body != (0x34000061, 0xb940a002, 0x14000002, 0x52800002,
                    0xf9400008, 0xf9400103 | dispatch << 10, 0xaa0003e1, 0xd61f0060):
            raise ValueError("USB ABI: peripheral clock or power wrapper differs")
    record = {"class": "IOService", "size": service["instance_size"],
              "provider_sha256": hashlib.sha256(image.data).hexdigest(),
              "super_virtual_count": len(service["slots"]), "virtual_count": len(service["slots"]),
              "clock_provider": device["name"], "clock_api": "clockGate(state, device-tree gate index)",
              "peripheral_provider": nub["name"], "peripheral_slots": {"clock": clock_slot, "power": power_slot},
              "symbols": {name: hex(address) for name, address in symbols.items()}}
    (directory / "usb-bindings.json").write_text(json.dumps(record, indent=2) + "\n")
    (directory / "usb-symbols.txt").write_text("".join(f"{v:x},{k}\n" for k, v in symbols.items()))
    (directory / "NativeUSBLayout.h").write_text(
        "/* Generated from the selected provider. */\n#pragma once\n"
        f"#define NATIVE_USB_SERVICE_SIZE {service['instance_size']}\n"
        f"#define NATIVE_USB_NUB_CLOCK_SLOT {clock_slot}\n"
        f"#define NATIVE_USB_NUB_POWER_SLOT {power_slot}\n")
    return record
