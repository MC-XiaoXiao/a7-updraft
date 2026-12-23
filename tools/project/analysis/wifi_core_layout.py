"""Assemble Legacy Core private-tail accesses against the selected native parents."""
import json
import re


# The recovered assembly annotations name source instructions. The selected
# provider's layouts and addresses are resolved through imports.
BODY = re.compile(r'^// (0x[0-9a-f]+):[^\n]*\n((?:[^.\n/][^\n]*\n)+)', re.MULTILINE)
IMMEDIATE = re.compile(r'#(0x[\da-fA-F]+|\d+)\b')
VIF_ID = re.compile(r'(ldrb?|str) (w\d+|wzr), \[(x\d+), #N51_WLAN_VIRTUAL_ID\]')
VIF_NAME = re.compile(r'add (x\d+), (x\d+), #N51_WLAN_VIRTUAL_NAME')
LOG_POLICY = re.compile(r'ldr (x\d+), \[(x\d+), #0x138\]')
CAPTURE_LOG_LOAD = re.compile(r'(ldr|ldrb) ([xw]\d+), \[(x\d+), #(0x88|0x90|0xe0|0x138)\]')
CAPTURE_LOG_DROP = re.compile(r'add (x\d+), (x\d+), #0x150')
CAPTURE_LOG_WORD = re.compile(r'^\.long 0x[0-9a-f]+ // ((?:ldr|ldrb|add) [^\n]+)$', re.MULTILINE)
# X16 is dead from each original ID store through its next call or return.
VIF_ID_STORE_SCRATCH = dict.fromkeys((
    '0xfffffff008060a7c', '0xfffffff0080610a8', '0xfffffff008061168',
    '0xfffffff008068ffc', '0xfffffff008069920', '0xfffffff0080699bc',
), 'x16')
VIRTUAL_INTERFACES = {
    'AppleBCMWLANIO80211APSTAInterface', 'AppleBCMWLANProximityInterface',
    'AppleBCMWLANIO80211VirtualInterface',
}


def immediate(line, previous, selected):
    operands = [m for m in IMMEDIATE.finditer(line) if int(m[1], 0) == previous]
    if len(operands) != 1:
        raise ValueError(f'Wi-Fi Core ABI: expected immediate {previous} in {line}')
    operand, = operands
    return line[:operand.start()] + f'#{selected}' + line[operand.end():]


def field_body(lines, record, core, vif):
    kind, owner = record.get('kind'), record.get('owner')
    if owner in VIRTUAL_INTERFACES:
        donor, previous, selected = vif
    elif owner == 'AppleBCMWLANCore' or kind in ('private_indexed_origin', 'indexed_field_constant'):
        donor, previous, selected = core
    else:
        return lines
    old_bias, new_bias = previous-donor, selected-donor
    if kind in ('indexed_field', 'legacy_interface_vector_origin'):
        before, access, *restore = lines
        base = before.split()[1].strip(',')
        lines = [immediate(before, old_bias, new_bias), access]
        # A load into Wn also replaces Xn. Only a surviving base needs restoring.
        destination = access.split()[1].strip(',')
        if restore and not (access.startswith('ld') and destination.lstrip('wx') == base.lstrip('x')):
            lines.append(immediate(restore[0], old_bias, new_bias))
        return lines
    if len(lines) == 2 and not lines[0].endswith('lsl #12'):
        return [lines[0], immediate(lines[1], old_bias, new_bias)]
    old = record.get('native_displacement', record.get('native'))
    if old is None or old < previous or record.get('base_offset', 0):
        # Primary interface members and accesses through already-relocated
        # interior pointers have their own contracts.
        return lines
    offset = selected + (old-previous)
    if len(lines) == 2:
        first, second = lines
        return [immediate(first, old>>12, offset>>12), immediate(second, old&4095, offset&4095)]
    line, = lines
    return [immediate(line, old, offset)]


def virtual_interface_body(site, line):
    field = VIF_ID.fullmatch(line)
    if field:
        opcode, value, instance = field.groups()
        # A load may reuse its destination for the state pointer. A store
        # keeps its input register, using the scratch register reviewed above.
        state = VIF_ID_STORE_SCRATCH[site] if opcode == 'str' else 'x' + value[1:]
        return [f'ldr {state}, [{instance}, #N51_WLAN_VIRTUAL_STATE]',
                f'{opcode} {value}, [{state}, #N51_WLAN_VIRTUAL_ID]']
    name = VIF_NAME.fullmatch(line)
    if name:
        value, instance = name.groups()
        return [f'ldr {value}, [{instance}, #N51_WLAN_VIRTUAL_STATE]',
                f'add {value}, {value}, #N51_WLAN_VIRTUAL_NAME']
    return [line]


