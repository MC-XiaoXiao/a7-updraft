/* Apple Inc. 16H88 primary IO80211Interface event flow. */
/* The field and slot adaptations are recorded in NativePrimaryEventsABI.json. */
#include "NativeWiFiCoreLayout.h"

#ifndef N51_WLAN_PRIMARY_GETTER
#define N51_WLAN_PRIMARY_GETTER 0x7f8
#define N51_WLAN_PRIMARY_MONITOR 0x2d0
#define N51_WLAN_PRIMARY_SCAN_METRIC 0xa8
#define N51_WLAN_PRIMARY_SCAN_VIF 0x1d0
#endif

#ifndef N51_WLAN_PRIMARY_BACKEND_EVENT_METHOD
#define N51_WLAN_PRIMARY_BACKEND_EVENT_METHOD 0x1a0
#endif

#ifndef N51_WLAN_PRIMARY_SNAPSHOT_STATE
#define N51_WLAN_PRIMARY_SNAPSHOT_RECORDS 0x18
#define N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE 0x28
#define N51_WLAN_PRIMARY_SNAPSHOT_CAPACITY 0x40
#define N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME 0x48
#define N51_WLAN_PRIMARY_SNAPSHOT_REPORTER 0x60
#define N51_WLAN_PRIMARY_SNAPSHOT_SUMMARY_RECORDS 0x68
#define N51_WLAN_PRIMARY_SNAPSHOT_CCDATA 0x78
#define N51_WLAN_PRIMARY_SNAPSHOT_TIMER 0x80
#endif

.section __TEXT,__text,regular,pure_instructions
.p2align 2

