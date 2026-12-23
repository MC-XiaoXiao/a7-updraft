"""Link the N51 board methods to the selected AppleBasebandHSICDevice."""
import json
from pathlib import Path
import struct

from project.analysis.display_abi import constructor
from project.analysis.native_abi import ProviderImage, adrp_target, branch_target, canonical_mov, inspect_classes, validate_inherited_overrides
from project.analysis.pmgr_abi import calls, words


def selector_dispatch(image: ProviderImage, method: int) -> tuple[int, list[tuple]]:
    # CMP selector, #last; B.HI; ADRP/ADD table; MOV #24; UMADDL.
    code = words(image, method)
    for index, (pc, compare) in enumerate(code):
        if compare & 0xffc0001f != 0x7100001f or index + 5 >= len(code):
            continue
        selector = compare >> 5 & 31
        bound, page, add, stride, multiply = [w for _, w in code[index + 1:index + 6]]
        if (bound & 0xff00001f == 0x54000008 and page & 0x9f00001f == 0x90000008
                and add & 0xffc003ff == 0x91000108 and canonical_mov(stride) == 0x52800309
                and multiply == (0x9ba92014 | selector << 5)):
            table = adrp_target(pc + 8, page) + (add >> 10 & 4095)
            count = (compare >> 10 & 4095) + 1
            return table, list(struct.iter_unpack('<Q4I', image.read(table, count * 24)))
    raise ValueError('baseband ABI: externalMethod dispatch table not found')


def diagnostic_slots(image, classes, exports):
    external = '__ZN12IOUserClient14externalMethodEjP25IOExternalMethodArgumentsP24IOExternalMethodDispatchP8OSObjectPv'
    slot = classes['IOUserClient']['slots'].index(exports[external])
    _, rows = selector_dispatch(image, classes['AppleBasebandUserClient']['slots'][slot])
    result = {}
    for selector in (16, 17):
        function, *descriptor = rows[selector]
        argument, receiver, target, branch = struct.unpack('<4I', image.read(function, 16))
        if (descriptor != [0, 0, 1, 0] or argument != 0xf9402441 or receiver != 0xf9400008
                or target & 0xffc003ff != 0xf9400102 or branch != 0xd61f0040):
            raise ValueError(f'baseband ABI: unexpected scalar-output wrapper for selector {selector}')
        result[selector] = target >> 10 & 4095
    return result


def function_factory(image: ProviderImage, address: int) -> set[int]:
    """Find the factory by the DT function name passed by the native HSIC initializer."""
    key = b'function-hsic_ready\0'
    matches = set()
    for _, target, arguments in calls(image, address):
        pointer = arguments.get(1)
        if pointer is not None:
            try:
                if image.read(pointer, len(key)) == key:
                    matches.add(target)
            except ValueError:
                pass
    return matches


def board_helpers(image: ProviderImage, abi: dict, classes: dict) -> tuple[int, int, int, int, int]:
    regions, stubs = image.regions('com.apple.driver.AppleBasebandN61')
    client_c1, client_d2 = constructor(image, regions, abi['symbols']['__ZTV16AppleBasebandN61'])
    # The native subclass's C1 and D2 call the parent's C2 and D2. The
    # parent has duplicate constructors that only differ in their callers.
    c2_call = client_c1 + 8
    c2 = branch_target(c2_call, image.word(c2_call))
    d2 = branch_target(client_d2, image.word(client_d2))

    service = classes['IOService']['slots']
    base = classes['AppleBasebandHSICDevice']['slots']
    client = classes['AppleBasebandN61']['slots']
    matches = [(slot, factory) for slot in range(len(service), len(base)) if base[slot] != client[slot]
               for factory in function_factory(image, base[slot])]
    if len(matches) != 1:
        raise ValueError('baseband ABI: HSIC initializer or function factory is absent or ambiguous')
    initializer_slot, factory = matches[0]

    # The native override initializes the parent and enables the board's
    # power pin with a true argument before returning success.
    client_calls = calls(image, client[initializer_slot])
    parent_calls = {site for site, target, _ in client_calls if target == base[initializer_slot]}
    power = {target for site, target, args in client_calls
             if args.get(1) == 1 and any(parent < site for parent in parent_calls)
             and any(start <= target < start + size for start, size in regions)
             and not any(start <= target < start + size for start, size in stubs)}
    if len(power) != 1:
        raise ValueError('baseband ABI: power-pin setter is absent or ambiguous')
    return c2, d2, factory, power.pop(), initializer_slot