def capture_log_body(line, layout):
    value = CAPTURE_LOG_LOAD.fullmatch(line)
    if value:
        opcode, target, receiver, previous = value.groups()
        outer, inner = {
            '0x88': ('common_state', 'reporter'),
            '0x90': ('common_state', 'id'),
            '0xe0': ('stream_state', 'pipe'),
            '0x138': ('stream_state', 'policy'),
        }[previous]
        address = 'x' + target[1:]
        return [f'ldr {address}, [{receiver}, #{layout[outer]}]',
                f'{opcode} {target}, [{address}, #{layout[inner]}]']
    counter = CAPTURE_LOG_DROP.fullmatch(line)
    if counter:
        destination, pipe = counter.groups()
        return [f'ldr {destination}, [{pipe}, #{layout["stream_state"]}]',
                f'add {destination}, {destination}, #{layout["drop_counter"]}']
    return [line]


def bus_log_source_layout(driver, directory, imports):
    policy = imports.capture_log_policy
    if policy is None:
        return {}
    state, field = policy
    layout = {'stream_state': state, 'policy': field}
    source = driver / (driver.name + '.S')

    def rewrite(match):
        # The recovered HSIC and Shim units retain the donor's hexadecimal
        # policy operand at the proved CCLogStream sites.
        body = match[2].rstrip('\n')
        if not LOG_POLICY.fullmatch(body):
            return match[0]
        return match[0][:-len(match[2])] + '\n'.join(capture_log_body(body, layout)) + '\n'

    (directory / source.name).write_text(BODY.sub(rewrite, source.read_text()))
    return {source.name: source.name}