/* Primary IO80211Interface event dispatch */
#if N51_WLAN_RANGING_RECORD_BYTES > 288
.globl _n51_wifi_family_post_primary_legacy
_n51_wifi_family_post_primary_legacy:
#else
.globl _n51_wifi_family_post_primary12
_n51_wifi_family_post_primary12:
#endif
    sub sp, sp, #0x70
    stp x22, x21, [sp, #0x40]
    stp x20, x19, [sp, #0x50]
    stp x29, x30, [sp, #0x60]
    add x29, sp, #0x60
    mov x22, x3
    mov x21, x2
    mov x20, x1
    mov x19, x0
    adrp x8, ___stack_chk_guard@GOTPAGE
    ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
    ldr x8, [x8]
    stur x8, [x29, #-0x28]
    ldr x8, [x0, #0x290]
    ldr x8, [x8, #0x198]
    cbz x8, L_primary_select_payload
    cbz x22, L_primary_select_payload
    cbz x21, L_primary_select_payload
// 0xfffffff007fbd4a4: ldr x8, [x8, #0x138]
ldr x8, [x8, #0x138]
// 0xfffffff007fbd4a8: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
// Primary event logging keeps the donor bit-2 predicate.
    tbz w8, #2, L_primary_select_payload
    stp xzr, xzr, [sp, #0x20]
    str w20, [sp, #0x30]
    mov x0, x19
    bl _n51_wifi_family_native_primary_interface_name
    mov x1, x0
    add x0, sp, #0x20
    orr w2, wzr, #0x10
    orr w3, wzr, #0x10
    bl ___strlcpy_chk
    ldr x8, [x19, #0x290]
    ldr x0, [x8, #0x198]
    add x5, sp, #0x20
    mov w6, #0x14
    mov x1, x21
    mov x2, #0
    mov x3, x22
    mov x4, x22
// 0xfffffff007fbd4f4: bl #0xfffffff007f6a0f4
bl _n51_wifi_family_native_log_blob
// Primary payload selection follows the log header.
L_primary_select_payload:
    cmp w20, #0xd
    b.le L_primary_7fbd594
    sub w8, w20, #0x48
    cmp w8, #8
    b.hi L_primary_7fbd5c8
    adrp x9, L_primary_payload_dispatch@PAGE
    add x9, x9, L_primary_payload_dispatch@PAGEOFF
    ldrsw x8, [x9, x8, lsl #2]
    add x8, x8, x9
    br x8
L_primary_7fbd520:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd534
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd534:
    cbz x21, L_primary_deliver
    cmp x22, #8
    b.lo L_primary_deliver
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd54c:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #3
    b.ne L_primary_7fbd574
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd578
L_primary_7fbd574:
    ldr w10, [x10, #4]
L_primary_7fbd578:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd54c
    cmp x22, #8
    b.eq L_primary_deliver
    cbnz w8, L_primary_deliver
    b L_primary_return
L_primary_7fbd594:
    cmp w20, #2
    b.eq L_primary_7fbd640
    cmp w20, #4
    b.eq L_primary_7fbd6ac
    cmp w20, #9
    b.ne L_primary_deliver
    cmp x22, #0x10
    b.ne L_primary_7fbd9e8
    adrp x1, L_primary_string_72283c5@PAGE
    add x1, x1, L_primary_string_72283c5@PAGEOFF
    mov x0, x19
    bl _n51_wifi_family_native_primary_log
    b L_primary_deliver
L_primary_7fbd5c8:
    cmp w20, #0xe
    b.eq L_primary_7fbda58
    cmp w20, #0x22
    b.ne L_primary_deliver
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd5ec
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd5ec:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd604:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #2
    b.ne L_primary_7fbd62c
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd630
L_primary_7fbd62c:
    ldr w10, [x10, #4]
L_primary_7fbd630:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd604
    b L_primary_7fbdabc
L_primary_7fbd640:
    cbz x22, L_primary_deliver
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd658
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd658:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd670:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #1
    b.ne L_primary_7fbd698
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd69c
L_primary_7fbd698:
    ldr w10, [x10, #4]
L_primary_7fbd69c:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd670
    b L_primary_7fbdabc
L_primary_7fbd6ac:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd6c0
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd6c0:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x10, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
    mov w9, #0x2f0
    movk w9, #0xe000, lsl #16
L_primary_7fbd6e0:
    add x11, x21, x10
    add x10, x10, #8
    ldr w12, [x11]
    cmp w12, #4
    b.ne L_primary_7fbd708
    mov w9, #0
    add x21, x11, #8
    ldr w22, [x11, #4]
    mov x11, x22
    b L_primary_7fbd70c
L_primary_7fbd708:
    ldr w11, [x11, #4]
L_primary_7fbd70c:
    add x10, x10, x11
    cmp x10, x22
    b.lo L_primary_7fbd6e0
    cbz w9, L_primary_deliver
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
L_primary_7fbd72c:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #0xe
    b.ne L_primary_7fbd754
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd758
L_primary_7fbd754:
    ldr w10, [x10, #4]
L_primary_7fbd758:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd72c
    cmp x22, #0x1c
    b.ne L_primary_7fbdac4
    b L_primary_7fbdac8
L_primary_7fbd770:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd784
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd784:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd79c:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #6
    b.ne L_primary_7fbd7c4
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd7c8
L_primary_7fbd7c4:
    ldr w10, [x10, #4]
L_primary_7fbd7c8:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd79c
    b L_primary_7fbdabc
L_primary_7fbd7d8:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd7ec
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd7ec:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd804:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #7
    b.ne L_primary_7fbd82c
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd830
L_primary_7fbd82c:
    ldr w10, [x10, #4]
L_primary_7fbd830:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd804
    b L_primary_7fbdabc
L_primary_7fbd840:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd854
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd854:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd86c:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #0xb
    b.ne L_primary_7fbd894
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd898
L_primary_7fbd894:
    ldr w10, [x10, #4]
L_primary_7fbd898:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd86c
    b L_primary_7fbdabc
L_primary_7fbd8a8:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd8bc
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd8bc:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd8d4:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #0xc
    b.ne L_primary_7fbd8fc
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd900
L_primary_7fbd8fc:
    ldr w10, [x10, #4]
L_primary_7fbd900:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd8d4
    b L_primary_7fbdabc
L_primary_7fbd910:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd924
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd924:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd93c:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #8
    b.ne L_primary_7fbd964
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd968
L_primary_7fbd964:
    ldr w10, [x10, #4]
L_primary_7fbd968:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd93c
    b L_primary_7fbdabc
L_primary_7fbd978:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd98c
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd98c:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbd9a4:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #0xa
    b.ne L_primary_7fbd9cc
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbd9d0
L_primary_7fbd9cc:
    ldr w10, [x10, #4]
L_primary_7fbd9d0:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbd9a4
    cmp x22, #0x38
    b.ne L_primary_7fbdac4
    b L_primary_7fbdac8
L_primary_7fbd9e8:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbd9fc
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbd9fc:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbda14:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #9
    b.ne L_primary_7fbda3c
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbda40
L_primary_7fbda3c:
    ldr w10, [x10, #4]
L_primary_7fbda40:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbda14
    cmp x22, #0x10
    b.ne L_primary_7fbdac4
    b L_primary_7fbdac8
L_primary_7fbda58:
    ldr x0, [x19, #0x2d8]
    cbz x0, L_primary_7fbda6c
    mov x1, x21
    mov x2, x22
    bl L_primary_monitor_report
L_primary_7fbda6c:
    cbz x21, L_primary_diagnose_payload
    cmp x22, #8
    b.lo L_primary_diagnose_payload
    mov x9, #0
    mov w8, #0x2f0
    movk w8, #0xe000, lsl #16
L_primary_7fbda84:
    add x10, x21, x9
    add x9, x9, #8
    ldr w11, [x10]
    cmp w11, #5
    b.ne L_primary_7fbdaac
    mov w8, #0
    add x21, x10, #8
    ldr w22, [x10, #4]
    mov x10, x22
    b L_primary_7fbdab0
L_primary_7fbdaac:
    ldr w10, [x10, #4]
L_primary_7fbdab0:
    add x9, x9, x10
    cmp x9, x22
    b.lo L_primary_7fbda84
L_primary_7fbdabc:
    cmp x22, #8
    b.eq L_primary_7fbdac8
L_primary_7fbdac4:
    cbz w8, L_primary_return
L_primary_7fbdac8:
    mov w9, #0x2f0
    movk w9, #0xe000, lsl #16
    cmp w8, w9
    b.ne L_primary_deliver
L_primary_diagnose_payload:
    stp x20, x22, [sp]
    adrp x1, L_primary_string_7228405@PAGE
    add x1, x1, L_primary_string_7228405@PAGEOFF
    mov x0, x19
    bl _n51_wifi_family_native_primary_log
    cbz x22, L_primary_deliver
    cbz x21, L_primary_deliver
    adrp x3, L_primary_string_722843a@PAGE
    add x3, x3, L_primary_string_722843a@PAGEOFF
    mov x0, x19
    mov x1, x21
    mov x2, x22
    bl _n51_wifi_family_native_primary_dump_payload
L_primary_deliver:
    ldr x8, [x19, #0x148]
    cbz x8, L_primary_direct_delivery
    str w20, [sp, #0x1c]
    str x22, [sp, #0x20]
    ldr x0, [x19, #0x290]
    ldr x8, [x0]
    ldr x8, [x8, #0x540]
    adr x2, L_primary_gated_delivery
    nop
    add x4, sp, #0x1c
    add x6, sp, #0x20
    mov x1, x19
    mov x3, x19
    mov x5, x21
    mov x7, #0
    blr x8
    cmp w0, #0
    cset w1, ne
    cbz w1, L_primary_post_delivery
L_primary_7fbdb58:
    ldr x8, [x19]
    ldr x8, [x8, #0x470]
    mov x0, x19
    blr x8
    stp x22, x0, [sp, #8]
    str x20, [sp]
    adrp x1, L_primary_string_7228448@PAGE
    add x1, x1, L_primary_string_7228448@PAGEOFF
    mov x0, x19
    bl _n51_wifi_family_native_primary_log
L_primary_post_delivery:
    cmp w20, #0x26
    b.gt L_primary_7fbdbdc
    sub w8, w20, #1
    cmp w8, #0x12
    b.hi L_primary_return
    adrp x9, L_primary_event_dispatch@PAGE
    add x9, x9, L_primary_event_dispatch@PAGEOFF
    ldrsw x8, [x9, x8, lsl #2]
    add x8, x8, x9
    br x8
L_primary_7fbdba8:
    ldr x0, [x19, #0x248]
    cbz x0, L_primary_return
    mov x1, x20
    bl _n51_wifi_family_native_primary_ap_scan_state
    b L_primary_return
L_primary_direct_delivery:
    mov x1, x20
    mov x0, x19
    mov x2, x21
    mov x3, x22
    bl L_primary_post_wire
    mov x1, x0
    cbnz w1, L_primary_7fbdb58
    b L_primary_post_delivery
L_primary_7fbdbdc:
    cmp w20, #0x53
    b.gt L_primary_7fbdc30
    cmp w20, #0x27
    b.eq L_primary_7fbdddc
    cmp w20, #0x36
    b.ne L_primary_return
    cmp x22, #0x20
    b.ne L_primary_return
    cbz x21, L_primary_return
    ldr x8, [x19, #0x290]
#ifdef N51_WLAN_PRIMARY_PEER_EVENT_BACKEND
    ldr x8, [x8, #N51_WLAN_PRIMARY_SCAN_VIF]
    cbz x8, L_primary_return
    ldr x0, [x8, #N51_WLAN_PRIMARY_PEER_EVENT_BACKEND]
    ldr x8, [x0]
    ldr x8, [x8, #N51_WLAN_PRIMARY_PEER_EVENT_METHOD]
#else
    ldr x8, [x8, #0x1d0]
    cbz x8, L_primary_return
    ldr w9, [x8, #0xc0]
    cmp w9, #4
    b.ne L_primary_return
    ldr x0, [x8, #0xb0]
    ldr x8, [x0]
    ldr x8, [x8, #0xa8]
#endif
    mov x1, x21
    blr x8
    b L_primary_return
L_primary_7fbdc30:
#if !N51_WLAN_RANGING_NOTIFICATION_BYTES
    cmp w20, #0x54
    b.eq L_primary_7fbde10
#endif
#if N51_WLAN_RANGING_RECORD_BYTES <= 288
    cmp w20, #0x55
    b.ne L_primary_return
    cmp x22, #0x120
    b.eq L_primary_7fbdc4c
    cbnz x21, L_primary_return
L_primary_7fbdc4c:
    ldr x8, [x19, #0x290]
    ldr x0, [x8, #0x3b8]
    mov x1, x21
    bl _n51_wifi_family_native_ranging_result
#endif
    b L_primary_return
L_primary_7fbdc60:
    cmp x22, #0x26
    b.ne L_primary_return
    ldr x0, [x19, #0x248]
    cbz x0, L_primary_return
    cmp w20, #0x12
    b.ne L_primary_7fbde30
    add x2, x21, #6
    mov x1, x21
    bl _n51_wifi_family_native_primary_ap_associated
    b L_primary_return
L_primary_7fbdc88:
    mov x0, x19
    bl _n51_wifi_family_native_primary_update_bssid
    ldr x0, [x19, #0x290]
    ldr x8, [x0]
    ldr x8, [x8, #0x540]
    adrp x2, _n51_wifi_family_native_primary_update_legacy_link_action@GOTPAGE
    ldr x2, [x2, _n51_wifi_family_native_primary_update_legacy_link_action@GOTPAGEOFF]
    b L_primary_7fbddf0
L_primary_7fbdca8:
    mov x0, x19
    bl _n51_wifi_family_native_primary_update_ssid
    b L_primary_return
L_primary_7fbdcb4:
    mov x0, x19
    bl _n51_wifi_family_native_primary_update_bssid
    ldr x0, [x19, #0x290]
    ldr x8, [x0]
    ldr x8, [x8, #0x540]
    adrp x2, _n51_wifi_family_native_primary_update_legacy_link_action@GOTPAGE
    ldr x2, [x2, _n51_wifi_family_native_primary_update_legacy_link_action@GOTPAGEOFF]
    mov x1, x19
    mov x3, x19
    mov x4, #0
    mov x5, #0
    mov x6, #0
    mov x7, #0
    blr x8
    ldr x8, [x19]
    ldr x8, [x8, #0x1e8]
    mov x0, x19
    mov x1, #0
    blr x8
    adrp x20, L_primary_string_72284a6@PAGE
    add x20, x20, L_primary_string_72284a6@PAGEOFF
    stp x0, x20, [sp]
    adrp x0, L_primary_string_722847e@PAGE
    add x0, x0, L_primary_string_722847e@PAGEOFF
    bl _IOLog
    str wzr, [sp, #0x20]
    adrp x0, L_primary_string_72282f2@PAGE
    add x0, x0, L_primary_string_72282f2@PAGEOFF
    orr w2, wzr, #0x4
    add x1, sp, #0x20
    bl _PE_parse_boot_argn
    cbnz w0, L_primary_return
    ldr w8, [x19, #0x1f0]
    cmp w8, #1
    b.ne L_primary_return
    ldr x21, [x19, #0x1e8]
    ldr x8, [x19]
    ldr x8, [x8, #0x1e8]
    mov x0, x19
    mov x1, #0
    blr x8
    cbz x21, L_primary_7fbde64
    stp x0, x20, [sp]
    adrp x2, L_primary_string_72284b2@PAGE
    add x2, x2, L_primary_string_72284b2@PAGEOFF
    orr x1, xzr, #0x10000000000000
    mov x0, x19
    bl _n51_wifi_family_native_primary_feature_log
    ldr x0, [x19, #0x1e8]
    ldr x8, [x0]
    ldr x8, [x8, #0xf0]
    mov w1, #0
    blr x8
    b L_primary_return
L_primary_7fbdd8c:
#ifdef N51_WLAN_PRIMARY_NATIVE_SCAN_STATE
    ldr x0, [x19, #0x2c8]
    orr w1, wzr, #0x1
    bl L_primary_update_association_state
#endif
    ldr x0, [x19, #0x290]
    orr w1, wzr, #0x3
    mov w2, #0
    bl L_primary_notify_link_state
#ifndef N51_WLAN_PRIMARY_NATIVE_SCAN_STATE
    ldr x0, [x19, #0x2c8]
    orr w1, wzr, #0x1
    bl L_primary_update_association_state
#endif
    b L_primary_return
L_primary_7fbddac:
    orr w1, wzr, #0x1
    mov x0, x19
    bl L_primary_update_supported_channels
    b L_primary_return
L_primary_7fbddbc:
    ldr x0, [x19, #0x2c8]
    mov w1, #0
    bl L_primary_update_association_state
    ldr x0, [x19, #0x290]
    orr w1, wzr, #0x2
    mov w2, #0
    bl L_primary_notify_link_state
    b L_primary_return
L_primary_7fbdddc:
    ldr x0, [x19, #0x290]
    ldr x8, [x0]
    ldr x8, [x8, #0x540]
    adr x2, L_primary_roam_action
    nop
L_primary_7fbddf0:
    mov x1, x19
    mov x3, x19
    mov x4, #0
    mov x5, #0
    mov x6, #0
    mov x7, #0
    blr x8
    b L_primary_return
#if !N51_WLAN_RANGING_NOTIFICATION_BYTES
L_primary_7fbde10:
    cmp x22, #0x14
    b.ne L_primary_return
    cbz x21, L_primary_return
    ldr x8, [x19, #0x290]
    ldr x0, [x8, #0x3b8]
    mov x1, x21
    bl _n51_wifi_family_native_ranging_auth
    b L_primary_return
#endif
L_primary_7fbde30:
    mov x1, x21
    bl _n51_wifi_family_native_primary_ap_disassociated
L_primary_return:
    ldur x8, [x29, #-0x28]
    adrp x9, ___stack_chk_guard@GOTPAGE
    ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
    ldr x9, [x9]
    cmp x9, x8
    b.ne L_primary_7fbde80
    ldp x29, x30, [sp, #0x60]
    ldp x20, x19, [sp, #0x50]
    ldp x22, x21, [sp, #0x40]
    add sp, sp, #0x70
    ret
L_primary_7fbde64:
    stp x0, x20, [sp]
    adrp x2, L_primary_string_722851b@PAGE
    add x2, x2, L_primary_string_722851b@PAGEOFF
    orr x1, xzr, #0x10000000000000
    mov x0, x19
    bl _n51_wifi_family_native_primary_feature_log
    b L_primary_return
L_primary_7fbde80:
    bl ___stack_chk_fail

.section __TEXT_EXEC,__switch,regular
.p2align 2
/* 16H88 switch for message IDs 72 through 80. */
L_primary_payload_dispatch:
    .long L_primary_7fbd520 - L_primary_payload_dispatch
    .long L_primary_7fbd770 - L_primary_payload_dispatch
    .long L_primary_7fbd7d8 - L_primary_payload_dispatch
    .long L_primary_7fbd840 - L_primary_payload_dispatch
    .long L_primary_7fbd8a8 - L_primary_payload_dispatch
    .long L_primary_deliver - L_primary_payload_dispatch
    .long L_primary_7fbd910 - L_primary_payload_dispatch
    .long L_primary_deliver - L_primary_payload_dispatch
    .long L_primary_7fbd978 - L_primary_payload_dispatch

/* 16H88 switch for message IDs 1 through 19. */
L_primary_event_dispatch:
    .long L_primary_7fbdc88 - L_primary_event_dispatch
    .long L_primary_7fbdca8 - L_primary_event_dispatch
    .long L_primary_7fbdcb4 - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_7fbdba8 - L_primary_event_dispatch
    .long L_primary_7fbdba8 - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_7fbdd8c - L_primary_event_dispatch
    .long L_primary_7fbddac - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_7fbddbc - L_primary_event_dispatch
    .long L_primary_return - L_primary_event_dispatch
    .long L_primary_7fbdc60 - L_primary_event_dispatch
    .long L_primary_7fbdc60 - L_primary_event_dispatch

.section __TEXT,__text,regular,pure_instructions
/* Gate action and backend fallback */
L_primary_gated_delivery:
    stp x22, x21, [sp, #-0x30]!
    stp x20, x19, [sp, #0x10]
    stp x29, x30, [sp, #0x20]
    add x29, sp, #0x20
    mov x19, x2
    mov x20, x0
    ldr w21, [x1]
    cbz x3, L_primary_7fbe060
    ldr x22, [x3]
    cbnz x20, L_primary_7fbe068
    b L_primary_7fbe0a0
L_primary_7fbe060:
    mov x22, #0
    cbz x20, L_primary_7fbe0a0
L_primary_7fbe068:
    ldr x0, [x20, #0x148]
    cbz x0, L_primary_7fbe08c
    ldr x8, [x0]
    ldr x8, [x8, #N51_WLAN_PRIMARY_BACKEND_EVENT_METHOD]
    mov x1, x21
    mov x2, x19
    mov x3, x22
    blr x8
    cbz w0, L_primary_7fbe0a0
L_primary_7fbe08c:
    mov x1, x21
    mov x0, x20
    mov x2, x19
    mov x3, x22
    bl L_primary_post_wire
L_primary_7fbe0a0:
    mov w0, #0
    ldp x29, x30, [sp, #0x20]
    ldp x20, x19, [sp, #0x10]
    ldp x22, x21, [sp], #0x30
    ret

/* Direct KEV delivery and IOReturn mapping */
L_primary_post_wire:
    sub sp, sp, #0x170
    stp x24, x23, [sp, #0x130]
    stp x22, x21, [sp, #0x140]
    stp x20, x19, [sp, #0x150]
    stp x29, x30, [sp, #0x160]
    add x29, sp, #0x160
    mov x21, x3
    mov x19, x2
    mov x22, x1
    mov x20, x0
    adrp x8, ___stack_chk_guard@GOTPAGE
    ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
    ldr x8, [x8]
    stur x8, [x29, #-0x38]
    bl _n51_wifi_family_native_primary_interface_name
    ldr x4, [x20, #0x290]
    mov x1, x22
    mov x2, x19
    mov x3, x21
    bl _n51_wifi_family_native_post_wire
    mov x23, x0
    cbz w0, L_primary_7fbe1e8
    mov w8, #0x2bc
    movk w8, #0xe000, lsl #16
    cmp w23, #0x28
    add w9, w8, #0x25
    csel w9, w8, w9, ne
    cmp w23, #0xc
    csinc w19, w9, w8, ne
    ldr x8, [x20]
    ldr x8, [x8, #0x470]
    mov x1, x19
    mov x0, x20
    blr x8
    stp x23, x0, [sp, #0x10]
    stp x22, x21, [sp]
    adrp x2, L_primary_string_72325a5@PAGE
    add x2, x2, L_primary_string_72325a5@PAGEOFF
    add x0, sp, #0x28
    orr w1, wzr, #0x100
    bl _snprintf
    ldr x0, [x20, #0x290]
    ldr x8, [x0]
// 0xfffffff007fbe160: controller diagnostic dispatch
ldr x8, [x8, #0x8d0]
// Keep the donor selector and remaining arguments.
    mov w1, #0x2805
    movk w1, #0xe082, lsl #16
    add x2, sp, #0x28
    mov w3, #0
    blr x8
    ldr w8, [x20, #0x240]
    cbnz w8, L_primary_7fbe1b8
    str wzr, [sp, #0x24]
    adrp x0, L_primary_string_72325e1@PAGE
    add x0, x0, L_primary_string_72325e1@PAGEOFF
    orr w2, wzr, #0x4
    add x1, sp, #0x24
    bl _PE_parse_boot_argn
    cbz w0, L_primary_7fbe1b0
    ldr w8, [sp, #0x24]
    cbz w8, L_primary_7fbe1b0
    adrp x0, L_primary_string_72286b0@PAGE
    add x0, x0, L_primary_string_72286b0@PAGEOFF
    bl _panic
L_primary_7fbe1b0:
    orr w8, wzr, #0x1
    str w8, [x20, #0x240]
L_primary_7fbe1b8:
    ldr x20, [x20, #0x290]
    ldr x8, [x20]
    ldr x8, [x8, #0x470]
    mov x1, x19
    mov x0, x20
    blr x8
    str x0, [sp]
    adrp x1, L_primary_string_722d495@PAGE
    add x1, x1, L_primary_string_722d495@PAGEOFF
    mov x0, x20
    bl _n51_wifi_family_native_controller_log
    b L_primary_7fbe1ec
L_primary_7fbe1e8:
    mov x19, x23
L_primary_7fbe1ec:
    ldur x8, [x29, #-0x38]
    adrp x9, ___stack_chk_guard@GOTPAGE
    ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
    ldr x9, [x9]
    cmp x9, x8
    b.ne L_primary_7fbe220
    mov x0, x19
    ldp x29, x30, [sp, #0x160]
    ldp x20, x19, [sp, #0x150]
    ldp x22, x21, [sp, #0x140]
    ldp x24, x23, [sp, #0x130]
    add sp, sp, #0x170
    ret
L_primary_7fbe220:
    bl ___stack_chk_fail

/* Controller link notification through the primary interface and native scan-state backend */
L_primary_notify_link_state:
    stp x22, x21, [sp, #-0x30]!
    stp x20, x19, [sp, #0x10]
    stp x29, x30, [sp, #0x20]
    add x29, sp, #0x20
    mov x19, x2
    mov x20, x1
    mov x21, x0
    ldr x8, [x0]
    ldr x8, [x8, #N51_WLAN_PRIMARY_GETTER]
    blr x8
    cbz x0, L_primary_7fb9938
    ldr x8, [x21]
    ldr x8, [x8, #N51_WLAN_PRIMARY_GETTER]
    mov x0, x21
    blr x8
    ldr x0, [x0, #N51_WLAN_PRIMARY_MONITOR]
    cbz x0, L_primary_7fb9938
#ifdef N51_WLAN_PRIMARY_MONITOR_STATE
    ldr x8, [x0, #N51_WLAN_PRIMARY_MONITOR_STATE]
    ldr w8, [x8, #N51_WLAN_PRIMARY_SCAN_METRIC]
#else
    ldr w8, [x0, #N51_WLAN_PRIMARY_SCAN_METRIC]
#endif
    cmp w8, #3
    b.eq L_primary_7fb9938
    bl _n51_wifi_family_native_primary_restore_scan_metric
L_primary_7fb9938:
    ldr x0, [x21, #N51_WLAN_PRIMARY_SCAN_VIF]
#ifdef N51_WLAN_PRIMARY_SCAN_VIF_SECOND
    cbz x0, L_primary_notify_secondary_scan
    mov x1, x20
    mov w2, #0
    mov x4, x19
    mov x3, #0
    bl _n51_wifi_native_vif_scan_state13
L_primary_notify_secondary_scan:
    ldr x0, [x21, #N51_WLAN_PRIMARY_SCAN_VIF_SECOND]
#endif
    cbz x0, L_primary_7fb9960
    mov x1, x20
    mov w2, #0
    mov x4, x19
    mov x3, #0
    ldp x29, x30, [sp, #0x20]
    ldp x20, x19, [sp, #0x10]
    ldp x22, x21, [sp], #0x30
    b _n51_wifi_native_vif_scan_state13
L_primary_7fb9960:
    ldp x29, x30, [sp, #0x20]
    ldp x20, x19, [sp, #0x10]
    ldp x22, x21, [sp], #0x30
    ret

/* Request type51 country and type27 supported-channel properties */
L_primary_update_supported_channels:
    stp x26, x25, [sp, #-0x50]!
    stp x24, x23, [sp, #0x10]
    stp x22, x21, [sp, #0x20]
    stp x20, x19, [sp, #0x30]
    stp x29, x30, [sp, #0x40]
    add x29, sp, #0x40
    sub sp, sp, #0x630
    mov x20, x1
    mov x19, x0
    orr w8, wzr, #0x1
    stur x8, [x29, #-0x48]
    ldr x0, [x0, #0x290]
    mov w1, #0x69c9
    movk w1, #0xc030, lsl #16
    mov w2, #0x33
    sub x4, x29, #0x48
    mov x3, x19
    bl _n51_wifi_family_native_primary_request_ioctl
    cbz w0, L_primary_7fbe488
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722856f@PAGE
    add x1, x1, L_primary_string_722856f@PAGEOFF
    mov x0, x19
    blr x8
    b L_primary_7fbe5e4
L_primary_7fbe488:
    sub x21, x29, #0x4c
    sub x0, x29, #0x4c
    orr w1, wzr, #0x4
    bl _bzero
    ldurb w8, [x29, #-0x42]
    sturb w8, [x29, #-0x4a]
    ldurh w8, [x29, #-0x44]
    sturh w8, [x29, #-0x4c]
    ldr x8, [x19]
    ldr x8, [x8, #0xd0]
    adrp x1, L_primary_string_722856f@PAGE
    add x1, x1, L_primary_string_722856f@PAGEOFF
    sub x2, x29, #0x4c
    mov x0, x19
    blr x8
    cbz w20, L_primary_7fbe5e4
    mov x0, x19
    bl _n51_wifi_family_native_primary_interface_name
    stp x0, x21, [sp]
    adrp x0, L_primary_string_7228582@PAGE
    add x0, x0, L_primary_string_7228582@PAGEOFF
    bl _IOLog
    add x8, sp, #0x18
    orr x0, x8, #4
    mov w1, #0x604
    bl _bzero
    orr w8, wzr, #0x1
    str w8, [sp, #0x18]
    ldr x0, [x19, #0x290]
    mov w1, #0x69c9
    movk w1, #0xc030, lsl #16
    mov w2, #0x1b
    add x4, sp, #0x18
    mov x3, x19
    bl _n51_wifi_family_native_primary_request_ioctl
    cbnz w0, L_primary_7fbe5e4
    mov x0, x19
    bl _n51_wifi_family_native_primary_interface_name
    str x0, [sp]
    adrp x0, L_primary_string_72285a9@PAGE
    add x0, x0, L_primary_string_72285a9@PAGEOFF
    bl _n51_wifi_family_native_primary_report_begin
    cbz x0, L_primary_7fbe5e4
    mov x20, x0
    ldr w8, [sp, #0x1c]
    cbz w8, L_primary_7fbe5cc
    mov x22, #0
    add x23, sp, #0x18
    add x24, x23, #0xc
    orr w25, wzr, #0xc
    adrp x21, L_primary_string_72285c0@PAGE
    add x21, x21, L_primary_string_72285c0@PAGEOFF
L_primary_7fbe558:
    cbz x22, L_primary_7fbe58c
    mov x9, #0
    madd x10, x22, x25, x23
    ldr w10, [x10, #0xc]
    mov x11, x24
L_primary_7fbe56c:
    ldr w12, [x11]
    cmp w12, w10
    b.eq L_primary_7fbe590
    add x9, x9, #1
    add x11, x11, #0xc
    cmp x22, x9
    b.hi L_primary_7fbe56c
    b L_primary_7fbe590
L_primary_7fbe58c:
    mov w9, #0
L_primary_7fbe590:
    cmp x22, w9, uxtw
    b.ne L_primary_7fbe5b4
    madd x8, x22, x25, x23
    ldr w8, [x8, #0xc]
    str x8, [sp]
    mov x0, x20
    mov x1, x21
    bl _n51_wifi_family_native_primary_report_append
    ldr w8, [sp, #0x1c]
L_primary_7fbe5b4:
    add x22, x22, #1
    cmp x22, #0x7f
    b.hi L_primary_7fbe5cc
    mov w9, w8
    cmp x22, x9
    b.lo L_primary_7fbe558
L_primary_7fbe5cc:
    mov x0, x20
    bl _n51_wifi_family_native_primary_report_end
    ldr x8, [x20]
    ldr x8, [x8, #0x28]
    mov x0, x20
    blr x8
L_primary_7fbe5e4:
    ldr x8, [x19]
    ldr x8, [x8, #0x2a0]
    mov w1, #0
    mov x0, x19
    blr x8
    add sp, sp, #0x630
    ldp x29, x30, [sp, #0x40]
    ldp x20, x19, [sp, #0x30]
    ldp x22, x21, [sp, #0x20]
    ldp x24, x23, [sp, #0x10]
    ldp x26, x25, [sp], #0x50
    ret

/* Association cache update, original primary event15 and timer flow */
L_primary_update_association_state:
#ifdef N51_WLAN_PRIMARY_NATIVE_SCAN_STATE
    b _n51_wifi_family_native_primary_association_state
#else
    sub sp, sp, #0x70
    stp x26, x25, [sp, #0x20]
    stp x24, x23, [sp, #0x30]
    stp x22, x21, [sp, #0x40]
    stp x20, x19, [sp, #0x50]
    stp x29, x30, [sp, #0x60]
    add x29, sp, #0x60
    mov x20, x1
    mov x19, x0
    ldr x24, [x0, #0x18]
    add x8, sp, #0x10
    add x1, x8, #8
    add x0, sp, #0x10
    bl _clock_get_calendar_nanotime
    cbz w20, L_primary_7fc8354
    ldr x20, [x19, #0x10]
    cbz x20, L_primary_7fc8358
    mov w8, #0x1300
L_primary_7fc8340:
    ldrb w9, [x20, x8]
    cbnz w9, L_primary_7fc8358
    ldr x20, [x20]
    cbnz x20, L_primary_7fc8340
    b L_primary_7fc8358
L_primary_7fc8354:
    mov x20, #0
L_primary_7fc8358:
    ldp x0, x3, [x19, #0x50]
    mov w1, #0x69c9
    movk w1, #0xc030, lsl #16
    mov w2, #0xb
    add x4, sp, #8
    bl _n51_wifi_family_native_primary_request_ioctl
    mov w23, #0
    cbz w0, L_primary_7fc8440
L_primary_7fc8378:
    cbz x20, L_primary_7fc83ac
L_primary_7fc837c:
    ldr x8, [x20, #0x1310]
    cbz x8, L_primary_7fc8394
    ldr x9, [x20, #0x1308]
L_primary_7fc8388:
    str x9, [x8, #0x18]
    ldr x8, [x8]
    cbnz x8, L_primary_7fc8388
L_primary_7fc8394:
    mov w8, #0x1300
    strb wzr, [x20, x8]
    ldr x0, [x19, #0x50]
    mov w1, #0xa
    mov w2, #0
    bl L_primary_notify_link_state
L_primary_7fc83ac:
    tbz w23, #0, L_primary_7fc83c4
    ldr x0, [x19, #0x58]
    orr w1, wzr, #0xf
    mov x2, #0
    mov x3, #0
    bl _n51_wifi_family_post_primary12
L_primary_7fc83c4:
    cbnz x24, L_primary_7fc8424
    ldr x8, [x19, #0x18]
    cbz x8, L_primary_7fc8424
    ldr x8, [x19, #0x58]
    cbz x8, L_primary_7fc8408
    ldrb w8, [x8, #0x280]
    tbz w8, #3, L_primary_7fc8408
    ldr w8, [x19, #0x20]
    str x8, [sp]
    adrp x20, L_primary_string_722c98c@PAGE
    add x20, x20, L_primary_string_722c98c@PAGEOFF
    mov x0, x20
    bl _IOLog
    ldr w8, [x19, #0x20]
    str x8, [sp]
    mov x0, x20
    bl _n51_wifi_family_native_primary_scan_cache_log
L_primary_7fc8408:
    ldr x0, [x19, #0x68]
    ldr w1, [x19, #0x20]
    ldr x8, [x0]
    ldr x8, [x8, #0x100]
    mov w2, #0xca00
    movk w2, #0x3b9a, lsl #16
    blr x8
L_primary_7fc8424:
    ldp x29, x30, [sp, #0x60]
    ldp x20, x19, [sp, #0x50]
    ldp x22, x21, [sp, #0x40]
    ldp x24, x23, [sp, #0x30]
    ldp x26, x25, [sp, #0x20]
    add sp, sp, #0x70
    ret
L_primary_7fc8440:
    mov w8, #0x1308
    add x25, x20, x8
    adrp x21, L_primary_string_722c8ea@PAGE
    add x21, x21, L_primary_string_722c8ea@PAGEOFF
L_primary_7fc8450:
    orr w0, wzr, #0xc0
    bl _IOMalloc
    cbz x0, L_primary_7fc8378
    mov x22, x0
    orr w1, wzr, #0xc0
    bl _bzero
    add x0, x22, #0x18
    ldr x1, [sp, #8]
    mov w2, #0x98
    mov w3, #0xa8
    bl ___memcpy_chk
    ldr x0, [sp, #8]
    ldrh w8, [x0, #0x8a]
    cbz x8, L_primary_7fc84b8
    mov x0, x8
    bl _IOMalloc
    str x0, [x22, #0xa8]
    cbz x0, L_primary_7fc857c
    ldr x8, [sp, #8]
    ldrh w9, [x8, #0x8a]
    strh w9, [x22, #0xa2]
    ldr x1, [x8, #0x90]
    ldrh w2, [x8, #0x8a]
    bl _memmove
    ldr x0, [sp, #8]
    b L_primary_7fc84bc
L_primary_7fc84b8:
    str xzr, [x22, #0xa8]
L_primary_7fc84bc:
    ldr x8, [sp, #0x10]
    str x8, [x22, #0xb8]
    bl L_primary_classify_scan_result
    str w0, [x22, #0xb0]
    mov x0, x19
    mov x1, x22
    mov x2, x20
    bl _n51_wifi_family_native_primary_scan_cache_insert
    cbz x20, L_primary_7fc8538
    orr w0, wzr, #0x18
    bl _IOMalloc
    cbz x0, L_primary_7fc8538
    mov x23, x0
    str x22, [x0, #0x10]
    ldr w8, [x22, #0x10]
    cmn w8, #1
    b.eq L_primary_7fc8508
    add w8, w8, #1
    str w8, [x22, #0x10]
L_primary_7fc8508:
    ldr x9, [x25]
    cbz x9, L_primary_7fc852c
    mov x8, x9
    ldr x10, [x8, #8]!
    cmp x10, x25
    b.ne L_primary_7fc855c
    str x9, [x23]
L_primary_7fc8524:
    str x23, [x8]
    b L_primary_7fc8530
L_primary_7fc852c:
    str xzr, [x23]
L_primary_7fc8530:
    str x23, [x25]
    str x25, [x23, #8]
L_primary_7fc8538:
    ldp x0, x3, [x19, #0x50]
    mov w1, #0x69c9
    movk w1, #0xc030, lsl #16
    mov w2, #0xb
    add x4, sp, #8
    bl _n51_wifi_family_native_primary_request_ioctl
    orr w23, wzr, #0x1
    cbz w0, L_primary_7fc8450
    b L_primary_7fc8378
L_primary_7fc855c:
    str x25, [sp]
    mov x0, x21
    bl _panic
    ldr x8, [x25]
    str x8, [x23]
    cbz x8, L_primary_7fc8530
    add x8, x8, #8
    b L_primary_7fc8524
L_primary_7fc857c:
    orr w1, wzr, #0xc0
    mov x0, x22
    bl _IOFree
    cbnz x20, L_primary_7fc837c
    b L_primary_7fc83ac
#endif

/* Donor scan-result classification */
L_primary_classify_scan_result:
    ldrb w12, [x0, #0x22]
    cbz x12, L_primary_7fc5ee4
    mov w2, #0
    mov w9, #0
    mov w10, #0
    mov w8, #0
    mov x13, #0
    add x14, x0, #0x24
    orr w15, wzr, #0x1
    mov x16, #0x1240
    movk x16, #0x104, lsl #16
    movk x16, #0x10, lsl #32
    movk x16, #0x41, lsl #48
    mov w17, #0x826
    mov x1, #0x400000
    movk x1, #2, lsl #32
    b L_primary_7fc5e60
L_primary_7fc5e44:
    lsl x11, x15, x3
    tst x11, x1
    b.eq L_primary_7fc5e58
    orr w10, wzr, #0x1
    b L_primary_7fc5e80
L_primary_7fc5e58:
    orr w8, wzr, #0x1
    b L_primary_7fc5e80
L_primary_7fc5e60:
    ldr w3, [x14, x13, lsl #2]
    cmp w3, #0x36
    b.hi L_primary_7fc5e58
    orr w11, wzr, #0x1
    lsl x4, x15, x3
    tst x4, x16
    b.eq L_primary_7fc5e90
    orr w9, wzr, #0x1
L_primary_7fc5e80:
    tst w2, #0xff
    b.eq L_primary_7fc5ebc
    mov x11, x2
    b L_primary_7fc5e9c
L_primary_7fc5e90:
    lsl x4, x15, x3
    tst x4, x17
    b.eq L_primary_7fc5e44
L_primary_7fc5e9c:
    tst w9, #0xff
    b.eq L_primary_7fc5ec4
    tst w10, #0xff
    b.eq L_primary_7fc5ecc
    tst w8, #0xff
    b.ne L_primary_7fc5ef4
    mov w8, #0
    b L_primary_7fc5ed0
L_primary_7fc5ebc:
    mov w11, #0
    b L_primary_7fc5ed0
L_primary_7fc5ec4:
    mov w9, #0
    b L_primary_7fc5ed0
L_primary_7fc5ecc:
    mov w10, #0
L_primary_7fc5ed0:
    add x13, x13, #1
    mov x2, x11
    cmp x13, x12
    b.lo L_primary_7fc5e60
    b L_primary_7fc5ef4
L_primary_7fc5ee4:
    mov w11, #0
    mov w9, #0
    mov w10, #0
    mov w8, #0
L_primary_7fc5ef4:
    ldr x13, [x0, #0x90]
    cbz x13, L_primary_7fc6000
    ldrh w14, [x0, #0x8a]
    cmp w14, #3
    b.hs L_primary_7fc5f10
    mov w12, #0
    b L_primary_7fc5fa4
L_primary_7fc5f10:
    mov x12, x14
    mov x15, x13
L_primary_7fc5f18:
    ldrb w16, [x15]
    cmp w16, #0x3d
    b.ne L_primary_7fc5f40
    sub w17, w12, #2
    ldrb w1, [x15, #1]
    add w16, w1, #2
    cmp w17, w1
    ccmp w16, #0x17, #0, ge
    b.ls L_primary_7fc5f48
    b L_primary_7fc5f60
L_primary_7fc5f40:
    ldrb w16, [x15, #1]
    add w16, w16, #2
L_primary_7fc5f48:
    sub w12, w12, w16
    add x15, x15, x16
    cmp w12, #2
    b.gt L_primary_7fc5f18
    mov w12, #0
    b L_primary_7fc5f64
L_primary_7fc5f60:
    orr w12, wzr, #0x1
L_primary_7fc5f64:
    ldrb w15, [x13]
    cmp w15, #0xbf
    b.ne L_primary_7fc5f8c
    sub w16, w14, #2
    ldrb w17, [x13, #1]
    add w15, w17, #2
    cmp w16, w17
    ccmp w15, #0xd, #0, ge
    b.ls L_primary_7fc5f94
    b L_primary_7fc6054
L_primary_7fc5f8c:
    ldrb w15, [x13, #1]
    add w15, w15, #2
L_primary_7fc5f94:
    sub w14, w14, w15
    add x13, x13, x15
    cmp w14, #2
    b.gt L_primary_7fc5f64
L_primary_7fc5fa4:
    mov w13, #0
L_primary_7fc5fa8:
    ldr w14, [x0, #0xc]
    tst w14, #0x18
    b.eq L_primary_7fc6000
    tbnz w14, #4, L_primary_7fc6008
    tbz w14, #3, L_primary_7fc602c
    and w11, w11, #0xff
    orr w14, w8, w9
    cmp w12, #0
    orr w15, wzr, #0x4
    csel w15, wzr, w15, ne
    tst w14, #0xff
    ccmp w11, #0, #4, eq
    csel w11, w15, wzr, ne
    orr w9, w10, w9
    tst w9, #0xff
    b.eq L_primary_7fc6030
    tst w8, #0xff
    b.ne L_primary_7fc6030
    orr w8, w11, #8
    cmp w12, #0
    csel w11, w11, w8, ne
    b L_primary_7fc6030
L_primary_7fc6000:
    mov w0, #0
    ret
L_primary_7fc6008:
    tst w9, #0xff
    b.eq L_primary_7fc602c
    orr w8, w8, w11
    tst w12, w13
    orr w9, wzr, #0x2
    csel w9, wzr, w9, ne
    tst w8, #0xff
    csel w11, wzr, w9, ne
    b L_primary_7fc6030
L_primary_7fc602c:
    mov w11, #0
L_primary_7fc6030:
    orr w8, w11, #0x10
    cmp w12, #0
    csel w8, w8, w11, ne
    orr w9, w8, #0x80
    cmp w13, #0
    csel w8, w9, w8, ne
    cmp w12, #0
    csel w0, w11, w8, eq
    ret
L_primary_7fc6054:
    orr w13, wzr, #0x1
    b L_primary_7fc5fa8

/* Primary event39 gate action */
.globl _n51_wifi_family_primary_roam_action12
_n51_wifi_family_primary_roam_action12:
L_primary_roam_action:
    stp x29, x30, [sp, #-0x10]!
    mov x29, sp
    bl L_primary_update_roam_report
    mov w0, #0
    ldp x29, x30, [sp], #0x10
    ret

/* Roam report with the donor request156 response layout */
L_primary_update_roam_report:
    sub sp, sp, #0x90
    stp x24, x23, [sp, #0x50]
    stp x22, x21, [sp, #0x60]
    stp x20, x19, [sp, #0x70]
    stp x29, x30, [sp, #0x80]
    add x29, sp, #0x80
    mov x19, x0
    adrp x8, ___stack_chk_guard@GOTPAGE
    ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
    ldr x8, [x8]
    stur x8, [x29, #-0x38]
    ldr x8, [x0, #0x210]
    cbnz x8, L_primary_7fbeac8
    mov x0, x19
    bl _n51_wifi_family_native_primary_initialize_roam_rate
L_primary_7fbeac8:
    add x0, sp, #0x18
    orr w2, wzr, #0x1c
    mov w1, #0
    bl _memset
    ldr x0, [x19, #0x290]
    mov w1, #0x69c9
    movk w1, #0xc030, lsl #16
    mov w2, #0x9c
    add x4, sp, #0x18
    mov x3, x19
    bl _n51_wifi_family_native_primary_request_ioctl
    ldrh w20, [sp, #0x20]
    ldrsb x21, [sp, #0x24]
    ldr x0, [x19, #0x2d0]
    cbz x0, L_primary_7fbeb18
    ldrsh x1, [sp, #0x1c]
    bl _n51_wifi_family_native_primary_report_roam_rssi
    ldr x0, [x19, #0x2d0]
    mov x1, x20
    bl _n51_wifi_family_native_primary_report_roam_channel
L_primary_7fbeb18:
    ldr x0, [x19, #0x290]
    mov w1, #0x69c9
    movk w1, #0xc030, lsl #16
    mov w2, #0xb5
    add x4, sp, #0x10
    mov x3, x19
    bl _n51_wifi_family_native_primary_request_ioctl
    orr w8, w20, w0
    cmp w8, #0
    orr w8, wzr, #0x1e
    csel w20, w8, w20, eq
    cbz w0, L_primary_7fbeb88
    ldr x8, [x19, #0x210]
    mov w9, #0xf981
    movk w9, #0x337, lsl #16
    cmp x8, x9
    b.lo L_primary_7fbeb98
    ldr x0, [x19, #0x290]
    add x22, sp, #0x38
    mov w1, #0x69c9
    movk w1, #0xc030, lsl #16
    mov w2, #0x42
    add x4, sp, #0x38
    mov x3, x19
    bl _n51_wifi_family_native_primary_request_ioctl
    cbz w0, L_primary_7fbed9c
    mov w22, #0
    b L_primary_7fbedc0
L_primary_7fbeb88:
    mov w8, #0xa
    adrp x9, _n51_wifi_family_native_primary_roam_rate_default@GOTPAGE
    ldr x9, [x9, _n51_wifi_family_native_primary_roam_rate_default@GOTPAGEOFF]
    b L_primary_7fbebc4
L_primary_7fbeb98:
    adrp x9, _n51_wifi_family_native_primary_roam_rate_low@GOTPAGE
    ldr x9, [x9, _n51_wifi_family_native_primary_roam_rate_low@GOTPAGEOFF]
    adrp x10, _n51_wifi_family_native_primary_roam_rate_mid@GOTPAGE
    ldr x10, [x10, _n51_wifi_family_native_primary_roam_rate_mid@GOTPAGEOFF]
    mov w11, #0xd8c0
    movk w11, #0xa7, lsl #16
    cmp x8, x11
    csel x9, x10, x9, hi
    orr w8, wzr, #0x4
    orr w10, wzr, #0x8
    csel w8, w10, w8, hi
L_primary_7fbebc4:
    ldrh w23, [x9, #2]
    ldrh w22, [x9, #4]
L_primary_7fbebcc:
    add x9, x9, #4
L_primary_7fbebd0:
    ldurh w10, [x9, #-4]
    cmp w20, w10
    b.ls L_primary_7fbebe4
    ldurh w23, [x9, #-2]
    ldrh w22, [x9]
L_primary_7fbebe4:
    add x9, x9, #6
    subs x8, x8, #1
    b.ne L_primary_7fbebd0
L_primary_7fbebf0:
    ldr x0, [x19, #0x2d0]
    cbz x0, L_primary_7fbec00
    ldr x1, [x19, #0x210]
    bl _n51_wifi_family_native_primary_report_roam_peak_rate
L_primary_7fbec00:
    ldr w8, [x19, #0x208]
    cmp w8, #1
    b.ne L_primary_7fbec30
    add x0, x19, #0x170
    orr w2, wzr, #0x70
    mov w1, #0
    bl _memset
    mov x20, #0
    adrp x8, L_primary_roam_flags@PAGE
    ldr d0, [x8, L_primary_roam_flags@PAGEOFF]
    str d0, [x19, #0x170]
    b L_primary_7fbec44
L_primary_7fbec30:
    and x8, x23, #0xffff
    mov x9, #0x424000000000
    movk x9, #0xf, lsl #48
    mul x8, x8, x9
    asr x20, x8, #0x20
L_primary_7fbec44:
    ldr x0, [x19, #0x2d0]
    cbz x0, L_primary_7fbec54
    mov x1, x20
    bl _n51_wifi_family_native_primary_report_roam_tx_rate
L_primary_7fbec54:
    mov w8, #0x64
    sub x9, x8, w21, uxth
    mul x9, x20, x9
    lsr x9, x9, #2
    mov x10, #0xf5c3
    movk x10, #0x5c28, lsl #16
    movk x10, #0xc28f, lsl #32
    movk x10, #0x28f5, lsl #48
    umulh x9, x9, x10
    lsr x9, x9, #2
    ldr x11, [x19, #0x218]
    sub x11, x8, x11
    mul x9, x11, x9
    lsr x9, x9, #2
    umulh x9, x9, x10
    lsr x9, x9, #2
    and x11, x22, #0xffff
    mul x12, x20, x11
    lsr x12, x12, #2
    umulh x12, x12, x10
    lsr x21, x12, #2
    mul x9, x9, x11
    lsr x9, x9, #2
    umulh x9, x9, x10
    lsr x9, x9, #2
    ldr x11, [x19, #0x228]
    ldr x12, [x19, #0x220]
    mul x11, x12, x11
    lsr x11, x11, #2
    umulh x11, x11, x10
    sub x8, x8, x11, lsr #2
    mul x8, x9, x8
    lsr x8, x8, #2
    umulh x8, x8, x10
    lsr x20, x8, #2
    adrp x8, _n51_wifi_family_native_primary_set_bandwidths@GOTPAGE
    ldr x8, [x8, _n51_wifi_family_native_primary_set_bandwidths@GOTPAGEOFF]
    nop
    mov x0, x19
    mov x1, x21
    mov x2, x21
    mov x3, x20
    mov x4, x20
    blr x8
    ldr x0, [x19, #0x2d0]
    cbz x0, L_primary_7fbed24
    mov x1, x21
    bl _n51_wifi_family_native_primary_report_roam_rx_effective
    ldr x0, [x19, #0x2d0]
    cbz x0, L_primary_7fbed24
    mov x1, x20
    bl _n51_wifi_family_native_primary_report_roam_tx_effective
L_primary_7fbed24:
    str w20, [x19, #0x17c]
    ldr w8, [x19, #0x170]
    str w20, [x19, #0x19c]
    mov w9, #0x404
    orr w8, w8, w9
    str w8, [x19, #0x170]
    ldr x0, [x19, #0x290]
    ldr x8, [x0]
    ldr x8, [x8, #0x540]
    adrp x2, _n51_wifi_family_native_primary_update_roam_description_action@GOTPAGE
    ldr x2, [x2, _n51_wifi_family_native_primary_update_roam_description_action@GOTPAGEOFF]
    mov x1, x19
    mov x3, x19
    mov x4, #0
    mov x5, #0
    mov x6, #0
    mov x7, #0
    blr x8
    ldur x8, [x29, #-0x38]
    adrp x9, ___stack_chk_guard@GOTPAGE
    ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
    ldr x9, [x9]
    cmp x9, x8
    b.ne L_primary_7fbee50
    ldp x29, x30, [sp, #0x80]
    ldp x20, x19, [sp, #0x70]
    ldp x22, x21, [sp, #0x60]
    ldp x24, x23, [sp, #0x50]
    add sp, sp, #0x90
    ret
L_primary_7fbed9c:
    mov w9, #0
L_primary_7fbeda0:
    mov x8, x9
    add x9, x22, w9, uxtb
    ldrb w10, [x9, #4]
    add w9, w8, #1
    cmp w10, #0xff
    b.eq L_primary_7fbeda0
    and w8, w8, #0xff
    sub w22, w8, #1
L_primary_7fbedc0:
    adrp x8, L_primary_link_properties@PAGE
    nop
    ldr q0, [x8, L_primary_link_properties@PAGEOFF]
    str q0, [sp]
    ldr x0, [x19, #0x290]
    mov w1, #0x69c9
    movk w1, #0xc030, lsl #16
    orr w2, wzr, #0x4
    mov x4, sp
    mov x3, x19
    bl _n51_wifi_family_native_primary_request_ioctl
    ldr w8, [sp, #0xc]
    cmp w22, #1
    csel w9, wzr, w22, hi
    adrp x10, _n51_wifi_family_native_primary_roam_rate_band_flags@GOTPAGE
    ldr x10, [x10, _n51_wifi_family_native_primary_roam_rate_band_flags@GOTPAGEOFF]
    add x10, x10, w9, uxtw #4
    add x11, x10, #8
    adrp x12, _n51_wifi_family_native_primary_roam_rate_band_basic@GOTPAGE
    ldr x12, [x12, _n51_wifi_family_native_primary_roam_rate_band_basic@GOTPAGEOFF]
    add x9, x12, w9, uxtw #4
    add x12, x9, #8
    tst w8, #4
    csel x9, x9, x10, eq
    csel x8, x12, x11, eq
    ldr w8, [x8]
    ldr x9, [x9]
    ldrh w23, [x9, #2]
    ldrh w22, [x9, #4]
    cmp w8, #6
    b.lo L_primary_7fbebf0
    mov w10, #0xaaab
    movk w10, #0xaaaa, lsl #16
    mul x8, x8, x10
    lsr x8, x8, #0x22
    b L_primary_7fbebcc
L_primary_7fbee50:
    bl ___stack_chk_fail

/* Donor monitor records, IOReport counters and diagnostic submission */
L_primary_monitor_report:
    sub sp, sp, #0xf0
    stp x28, x27, [sp, #0x90]
    stp x26, x25, [sp, #0xa0]
    stp x24, x23, [sp, #0xb0]
    stp x22, x21, [sp, #0xc0]
    stp x20, x19, [sp, #0xd0]
    stp x29, x30, [sp, #0xe0]
    add x29, sp, #0xe0
    mov x20, x2
    mov x21, x1
#ifdef N51_WLAN_PRIMARY_SNAPSHOT_STATE
    ldr x19, [x0, #N51_WLAN_PRIMARY_SNAPSHOT_STATE]
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_CCDATA]
#else
    mov x19, x0
    ldr x22, [x0, #0x78]
#endif
    mov x0, x22
    bl _n51_wifi_native_cc_data_debug_available
    tbnz w0, #0, L_primary_7fd369c
#ifdef N51_WLAN_PRIMARY_SNAPSHOT_STATE
    ldr x8, [x22, #0x90]
    ldrb w8, [x8, #8]
#else
    ldrb w8, [x22, #0xe8]
#endif
    cbnz w8, L_primary_7fd369c
    ldr x8, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE]
    ldr x0, [x8, #0x290]
    bl _n51_wifi_family_native_primary_controller_debug_enabled
    cbnz w0, L_primary_7fd369c
L_primary_7fd367c:
    ldp x29, x30, [sp, #0xe0]
    ldp x20, x19, [sp, #0xd0]
    ldp x22, x21, [sp, #0xc0]
    ldp x24, x23, [sp, #0xb0]
    ldp x26, x25, [sp, #0xa0]
    ldp x28, x27, [sp, #0x90]
    add sp, sp, #0xf0
    ret
L_primary_7fd369c:
    mov w8, #0x2bd
    movk w8, #0xe000, lsl #16
    add w0, w8, #5
    cbz x21, L_primary_7fd367c
    cbz x20, L_primary_7fd367c
    mov w8, #0x2bd
    movk w8, #0xe000, lsl #16
    str w8, [sp, #0x14]
    bl _mach_absolute_time
    sub x1, x29, #0x58
    bl _absolutetime_to_nanoseconds
    sub x0, x29, #0x60
    sub x1, x29, #0x64
    bl _clock_get_calendar_microtime
    stp xzr, xzr, [sp, #0x30]
    str xzr, [sp, #0x28]
    mov x0, #0
    stp xzr, xzr, [sp, #0x40]
    stp xzr, xzr, [sp, #0x60]
    mov x24, #0
    mov x28, #0
    mov x26, #0
    adrp x27, L_primary_monitor_tlv_dispatch@PAGE
    add x27, x27, L_primary_monitor_tlv_dispatch@PAGEOFF
    add x22, x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE
    stp xzr, x22, [sp, #0x50]
L_primary_7fd3704:
    add x25, x21, w26, uxtw
    ldp w8, w9, [x25]
    cmp w8, #0xe
    b.hi L_primary_7fd4420
    ldrsw x8, [x27, x8, lsl #2]
    add x8, x8, x27
    br x8
L_primary_7fd3720:
    str x24, [sp, #0x70]
    mov x22, x28
    ldrh w8, [x25, #0x92]
    add x8, x8, #0x98
    cmp x8, x9
    b.ne L_primary_7fd4988
    add x23, x25, #8
    ldr w8, [x23]
    cmp w8, #1
    b.ne L_primary_7fd4988
    mov x28, x27
    mov x24, x0
    mov x27, x9
    ldr x25, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x7400
    movk x8, #0x636e, lsl #16
    movk x8, #0x7353, lsl #32
    movk x8, #0x4173, lsl #48
    orr x1, x8, x0, lsl #56
    orr w2, wzr, #0x1
    mov x0, x25
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldrh w8, [x23, #0x8a]
    cbz w8, L_primary_7fd379c
    add x8, x23, #0x98
    str x8, [x23, #0x90]
L_primary_7fd379c:
    mov x0, x23
    bl L_primary_scan_report_dictionary
    str x0, [sp, #0x48]
    cbz x0, L_primary_7fd4994
    ldr x8, [sp, #0x58]
    mov x9, x27
    mov x27, x28
    mov x28, x22
    mov x22, x8
    ldr x8, [sp, #0x70]
    mov x0, x24
    mov x24, x8
    b L_primary_7fd4420
L_primary_7fd37d0:
    mov x23, x24
    str x9, [sp, #0x70]
    cmp w9, #8
    b.ne L_primary_7fd49c4
    mov x24, x22
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x7400
    movk x8, #0x7369, lsl #16
    movk x8, #0x7353, lsl #32
    movk x8, #0x4173, lsl #48
    orr x1, x8, x0, lsl #56
    orr w2, wzr, #0x1
    mov x0, x22
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldrsw x0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd49e8
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd49f4
    mov x22, x24
    ldr x0, [x24]
    ldr w1, [x25, #8]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    cbz x0, L_primary_7fd4a00
    ldr x0, [x22]
    ldr w1, [x25, #0xc]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x10, x0
    ldrsw x8, [x25]
    cmp w8, #0xe
    b.hi L_primary_7fd42b0
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x0, [x9, x8, lsl #3]
    b L_primary_7fd42c0
L_primary_7fd38a4:
    mov x23, x24
    mov x24, x28
    str x9, [sp, #0x70]
    cmp w9, #8
    b.ne L_primary_7fd4954
    mov x28, x22
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x7500
    movk x8, #0x6561, lsl #16
    b L_primary_7fd3994
L_primary_7fd38e0:
    mov x23, x24
    mov x24, x28
    str x9, [sp, #0x70]
    cmp w9, #8
    b.ne L_primary_7fd4954
    mov x28, x22
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x6100
    movk x8, #0x6973, lsl #16
    b L_primary_7fd3994
L_primary_7fd391c:
    mov x23, x24
    mov x24, x28
    str x9, [sp, #0x70]
    cmp w9, #8
    b.ne L_primary_7fd4954
    mov x28, x22
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x6b00
    movk x8, #0x696e, lsl #16
    movk x8, #0x734c, lsl #32
    b L_primary_7fd3998
L_primary_7fd395c:
    mov x23, x24
    mov x24, x28
    str x9, [sp, #0x70]
    cmp w9, #8
    b.ne L_primary_7fd4954
    mov x28, x22
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x7200
    movk x8, #0x6563, lsl #16
L_primary_7fd3994:
    movk x8, #0x7344, lsl #32
L_primary_7fd3998:
    movk x8, #0x4173, lsl #48
    orr x1, x8, x0, lsl #56
    orr w2, wzr, #0x1
    mov x0, x22
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldrsw x0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd4960
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd496c
    mov x22, x28
    ldr x0, [x28]
    ldr w1, [x25, #8]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4978
    mov x24, x0
    ldr x0, [x22]
    ldr w1, [x25, #0xc]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4980
    mov x10, x0
    ldrsw x8, [x25]
    cmp w8, #0xe
    b.hi L_primary_7fd3a34
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x0, [x9, x8, lsl #3]
    b L_primary_7fd3a44
L_primary_7fd3a34:
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    mov x0, x22
    mov x22, x28
L_primary_7fd3a44:
    ldr x9, [sp, #0x70]
    mov x28, x24
L_primary_7fd3a4c:
    mov x24, x10
    b L_primary_7fd4420
L_primary_7fd3a54:
    str x9, [sp, #0x70]
    cmp w9, #8
    b.ne L_primary_7fd4934
    ldrsw x0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x22]
    ldr w1, [x25, #8]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    cbz x0, L_primary_7fd494c
    ldr x0, [x22]
    ldr w1, [x25, #0xc]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x24, x0
    ldrsw x8, [x25]
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    cmp w8, #0xe
    b.hi L_primary_7fd3ae8
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x22, [x9, x8, lsl #3]
L_primary_7fd3ae8:
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x27, #0x6600
    movk x27, #0x6541, lsl #16
    movk x27, #0x7352, lsl #32
    b L_primary_7fd3bc8
L_primary_7fd3b10:
    str x9, [sp, #0x70]
    cmp w9, #8
    b.ne L_primary_7fd4934
    ldrsw x0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x22]
    ldr w1, [x25, #8]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    cbz x0, L_primary_7fd494c
    ldr x0, [x22]
    ldr w1, [x25, #0xc]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x24, x0
    ldrsw x8, [x25]
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    cmp w8, #0xe
    b.hi L_primary_7fd3ba4
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x22, [x9, x8, lsl #3]
L_primary_7fd3ba4:
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x27, #0x6600
    movk x27, #0x7574, lsl #16
    movk x27, #0x7341, lsl #32
L_primary_7fd3bc8:
    movk x27, #0x4173, lsl #48
    add x8, x27, #0xe00
    orr x1, x8, x0, lsl #56
    ldr w8, [x25, #8]
    cmp w8, #0
    cset w2, eq
    mov x0, x23
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    orr x1, x27, x0, lsl #56
    ldr w8, [x25, #8]
    cmp w8, #0
    cset w2, ne
    mov x0, x23
    bl __ZN16IOSimpleReporter14incrementValueEyx
    mov x0, x22
    ldr x22, [sp, #0x58]
    adrp x27, L_primary_monitor_tlv_dispatch@PAGE
    add x27, x27, L_primary_monitor_tlv_dispatch@PAGEOFF
    b L_primary_7fd4058
L_primary_7fd3c2c:
    cmp w9, #8
    b.ne L_primary_7fd4934
    mov x27, x9
    ldrsw x0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x22]
    ldr w1, [x25, #8]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    cbz x0, L_primary_7fd494c
    ldr x0, [x22]
    ldr w1, [x25, #0xc]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x24, x0
    ldrsw x8, [x25]
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    cmp w8, #0xe
    b.hi L_primary_7fd3cc0
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x22, [x9, x8, lsl #3]
L_primary_7fd3cc0:
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x7400
    movk x8, #0x7373, lsl #16
    movk x8, #0x7341, lsl #32
    movk x8, #0x4173, lsl #48
    orr x1, x8, x0, lsl #56
    ldr w8, [x25, #8]
    cmp w8, #0
    cset w2, eq
    mov x0, x23
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x6600
    movk x8, #0x7364, lsl #16
    movk x8, #0x7341, lsl #32
    movk x8, #0x4173, lsl #48
    add x8, x8, #0xf0, lsl #12
    orr x1, x8, x0, lsl #56
    ldr w8, [x25, #8]
    cmp w8, #0
    cset w2, ne
    b L_primary_7fd4128
L_primary_7fd3d40:
    str x9, [sp, #0x70]
    cmp w9, #0x10
    b.ne L_primary_7fd4934
    ldr w8, [x25, #0x14]
    and x8, x8, #0x1ff
    mov w9, #0x1000
    movk w9, #0xe082, lsl #16
    orr x0, x8, x9
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrsw x0, [x25, #0x10]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x22]
    ldr w8, [x25, #0x14]
    and w8, w8, #0x1ff
    mov w9, #0x1000
    movk w9, #0xe082, lsl #16
    orr w1, w8, w9
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    cbz x0, L_primary_7fd494c
    mov x23, x22
    ldr x0, [x22]
    ldr w1, [x25, #0x10]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x24, x0
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x27, #0x6600
    movk x27, #0x7364, lsl #16
    movk x27, #0x7341, lsl #32
    movk x27, #0x4173, lsl #48
    add x8, x27, #0xe00
    orr x1, x8, x0, lsl #56
    ldr w8, [x25, #0x14]
    cmp w8, #0
    cset w2, eq
    mov x0, x22
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    orr x1, x27, x0, lsl #56
    ldr w8, [x25, #0x14]
    cmp w8, #0
    cset w2, ne
    mov x0, x22
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldrsw x8, [x25]
    cmp w8, #0xe
    b.hi L_primary_7fd42c8
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x0, [x9, x8, lsl #3]
    b L_primary_7fd42d4
L_primary_7fd3e68:
    cmp w9, #0x38
    b.ne L_primary_7fd4934
    mov x27, x9
    ldrsw x0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x22]
    ldr w1, [x25, #8]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    cbz x0, L_primary_7fd494c
    ldr x0, [x22]
    ldr w1, [x25, #0xc]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x24, x0
    str x28, [sp, #0x70]
    ldrsw x8, [x25]
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    cmp w8, #0xe
    b.hi L_primary_7fd3f00
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x22, [x9, x8, lsl #3]
L_primary_7fd3f00:
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x28, #0x6600
    movk x28, #0x6f61, lsl #16
    movk x28, #0x7352, lsl #32
    movk x28, #0x4173, lsl #48
    add x8, x28, #0xe00
    orr x1, x8, x0, lsl #56
    ldr w8, [x25, #8]
    cmp w8, #0
    cset w2, eq
    mov x0, x23
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    orr x1, x28, x0, lsl #56
    ldr w8, [x25, #8]
    cmp w8, #0
    cset w2, ne
    mov x0, x23
    bl __ZN16IOSimpleReporter14incrementValueEyx
    mov x0, x22
    ldr x22, [sp, #0x58]
    ldr x28, [sp, #0x70]
    b L_primary_7fd4138
L_primary_7fd3f84:
    str x9, [sp, #0x70]
    cmp w9, #8
    b.ne L_primary_7fd4934
    ldrsw x0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x22]
    ldr w1, [x25, #8]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    cbz x0, L_primary_7fd494c
    ldr x0, [x22]
    ldr w1, [x25, #0xc]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x24, x0
    ldrsw x8, [x25]
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    cmp w8, #0xe
    b.hi L_primary_7fd4018
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x22, [x9, x8, lsl #3]
L_primary_7fd4018:
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x6e00
    movk x8, #0x7275, lsl #16
    movk x8, #0x7350, lsl #32
    movk x8, #0x4173, lsl #48
    orr x1, x8, x0, lsl #56
    orr w2, wzr, #0x1
    mov x0, x23
    bl __ZN16IOSimpleReporter14incrementValueEyx
    mov x0, x22
    ldr x22, [sp, #0x58]
L_primary_7fd4058:
    ldr x9, [sp, #0x70]
    b L_primary_7fd4420
L_primary_7fd4060:
    cmp w9, #8
    b.ne L_primary_7fd4934
    mov x23, x22
    mov x27, x9
    ldrsw x0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x23]
    ldr w1, [x25, #8]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    cbz x0, L_primary_7fd494c
    ldr x0, [x23]
    ldr w1, [x25, #0xc]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x24, x0
    ldrsw x8, [x25]
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    cmp w8, #0xe
    b.hi L_primary_7fd40f8
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x22, [x9, x8, lsl #3]
L_primary_7fd40f8:
    ldr x23, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x6c00
    movk x8, #0x7570, lsl #16
    movk x8, #0x7353, lsl #32
    movk x8, #0x4173, lsl #48
    orr x1, x8, x0, lsl #56
    orr w2, wzr, #0x1
L_primary_7fd4128:
    mov x0, x23
    bl __ZN16IOSimpleReporter14incrementValueEyx
    mov x0, x22
    ldr x22, [sp, #0x58]
L_primary_7fd4138:
    mov x9, x27
    adrp x27, L_primary_monitor_tlv_dispatch@PAGE
    add x27, x27, L_primary_monitor_tlv_dispatch@PAGEOFF
    b L_primary_7fd4420
L_primary_7fd4148:
    cmp w9, #8
    b.ne L_primary_7fd4934
    mov x23, x9
    ldr w0, [x25, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr w8, [x25, #8]
    cmp w8, #0
    adrp x8, L_primary_string_723067b@PAGE
    add x8, x8, L_primary_string_723067b@PAGEOFF
    adrp x9, L_primary_string_7230676@PAGE
    add x9, x9, L_primary_string_7230676@PAGEOFF
    csel x0, x9, x8, eq
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a08
    mov x9, x0
    ldr w8, [x25, #0xc]
    ldr x0, [x22]
    str x9, [sp, #0x70]
    cbz w8, L_primary_7fd42e0
    and w8, w8, #0x1ff
    mov w9, #0x1000
    movk w9, #0xe082, lsl #16
    add w9, w9, #2, lsl #12
    orr w1, w8, w9
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    b L_primary_7fd42ec
L_primary_7fd41d4:
    str x9, [sp, #0x70]
    cmp w9, #0x1c
    b.ne L_primary_7fd4934
    mov x23, x22
    ldrsw x0, [x25, #0xc]
    orr w1, wzr, #0x20
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x50]
    cbz x0, L_primary_7fd4a14
    ldrsh x0, [x25, #0x10]
    orr w1, wzr, #0x10
    bl __ZN8OSNumber10withNumberEyj
    mov x22, x0
    cbz x0, L_primary_7fd4a20
    ldrsh x0, [x25, #0x12]
    orr w1, wzr, #0x10
    bl __ZN8OSNumber10withNumberEyj
    stp x0, x22, [sp, #0x38]
    cbz x0, L_primary_7fd4a30
    ldrsb x0, [x25, #0x14]
    orr w1, wzr, #0x8
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x30]
    cbz x0, L_primary_7fd4a3c
    ldrb w8, [x25, #8]
    cmp w8, #0
    cset w0, ne
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x68]
    cbz x0, L_primary_7fd493c
    ldrb w8, [x25, #8]
    cbz w8, L_primary_7fd4370
    adrp x0, L_primary_string_7230676@PAGE
    add x0, x0, L_primary_string_7230676@PAGEOFF
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    ldrb w0, [x25, #0x18]
    orr w1, wzr, #0x8
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x28]
    cbz x0, L_primary_7fd4c08
    ldr w0, [x25, #0x1c]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x23]
    ldr w8, [x25, #0x1c]
    mov w1, #0x3c00
    movk w1, #0xe082, lsl #16
    bfxil w1, w8, #0, #9
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    b L_primary_7fd43a4
L_primary_7fd42b0:
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    mov x0, x22
    mov x22, x24
L_primary_7fd42c0:
    ldr x9, [sp, #0x70]
    b L_primary_7fd3a4c
L_primary_7fd42c8:
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    mov x0, x22
L_primary_7fd42d4:
    adrp x27, L_primary_monitor_tlv_dispatch@PAGE
    add x27, x27, L_primary_monitor_tlv_dispatch@PAGEOFF
    b L_primary_7fd4418
L_primary_7fd42e0:
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    mov w1, #0
L_primary_7fd42ec:
    blr x8
    mov x28, x22
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a48
    mov x24, x0
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x7400
    movk x8, #0x6b53, lsl #16
    movk x8, #0x734c, lsl #32
    movk x8, #0x4173, lsl #48
    orr x1, x8, x0, lsl #56
    orr w2, wzr, #0x1
    mov x0, x22
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldrsw x8, [x25]
    cmp w8, #0xe
    b.hi L_primary_7fd4354
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x0, [x9, x8, lsl #3]
    b L_primary_7fd4360
L_primary_7fd4354:
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    mov x0, x22
L_primary_7fd4360:
    mov x9, x23
    mov x22, x28
    ldr x28, [sp, #0x70]
    b L_primary_7fd4420
L_primary_7fd4370:
    adrp x0, L_primary_string_723067b@PAGE
    add x0, x0, L_primary_string_723067b@PAGEOFF
    bl __ZN8OSString11withCStringEPKc
    mov x28, x0
    orr w1, wzr, #0x40
    mov x0, #0
    bl __ZN8OSNumber10withNumberEyj
    str x0, [sp, #0x60]
    cbz x0, L_primary_7fd4944
    ldr x0, [x23]
    ldr x8, [x0]
    ldr x8, [x8, #0x470]
    mov w1, #0
L_primary_7fd43a4:
    blr x8
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fd4a4c
    mov x24, x0
    cbz x28, L_primary_7fd494c
    ldr x22, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_REPORTER]
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_INTERFACE_NAME]
    ldr x8, [x0]
    ldr x8, [x8, #0x98]
    orr w1, wzr, #0x1
    blr x8
    mov x8, #0x6b00
    movk x8, #0x696e, lsl #16
    movk x8, #0x734c, lsl #32
    movk x8, #0x4173, lsl #48
    orr x1, x8, x0, lsl #56
    orr w2, wzr, #0x1
    mov x0, x22
    bl __ZN16IOSimpleReporter14incrementValueEyx
    ldrsw x8, [x25]
    cmp w8, #0xe
    b.hi L_primary_7fd440c
    adrp x9, L_primary_monitor_tag_names@PAGE
    add x9, x9, L_primary_monitor_tag_names@PAGEOFF
    ldr x0, [x9, x8, lsl #3]
    b L_primary_7fd4418
L_primary_7fd440c:
    adrp x22, L_primary_string_71a9a0b@PAGE
    add x22, x22, L_primary_string_71a9a0b@PAGEOFF
    mov x0, x22
L_primary_7fd4418:
    ldr x9, [sp, #0x70]
    mov x22, x23
L_primary_7fd4420:
    add x8, x9, w26, uxtw
    add x26, x8, #8
    and x8, x26, #0xffffffff
    add x8, x8, #8
    cmp x8, x20
    b.lo L_primary_7fd3704
    cbz x0, L_primary_7fd4448
    bl __ZN8OSString11withCStringEPKc
    mov x23, x0
    b L_primary_7fd444c
L_primary_7fd4448:
    mov x23, #0
L_primary_7fd444c:
    ldr x26, [sp, #0x30]
    ldr x22, [sp, #0x40]
    mov w0, #5
    bl __ZN12OSDictionary12withCapacityEj
    mov x25, x0
    orr w0, wzr, #0x4
    bl __ZN12OSDictionary12withCapacityEj
    mov x20, x0
    cbz x23, L_primary_7fd44a8
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x21, L_primary_string_723067e@PAGE
    add x21, x21, L_primary_string_723067e@PAGEOFF
    mov x0, x25
    mov x1, x21
    mov x2, x23
    blr x8
    ldr x8, [x20]
    ldr x8, [x8, #0x100]
    mov x0, x20
    mov x1, x21
    mov x2, x23
    blr x8
L_primary_7fd44a8:
    ldr x27, [sp, #0x38]
    ldr x2, [sp, #0x48]
    cbz x2, L_primary_7fd44cc
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_7230688@PAGE
    add x1, x1, L_primary_string_7230688@PAGEOFF
    mov x0, x25
    blr x8
L_primary_7fd44cc:
    str x23, [sp, #0x18]
    cbz x28, L_primary_7fd44f0
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_7230691@PAGE
    add x1, x1, L_primary_string_7230691@PAGEOFF
    mov x0, x25
    mov x2, x28
    blr x8
L_primary_7fd44f0:
    ldr x23, [sp, #0x68]
    cbz x23, L_primary_7fd4530
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x21, L_primary_string_7230698@PAGE
    add x21, x21, L_primary_string_7230698@PAGEOFF
    mov x0, x25
    mov x1, x21
    mov x2, x23
    blr x8
    ldr x8, [x20]
    ldr x8, [x8, #0x100]
    mov x0, x20
    mov x1, x21
    mov x2, x23
    blr x8
L_primary_7fd4530:
    cbz x24, L_primary_7fd4550
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_71c903e@PAGE
    add x1, x1, L_primary_string_71c903e@PAGEOFF
    mov x0, x25
    mov x2, x24
    blr x8
L_primary_7fd4550:
    ldr x23, [sp, #0x60]
    cbz x23, L_primary_7fd4590
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x21, L_primary_string_72306a2@PAGE
    add x21, x21, L_primary_string_72306a2@PAGEOFF
    mov x0, x25
    mov x1, x21
    mov x2, x23
    blr x8
    ldr x8, [x20]
    ldr x8, [x8, #0x100]
    mov x0, x20
    mov x1, x21
    mov x2, x23
    blr x8
L_primary_7fd4590:
    ldr x2, [sp, #0x50]
    cbz x2, L_primary_7fd45b0
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_723326c@PAGE
    add x1, x1, L_primary_string_723326c@PAGEOFF
    mov x0, x25
    blr x8
L_primary_7fd45b0:
    cbz x22, L_primary_7fd45d0
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_72306ac@PAGE
    add x1, x1, L_primary_string_72306ac@PAGEOFF
    mov x0, x25
    mov x2, x22
    blr x8
L_primary_7fd45d0:
    cbz x26, L_primary_7fd45f0
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_72306b0@PAGE
    add x1, x1, L_primary_string_72306b0@PAGEOFF
    mov x0, x25
    mov x2, x26
    blr x8
L_primary_7fd45f0:
    cbz x27, L_primary_7fd4610
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_72306b4@PAGE
    add x1, x1, L_primary_string_72306b4@PAGEOFF
    mov x0, x25
    mov x2, x27
    blr x8
L_primary_7fd4610:
    ldur x0, [x29, #-0x58]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    mov x23, x0
    cbz x0, L_primary_7fd465c
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x21, L_primary_string_72306ba@PAGE
    add x21, x21, L_primary_string_72306ba@PAGEOFF
    mov x0, x25
    mov x1, x21
    mov x2, x23
    blr x8
    ldr x8, [x20]
    ldr x8, [x8, #0x100]
    mov x0, x20
    mov x1, x21
    mov x2, x23
    blr x8
L_primary_7fd465c:
    ldur x0, [x29, #-0x60]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    mov x21, x0
    cbz x0, L_primary_7fd46b0
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    mov x22, x21
    adrp x21, L_primary_string_72306c3@PAGE
    add x21, x21, L_primary_string_72306c3@PAGEOFF
    mov x0, x25
    mov x1, x21
    mov x2, x22
    blr x8
    ldr x8, [x20]
    ldr x8, [x8, #0x100]
    mov x0, x20
    mov x1, x21
    mov x21, x22
    mov x2, x22
    blr x8
L_primary_7fd46b0:
    str x20, [sp, #0x20]
    ldur w0, [x29, #-0x64]
    orr w1, wzr, #0x20
    bl __ZN8OSNumber10withNumberEyj
    mov x22, x0
    cbz x0, L_primary_7fd4700
    ldr x8, [x25]
    ldr x8, [x8, #0x100]
    adrp x20, L_primary_string_72306cc@PAGE
    add x20, x20, L_primary_string_72306cc@PAGEOFF
    mov x0, x25
    mov x1, x20
    mov x2, x22
    blr x8
    ldr x0, [sp, #0x20]
    ldr x8, [x0]
    ldr x8, [x8, #0x100]
    mov x1, x20
    mov x2, x22
    blr x8
L_primary_7fd4700:
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_RECORDS]
    ldr x8, [x0]
    ldr x8, [x8, #0xe0]
    mov x1, x25
    blr x8
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_SUMMARY_RECORDS]
    cbnz x0, L_primary_7fd4734
    ldr w0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_CAPACITY]
    mov x1, #0
    mov x2, #0
    bl __ZN12OSOrderedSet12withCapacityEjPFiPK15OSMetaClassBaseS2_PvES3_
    str x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_SUMMARY_RECORDS]
    cbz x0, L_primary_7fd4c14
L_primary_7fd4734:
    ldr x8, [x0]
    ldr x8, [x8, #0xe0]
    ldr x20, [sp, #0x20]
    mov x1, x20
    blr x8
    cbz x25, L_primary_7fd47dc
    ldr x8, [x25]
    ldr x8, [x8, #0x138]
    adrp x1, L_primary_string_7230688@PAGE
    add x1, x1, L_primary_string_7230688@PAGEOFF
    mov x0, x25
    blr x8
    cbz x0, L_primary_7fd47b4
    ldr x8, [x25]
    ldr x8, [x8, #0x138]
    adrp x1, L_primary_string_7230688@PAGE
    add x1, x1, L_primary_string_7230688@PAGEOFF
    mov x0, x25
    blr x8
    adrp x8, __ZN12OSDictionary10gMetaClassE@GOTPAGE
    ldr x1, [x8, __ZN12OSDictionary10gMetaClassE@GOTPAGEOFF]
    nop
    bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
    ldr x8, [x0]
    ldr x8, [x8, #0x138]
    adrp x1, L_primary_string_72306d6@PAGE
    add x1, x1, L_primary_string_72306d6@PAGEOFF
    blr x8
    adrp x8, __ZN8OSString10gMetaClassE@GOTPAGE
    ldr x1, [x8, __ZN8OSString10gMetaClassE@GOTPAGEOFF]
    nop
    bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
L_primary_7fd47b4:
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_TIMER]
    ldr x8, [x0]
    ldr x8, [x8, #0xf8]
    mov w1, #0
    blr x8
    ldr x8, [x25]
    ldr x8, [x8, #0x28]
    mov x0, x25
    blr x8
    b L_primary_7fd47f0
L_primary_7fd47dc:
    ldr x0, [x19, #N51_WLAN_PRIMARY_SNAPSHOT_TIMER]
    ldr x8, [x0]
    ldr x8, [x8, #0xf8]
    mov w1, #0
    blr x8
L_primary_7fd47f0:
    ldr x19, [sp, #0x28]
    cbz x20, L_primary_7fd4808
    ldr x8, [x20]
    ldr x8, [x8, #0x28]
    mov x0, x20
    blr x8
L_primary_7fd4808:
    ldr x0, [sp, #0x48]
    cbz x0, L_primary_7fd481c
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd481c:
    ldr x20, [sp, #0x60]
    cbz x28, L_primary_7fd4834
    ldr x8, [x28]
    ldr x8, [x8, #0x28]
    mov x0, x28
    blr x8
L_primary_7fd4834:
    cbz x24, L_primary_7fd4848
    ldr x8, [x24]
    ldr x8, [x8, #0x28]
    mov x0, x24
    blr x8
L_primary_7fd4848:
    ldr x0, [sp, #0x68]
    cbz x0, L_primary_7fd485c
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd485c:
    cbz x20, L_primary_7fd4870
    ldr x8, [x20]
    ldr x8, [x8, #0x28]
    mov x0, x20
    blr x8
L_primary_7fd4870:
    cbz x23, L_primary_7fd4884
    ldr x8, [x23]
    ldr x8, [x8, #0x28]
    mov x0, x23
    blr x8
L_primary_7fd4884:
    cbz x21, L_primary_7fd4898
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
L_primary_7fd4898:
    ldr x21, [sp, #0x18]
    cbz x22, L_primary_7fd48b0
    ldr x8, [x22]
    ldr x8, [x8, #0x28]
    mov x0, x22
    blr x8
L_primary_7fd48b0:
    ldr x20, [sp, #0x40]
    ldr x0, [sp, #0x50]
    cbz x0, L_primary_7fd48c8
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd48c8:
    cbz x20, L_primary_7fd48dc
    ldr x8, [x20]
    ldr x8, [x8, #0x28]
    mov x0, x20
    blr x8
L_primary_7fd48dc:
    cbz x27, L_primary_7fd48f0
    ldr x8, [x27]
    ldr x8, [x8, #0x28]
    mov x0, x27
    blr x8
L_primary_7fd48f0:
    cbz x26, L_primary_7fd4904
    ldr x8, [x26]
    ldr x8, [x8, #0x28]
    mov x0, x26
    blr x8
L_primary_7fd4904:
    cbz x19, L_primary_7fd4918
    ldr x8, [x19]
    ldr x8, [x8, #0x28]
    mov x0, x19
    blr x8
L_primary_7fd4918:
    cbz x21, L_primary_7fd492c
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
L_primary_7fd492c:
    mov w0, #0
    b L_primary_7fd367c
L_primary_7fd4934:
    mov x21, x24
    b L_primary_7fd49c8
L_primary_7fd493c:
    mov x21, x24
    b L_primary_7fd49ec
L_primary_7fd4944:
    mov x21, x24
    b L_primary_7fd49f8
L_primary_7fd494c:
    mov x21, x24
    b L_primary_7fd4a50
L_primary_7fd4954:
    mov x21, x23
    mov x28, x24
    b L_primary_7fd49c8
L_primary_7fd4960:
    mov x21, x23
    mov x28, x24
    b L_primary_7fd49ec
L_primary_7fd496c:
    mov x21, x23
    mov x28, x24
    b L_primary_7fd49f8
L_primary_7fd4978:
    mov x21, x23
    b L_primary_7fd4a0c
L_primary_7fd4980:
    mov x28, x24
    b L_primary_7fd4a4c
L_primary_7fd4988:
    ldr x21, [sp, #0x70]
    mov x28, x22
    b L_primary_7fd49c8
L_primary_7fd4994:
    ldr x21, [sp, #0x70]
    mov x28, x22
    str xzr, [sp, #0x48]
    stp xzr, xzr, [sp, #0x18]
    mov x22, #0
    mov x26, #0
    mov x23, #0
    mov x25, #0
    mov w8, #0x2bd
    movk w8, #0xe000, lsl #16
    sub w8, w8, #1
    b L_primary_7fd49e0
L_primary_7fd49c4:
    mov x21, x23
L_primary_7fd49c8:
    stp xzr, xzr, [sp, #0x18]
    mov x22, #0
    mov x26, #0
    mov x23, #0
    mov x25, #0
    orr w8, wzr, #-0x1fffffff
L_primary_7fd49e0:
    str w8, [sp, #0x14]
    b L_primary_7fd4a68
L_primary_7fd49e8:
    mov x21, x23
L_primary_7fd49ec:
    str xzr, [sp, #0x68]
    b L_primary_7fd4a50
L_primary_7fd49f4:
    mov x21, x23
L_primary_7fd49f8:
    str xzr, [sp, #0x60]
    b L_primary_7fd4a50
L_primary_7fd4a00:
    mov x21, x23
    b L_primary_7fd4a50
L_primary_7fd4a08:
    mov x21, x24
L_primary_7fd4a0c:
    mov x28, #0
    b L_primary_7fd4a50
L_primary_7fd4a14:
    mov x21, x24
    str xzr, [sp, #0x50]
    b L_primary_7fd4a50
L_primary_7fd4a20:
    mov x21, x24
    str xzr, [sp, #0x40]
    str xzr, [sp, #0x18]
    b L_primary_7fd4a58
L_primary_7fd4a30:
    mov x21, x24
    str xzr, [sp, #0x38]
    b L_primary_7fd4a50
L_primary_7fd4a3c:
    mov x21, x24
    str xzr, [sp, #0x30]
    b L_primary_7fd4a50
L_primary_7fd4a48:
    ldr x28, [sp, #0x70]
L_primary_7fd4a4c:
    mov x21, #0
L_primary_7fd4a50:
    str xzr, [sp, #0x18]
    mov x22, #0
L_primary_7fd4a58:
    mov x26, #0
    mov x23, #0
    mov x25, #0
    str xzr, [sp, #0x20]
L_primary_7fd4a68:
    ldr x8, [sp, #0x58]
    ldr x19, [x8]
    ldr x8, [x19]
    ldr x8, [x8, #0x470]
    ldr w1, [sp, #0x14]
    mov x0, x19
    blr x8
    str x0, [sp]
    adrp x1, L_primary_string_72306dc@PAGE
    add x1, x1, L_primary_string_72306dc@PAGEOFF
    mov x0, x19
    bl _n51_wifi_family_native_primary_log
    cbz x25, L_primary_7fd4aac
    ldr x8, [x25]
    ldr x8, [x8, #0x28]
    mov x0, x25
    blr x8
L_primary_7fd4aac:
    ldr x8, [sp, #0x20]
    cbz x8, L_primary_7fd4ac4
    ldr x0, [sp, #0x20]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4ac4:
    ldr x8, [sp, #0x48]
    cbz x8, L_primary_7fd4adc
    ldr x0, [sp, #0x48]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4adc:
    cbz x28, L_primary_7fd4af0
    ldr x8, [x28]
    ldr x8, [x8, #0x28]
    mov x0, x28
    blr x8
L_primary_7fd4af0:
    cbz x21, L_primary_7fd4b04
    mov x0, x21
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4b04:
    ldr x8, [sp, #0x68]
    cbz x8, L_primary_7fd4b1c
    ldr x0, [sp, #0x68]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4b1c:
    ldr x8, [sp, #0x60]
    cbz x8, L_primary_7fd4b34
    ldr x0, [sp, #0x60]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4b34:
    cbz x23, L_primary_7fd4b48
    ldr x8, [x23]
    ldr x8, [x8, #0x28]
    mov x0, x23
    blr x8
L_primary_7fd4b48:
    cbz x26, L_primary_7fd4b5c
    mov x0, x26
    ldr x8, [x26]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4b5c:
    cbz x22, L_primary_7fd4b70
    ldr x8, [x22]
    ldr x8, [x8, #0x28]
    mov x0, x22
    blr x8
L_primary_7fd4b70:
    ldr x8, [sp, #0x50]
    cbz x8, L_primary_7fd4b88
    ldr x0, [sp, #0x50]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4b88:
    ldr x8, [sp, #0x40]
    cbz x8, L_primary_7fd4ba0
    ldr x0, [sp, #0x40]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4ba0:
    ldr x8, [sp, #0x38]
    cbz x8, L_primary_7fd4bb8
    ldr x0, [sp, #0x38]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4bb8:
    ldr x8, [sp, #0x30]
    cbz x8, L_primary_7fd4bd0
    ldr x0, [sp, #0x30]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4bd0:
    ldr x8, [sp, #0x28]
    cbz x8, L_primary_7fd4be8
    ldr x0, [sp, #0x28]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4be8:
    ldr x8, [sp, #0x18]
    cbz x8, L_primary_7fd4c00
    ldr x0, [sp, #0x18]
    ldr x8, [x0]
    ldr x8, [x8, #0x28]
    blr x8
L_primary_7fd4c00:
    ldr w0, [sp, #0x14]
    b L_primary_7fd367c
L_primary_7fd4c08:
    mov x21, x24
    str xzr, [sp, #0x28]
    b L_primary_7fd4a50
L_primary_7fd4c14:
    mov x26, x21
    mov x21, x24
    b L_primary_7fd4a68

.section __TEXT_EXEC,__switch,regular
.p2align 2
/* 16H88 switch for monitor TLV tags 0 through 14. */
L_primary_monitor_tlv_dispatch:
    .long L_primary_7fd3720 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd37d0 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd38a4 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd38e0 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd391c - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd395c - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd3a54 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd3b10 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd3c2c - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd3d40 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd3e68 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd3f84 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd4060 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd4148 - L_primary_monitor_tlv_dispatch
    .long L_primary_7fd41d4 - L_primary_monitor_tlv_dispatch

.section __TEXT,__text,regular,pure_instructions
/* Donor scan record dictionary */
L_primary_scan_report_dictionary:
    sub sp, sp, #0xb0
    stp x24, x23, [sp, #0x70]
    stp x22, x21, [sp, #0x80]
    stp x20, x19, [sp, #0x90]
    stp x29, x30, [sp, #0xa0]
    add x29, sp, #0xa0
    mov x20, x0
    adrp x8, ___stack_chk_guard@GOTPAGE
    ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
    ldr x8, [x8]
    stur x8, [x29, #-0x38]
    mov w0, #0xa
    bl __ZN12OSDictionary12withCapacityEj
    mov x19, x0
    ldr w0, [x20, #8]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b31e@PAGE
    add x1, x1, L_primary_string_722b31e@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    ldr w0, [x20, #0xc]
    orr w1, wzr, #0x40
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b326@PAGE
    add x1, x1, L_primary_string_722b326@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    ldrh w8, [x20, #0x10]
    cbz w8, L_primary_7fc5ab8
    ldrsh x0, [x20, #0x12]
    orr w1, wzr, #0x10
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b334@PAGE
    add x1, x1, L_primary_string_722b334@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    ldrsh x0, [x20, #0x14]
    orr w1, wzr, #0x10
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_72306ac@PAGE
    add x1, x1, L_primary_string_72306ac@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
L_primary_7fc5ab8:
    ldrsh x0, [x20, #0x16]
    orr w1, wzr, #0x10
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_723326c@PAGE
    add x1, x1, L_primary_string_723326c@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    ldrh w0, [x20, #0x18]
    orr w1, wzr, #0x10
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b33a@PAGE
    add x1, x1, L_primary_string_722b33a@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    ldrh w8, [x20, #0x1a]
    tst w8, #1
    orr w8, wzr, #0x1
    cinc x0, x8, ne
    orr w1, wzr, #0x10
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b345@PAGE
    add x1, x1, L_primary_string_722b345@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    mov x0, x20
    bl L_primary_classify_scan_result
    sxth x21, w0
    orr w1, wzr, #0x20
    mov x0, x21
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x22, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b34d@PAGE
    add x1, x1, L_primary_string_722b34d@PAGEOFF
    mov x0, x19
    mov x2, x22
    blr x8
    ldr x8, [x22]
    ldr x8, [x8, #0x28]
    mov x0, x22
    blr x8
    orr w1, wzr, #0x10
    mov x0, x21
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b356@PAGE
    add x1, x1, L_primary_string_722b356@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    ldrb w8, [x20, #0x1c]
    ldrb w9, [x20, #0x1d]
    ldrb w10, [x20, #0x1e]
    ldrb w11, [x20, #0x1f]
    ldrb w12, [x20, #0x20]
    ldrb w13, [x20, #0x21]
    stp x12, x13, [sp, #0x20]
    stp x10, x11, [sp, #0x10]
    stp x8, x9, [sp]
    adrp x2, L_primary_string_722b363@PAGE
    add x2, x2, L_primary_string_722b363@PAGEOFF
    add x0, sp, #0x39
    orr w1, wzr, #0x6
    bl _snprintf
    strb wzr, [sp, #0x3f]
    add x0, sp, #0x39
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_72306d6@PAGE
    add x1, x1, L_primary_string_72306d6@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    ldrb w8, [x20, #0x60]
    cbz w8, L_primary_7fc5cf4
    mov x1, x20
    ldrb w8, [x1, #0x61]!
    cbz w8, L_primary_7fc5cf4
    strb wzr, [sp, #0x60]
    movi v0.16b, #0
    stp q0, q0, [sp, #0x40]
    add x0, sp, #0x40
    mov w2, #0x21
    mov w3, #0x21
    bl ___strlcpy_chk
    add x0, sp, #0x40
    bl __ZN8OSString11withCStringEPKc
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b375@PAGE
    add x1, x1, L_primary_string_722b375@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
L_primary_7fc5cf4:
    mov w0, #0xa
    bl __ZN7OSArray12withCapacityEj
    cbz x0, L_primary_7fc5dc8
    mov x21, x0
    ldrb w8, [x20, #0x22]
    cbz w8, L_primary_7fc5d5c
    mov x23, #0
    add x24, x20, #0x24
L_primary_7fc5d14:
    ldr w0, [x24, x23, lsl #2]
    orr w1, wzr, #0x20
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x22, x0
    ldr x8, [x21]
    ldr x8, [x8, #0xe8]
    mov x0, x21
    mov x1, x22
    blr x8
    ldr x8, [x22]
    ldr x8, [x8, #0x28]
    mov x0, x22
    blr x8
    add x23, x23, #1
    ldrb w8, [x20, #0x22]
    cmp x23, x8
    b.lo L_primary_7fc5d14
L_primary_7fc5d5c:
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b37a@PAGE
    add x1, x1, L_primary_string_722b37a@PAGEOFF
    mov x0, x19
    mov x2, x21
    blr x8
    ldr x8, [x21]
    ldr x8, [x8, #0x28]
    mov x0, x21
    blr x8
    ldr w0, [x20, #0x84]
    orr w1, wzr, #0x20
    bl __ZN8OSNumber10withNumberEyj
    cbz x0, L_primary_7fc5dc8
    mov x20, x0
    ldr x8, [x19]
    ldr x8, [x8, #0x100]
    adrp x1, L_primary_string_722b380@PAGE
    add x1, x1, L_primary_string_722b380@PAGEOFF
    mov x0, x19
    mov x2, x20
    blr x8
    ldr x8, [x20]
    ldr x8, [x8, #0x28]
    mov x0, x20
    blr x8
L_primary_7fc5dc8:
    ldur x8, [x29, #-0x38]
    adrp x9, ___stack_chk_guard@GOTPAGE
    ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
    ldr x9, [x9]
    cmp x9, x8
    b.ne L_primary_7fc5dfc
    mov x0, x19
    ldp x29, x30, [sp, #0xa0]
    ldp x20, x19, [sp, #0x90]
    ldp x22, x21, [sp, #0x80]
    ldp x24, x23, [sp, #0x70]
    add sp, sp, #0xb0
    ret
L_primary_7fc5dfc:
    bl ___stack_chk_fail

.section __TEXT,__const
.p2align 4
L_primary_roam_flags:
    .byte 1, 0, 0, 0, 0, 0, 0, 0
.p2align 4
L_primary_link_properties:
    .byte 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

.section __DATA_CONST,__const
.p2align 3
L_primary_monitor_tag_names:
    .quad L_primary_string_7230728
    .quad L_primary_string_7230731
    .quad L_primary_string_723073e
    .quad L_primary_string_7230745
    .quad L_primary_string_723074e
    .quad L_primary_string_723075b
    .quad L_primary_string_723076a
    .quad L_primary_string_7230772
    .quad L_primary_string_7230777
    .quad L_primary_string_723077d
    .quad L_primary_string_7230788
    .quad L_primary_string_723078d
    .quad L_primary_string_7230793
    .quad L_primary_string_7230798
    .quad L_primary_string_72307a4

.section __TEXT,__cstring,cstring_literals
L_primary_string_71a9a0b:
    .asciz "UNKNOWN"
L_primary_string_71c903e:
    .asciz "Reason"
L_primary_string_72282f2:
    .asciz "wlan.leakyap.disable"
L_primary_string_72283c5:
    .asciz "Message to APPLE80211_M_ASSOC_DONE was sent to wrong interface\n"
L_primary_string_7228405:
    .asciz "Unexpected payload found for message %d, dataLen %d\n"
L_primary_string_722843a:
    .asciz "payload Data "
L_primary_string_7228448:
    .asciz "Failed to post message %d with len %d with reason %s\n"
L_primary_string_722847e:
    .asciz "%s::IO80211Interface::%s bssid changed\n"
L_primary_string_72284a6:
    .asciz "postMessage"
L_primary_string_72284b2:
    .asciz "%s::%s Setting leaky ap stats reset timer  to 0 minutes... (received APPLE80211_M_BSSID_CHANGED event) \n"
L_primary_string_722851b:
    .asciz "%s::%s ERROR: Failed to reset leaky ap stats timer, the timer is not instantiated \n"
L_primary_string_722856f:
    .asciz "IO80211CountryCode"
L_primary_string_7228582:
    .asciz "%s: 802.11d country code set to '%s'.\n"
L_primary_string_72285a9:
    .asciz "%s: Supported channels"
L_primary_string_72285c0:
    .asciz " %u"
L_primary_string_72286b0:
    .asciz "\"kev_post_msg failure\"@/BuildRoot/Library/Caches/com.apple.xbs/Sources/IO80211/IO80211-329.16/IO80211Family/BaseClass/IO80211Interface.cpp:1160"
L_primary_string_722b31e:
    .asciz "CHANNEL"
L_primary_string_722b326:
    .asciz "CHANNEL_FLAGS"
L_primary_string_722b334:
    .asciz "NOISE"
L_primary_string_722b33a:
    .asciz "BEACON_INT"
L_primary_string_722b345:
    .asciz "AP_MODE"
L_primary_string_722b34d:
    .asciz "PHY_MODE"
L_primary_string_722b356:
    .asciz "CAPABILITIES"
L_primary_string_722b363:
    .asciz "%X:%X:%X:%X:%X:%X"
L_primary_string_722b375:
    .asciz "SSID"
L_primary_string_722b37a:
    .asciz "RATES"
L_primary_string_722b380:
    .asciz "AGE"
L_primary_string_722c8ea:
    .asciz "\"Bad list head %p first->prev != head\"@/BuildRoot/Library/Caches/com.apple.xbs/Sources/IO80211/IO80211-329.16/IO80211Family/BaseClass/IO80211ScanManager.cpp:1445"
L_primary_string_722c98c:
    .asciz "IO80211ScanManager::scanDone: Scheduling cache purge timer in %u seconds.\n"
L_primary_string_722d495:
    .asciz "IO80211InterfacePostMessage: returned %s\n"
L_primary_string_7230676:
    .asciz "Down"
L_primary_string_723067b:
    .asciz "Up"
L_primary_string_723067e:
    .asciz "JA_ACTION"
L_primary_string_7230688:
    .asciz "Scan BSS"
L_primary_string_7230691:
    .asciz "Status"
L_primary_string_7230698:
    .asciz "JA_STATUS"
L_primary_string_72306a2:
    .asciz "JA_REASON"
L_primary_string_72306ac:
    .asciz "SNR"
L_primary_string_72306b0:
    .asciz "CCA"
L_primary_string_72306b4:
    .asciz "Noise"
L_primary_string_72306ba:
    .asciz "JA_MTIME"
L_primary_string_72306c3:
    .asciz "JA_TIMES"
L_primary_string_72306cc:
    .asciz "JA_TIMEUS"
L_primary_string_72306d6:
    .asciz "BSSID"
L_primary_string_72306dc:
    .asciz "IO80211AssociationJoinSnapshot::storeSnapshotWithTLV Failed with status %s\n"
L_primary_string_7230728:
    .asciz "BSS Info"
L_primary_string_7230731:
    .asciz "SSID CHANGED"
L_primary_string_723073e:
    .asciz "DEAUTH"
L_primary_string_7230745:
    .asciz "DISSASOC"
L_primary_string_723074e:
    .asciz "LINK CHANGED"
L_primary_string_723075b:
    .asciz "DECRPYTION ERR"
L_primary_string_723076a:
    .asciz "REASSOC"
L_primary_string_7230772:
    .asciz "AUTH"
L_primary_string_7230777:
    .asciz "ASSOC"
L_primary_string_723077d:
    .asciz "ASSOC_DONE"
L_primary_string_7230788:
    .asciz "ROAM"
L_primary_string_723078d:
    .asciz "PRUNE"
L_primary_string_7230793:
    .asciz "SUPP"
L_primary_string_7230798:
    .asciz "LINK STATUS"
L_primary_string_72307a4:
    .asciz "LINK STATUS EVENT"
L_primary_string_72325a5:
    .asciz "IO80211InterfacePostMessage msg %d len %d returned %d - %s\n"
L_primary_string_72325e1:
    .asciz "wlan.panic.postmessage"
L_primary_string_723326c:
    .asciz "RSSI"