def baseband_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    abi = inspect_classes(source, kernel, directory)
    classes = {cls['name']: cls for cls in abi['classes']}
    image = ProviderImage(source)
    image.function_starts = sorted({address for cls in classes.values() for address in cls['slots']})
    base = classes['AppleBasebandHSICDevice']
    service = classes['IOService']
    inherited = len(service['slots'])
    c2, d2, factory, power, initializer_slot = board_helpers(image, abi, classes)
    name = '__ZN23AppleBasebandHSICDevice'
    symbols = {
        name + 'C2EPK11OSMetaClass': c2,
        name + 'D2Ev': d2,
        '_n51_baseband_function': factory,
        '_n51_baseband_set_power_pin': power,
    }
    # Clang emits the ordinary IOService prefix. Preserve all overrides in
    # that prefix, including the parent's getProperty and getWorkLoop.
    overrides = {service['slots'].index(abi['symbols'][original]): symbol for original, symbol in (
        ('__ZN9IOService4freeEv', name + '4freeEv'),
        ('__ZNK15IORegistryEntry11getPropertyEPKc', '__ZNK23AppleBasebandHSICDevice11getPropertyEPKc'),
        ('__ZN9IOService5startEPS_', name + '5startEP9IOService'),
        ('__ZN9IOService4stopEPS_', name + '4stopEP9IOService'),
        ('__ZNK9IOService11getWorkLoopEv', '__ZNK23AppleBasebandHSICDevice11getWorkLoopEv'),
    )}
    validate_inherited_overrides(base, service, set(overrides))
    for index, symbol in overrides.items():
        symbols[symbol] = base['slots'][index]

    # Uncalled private slots are declared only to inherit their original
    # function addresses. Only the three overridden slots need prototypes.
    diagnostics = diagnostic_slots(image, classes, abi['symbols'])
    typed = {diagnostics[16]: ('IOReturn readDiag16(UInt64 *)', '10readDiag16EPy'),
             diagnostics[17]: ('IOReturn readDiag17(UInt64 *)', '10readDiag17EPy'),
             initializer_slot: ('bool initialize(IOService *)', '10initializeEP9IOService')}
    declarations = []
    virtual_count = len(base['slots'])
    for slot in range(inherited, virtual_count):
        method = f'slot{slot}'
        decl, mangled = typed.get(slot, (f'void {method}()', f'{len(method)}{method}Ev'))
        declarations.append(f'    virtual {decl};')
        symbols[name + mangled] = base['slots'][slot]
    (directory / 'BasebandNativeSlots.inc').write_text('\n'.join(declarations) + '\n')
    (directory / 'BasebandNativeLayout.h').write_text(
        '#pragma once\n' + f'#define BASEBAND_HSIC_PARENT_SIZE {base["instance_size"]}\n')
    (directory / 'baseband-symbols.txt').write_text(
        ''.join(f'{address:x},{symbol}\n' for symbol, address in symbols.items()))
    record = {'parent_size': base['instance_size'], 'initializer_slot': initializer_slot,
              'diagnostic_slots': diagnostics, 'classes': {n: {'virtual_count': count} for n, count in (
                  ('IOService', inherited), ('AppleBasebandHSICDevice', virtual_count),
                  ('AppleBasebandN41', virtual_count + 2))}}
    (directory / 'baseband-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