def core_source_layout(driver, directory, imports):
    """Use reviewed operand records; unrelated instructions stay in their source unit."""
    def parents(layout, name):
        donor, previous = json.loads((driver/layout).read_text())['parent_bytes']
        return donor, previous, imports.classes[name]['instance_size']

    core = parents('CoreVTable.json', 'IO80211Controller')
    vif = parents('CoreVirtualMetadataLayout.json', 'IO80211P2PInterface')
    continuous_heartbeat = '_clock_calend' not in imports.exports or imports.image.darwin_version.startswith(
        ('Darwin Kernel Version 20.', 'Darwin Kernel Version 21.'))
    _, _, state_offset = imports.interface_layout
    capture = imports.capture_log_layout
    metadata = json.loads((driver/'CoreVirtualMetadataLayout.json').read_text())
    old_vif_slots = metadata['parent_virtuals'][1]
    vif_slots = len(imports.classes['IO80211P2PInterface']['slots'])
    vif_prefix = imports.virtual_interface_prefix_slots
    transport = imports.virtual_event_transport
    event_fields = {}
    if transport:
        event_fields = json.loads((driver/'NativeVirtualEventsABI.json').read_text())['field_and_slot_correspondence']
        for site in ('0xfffffff007fcc590', '0xfffffff007fcc594', '0xfffffff007fcc5b0', '0xfffffff007fcc5b4'):
            del event_fields[site]
    fields = {}
    dispatch = {}
    startup_members = {
        site: (record['byte_adjustment'], 8 * (imports.controller_slot(record['native_slot']) - record['slot']))
        for site, record in json.loads((driver / 'CoreStartupMemberCalls.json').read_text()).items()
    }
    for path in driver.glob('*Fields.json'):
        fields.update(json.loads(path.read_text()))
    for path in driver.glob('*VirtualCalls.json'):
        for site, record in json.loads(path.read_text()).items():
            owner = record.get('owner')
            old = record.get('native_slot')
            if owner in ('AppleBCMWLANCore', 'IO80211Controller'):
                new = imports.controller_slot(old)
            elif owner in VIRTUAL_INTERFACES:
                new = vif_slots + old - old_vif_slots if old >= old_vif_slots else vif_prefix.get(old, old)
            elif capture and owner == 'CCLogStream' and old >= 179:
                new = old - 1
            else:
                continue
            if old != new:
                dispatch[site] = (8*old, 8*new)

    def rewrite(match, source):
        site, body = match.groups()
        lines = body.rstrip('\n').splitlines()
        vif_event = transport and source == 'AppleBCMWLANCoreFamilyVirtualEvents.S'
        primary_event = capture and source == 'AppleBCMWLANCoreFamilyPrimaryEvents.S'
        if vif_event and site in event_fields:
            line, = lines
            entry = event_fields[site]
            role = entry['role']
            previous = entry['native_displacement']
            if role in transport['direct'] or not transport['state']:
                selected = transport['direct'].get(role, transport['fields'].get(role))
                lines = [immediate(line, previous, selected)]
            else:
                opcode, target, _ = line.split(maxsplit=2)
                receiver, = re.findall(r'x\d+(?=, #)', line)
                # The flag store is followed by the controller load and a fresh x8.
                scratch = 'x9' if opcode == 'str' else 'x' + target[1:-1]
                relocated = immediate(line, previous, transport['fields'][role])
                relocated = re.sub(r'x\d+(?=, #)', scratch, relocated)
                lines = [f'ldr {scratch}, [{receiver}, #{transport["state"]}]', relocated]
        elif (vif_event and site == '0xfffffff007fcc570' or
              primary_event and site == '0xfffffff007fbd4f4'):
            assert lines == ['bl _n51_wifi_family_native_log_blob']
            lines = ['bl _n51_wifi_family_native_vif_log_blob']
        elif primary_event and site == '0xfffffff007fbe160':
            line, = lines
            lines = [immediate(line, 0x8d0, transport['direct']['controller diagnostic virtual'])]
        elif state_offset and ('N51_WLAN_VIRTUAL_ID' in body or 'N51_WLAN_VIRTUAL_NAME' in body):
            line, = lines
            lines = virtual_interface_body(site, line)
        elif capture and source == 'AppleBCMWLANLegacyCapture.S' and len(lines) == 1:
            lines = capture_log_body(lines[0], capture)
        elif capture and len(lines) == 1 and LOG_POLICY.fullmatch(lines[0]) and site != '0xfffffff00806f9d0':
            # Recovered CCLogStream policy loads preserve the original hexadecimal
            # operand. The sole other such load reads PacketTransmitter+312.
            lines = capture_log_body(lines[0], capture)
        elif capture and site == '0xfffffff007ff9900':
            # Darwin 21 inlined the console-level getter. Keep its UInt32
            # result in w0 and replace the following BLR.
            lines = capture_log_body('ldr x8, [x0, #0x138]', capture)
            lines.append('ldr w0, [x8, #4]')
        elif capture and site == '0xfffffff007ff9904':
            lines = ['nop']
        elif site in startup_members and startup_members[site][0] != startup_members[site][1]:
            adjust, call = lines
            lines = [immediate(adjust, *startup_members[site]), call]
        elif site in dispatch:
            line, = lines
            lines = [immediate(line, *dispatch[site])]
        elif site in fields:
            lines = field_body(lines, fields[site], core, vif)
        else:
            return match[0]
        return match[0][:-len(body)] + '\n'.join(lines) + '\n'

    result = {}
    for source in sorted(driver.glob('*.S')):
        code = source.read_text()
        output = BODY.sub(lambda match: rewrite(match, source.name), code)
        if continuous_heartbeat and source.name in ('AppleBCMWLANCoreHeartbeatClock.S', 'AppleBCMWLANCorePrivate.S'):
            output = '#define N51_WLAN_HEARTBEAT_CONTINUOUS_TIME 1\n' + output
        if capture and source.name == 'AppleBCMWLANLegacyCaptureLog.S':
            def formatter(match):
                original = match[1]
                lines = capture_log_body(original, capture)
                return '\n'.join(lines) if lines != [original] else match[0]
            output = CAPTURE_LOG_WORD.sub(formatter, output)
        for previous, selected in imports.allocation_imports.items():
            output = output.replace(f'\nbl {previous}\n', f'\nbl {selected}\n')
        if output != code:
            target = directory/'wifi-core'/source.name
            target.parent.mkdir(exist_ok=True)
            target.write_text(output)
            result[source.name] = str(target.relative_to(directory))
    return result
