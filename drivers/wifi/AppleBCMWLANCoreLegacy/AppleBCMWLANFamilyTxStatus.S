// Apple Inc. IO80211Interface / IO80211VirtualInterface reportTransmitStatus, 16H88.
// Keep the donor completion order and mbuf ownership on both dispatch paths.
#include "NativeWiFiTxStatus.h"
#ifndef N51_WLAN_TX_VIF_STATE
#define N51_WLAN_TX_PRIMARY_MANAGER 0x148
#define N51_WLAN_TX_PRIMARY_CONTROLLER 0x290
#define N51_WLAN_TX_MODE_METHOD 0x890
#define N51_WLAN_TX_PRIMARY_IFNET_METHOD 0x658
#define N51_WLAN_TX_VIF_WAKE_TEST 0x5c0
#define N51_WLAN_TX_VIF_WAKE_CLEAR 0x5d0
#define N51_WLAN_TX_VIF_WAKE_SIGNAL 0x5b8
#endif

.macro LOAD_VIF dst, owner, field
#ifdef N51_WLAN_TX_VIF_STATE
    ldr \dst, [\owner, #N51_WLAN_TX_VIF_STATE]
    ldr \dst, [\dst, #\field]
#else
    ldr \dst, [\owner, #\field]
#endif
.endm

.macro ACCOUNT_PACKET
#ifdef N51_WLAN_TX_ACCOUNT_METHOD
    ldr x8, [x0]
    ldr x8, [x8, #N51_WLAN_TX_ACCOUNT_METHOD]
    blr x8
#else
    bl _n51_wifi_native_tx_packet_account13
#endif
.endm

.text
.p2align 2

.globl _n51_wifi_primary_tx_status12
_n51_wifi_primary_tx_status12:
#ifdef N51_WLAN_TX_NATIVE_PRIMARY
    b _n51_wifi_native_primary_tx_status14
#else
    sub sp, sp, #0x60
    stp x26, x25, [sp, #0x10]
    stp x24, x23, [sp, #0x20]
    stp x22, x21, [sp, #0x30]
    stp x20, x19, [sp, #0x40]
    stp x29, x30, [sp, #0x50]
    add x29, sp, #0x50
    mov x22, x3
    mov x21, x2
    mov x19, x1
    mov x20, x0
    ldr x8, [x0, #N51_WLAN_TX_PRIMARY_MANAGER]
    cbz x8, Ltx_07fc0c10
    ldr x0, [x20, #N51_WLAN_TX_PRIMARY_CONTROLLER]
    ldr x8, [x0]
    ldr x8, [x8, #N51_WLAN_TX_MODE_METHOD]
    blr x8
    tbz w0, #0, Ltx_07fc0c5c
Ltx_07fc0c10:
    cbz x22, Ltx_07fc0c20
    adrp x0, Lprimary_info_panic@PAGE
    add x0, x0, Lprimary_info_panic@PAGEOFF
    bl _panic
Ltx_07fc0c20:
    cbz x19, Ltx_07fc0c90
    ldr x8, [x20, #N51_WLAN_TX_PRIMARY_MANAGER]
    cbz x8, Ltx_07fc0ca0
    ldrb w9, [x8, #N51_WLAN_TX_WAKE_FIELD]
    cbz w9, Ltx_07fc0ca0
    strb wzr, [x8, #N51_WLAN_TX_WAKE_FIELD]
    adrp x2, Lsignal_output_log@PAGE
    add x2, x2, Lsignal_output_log@PAGEOFF
    mov x1, #0x400000000
    mov x0, x20
    bl _n51_wifi_family_native_primary_feature_log
    mov w1, #0
    mov x0, x20
    bl _n51_wifi_native_signal_output13
    b Ltx_07fc0d18
Ltx_07fc0c5c:
    ldr x0, [x20, #N51_WLAN_TX_PRIMARY_MANAGER]
    ldr x8, [x0]
    ldr x4, [x8, #N51_WLAN_TX_PEER_METHOD]
    mov x2, x21
    mov x1, x19
    mov x3, x22
    ldp x29, x30, [sp, #0x50]
    ldp x20, x19, [sp, #0x40]
    ldp x22, x21, [sp, #0x30]
    ldp x24, x23, [sp, #0x20]
    ldp x26, x25, [sp, #0x10]
    add sp, sp, #0x60
    br x4
Ltx_07fc0c90:
    adrp x0, Lprimary_mbuf_panic@PAGE
    add x0, x0, Lprimary_mbuf_panic@PAGEOFF
    bl _panic
    b Ltx_07fc0d80
Ltx_07fc0ca0:
    mov w23, #0
    mov w22, #0
    mov x24, x19
Ltx_07fc0cac:
    mov x0, x24
    bl _mbuf_nextpkt
    mov x25, x0
    mov x0, x24
    mov x1, #0
    bl _mbuf_setnextpkt
    add w23, w23, #1
    mov x0, x24
    bl _mbuf_pkthdr_len
    add w22, w22, w0
    mov x24, x25
    cbnz x25, Ltx_07fc0cac
    cbz w23, Ltx_07fc0d18
    stp x23, x22, [sp]
    adrp x2, Lprimary_account_log@PAGE
    add x2, x2, Lprimary_account_log@PAGEOFF
    mov x1, #0x400000000
    mov x0, x20
    bl _n51_wifi_family_native_primary_feature_log
    ldr x8, [x20]
    ldr x8, [x8, #N51_WLAN_TX_PRIMARY_IFNET_METHOD]
    mov x0, x20
    blr x8
    mov x1, x23
    mov x2, x22
    mov w3, #0
    bl _ifnet_stat_increment_out
Ltx_07fc0d18:
    ldr x0, [x20, #N51_WLAN_TX_PRIMARY_MANAGER]
    cbz x0, Ltx_07fc0d48
    mov x2, x21
    mov x1, x19
    bl _n51_wifi_native_tx_packet_completion13
    mov x22, x0
    ldr x0, [x20, #N51_WLAN_TX_PRIMARY_MANAGER]
    cbz x0, Ltx_07fc0d44
    mov x2, x21
    mov x1, x19
    ACCOUNT_PACKET
Ltx_07fc0d44:
    cbz w22, Ltx_07fc0d80
Ltx_07fc0d48:
    ldr x8, [x20]
    ldr x8, [x8, #N51_WLAN_TX_PRIMARY_IFNET_METHOD]
    mov x0, x20
    blr x8
    mov x1, x19
    bl _ifnet_tx_compl
    mov x0, x19
    ldp x29, x30, [sp, #0x50]
    ldp x20, x19, [sp, #0x40]
    ldp x22, x21, [sp, #0x30]
    ldp x24, x23, [sp, #0x20]
    ldp x26, x25, [sp, #0x10]
    add sp, sp, #0x60
    b _mbuf_freem
Ltx_07fc0d80:
    ldp x29, x30, [sp, #0x50]
    ldp x20, x19, [sp, #0x40]
    ldp x22, x21, [sp, #0x30]
    ldp x24, x23, [sp, #0x20]
    ldp x26, x25, [sp, #0x10]
    add sp, sp, #0x60
    ret
#endif

.globl _n51_wifi_vif_tx_status12
_n51_wifi_vif_tx_status12:
    stp x22, x21, [sp, #-0x30]!
    stp x20, x19, [sp, #0x10]
    stp x29, x30, [sp, #0x20]
    add x29, sp, #0x20
    mov x22, x3
    mov x21, x2
    mov x19, x1
    mov x20, x0
    LOAD_VIF x8, x0, N51_WLAN_TX_VIF_MANAGER
    cbz x8, Ltx_07fcbe40
    LOAD_VIF x0, x20, N51_WLAN_TX_VIF_CONTROLLER
    ldr x8, [x0]
    ldr x8, [x8, #N51_WLAN_TX_MODE_METHOD]
    blr x8
    tbz w0, #0, Ltx_07fcbee8
Ltx_07fcbe40:
    cbz x22, Ltx_07fcbe50
    adrp x0, Lvif_info_panic@PAGE
    add x0, x0, Lvif_info_panic@PAGEOFF
    bl _panic
Ltx_07fcbe50:
    cbz x19, Ltx_07fcbf10
    ldr x8, [x20]
    ldr x8, [x8, #N51_WLAN_TX_VIF_WAKE_TEST]
    mov x0, x20
    blr x8
    cbz w0, Ltx_07fcbe9c
    ldr x8, [x20]
    ldr x8, [x8, #N51_WLAN_TX_VIF_WAKE_CLEAR]
    mov x0, x20
    blr x8
    adrp x2, Lsignal_output_log@PAGE
    add x2, x2, Lsignal_output_log@PAGEOFF
    mov x1, #0x400000000
    mov x0, x20
    bl _n51_wifi_native_vif_tx_log13
    ldr x8, [x20]
    ldr x8, [x8, #N51_WLAN_TX_VIF_WAKE_SIGNAL]
    mov x0, x20
    blr x8
Ltx_07fcbe9c:
    LOAD_VIF x0, x20, N51_WLAN_TX_VIF_MANAGER
    cbz x0, Ltx_07fcbec8
    mov x2, x21
    mov x1, x19
    ACCOUNT_PACKET
    LOAD_VIF x0, x20, N51_WLAN_TX_VIF_MANAGER
    cbz x0, Ltx_07fcbec8
    mov x2, x21
    mov x1, x19
    bl _n51_wifi_native_tx_packet_completion13
    cbz w0, Ltx_07fcbf1c
Ltx_07fcbec8:
    LOAD_VIF x0, x20, N51_WLAN_TX_VIF_IFNET
    mov x1, x19
    bl _ifnet_tx_compl
    mov x0, x19
    ldp x29, x30, [sp, #0x20]
    ldp x20, x19, [sp, #0x10]
    ldp x22, x21, [sp], #0x30
    b _mbuf_freem
Ltx_07fcbee8:
    LOAD_VIF x0, x20, N51_WLAN_TX_VIF_MANAGER
    ldr x8, [x0]
    ldr x4, [x8, #N51_WLAN_TX_PEER_METHOD]
    mov x2, x21
    mov x1, x19
    mov x3, x22
    ldp x29, x30, [sp, #0x20]
    ldp x20, x19, [sp, #0x10]
    ldp x22, x21, [sp], #0x30
    br x4
Ltx_07fcbf10:
    adrp x0, Lvif_mbuf_panic@PAGE
    add x0, x0, Lvif_mbuf_panic@PAGEOFF
    bl _panic
Ltx_07fcbf1c:
    ldp x29, x30, [sp, #0x20]
    ldp x20, x19, [sp, #0x10]
    ldp x22, x21, [sp], #0x30
    ret

.section __TEXT,__cstring,cstring_literals
Lprimary_info_panic:
    .asciz "\"reportTransmitStatus with info struct not supported for this mode\"@/BuildRoot/Library/Caches/com.apple.xbs/Sources/IO80211/IO80211-329.16/IO80211Family/BaseClass/IO80211Interface.cpp:997"
Lsignal_output_log:
    .asciz "signalOutputThread from reportTransmitStatus\n"
Lprimary_mbuf_panic:
    .asciz "\"TxStatus reported without mbuf\"@/BuildRoot/Library/Caches/com.apple.xbs/Sources/IO80211/IO80211-329.16/IO80211Family/BaseClass/IO80211Interface.cpp:1002"
Lprimary_account_log:
    .asciz "Update TX output statistics %d packets %d bytes\n"
Lvif_info_panic:
    .asciz "\"reportTransmitStatus with info struct not supported for this mode\"@/BuildRoot/Library/Caches/com.apple.xbs/Sources/IO80211/IO80211-329.16/IO80211Family/BaseClass/IO80211VirtualInterface.cpp:349"
Lvif_mbuf_panic:
    .asciz "\"TxStatus reported without mbuf\"@/BuildRoot/Library/Caches/com.apple.xbs/Sources/IO80211/IO80211-329.16/IO80211Family/BaseClass/IO80211VirtualInterface.cpp:353"
