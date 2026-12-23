/* Apple Inc. N51 16H88 Legacy Core metadata over the selected Controller prefix. */
#include "NativeWiFiCoreLayout.h"
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007ff51d4
_n51_wifi_core_code_fffffff007ff51d4:
// 0xfffffff007ff51d4: b #0xfffffff007fb8bf0
b _n51_wifi_core_parent_d2
.globl _n51_wifi_core_code_fffffff007ff51d8
_n51_wifi_core_code_fffffff007ff51d8:
// 0xfffffff007ff51d8: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff007ff51dc
_n51_wifi_core_code_fffffff007ff51dc:
// 0xfffffff007ff51dc: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff007ff51e0
_n51_wifi_core_code_fffffff007ff51e0:
// 0xfffffff007ff51e0: bl #0xfffffff007fb8bf0
bl _n51_wifi_core_parent_d2
.globl _n51_wifi_core_code_fffffff007ff51e4
_n51_wifi_core_code_fffffff007ff51e4:
// 0xfffffff007ff51e4: mov w1, #0x25a0
mov w1, #N51_WLAN_CORE_BYTES
.globl _n51_wifi_core_code_fffffff007ff51e8
_n51_wifi_core_code_fffffff007ff51e8:
// 0xfffffff007ff51e8: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff007ff51ec
_n51_wifi_core_code_fffffff007ff51ec:
// 0xfffffff007ff51ec: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff007ff51f0
_n51_wifi_core_code_fffffff007ff51f0:
// 0xfffffff007ff51f0: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff51f4
_n51_wifi_core_code_fffffff007ff51f4:
// 0xfffffff007ff51f4: add x0, x0, #0x840
adrp x0, _n51_wifi_core_data_fffffff0088e4840@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4840@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff51f8
_n51_wifi_core_code_fffffff007ff51f8:
// 0xfffffff007ff51f8: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080297a8
_n51_wifi_core_code_fffffff0080297a8:
// 0xfffffff0080297a8: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff0080297ac
_n51_wifi_core_code_fffffff0080297ac:
// 0xfffffff0080297ac: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff0080297b0
_n51_wifi_core_code_fffffff0080297b0:
// 0xfffffff0080297b0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080297b4
_n51_wifi_core_code_fffffff0080297b4:
// 0xfffffff0080297b4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080297b8
_n51_wifi_core_code_fffffff0080297b8:
// 0xfffffff0080297b8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080297bc
_n51_wifi_core_code_fffffff0080297bc:
// 0xfffffff0080297bc: mov w0, #0x25a0
mov w0, #N51_WLAN_CORE_BYTES
.globl _n51_wifi_core_code_fffffff0080297c0
_n51_wifi_core_code_fffffff0080297c0:
// 0xfffffff0080297c0: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff0080297c4
_n51_wifi_core_code_fffffff0080297c4:
// 0xfffffff0080297c4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080297c8
_n51_wifi_core_code_fffffff0080297c8:
// 0xfffffff0080297c8: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff0080297cc
_n51_wifi_core_code_fffffff0080297cc:
// 0xfffffff0080297cc: add x20, x20, #0x840
adrp x20, _n51_wifi_core_data_fffffff0088e4840@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4840@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080297d0
_n51_wifi_core_code_fffffff0080297d0:
// 0xfffffff0080297d0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080297d4
_n51_wifi_core_code_fffffff0080297d4:
// 0xfffffff0080297d4: bl #0xfffffff007fb8bcc
bl _n51_wifi_core_parent_c2
.globl _n51_wifi_core_code_fffffff0080297d8
_n51_wifi_core_code_fffffff0080297d8:
// 0xfffffff0080297d8: adrp x8, #0xfffffff007483000
nop
.globl _n51_wifi_core_code_fffffff0080297dc
_n51_wifi_core_code_fffffff0080297dc:
// 0xfffffff0080297dc: add x8, x8, #0x9e8
adrp x8, N51_WLAN_CORE_VTABLE@PAGE
add x8, x8, N51_WLAN_CORE_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080297e0
_n51_wifi_core_code_fffffff0080297e0:
// 0xfffffff0080297e0: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff0080297e4
_n51_wifi_core_code_fffffff0080297e4:
// 0xfffffff0080297e4: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff0080297e8
_n51_wifi_core_code_fffffff0080297e8:
// 0xfffffff0080297e8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080297ec
_n51_wifi_core_code_fffffff0080297ec:
// 0xfffffff0080297ec: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff0080297f0
_n51_wifi_core_code_fffffff0080297f0:
// 0xfffffff0080297f0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080297f4
_n51_wifi_core_code_fffffff0080297f4:
// 0xfffffff0080297f4: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080297f8
_n51_wifi_core_code_fffffff0080297f8:
// 0xfffffff0080297f8: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080297fc
_n51_wifi_core_code_fffffff0080297fc:
// 0xfffffff0080297fc: ret 
ret 
.globl _n51_wifi_core_code_fffffff008029858
_n51_wifi_core_code_fffffff008029858:
// 0xfffffff008029858: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff00802985c
_n51_wifi_core_code_fffffff00802985c:
// 0xfffffff00802985c: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008029860
_n51_wifi_core_code_fffffff008029860:
// 0xfffffff008029860: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008029864
_n51_wifi_core_code_fffffff008029864:
// 0xfffffff008029864: add x0, x0, #0x9ee
adrp x0, L_n51_core_meta_string_fffffff00725f9ee@PAGE
add x0, x0, L_n51_core_meta_string_fffffff00725f9ee@PAGEOFF
.globl _n51_wifi_core_code_fffffff008029868
_n51_wifi_core_code_fffffff008029868:
// 0xfffffff008029868: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff00802986c
_n51_wifi_core_code_fffffff00802986c:
// 0xfffffff00802986c: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff008029870
_n51_wifi_core_code_fffffff008029870:
// 0xfffffff008029870: str x0, [x8, #0x128]
adrp x8, _n51_wifi_core_data_fffffff00893c128@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c128@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff008029874
_n51_wifi_core_code_fffffff008029874:
// 0xfffffff008029874: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff008029878
_n51_wifi_core_code_fffffff008029878:
// 0xfffffff008029878: add x0, x0, #0x6c4
adrp x0, L_n51_core_meta_string_fffffff00724b6c4@PAGE
add x0, x0, L_n51_core_meta_string_fffffff00724b6c4@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802987c
_n51_wifi_core_code_fffffff00802987c:
// 0xfffffff00802987c: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff008029880
_n51_wifi_core_code_fffffff008029880:
// 0xfffffff008029880: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff008029884
_n51_wifi_core_code_fffffff008029884:
// 0xfffffff008029884: str x0, [x8, #0x100]
adrp x8, _n51_wifi_core_data_fffffff00893c100@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c100@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff008029888
_n51_wifi_core_code_fffffff008029888:
// 0xfffffff008029888: adrp x0, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff00802988c
_n51_wifi_core_code_fffffff00802988c:
// 0xfffffff00802988c: add x0, x0, #0x6c9
adrp x0, L_n51_core_meta_string_fffffff0072466c9@PAGE
add x0, x0, L_n51_core_meta_string_fffffff0072466c9@PAGEOFF
.globl _n51_wifi_core_code_fffffff008029890
_n51_wifi_core_code_fffffff008029890:
// 0xfffffff008029890: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff008029894
_n51_wifi_core_code_fffffff008029894:
// 0xfffffff008029894: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff008029898
_n51_wifi_core_code_fffffff008029898:
// 0xfffffff008029898: str x0, [x8, #0x130]
adrp x8, _n51_wifi_core_data_fffffff00893c130@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c130@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff00802989c
_n51_wifi_core_code_fffffff00802989c:
// 0xfffffff00802989c: adrp x0, #0xfffffff0071de000
nop
.globl _n51_wifi_core_code_fffffff0080298a0
_n51_wifi_core_code_fffffff0080298a0:
// 0xfffffff0080298a0: add x0, x0, #0xa3e
adrp x0, L_n51_core_meta_string_fffffff0071dea3e@PAGE
add x0, x0, L_n51_core_meta_string_fffffff0071dea3e@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080298a4
_n51_wifi_core_code_fffffff0080298a4:
// 0xfffffff0080298a4: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080298a8
_n51_wifi_core_code_fffffff0080298a8:
// 0xfffffff0080298a8: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080298ac
_n51_wifi_core_code_fffffff0080298ac:
// 0xfffffff0080298ac: str x0, [x8, #0x138]
adrp x8, _n51_wifi_core_data_fffffff00893c138@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c138@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff0080298b0
_n51_wifi_core_code_fffffff0080298b0:
// 0xfffffff0080298b0: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff0080298b4
_n51_wifi_core_code_fffffff0080298b4:
// 0xfffffff0080298b4: add x0, x0, #0x6e1
adrp x0, L_n51_core_meta_string_fffffff00724b6e1@PAGE
add x0, x0, L_n51_core_meta_string_fffffff00724b6e1@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080298b8
_n51_wifi_core_code_fffffff0080298b8:
// 0xfffffff0080298b8: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080298bc
_n51_wifi_core_code_fffffff0080298bc:
// 0xfffffff0080298bc: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080298c0
_n51_wifi_core_code_fffffff0080298c0:
// 0xfffffff0080298c0: str x0, [x8, #0x48]
adrp x8, _n51_wifi_core_data_fffffff00893c048@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c048@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff0080298c4
_n51_wifi_core_code_fffffff0080298c4:
// 0xfffffff0080298c4: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff0080298c8
_n51_wifi_core_code_fffffff0080298c8:
// 0xfffffff0080298c8: add x0, x0, #0x6f1
adrp x0, L_n51_core_meta_string_fffffff00724b6f1@PAGE
add x0, x0, L_n51_core_meta_string_fffffff00724b6f1@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080298cc
_n51_wifi_core_code_fffffff0080298cc:
// 0xfffffff0080298cc: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080298d0
_n51_wifi_core_code_fffffff0080298d0:
// 0xfffffff0080298d0: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080298d4
_n51_wifi_core_code_fffffff0080298d4:
// 0xfffffff0080298d4: str x0, [x8, #0x50]
adrp x8, _n51_wifi_core_data_fffffff00893c050@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c050@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff0080298d8
_n51_wifi_core_code_fffffff0080298d8:
// 0xfffffff0080298d8: adrp x0, #0xfffffff00718b000
nop
.globl _n51_wifi_core_code_fffffff0080298dc
_n51_wifi_core_code_fffffff0080298dc:
// 0xfffffff0080298dc: add x0, x0, #0x24e
adrp x0, L_n51_core_meta_string_fffffff00718b24e@PAGE
add x0, x0, L_n51_core_meta_string_fffffff00718b24e@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080298e0
_n51_wifi_core_code_fffffff0080298e0:
// 0xfffffff0080298e0: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080298e4
_n51_wifi_core_code_fffffff0080298e4:
// 0xfffffff0080298e4: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080298e8
_n51_wifi_core_code_fffffff0080298e8:
// 0xfffffff0080298e8: str x0, [x8, #0x108]
adrp x8, _n51_wifi_core_data_fffffff00893c108@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c108@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff0080298ec
_n51_wifi_core_code_fffffff0080298ec:
// 0xfffffff0080298ec: adrp x0, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff0080298f0
_n51_wifi_core_code_fffffff0080298f0:
// 0xfffffff0080298f0: add x0, x0, #0x748
adrp x0, L_n51_core_meta_string_fffffff007255748@PAGE
add x0, x0, L_n51_core_meta_string_fffffff007255748@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080298f4
_n51_wifi_core_code_fffffff0080298f4:
// 0xfffffff0080298f4: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080298f8
_n51_wifi_core_code_fffffff0080298f8:
// 0xfffffff0080298f8: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080298fc
_n51_wifi_core_code_fffffff0080298fc:
// 0xfffffff0080298fc: str x0, [x8, #0x110]
adrp x8, _n51_wifi_core_data_fffffff00893c110@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c110@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff008029900
_n51_wifi_core_code_fffffff008029900:
// 0xfffffff008029900: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008029904
_n51_wifi_core_code_fffffff008029904:
// 0xfffffff008029904: add x0, x0, #0x840
adrp x0, _n51_wifi_core_data_fffffff0088e4840@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4840@PAGEOFF
.globl _n51_wifi_core_code_fffffff008029908
_n51_wifi_core_code_fffffff008029908:
// 0xfffffff008029908: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802990c
_n51_wifi_core_code_fffffff00802990c:
// 0xfffffff00802990c: add x1, x1, #0x706
adrp x1, L_n51_core_meta_string_fffffff00724b706@PAGE
add x1, x1, L_n51_core_meta_string_fffffff00724b706@PAGEOFF
.globl _n51_wifi_core_code_fffffff008029910
_n51_wifi_core_code_fffffff008029910:
// 0xfffffff008029910: adrp x2, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008029914
_n51_wifi_core_code_fffffff008029914:
// 0xfffffff008029914: add x2, x2, #0x370
adrp x2, __ZN17IO80211Controller10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN17IO80211Controller10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008029918
_n51_wifi_core_code_fffffff008029918:
// 0xfffffff008029918: mov w3, #0x25a0
mov w3, #N51_WLAN_CORE_BYTES
.globl _n51_wifi_core_code_fffffff00802991c
_n51_wifi_core_code_fffffff00802991c:
// 0xfffffff00802991c: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff008029920
_n51_wifi_core_code_fffffff008029920:
// 0xfffffff008029920: adrp x8, #0xfffffff007484000
nop
.globl _n51_wifi_core_code_fffffff008029924
_n51_wifi_core_code_fffffff008029924:
// 0xfffffff008029924: add x8, x8, #0xb60
adrp x8, N51_WLAN_CORE_META_VTABLE@PAGE
add x8, x8, N51_WLAN_CORE_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008029928
_n51_wifi_core_code_fffffff008029928:
// 0xfffffff008029928: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00802992c
_n51_wifi_core_code_fffffff00802992c:
// 0xfffffff00802992c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008029930
_n51_wifi_core_code_fffffff008029930:
// 0xfffffff008029930: adrp x0, #0xfffffff0088e4000
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029934
_n51_wifi_core_code_fffffff008029934:
// 0xfffffff008029934: add x0, x0, #0x868
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029938
_n51_wifi_core_code_fffffff008029938:
// 0xfffffff008029938: adrp x1, #0xfffffff007246000
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff00802993c
_n51_wifi_core_code_fffffff00802993c:
// 0xfffffff00802993c: add x1, x1, #0x5c7
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029940
_n51_wifi_core_code_fffffff008029940:
// 0xfffffff008029940: adrp x2, #0xfffffff0088dd000
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029944
_n51_wifi_core_code_fffffff008029944:
// 0xfffffff008029944: add x2, x2, #0x158
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029948
_n51_wifi_core_code_fffffff008029948:
// 0xfffffff008029948: mov w3, #0x90
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff00802994c
_n51_wifi_core_code_fffffff00802994c:
// 0xfffffff00802994c: bl #0xfffffff007bd8aac
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029950
_n51_wifi_core_code_fffffff008029950:
// 0xfffffff008029950: adrp x8, #0xfffffff007484000
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029954
_n51_wifi_core_code_fffffff008029954:
// 0xfffffff008029954: add x8, x8, #0xbe0
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029958
_n51_wifi_core_code_fffffff008029958:
// 0xfffffff008029958: add x8, x8, #0x10
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff00802995c
_n51_wifi_core_code_fffffff00802995c:
// 0xfffffff00802995c: str x8, [x0]
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029960
_n51_wifi_core_code_fffffff008029960:
// 0xfffffff008029960: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008029964
_n51_wifi_core_code_fffffff008029964:
// 0xfffffff008029964: ret 
ret 
.globl _n51_wifi_core_code_fffffff008029968
_n51_wifi_core_code_fffffff008029968:
// 0xfffffff008029968: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff00802996c
_n51_wifi_core_code_fffffff00802996c:
// 0xfffffff00802996c: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008029970
_n51_wifi_core_code_fffffff008029970:
// 0xfffffff008029970: adrp x0, #0xfffffff0088e4000
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029974
_n51_wifi_core_code_fffffff008029974:
// 0xfffffff008029974: add x0, x0, #0x868
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff008029978
_n51_wifi_core_code_fffffff008029978:
// 0xfffffff008029978: bl #0xfffffff007bd97b4
nop // FirmwareLoader lifecycle is supplied by its C++ unit
.globl _n51_wifi_core_code_fffffff00802997c
_n51_wifi_core_code_fffffff00802997c:
// 0xfffffff00802997c: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008029980
_n51_wifi_core_code_fffffff008029980:
// 0xfffffff008029980: add x0, x0, #0x840
adrp x0, _n51_wifi_core_data_fffffff0088e4840@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4840@PAGEOFF
.globl _n51_wifi_core_code_fffffff008029984
_n51_wifi_core_code_fffffff008029984:
// 0xfffffff008029984: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008029988
_n51_wifi_core_code_fffffff008029988:
// 0xfffffff008029988: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff00802998c
_n51_wifi_core_code_fffffff00802998c:
// 0xfffffff00802998c: udf #0
udf #0
#include "NativeWiFiCoreTables.inc"
.section __DATA,__data
.p2align 3
.globl _n51_wifi_core_data_fffffff0088e4840
_n51_wifi_core_data_fffffff0088e4840:
.space 40
.globl _n51_wifi_core_data_fffffff00893c128
_n51_wifi_core_data_fffffff00893c128:
.space 8
.globl _n51_wifi_core_data_fffffff00893c100
_n51_wifi_core_data_fffffff00893c100:
.space 8
.globl _n51_wifi_core_data_fffffff00893c130
_n51_wifi_core_data_fffffff00893c130:
.space 8
.globl _n51_wifi_core_data_fffffff00893c138
_n51_wifi_core_data_fffffff00893c138:
.space 8
.globl _n51_wifi_core_data_fffffff00893c048
_n51_wifi_core_data_fffffff00893c048:
.space 8
.globl _n51_wifi_core_data_fffffff00893c050
_n51_wifi_core_data_fffffff00893c050:
.space 8
.globl _n51_wifi_core_data_fffffff00893c108
_n51_wifi_core_data_fffffff00893c108:
.space 8
.globl _n51_wifi_core_data_fffffff00893c110
_n51_wifi_core_data_fffffff00893c110:
.space 8
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff008029858
.section __DATA_CONST,__mod_term_func,mod_term_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff008029968
.section __TEXT,__cstring,cstring_literals
L_n51_core_meta_string_fffffff00718b24e:
.byte 100,101,102,97,117,108,116,0
L_n51_core_meta_string_fffffff0071dea3e:
.byte 70,105,114,109,119,97,114,101,0
L_n51_core_meta_string_fffffff0072466c9:
.byte 78,86,82,65,77,0
L_n51_core_meta_string_fffffff00724b6c4:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,67,111,114,101,80,111,119,101,114,77,97,110,97,103,101,100,0
L_n51_core_meta_string_fffffff00724b6e1:
.byte 109,111,100,117,108,101,45,105,110,115,116,97,110,99,101,0
L_n51_core_meta_string_fffffff00724b6f1:
.byte 119,105,102,105,45,99,97,108,105,98,114,97,116,105,111,110,45,109,115,102,0
L_n51_core_meta_string_fffffff00724b706:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,67,111,114,101,0
L_n51_core_meta_string_fffffff007255748:
.byte 114,101,103,105,111,110,45,105,110,102,111,0
L_n51_core_meta_string_fffffff00725f9ee:
.byte 70,105,108,101,115,68,66,0
