// Apple Inc. IO80211Controller legacy interface lifecycle, 18H17.
// Darwin 21 retains IO80211Interface but replaces these three parent methods
// with false/no-op/null. Preserve the original lifecycle over that native class.
#include "NativeWiFiCoreLayout.h"

#ifdef N51_WLAN_LEGACY_PRIMARY_INTERFACE_OFFSET
.text
.p2align 2
.globl _n51_wifi_legacy_attach_interface
_n51_wifi_legacy_attach_interface:
    stp x22, x21, [sp, #-0x30]!
    stp x20, x19, [sp, #0x10]
    stp x29, x30, [sp, #0x20]
    add x29, sp, #0x20
    mov x21, x1
    mov x19, x0
    bl _n51_wifi_network_attach_interface
    mov x20, x0
    cbz w0, Llegacy_attach_done
    ldr x8, [x19, #N51_WLAN_LEGACY_PRIMARY_INTERFACE_OFFSET]
    cbnz x8, Llegacy_attach_register
    ldr x8, [x21]
    str x8, [x19, #N51_WLAN_LEGACY_PRIMARY_INTERFACE_OFFSET]
Llegacy_attach_register:
    ldr x8, [x19]
    ldr x8, [x8, #0x2a0]
    mov x0, x19
    mov w1, #0
    blr x8
Llegacy_attach_done:
    mov x0, x20
    ldp x29, x30, [sp, #0x20]
    ldp x20, x19, [sp, #0x10]
    ldp x22, x21, [sp], #0x30
    ret

.globl _n51_wifi_legacy_detach_interface
_n51_wifi_legacy_detach_interface:
    sub sp, sp, #0x40
    stp x20, x19, [sp, #0x20]
    stp x29, x30, [sp, #0x30]
    add x29, sp, #0x30
    ldr x8, [x0, #N51_WLAN_LEGACY_PRIMARY_INTERFACE_OFFSET]
    cmp x8, x1
    b.eq Llegacy_detach_match
    mov w8, #0x9ac
    adrp x9, Llegacy_detach_name@PAGE
    add x9, x9, Llegacy_detach_name@PAGEOFF
    adrp x10, Llegacy_detach_source@PAGE
    add x10, x10, Llegacy_detach_source@PAGEOFF
    stp x9, x8, [sp, #8]
    str x10, [sp]
    adrp x0, Llegacy_detach_format@PAGE
    add x0, x0, Llegacy_detach_format@PAGEOFF
    bl _IOLog
    b Llegacy_detach_done
Llegacy_detach_match:
    mov x19, x0
    bl _n51_wifi_network_detach_interface
    str xzr, [x19, #N51_WLAN_LEGACY_PRIMARY_INTERFACE_OFFSET]
Llegacy_detach_done:
    ldp x29, x30, [sp, #0x30]
    ldp x20, x19, [sp, #0x20]
    add sp, sp, #0x40
    ret

.globl _n51_wifi_legacy_create_interface
_n51_wifi_legacy_create_interface:
    stp x20, x19, [sp, #-0x20]!
    stp x29, x30, [sp, #0x10]
    add x29, sp, #0x10
    mov x20, x0
    adrp x0, __ZN16IO80211Interface10gMetaClassE@GOTPAGE
    ldr x0, [x0, __ZN16IO80211Interface10gMetaClassE@GOTPAGEOFF]
    ldr x8, [x0]
    ldr x8, [x8, #0x68]
    blr x8
    mov x19, x0
    cbz x0, Llegacy_create_done
    ldr x8, [x19]
    ldr x8, [x8, #0x548]
    mov x0, x19
    mov x1, x20
    blr x8
    tbnz w0, #0, Llegacy_create_done
    ldr x8, [x19]
    ldr x8, [x8, #0x28]
    mov x0, x19
    blr x8
    mov x19, #0
Llegacy_create_done:
    mov x0, x19
    ldp x29, x30, [sp, #0x10]
    ldp x20, x19, [sp], #0x20
    ret

.section __TEXT,__cstring,cstring_literals
Llegacy_detach_name:
    .asciz "detachInterface"
Llegacy_detach_source:
    .asciz "/Library/Caches/com.apple.xbs/Sources/IO80211/IO80211-832.1/IO80211Family/BaseClass/IO80211Controller.cpp"
Llegacy_detach_format:
    .asciz "%s::%s[%u] Error: Assert failure\n"
#endif
