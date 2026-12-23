// Original author: Apple Inc.
// Preserve original cleanup order,guards,clears and residual return.
// Event-source types follow removeEventSource(IOEventSource*).
// Other unknown concrete types retain the original prefix-slot5 call.
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff00804dbbc
_n51_wifi_core_code_fffffff00804dbbc:
.long 0xa9be4ff4 // stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00804dbc0
_n51_wifi_core_code_fffffff00804dbc0:
.long 0xa9017bfd // stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804dbc4
_n51_wifi_core_code_fffffff00804dbc4:
.long 0x910043fd // add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00804dbc8
_n51_wifi_core_code_fffffff00804dbc8:
.long 0xaa0003f3 // mov x19, x0
.globl _n51_wifi_core_code_fffffff00804dbcc
_n51_wifi_core_code_fffffff00804dbcc:
.long 0xf9401c00 // ldr x0, [x0, #0x38]
.globl _n51_wifi_core_code_fffffff00804dbd0
_n51_wifi_core_code_fffffff00804dbd0:
.long 0xb40000a0 // cbz x0, #0xfffffff00804dbe4
.globl _n51_wifi_core_code_fffffff00804dbd4
_n51_wifi_core_code_fffffff00804dbd4:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dbd8
_n51_wifi_core_code_fffffff00804dbd8:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804dbdc
_n51_wifi_core_code_fffffff00804dbdc:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00804dbe0
_n51_wifi_core_code_fffffff00804dbe0:
.long 0xf9001e7f // str xzr, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff00804dbe4
_n51_wifi_core_code_fffffff00804dbe4:
.long 0xf9401a68 // ldr x8, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00804dbe8
_n51_wifi_core_code_fffffff00804dbe8:
.long 0xb40001c8 // cbz x8, #0xfffffff00804dc20
.globl _n51_wifi_core_code_fffffff00804dbec
_n51_wifi_core_code_fffffff00804dbec:
.long 0xf9400a60 // ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804dbf0
_n51_wifi_core_code_fffffff00804dbf0:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dbf4
_n51_wifi_core_code_fffffff00804dbf4:
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00804dbf8
_n51_wifi_core_code_fffffff00804dbf8:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00804dbfc
_n51_wifi_core_code_fffffff00804dbfc:
.long 0xf9401a61 // ldr x1, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00804dc00
_n51_wifi_core_code_fffffff00804dc00:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dc04
_n51_wifi_core_code_fffffff00804dc04:
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00804dc08
_n51_wifi_core_code_fffffff00804dc08:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00804dc0c
_n51_wifi_core_code_fffffff00804dc0c:
.long 0xf9401a60 // ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00804dc10
_n51_wifi_core_code_fffffff00804dc10:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dc14
_n51_wifi_core_code_fffffff00804dc14:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804dc18
_n51_wifi_core_code_fffffff00804dc18:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00804dc1c
_n51_wifi_core_code_fffffff00804dc1c:
.long 0xf9001a7f // str xzr, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00804dc20
_n51_wifi_core_code_fffffff00804dc20:
.long 0xf9401260 // ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804dc24
_n51_wifi_core_code_fffffff00804dc24:
.long 0xb4000080 // cbz x0, #0xfffffff00804dc34
.globl _n51_wifi_core_code_fffffff00804dc28
_n51_wifi_core_code_fffffff00804dc28:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dc2c
_n51_wifi_core_code_fffffff00804dc2c:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804dc30
_n51_wifi_core_code_fffffff00804dc30:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00804dc34
_n51_wifi_core_code_fffffff00804dc34:
.long 0xf900127f // str xzr, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804dc38
_n51_wifi_core_code_fffffff00804dc38:
.long 0xf9401660 // ldr x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00804dc3c
_n51_wifi_core_code_fffffff00804dc3c:
.long 0xb4000080 // cbz x0, #0xfffffff00804dc4c
.globl _n51_wifi_core_code_fffffff00804dc40
_n51_wifi_core_code_fffffff00804dc40:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dc44
_n51_wifi_core_code_fffffff00804dc44:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804dc48
_n51_wifi_core_code_fffffff00804dc48:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00804dc4c
_n51_wifi_core_code_fffffff00804dc4c:
.long 0xf900167f // str xzr, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00804dc50
_n51_wifi_core_code_fffffff00804dc50:
.long 0xf9400e60 // ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804dc54
_n51_wifi_core_code_fffffff00804dc54:
.long 0xb4000080 // cbz x0, #0xfffffff00804dc64
.globl _n51_wifi_core_code_fffffff00804dc58
_n51_wifi_core_code_fffffff00804dc58:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dc5c
_n51_wifi_core_code_fffffff00804dc5c:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804dc60
_n51_wifi_core_code_fffffff00804dc60:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00804dc64
_n51_wifi_core_code_fffffff00804dc64:
.long 0xf9000e7f // str xzr, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804dc68
_n51_wifi_core_code_fffffff00804dc68:
.long 0xf9400a60 // ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804dc6c
_n51_wifi_core_code_fffffff00804dc6c:
.long 0xb4000080 // cbz x0, #0xfffffff00804dc7c
.globl _n51_wifi_core_code_fffffff00804dc70
_n51_wifi_core_code_fffffff00804dc70:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dc74
_n51_wifi_core_code_fffffff00804dc74:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804dc78
_n51_wifi_core_code_fffffff00804dc78:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00804dc7c
_n51_wifi_core_code_fffffff00804dc7c:
.long 0xf9000a7f // str xzr, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804dc80
_n51_wifi_core_code_fffffff00804dc80:
.long 0xa9417bfd // ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804dc84
_n51_wifi_core_code_fffffff00804dc84:
.long 0xa8c24ff4 // ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00804dc88
_n51_wifi_core_code_fffffff00804dc88:
.long 0xd65f03c0 // ret 
.globl _n51_wifi_core_code_fffffff008061308
_n51_wifi_core_code_fffffff008061308:
.long 0xa9be4ff4 // stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00806130c
_n51_wifi_core_code_fffffff00806130c:
.long 0xa9017bfd // stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008061310
_n51_wifi_core_code_fffffff008061310:
.long 0x910043fd // add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008061314
_n51_wifi_core_code_fffffff008061314:
.long 0xaa0003f3 // mov x19, x0
.globl _n51_wifi_core_code_fffffff008061318
_n51_wifi_core_code_fffffff008061318:
.long 0xf9415c00 // ldr x0, [x0, #0x2b8]
.globl _n51_wifi_core_code_fffffff00806131c
_n51_wifi_core_code_fffffff00806131c:
.long 0xb4000220 // cbz x0, #0xfffffff008061360
.globl _n51_wifi_core_code_fffffff008061320
_n51_wifi_core_code_fffffff008061320:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008061324
_n51_wifi_core_code_fffffff008061324:
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff008061328
_n51_wifi_core_code_fffffff008061328:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00806132c
_n51_wifi_core_code_fffffff00806132c:
ldr x0, [x19, #576]
.globl _n51_wifi_core_code_fffffff008061330
_n51_wifi_core_code_fffffff008061330:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008061334
_n51_wifi_core_code_fffffff008061334:
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff008061338
_n51_wifi_core_code_fffffff008061338:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00806133c
_n51_wifi_core_code_fffffff00806133c:
ldr x1, [x19, #704]
.globl _n51_wifi_core_code_fffffff008061340
_n51_wifi_core_code_fffffff008061340:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008061344
_n51_wifi_core_code_fffffff008061344:
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008061348
_n51_wifi_core_code_fffffff008061348:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00806134c
_n51_wifi_core_code_fffffff00806134c:
ldr x0, [x19, #704]
.globl _n51_wifi_core_code_fffffff008061350
_n51_wifi_core_code_fffffff008061350:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008061354
_n51_wifi_core_code_fffffff008061354:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008061358
_n51_wifi_core_code_fffffff008061358:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00806135c
_n51_wifi_core_code_fffffff00806135c:
str xzr, [x19, #704]
.globl _n51_wifi_core_code_fffffff008061360
_n51_wifi_core_code_fffffff008061360:
ldr x0, [x19, #616]
.globl _n51_wifi_core_code_fffffff008061364
_n51_wifi_core_code_fffffff008061364:
.long 0xb4000080 // cbz x0, #0xfffffff008061374
.globl _n51_wifi_core_code_fffffff008061368
_n51_wifi_core_code_fffffff008061368:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00806136c
_n51_wifi_core_code_fffffff00806136c:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008061370
_n51_wifi_core_code_fffffff008061370:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008061374
_n51_wifi_core_code_fffffff008061374:
ldr x0, [x19, #624]
.globl _n51_wifi_core_code_fffffff008061378
_n51_wifi_core_code_fffffff008061378:
.long 0xb4000080 // cbz x0, #0xfffffff008061388
.globl _n51_wifi_core_code_fffffff00806137c
_n51_wifi_core_code_fffffff00806137c:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008061380
_n51_wifi_core_code_fffffff008061380:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008061384
_n51_wifi_core_code_fffffff008061384:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008061388
_n51_wifi_core_code_fffffff008061388:
ldr x0, [x19, #632]
.globl _n51_wifi_core_code_fffffff00806138c
_n51_wifi_core_code_fffffff00806138c:
.long 0xb4000080 // cbz x0, #0xfffffff00806139c
.globl _n51_wifi_core_code_fffffff008061390
_n51_wifi_core_code_fffffff008061390:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008061394
_n51_wifi_core_code_fffffff008061394:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008061398
_n51_wifi_core_code_fffffff008061398:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff00806139c
_n51_wifi_core_code_fffffff00806139c:
ldr x0, [x19, #608]
.globl _n51_wifi_core_code_fffffff0080613a0
_n51_wifi_core_code_fffffff0080613a0:
.long 0xb4000080 // cbz x0, #0xfffffff0080613b0
.globl _n51_wifi_core_code_fffffff0080613a4
_n51_wifi_core_code_fffffff0080613a4:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080613a8
_n51_wifi_core_code_fffffff0080613a8:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080613ac
_n51_wifi_core_code_fffffff0080613ac:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff0080613b0
_n51_wifi_core_code_fffffff0080613b0:
str xzr, [x19, #608]
.globl _n51_wifi_core_code_fffffff0080613b4
_n51_wifi_core_code_fffffff0080613b4:
ldr x0, [x19, #584]
.globl _n51_wifi_core_code_fffffff0080613b8
_n51_wifi_core_code_fffffff0080613b8:
.long 0xb4000080 // cbz x0, #0xfffffff0080613c8
.globl _n51_wifi_core_code_fffffff0080613bc
_n51_wifi_core_code_fffffff0080613bc:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080613c0
_n51_wifi_core_code_fffffff0080613c0:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080613c4
_n51_wifi_core_code_fffffff0080613c4:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff0080613c8
_n51_wifi_core_code_fffffff0080613c8:
str xzr, [x19, #584]
.globl _n51_wifi_core_code_fffffff0080613cc
_n51_wifi_core_code_fffffff0080613cc:
.long 0xa9417bfd // ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080613d0
_n51_wifi_core_code_fffffff0080613d0:
.long 0xa8c24ff4 // ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080613d4
_n51_wifi_core_code_fffffff0080613d4:
.long 0xd65f03c0 // ret 
.globl _n51_wifi_core_code_fffffff008069d7c
_n51_wifi_core_code_fffffff008069d7c:
.long 0xa9be4ff4 // stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008069d80
_n51_wifi_core_code_fffffff008069d80:
.long 0xa9017bfd // stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008069d84
_n51_wifi_core_code_fffffff008069d84:
.long 0x910043fd // add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008069d88
_n51_wifi_core_code_fffffff008069d88:
.long 0xaa0003f3 // mov x19, x0
.globl _n51_wifi_core_code_fffffff008069d8c
_n51_wifi_core_code_fffffff008069d8c:
.long 0xf9416400 // ldr x0, [x0, #0x2c8]
.globl _n51_wifi_core_code_fffffff008069d90
_n51_wifi_core_code_fffffff008069d90:
.long 0xb40001e0 // cbz x0, #0xfffffff008069dcc
.globl _n51_wifi_core_code_fffffff008069d94
_n51_wifi_core_code_fffffff008069d94:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069d98
_n51_wifi_core_code_fffffff008069d98:
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff008069d9c
_n51_wifi_core_code_fffffff008069d9c:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069da0
_n51_wifi_core_code_fffffff008069da0:
.long 0xaa1303e0 // mov x0, x19
.globl _n51_wifi_core_code_fffffff008069da4
_n51_wifi_core_code_fffffff008069da4:
bl _n51_wifi_virtual_parent_get_workloop
.globl _n51_wifi_core_code_fffffff008069da8
_n51_wifi_core_code_fffffff008069da8:
ldr x1, [x19, #720]
.globl _n51_wifi_core_code_fffffff008069dac
_n51_wifi_core_code_fffffff008069dac:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069db0
_n51_wifi_core_code_fffffff008069db0:
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008069db4
_n51_wifi_core_code_fffffff008069db4:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069db8
_n51_wifi_core_code_fffffff008069db8:
ldr x0, [x19, #720]
.globl _n51_wifi_core_code_fffffff008069dbc
_n51_wifi_core_code_fffffff008069dbc:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069dc0
_n51_wifi_core_code_fffffff008069dc0:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008069dc4
_n51_wifi_core_code_fffffff008069dc4:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069dc8
_n51_wifi_core_code_fffffff008069dc8:
str xzr, [x19, #720]
.globl _n51_wifi_core_code_fffffff008069dcc
_n51_wifi_core_code_fffffff008069dcc:
ldr x0, [x19, #688]
.globl _n51_wifi_core_code_fffffff008069dd0
_n51_wifi_core_code_fffffff008069dd0:
.long 0xb40001e0 // cbz x0, #0xfffffff008069e0c
.globl _n51_wifi_core_code_fffffff008069dd4
_n51_wifi_core_code_fffffff008069dd4:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069dd8
_n51_wifi_core_code_fffffff008069dd8:
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff008069ddc
_n51_wifi_core_code_fffffff008069ddc:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069de0
_n51_wifi_core_code_fffffff008069de0:
.long 0xaa1303e0 // mov x0, x19
.globl _n51_wifi_core_code_fffffff008069de4
_n51_wifi_core_code_fffffff008069de4:
bl _n51_wifi_virtual_parent_get_workloop
.globl _n51_wifi_core_code_fffffff008069de8
_n51_wifi_core_code_fffffff008069de8:
ldr x1, [x19, #688]
.globl _n51_wifi_core_code_fffffff008069dec
_n51_wifi_core_code_fffffff008069dec:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069df0
_n51_wifi_core_code_fffffff008069df0:
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008069df4
_n51_wifi_core_code_fffffff008069df4:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069df8
_n51_wifi_core_code_fffffff008069df8:
ldr x0, [x19, #688]
.globl _n51_wifi_core_code_fffffff008069dfc
_n51_wifi_core_code_fffffff008069dfc:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069e00
_n51_wifi_core_code_fffffff008069e00:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008069e04
_n51_wifi_core_code_fffffff008069e04:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069e08
_n51_wifi_core_code_fffffff008069e08:
str xzr, [x19, #688]
.globl _n51_wifi_core_code_fffffff008069e0c
_n51_wifi_core_code_fffffff008069e0c:
ldr x0, [x19, #696]
.globl _n51_wifi_core_code_fffffff008069e10
_n51_wifi_core_code_fffffff008069e10:
.long 0xb40001e0 // cbz x0, #0xfffffff008069e4c
.globl _n51_wifi_core_code_fffffff008069e14
_n51_wifi_core_code_fffffff008069e14:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069e18
_n51_wifi_core_code_fffffff008069e18:
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff008069e1c
_n51_wifi_core_code_fffffff008069e1c:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069e20
_n51_wifi_core_code_fffffff008069e20:
.long 0xaa1303e0 // mov x0, x19
.globl _n51_wifi_core_code_fffffff008069e24
_n51_wifi_core_code_fffffff008069e24:
bl _n51_wifi_virtual_parent_get_workloop
.globl _n51_wifi_core_code_fffffff008069e28
_n51_wifi_core_code_fffffff008069e28:
ldr x1, [x19, #696]
.globl _n51_wifi_core_code_fffffff008069e2c
_n51_wifi_core_code_fffffff008069e2c:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069e30
_n51_wifi_core_code_fffffff008069e30:
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008069e34
_n51_wifi_core_code_fffffff008069e34:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069e38
_n51_wifi_core_code_fffffff008069e38:
ldr x0, [x19, #696]
.globl _n51_wifi_core_code_fffffff008069e3c
_n51_wifi_core_code_fffffff008069e3c:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069e40
_n51_wifi_core_code_fffffff008069e40:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008069e44
_n51_wifi_core_code_fffffff008069e44:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069e48
_n51_wifi_core_code_fffffff008069e48:
str xzr, [x19, #696]
.globl _n51_wifi_core_code_fffffff008069e4c
_n51_wifi_core_code_fffffff008069e4c:
ldr x0, [x19, #704]
.globl _n51_wifi_core_code_fffffff008069e50
_n51_wifi_core_code_fffffff008069e50:
.long 0xb40001e0 // cbz x0, #0xfffffff008069e8c
.globl _n51_wifi_core_code_fffffff008069e54
_n51_wifi_core_code_fffffff008069e54:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069e58
_n51_wifi_core_code_fffffff008069e58:
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff008069e5c
_n51_wifi_core_code_fffffff008069e5c:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069e60
_n51_wifi_core_code_fffffff008069e60:
.long 0xaa1303e0 // mov x0, x19
.globl _n51_wifi_core_code_fffffff008069e64
_n51_wifi_core_code_fffffff008069e64:
bl _n51_wifi_virtual_parent_get_workloop
.globl _n51_wifi_core_code_fffffff008069e68
_n51_wifi_core_code_fffffff008069e68:
ldr x1, [x19, #704]
.globl _n51_wifi_core_code_fffffff008069e6c
_n51_wifi_core_code_fffffff008069e6c:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069e70
_n51_wifi_core_code_fffffff008069e70:
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008069e74
_n51_wifi_core_code_fffffff008069e74:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069e78
_n51_wifi_core_code_fffffff008069e78:
ldr x0, [x19, #704]
.globl _n51_wifi_core_code_fffffff008069e7c
_n51_wifi_core_code_fffffff008069e7c:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069e80
_n51_wifi_core_code_fffffff008069e80:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008069e84
_n51_wifi_core_code_fffffff008069e84:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069e88
_n51_wifi_core_code_fffffff008069e88:
str xzr, [x19, #704]
.globl _n51_wifi_core_code_fffffff008069e8c
_n51_wifi_core_code_fffffff008069e8c:
ldr x0, [x19, #712]
.globl _n51_wifi_core_code_fffffff008069e90
_n51_wifi_core_code_fffffff008069e90:
.long 0xb40001e0 // cbz x0, #0xfffffff008069ecc
.globl _n51_wifi_core_code_fffffff008069e94
_n51_wifi_core_code_fffffff008069e94:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069e98
_n51_wifi_core_code_fffffff008069e98:
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff008069e9c
_n51_wifi_core_code_fffffff008069e9c:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069ea0
_n51_wifi_core_code_fffffff008069ea0:
.long 0xaa1303e0 // mov x0, x19
.globl _n51_wifi_core_code_fffffff008069ea4
_n51_wifi_core_code_fffffff008069ea4:
bl _n51_wifi_virtual_parent_get_workloop
.globl _n51_wifi_core_code_fffffff008069ea8
_n51_wifi_core_code_fffffff008069ea8:
ldr x1, [x19, #712]
.globl _n51_wifi_core_code_fffffff008069eac
_n51_wifi_core_code_fffffff008069eac:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069eb0
_n51_wifi_core_code_fffffff008069eb0:
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008069eb4
_n51_wifi_core_code_fffffff008069eb4:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069eb8
_n51_wifi_core_code_fffffff008069eb8:
ldr x0, [x19, #712]
.globl _n51_wifi_core_code_fffffff008069ebc
_n51_wifi_core_code_fffffff008069ebc:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069ec0
_n51_wifi_core_code_fffffff008069ec0:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008069ec4
_n51_wifi_core_code_fffffff008069ec4:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069ec8
_n51_wifi_core_code_fffffff008069ec8:
str xzr, [x19, #712]
.globl _n51_wifi_core_code_fffffff008069ecc
_n51_wifi_core_code_fffffff008069ecc:
ldr x0, [x19, #2544]
.globl _n51_wifi_core_code_fffffff008069ed0
_n51_wifi_core_code_fffffff008069ed0:
.long 0xb4000080 // cbz x0, #0xfffffff008069ee0
.globl _n51_wifi_core_code_fffffff008069ed4
_n51_wifi_core_code_fffffff008069ed4:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069ed8
_n51_wifi_core_code_fffffff008069ed8:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008069edc
_n51_wifi_core_code_fffffff008069edc:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069ee0
_n51_wifi_core_code_fffffff008069ee0:
ldr x0, [x19, #608]
.globl _n51_wifi_core_code_fffffff008069ee4
_n51_wifi_core_code_fffffff008069ee4:
.long 0xb4000080 // cbz x0, #0xfffffff008069ef4
.globl _n51_wifi_core_code_fffffff008069ee8
_n51_wifi_core_code_fffffff008069ee8:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069eec
_n51_wifi_core_code_fffffff008069eec:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008069ef0
_n51_wifi_core_code_fffffff008069ef0:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069ef4
_n51_wifi_core_code_fffffff008069ef4:
str xzr, [x19, #608]
.globl _n51_wifi_core_code_fffffff008069ef8
_n51_wifi_core_code_fffffff008069ef8:
ldr x0, [x19, #584]
.globl _n51_wifi_core_code_fffffff008069efc
_n51_wifi_core_code_fffffff008069efc:
.long 0xb4000080 // cbz x0, #0xfffffff008069f0c
.globl _n51_wifi_core_code_fffffff008069f00
_n51_wifi_core_code_fffffff008069f00:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008069f04
_n51_wifi_core_code_fffffff008069f04:
.long 0xf9401508 // ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008069f08
_n51_wifi_core_code_fffffff008069f08:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_core_code_fffffff008069f0c
_n51_wifi_core_code_fffffff008069f0c:
str xzr, [x19, #584]
.globl _n51_wifi_core_code_fffffff008069f10
_n51_wifi_core_code_fffffff008069f10:
.long 0xa9417bfd // ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008069f14
_n51_wifi_core_code_fffffff008069f14:
.long 0xa8c24ff4 // ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008069f18
_n51_wifi_core_code_fffffff008069f18:
.long 0xd65f03c0 // ret 
.subsections_via_symbols
