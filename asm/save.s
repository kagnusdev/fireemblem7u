    .include "asm_prelude.inc"

    thumb_func_start func_0809E934
func_0809E934: @ 0x0809E934
    push {r4, r5, lr}
    adds r4, r0, #0
    bl func_08079930
    adds r5, r0, #0
    bl func_08079938
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r4, #0
    bl WriteAndVerifySramFast
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0809E934

    thumb_func_start func_0809E954
func_0809E954: @ 0x0809E954
    push {r4, r5, lr}
    adds r4, r0, #0
    bl func_08079924
    adds r5, r0, #0
    bl func_0807992C
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r4, #0
    bl WriteAndVerifySramFast
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0809E954

    thumb_func_start func_0809E974
func_0809E974: @ 0x0809E974
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    ldr r4, .L0809E998 @ =0x03005E70
    bl func_08079930
    adds r5, r0, #0
    bl func_08079938
    adds r2, r0, #0
    ldr r3, [r4]
    adds r0, r6, #0
    adds r1, r5, #0
    bl _call_via_r3
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809E998: .4byte 0x03005E70
    func_end func_0809E974

    thumb_func_start func_0809E99C
func_0809E99C: @ 0x0809E99C
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    ldr r4, .L0809E9C0 @ =0x03005E70
    bl func_08079924
    adds r5, r0, #0
    bl func_0807992C
    adds r2, r0, #0
    ldr r3, [r4]
    adds r0, r6, #0
    adds r1, r5, #0
    bl _call_via_r3
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809E9C0: .4byte 0x03005E70
    func_end func_0809E99C

    thumb_func_start func_0809E9C4
func_0809E9C4: @ 0x0809E9C4
    push {r4, lr}
    adds r4, r0, #0
    bl func_0802E700
    adds r1, r4, #0
    movs r2, #0xc8
    bl WriteAndVerifySramFast
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809E9C4

    thumb_func_start func_0809E9DC
func_0809E9DC: @ 0x0809E9DC
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, .L0809E9F8 @ =0x03005E70
    bl func_0802E700
    adds r1, r0, #0
    ldr r3, [r4]
    adds r0, r5, #0
    movs r2, #0xc8
    bl _call_via_r3
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809E9F8: .4byte 0x03005E70
    func_end func_0809E9DC

    thumb_func_start func_0809E9FC
func_0809E9FC: @ 0x0809E9FC
    push {r4, r5, lr}
    sub sp, #0x64
    movs r4, #0
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809EA4C
    mov r0, sp
    bl MetaSave_CountCompletedPlaythroughs
    adds r5, r0, #0
    bl CheckLinkedToFE6
    rsbs r1, r0, #0
    orrs r1, r0
    asrs r4, r1, #0x1f
    movs r0, #2
    ands r4, r0
    mov r0, sp
    ldrb r1, [r0, #0xe]
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L0809EA4C
    movs r0, #0xc
    ands r0, r1
    cmp r0, #0
    beq .L0809EA3A
    movs r4, #0xf
.L0809EA3A:
    movs r2, #0x10
    adds r0, r2, #0
    ands r0, r1
    cmp r0, #0
    beq .L0809EA46
    orrs r4, r2
.L0809EA46:
    cmp r5, #4
    ble .L0809EA4C
    orrs r4, r2
.L0809EA4C:
    adds r0, r4, #0
    add sp, #0x64
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0809E9FC

    thumb_func_start func_0809EA58
func_0809EA58: @ 0x0809EA58
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809EA6C
    movs r0, #0
    b .L0809EA74
.L0809EA6C:
    mov r0, sp
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x1b
    lsrs r0, r0, #0x1f
.L0809EA74:
    add sp, #0x64
    pop {r1}
    bx r1
    func_end func_0809EA58

    thumb_func_start func_0809EA7C
func_0809EA7C: @ 0x0809EA7C
    movs r0, #1
    bx lr
    func_end func_0809EA7C

    thumb_func_start func_0809EA80
func_0809EA80: @ 0x0809EA80
    push {r4, lr}
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809EA94
    movs r0, #0
    b .L0809EAB0
.L0809EA90:
    movs r0, #1
    b .L0809EAB0
.L0809EA94:
    movs r4, #0
.L0809EA96:
    adds r0, r4, #0
    bl func_080A0A30
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809EA90
    adds r4, #1
    cmp r4, #2
    ble .L0809EA96
    bl func_080A1FB8
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
.L0809EAB0:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0809EA80

    thumb_func_start func_0809EAB8
func_0809EAB8: @ 0x0809EAB8
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809EAD8
    mov r1, sp
    movs r0, #3
    ldrb r1, [r1, #0xe]
    ands r0, r1
    cmp r0, #0
    beq .L0809EAD8
    movs r0, #1
    b .L0809EADA
.L0809EAD8:
    movs r0, #0
.L0809EADA:
    add sp, #0x64
    pop {r1}
    bx r1
    func_end func_0809EAB8

    thumb_func_start func_0809EAE0
func_0809EAE0: @ 0x0809EAE0
    push {r4, lr}
    movs r0, #0
    bl MetaSave_HasMetAnyCharacter
    adds r4, r0, #0
    bl WasGameBeatenAtLeastOnce
    ands r0, r4
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0809EAE0

    thumb_func_start func_0809EAFC
func_0809EAFC: @ 0x0809EAFC
    push {r4, lr}
    sub sp, #0x94
    movs r4, #0
    bl WasGameBeatenAtLeastOnce
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809EB10
    movs r0, #0
    b .L0809EB70
.L0809EB10:
    mov r0, sp
    bl func_0809F0D8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809EB6E
    mov r0, sp
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    cmp r0, #0
    beq .L0809EB28
    movs r4, #1
.L0809EB28:
    mov r0, sp
    ldrb r0, [r0, #0x18]
    lsls r0, r0, #0x1f
    cmp r0, #0
    beq .L0809EB36
    movs r0, #2
    orrs r4, r0
.L0809EB36:
    add r0, sp, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    cmp r0, #0
    beq .L0809EB44
    movs r0, #4
    orrs r4, r0
.L0809EB44:
    add r0, sp, #0x48
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    cmp r0, #0
    beq .L0809EB52
    movs r0, #8
    orrs r4, r0
.L0809EB52:
    add r0, sp, #0x60
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    cmp r0, #0
    beq .L0809EB60
    movs r0, #0x10
    orrs r4, r0
.L0809EB60:
    add r0, sp, #0x78
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    cmp r0, #0
    beq .L0809EB6E
    movs r0, #0x20
    orrs r4, r0
.L0809EB6E:
    adds r0, r4, #0
.L0809EB70:
    add sp, #0x94
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0809EAFC

    thumb_func_start func_0809EB78
func_0809EB78: @ 0x0809EB78
    push {r4, lr}
    ldr r4, .L0809EBB4 @ =gBuf
    adds r0, r4, #0
    bl func_0809F134
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809EBB8
    movs r3, #0
    adds r1, r4, #0
    movs r2, #0x1f
.L0809EB8E:
    ldrb r0, [r1]
    cmp r0, #0
    beq .L0809EBA2
    ldrb r0, [r1, #1]
    cmp r0, #0
    bne .L0809EB9C
    movs r3, #1
.L0809EB9C:
    cmp r0, #2
    bne .L0809EBA2
    movs r3, #1
.L0809EBA2:
    adds r1, #0x14
    subs r2, #1
    cmp r2, #0
    bge .L0809EB8E
    cmp r3, #0
    beq .L0809EBB8
    movs r0, #1
    b .L0809EBBA
    .align 2, 0
.L0809EBB4: .4byte gBuf
.L0809EBB8:
    movs r0, #0
.L0809EBBA:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0809EB78

    thumb_func_start func_0809EBC0
func_0809EBC0: @ 0x0809EBC0
    push {r4, r5, r6, r7, lr}
    adds r2, r0, #0
    ldr r7, .L0809EBF0 @ =0x08CE3B5C
    ldr r0, [r7]
    cmp r0, #0
    beq .L0809EC1C
    movs r6, #0
    adds r5, r7, #0
    adds r3, r7, #4
    adds r4, r7, #0
.L0809EBD4:
    ldr r0, [r4]
    cmp r0, r2
    bne .L0809EBE0
    ldr r0, [r3]
    cmp r0, r1
    bne .L0809EBEC
.L0809EBE0:
    ldr r0, [r4]
    cmp r0, r1
    bne .L0809EBF4
    ldr r0, [r3]
    cmp r0, r2
    beq .L0809EBFA
.L0809EBEC:
    movs r0, #2
    b .L0809EC1E
    .align 2, 0
.L0809EBF0: .4byte 0x08CE3B5C
.L0809EBF4:
    ldr r0, [r3]
    cmp r0, r2
    bne .L0809EC00
.L0809EBFA:
    ldr r0, [r4]
    cmp r0, r1
    bne .L0809EBEC
.L0809EC00:
    ldr r0, [r3]
    cmp r0, r1
    bne .L0809EC0C
    ldr r0, [r5]
    cmp r0, r2
    bne .L0809EBEC
.L0809EC0C:
    adds r6, #8
    adds r5, #8
    adds r3, #8
    adds r4, #8
    adds r0, r6, r7
    ldr r0, [r0]
    cmp r0, #0
    bne .L0809EBD4
.L0809EC1C:
    movs r0, #3
.L0809EC1E:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809EBC0

    thumb_func_start func_0809EC24
func_0809EC24: @ 0x0809EC24
    push {r4, r5, lr}
    movs r5, #0
    ldr r4, .L0809EC2C @ =0x08C9F9F4
    b .L0809EC3C
    .align 2, 0
.L0809EC2C: .4byte 0x08C9F9F4
.L0809EC30:
    ldrb r0, [r4]
    ldrb r1, [r4, #1]
    bl func_0809EBC0
    adds r5, r5, r0
    adds r4, #0x14
.L0809EC3C:
    ldrb r0, [r4]
    cmp r0, #0
    bne .L0809EC30
    adds r0, r5, #0
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0809EC24

    thumb_func_start func_0809EC4C
func_0809EC4C: @ 0x0809EC4C
    push {r4, r5, r6, r7, lr}
    sub sp, #0x64
    adds r4, r0, #0
    movs r5, #0
    cmp r4, #0
    bne .L0809EC60
    mov r4, sp
    mov r0, sp
    bl ReadGlobalSaveInfo
.L0809EC60:
    movs r0, #0
    adds r7, r4, #0
    adds r7, #0x20
    movs r6, #3
.L0809EC68:
    movs r2, #0
    adds r4, r0, #1
    adds r0, r7, r0
    ldrb r3, [r0]
.L0809EC70:
    lsls r1, r2, #1
    adds r0, r3, #0
    asrs r0, r1
    ands r0, r6
    adds r5, r5, r0
    adds r2, #1
    cmp r2, #3
    ble .L0809EC70
    adds r0, r4, #0
    cmp r0, #0x1f
    ble .L0809EC68
    adds r0, r5, #0
    add sp, #0x64
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809EC4C

    thumb_func_start func_0809EC90
func_0809EC90: @ 0x0809EC90
    push {r4, r5, lr}
    movs r0, #0
    bl func_0809EC4C
    adds r4, r0, #0
    bl func_0809EC24
    adds r5, r0, #0
    cmp r4, #0
    ble .L0809ECB6
    movs r0, #0x64
    muls r0, r4, r0
    adds r1, r5, #0
    bl __divsi3
    cmp r0, #0
    bne .L0809ECB6
    movs r4, #1
    b .L0809ECC2
.L0809ECB6:
    movs r0, #0x64
    muls r0, r4, r0
    adds r1, r5, #0
    bl __divsi3
    adds r4, r0, #0
.L0809ECC2:
    cmp r4, #0x64
    ble .L0809ECC8
    movs r4, #0x64
.L0809ECC8:
    adds r0, r4, #0
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0809EC90

    thumb_func_start func_0809ECD0
func_0809ECD0: @ 0x0809ECD0
    push {r4, r5, r6, r7, lr}
    sub sp, #0x68
    adds r3, r0, #0
    adds r7, r1, #0
    adds r4, r2, #0
    movs r6, #0
    ldr r5, .L0809ECF4 @ =0x08C9F9F4
    cmp r4, #0
    bne .L0809ECEE
    mov r4, sp
    mov r0, sp
    str r3, [sp, #0x64]
    bl ReadGlobalSaveInfo
    ldr r3, [sp, #0x64]
.L0809ECEE:
    adds r4, #0x20
    b .L0809ECFC
    .align 2, 0
.L0809ECF4: .4byte 0x08C9F9F4
.L0809ECF8:
    adds r6, #1
    adds r5, #0x14
.L0809ECFC:
    ldrb r0, [r5]
    cmp r0, #0
    beq .L0809ED18
    adds r1, r0, #0
    cmp r1, r3
    bne .L0809ED0E
    ldrb r0, [r5, #1]
    cmp r0, r7
    beq .L0809ED18
.L0809ED0E:
    cmp r1, r7
    bne .L0809ECF8
    ldrb r0, [r5, #1]
    cmp r0, r3
    bne .L0809ECF8
.L0809ED18:
    asrs r1, r6, #2
    movs r2, #3
    ands r6, r2
    lsls r0, r6, #1
    adds r1, r4, r1
    ldrb r1, [r1]
    asrs r1, r0
    adds r0, r1, #0
    ands r0, r2
    add sp, #0x68
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809ECD0

    thumb_func_start func_0809ED34
func_0809ED34: @ 0x0809ED34
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x78
    mov sb, r0
    adds r6, r1, #0
    mov sl, r2
    ldr r1, .L0809ED74 @ =0x08BDCE4C
    mov r7, sb
    subs r7, #1
    movs r0, #0x34
    adds r2, r7, #0
    muls r2, r0, r2
    str r2, [sp, #0x64]
    adds r0, r1, #0
    adds r0, #0x2c
    adds r2, r2, r0
    mov r8, r2
    ldr r0, [r2]
    cmp r0, #0
    bne .L0809ED78
    movs r0, #0
    movs r1, #6
.L0809ED66:
    strb r0, [r6]
    adds r6, #1
    subs r1, #1
    cmp r1, #0
    bge .L0809ED66
    b .L0809EE3A
    .align 2, 0
.L0809ED74: .4byte 0x08BDCE4C
.L0809ED78:
    movs r5, #0
    ldr r4, .L0809EE00 @ =0x08C9F9F4
    mov r3, sl
    cmp r3, #0
    bne .L0809ED8A
    mov sl, sp
    mov r0, sp
    bl ReadGlobalSaveInfo
.L0809ED8A:
    ldrb r0, [r4]
    str r7, [sp, #0x70]
    cmp r0, #0
    beq .L0809EE1A
    mov r7, r8
    str r7, [sp, #0x6c]
    ldr r0, [sp, #0x64]
    str r0, [sp, #0x68]
.L0809ED9A:
    ldrb r0, [r4]
    cmp r0, sb
    beq .L0809EDB0
    ldrb r0, [r4, #1]
    adds r1, r5, #1
    mov ip, r1
    adds r2, r4, #0
    adds r2, #0x14
    str r2, [sp, #0x74]
    cmp r0, sb
    bne .L0809EE10
.L0809EDB0:
    asrs r2, r5, #2
    adds r0, r5, #0
    movs r3, #3
    ands r0, r3
    lsls r0, r0, #1
    mov r8, r0
    movs r1, #0
    ldr r7, [sp, #0x6c]
    ldr r0, [r7]
    adds r5, #1
    mov ip, r5
    adds r3, r4, #0
    adds r3, #0x14
    str r3, [sp, #0x74]
    ldrb r0, [r0, #0x15]
    cmp r1, r0
    bge .L0809EE10
    ldr r0, .L0809EE04 @ =0x08BDCE78
    ldr r5, [sp, #0x68]
    adds r3, r5, r0
    mov r0, sl
    adds r0, #0x20
    adds r5, r0, r2
.L0809EDDE:
    ldr r2, [r3]
    adds r0, r2, r1
    ldrb r0, [r0]
    ldrb r7, [r4]
    cmp r7, r0
    beq .L0809EDF0
    ldrb r7, [r4, #1]
    cmp r7, r0
    bne .L0809EE08
.L0809EDF0:
    adds r1, r6, r1
    ldrb r0, [r5]
    mov r2, r8
    asrs r0, r2
    movs r3, #3
    ands r0, r3
    strb r0, [r1]
    b .L0809EE10
    .align 2, 0
.L0809EE00: .4byte 0x08C9F9F4
.L0809EE04: .4byte 0x08BDCE78
.L0809EE08:
    adds r1, #1
    ldrb r2, [r2, #0x15]
    cmp r1, r2
    blt .L0809EDDE
.L0809EE10:
    mov r5, ip
    ldr r4, [sp, #0x74]
    ldrb r0, [r4]
    cmp r0, #0
    bne .L0809ED9A
.L0809EE1A:
    movs r0, #0x34
    ldr r5, [sp, #0x70]
    muls r0, r5, r0
    ldr r1, .L0809EE4C @ =0x08BDCE4C
    adds r1, #0x2c
    adds r0, r0, r1
    ldr r0, [r0]
    ldrb r1, [r0, #0x15]
    cmp r1, #6
    bgt .L0809EE3A
    movs r2, #0
.L0809EE30:
    adds r0, r6, r1
    strb r2, [r0]
    adds r1, #1
    cmp r1, #6
    ble .L0809EE30
.L0809EE3A:
    add sp, #0x78
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809EE4C: .4byte 0x08BDCE4C
    func_end func_0809ED34

    thumb_func_start func_0809EE50
func_0809EE50: @ 0x0809EE50
    push {r4, r5, r6, r7, lr}
    sub sp, #0x64
    adds r5, r0, #0
    adds r4, r1, #0
    movs r6, #3
    ands r6, r2
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809EEC0
    movs r3, #0
    ldr r2, .L0809EE70 @ =0x08C9F9F4
    add r7, sp, #0x20
    b .L0809EE78
    .align 2, 0
.L0809EE70: .4byte 0x08C9F9F4
.L0809EE74:
    adds r3, #1
    adds r2, #0x14
.L0809EE78:
    ldrb r0, [r2]
    cmp r0, #0
    beq .L0809EE94
    adds r1, r0, #0
    cmp r1, r5
    bne .L0809EE8A
    ldrb r0, [r2, #1]
    cmp r0, r4
    beq .L0809EE94
.L0809EE8A:
    cmp r1, r4
    bne .L0809EE74
    ldrb r0, [r2, #1]
    cmp r0, r5
    bne .L0809EE74
.L0809EE94:
    asrs r0, r3, #2
    movs r4, #3
    ands r3, r4
    lsls r1, r3, #1
    adds r3, r7, r0
    ldrb r2, [r3]
    adds r0, r2, #0
    asrs r0, r1
    ands r0, r4
    cmp r0, r6
    bge .L0809EEC0
    adds r0, r4, #0
    lsls r0, r1
    bics r2, r0
    lsls r6, r1
    adds r0, r2, r6
    strb r0, [r3]
    mov r0, sp
    bl WriteGlobalSaveInfo
    movs r0, #1
    b .L0809EEC2
.L0809EEC0:
    movs r0, #0
.L0809EEC2:
    add sp, #0x64
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809EE50

    thumb_func_start MetaSave_SetMetCharacter
MetaSave_SetMetCharacter: @ 0x0809EECC
    push {r4, r5, lr}
    sub sp, #0x64
    adds r4, r0, #0
    adds r5, r1, #0
    movs r3, #0
    movs r0, #0x80
    lsls r0, r0, #1
    cmp r4, r0
    bgt .L0809EF0C
    cmp r5, #0
    bne .L0809EEEC
    mov r5, sp
    mov r0, sp
    bl ReadGlobalSaveInfo
    movs r3, #1
.L0809EEEC:
    asrs r0, r4, #3
    adds r2, r5, #0
    adds r2, #0x40
    adds r2, r2, r0
    movs r1, #7
    ands r1, r4
    movs r0, #1
    lsls r0, r1
    ldrb r1, [r2]
    orrs r0, r1
    strb r0, [r2]
    cmp r3, #0
    beq .L0809EF0C
    adds r0, r5, #0
    bl WriteGlobalSaveInfo
.L0809EF0C:
    add sp, #0x64
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end MetaSave_SetMetCharacter

    thumb_func_start MetaSave_HasMetCharacter
MetaSave_HasMetCharacter: @ 0x0809EF14
    push {r4, r5, lr}
    sub sp, #0x64
    adds r5, r0, #0
    adds r4, r1, #0
    movs r0, #0x80
    lsls r0, r0, #1
    cmp r5, r0
    bgt .L0809EF4A
    cmp r4, #0
    bne .L0809EF30
    mov r4, sp
    mov r0, sp
    bl ReadGlobalSaveInfo
.L0809EF30:
    asrs r0, r5, #3
    adds r1, r4, #0
    adds r1, #0x40
    adds r1, r1, r0
    movs r0, #7
    ands r0, r5
    ldrb r1, [r1]
    asrs r1, r0
    adds r0, r1, #0
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    bne .L0809EF4E
.L0809EF4A:
    movs r0, #0
    b .L0809EF50
.L0809EF4E:
    movs r0, #1
.L0809EF50:
    add sp, #0x64
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end MetaSave_HasMetCharacter

    thumb_func_start MetaSave_HasMetAnyCharacter
MetaSave_HasMetAnyCharacter: @ 0x0809EF58
    push {r4, lr}
    sub sp, #0x64
    adds r4, r0, #0
    cmp r4, #0
    bne .L0809EF6A
    mov r4, sp
    mov r0, sp
    bl ReadGlobalSaveInfo
.L0809EF6A:
    movs r1, #0
    adds r2, r4, #0
    adds r2, #0x40
.L0809EF70:
    adds r0, r2, r1
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0809EF7C
    movs r0, #1
    b .L0809EF84
.L0809EF7C:
    adds r1, #1
    cmp r1, #0x1f
    ble .L0809EF70
    movs r0, #0
.L0809EF84:
    add sp, #0x64
    pop {r4}
    pop {r1}
    bx r1
    func_end MetaSave_HasMetAnyCharacter

    thumb_func_start func_0809EF8C
func_0809EF8C: @ 0x0809EF8C
    bx lr
    func_end func_0809EF8C

    thumb_func_start func_0809EF90
func_0809EF90: @ 0x0809EF90
    bx lr
    func_end func_0809EF90

    thumb_func_start WasGameBeatenAtLeastOnce
WasGameBeatenAtLeastOnce: @ 0x0809EF94
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809EFB4
    mov r1, sp
    movs r0, #1
    ldrb r1, [r1, #0xe]
    ands r0, r1
    cmp r0, #0
    beq .L0809EFB4
    movs r0, #1
    b .L0809EFB6
.L0809EFB4:
    movs r0, #0
.L0809EFB6:
    add sp, #0x64
    pop {r1}
    bx r1
    func_end WasGameBeatenAtLeastOnce

    thumb_func_start CheckLinkedToFE6
CheckLinkedToFE6: @ 0x0809EFBC
    push {r4, lr}
    sub sp, #0x88
    add r4, sp, #0x24
    adds r0, r4, #0
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809EFE4
    adds r0, r4, #0
    bl MetaSave_CountCompletedPlaythroughs
    cmp r0, #9
    ble .L0809EFDC
    movs r0, #2
    b .L0809EFF8
.L0809EFDC:
    cmp r0, #7
    ble .L0809EFE4
    movs r0, #1
    b .L0809EFF8
.L0809EFE4:
    mov r0, sp
    bl func_0809F000
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809EFF4
    movs r0, #0
    b .L0809EFF8
.L0809EFF4:
    mov r0, sp
    ldrh r0, [r0, #0x20]
.L0809EFF8:
    add sp, #0x88
    pop {r4}
    pop {r1}
    bx r1
    func_end CheckLinkedToFE6

    thumb_func_start func_0809F000
func_0809F000: @ 0x0809F000
    push {r4, lr}
    sub sp, #0x24
    adds r4, r0, #0
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F04C
    cmp r4, #0
    bne .L0809F016
    mov r4, sp
.L0809F016:
    ldr r1, .L0809F040 @ =0x03005E70
    ldr r0, .L0809F044 @ =0x08CE3B58
    ldr r0, [r0]
    ldr r2, .L0809F048 @ =0x000070D8
    adds r0, r0, r2
    ldr r3, [r1]
    adds r1, r4, #0
    movs r2, #0x24
    bl _call_via_r3
    adds r0, r4, #0
    movs r1, #0x22
    bl Checksum16
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    ldrh r4, [r4, #0x22]
    cmp r4, r0
    bne .L0809F04C
    movs r0, #1
    b .L0809F04E
    .align 2, 0
.L0809F040: .4byte 0x03005E70
.L0809F044: .4byte 0x08CE3B58
.L0809F048: .4byte 0x000070D8
.L0809F04C:
    movs r0, #0
.L0809F04E:
    add sp, #0x24
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0809F000

    thumb_func_start WriteFe6LinkSaveInfo
WriteFe6LinkSaveInfo: @ 0x0809F058
    push {r4, lr}
    adds r4, r0, #0
    movs r1, #0x22
    bl Checksum16
    strh r0, [r4, #0x22]
    ldr r0, .L0809F07C @ =0x08CE3B58
    ldr r1, [r0]
    ldr r0, .L0809F080 @ =0x000070D8
    adds r1, r1, r0
    adds r0, r4, #0
    movs r2, #0x24
    bl WriteAndVerifySramFast
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809F07C: .4byte 0x08CE3B58
.L0809F080: .4byte 0x000070D8
    func_end WriteFe6LinkSaveInfo

    thumb_func_start func_0809F084
func_0809F084: @ 0x0809F084
    push {lr}
    sub sp, #4
    adds r1, r0, #0
    movs r0, #0
    str r0, [sp]
    ldr r2, .L0809F09C @ =0x01000009
    mov r0, sp
    bl CpuFastSet
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L0809F09C: .4byte 0x01000009
    func_end func_0809F084

    thumb_func_start func_0809F0A0
func_0809F0A0: @ 0x0809F0A0
    asrs r2, r1, #5
    lsls r2, r2, #2
    adds r0, r0, r2
    ldr r0, [r0]
    movs r2, #0x1f
    ands r2, r1
    movs r1, #1
    lsls r1, r2
    ands r0, r1
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bx lr
    func_end func_0809F0A0

    thumb_func_start func_0809F0B8
func_0809F0B8: @ 0x0809F0B8
    asrs r2, r1, #5
    lsls r2, r2, #2
    adds r0, r0, r2
    movs r2, #0x1f
    ands r2, r1
    movs r3, #1
    lsls r3, r2
    ldr r1, [r0]
    orrs r1, r3
    str r1, [r0]
    bx lr
    func_end func_0809F0B8

    thumb_func_start func_0809F0D0
func_0809F0D0: @ 0x0809F0D0
    strh r1, [r0, #0x20]
    bx lr
    func_end func_0809F0D0

    thumb_func_start func_0809F0D4
func_0809F0D4: @ 0x0809F0D4
    ldrh r0, [r0, #0x20]
    bx lr
    func_end func_0809F0D4

    thumb_func_start func_0809F0D8
func_0809F0D8: @ 0x0809F0D8
    push {r4, r5, lr}
    adds r5, r0, #0
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F12C
    cmp r5, #0
    bne .L0809F0EC
    ldr r5, .L0809F11C @ =gBuf
.L0809F0EC:
    ldr r1, .L0809F120 @ =0x03005E70
    ldr r0, .L0809F124 @ =0x08CE3B58
    ldr r0, [r0]
    ldr r2, .L0809F128 @ =0x00007044
    adds r0, r0, r2
    ldr r3, [r1]
    adds r1, r5, #0
    movs r2, #0x94
    bl _call_via_r3
    adds r4, r5, #0
    adds r4, #0x90
    adds r0, r5, #0
    movs r1, #0x90
    bl Checksum16
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    ldrh r4, [r4]
    cmp r4, r0
    bne .L0809F12C
    movs r0, #1
    b .L0809F12E
    .align 2, 0
.L0809F11C: .4byte gBuf
.L0809F120: .4byte 0x03005E70
.L0809F124: .4byte 0x08CE3B58
.L0809F128: .4byte 0x00007044
.L0809F12C:
    movs r0, #0
.L0809F12E:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0809F0D8

    thumb_func_start func_0809F134
func_0809F134: @ 0x0809F134
    push {r4, r5, lr}
    adds r5, r0, #0
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F188
    cmp r5, #0
    bne .L0809F148
    ldr r5, .L0809F178 @ =gBuf
.L0809F148:
    ldr r1, .L0809F17C @ =0x03005E70
    ldr r0, .L0809F180 @ =0x08CE3B58
    ldr r0, [r0]
    ldr r2, .L0809F184 @ =0x00007134
    adds r0, r0, r2
    movs r2, #0xa1
    lsls r2, r2, #2
    ldr r3, [r1]
    adds r1, r5, #0
    bl _call_via_r3
    movs r1, #0xa0
    lsls r1, r1, #2
    adds r4, r5, r1
    adds r0, r5, #0
    bl Checksum16
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    ldrh r4, [r4]
    cmp r4, r0
    bne .L0809F188
    movs r0, #1
    b .L0809F18A
    .align 2, 0
.L0809F178: .4byte gBuf
.L0809F17C: .4byte 0x03005E70
.L0809F180: .4byte 0x08CE3B58
.L0809F184: .4byte 0x00007134
.L0809F188:
    movs r0, #0
.L0809F18A:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0809F134

    thumb_func_start SaveBonusContentData
SaveBonusContentData: @ 0x0809F190
    push {r4, r5, lr}
    adds r5, r0, #0
    movs r4, #0xa0
    lsls r4, r4, #2
    adds r1, r4, #0
    bl Checksum16
    adds r4, r5, r4
    strh r0, [r4]
    ldr r0, .L0809F1BC @ =0x08CE3B58
    ldr r1, [r0]
    ldr r0, .L0809F1C0 @ =0x00007134
    adds r1, r1, r0
    movs r2, #0xa1
    lsls r2, r2, #2
    adds r0, r5, #0
    bl WriteAndVerifySramFast
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809F1BC: .4byte 0x08CE3B58
.L0809F1C0: .4byte 0x00007134
    func_end SaveBonusContentData

    thumb_func_start func_0809F1C4
func_0809F1C4: @ 0x0809F1C4
    push {r4, lr}
    adds r4, r0, #0
    movs r1, #0x90
    bl Checksum16
    adds r1, r4, #0
    adds r1, #0x90
    strh r0, [r1]
    ldr r0, .L0809F1EC @ =0x08CE3B58
    ldr r1, [r0]
    ldr r0, .L0809F1F0 @ =0x00007044
    adds r1, r1, r0
    adds r0, r4, #0
    movs r2, #0x94
    bl WriteAndVerifySramFast
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809F1EC: .4byte 0x08CE3B58
.L0809F1F0: .4byte 0x00007044
    func_end func_0809F1C4

    thumb_func_start func_0809F1F4
func_0809F1F4: @ 0x0809F1F4
    push {lr}
    sub sp, #0x98
    add r0, sp, #0x94
    movs r1, #0
    strh r1, [r0]
    ldr r2, .L0809F214 @ =0x0100004A
    mov r1, sp
    bl CpuSet
    mov r0, sp
    bl func_0809F1C4
    add sp, #0x98
    pop {r0}
    bx r0
    .align 2, 0
.L0809F214: .4byte 0x0100004A
    func_end func_0809F1F4

    thumb_func_start func_0809F218
func_0809F218: @ 0x0809F218
    ldr r0, .L0809F220 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    subs r0, #1
    bx lr
    .align 2, 0
.L0809F220: .4byte gPlaySt
    func_end func_0809F218

    thumb_func_start func_0809F224
func_0809F224: @ 0x0809F224
    push {r4, r5, r6, r7, lr}
    sub sp, #0x98
    adds r6, r0, #0
    adds r7, r1, #0
    adds r5, r2, #0
    add r0, sp, #0x94
    movs r4, #0
    strh r4, [r0]
    ldr r2, .L0809F25C @ =0x0100000C
    adds r1, r6, #0
    bl CpuSet
    mov r0, sp
    adds r0, #0x96
    strh r4, [r0]
    ldr r2, .L0809F260 @ =0x0100004A
    mov r1, sp
    bl CpuSet
    mov r0, sp
    bl func_0809F0D8
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809F264
    movs r0, #0
    b .L0809F280
    .align 2, 0
.L0809F25C: .4byte 0x0100000C
.L0809F260: .4byte 0x0100004A
.L0809F264:
    lsls r0, r5, #1
    adds r0, r0, r5
    adds r0, r7, r0
    lsls r2, r0, #1
    adds r2, r2, r0
    lsls r2, r2, #3
    adds r1, r6, #0
    mov r3, sp
    adds r0, r3, r2
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    movs r0, #1
.L0809F280:
    add sp, #0x98
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809F224

    thumb_func_start func_0809F288
func_0809F288: @ 0x0809F288
    push {r4, r5, r6, lr}
    sub sp, #0x94
    adds r6, r0, #0
    adds r5, r1, #0
    adds r4, r2, #0
    mov r0, sp
    bl func_0809F0D8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F2BE
    lsls r1, r4, #1
    adds r1, r1, r4
    adds r1, r5, r1
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    mov r2, sp
    adds r1, r2, r0
    adds r0, r6, #0
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    mov r0, sp
    bl func_0809F1C4
.L0809F2BE:
    add sp, #0x94
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_0809F288

    thumb_func_start func_0809F2C8
func_0809F2C8: @ 0x0809F2C8
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r4, r1, #0
    ldrb r2, [r5]
    lsls r0, r2, #0x1f
    cmp r0, #0
    beq .L0809F376
    ldrb r1, [r4]
    lsls r0, r1, #0x1c
    lsrs r1, r0, #0x1d
    lsls r0, r2, #0x1c
    lsrs r0, r0, #0x1d
    cmp r1, r0
    bgt .L0809F376
    cmp r1, r0
    bne .L0809F380
    ldrb r0, [r4, #0x17]
    cmp r0, #0
    beq .L0809F2F4
    ldrb r2, [r5, #0x17]
    cmp r0, r2
    bne .L0809F376
.L0809F2F4:
    ldrh r0, [r4, #2]
    lsls r1, r0, #0x11
    lsrs r1, r1, #0x18
    ldrh r2, [r5, #2]
    lsls r0, r2, #0x11
    lsrs r0, r0, #0x18
    cmp r1, r0
    bgt .L0809F376
    ldrb r0, [r4, #7]
    lsrs r2, r0, #5
    ldr r0, [r4, #8]
    ldr r1, .L0809F37C @ =0x001FFFFF
    ands r0, r1
    lsls r3, r0, #3
    orrs r3, r2
    ldrb r0, [r5, #7]
    lsrs r2, r0, #5
    ldr r0, [r5, #8]
    ands r0, r1
    lsls r0, r0, #3
    orrs r0, r2
    cmp r3, r0
    bgt .L0809F376
    cmp r3, r0
    bne .L0809F380
    ldr r0, [r4, #4]
    lsls r0, r0, #0xf
    lsrs r0, r0, #0x16
    lsls r3, r0, #3
    subs r3, r3, r0
    lsls r3, r3, #5
    adds r3, r3, r0
    lsls r3, r3, #4
    ldrb r2, [r4, #6]
    lsls r1, r2, #0x19
    lsrs r1, r1, #0x1a
    lsls r0, r1, #4
    subs r0, r0, r1
    lsls r0, r0, #2
    adds r3, r3, r0
    ldrh r4, [r4, #6]
    lsls r0, r4, #0x13
    lsrs r0, r0, #0x1a
    adds r3, r3, r0
    ldr r0, [r5, #4]
    lsls r0, r0, #0xf
    lsrs r0, r0, #0x16
    lsls r2, r0, #3
    subs r2, r2, r0
    lsls r2, r2, #5
    adds r2, r2, r0
    lsls r2, r2, #4
    ldrb r0, [r5, #6]
    lsls r1, r0, #0x19
    lsrs r1, r1, #0x1a
    lsls r0, r1, #4
    subs r0, r0, r1
    lsls r0, r0, #2
    adds r2, r2, r0
    ldrh r5, [r5, #6]
    lsls r0, r5, #0x13
    lsrs r0, r0, #0x1a
    adds r2, r2, r0
    cmp r3, r2
    bge .L0809F380
.L0809F376:
    movs r0, #1
    b .L0809F382
    .align 2, 0
.L0809F37C: .4byte 0x001FFFFF
.L0809F380:
    movs r0, #0
.L0809F382:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0809F2C8

    thumb_func_start func_0809F388
func_0809F388: @ 0x0809F388
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    adds r7, r0, #0
    adds r4, r1, #0
    adds r5, r2, #0
    movs r0, #0
    mov sb, r0
    add r0, sp, #4
    movs r1, #0
    mov r8, r1
    mov r2, sb
    strh r2, [r0]
    ldr r2, .L0809F494 @ =0x0100000C
    adds r1, r7, #0
    bl CpuSet
    movs r6, #1
    ldrb r0, [r7]
    orrs r0, r6
    strb r0, [r7]
    movs r0, #3
    ands r4, r0
    lsls r4, r4, #3
    movs r0, #0x19
    rsbs r0, r0, #0
    ldrb r3, [r7, #2]
    ands r0, r3
    orrs r0, r4
    ands r5, r6
    lsls r5, r5, #5
    movs r1, #0x21
    rsbs r1, r1, #0
    ands r0, r1
    orrs r0, r5
    strb r0, [r7, #2]
    bl GetPartyTotalGoldValue
    movs r2, #7
    ands r2, r0
    lsls r2, r2, #5
    movs r1, #0x1f
    ldrb r3, [r7, #7]
    ands r1, r3
    orrs r1, r2
    strb r1, [r7, #7]
    lsls r0, r0, #8
    lsrs r0, r0, #0xb
    ldr r1, [r7, #8]
    ldr r2, .L0809F498 @ =0xFFE00000
    ands r1, r2
    orrs r1, r0
    str r1, [r7, #8]
    ldr r2, .L0809F49C @ =gPlaySt
    adds r0, r2, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    lsrs r0, r0, #0x1f
    ands r0, r6
    lsls r0, r0, #6
    movs r1, #0x41
    rsbs r1, r1, #0
    ldrb r3, [r7, #2]
    ands r1, r3
    orrs r1, r0
    strb r1, [r7, #2]
    ldrh r2, [r2, #0x2c]
    lsls r1, r2, #0x13
    lsrs r1, r1, #0x17
    movs r0, #0xff
    ands r1, r0
    lsls r1, r1, #7
    ldr r0, .L0809F4A0 @ =0xFFFF807F
    ldrh r2, [r7, #2]
    ands r0, r2
    orrs r0, r1
    strh r0, [r7, #2]
    bl func_0809FCB0
    mov r4, sp
    adds r4, #6
    add r5, sp, #8
    mov r6, sp
    adds r6, #0xa
    adds r1, r4, #0
    adds r2, r5, #0
    adds r3, r6, #0
    bl FormatTime
    ldr r1, .L0809F4A4 @ =0x000003FF
    ldrh r4, [r4]
    ands r1, r4
    lsls r1, r1, #7
    ldr r0, [r7, #4]
    ldr r2, .L0809F4A8 @ =0xFFFE007F
    ands r0, r2
    orrs r0, r1
    str r0, [r7, #4]
    movs r1, #0x3f
    ldrh r5, [r5]
    ands r1, r5
    lsls r1, r1, #1
    movs r0, #0x7f
    rsbs r0, r0, #0
    ldrb r3, [r7, #6]
    ands r0, r3
    orrs r0, r1
    strb r0, [r7, #6]
    movs r1, #0x3f
    ldrh r6, [r6]
    ands r1, r6
    lsls r1, r1, #7
    ldr r0, .L0809F4AC @ =0xFFFFE07F
    ldrh r2, [r7, #6]
    ands r0, r2
    orrs r0, r1
    strh r0, [r7, #6]
    movs r0, #0x7f
    ldrb r3, [r7, #3]
    ands r0, r3
    strb r0, [r7, #3]
    movs r0, #0x80
    rsbs r0, r0, #0
    ldrb r1, [r7, #4]
    ands r0, r1
    strb r0, [r7, #4]
    mov r2, r8
    strb r2, [r7, #0x17]
    movs r4, #1
    b .L0809F4B8
    .align 2, 0
.L0809F494: .4byte 0x0100000C
.L0809F498: .4byte 0xFFE00000
.L0809F49C: .4byte gPlaySt
.L0809F4A0: .4byte 0xFFFF807F
.L0809F4A4: .4byte 0x000003FF
.L0809F4A8: .4byte 0xFFFE007F
.L0809F4AC: .4byte 0xFFFFE07F
.L0809F4B0:
    ldrb r0, [r2, #4]
    strb r0, [r7, #0x17]
    b .L0809F4E0
.L0809F4B6:
    adds r4, #1
.L0809F4B8:
    cmp r4, #0x3f
    bgt .L0809F4E0
    adds r0, r4, #0
    bl GetUnit
    cmp r0, #0
    beq .L0809F4B6
    ldr r2, [r0]
    cmp r2, #0
    beq .L0809F4B6
    ldr r1, [r0, #0xc]
    movs r0, #0x80
    lsls r0, r0, #6
    ands r0, r1
    cmp r0, #0
    beq .L0809F4B6
    movs r0, #4
    ands r1, r0
    cmp r1, #0
    beq .L0809F4B0
.L0809F4E0:
    movs r5, #1
    movs r3, #0xc
    adds r3, r3, r7
    mov sl, r3
    movs r0, #0x7f
    mov r8, r0
    movs r6, #0x7f
.L0809F4EE:
    adds r0, r5, #0
    bl GetUnit
    adds r4, r0, #0
    cmp r4, #0
    beq .L0809F548
    ldr r2, [r4]
    cmp r2, #0
    beq .L0809F548
    ldr r0, [r4, #0xc]
    ldr r1, .L0809F60C @ =0x00010004
    ands r0, r1
    cmp r0, #0
    bne .L0809F548
    ldrb r0, [r2, #4]
    bl func_080A0210
    cmp r0, sb
    ble .L0809F548
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    bl func_080A0210
    mov sb, r0
    ldr r0, [r4]
    ldrb r2, [r0, #4]
    movs r1, #1
    ands r1, r2
    lsls r1, r1, #7
    adds r0, r6, #0
    ldrb r3, [r7, #3]
    ands r0, r3
    orrs r0, r1
    strb r0, [r7, #3]
    lsrs r2, r2, #1
    ands r2, r6
    mov r0, r8
    ands r2, r0
    movs r1, #0x80
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r3, [r7, #4]
    ands r0, r3
    orrs r0, r2
    strb r0, [r7, #4]
.L0809F548:
    adds r5, #1
    cmp r5, #0x3f
    ble .L0809F4EE
    bl func_080B62F4
    movs r5, #7
    ands r0, r5
    lsls r0, r0, #4
    movs r1, #0x71
    rsbs r1, r1, #0
    ldrb r2, [r7]
    ands r1, r2
    orrs r1, r0
    strb r1, [r7]
    bl func_080B6550
    ands r0, r5
    lsls r0, r0, #2
    movs r1, #0x1d
    rsbs r1, r1, #0
    ldrb r3, [r7, #1]
    ands r1, r3
    orrs r1, r0
    strb r1, [r7, #1]
    bl func_080B63EC
    movs r1, #7
    ands r0, r1
    lsls r0, r0, #7
    ldr r1, .L0809F610 @ =0xFFFFFC7F
    ldrh r2, [r7]
    ands r1, r2
    orrs r1, r0
    strh r1, [r7]
    bl func_080B6424
    lsls r0, r0, #5
    movs r1, #0x1f
    ldrb r3, [r7, #1]
    ands r1, r3
    orrs r1, r0
    strb r1, [r7, #1]
    bl func_080B651C
    ands r0, r5
    movs r4, #8
    rsbs r4, r4, #0
    ldrb r1, [r7, #2]
    ands r4, r1
    orrs r4, r0
    strb r4, [r7, #2]
    ldrb r2, [r7]
    lsls r0, r2, #0x19
    lsrs r0, r0, #0x1d
    ldrh r3, [r7]
    lsls r1, r3, #0x16
    lsrs r1, r1, #0x1d
    ldrb r3, [r7, #1]
    lsls r2, r3, #0x1b
    lsrs r2, r2, #0x1d
    lsrs r3, r3, #5
    lsls r4, r4, #0x1d
    lsrs r4, r4, #0x1d
    str r4, [sp]
    bl func_080B65F0
    ands r0, r5
    lsls r0, r0, #1
    movs r1, #0xf
    rsbs r1, r1, #0
    ldrb r2, [r7]
    ands r1, r2
    orrs r1, r0
    strb r1, [r7]
    bl func_0809FB70
    movs r1, #0x3f
    ands r0, r1
    lsls r0, r0, #5
    ldr r1, .L0809F614 @ =0xFFFFF81F
    ldrh r3, [r7, #0xa]
    ands r1, r3
    orrs r1, r0
    strh r1, [r7, #0xa]
    bl GetTacticianName
    adds r1, r0, #0
    mov r0, sl
    bl strcpy
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809F60C: .4byte 0x00010004
.L0809F610: .4byte 0xFFFFFC7F
.L0809F614: .4byte 0xFFFFF81F
    func_end func_0809F388

    thumb_func_start SaveEndgameRankings
SaveEndgameRankings: @ 0x0809F618
    push {r4, r5, r6, lr}
    sub sp, #0x30
    bl func_0809F218
    adds r6, r0, #0
    ldr r0, .L0809F664 @ =gPlaySt
    ldrb r0, [r0, #0x14]
    lsrs r4, r0, #6
    movs r0, #1
    ands r4, r0
    add r5, sp, #0x18
    adds r0, r5, #0
    adds r1, r6, #0
    adds r2, r4, #0
    bl func_0809F388
    mov r0, sp
    adds r1, r6, #0
    adds r2, r4, #0
    bl func_0809F224
    mov r0, sp
    adds r1, r5, #0
    bl func_0809F2C8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F65A
    adds r0, r5, #0
    adds r1, r6, #0
    adds r2, r4, #0
    bl func_0809F288
.L0809F65A:
    add sp, #0x30
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809F664: .4byte gPlaySt
    func_end SaveEndgameRankings

    thumb_func_start func_0809F668
func_0809F668: @ 0x0809F668
    push {lr}
    sub sp, #0x28
    add r0, sp, #0x24
    movs r1, #0
    strh r1, [r0]
    ldr r2, .L0809F688 @ =0x01000012
    mov r1, sp
    bl CpuSet
    mov r0, sp
    bl func_0809F6E4
    add sp, #0x28
    pop {r0}
    bx r0
    .align 2, 0
.L0809F688: .4byte 0x01000012
    func_end func_0809F668

    thumb_func_start func_0809F68C
func_0809F68C: @ 0x0809F68C
    push {r4, lr}
    sub sp, #0x24
    adds r4, r0, #0
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F6D8
    cmp r4, #0
    bne .L0809F6A2
    mov r4, sp
.L0809F6A2:
    ldr r1, .L0809F6CC @ =0x03005E70
    ldr r0, .L0809F6D0 @ =0x08CE3B58
    ldr r0, [r0]
    ldr r2, .L0809F6D4 @ =0x000070FC
    adds r0, r0, r2
    ldr r3, [r1]
    adds r1, r4, #0
    movs r2, #0x24
    bl _call_via_r3
    adds r0, r4, #0
    movs r1, #0x20
    bl Checksum16
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    ldrh r4, [r4, #0x20]
    cmp r4, r0
    bne .L0809F6D8
    movs r0, #1
    b .L0809F6DA
    .align 2, 0
.L0809F6CC: .4byte 0x03005E70
.L0809F6D0: .4byte 0x08CE3B58
.L0809F6D4: .4byte 0x000070FC
.L0809F6D8:
    movs r0, #0
.L0809F6DA:
    add sp, #0x24
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0809F68C

    thumb_func_start func_0809F6E4
func_0809F6E4: @ 0x0809F6E4
    push {r4, lr}
    adds r4, r0, #0
    movs r1, #0x20
    bl Checksum16
    strh r0, [r4, #0x20]
    ldr r0, .L0809F708 @ =0x08CE3B58
    ldr r1, [r0]
    ldr r0, .L0809F70C @ =0x000070FC
    adds r1, r1, r0
    adds r0, r4, #0
    movs r2, #0x24
    bl WriteAndVerifySramFast
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809F708: .4byte 0x08CE3B58
.L0809F70C: .4byte 0x000070FC
    func_end func_0809F6E4

    thumb_func_start func_0809F710
func_0809F710: @ 0x0809F710
    push {r4, r5, lr}
    sub sp, #0x24
    adds r4, r0, #0
    adds r5, r1, #0
    cmp r4, #0
    bne .L0809F724
    mov r4, sp
    mov r0, sp
    bl func_0809F68C
.L0809F724:
    asrs r0, r5, #5
    lsls r0, r0, #2
    adds r0, r4, r0
    movs r1, #0x1f
    ands r1, r5
    ldr r0, [r0]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    bne .L0809F73E
    movs r0, #0
    b .L0809F740
.L0809F73E:
    movs r0, #1
.L0809F740:
    add sp, #0x24
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0809F710

    thumb_func_start UnlockSoundRoomSong
UnlockSoundRoomSong: @ 0x0809F748
    push {r4, r5, lr}
    sub sp, #0x24
    adds r4, r0, #0
    adds r5, r1, #0
    cmp r4, #0
    bne .L0809F762
    mov r4, sp
    mov r0, sp
    bl func_0809F68C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F784
.L0809F762:
    asrs r0, r5, #5
    lsls r0, r0, #2
    adds r3, r4, r0
    movs r0, #0x1f
    ands r0, r5
    movs r2, #1
    lsls r2, r0
    ldr r1, [r3]
    adds r0, r1, #0
    ands r0, r2
    cmp r0, #0
    bne .L0809F784
    orrs r1, r2
    str r1, [r3]
    adds r0, r4, #0
    bl func_0809F6E4
.L0809F784:
    add sp, #0x24
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end UnlockSoundRoomSong

    thumb_func_start func_0809F78C
func_0809F78C: @ 0x0809F78C
    push {lr}
    sub sp, #0x18
    add r0, sp, #0x14
    movs r1, #0
    strh r1, [r0]
    ldr r2, .L0809F7AC @ =0x0100000A
    mov r1, sp
    bl CpuSet
    mov r0, sp
    bl func_0809F808
    add sp, #0x18
    pop {r0}
    bx r0
    .align 2, 0
.L0809F7AC: .4byte 0x0100000A
    func_end func_0809F78C

    thumb_func_start func_0809F7B0
func_0809F7B0: @ 0x0809F7B0
    push {r4, lr}
    sub sp, #0x14
    adds r4, r0, #0
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F7FC
    cmp r4, #0
    bne .L0809F7C6
    mov r4, sp
.L0809F7C6:
    ldr r1, .L0809F7F0 @ =0x03005E70
    ldr r0, .L0809F7F4 @ =0x08CE3B58
    ldr r0, [r0]
    ldr r2, .L0809F7F8 @ =0x00007120
    adds r0, r0, r2
    ldr r3, [r1]
    adds r1, r4, #0
    movs r2, #0x14
    bl _call_via_r3
    adds r0, r4, #0
    movs r1, #0x10
    bl Checksum16
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    ldrh r4, [r4, #0x10]
    cmp r4, r0
    bne .L0809F7FC
    movs r0, #1
    b .L0809F7FE
    .align 2, 0
.L0809F7F0: .4byte 0x03005E70
.L0809F7F4: .4byte 0x08CE3B58
.L0809F7F8: .4byte 0x00007120
.L0809F7FC:
    movs r0, #0
.L0809F7FE:
    add sp, #0x14
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0809F7B0

    thumb_func_start func_0809F808
func_0809F808: @ 0x0809F808
    push {r4, lr}
    adds r4, r0, #0
    movs r1, #0x10
    bl Checksum16
    strh r0, [r4, #0x10]
    ldr r0, .L0809F82C @ =0x08CE3B58
    ldr r1, [r0]
    ldr r0, .L0809F830 @ =0x00007120
    adds r1, r1, r0
    adds r0, r4, #0
    movs r2, #0x14
    bl WriteAndVerifySramFast
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809F82C: .4byte 0x08CE3B58
.L0809F830: .4byte 0x00007120
    func_end func_0809F808

    thumb_func_start func_0809F834
func_0809F834: @ 0x0809F834
    push {r4, r5, lr}
    sub sp, #0x14
    adds r4, r0, #0
    adds r5, r1, #0
    cmp r4, #0
    bne .L0809F848
    mov r4, sp
    mov r0, sp
    bl func_0809F7B0
.L0809F848:
    asrs r0, r5, #5
    lsls r0, r0, #2
    adds r0, r4, r0
    movs r1, #0x1f
    ands r1, r5
    ldr r0, [r0]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    bne .L0809F862
    movs r0, #0
    b .L0809F864
.L0809F862:
    movs r0, #1
.L0809F864:
    add sp, #0x14
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0809F834

    thumb_func_start func_0809F86C
func_0809F86C: @ 0x0809F86C
    push {r4, r5, lr}
    sub sp, #0x14
    adds r4, r0, #0
    adds r5, r1, #0
    cmp r4, #0
    bne .L0809F886
    mov r4, sp
    mov r0, sp
    bl func_0809F7B0
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F8A8
.L0809F886:
    asrs r0, r5, #5
    lsls r0, r0, #2
    adds r3, r4, r0
    movs r0, #0x1f
    ands r0, r5
    movs r2, #1
    lsls r2, r0
    ldr r1, [r3]
    adds r0, r1, #0
    ands r0, r2
    cmp r0, #0
    bne .L0809F8A8
    orrs r1, r2
    str r1, [r3]
    adds r0, r4, #0
    bl func_0809F808
.L0809F8A8:
    add sp, #0x14
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0809F86C

    thumb_func_start func_0809F8B0
func_0809F8B0: @ 0x0809F8B0
    push {r4, lr}
    sub sp, #0x64
    adds r4, r0, #0
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809F8E6
    mov r0, sp
    ldrb r3, [r0, #0x13]
    lsls r0, r3, #0x1b
    lsrs r0, r0, #0x1b
    cmp r0, r4
    beq .L0809F8E6
    mov r2, sp
    movs r0, #0x1f
    adds r1, r4, #0
    ands r1, r0
    movs r0, #0x20
    rsbs r0, r0, #0
    ands r0, r3
    orrs r0, r1
    strb r0, [r2, #0x13]
    mov r0, sp
    bl WriteGlobalSaveInfo
.L0809F8E6:
    adds r0, r4, #0
    bl SetLang
    add sp, #0x64
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809F8B0

    thumb_func_start func_0809F8F4
func_0809F8F4: @ 0x0809F8F4
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809F908
    movs r0, #0
    b .L0809F91C
.L0809F908:
    mov r0, sp
    ldrb r0, [r0, #0x13]
    lsls r0, r0, #0x1b
    lsrs r0, r0, #0x1b
    bl SetLang
    mov r0, sp
    ldrb r0, [r0, #0x13]
    lsls r0, r0, #0x1b
    lsrs r0, r0, #0x1b
.L0809F91C:
    add sp, #0x64
    pop {r1}
    bx r1
    func_end func_0809F8F4

    thumb_func_start func_0809F924
func_0809F924: @ 0x0809F924
    push {lr}
    movs r0, #0
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809F936
    bl InitGlobalSaveInfo
.L0809F936:
    movs r0, #0
    bl func_0809F134
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809F946
    bl EraseBonusContentData
.L0809F946:
    movs r0, #0
    bl func_0809F000
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809F956
    bl ResetFe6LinkSaveInfo
.L0809F956:
    movs r0, #0
    bl func_0809F0D8
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809F966
    bl func_0809F1F4
.L0809F966:
    movs r0, #0
    bl func_0809F68C
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809F976
    bl func_0809F668
.L0809F976:
    movs r0, #0
    bl func_0809F7B0
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809F986
    bl func_0809F78C
.L0809F986:
    pop {r0}
    bx r0
    func_end func_0809F924

    thumb_func_start func_0809F98C
func_0809F98C: @ 0x0809F98C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #4
    mov r8, r0
    mov r0, sp
    movs r4, #0
    strh r4, [r0]
    ldr r5, .L0809FA14 @ =0x0203E7A0
    ldr r2, .L0809FA18 @ =0x01000230
    adds r1, r5, #0
    bl CpuSet
    mov r0, sp
    adds r0, #2
    strh r4, [r0]
    ldr r1, .L0809FA1C @ =0x0203EC00
    ldr r2, .L0809FA20 @ =0x01000060
    bl CpuSet
    adds r7, r5, #0
    movs r6, #0x86
    lsls r6, r6, #4
    add r6, r8
    adds r4, r7, #0
    movs r5, #0x45
.L0809F9C0:
    ldr r0, [r4]
    ldr r1, .L0809FA24 @ =0xFF0000FF
    ands r0, r1
    movs r1, #0x80
    lsls r1, r1, #0xe
    orrs r0, r1
    str r0, [r4]
    adds r0, r7, #0
    adds r1, r6, #0
    movs r2, #0x10
    bl WriteAndVerifySramFast
    adds r6, #0x10
    adds r4, #0x10
    subs r5, #1
    cmp r5, #0
    bge .L0809F9C0
    movs r4, #0xcc
    lsls r4, r4, #4
    add r4, r8
    movs r5, #0x2f
.L0809F9EA:
    ldr r0, .L0809FA1C @ =0x0203EC00
    adds r1, r4, #0
    movs r2, #4
    bl WriteAndVerifySramFast
    adds r4, #4
    subs r5, #1
    cmp r5, #0
    bge .L0809F9EA
    ldr r1, .L0809FA28 @ =0x0203E79C
    movs r0, #0x86
    lsls r0, r0, #4
    add r0, r8
    str r0, [r1]
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FA14: .4byte 0x0203E7A0
.L0809FA18: .4byte 0x01000230
.L0809FA1C: .4byte 0x0203EC00
.L0809FA20: .4byte 0x01000060
.L0809FA24: .4byte 0xFF0000FF
.L0809FA28: .4byte 0x0203E79C
    func_end func_0809F98C

    thumb_func_start ClearPidStats_ret
ClearPidStats_ret: @ 0x0809FA2C
    push {lr}
    ldr r1, .L0809FA48 @ =gPlaySt
    ldr r0, .L0809FA4C @ =0xFFFFE00F
    ldrh r2, [r1, #0x2c]
    ands r0, r2
    strh r0, [r1, #0x2c]
    movs r0, #0
    bl SetGold
    bl func_0809FA50
    pop {r0}
    bx r0
    .align 2, 0
.L0809FA48: .4byte gPlaySt
.L0809FA4C: .4byte 0xFFFFE00F
    func_end ClearPidStats_ret

    thumb_func_start func_0809FA50
func_0809FA50: @ 0x0809FA50
    push {r4, r5, lr}
    sub sp, #4
    mov r0, sp
    movs r5, #0
    strh r5, [r0]
    ldr r1, .L0809FA90 @ =0x0203E7A0
    ldr r2, .L0809FA94 @ =0x01000230
    bl CpuSet
    ldr r4, .L0809FA98 @ =gPlaySt
    ldr r0, [r4, #0x38]
    ldr r1, .L0809FA9C @ =0xF00000FF
    ands r0, r1
    str r0, [r4, #0x38]
    movs r0, #0xf
    ldrh r1, [r4, #0x36]
    ands r0, r1
    strh r0, [r4, #0x36]
    adds r0, r4, #0
    adds r0, #0x38
    strb r5, [r0]
    ldr r0, [r4, #0x34]
    ldr r1, .L0809FAA0 @ =0xFFF00000
    ands r0, r1
    str r0, [r4, #0x34]
    bl GetPartyTotalGoldValue
    str r0, [r4, #0x30]
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FA90: .4byte 0x0203E7A0
.L0809FA94: .4byte 0x01000230
.L0809FA98: .4byte gPlaySt
.L0809FA9C: .4byte 0xF00000FF
.L0809FAA0: .4byte 0xFFF00000
    func_end func_0809FA50

    thumb_func_start func_0809FAA4
func_0809FAA4: @ 0x0809FAA4
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L0809FAC4 @ =0x03005E70
    ldr r1, .L0809FAC8 @ =0x0203E7A0
    movs r2, #0x8c
    lsls r2, r2, #3
    ldr r3, [r0]
    adds r0, r4, #0
    bl _call_via_r3
    ldr r0, .L0809FACC @ =0x0203E79C
    str r4, [r0]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FAC4: .4byte 0x03005E70
.L0809FAC8: .4byte 0x0203E7A0
.L0809FACC: .4byte 0x0203E79C
    func_end func_0809FAA4

    thumb_func_start func_0809FAD0
func_0809FAD0: @ 0x0809FAD0
    push {lr}
    ldr r2, .L0809FAE4 @ =0x03005E70
    ldr r1, .L0809FAE8 @ =0x0203EC00
    ldr r3, [r2]
    movs r2, #0xc0
    bl _call_via_r3
    pop {r0}
    bx r0
    .align 2, 0
.L0809FAE4: .4byte 0x03005E70
.L0809FAE8: .4byte 0x0203EC00
    func_end func_0809FAD0

    thumb_func_start func_0809FAEC
func_0809FAEC: @ 0x0809FAEC
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L0809FB08 @ =0x0203E7A0
    movs r2, #0x8c
    lsls r2, r2, #3
    adds r1, r4, #0
    bl WriteAndVerifySramFast
    ldr r0, .L0809FB0C @ =0x0203E79C
    str r4, [r0]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FB08: .4byte 0x0203E7A0
.L0809FB0C: .4byte 0x0203E79C
    func_end func_0809FAEC

    thumb_func_start func_0809FB10
func_0809FB10: @ 0x0809FB10
    push {lr}
    adds r1, r0, #0
    ldr r0, .L0809FB20 @ =0x0203EC00
    movs r2, #0xc0
    bl WriteAndVerifySramFast
    pop {r0}
    bx r0
    .align 2, 0
.L0809FB20: .4byte 0x0203EC00
    func_end func_0809FB10

    thumb_func_start GetChapterCompletionStatsEnt
GetChapterCompletionStatsEnt: @ 0x0809FB24
    lsls r0, r0, #2
    ldr r1, .L0809FB2C @ =0x0203EC00
    adds r0, r0, r1
    bx lr
    .align 2, 0
.L0809FB2C: .4byte 0x0203EC00
    func_end GetChapterCompletionStatsEnt

    thumb_func_start func_0809FB30
func_0809FB30: @ 0x0809FB30
    ldr r1, .L0809FB40 @ =0x0000FF80
    ldrh r0, [r0]
    ands r1, r0
    rsbs r0, r1, #0
    orrs r0, r1
    lsrs r0, r0, #0x1f
    bx lr
    .align 2, 0
.L0809FB40: .4byte 0x0000FF80
    func_end func_0809FB30

    thumb_func_start GetChapterCompletionStatsListCount
GetChapterCompletionStatsListCount: @ 0x0809FB44
    push {r4, lr}
    movs r0, #0
    bl GetChapterCompletionStatsEnt
    adds r1, r0, #0
    movs r2, #0
    ldr r3, .L0809FB54 @ =0x0000FF80
    b .L0809FB5C
    .align 2, 0
.L0809FB54: .4byte 0x0000FF80
.L0809FB58:
    adds r2, #1
    adds r1, #4
.L0809FB5C:
    adds r0, r3, #0
    ldrh r4, [r1]
    ands r0, r4
    cmp r0, #0
    bne .L0809FB58
    adds r0, r2, #0
    pop {r4}
    pop {r1}
    bx r1
    func_end GetChapterCompletionStatsListCount

    thumb_func_start func_0809FB70
func_0809FB70: @ 0x0809FB70
    push {r4, r5, r6, lr}
    movs r0, #0
    bl GetChapterCompletionStatsEnt
    adds r4, r0, #0
    movs r5, #0
    ldr r1, .L0809FBB0 @ =0x0000FF80
    adds r0, r1, #0
    ldrh r2, [r4]
    ands r0, r2
    cmp r0, #0
    beq .L0809FBA6
    adds r6, r1, #0
.L0809FB8A:
    ldr r0, [r4]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x19
    bl IsChapterPartOfCurrentMode
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809FB9C
    adds r5, #1
.L0809FB9C:
    adds r4, #4
    ldrh r0, [r4]
    ands r0, r6
    cmp r0, #0
    bne .L0809FB8A
.L0809FBA6:
    adds r0, r5, #0
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L0809FBB0: .4byte 0x0000FF80
    func_end func_0809FB70

    thumb_func_start GetNextChapterStatsEntry
GetNextChapterStatsEntry: @ 0x0809FBB4
    push {lr}
    bl GetChapterCompletionStatsListCount
    cmp r0, #0
    beq .L0809FBCC
    subs r0, #1
    bl GetChapterCompletionStatsEnt
    ldr r0, [r0]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x19
    b .L0809FBD0
.L0809FBCC:
    movs r0, #1
    rsbs r0, r0, #0
.L0809FBD0:
    pop {r1}
    bx r1
    func_end GetNextChapterStatsEntry

    thumb_func_start RegisterChapterStats
RegisterChapterStats: @ 0x0809FBD4
    push {r4, r5, lr}
    adds r4, r0, #0
    bl GetChapterCompletionStatsListCount
    bl GetChapterCompletionStatsEnt
    adds r5, r0, #0
    bl GetGameTime
    ldr r1, [r4, #4]
    subs r0, r0, r1
    movs r1, #0xb4
    bl __udivsi3
    adds r3, r0, #0
    ldr r0, .L0809FC2C @ =0x0000EA60
    cmp r3, r0
    ble .L0809FBFA
    adds r3, r0, #0
.L0809FBFA:
    ldrh r2, [r4, #0x10]
    movs r0, #0xfa
    lsls r0, r0, #1
    cmp r2, r0
    ble .L0809FC06
    adds r2, r0, #0
.L0809FC06:
    movs r1, #0x7f
    ldrb r4, [r4, #0xe]
    ands r1, r4
    movs r0, #0x80
    rsbs r0, r0, #0
    ldrb r4, [r5]
    ands r0, r4
    orrs r0, r1
    strb r0, [r5]
    lsls r1, r2, #7
    movs r0, #0x7f
    ldrh r2, [r5]
    ands r0, r2
    orrs r0, r1
    strh r0, [r5]
    strh r3, [r5, #2]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FC2C: .4byte 0x0000EA60
    func_end RegisterChapterStats

    thumb_func_start func_0809FC30
func_0809FC30: @ 0x0809FC30
    push {r4, r5, r6, r7, lr}
    movs r6, #0
    bl GetChapterCompletionStatsListCount
    adds r5, r0, #0
    movs r4, #0
    cmp r6, r5
    bge .L0809FC54
    movs r7, #0xb4
.L0809FC42:
    adds r0, r4, #0
    bl GetChapterCompletionStatsEnt
    ldrh r0, [r0, #2]
    muls r0, r7, r0
    adds r6, r6, r0
    adds r4, #1
    cmp r4, r5
    blt .L0809FC42
.L0809FC54:
    adds r0, r6, #0
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809FC30

    thumb_func_start func_0809FC5C
func_0809FC5C: @ 0x0809FC5C
    push {r4, r5, r6, lr}
    movs r6, #0
    bl GetChapterCompletionStatsListCount
    adds r5, r0, #0
    movs r4, #0
    cmp r6, r5
    bge .L0809FC80
.L0809FC6C:
    adds r0, r4, #0
    bl GetChapterCompletionStatsEnt
    ldr r0, [r0]
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x17
    adds r6, r6, r0
    adds r4, #1
    cmp r4, r5
    blt .L0809FC6C
.L0809FC80:
    adds r0, r6, #0
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_0809FC5C

    thumb_func_start IsChapterPartOfCurrentMode
IsChapterPartOfCurrentMode: @ 0x0809FC88
    adds r1, r0, #0
    ldr r0, .L0809FC9C @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #1
    bne .L0809FCA0
    cmp r1, #0xb
    bgt .L0809FCAC
.L0809FC96:
    movs r0, #1
    b .L0809FCAE
    .align 2, 0
.L0809FC9C: .4byte gPlaySt
.L0809FCA0:
    cmp r0, #1
    blt .L0809FCAC
    cmp r0, #3
    bgt .L0809FCAC
    cmp r1, #0xb
    bgt .L0809FC96
.L0809FCAC:
    movs r0, #0
.L0809FCAE:
    bx lr
    func_end IsChapterPartOfCurrentMode

    thumb_func_start func_0809FCB0
func_0809FCB0: @ 0x0809FCB0
    push {r4, r5, r6, r7, lr}
    movs r7, #0
    bl GetChapterCompletionStatsListCount
    adds r6, r0, #0
    movs r5, #0
    cmp r7, r6
    bge .L0809FCE6
.L0809FCC0:
    adds r0, r5, #0
    bl GetChapterCompletionStatsEnt
    adds r4, r0, #0
    ldr r0, [r4]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x19
    bl IsChapterPartOfCurrentMode
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809FCE0
    movs r0, #0xb4
    ldrh r4, [r4, #2]
    muls r0, r4, r0
    adds r7, r7, r0
.L0809FCE0:
    adds r5, #1
    cmp r5, r6
    blt .L0809FCC0
.L0809FCE6:
    adds r0, r7, #0
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809FCB0

    thumb_func_start GetTotalTurnCountUpUntilNow
GetTotalTurnCountUpUntilNow: @ 0x0809FCF0
    push {r4, r5, r6, r7, lr}
    movs r7, #0
    bl GetChapterCompletionStatsListCount
    adds r6, r0, #0
    movs r5, #0
    cmp r7, r6
    bge .L0809FD26
.L0809FD00:
    adds r0, r5, #0
    bl GetChapterCompletionStatsEnt
    adds r4, r0, #0
    ldr r0, [r4]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x19
    bl IsChapterPartOfCurrentMode
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809FD20
    ldr r0, [r4]
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x17
    adds r7, r7, r0
.L0809FD20:
    adds r5, #1
    cmp r5, r6
    blt .L0809FD00
.L0809FD26:
    adds r0, r7, #0
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end GetTotalTurnCountUpUntilNow

    thumb_func_start PidStatsAddBattleAmt
PidStatsAddBattleAmt: @ 0x0809FD30
    push {r4, r5, lr}
    adds r4, r0, #0
    movs r0, #0xc0
    ldrb r1, [r4, #0xb]
    ands r0, r1
    cmp r0, #0
    bne .L0809FD84
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    adds r5, r0, #0
    cmp r0, #0x45
    bhi .L0809FD84
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L0809FD84
    lsls r1, r5, #4
    ldr r0, .L0809FD8C @ =0x0203E790
    adds r2, r1, r0
    cmp r2, #0
    beq .L0809FD84
    ldrh r3, [r2, #0xc]
    lsls r0, r3, #0x12
    lsrs r1, r0, #0x14
    ldr r0, .L0809FD90 @ =0x00000F9F
    cmp r1, r0
    bgt .L0809FD7A
    adds r0, r1, #1
    ldr r5, .L0809FD94 @ =0x00000FFF
    adds r1, r5, #0
    ands r0, r1
    lsls r0, r0, #2
    ldr r1, .L0809FD98 @ =0xFFFFC003
    ands r1, r3
    orrs r1, r0
    strh r1, [r2, #0xc]
.L0809FD7A:
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    movs r1, #4
    bl func_080A0248
.L0809FD84:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FD8C: .4byte 0x0203E790
.L0809FD90: .4byte 0x00000F9F
.L0809FD94: .4byte 0x00000FFF
.L0809FD98: .4byte 0xFFFFC003
    func_end PidStatsAddBattleAmt

    thumb_func_start func_0809FD9C
func_0809FD9C: @ 0x0809FD9C
    push {r4, r5, lr}
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    adds r5, r4, #0
    cmp r4, #0x45
    bhi .L0809FDEE
    adds r0, r4, #0
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L0809FDEE
    lsls r1, r4, #4
    ldr r0, .L0809FDF4 @ =0x0203E790
    adds r2, r1, r0
    cmp r2, #0
    beq .L0809FDEE
    movs r3, #3
    adds r0, r3, #0
    ldrb r1, [r2, #0xc]
    ands r0, r1
    lsls r1, r0, #8
    ldrb r0, [r2, #0xb]
    orrs r1, r0
    ldr r0, .L0809FDF8 @ =0x000003E7
    cmp r1, r0
    bgt .L0809FDE6
    adds r1, #1
    strb r1, [r2, #0xb]
    lsrs r1, r1, #8
    ands r1, r3
    movs r0, #4
    rsbs r0, r0, #0
    ldrb r3, [r2, #0xc]
    ands r0, r3
    orrs r0, r1
    strb r0, [r2, #0xc]
.L0809FDE6:
    adds r0, r5, #0
    movs r1, #0x10
    bl func_080A0248
.L0809FDEE:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FDF4: .4byte 0x0203E790
.L0809FDF8: .4byte 0x000003E7
    func_end func_0809FD9C

    thumb_func_start func_0809FDFC
func_0809FDFC: @ 0x0809FDFC
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x10
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    mov r8, r4
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809FECC
    cmp r4, #0x45
    bhi .L0809FECC
    adds r0, r4, #0
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L0809FECC
    mov r0, r8
    lsls r6, r0, #4
    ldr r0, .L0809FED8 @ =0x0203E790
    adds r5, r6, r0
    cmp r5, #0
    beq .L0809FECC
    ldr r1, .L0809FEDC @ =gBmSt
    adds r0, r1, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    cmp r0, #1
    beq .L0809FECC
    ldr r7, .L0809FEE0 @ =gPlaySt
    ldrb r2, [r7, #0x14]
    movs r0, #8
    ands r0, r2
    cmp r0, #0
    bne .L0809FECC
    ldrb r1, [r1, #4]
    movs r0, #0x40
    ands r0, r1
    cmp r0, #0
    bne .L0809FECC
    movs r0, #0x20
    ands r0, r1
    cmp r0, #0
    bne .L0809FECC
    movs r0, #0x80
    ands r0, r2
    cmp r0, #0
    bne .L0809FECC
    ldrb r0, [r5]
    cmp r0, #0xc7
    bhi .L0809FECC
    adds r0, #1
    strb r0, [r5]
    movs r1, #0x80
    rsbs r1, r1, #0
    mov r0, r8
    bl func_080A0248
    bl func_080A1918
    adds r4, r0, #0
    adds r4, #3
    adds r0, r4, #0
    bl GetSaveWriteAddr
    adds r1, r0, #0
    ldr r2, .L0809FEE4 @ =0x000019DC
    adds r0, r6, r2
    adds r1, r1, r0
    adds r0, r5, #0
    movs r2, #1
    bl WriteAndVerifySramFast
    mov r0, sp
    adds r1, r4, #0
    bl ReadSaveBlockInfo
    mov r0, sp
    adds r1, r4, #0
    bl WriteSaveBlockInfo
    ldrb r0, [r7, #0xc]
    bl GetSaveWriteAddr
    adds r1, r0, #0
    movs r2, #0x85
    lsls r2, r2, #4
    adds r0, r6, r2
    adds r1, r1, r0
    adds r0, r5, #0
    movs r2, #3
    bl WriteAndVerifySramFast
    ldrb r1, [r7, #0xc]
    mov r0, sp
    bl ReadSaveBlockInfo
    ldrb r1, [r7, #0xc]
    mov r0, sp
    bl WriteSaveBlockInfo
.L0809FECC:
    add sp, #0x10
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FED8: .4byte 0x0203E790
.L0809FEDC: .4byte gBmSt
.L0809FEE0: .4byte gPlaySt
.L0809FEE4: .4byte 0x000019DC
    func_end func_0809FDFC

    thumb_func_start func_0809FEE8
func_0809FEE8: @ 0x0809FEE8
    push {r4, r5, r6, lr}
    adds r4, r2, #0
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    adds r5, r0, #0
    lsls r1, r1, #0x18
    lsrs r6, r1, #0x18
    cmp r0, #0x45
    bhi .L0809FF52
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L0809FF52
    lsls r1, r5, #4
    ldr r0, .L0809FF58 @ =0x0203E790
    adds r3, r1, r0
    cmp r3, #0
    beq .L0809FF52
    ldr r2, .L0809FF5C @ =gPlaySt
    movs r1, #0xe
    ldrsb r1, [r2, r1]
    movs r0, #0x3f
    ands r1, r0
    movs r0, #0x40
    rsbs r0, r0, #0
    ldrb r5, [r3, #5]
    ands r0, r5
    orrs r0, r1
    strb r0, [r3, #5]
    ldr r1, .L0809FF60 @ =0x000003FF
    ldrh r2, [r2, #0x10]
    ands r1, r2
    lsls r1, r1, #0xe
    ldr r0, [r3, #4]
    ldr r2, .L0809FF64 @ =0xFF003FFF
    ands r0, r2
    orrs r0, r1
    str r0, [r3, #4]
    lsls r2, r6, #0xe
    ldr r0, [r3, #0xc]
    ldr r1, .L0809FF68 @ =0xFF803FFF
    ands r0, r1
    orrs r0, r2
    str r0, [r3, #0xc]
    movs r0, #0xf
    ands r4, r0
    movs r0, #0x10
    rsbs r0, r0, #0
    ldrb r1, [r3, #9]
    ands r0, r1
    orrs r0, r4
    strb r0, [r3, #9]
.L0809FF52:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FF58: .4byte 0x0203E790
.L0809FF5C: .4byte gPlaySt
.L0809FF60: .4byte 0x000003FF
.L0809FF64: .4byte 0xFF003FFF
.L0809FF68: .4byte 0xFF803FFF
    func_end func_0809FEE8

    thumb_func_start PidStatsAddActAmt
PidStatsAddActAmt: @ 0x0809FF6C
    push {r4, r5, lr}
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    adds r5, r4, #0
    cmp r4, #0x45
    bhi .L0809FFA0
    adds r0, r4, #0
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L0809FFA0
    lsls r1, r4, #4
    ldr r0, .L0809FFA8 @ =0x0203E790
    adds r1, r1, r0
    cmp r1, #0
    beq .L0809FFA0
    ldrb r0, [r1, #3]
    cmp r0, #0xc7
    bhi .L0809FF98
    adds r0, #1
    strb r0, [r1, #3]
.L0809FF98:
    adds r0, r5, #0
    movs r1, #2
    bl func_080A0248
.L0809FFA0:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FFA8: .4byte 0x0203E790
    func_end PidStatsAddActAmt

    thumb_func_start PidStatsAddStatView
PidStatsAddStatView: @ 0x0809FFAC
    push {r4, r5, lr}
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    adds r5, r4, #0
    cmp r4, #0x45
    bhi .L0809FFE0
    adds r0, r4, #0
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L0809FFE0
    lsls r1, r4, #4
    ldr r0, .L0809FFE8 @ =0x0203E790
    adds r1, r1, r0
    cmp r1, #0
    beq .L0809FFE0
    ldrb r0, [r1, #4]
    cmp r0, #0xc7
    bhi .L0809FFD8
    adds r0, #1
    strb r0, [r1, #4]
.L0809FFD8:
    adds r0, r5, #0
    movs r1, #2
    bl func_080A0248
.L0809FFE0:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809FFE8: .4byte 0x0203E790
    func_end PidStatsAddStatView

    thumb_func_start func_0809FFEC
func_0809FFEC: @ 0x0809FFEC
    push {r4, r5, lr}
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    adds r5, r4, #0
    cmp r4, #0x45
    bhi .L080A0030
    adds r0, r4, #0
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L080A0030
    lsls r1, r4, #4
    ldr r0, .L080A0038 @ =0x0203E790
    adds r2, r1, r0
    cmp r2, #0
    beq .L080A0030
    ldrb r3, [r2, #7]
    lsls r0, r3, #0x1a
    lsrs r0, r0, #0x1a
    cmp r0, #0x3b
    bgt .L080A0028
    adds r1, r0, #1
    movs r0, #0x3f
    ands r1, r0
    movs r0, #0x40
    rsbs r0, r0, #0
    ands r0, r3
    orrs r0, r1
    strb r0, [r2, #7]
.L080A0028:
    adds r0, r5, #0
    movs r1, #0x40
    bl func_080A0248
.L080A0030:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A0038: .4byte 0x0203E790
    func_end func_0809FFEC

    thumb_func_start PidStatsAddMove
PidStatsAddMove: @ 0x080A003C
    push {r4, r5, r6, lr}
    adds r5, r1, #0
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    adds r6, r4, #0
    cmp r4, #0x45
    bhi .L080A0090
    adds r0, r4, #0
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L080A0090
    lsls r1, r4, #4
    ldr r0, .L080A0098 @ =0x0203E790
    adds r3, r1, r0
    cmp r3, #0
    beq .L080A0090
    ldrb r4, [r3, #7]
    lsrs r1, r4, #6
    ldrb r2, [r3, #8]
    lsls r0, r2, #2
    orrs r0, r1
    adds r2, r0, r5
    movs r0, #0xfa
    lsls r0, r0, #2
    cmp r2, r0
    ble .L080A0076
    adds r2, r0, #0
.L080A0076:
    movs r0, #3
    ands r0, r2
    lsls r0, r0, #6
    movs r1, #0x3f
    ands r1, r4
    orrs r1, r0
    strb r1, [r3, #7]
    lsrs r0, r2, #2
    strb r0, [r3, #8]
    adds r0, r6, #0
    movs r1, #2
    bl func_080A0248
.L080A0090:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A0098: .4byte 0x0203E790
    func_end PidStatsAddMove

    thumb_func_start PidStatsAddExpGained
PidStatsAddExpGained: @ 0x080A009C
    push {r4, r5, r6, lr}
    adds r5, r1, #0
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    adds r6, r4, #0
    cmp r4, #0x45
    bhi .L080A00E8
    adds r0, r4, #0
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L080A00E8
    lsls r1, r4, #4
    ldr r0, .L080A00F0 @ =0x0203E790
    adds r2, r1, r0
    cmp r2, #0
    beq .L080A00E8
    ldr r3, [r2, #8]
    lsls r0, r3, #8
    lsrs r0, r0, #0x14
    adds r0, r0, r5
    movs r1, #0xfa
    lsls r1, r1, #4
    cmp r0, r1
    ble .L080A00D2
    adds r0, r1, #0
.L080A00D2:
    ldr r1, .L080A00F4 @ =0x00000FFF
    ands r1, r0
    lsls r1, r1, #0xc
    ldr r0, .L080A00F8 @ =0xFF000FFF
    ands r0, r3
    orrs r0, r1
    str r0, [r2, #8]
    adds r0, r6, #0
    adds r1, r5, #0
    bl func_080A0248
.L080A00E8:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A00F0: .4byte 0x0203E790
.L080A00F4: .4byte 0x00000FFF
.L080A00F8: .4byte 0xFF000FFF
    func_end PidStatsAddExpGained

    thumb_func_start PidStatsSubFavval08
PidStatsSubFavval08: @ 0x080A00FC
    push {lr}
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r1, #8
    rsbs r1, r1, #0
    bl func_080A0248
    pop {r0}
    bx r0
    func_end PidStatsSubFavval08

    thumb_func_start func_080A0110
func_080A0110: @ 0x080A0110
    push {lr}
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    ldr r1, .L080A0120 @ =0xFFFFFF00
    bl func_080A0248
    pop {r0}
    bx r0
    .align 2, 0
.L080A0120: .4byte 0xFFFFFF00
    func_end func_080A0110

    thumb_func_start func_080A0124
func_080A0124: @ 0x080A0124
    push {r4, lr}
    movs r3, #0
    ldr r2, .L080A0144 @ =0x0203E7A0
    movs r1, #0x45
.L080A012C:
    ldrh r4, [r2, #0xc]
    lsls r0, r4, #0x12
    lsrs r0, r0, #0x14
    adds r3, r3, r0
    adds r2, #0x10
    subs r1, #1
    cmp r1, #0
    bge .L080A012C
    adds r0, r3, #0
    pop {r4}
    pop {r1}
    bx r1
    .align 2, 0
.L080A0144: .4byte 0x0203E7A0
    func_end func_080A0124

    thumb_func_start func_080A0148
func_080A0148: @ 0x080A0148
    push {r4, r5, lr}
    movs r3, #0
    ldr r0, .L080A0174 @ =0x0203E7A0
    movs r4, #3
    adds r1, r0, #0
    adds r1, #0xb
    movs r2, #0x45
.L080A0156:
    adds r0, r4, #0
    ldrb r5, [r1, #1]
    ands r0, r5
    lsls r0, r0, #8
    ldrb r5, [r1]
    orrs r0, r5
    adds r3, r3, r0
    adds r1, #0x10
    subs r2, #1
    cmp r2, #0
    bge .L080A0156
    adds r0, r3, #0
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L080A0174: .4byte 0x0203E7A0
    func_end func_080A0148

    thumb_func_start func_080A0178
func_080A0178: @ 0x080A0178
    movs r0, #0
    ldr r2, .L080A018C @ =0x0203E7A0
    movs r1, #0x45
.L080A017E:
    ldrb r3, [r2]
    adds r0, r3, r0
    adds r2, #0x10
    subs r1, #1
    cmp r1, #0
    bge .L080A017E
    bx lr
    .align 2, 0
.L080A018C: .4byte 0x0203E7A0
    func_end func_080A0178

    thumb_func_start func_080A0190
func_080A0190: @ 0x080A0190
    push {r4, r5, r6, lr}
    movs r6, #0
    ldr r5, .L080A01B8 @ =0x0203E7A0
    movs r4, #0x45
.L080A0198:
    ldr r0, [r5, #8]
    lsls r0, r0, #8
    lsrs r0, r0, #0x14
    movs r1, #0x64
    bl __divsi3
    adds r6, r6, r0
    adds r5, #0x10
    subs r4, #1
    cmp r4, #0
    bge .L080A0198
    adds r0, r6, #0
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L080A01B8: .4byte 0x0203E7A0
    func_end func_080A0190

    thumb_func_start func_080A01BC
func_080A01BC: @ 0x080A01BC
    movs r3, #0
    ldr r2, .L080A01D8 @ =0x0203E7A0
    movs r1, #0x45
.L080A01C2:
    ldr r0, [r2, #8]
    lsls r0, r0, #8
    lsrs r0, r0, #0x14
    adds r3, r3, r0
    adds r2, #0x10
    subs r1, #1
    cmp r1, #0
    bge .L080A01C2
    adds r0, r3, #0
    bx lr
    .align 2, 0
.L080A01D8: .4byte 0x0203E7A0
    func_end func_080A01BC

    thumb_func_start func_080A01DC
func_080A01DC: @ 0x080A01DC
    push {r4, lr}
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    adds r4, r0, #0
    cmp r0, #0x45
    bhi .L080A01FC
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L080A01FC
    lsls r1, r4, #4
    ldr r0, .L080A0200 @ =0x0203E790
    adds r1, r1, r0
    cmp r1, #0
    bne .L080A0204
.L080A01FC:
    movs r0, #0
    b .L080A020A
    .align 2, 0
.L080A0200: .4byte 0x0203E790
.L080A0204:
    ldr r0, [r1, #8]
    lsls r0, r0, #8
    lsrs r0, r0, #0x14
.L080A020A:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A01DC

    thumb_func_start func_080A0210
func_080A0210: @ 0x080A0210
    push {r4, lr}
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    adds r4, r0, #0
    cmp r0, #0x45
    bhi .L080A0230
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L080A0230
    lsls r1, r4, #4
    ldr r0, .L080A0238 @ =0x0203E790
    adds r0, r1, r0
    cmp r0, #0
    bne .L080A023C
.L080A0230:
    movs r0, #0x80
    lsls r0, r0, #6
    b .L080A0242
    .align 2, 0
.L080A0238: .4byte 0x0203E790
.L080A023C:
    ldr r0, [r0]
    lsls r0, r0, #8
    lsrs r0, r0, #0x16
.L080A0242:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A0210

    thumb_func_start func_080A0248
func_080A0248: @ 0x080A0248
    push {r4, r5, lr}
    adds r5, r1, #0
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    adds r4, r0, #0
    cmp r0, #0x45
    bhi .L080A02AA
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L080A02AA
    lsls r1, r4, #4
    ldr r0, .L080A0284 @ =0x0203E790
    adds r3, r1, r0
    cmp r3, #0
    beq .L080A02AA
    ldr r2, [r3]
    lsls r0, r2, #8
    lsrs r0, r0, #0x10
    adds r1, r0, r5
    movs r0, #0x80
    lsls r0, r0, #7
    cmp r1, r0
    ble .L080A028C
    ldr r0, .L080A0288 @ =0xFF0000FF
    ands r0, r2
    movs r1, #0x80
    lsls r1, r1, #0xf
    b .L080A02A6
    .align 2, 0
.L080A0284: .4byte 0x0203E790
.L080A0288: .4byte 0xFF0000FF
.L080A028C:
    cmp r1, #0
    bge .L080A029C
    ldr r0, .L080A0298 @ =0xFF0000FF
    ands r2, r0
    str r2, [r3]
    b .L080A02AA
    .align 2, 0
.L080A0298: .4byte 0xFF0000FF
.L080A029C:
    ldr r0, .L080A02B0 @ =0x0000FFFF
    ands r1, r0
    lsls r1, r1, #8
    ldr r0, .L080A02B4 @ =0xFF0000FF
    ands r0, r2
.L080A02A6:
    orrs r0, r1
    str r0, [r3]
.L080A02AA:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A02B0: .4byte 0x0000FFFF
.L080A02B4: .4byte 0xFF0000FF
    func_end func_080A0248

    thumb_func_start PidStatsRecordBattleRes
PidStatsRecordBattleRes: @ 0x080A02B8
    push {r4, r5, r6, r7, lr}
    movs r7, #0
    movs r5, #0
    ldr r4, .L080A0314 @ =0x0203A3F0
    adds r0, r4, #0
    bl GetUnitCurrentHp
    cmp r0, #0
    bne .L080A02CE
    adds r7, r4, #0
    ldr r5, .L080A0318 @ =0x0203A470
.L080A02CE:
    ldr r6, .L080A0318 @ =0x0203A470
    adds r0, r6, #0
    bl GetUnitCurrentHp
    cmp r0, #0
    bne .L080A02DE
    adds r7, r6, #0
    adds r5, r4, #0
.L080A02DE:
    cmp r7, #0
    beq .L080A030E
    cmp r5, #0
    beq .L080A02F8
    movs r0, #0xc0
    ldrb r1, [r5, #0xb]
    ands r0, r1
    cmp r0, #0
    bne .L080A02F8
    ldr r0, [r5]
    ldrb r0, [r0, #4]
    bl func_0809FD9C
.L080A02F8:
    cmp r7, #0
    beq .L080A030E
    movs r0, #0xc0
    ldrb r1, [r7, #0xb]
    ands r0, r1
    cmp r0, #0
    bne .L080A030E
    ldr r0, [r7]
    ldrb r0, [r0, #4]
    bl func_0809FDFC
.L080A030E:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A0314: .4byte 0x0203A3F0
.L080A0318: .4byte 0x0203A470
    func_end PidStatsRecordBattleRes

    thumb_func_start func_080A031C
func_080A031C: @ 0x080A031C
    push {r4, r5, r6, lr}
    sub sp, #0xac
    adds r6, r0, #0
    mov r0, sp
    bl ReadGlobalSaveInfo
    movs r4, #0
    add r1, sp, #0x14
.L080A032C:
    adds r0, r1, r4
    ldrb r0, [r0]
    cmp r0, r6
    beq .L080A0358
    adds r4, #1
    cmp r4, #0xb
    ble .L080A032C
    movs r4, #0
    add r5, sp, #0x64
.L080A033E:
    adds r0, r4, #0
    bl IsSaveValid
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A035C
    adds r0, r4, #0
    adds r1, r5, #0
    bl ReadGameSavePlaySt
    ldrb r0, [r5, #0x18]
    cmp r0, r6
    bne .L080A035C
.L080A0358:
    movs r0, #0
    b .L080A0364
.L080A035C:
    adds r4, #1
    cmp r4, #2
    ble .L080A033E
    movs r0, #1
.L080A0364:
    add sp, #0xac
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_080A031C

    thumb_func_start func_080A036C
func_080A036C: @ 0x080A036C
    push {r4, lr}
    movs r4, #1
.L080A0370:
    adds r0, r4, #0
    bl func_080A031C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A0380
    adds r0, r4, #0
    b .L080A0386
.L080A0380:
    adds r4, #1
    cmp r4, #0xff
    ble .L080A0370
.L080A0386:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A036C

    thumb_func_start MetaSave_CountCompletedPlaythroughs
MetaSave_CountCompletedPlaythroughs: @ 0x080A038C
    movs r2, #0
    movs r1, #0
    adds r3, r0, #0
    adds r3, #0x14
.L080A0394:
    adds r0, r3, r1
    ldrb r0, [r0]
    cmp r0, #0
    beq .L080A039E
    adds r2, #1
.L080A039E:
    adds r1, #1
    cmp r1, #0xb
    ble .L080A0394
    adds r0, r2, #0
    bx lr
    func_end MetaSave_CountCompletedPlaythroughs

    thumb_func_start GetGlobalCompletionCount
GetGlobalCompletionCount: @ 0x080A03A8
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A03C0
    mov r0, sp
    bl MetaSave_CountCompletedPlaythroughs
    b .L080A03C2
.L080A03C0:
    movs r0, #0
.L080A03C2:
    add sp, #0x64
    pop {r1}
    bx r1
    func_end GetGlobalCompletionCount

    thumb_func_start func_080A03C8
func_080A03C8: @ 0x080A03C8
    push {r4, lr}
    movs r3, #0
    adds r4, r0, #0
    adds r4, #0x14
    adds r2, r4, #0
.L080A03D2:
    adds r0, r2, r3
    ldrb r0, [r0]
    cmp r0, r1
    beq .L080A03F6
    adds r3, #1
    cmp r3, #0xb
    ble .L080A03D2
    movs r3, #0
.L080A03E2:
    adds r2, r4, r3
    ldrb r0, [r2]
    cmp r0, #0
    bne .L080A03F0
    strb r1, [r2]
    movs r0, #1
    b .L080A03F8
.L080A03F0:
    adds r3, #1
    cmp r3, #0xb
    ble .L080A03E2
.L080A03F6:
    movs r0, #0
.L080A03F8:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A03C8

    thumb_func_start SavePlayThroughData
SavePlayThroughData: @ 0x080A0400
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080A041A
    bl InitGlobalSaveInfo
    mov r0, sp
    bl ReadGlobalSaveInfo
.L080A041A:
    mov r1, sp
    movs r0, #2
    ldrb r2, [r1, #0xe]
    orrs r0, r2
    strb r0, [r1, #0xe]
    mov r0, sp
    bl WriteGlobalSaveInfo
    add sp, #0x64
    pop {r0}
    bx r0
    func_end SavePlayThroughData

    thumb_func_start func_080A0430
func_080A0430: @ 0x080A0430
    push {r4, lr}
    movs r0, #0
    bl GetChapterCompletionStatsEnt
    adds r4, r0, #0
    bl GetChapterCompletionStatsListCount
    cmp r0, #0
    beq .L080A044C
    movs r0, #0x7f
    ldrb r4, [r4]
    ands r0, r4
    cmp r0, #0
    beq .L080A0450
.L080A044C:
    movs r0, #0
    b .L080A0452
.L080A0450:
    movs r0, #1
.L080A0452:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A0430

    thumb_func_start func_080A0458
func_080A0458: @ 0x080A0458
    push {lr}
    bl func_080A0430
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A047C
    ldr r0, .L080A0470 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #2
    bne .L080A0474
    movs r0, #0
    b .L080A0496
    .align 2, 0
.L080A0470: .4byte gPlaySt
.L080A0474:
    cmp r0, #3
    bne .L080A047C
    movs r0, #2
    b .L080A0496
.L080A047C:
    ldr r0, .L080A0488 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #2
    bne .L080A048C
    movs r0, #1
    b .L080A0496
    .align 2, 0
.L080A0488: .4byte gPlaySt
.L080A048C:
    cmp r0, #3
    beq .L080A0494
    movs r0, #4
    b .L080A0496
.L080A0494:
    movs r0, #3
.L080A0496:
    pop {r1}
    bx r1
    func_end func_080A0458

    thumb_func_start func_080A049C
func_080A049C: @ 0x080A049C
    push {r4, r5, r6, r7, lr}
    sub sp, #0x64
    bl func_080A0458
    adds r5, r0, #0
    ldr r7, .L080A04E8 @ =gPlaySt
    ldrb r0, [r7, #0x14]
    lsrs r4, r0, #6
    movs r0, #1
    ands r4, r0
    adds r6, r4, #0
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080A04C8
    bl InitGlobalSaveInfo
    mov r0, sp
    bl ReadGlobalSaveInfo
.L080A04C8:
    ldrb r1, [r7, #0x18]
    mov r0, sp
    bl func_080A03C8
    mov r1, sp
    movs r0, #1
    ldrb r2, [r1, #0xe]
    orrs r2, r0
    strb r2, [r1, #0xe]
    cmp r5, #1
    beq .L080A050A
    cmp r5, #1
    bgt .L080A04EC
    cmp r5, #0
    beq .L080A04FA
    b .L080A0522
    .align 2, 0
.L080A04E8: .4byte gPlaySt
.L080A04EC:
    cmp r5, #3
    bgt .L080A0522
    cmp r4, #0
    beq .L080A051A
    mov r1, sp
    movs r0, #0x80
    b .L080A051E
.L080A04FA:
    cmp r4, #0
    beq .L080A0504
    mov r1, sp
    movs r0, #0x20
    b .L080A051E
.L080A0504:
    mov r1, sp
    movs r0, #4
    b .L080A051E
.L080A050A:
    cmp r6, #0
    beq .L080A0514
    mov r1, sp
    movs r0, #0x40
    b .L080A051E
.L080A0514:
    mov r1, sp
    movs r0, #8
    b .L080A051E
.L080A051A:
    mov r1, sp
    movs r0, #0x10
.L080A051E:
    orrs r2, r0
    strb r2, [r1, #0xe]
.L080A0522:
    mov r0, sp
    bl WriteGlobalSaveInfo
    cmp r5, #0
    blt .L080A0546
    cmp r5, #1
    bgt .L080A053A
    movs r0, #0
    movs r1, #0x70
    bl UnlockSoundRoomSong
    b .L080A0546
.L080A053A:
    cmp r5, #3
    bgt .L080A0546
    movs r0, #0
    movs r1, #0x71
    bl UnlockSoundRoomSong
.L080A0546:
    add sp, #0x64
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080A049C

    thumb_func_start GetPidStats
GetPidStats: @ 0x080A0550
    push {r4, lr}
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    adds r4, r0, #0
    cmp r4, #0x45
    bhi .L080A0574
    adds r0, r4, #0
    bl GetCharacterData
    ldrb r0, [r0, #9]
    cmp r0, #0
    beq .L080A0574
    lsls r0, r4, #4
    ldr r1, .L080A0570 @ =0x0203E790
    adds r0, r0, r1
    b .L080A0576
    .align 2, 0
.L080A0570: .4byte 0x0203E790
.L080A0574:
    movs r0, #0
.L080A0576:
    pop {r4}
    pop {r1}
    bx r1
    func_end GetPidStats

    thumb_func_start func_080A057C
func_080A057C: @ 0x080A057C
    ldr r0, .L080A0584 @ =0x0203ECC0
    ldr r0, [r0]
    bx lr
    .align 2, 0
.L080A0584: .4byte 0x0203ECC0
    func_end func_080A057C

    thumb_func_start func_080A0588
func_080A0588: @ 0x080A0588
    ldr r1, .L080A0590 @ =0x0203ECC0
    str r0, [r1]
    bx lr
    .align 2, 0
.L080A0590: .4byte 0x0203ECC0
    func_end func_080A0588

    thumb_func_start func_080A0594
func_080A0594: @ 0x080A0594
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080A05A8 @ =0x0203ECC0
    ldr r2, .L080A05AC @ =0x00000D88
    adds r1, r1, r2
    movs r2, #4
    bl WriteAndVerifySramFast
    pop {r0}
    bx r0
    .align 2, 0
.L080A05A8: .4byte 0x0203ECC0
.L080A05AC: .4byte 0x00000D88
    func_end func_080A0594

    thumb_func_start func_080A05B0
func_080A05B0: @ 0x080A05B0
    push {lr}
    ldr r2, .L080A05C8 @ =0x03005E70
    ldr r1, .L080A05CC @ =0x00000D88
    adds r0, r0, r1
    ldr r1, .L080A05D0 @ =0x0203ECC0
    ldr r3, [r2]
    movs r2, #4
    bl _call_via_r3
    pop {r0}
    bx r0
    .align 2, 0
.L080A05C8: .4byte 0x03005E70
.L080A05CC: .4byte 0x00000D88
.L080A05D0: .4byte 0x0203ECC0
    func_end func_080A05B0

    thumb_func_start func_080A05D4
func_080A05D4: @ 0x080A05D4
    push {r4, lr}
    sub sp, #0x64
    adds r4, r0, #0
    mov r0, sp
    bl ReadGlobalSaveInfo
    mov r0, sp
    adds r0, #0x62
    strb r4, [r0]
    mov r0, sp
    bl WriteGlobalSaveInfoNoChecksum
    add sp, #0x64
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080A05D4

    thumb_func_start ReadLastGameSaveId
ReadLastGameSaveId: @ 0x080A05F4
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A0612
    mov r0, sp
    adds r0, #0x62
    ldrb r0, [r0]
    cmp r0, #2
    bgt .L080A0612
    cmp r0, #0
    bge .L080A0614
.L080A0612:
    movs r0, #0
.L080A0614:
    add sp, #0x64
    pop {r1}
    bx r1
    func_end ReadLastGameSaveId

    thumb_func_start func_080A061C
func_080A061C: @ 0x080A061C
    push {r4, r5, lr}
    sub sp, #0x58
    adds r5, r0, #0
    movs r0, #3
    bl IsValidSuspendSave
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A0644
    add r4, sp, #0x10
    movs r0, #3
    adds r1, r4, #0
    bl func_080A13D8
    ldrb r0, [r4, #0xc]
    cmp r0, r5
    bne .L080A0644
    movs r0, #3
    bl func_080A10D8
.L080A0644:
    mov r1, sp
    movs r0, #0xff
    strb r0, [r1, #6]
    mov r0, sp
    adds r1, r5, #0
    bl WriteSaveBlockInfo
    add sp, #0x58
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A061C

    thumb_func_start func_080A065C
func_080A065C: @ 0x080A065C
    push {r4, r5, r6, lr}
    mov r6, sb
    mov r5, r8
    push {r5, r6}
    sub sp, #0x10
    mov sb, r1
    bl GetSaveReadAddr
    adds r6, r0, #0
    mov r0, sb
    bl GetSaveWriteAddr
    mov r8, r0
    ldr r0, .L080A06B4 @ =0x03005E70
    ldr r4, .L080A06B8 @ =gBuf
    ldr r5, .L080A06BC @ =0x00000D8C
    ldr r3, [r0]
    adds r0, r6, #0
    adds r1, r4, #0
    adds r2, r5, #0
    bl _call_via_r3
    adds r0, r4, #0
    mov r1, r8
    adds r2, r5, #0
    bl WriteAndVerifySramFast
    ldr r0, .L080A06C0 @ =0x00011217
    str r0, [sp]
    mov r1, sp
    movs r0, #0
    strb r0, [r1, #6]
    mov r0, sp
    mov r1, sb
    bl WriteSaveBlockInfo
    add sp, #0x10
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A06B4: .4byte 0x03005E70
.L080A06B8: .4byte gBuf
.L080A06BC: .4byte 0x00000D8C
.L080A06C0: .4byte 0x00011217
    func_end func_080A065C

    thumb_func_start SaveNewGame
SaveNewGame: @ 0x080A06C4
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x38
    mov r8, r0
    adds r4, r1, #0
    adds r5, r2, #0
    bl GetSaveWriteAddr
    adds r7, r0, #0
    cmp r5, #0
    bne .L080A06E0
    ldr r0, .L080A07F4 @ =gPlaySt
    ldrb r5, [r0, #0x1b]
.L080A06E0:
    movs r0, #0
    bl SetGameTime
    adds r0, r4, #0
    bl InitPlayConfig
    bl InitUnits
    bl func_0802E708
    bl ResetPermanentFlags
    movs r0, #3
    bl func_080A10D8
    ldr r4, .L080A07F4 @ =gPlaySt
    adds r1, r4, #0
    adds r1, #0x2c
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    ldr r0, .L080A07F8 @ =0xFFFFE00F
    ldrh r1, [r4, #0x2c]
    ands r0, r1
    strh r0, [r4, #0x2c]
    add r0, sp, #0x34
    movs r6, #0
    strh r6, [r0]
    adds r1, r4, #0
    adds r1, #0x30
    ldr r2, .L080A07FC @ =0x01000008
    bl CpuSet
    ldr r0, [r4, #0x2c]
    ldr r1, .L080A0800 @ =0xFF801FFF
    ands r0, r1
    str r0, [r4, #0x2c]
    strb r5, [r4, #0x1b]
    adds r1, r4, #0
    adds r1, #0x2b
    movs r0, #1
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x20
    strb r6, [r0]
    cmp r5, #1
    bne .L080A0748
    strb r6, [r4, #0xe]
.L080A0748:
    cmp r5, #2
    bne .L080A0750
    movs r0, #0xc
    strb r0, [r4, #0xe]
.L080A0750:
    cmp r5, #3
    bne .L080A0758
    movs r0, #0xd
    strb r0, [r4, #0xe]
.L080A0758:
    bl func_080A036C
    strb r0, [r4, #0x18]
    mov r0, r8
    strb r0, [r4, #0xc]
    bl GetGlobalCompletionCount
    movs r1, #0x1f
    ands r0, r1
    lsls r0, r0, #7
    ldr r1, .L080A0804 @ =0xFFFFF07F
    ldrh r2, [r4, #0x2e]
    ands r1, r2
    orrs r1, r0
    strh r1, [r4, #0x2e]
    adds r0, r4, #0
    adds r1, r7, #0
    movs r2, #0x48
    bl WriteAndVerifySramFast
    movs r0, #0
    bl func_080A0588
    adds r0, r7, #0
    bl func_080A0594
    mov r0, sp
    adds r0, #0x36
    movs r1, #0
    strh r1, [r0]
    add r4, sp, #0x10
    ldr r2, .L080A0808 @ =0x01000012
    adds r1, r4, #0
    bl CpuSet
    adds r6, r4, #0
    adds r4, r7, #0
    adds r4, #0x48
    movs r5, #0x33
.L080A07A6:
    adds r0, r6, #0
    adds r1, r4, #0
    movs r2, #0x24
    bl WriteAndVerifySramFast
    adds r4, #0x24
    subs r5, #1
    cmp r5, #0
    bge .L080A07A6
    movs r4, #0
    movs r1, #0xf3
    lsls r1, r1, #3
    adds r0, r7, r1
    bl func_0809E9C4
    adds r0, r7, #0
    bl func_0809F98C
    movs r2, #0xd8
    lsls r2, r2, #4
    adds r0, r7, r2
    bl func_0809E954
    ldr r0, .L080A080C @ =0x00011217
    str r0, [sp]
    mov r0, sp
    strb r4, [r0, #6]
    mov r1, r8
    bl WriteSaveBlockInfo
    mov r0, r8
    bl func_080A05D4
    add sp, #0x38
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A07F4: .4byte gPlaySt
.L080A07F8: .4byte 0xFFFFE00F
.L080A07FC: .4byte 0x01000008
.L080A0800: .4byte 0xFF801FFF
.L080A0804: .4byte 0xFFFFF07F
.L080A0808: .4byte 0x01000012
.L080A080C: .4byte 0x00011217
    func_end SaveNewGame

    thumb_func_start WriteGameSave
WriteGameSave: @ 0x080A0810
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x74
    mov sb, r0
    bl GetSaveWriteAddr
    adds r7, r0, #0
    movs r0, #3
    bl func_080A10D8
    ldr r4, .L080A08E0 @ =gPlaySt
    mov r0, sb
    strb r0, [r4, #0xc]
    bl GetGameTime
    str r0, [r4]
    adds r0, r4, #0
    adds r1, r7, #0
    movs r2, #0x48
    bl WriteAndVerifySramFast
    add r1, sp, #0x10
    mov r8, r1
    adds r4, r7, #0
    adds r4, #0x48
    movs r6, #0
    ldr r0, .L080A08E4 @ =gBlueUnits
    mov sl, r0
    movs r5, #0x33
.L080A0850:
    mov r1, sl
    adds r0, r6, r1
    adds r1, r4, #0
    bl func_080A0A60
    adds r4, #0x24
    adds r6, #0x48
    subs r5, #1
    cmp r5, #0
    bge .L080A0850
    mov r0, r8
    bl ReadGlobalSaveInfo
    movs r4, #0
    ldr r6, .L080A08E4 @ =gBlueUnits
    movs r5, #0x33
.L080A0870:
    adds r0, r4, r6
    ldr r0, [r0]
    ldrb r0, [r0, #4]
    mov r1, r8
    bl MetaSave_SetMetCharacter
    adds r4, #0x48
    subs r5, #1
    cmp r5, #0
    bge .L080A0870
    movs r4, #0
    mov r0, r8
    bl WriteGlobalSaveInfo
    movs r1, #0xf3
    lsls r1, r1, #3
    adds r0, r7, r1
    bl func_0809E9C4
    movs r1, #0x86
    lsls r1, r1, #4
    adds r0, r7, r1
    bl func_0809FAEC
    movs r1, #0xcc
    lsls r1, r1, #4
    adds r0, r7, r1
    bl func_0809FB10
    adds r0, r7, #0
    bl func_080A0594
    movs r1, #0xd8
    lsls r1, r1, #4
    adds r0, r7, r1
    bl func_0809E954
    ldr r0, .L080A08E8 @ =0x00011217
    str r0, [sp]
    mov r0, sp
    strb r4, [r0, #6]
    mov r1, sb
    bl WriteSaveBlockInfo
    mov r0, sb
    bl func_080A05D4
    add sp, #0x74
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A08E0: .4byte gPlaySt
.L080A08E4: .4byte gBlueUnits
.L080A08E8: .4byte 0x00011217
    func_end WriteGameSave

    thumb_func_start func_080A08EC
func_080A08EC: @ 0x080A08EC
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    mov sb, r0
    bl GetSaveReadAddr
    adds r7, r0, #0
    bl ClearMenuOverrides
    ldr r1, .L080A0990 @ =gBmSt
    movs r0, #0x40
    ldrb r1, [r1, #4]
    ands r0, r1
    cmp r0, #0
    bne .L080A0912
    movs r0, #3
    bl func_080A10D8
.L080A0912:
    ldr r0, .L080A0994 @ =0x03005E70
    ldr r4, .L080A0998 @ =gPlaySt
    ldr r3, [r0]
    adds r0, r7, #0
    adds r1, r4, #0
    movs r2, #0x48
    bl _call_via_r3
    ldr r0, [r4]
    bl SetGameTime
    mov r0, sb
    strb r0, [r4, #0xc]
    bl InitUnits
    movs r6, #0
    adds r4, r7, #0
    adds r4, #0x48
    ldr r1, .L080A099C @ =gBlueUnits
    mov r8, r1
    movs r5, #0x33
.L080A093C:
    mov r0, r8
    adds r1, r6, r0
    adds r0, r4, #0
    bl func_080A0E9C
    adds r6, #0x48
    adds r4, #0x24
    subs r5, #1
    cmp r5, #0
    bge .L080A093C
    movs r1, #0xf3
    lsls r1, r1, #3
    adds r0, r7, r1
    bl func_0809E9DC
    movs r1, #0xd8
    lsls r1, r1, #4
    adds r0, r7, r1
    bl func_0809E99C
    movs r1, #0x86
    lsls r1, r1, #4
    adds r0, r7, r1
    bl func_0809FAA4
    movs r1, #0xcc
    lsls r1, r1, #4
    adds r0, r7, r1
    bl func_0809FAD0
    adds r0, r7, #0
    bl func_080A05B0
    mov r0, sb
    bl func_080A05D4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A0990: .4byte gBmSt
.L080A0994: .4byte 0x03005E70
.L080A0998: .4byte gPlaySt
.L080A099C: .4byte gBlueUnits
    func_end func_080A08EC

    thumb_func_start IsSaveValid
IsSaveValid: @ 0x080A09A0
    push {lr}
    adds r1, r0, #0
    movs r0, #0
    bl ReadSaveBlockInfo
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    pop {r1}
    bx r1
    func_end IsSaveValid

    thumb_func_start ReadGameSavePlaySt
ReadGameSavePlaySt: @ 0x080A09B4
    push {r4, lr}
    adds r4, r1, #0
    bl GetSaveReadAddr
    ldr r1, .L080A09D0 @ =0x03005E70
    ldr r3, [r1]
    adds r1, r4, #0
    movs r2, #0x48
    bl _call_via_r3
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A09D0: .4byte 0x03005E70
    func_end ReadGameSavePlaySt

    thumb_func_start func_080A09D4
func_080A09D4: @ 0x080A09D4
    push {lr}
    sub sp, #4
    bl GetSaveReadAddr
    ldr r1, .L080A09F4 @ =0x03005E70
    ldr r2, .L080A09F8 @ =0x00000D88
    adds r0, r0, r2
    ldr r3, [r1]
    mov r1, sp
    movs r2, #4
    bl _call_via_r3
    ldr r0, [sp]
    add sp, #4
    pop {r1}
    bx r1
    .align 2, 0
.L080A09F4: .4byte 0x03005E70
.L080A09F8: .4byte 0x00000D88
    func_end func_080A09D4

    thumb_func_start func_080A09FC
func_080A09FC: @ 0x080A09FC
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0xd
    bgt .L080A0A0A
    movs r0, #0
    b .L080A0A0C
.L080A0A0A:
    movs r0, #1
.L080A0A0C:
    bx lr
    func_end func_080A09FC

    thumb_func_start func_080A0A10
func_080A0A10: @ 0x080A0A10
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0xb
    bgt .L080A0A22
    cmp r0, #0
    ble .L080A0A2A
    movs r0, #1
    b .L080A0A2C
.L080A0A22:
    cmp r0, #0xd
    ble .L080A0A2A
    movs r0, #1
    b .L080A0A2C
.L080A0A2A:
    movs r0, #0
.L080A0A2C:
    bx lr
    func_end func_080A0A10

    thumb_func_start func_080A0A30
func_080A0A30: @ 0x080A0A30
    push {r4, lr}
    sub sp, #0x48
    adds r4, r0, #0
    bl IsSaveValid
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A0A54
    adds r0, r4, #0
    mov r1, sp
    bl ReadGameSavePlaySt
    mov r0, sp
    bl func_080A0A10
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    b .L080A0A56
.L080A0A54:
    movs r0, #0
.L080A0A56:
    add sp, #0x48
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A0A30

    thumb_func_start func_080A0A60
func_080A0A60: @ 0x080A0A60
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x70
    adds r7, r0, #0
    str r1, [sp, #0x6c]
    mov r1, sp
    ldr r0, [r7]
    ldrb r0, [r0, #4]
    strb r0, [r1, #0x14]
    mov r2, sp
    ldr r0, [r7, #4]
    movs r1, #0x7f
    ldrb r0, [r0, #4]
    ands r1, r0
    movs r5, #0x80
    rsbs r5, r5, #0
    adds r0, r5, #0
    ldrb r3, [r2]
    ands r0, r3
    orrs r0, r1
    strb r0, [r2]
    ldr r4, [r7]
    cmp r4, #0
    bne .L080A0AAC
    add r7, sp, #0x24
    adds r0, r7, #0
    bl ClearUnit
    mov r0, sp
    strb r4, [r0, #0x14]
    mov r1, sp
    adds r0, r5, #0
    ldrb r4, [r1]
    ands r0, r4
    strb r0, [r1]
.L080A0AAC:
    mov r2, sp
    movs r1, #8
    ldrsb r1, [r7, r1]
    movs r5, #0x1f
    mov r8, r5
    mov r6, r8
    ands r1, r6
    lsls r1, r1, #7
    ldr r3, .L080A0E6C @ =0xFFFFF07F
    adds r0, r3, #0
    ldrh r4, [r2]
    ands r0, r4
    orrs r0, r1
    strh r0, [r2]
    movs r5, #0x7f
    mov sb, r5
    mov r1, sb
    ldrb r6, [r7, #9]
    ands r1, r6
    lsls r1, r1, #0xc
    ldr r0, [sp]
    ldr r2, .L080A0E70 @ =0xFFF80FFF
    ands r0, r2
    orrs r0, r1
    str r0, [sp]
    mov r4, sp
    movs r1, #0x10
    ldrsb r1, [r7, r1]
    movs r0, #0x3f
    ands r1, r0
    lsls r1, r1, #3
    ldrh r2, [r4, #2]
    ldr r0, .L080A0E74 @ =0xFFFFFE07
    ands r0, r2
    orrs r0, r1
    strh r0, [r4, #2]
    movs r1, #0x11
    ldrsb r1, [r7, r1]
    movs r0, #0x3f
    ands r1, r0
    lsls r1, r1, #1
    ldrb r2, [r4, #3]
    movs r0, #0x7f
    rsbs r0, r0, #0
    ands r0, r2
    orrs r0, r1
    strb r0, [r4, #3]
    movs r2, #0x12
    ldrsb r2, [r7, r2]
    movs r5, #0x3f
    ands r2, r5
    lsls r2, r2, #0xc
    ldr r0, [sp, #4]
    ldr r1, .L080A0E78 @ =0xFFFC0FFF
    ands r0, r1
    orrs r0, r2
    str r0, [sp, #4]
    mov r2, sp
    movs r1, #0x14
    ldrsb r1, [r7, r1]
    movs r4, #0x1f
    ands r1, r4
    lsls r1, r1, #2
    movs r0, #0x7d
    rsbs r0, r0, #0
    ldrb r6, [r2, #6]
    ands r0, r6
    orrs r0, r1
    strb r0, [r2, #6]
    mov r1, sp
    movs r0, #0x15
    ldrsb r0, [r7, r0]
    mov r2, r8
    ands r0, r2
    lsls r0, r0, #7
    ldrh r6, [r1, #6]
    ands r3, r6
    orrs r3, r0
    strh r3, [r1, #6]
    mov r3, sp
    movs r2, #0x16
    ldrsb r2, [r7, r2]
    movs r6, #0xf
    adds r1, r2, #0
    ands r1, r6
    lsls r1, r1, #4
    mov sl, r1
    adds r0, r6, #0
    ldrb r1, [r3, #7]
    ands r0, r1
    mov r1, sl
    orrs r0, r1
    strb r0, [r3, #7]
    lsrs r2, r2, #4
    movs r0, #1
    mov ip, r0
    ands r2, r0
    subs r0, #3
    ldrb r1, [r3, #8]
    ands r0, r1
    orrs r0, r2
    strb r0, [r3, #8]
    movs r1, #0x17
    ldrsb r1, [r7, r1]
    ands r1, r4
    lsls r1, r1, #1
    movs r2, #0x3f
    rsbs r2, r2, #0
    ands r0, r2
    orrs r0, r1
    strb r0, [r3, #8]
    mov r2, sp
    movs r1, #0x18
    ldrsb r1, [r7, r1]
    mov r3, r8
    ands r1, r3
    lsls r1, r1, #6
    ldr r0, .L080A0E7C @ =0xFFFFF83F
    ldrh r3, [r2, #8]
    ands r0, r3
    orrs r0, r1
    strh r0, [r2, #8]
    movs r1, #0x19
    ldrsb r1, [r7, r1]
    lsls r1, r1, #3
    movs r0, #7
    ldrb r3, [r2, #9]
    ands r0, r3
    orrs r0, r1
    strb r0, [r2, #9]
    movs r1, #0x1a
    ldrsb r1, [r7, r1]
    ands r1, r4
    movs r0, #0x20
    rsbs r0, r0, #0
    ldrb r4, [r2, #0xa]
    ands r0, r4
    orrs r0, r1
    strb r0, [r2, #0xa]
    movs r1, #0x1d
    ldrsb r1, [r7, r1]
    mov r0, r8
    ands r1, r0
    lsls r1, r1, #5
    ldr r0, .L080A0E80 @ =0xFFFFFC1F
    ldrh r3, [r2, #0xa]
    ands r0, r3
    orrs r0, r1
    strh r0, [r2, #0xa]
    mov r3, sp
    ldrh r2, [r7, #0x1e]
    adds r1, r2, #0
    ands r1, r5
    lsls r1, r1, #2
    mov r8, r1
    movs r4, #3
    adds r0, r4, #0
    ldrb r1, [r3, #0xb]
    ands r0, r1
    mov r1, r8
    orrs r0, r1
    strb r0, [r3, #0xb]
    lsrs r2, r2, #6
    strb r2, [r3, #0xc]
    ldr r3, .L080A0E84 @ =0x00003FFF
    adds r1, r3, #0
    ldrh r2, [r7, #0x20]
    ands r1, r2
    lsls r1, r1, #8
    ldr r0, [sp, #0xc]
    ldr r2, .L080A0E88 @ =0xFFC000FF
    ands r0, r2
    orrs r0, r1
    str r0, [sp, #0xc]
    mov r2, sp
    ldrh r1, [r7, #0x22]
    ldr r0, .L080A0E8C @ =0x000003FF
    ands r0, r1
    lsls r0, r0, #6
    mov r8, r0
    ldrh r0, [r2, #0xe]
    ands r5, r0
    mov r0, r8
    orrs r5, r0
    strh r5, [r2, #0xe]
    lsrs r1, r1, #0xa
    ands r1, r6
    movs r0, #0x10
    rsbs r0, r0, #0
    ldrb r5, [r2, #0x10]
    ands r0, r5
    orrs r0, r1
    strb r0, [r2, #0x10]
    ldrh r6, [r7, #0x24]
    ands r3, r6
    lsls r3, r3, #4
    ldr r0, [sp, #0x10]
    ldr r1, .L080A0E90 @ =0xFFFC000F
    ands r0, r1
    orrs r0, r3
    str r0, [sp, #0x10]
    mov r1, sp
    ldrh r2, [r7, #0x26]
    lsls r0, r2, #2
    ldrh r3, [r1, #0x12]
    ands r4, r3
    orrs r4, r0
    strh r4, [r1, #0x12]
    ldrb r0, [r1, #3]
    mov r5, sb
    ands r5, r0
    strb r5, [r1, #3]
    ldr r6, .L080A0E94 @ =0xFFFFF000
    adds r0, r6, #0
    ldrh r4, [r1, #4]
    ands r0, r4
    strh r0, [r1, #4]
    ldr r0, [r7, #0xc]
    movs r1, #4
    mov r8, r1
    ands r0, r1
    cmp r0, #0
    beq .L080A0C90
    mov r3, sp
    mov r0, sp
    ldr r2, .L080A0E98 @ =0x00000FFF
    mov sl, r2
    ldrh r0, [r0, #4]
    ands r2, r0
    mov r4, ip
    lsrs r1, r4, #1
    lsls r0, r4, #7
    orrs r0, r5
    strb r0, [r3, #3]
    orrs r1, r2
    mov r5, sl
    ands r1, r5
    adds r0, r6, #0
    ldrh r2, [r3, #4]
    ands r0, r2
    orrs r0, r1
    strh r0, [r3, #4]
.L080A0C90:
    ldr r0, [r7, #0xc]
    movs r3, #8
    mov sl, r3
    ands r0, r3
    cmp r0, #0
    beq .L080A0CD2
    mov r3, sp
    mov r0, sp
    ldrb r4, [r0, #3]
    lsrs r2, r4, #7
    ldr r5, .L080A0E98 @ =0x00000FFF
    adds r1, r5, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    orrs r1, r2
    movs r0, #2
    orrs r1, r0
    adds r2, r1, #0
    mov r0, ip
    ands r2, r0
    lsls r2, r2, #7
    mov r0, sb
    ands r0, r4
    orrs r0, r2
    strb r0, [r3, #3]
    lsrs r1, r1, #1
    ands r1, r5
    adds r0, r6, #0
    ldrh r2, [r3, #4]
    ands r0, r2
    orrs r0, r1
    strh r0, [r3, #4]
.L080A0CD2:
    ldr r0, [r7, #0xc]
    movs r1, #0x80
    lsls r1, r1, #7
    ands r0, r1
    cmp r0, #0
    beq .L080A0D14
    mov r3, sp
    mov r0, sp
    ldrb r4, [r0, #3]
    lsrs r2, r4, #7
    ldr r5, .L080A0E98 @ =0x00000FFF
    adds r1, r5, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    orrs r1, r2
    mov r0, r8
    orrs r1, r0
    adds r2, r1, #0
    mov r0, ip
    ands r2, r0
    lsls r2, r2, #7
    mov r0, sb
    ands r0, r4
    orrs r0, r2
    strb r0, [r3, #3]
    lsrs r1, r1, #1
    ands r1, r5
    adds r0, r6, #0
    ldrh r2, [r3, #4]
    ands r0, r2
    orrs r0, r1
    strh r0, [r3, #4]
.L080A0D14:
    ldr r0, [r7, #0xc]
    movs r1, #0x80
    lsls r1, r1, #8
    ands r0, r1
    cmp r0, #0
    beq .L080A0D56
    mov r3, sp
    mov r0, sp
    ldrb r4, [r0, #3]
    lsrs r2, r4, #7
    ldr r5, .L080A0E98 @ =0x00000FFF
    adds r1, r5, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    orrs r1, r2
    mov r0, sl
    orrs r1, r0
    adds r2, r1, #0
    mov r0, ip
    ands r2, r0
    lsls r2, r2, #7
    mov r0, sb
    ands r0, r4
    orrs r0, r2
    strb r0, [r3, #3]
    lsrs r1, r1, #1
    ands r1, r5
    adds r0, r6, #0
    ldrh r2, [r3, #4]
    ands r0, r2
    orrs r0, r1
    strh r0, [r3, #4]
.L080A0D56:
    ldr r0, [r7, #0xc]
    movs r1, #0x80
    lsls r1, r1, #6
    ands r0, r1
    cmp r0, #0
    beq .L080A0D98
    mov r3, sp
    mov r0, sp
    ldrb r4, [r0, #3]
    lsrs r2, r4, #7
    ldr r5, .L080A0E98 @ =0x00000FFF
    adds r1, r5, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    orrs r1, r2
    movs r0, #0x10
    orrs r1, r0
    adds r2, r1, #0
    mov r0, ip
    ands r2, r0
    lsls r2, r2, #7
    mov r0, sb
    ands r0, r4
    orrs r0, r2
    strb r0, [r3, #3]
    lsrs r1, r1, #1
    ands r1, r5
    adds r0, r6, #0
    ldrh r2, [r3, #4]
    ands r0, r2
    orrs r0, r1
    strh r0, [r3, #4]
.L080A0D98:
    ldr r0, [r7, #0xc]
    movs r1, #0x80
    lsls r1, r1, #9
    ands r0, r1
    cmp r0, #0
    beq .L080A0DDA
    mov r3, sp
    mov r0, sp
    ldrb r4, [r0, #3]
    lsrs r2, r4, #7
    ldr r5, .L080A0E98 @ =0x00000FFF
    adds r1, r5, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    orrs r1, r2
    movs r0, #0x20
    orrs r1, r0
    adds r2, r1, #0
    mov r0, ip
    ands r2, r0
    lsls r2, r2, #7
    mov r0, sb
    ands r0, r4
    orrs r0, r2
    strb r0, [r3, #3]
    lsrs r1, r1, #1
    ands r1, r5
    adds r0, r6, #0
    ldrh r2, [r3, #4]
    ands r0, r2
    orrs r0, r1
    strh r0, [r3, #4]
.L080A0DDA:
    ldr r0, [r7, #0xc]
    movs r1, #0x80
    lsls r1, r1, #0x12
    ands r0, r1
    cmp r0, #0
    beq .L080A0E1C
    mov r3, sp
    mov r0, sp
    ldrb r4, [r0, #3]
    lsrs r2, r4, #7
    ldr r5, .L080A0E98 @ =0x00000FFF
    adds r1, r5, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    orrs r1, r2
    movs r0, #0x40
    orrs r1, r0
    adds r2, r1, #0
    mov r0, ip
    ands r2, r0
    lsls r2, r2, #7
    mov r0, sb
    ands r0, r4
    orrs r0, r2
    strb r0, [r3, #3]
    lsrs r1, r1, #1
    ands r1, r5
    adds r0, r6, #0
    ldrh r2, [r3, #4]
    ands r0, r2
    orrs r0, r1
    strh r0, [r3, #4]
.L080A0E1C:
    movs r2, #0
    mov r5, sp
    adds r5, #0x1d
    adds r6, r7, #0
    adds r6, #0x32
    mov r4, sp
    adds r4, #0x15
    adds r3, r7, #0
    adds r3, #0x28
.L080A0E2E:
    adds r0, r4, r2
    adds r1, r3, r2
    ldrb r1, [r1]
    strb r1, [r0]
    adds r2, #1
    cmp r2, #7
    ble .L080A0E2E
    movs r2, #0
    adds r4, r5, #0
    adds r3, r6, #0
.L080A0E42:
    adds r0, r4, r2
    adds r1, r3, r2
    ldrb r1, [r1]
    strb r1, [r0]
    adds r2, #1
    cmp r2, #6
    ble .L080A0E42
    mov r0, sp
    ldr r1, [sp, #0x6c]
    movs r2, #0x24
    bl WriteAndVerifySramFast
    add sp, #0x70
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
.L080A0E6A:
    .byte 0x17, 0xE0
.L080A0E6C: .4byte 0xFFFFF07F
.L080A0E70: .4byte 0xFFF80FFF
.L080A0E74: .4byte 0xFFFFFE07
.L080A0E78: .4byte 0xFFFC0FFF
.L080A0E7C: .4byte 0xFFFFF83F
.L080A0E80: .4byte 0xFFFFFC1F
.L080A0E84: .4byte 0x00003FFF
.L080A0E88: .4byte 0xFFC000FF
.L080A0E8C: .4byte 0x000003FF
.L080A0E90: .4byte 0xFFFC000F
.L080A0E94: .4byte 0xFFFFF000
.L080A0E98: .4byte 0x00000FFF
    func_end func_080A0A60

    thumb_func_start func_080A0E9C
func_080A0E9C: @ 0x080A0E9C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x24
    adds r4, r1, #0
    ldr r1, .L080A10D0 @ =0x03005E70
    ldr r3, [r1]
    mov r1, sp
    movs r2, #0x24
    bl _call_via_r3
    mov r0, sp
    ldrb r0, [r0, #0x14]
    bl GetCharacterData
    str r0, [r4]
    mov r0, sp
    ldrb r0, [r0]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x19
    bl GetClassData
    str r0, [r4, #4]
    mov r0, sp
    ldrh r0, [r0]
    lsls r0, r0, #0x14
    lsrs r0, r0, #0x1b
    strb r0, [r4, #8]
    ldr r0, [sp]
    lsls r0, r0, #0xd
    lsrs r3, r0, #0x19
    strb r3, [r4, #9]
    mov r0, sp
    ldrh r0, [r0, #2]
    lsls r0, r0, #0x17
    lsrs r0, r0, #0x1a
    strb r0, [r4, #0x10]
    mov r0, sp
    ldrb r0, [r0, #3]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x1a
    strb r0, [r4, #0x11]
    ldr r0, [sp, #4]
    lsls r0, r0, #0xe
    lsrs r0, r0, #0x1a
    strb r0, [r4, #0x12]
    mov r0, sp
    ldrb r0, [r0, #6]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x1b
    strb r0, [r4, #0x14]
    mov r0, sp
    ldrh r0, [r0, #6]
    lsls r0, r0, #0x14
    lsrs r0, r0, #0x1b
    strb r0, [r4, #0x15]
    mov r1, sp
    ldrb r0, [r1, #7]
    lsrs r2, r0, #4
    movs r5, #1
    adds r0, r5, #0
    ldrb r1, [r1, #8]
    ands r0, r1
    lsls r0, r0, #4
    orrs r0, r2
    strb r0, [r4, #0x16]
    mov r0, sp
    ldrb r0, [r0, #8]
    lsls r0, r0, #0x1a
    lsrs r0, r0, #0x1b
    strb r0, [r4, #0x17]
    mov r0, sp
    ldrh r0, [r0, #8]
    lsls r0, r0, #0x15
    lsrs r0, r0, #0x1b
    strb r0, [r4, #0x18]
    mov r0, sp
    ldrb r0, [r0, #9]
    lsrs r0, r0, #3
    strb r0, [r4, #0x19]
    mov r0, sp
    ldrb r0, [r0, #0xa]
    lsls r0, r0, #0x1b
    lsrs r0, r0, #0x1b
    strb r0, [r4, #0x1a]
    mov r0, sp
    ldrh r0, [r0, #0xa]
    lsls r0, r0, #0x16
    lsrs r0, r0, #0x1b
    strb r0, [r4, #0x1d]
    mov r0, sp
    ldrb r2, [r0, #0xb]
    lsrs r1, r2, #2
    ldrb r0, [r0, #0xc]
    lsls r0, r0, #6
    orrs r0, r1
    strh r0, [r4, #0x1e]
    ldr r0, [sp, #0xc]
    lsls r0, r0, #0xa
    lsrs r0, r0, #0x12
    strh r0, [r4, #0x20]
    mov r1, sp
    ldrh r0, [r1, #0xe]
    lsrs r2, r0, #6
    movs r0, #0xf
    ldrb r1, [r1, #0x10]
    ands r0, r1
    lsls r0, r0, #0xa
    orrs r0, r2
    strh r0, [r4, #0x22]
    ldr r0, [sp, #0x10]
    lsls r0, r0, #0xe
    lsrs r0, r0, #0x12
    strh r0, [r4, #0x24]
    mov r0, sp
    ldrh r0, [r0, #0x12]
    lsrs r0, r0, #2
    strh r0, [r4, #0x26]
    cmp r3, #0x63
    bls .L080A0F90
    movs r0, #0xff
    strb r0, [r4, #9]
.L080A0F90:
    movs r0, #0
    str r0, [r4, #0xc]
    mov r2, sp
    ldrb r1, [r2, #3]
    lsrs r1, r1, #7
    ldr r3, .L080A10D4 @ =0x00000FFF
    adds r0, r3, #0
    ldrh r2, [r2, #4]
    ands r0, r2
    lsls r0, r0, #1
    orrs r0, r1
    ands r0, r5
    cmp r0, #0
    beq .L080A0FB0
    movs r0, #5
    str r0, [r4, #0xc]
.L080A0FB0:
    mov r0, sp
    adds r1, r3, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    movs r0, #2
    ands r1, r0
    cmp r1, #0
    beq .L080A0FCA
    ldr r0, [r4, #0xc]
    movs r1, #9
    orrs r0, r1
    str r0, [r4, #0xc]
.L080A0FCA:
    mov r0, sp
    adds r1, r3, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    movs r0, #4
    ands r1, r0
    cmp r1, #0
    beq .L080A0FE6
    ldr r0, [r4, #0xc]
    movs r1, #0x80
    lsls r1, r1, #7
    orrs r0, r1
    str r0, [r4, #0xc]
.L080A0FE6:
    mov r0, sp
    adds r1, r3, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    movs r0, #8
    ands r1, r0
    cmp r1, #0
    beq .L080A1002
    ldr r0, [r4, #0xc]
    movs r1, #0x80
    lsls r1, r1, #8
    orrs r0, r1
    str r0, [r4, #0xc]
.L080A1002:
    mov r0, sp
    adds r1, r3, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    movs r0, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L080A101E
    ldr r0, [r4, #0xc]
    movs r1, #0x80
    lsls r1, r1, #6
    orrs r0, r1
    str r0, [r4, #0xc]
.L080A101E:
    mov r0, sp
    adds r1, r3, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    movs r0, #0x20
    ands r1, r0
    cmp r1, #0
    beq .L080A103A
    ldr r0, [r4, #0xc]
    movs r1, #0x80
    lsls r1, r1, #9
    orrs r0, r1
    str r0, [r4, #0xc]
.L080A103A:
    mov r0, sp
    adds r1, r3, #0
    ldrh r0, [r0, #4]
    ands r1, r0
    lsls r1, r1, #1
    movs r0, #0x40
    ands r1, r0
    cmp r1, #0
    beq .L080A1056
    ldr r0, [r4, #0xc]
    movs r1, #0x80
    lsls r1, r1, #0x12
    orrs r0, r1
    str r0, [r4, #0xc]
.L080A1056:
    movs r2, #0
    adds r6, r4, #0
    adds r6, #0x32
    mov r7, sp
    adds r7, #0x1d
    movs r1, #0x39
    adds r1, r1, r4
    mov r8, r1
    adds r5, r4, #0
    adds r5, #0x28
    mov r3, sp
    adds r3, #0x15
.L080A106E:
    adds r0, r5, r2
    adds r1, r3, r2
    ldrb r1, [r1]
    strb r1, [r0]
    adds r2, #1
    cmp r2, #7
    ble .L080A106E
    movs r2, #0
    adds r5, r6, #0
    adds r3, r7, #0
.L080A1082:
    adds r0, r5, r2
    adds r1, r3, r2
    ldrb r1, [r1]
    strb r1, [r0]
    adds r2, #1
    cmp r2, #6
    ble .L080A1082
    adds r0, r4, #0
    bl GetUnitMaxHp
    adds r1, r0, #0
    adds r0, r4, #0
    bl SetUnitHp
    movs r0, #0
    mov r2, r8
    strb r0, [r2]
    ldrb r0, [r4, #9]
    cmp r0, #0x7f
    bne .L080A10AE
    movs r0, #0xff
    strb r0, [r4, #9]
.L080A10AE:
    ldrb r0, [r4, #0x10]
    cmp r0, #0x3f
    bne .L080A10B8
    movs r0, #0xff
    strb r0, [r4, #0x10]
.L080A10B8:
    ldrb r0, [r4, #0x11]
    cmp r0, #0x3f
    bne .L080A10C2
    movs r0, #0xff
    strb r0, [r4, #0x11]
.L080A10C2:
    add sp, #0x24
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A10D0: .4byte 0x03005E70
.L080A10D4: .4byte 0x00000FFF
    func_end func_080A0E9C

    thumb_func_start func_080A10D8
func_080A10D8: @ 0x080A10D8
    push {r4, lr}
    sub sp, #0x10
    adds r4, r0, #0
    mov r1, sp
    movs r0, #0xff
    strb r0, [r1, #6]
    mov r0, sp
    adds r1, r4, #0
    bl WriteSaveBlockInfo
    cmp r4, #3
    bne .L080A10F8
    mov r0, sp
    movs r1, #4
    bl WriteSaveBlockInfo
.L080A10F8:
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080A10D8

    thumb_func_start WriteSuspendSave
WriteSuspendSave: @ 0x080A1100
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x20
    mov r8, r0
    ldr r4, .L080A121C @ =gPlaySt
    movs r0, #8
    ldrb r1, [r4, #0x14]
    ands r0, r1
    cmp r0, #0
    bne .L080A120C
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A120C
    bl func_080A1938
    add r8, r0
    mov r0, r8
    bl GetSaveWriteAddr
    adds r7, r0, #0
    bl GetGameTime
    str r0, [r4]
    adds r0, r4, #0
    adds r1, r7, #0
    movs r2, #0x48
    bl WriteAndVerifySramFast
    bl func_0802F1F8
    ldr r0, .L080A1220 @ =gActionSt
    adds r1, r7, #0
    adds r1, #0x48
    movs r2, #0x1c
    bl WriteAndVerifySramFast
    ldr r5, .L080A1224 @ =gBuf
    add r0, sp, #0x10
    mov sl, r0
    ldr r6, .L080A1228 @ =gBlueUnits
    movs r4, #0x33
.L080A115C:
    adds r1, r5, #0
    adds r5, #0x34
    adds r0, r6, #0
    bl func_080A13EC
    adds r6, #0x48
    subs r4, #1
    cmp r4, #0
    bge .L080A115C
    movs r1, #0x64
    adds r1, r1, r7
    mov sb, r1
    ldr r6, .L080A122C @ =gRedUnits
    movs r4, #0x31
.L080A1178:
    adds r1, r5, #0
    adds r5, #0x34
    adds r0, r6, #0
    bl func_080A13EC
    adds r6, #0x48
    subs r4, #1
    cmp r4, #0
    bge .L080A1178
    ldr r6, .L080A1230 @ =gGreenUnits
    movs r4, #9
.L080A118E:
    adds r1, r5, #0
    adds r5, #0x34
    adds r0, r6, #0
    bl func_080A13EC
    adds r6, #0x48
    subs r4, #1
    cmp r4, #0
    bge .L080A118E
    movs r4, #0
    ldr r0, .L080A1224 @ =gBuf
    movs r2, #0xb6
    lsls r2, r2, #5
    mov r1, sb
    bl WriteSramFast
    ldr r1, .L080A1234 @ =0x00001F1C
    adds r0, r7, r1
    bl func_0809E954
    ldr r1, .L080A1238 @ =0x00001F24
    adds r0, r7, r1
    bl func_0809E934
    ldr r1, .L080A123C @ =0x00001924
    adds r0, r7, r1
    bl func_0809E9C4
    ldr r1, .L080A1240 @ =0x000019EC
    adds r0, r7, r1
    bl func_0809FAEC
    ldr r1, .L080A1244 @ =0x00001E4C
    adds r0, r7, r1
    bl func_0809FB10
    ldr r1, .L080A1248 @ =0x00001724
    adds r0, r7, r1
    bl func_080A18D8
    mov r0, sl
    bl func_0804ABB4
    ldr r0, .L080A124C @ =0x00001F0C
    adds r1, r7, r0
    mov r0, sl
    movs r2, #0x10
    bl WriteAndVerifySramFast
    ldr r0, .L080A1250 @ =0x00020509
    str r0, [sp]
    mov r1, sp
    movs r0, #1
    strb r0, [r1, #6]
    mov r0, sp
    mov r1, r8
    bl WriteSaveBlockInfo
    ldr r0, .L080A1254 @ =gBmSt
    adds r0, #0x3c
    strb r4, [r0]
    bl func_080A1948
.L080A120C:
    add sp, #0x20
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A121C: .4byte gPlaySt
.L080A1220: .4byte gActionSt
.L080A1224: .4byte gBuf
.L080A1228: .4byte gBlueUnits
.L080A122C: .4byte gRedUnits
.L080A1230: .4byte gGreenUnits
.L080A1234: .4byte 0x00001F1C
.L080A1238: .4byte 0x00001F24
.L080A123C: .4byte 0x00001924
.L080A1240: .4byte 0x000019EC
.L080A1244: .4byte 0x00001E4C
.L080A1248: .4byte 0x00001724
.L080A124C: .4byte 0x00001F0C
.L080A1250: .4byte 0x00020509
.L080A1254: .4byte gBmSt
    func_end WriteSuspendSave

    thumb_func_start ReadSuspendSave
ReadSuspendSave: @ 0x080A1258
    push {r4, r5, r6, lr}
    sub sp, #0x10
    ldr r1, .L080A1344 @ =0x0203ECC4
    ldrb r1, [r1]
    adds r0, r1, r0
    bl GetSaveReadAddr
    adds r6, r0, #0
    ldr r5, .L080A1348 @ =0x03005E70
    ldr r4, .L080A134C @ =gPlaySt
    ldr r3, [r5]
    adds r1, r4, #0
    movs r2, #0x48
    bl _call_via_r3
    ldr r0, [r4]
    bl SetGameTime
    adds r0, r6, #0
    adds r0, #0x48
    ldr r1, .L080A1350 @ =gActionSt
    ldr r3, [r5]
    movs r2, #0x1c
    bl _call_via_r3
    bl func_0802F208
    bl InitUnits
    movs r4, #0
    movs r5, #0
.L080A1296:
    movs r0, #0x34
    muls r0, r4, r0
    adds r0, #0x64
    adds r0, r6, r0
    ldr r1, .L080A1354 @ =gBlueUnits
    adds r1, r5, r1
    bl func_080A16C0
    adds r5, #0x48
    adds r4, #1
    cmp r4, #0x33
    ble .L080A1296
    movs r4, #0
    movs r5, #0
.L080A12B2:
    movs r0, #0x34
    muls r0, r4, r0
    ldr r1, .L080A1358 @ =0x00000AF4
    adds r0, r0, r1
    adds r0, r6, r0
    ldr r1, .L080A135C @ =gRedUnits
    adds r1, r5, r1
    bl func_080A16C0
    adds r5, #0x48
    adds r4, #1
    cmp r4, #0x31
    ble .L080A12B2
    movs r4, #0
    movs r5, #0
.L080A12D0:
    movs r0, #0x34
    muls r0, r4, r0
    ldr r2, .L080A1360 @ =0x0000151C
    adds r0, r0, r2
    adds r0, r6, r0
    ldr r1, .L080A1364 @ =gGreenUnits
    adds r1, r5, r1
    bl func_080A16C0
    adds r5, #0x48
    adds r4, #1
    cmp r4, #9
    ble .L080A12D0
    ldr r1, .L080A1368 @ =0x000019EC
    adds r0, r6, r1
    bl func_0809FAA4
    ldr r2, .L080A136C @ =0x00001E4C
    adds r0, r6, r2
    bl func_0809FAD0
    ldr r1, .L080A1370 @ =0x00001924
    adds r0, r6, r1
    bl func_0809E9DC
    ldr r2, .L080A1374 @ =0x00001F1C
    adds r0, r6, r2
    bl func_0809E99C
    ldr r1, .L080A1378 @ =0x00001F24
    adds r0, r6, r1
    bl func_0809E974
    ldr r2, .L080A137C @ =0x00001724
    adds r0, r6, r2
    bl func_080A18F4
    ldr r1, .L080A1348 @ =0x03005E70
    ldr r2, .L080A1380 @ =0x00001F0C
    adds r0, r6, r2
    ldr r3, [r1]
    mov r1, sp
    movs r2, #0x10
    bl _call_via_r3
    mov r0, sp
    bl func_0804ABF4
    ldr r0, .L080A134C @ =gPlaySt
    ldrb r0, [r0, #0xc]
    bl func_080A09D4
    bl func_080A0588
    add sp, #0x10
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1344: .4byte 0x0203ECC4
.L080A1348: .4byte 0x03005E70
.L080A134C: .4byte gPlaySt
.L080A1350: .4byte gActionSt
.L080A1354: .4byte gBlueUnits
.L080A1358: .4byte 0x00000AF4
.L080A135C: .4byte gRedUnits
.L080A1360: .4byte 0x0000151C
.L080A1364: .4byte gGreenUnits
.L080A1368: .4byte 0x000019EC
.L080A136C: .4byte 0x00001E4C
.L080A1370: .4byte 0x00001924
.L080A1374: .4byte 0x00001F1C
.L080A1378: .4byte 0x00001F24
.L080A137C: .4byte 0x00001724
.L080A1380: .4byte 0x00001F0C
    func_end ReadSuspendSave

    thumb_func_start IsValidSuspendSave
IsValidSuspendSave: @ 0x080A1384
    push {r4, lr}
    adds r4, r0, #0
    bl IsSramWorking
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A13C8
    cmp r4, #3
    bne .L080A13C8
    ldr r4, .L080A13CC @ =0x0203ECC4
    bl func_080A1918
    strb r0, [r4]
    adds r1, r0, #0
    adds r1, #3
    movs r0, #0
    bl ReadSaveBlockInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080A13D0
    bl func_080A1938
    strb r0, [r4]
    adds r1, r0, #0
    adds r1, #3
    movs r0, #0
    bl ReadSaveBlockInfo
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080A13D0
    movs r0, #0x7f
    strb r0, [r4]
.L080A13C8:
    movs r0, #0
    b .L080A13D2
    .align 2, 0
.L080A13CC: .4byte 0x0203ECC4
.L080A13D0:
    movs r0, #1
.L080A13D2:
    pop {r4}
    pop {r1}
    bx r1
    func_end IsValidSuspendSave

    thumb_func_start func_080A13D8
func_080A13D8: @ 0x080A13D8
    push {lr}
    ldr r2, .L080A13E8 @ =0x0203ECC4
    ldrb r2, [r2]
    adds r0, r2, r0
    bl ReadGameSavePlaySt
    pop {r0}
    bx r0
    .align 2, 0
.L080A13E8: .4byte 0x0203ECC4
    func_end func_080A13D8

    thumb_func_start func_080A13EC
func_080A13EC: @ 0x080A13EC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x20
    adds r6, r0, #0
    mov ip, r1
    ldr r0, [r6]
    cmp r0, #0
    bne .L080A1406
    strb r0, [r1]
    b .L080A1690
.L080A1406:
    ldrb r0, [r0, #4]
    mov r1, ip
    strb r0, [r1]
    ldr r0, [r6, #4]
    ldrb r0, [r0, #4]
    strb r0, [r1, #1]
    movs r1, #8
    ldrsb r1, [r6, r1]
    mov r2, ip
    adds r2, #0x24
    movs r4, #0x1f
    ands r1, r4
    movs r3, #0x20
    rsbs r3, r3, #0
    adds r0, r3, #0
    ldrb r5, [r2]
    ands r0, r5
    orrs r0, r1
    strb r0, [r2]
    ldrb r0, [r6, #9]
    mov r7, ip
    strb r0, [r7, #0x10]
    ldr r0, [r6, #0xc]
    str r0, [r7, #4]
    movs r1, #0x10
    ldrsb r1, [r6, r1]
    movs r0, #0x3f
    ands r1, r0
    lsls r1, r1, #5
    ldr r0, .L080A16A0 @ =0xFFFFF81F
    ldrh r2, [r7, #0x24]
    ands r0, r2
    orrs r0, r1
    strh r0, [r7, #0x24]
    movs r1, #0x3f
    ldrb r5, [r6, #0x11]
    ands r1, r5
    lsls r1, r1, #0xb
    ldr r0, [r7, #0x24]
    ldr r2, .L080A16A4 @ =0xFFFE07FF
    ands r0, r2
    orrs r0, r1
    str r0, [r7, #0x24]
    ldrb r0, [r6, #0x12]
    strb r0, [r7, #0xe]
    ldrb r0, [r6, #0x13]
    strb r0, [r7, #0xf]
    movs r1, #0x14
    ldrsb r1, [r6, r1]
    mov r2, ip
    adds r2, #0x26
    ands r1, r4
    lsls r1, r1, #1
    movs r0, #0x3f
    rsbs r0, r0, #0
    ldrb r7, [r2]
    ands r0, r7
    orrs r0, r1
    strb r0, [r2]
    movs r1, #0x15
    ldrsb r1, [r6, r1]
    movs r2, #0x1f
    ands r1, r2
    lsls r1, r1, #6
    ldr r0, .L080A16A8 @ =0xFFFFF83F
    mov r5, ip
    ldrh r5, [r5, #0x26]
    ands r0, r5
    orrs r0, r1
    mov r7, ip
    strh r0, [r7, #0x26]
    movs r1, #0x16
    ldrsb r1, [r6, r1]
    movs r0, #0x27
    add r0, ip
    mov r8, r0
    lsls r1, r1, #3
    movs r5, #7
    mov sb, r5
    movs r0, #7
    mov r7, r8
    ldrb r7, [r7]
    ands r0, r7
    orrs r0, r1
    mov r1, r8
    strb r0, [r1]
    movs r0, #0x17
    ldrsb r0, [r6, r0]
    mov r1, ip
    adds r1, #0x28
    ands r0, r4
    ldrb r5, [r1]
    ands r3, r5
    orrs r3, r0
    strb r3, [r1]
    movs r1, #0x18
    ldrsb r1, [r6, r1]
    ands r1, r2
    lsls r1, r1, #5
    ldr r0, .L080A16AC @ =0xFFFFFC1F
    mov r7, ip
    ldrh r7, [r7, #0x28]
    ands r0, r7
    orrs r0, r1
    mov r1, ip
    strh r0, [r1, #0x28]
    movs r1, #0x19
    ldrsb r1, [r6, r1]
    mov r2, ip
    adds r2, #0x29
    ands r1, r4
    lsls r1, r1, #2
    movs r0, #0x7d
    rsbs r0, r0, #0
    ldrb r3, [r2]
    ands r0, r3
    orrs r0, r1
    strb r0, [r2]
    movs r2, #0x1a
    ldrsb r2, [r6, r2]
    movs r3, #0x1f
    ands r2, r3
    lsls r2, r2, #0xf
    mov r4, ip
    ldr r0, [r4, #0x28]
    ldr r1, .L080A16B0 @ =0xFFF07FFF
    ands r0, r1
    orrs r0, r2
    str r0, [r4, #0x28]
    adds r0, r6, #0
    adds r0, #0x30
    ldrb r2, [r0]
    lsls r1, r2, #0x1c
    lsrs r1, r1, #0x1c
    adds r4, #0x2a
    mov r5, sb
    ands r1, r5
    lsls r1, r1, #4
    movs r0, #0x71
    rsbs r0, r0, #0
    ldrb r7, [r4]
    ands r0, r7
    orrs r0, r1
    strb r0, [r4]
    lsls r2, r2, #0x18
    lsrs r2, r2, #0x1c
    movs r0, #7
    ands r2, r0
    lsls r2, r2, #7
    ldr r0, .L080A16B4 @ =0xFFFFFC7F
    mov r1, ip
    ldrh r1, [r1, #0x2a]
    ands r0, r1
    orrs r0, r2
    mov r2, ip
    strh r0, [r2, #0x2a]
    adds r0, r6, #0
    adds r0, #0x31
    ldrb r2, [r0]
    lsls r1, r2, #0x1c
    lsrs r1, r1, #0x1c
    adds r4, #1
    ands r1, r5
    lsls r1, r1, #2
    movs r0, #0x1d
    rsbs r0, r0, #0
    ldrb r5, [r4]
    ands r0, r5
    orrs r0, r1
    lsrs r2, r2, #4
    lsls r2, r2, #5
    ands r0, r3
    orrs r0, r2
    strb r0, [r4]
    ldrb r0, [r6, #0x1b]
    mov r7, ip
    strb r0, [r7, #3]
    movs r1, #0x1d
    ldrsb r1, [r6, r1]
    mov r2, ip
    adds r2, #0x2c
    movs r0, #0xf
    ands r1, r0
    movs r0, #0x10
    rsbs r0, r0, #0
    ldrb r3, [r2]
    ands r0, r3
    orrs r0, r1
    strb r0, [r2]
    movs r1, #0x7f
    ldrb r4, [r6, #0x1c]
    ands r1, r4
    adds r0, r6, #0
    adds r0, #0x39
    ldrb r3, [r0]
    movs r0, #1
    ands r0, r3
    lsls r0, r0, #7
    orrs r1, r0
    mov r0, ip
    adds r0, #0x30
    strb r1, [r0]
    ldr r2, .L080A16B8 @ =0x00003FFF
    adds r1, r2, #0
    ldrh r5, [r6, #0x1e]
    ands r1, r5
    movs r0, #6
    ands r0, r3
    lsls r0, r0, #0xd
    orrs r1, r0
    strh r1, [r7, #8]
    adds r1, r2, #0
    ldrh r7, [r6, #0x20]
    ands r1, r7
    movs r0, #0x18
    ands r0, r3
    lsls r0, r0, #0xb
    orrs r1, r0
    mov r0, ip
    strh r1, [r0, #0xa]
    adds r1, r2, #0
    ldrh r4, [r6, #0x22]
    ands r1, r4
    movs r0, #0x60
    ands r0, r3
    lsls r0, r0, #9
    orrs r1, r0
    mov r5, ip
    strh r1, [r5, #0xc]
    ldrh r7, [r6, #0x24]
    ands r2, r7
    lsls r2, r2, #4
    ldr r0, [r5, #0x2c]
    ldr r1, .L080A16BC @ =0xFFFC000F
    ands r0, r1
    orrs r0, r2
    str r0, [r5, #0x2c]
    ldrh r0, [r6, #0x26]
    lsls r1, r0, #2
    movs r0, #3
    ldrh r2, [r5, #0x2e]
    ands r0, r2
    orrs r0, r1
    strh r0, [r5, #0x2e]
    movs r2, #0
    adds r5, #0x1a
    adds r7, r6, #0
    adds r7, #0x32
    movs r3, #0x42
    adds r3, r3, r6
    mov r8, r3
    adds r4, r6, #0
    adds r4, #0x43
    str r4, [sp, #0xc]
    movs r0, #0x21
    add r0, ip
    mov sb, r0
    adds r1, r6, #0
    adds r1, #0x44
    str r1, [sp, #0x10]
    movs r3, #0x22
    add r3, ip
    mov sl, r3
    adds r4, #2
    str r4, [sp, #0x14]
    mov r0, ip
    adds r0, #0x23
    str r0, [sp]
    subs r1, #4
    str r1, [sp, #8]
    adds r3, r6, #0
    adds r3, #0x46
    str r3, [sp, #0x18]
    mov r4, ip
    adds r4, #0x31
    str r4, [sp, #4]
    ldrb r1, [r6, #0xa]
    mov r0, sp
    strb r1, [r0, #0x1c]
    subs r4, #0x1f
    subs r3, #0x1e
.L080A1638:
    adds r0, r4, r2
    adds r1, r3, r2
    ldrb r1, [r1]
    strb r1, [r0]
    adds r2, #1
    cmp r2, #7
    ble .L080A1638
    movs r2, #0
    adds r4, r5, #0
    adds r3, r7, #0
.L080A164C:
    adds r0, r4, r2
    adds r1, r3, r2
    ldrb r1, [r1]
    strb r1, [r0]
    adds r2, #1
    cmp r2, #6
    ble .L080A164C
    mov r2, r8
    ldrb r0, [r2]
    mov r3, ip
    strb r0, [r3, #2]
    ldr r4, [sp, #0xc]
    ldrb r0, [r4]
    mov r5, sb
    strb r0, [r5]
    ldr r7, [sp, #0x10]
    ldrb r0, [r7]
    mov r1, sl
    strb r0, [r1]
    ldr r2, [sp, #0x14]
    ldrb r0, [r2]
    ldr r3, [sp]
    strb r0, [r3]
    ldr r4, [sp, #8]
    ldrh r0, [r4]
    mov r5, ip
    strh r0, [r5, #0x32]
    ldr r7, [sp, #0x18]
    ldrb r0, [r7]
    ldr r1, [sp, #4]
    strb r0, [r1]
    mov r2, sp
    ldrb r2, [r2, #0x1c]
    strb r2, [r5, #0x11]
.L080A1690:
    add sp, #0x20
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A16A0: .4byte 0xFFFFF81F
.L080A16A4: .4byte 0xFFFE07FF
.L080A16A8: .4byte 0xFFFFF83F
.L080A16AC: .4byte 0xFFFFFC1F
.L080A16B0: .4byte 0xFFF07FFF
.L080A16B4: .4byte 0xFFFFFC7F
.L080A16B8: .4byte 0x00003FFF
.L080A16BC: .4byte 0xFFFC000F
    func_end func_080A13EC

    thumb_func_start func_080A16C0
func_080A16C0: @ 0x080A16C0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x48
    adds r6, r1, #0
    ldr r1, .L080A18D0 @ =0x03005E70
    ldr r3, [r1]
    mov r1, sp
    movs r2, #0x34
    bl _call_via_r3
    mov r0, sp
    ldrb r0, [r0]
    bl GetCharacterData
    str r0, [r6]
    mov r0, sp
    ldrb r0, [r0, #1]
    bl GetClassData
    str r0, [r6, #4]
    add r0, sp, #0x24
    ldrb r0, [r0]
    lsls r0, r0, #0x1b
    lsrs r0, r0, #0x1b
    strb r0, [r6, #8]
    mov r0, sp
    ldrb r0, [r0, #0x10]
    strb r0, [r6, #9]
    ldr r0, [sp, #4]
    str r0, [r6, #0xc]
    mov r0, sp
    ldrh r0, [r0, #0x24]
    lsls r0, r0, #0x15
    lsrs r0, r0, #0x1a
    strb r0, [r6, #0x10]
    ldr r0, [sp, #0x24]
    lsls r0, r0, #0xf
    lsrs r0, r0, #0x1a
    strb r0, [r6, #0x11]
    mov r0, sp
    ldrb r0, [r0, #0xe]
    strb r0, [r6, #0x12]
    mov r0, sp
    ldrb r0, [r0, #0xf]
    strb r0, [r6, #0x13]
    mov r0, sp
    adds r0, #0x26
    ldrb r0, [r0]
    lsls r0, r0, #0x1a
    lsrs r0, r0, #0x1b
    strb r0, [r6, #0x14]
    mov r0, sp
    ldrh r0, [r0, #0x26]
    lsls r0, r0, #0x15
    lsrs r0, r0, #0x1b
    strb r0, [r6, #0x15]
    mov r0, sp
    adds r0, #0x27
    ldrb r0, [r0]
    lsrs r0, r0, #3
    strb r0, [r6, #0x16]
    add r0, sp, #0x28
    ldrb r0, [r0]
    lsls r0, r0, #0x1b
    lsrs r0, r0, #0x1b
    strb r0, [r6, #0x17]
    mov r0, sp
    ldrh r0, [r0, #0x28]
    lsls r0, r0, #0x16
    lsrs r0, r0, #0x1b
    strb r0, [r6, #0x18]
    mov r0, sp
    adds r0, #0x29
    ldrb r0, [r0]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x1b
    strb r0, [r6, #0x19]
    ldr r0, [sp, #0x28]
    lsls r0, r0, #0xc
    lsrs r0, r0, #0x1b
    strb r0, [r6, #0x1a]
    mov r0, sp
    adds r0, #0x2a
    ldrb r0, [r0]
    lsls r1, r0, #0x19
    adds r2, r6, #0
    adds r2, #0x30
    mov r0, sp
    ldrh r0, [r0, #0x2a]
    lsls r0, r0, #0x16
    lsrs r0, r0, #0x1d
    lsls r0, r0, #4
    lsrs r1, r1, #0x1d
    orrs r1, r0
    strb r1, [r2]
    mov r0, sp
    adds r0, #0x2b
    ldrb r0, [r0]
    lsls r1, r0, #0x1b
    adds r2, #1
    lsrs r0, r0, #5
    lsls r0, r0, #4
    lsrs r1, r1, #0x1d
    orrs r1, r0
    strb r1, [r2]
    mov r0, sp
    ldrb r0, [r0, #3]
    strb r0, [r6, #0x1b]
    add r0, sp, #0x2c
    ldrb r0, [r0]
    lsls r0, r0, #0x1c
    lsrs r0, r0, #0x1c
    strb r0, [r6, #0x1d]
    add r0, sp, #0x30
    ldrb r2, [r0]
    movs r0, #0x7f
    ands r0, r2
    strb r0, [r6, #0x1c]
    mov r0, sp
    ldrh r5, [r0, #8]
    ldr r1, .L080A18D4 @ =0x00003FFF
    adds r0, r1, #0
    ands r0, r5
    strh r0, [r6, #0x1e]
    mov r0, sp
    ldrh r4, [r0, #0xa]
    adds r0, r1, #0
    ands r0, r4
    strh r0, [r6, #0x20]
    mov r0, sp
    ldrh r3, [r0, #0xc]
    ands r1, r3
    strh r1, [r6, #0x22]
    ldr r0, [sp, #0x2c]
    lsls r0, r0, #0xe
    lsrs r0, r0, #0x12
    strh r0, [r6, #0x24]
    mov r0, sp
    ldrh r1, [r0, #0x2e]
    lsrs r0, r1, #2
    strh r0, [r6, #0x26]
    movs r1, #0x80
    ands r1, r2
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x1f
    movs r2, #0xc0
    lsls r2, r2, #8
    adds r0, r2, #0
    ands r0, r5
    lsrs r0, r0, #0xd
    orrs r0, r1
    adds r1, r2, #0
    ands r1, r4
    lsrs r1, r1, #0xb
    orrs r1, r0
    ands r2, r3
    lsrs r2, r2, #9
    orrs r2, r1
    adds r0, r6, #0
    adds r0, #0x39
    strb r2, [r0]
    movs r2, #0
    movs r0, #0x1a
    add r0, sp
    mov sl, r0
    mov r1, sp
    adds r1, #0x21
    str r1, [sp, #0x34]
    mov r0, sp
    adds r0, #0x22
    str r0, [sp, #0x38]
    adds r1, #2
    str r1, [sp, #0x3c]
    adds r0, #0xf
    str r0, [sp, #0x40]
    adds r4, r6, #0
    adds r4, #0x28
    mov r3, sp
    adds r3, #0x12
.L080A182C:
    adds r0, r4, r2
    adds r1, r3, r2
    ldrb r1, [r1]
    strb r1, [r0]
    adds r2, #1
    cmp r2, #7
    ble .L080A182C
    movs r2, #0
    adds r5, r6, #0
    adds r5, #0x42
    movs r1, #0x43
    adds r1, r1, r6
    mov ip, r1
    adds r7, r6, #0
    adds r7, #0x44
    movs r0, #0x45
    adds r0, r0, r6
    mov r8, r0
    movs r1, #0x40
    adds r1, r1, r6
    mov sb, r1
    adds r0, r6, #0
    adds r0, #0x46
    str r0, [sp, #0x44]
    adds r4, r6, #0
    adds r4, #0x32
    mov r3, sl
.L080A1862:
    adds r0, r4, r2
    adds r1, r3, r2
    ldrb r1, [r1]
    strb r1, [r0]
    adds r2, #1
    cmp r2, #6
    ble .L080A1862
    mov r0, sp
    ldrb r0, [r0, #2]
    strb r0, [r5]
    ldr r1, [sp, #0x34]
    ldrb r0, [r1]
    mov r1, ip
    strb r0, [r1]
    ldr r1, [sp, #0x38]
    ldrb r0, [r1]
    strb r0, [r7]
    ldr r1, [sp, #0x3c]
    ldrb r0, [r1]
    mov r1, r8
    strb r0, [r1]
    mov r0, sp
    ldrh r0, [r0, #0x32]
    mov r1, sb
    strh r0, [r1]
    ldr r1, [sp, #0x40]
    ldrb r0, [r1]
    ldr r1, [sp, #0x44]
    strb r0, [r1]
    mov r0, sp
    ldrb r0, [r0, #0x11]
    strb r0, [r6, #0xa]
    ldrb r0, [r6, #9]
    cmp r0, #0x7f
    bne .L080A18AC
    movs r0, #0xff
    strb r0, [r6, #9]
.L080A18AC:
    ldrb r0, [r6, #0x10]
    cmp r0, #0x3f
    bne .L080A18B6
    movs r0, #0xff
    strb r0, [r6, #0x10]
.L080A18B6:
    ldrb r0, [r6, #0x11]
    cmp r0, #0x3f
    bne .L080A18C0
    movs r0, #0xff
    strb r0, [r6, #0x11]
.L080A18C0:
    add sp, #0x48
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A18D0: .4byte 0x03005E70
.L080A18D4: .4byte 0x00003FFF
    func_end func_080A16C0

    thumb_func_start func_080A18D8
func_080A18D8: @ 0x080A18D8
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #0
    bl GetTrap
    movs r2, #0x80
    lsls r2, r2, #2
    adds r1, r4, #0
    bl WriteAndVerifySramFast
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080A18D8

    thumb_func_start func_080A18F4
func_080A18F4: @ 0x080A18F4
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, .L080A1914 @ =0x03005E70
    movs r0, #0
    bl GetTrap
    adds r1, r0, #0
    movs r2, #0x80
    lsls r2, r2, #2
    ldr r3, [r4]
    adds r0, r5, #0
    bl _call_via_r3
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1914: .4byte 0x03005E70
    func_end func_080A18F4

    thumb_func_start func_080A1918
func_080A1918: @ 0x080A1918
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    mov r0, sp
    adds r0, #0x63
    ldrb r0, [r0]
    cmp r0, #1
    beq .L080A1930
    movs r0, #0
    b .L080A1932
.L080A1930:
    movs r0, #1
.L080A1932:
    add sp, #0x64
    pop {r1}
    bx r1
    func_end func_080A1918

    thumb_func_start func_080A1938
func_080A1938: @ 0x080A1938
    push {lr}
    bl func_080A1918
    adds r1, r0, #0
    movs r0, #1
    subs r0, r0, r1
    pop {r1}
    bx r1
    func_end func_080A1938

    thumb_func_start func_080A1948
func_080A1948: @ 0x080A1948
    push {lr}
    sub sp, #0x64
    mov r0, sp
    bl ReadGlobalSaveInfo
    movs r2, #0
    mov r1, sp
    adds r1, #0x63
    ldrb r0, [r1]
    cmp r0, #0
    bne .L080A1960
    movs r2, #1
.L080A1960:
    strb r2, [r1]
    mov r0, sp
    bl WriteGlobalSaveInfoNoChecksum
    add sp, #0x64
    pop {r0}
    bx r0
    func_end func_080A1948

    thumb_func_start func_080A1970
func_080A1970: @ 0x080A1970
    push {r4, r5, lr}
    adds r5, r1, #0
    ldr r1, .L080A1990 @ =0x03005E70
    ldr r4, .L080A1994 @ =gBuf
    ldr r3, [r1]
    adds r1, r4, #0
    adds r2, r5, #0
    bl _call_via_r3
    adds r0, r4, #0
    adds r1, r5, #0
    bl Checksum32_thm
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L080A1990: .4byte 0x03005E70
.L080A1994: .4byte gBuf
    func_end func_080A1970

    thumb_func_start VerifySaveBlockChecksum
VerifySaveBlockChecksum: @ 0x080A1998
    push {r4, r5, lr}
    adds r4, r0, #0
    ldrh r5, [r4, #0xa]
    ldrh r0, [r4, #8]
    bl SramOffsetToAddr
    adds r1, r5, #0
    bl func_080A1970
    ldr r1, [r4, #0xc]
    cmp r1, r0
    bne .L080A19B4
    movs r0, #1
    b .L080A19B6
.L080A19B4:
    movs r0, #0
.L080A19B6:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end VerifySaveBlockChecksum

    thumb_func_start PopulateSaveBlockChecksum
PopulateSaveBlockChecksum: @ 0x080A19BC
    push {r4, r5, lr}
    adds r4, r0, #0
    ldrh r5, [r4, #0xa]
    ldrh r0, [r4, #8]
    bl SramOffsetToAddr
    adds r1, r5, #0
    bl func_080A1970
    str r0, [r4, #0xc]
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end PopulateSaveBlockChecksum

    thumb_func_start func_080A19D8
func_080A19D8: @ 0x080A19D8
    push {r4, r5, r6, lr}
    movs r6, #0
    ldr r4, .L080A1AA0 @ =gBlueUnits
    movs r5, #0x33
.L080A19E0:
    ldr r0, [r4]
    cmp r0, #0
    beq .L080A19F8
    movs r0, #0
    str r0, [r4, #0x3c]
    adds r0, r4, #0
    movs r1, #0x24
    bl func_080A1970
    adds r0, r6, r0
    lsls r0, r0, #0x10
    lsrs r6, r0, #0x10
.L080A19F8:
    adds r4, #0x48
    subs r5, #1
    cmp r5, #0
    bge .L080A19E0
    ldr r4, .L080A1AA4 @ =gRedUnits
    movs r5, #0x31
.L080A1A04:
    ldr r0, [r4]
    cmp r0, #0
    beq .L080A1A1C
    movs r0, #0
    str r0, [r4, #0x3c]
    adds r0, r4, #0
    movs r1, #0x24
    bl func_080A1970
    adds r0, r6, r0
    lsls r0, r0, #0x10
    lsrs r6, r0, #0x10
.L080A1A1C:
    adds r4, #0x48
    subs r5, #1
    cmp r5, #0
    bge .L080A1A04
    ldr r4, .L080A1AA8 @ =gGreenUnits
    movs r5, #9
.L080A1A28:
    ldr r0, [r4]
    cmp r0, #0
    beq .L080A1A40
    movs r0, #0
    str r0, [r4, #0x3c]
    adds r0, r4, #0
    movs r1, #0x24
    bl func_080A1970
    adds r0, r6, r0
    lsls r0, r0, #0x10
    lsrs r6, r0, #0x10
.L080A1A40:
    adds r4, #0x48
    subs r5, #1
    cmp r5, #0
    bge .L080A1A28
    bl func_08079924
    adds r4, r0, #0
    bl func_0807992C
    adds r1, r0, #0
    lsrs r0, r1, #0x1f
    adds r1, r1, r0
    asrs r1, r1, #1
    adds r0, r4, #0
    bl func_080A1970
    adds r0, r6, r0
    lsls r0, r0, #0x10
    lsrs r6, r0, #0x10
    bl func_08079930
    adds r4, r0, #0
    bl func_08079938
    adds r1, r0, #0
    lsrs r0, r1, #0x1f
    adds r1, r1, r0
    asrs r1, r1, #1
    adds r0, r4, #0
    bl func_080A1970
    adds r0, r6, r0
    lsls r0, r0, #0x10
    lsrs r6, r0, #0x10
    movs r0, #0
    bl GetTrap
    movs r1, #0x80
    lsls r1, r1, #1
    bl func_080A1970
    adds r0, r6, r0
    lsls r0, r0, #0x10
    lsrs r6, r0, #0x10
    adds r0, r6, #0
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L080A1AA0: .4byte gBlueUnits
.L080A1AA4: .4byte gRedUnits
.L080A1AA8: .4byte gGreenUnits
    func_end func_080A19D8

    thumb_func_start func_080A1AAC
func_080A1AAC: @ 0x080A1AAC
    sub sp, #8
    add sp, #8
    bx lr
    func_end func_080A1AAC

    thumb_func_start func_080A1AB4
func_080A1AB4: @ 0x080A1AB4
    push {lr}
    adds r1, r0, #0
    movs r0, #0
    bl ReadSaveBlockInfo
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    pop {r1}
    bx r1
    func_end func_080A1AB4

    thumb_func_start func_080A1AC8
func_080A1AC8: @ 0x080A1AC8
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x60
    movs r0, #5
    bl GetSaveWriteAddr
    mov r8, r0
    add r0, sp, #0x50
    movs r4, #0
    strh r4, [r0]
    add r5, sp, #0x10
    ldr r2, .L080A1BFC @ =0x01000012
    adds r1, r5, #0
    bl CpuSet
    mov r0, sp
    adds r0, #0x52
    strh r4, [r0]
    add r4, sp, #0x34
    ldr r2, .L080A1C00 @ =0x01000005
    adds r1, r4, #0
    bl CpuSet
    movs r7, #0
    mov sb, r5
    add r0, sp, #0x54
    mov sl, r0
    mov r1, sp
    adds r1, #0x40
    str r1, [sp, #0x58]
    mov r3, sp
    adds r3, #0x44
    str r3, [sp, #0x5c]
    mov r6, r8
.L080A1B12:
    movs r0, #0xc8
    muls r0, r7, r0
    adds r0, #0x14
    mov r1, r8
    adds r4, r1, r0
    movs r5, #4
.L080A1B1E:
    mov r0, sb
    adds r1, r4, #0
    movs r2, #0x24
    bl WriteAndVerifySramFast
    adds r4, #0x24
    subs r5, #1
    cmp r5, #0
    bge .L080A1B1E
    add r0, sp, #0x34
    adds r1, r6, #0
    movs r2, #0xa
    bl WriteAndVerifySramFast
    adds r6, #0xc8
    adds r7, #1
    cmp r7, #9
    ble .L080A1B12
    movs r0, #7
    mov r3, sl
    strh r0, [r3]
    movs r1, #0xfa
    lsls r1, r1, #3
    add r1, r8
    mov r0, sl
    movs r2, #2
    bl WriteAndVerifySramFast
    ldr r6, [sp, #0x58]
    mov sl, r6
    ldr r0, .L080A1C04 @ =0x0840F438
    movs r1, #3
    mov sb, r1
    ldr r5, .L080A1C08 @ =0x000007D4
    add r5, r8
    adds r3, r0, #4
    mov r8, r3
    adds r4, r0, #0
    movs r7, #9
.L080A1B6C:
    ldrb r3, [r4]
    lsls r0, r3, #0x1e
    lsrs r0, r0, #0x1e
    mov r6, sb
    ands r0, r6
    movs r1, #4
    rsbs r1, r1, #0
    adds r2, r1, #0
    mov r6, sl
    ldrb r6, [r6]
    ands r2, r6
    orrs r2, r0
    lsls r0, r3, #0x1c
    lsrs r0, r0, #0x1e
    mov r1, sb
    ands r0, r1
    lsls r0, r0, #2
    movs r6, #0xd
    rsbs r6, r6, #0
    adds r1, r6, #0
    ands r2, r1
    orrs r2, r0
    movs r1, #0x10
    ands r1, r3
    movs r3, #0x11
    rsbs r3, r3, #0
    adds r0, r3, #0
    ands r2, r0
    orrs r2, r1
    mov r6, sl
    strb r2, [r6]
    ldr r2, [r4]
    lsrs r2, r2, #5
    lsls r2, r2, #5
    ldr r0, [sp, #0x40]
    movs r1, #0x1f
    ands r0, r1
    orrs r0, r2
    str r0, [sp, #0x40]
    mov r0, r8
    ldr r1, [sp, #0x5c]
    bl func_0803D948
    mov r0, sl
    adds r1, r5, #0
    movs r2, #0x10
    bl WriteAndVerifySramFast
    adds r5, #0x10
    movs r0, #0x10
    add r8, r0
    adds r4, #0x10
    subs r7, #1
    cmp r7, #0
    bge .L080A1B6C
    ldr r0, .L080A1C0C @ =0x00020112
    str r0, [sp]
    mov r1, sp
    movs r0, #2
    strb r0, [r1, #6]
    mov r0, sp
    movs r1, #5
    bl WriteSaveBlockInfo
    add sp, #0x60
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1BFC: .4byte 0x01000012
.L080A1C00: .4byte 0x01000005
.L080A1C04: .4byte 0x0840F438
.L080A1C08: .4byte 0x000007D4
.L080A1C0C: .4byte 0x00020112
    func_end func_080A1AC8

    thumb_func_start func_080A1C10
func_080A1C10: @ 0x080A1C10
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    movs r0, #5
    bl GetSaveReadAddr
    ldr r2, .L080A1C38 @ =0x03005E70
    movs r1, #0xc8
    muls r1, r4, r1
    adds r0, r0, r1
    ldr r3, [r2]
    adds r1, r5, #0
    movs r2, #0xc8
    bl _call_via_r3
    ldrb r0, [r5]
    cmp r0, #0
    beq .L080A1C3C
    movs r0, #1
    b .L080A1C3E
    .align 2, 0
.L080A1C38: .4byte 0x03005E70
.L080A1C3C:
    movs r0, #0
.L080A1C3E:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_080A1C10

    thumb_func_start func_080A1C44
func_080A1C44: @ 0x080A1C44
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    movs r0, #5
    bl GetSaveReadAddr
    ldr r2, .L080A1C78 @ =0x03005E70
    movs r1, #0xc8
    muls r1, r4, r1
    adds r0, r0, r1
    ldr r4, .L080A1C7C @ =0x0203ECC8
    ldr r3, [r2]
    adds r1, r4, #0
    movs r2, #0xc8
    bl _call_via_r3
    ldrb r0, [r4]
    cmp r0, #0
    beq .L080A1C80
    adds r0, r4, #0
    adds r1, r5, #0
    bl func_0803D948
    movs r0, #1
    b .L080A1C82
    .align 2, 0
.L080A1C78: .4byte 0x03005E70
.L080A1C7C: .4byte 0x0203ECC8
.L080A1C80:
    movs r0, #0
.L080A1C82:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_080A1C44

    thumb_func_start func_080A1C88
func_080A1C88: @ 0x080A1C88
    push {r4, r5, lr}
    sub sp, #0x10
    adds r4, r0, #0
    adds r5, r1, #0
    movs r0, #5
    bl GetSaveWriteAddr
    adds r1, r0, #0
    movs r0, #0xc8
    muls r0, r4, r0
    adds r1, r1, r0
    adds r0, r5, #0
    movs r2, #0xa
    bl WriteAndVerifySramFast
    ldr r0, .L080A1CC0 @ =0x00020112
    str r0, [sp]
    mov r1, sp
    movs r0, #2
    strb r0, [r1, #6]
    mov r0, sp
    movs r1, #5
    bl WriteSaveBlockInfo
    add sp, #0x10
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1CC0: .4byte 0x00020112
    func_end func_080A1C88

    thumb_func_start func_080A1CC4
func_080A1CC4: @ 0x080A1CC4
    push {r4, r5, r6, lr}
    sub sp, #0x14
    adds r6, r0, #0
    movs r0, #5
    bl GetSaveWriteAddr
    adds r4, r0, #0
    add r0, sp, #0x10
    movs r1, #0
    strh r1, [r0]
    ldr r5, .L080A1D0C @ =0x0203ECC8
    ldr r2, .L080A1D10 @ =0x01000064
    adds r1, r5, #0
    bl CpuSet
    movs r0, #0xc8
    muls r0, r6, r0
    adds r4, r4, r0
    adds r0, r5, #0
    adds r1, r4, #0
    movs r2, #0xc8
    bl WriteAndVerifySramFast
    ldr r0, .L080A1D14 @ =0x00020112
    str r0, [sp]
    mov r1, sp
    movs r0, #2
    strb r0, [r1, #6]
    mov r0, sp
    movs r1, #5
    bl WriteSaveBlockInfo
    add sp, #0x14
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1D0C: .4byte 0x0203ECC8
.L080A1D10: .4byte 0x01000064
.L080A1D14: .4byte 0x00020112
    func_end func_080A1CC4

    thumb_func_start func_080A1D18
func_080A1D18: @ 0x080A1D18
    push {r4, r5, r6, lr}
    mov r6, sb
    mov r5, r8
    push {r5, r6}
    sub sp, #0x10
    adds r6, r0, #0
    mov sb, r1
    movs r0, #5
    bl GetSaveReadAddr
    adds r4, r0, #0
    movs r0, #5
    bl GetSaveWriteAddr
    adds r5, r0, #0
    ldr r1, .L080A1D84 @ =0x03005E70
    movs r0, #0xc8
    mov r8, r0
    mov r0, r8
    muls r0, r6, r0
    adds r4, r4, r0
    ldr r6, .L080A1D88 @ =0x0203ECC8
    ldr r3, [r1]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #0xc8
    bl _call_via_r3
    mov r1, r8
    mov r0, sb
    muls r0, r1, r0
    adds r5, r5, r0
    adds r0, r6, #0
    adds r1, r5, #0
    movs r2, #0xc8
    bl WriteAndVerifySramFast
    ldr r0, .L080A1D8C @ =0x00020112
    str r0, [sp]
    mov r1, sp
    movs r0, #2
    strb r0, [r1, #6]
    mov r0, sp
    movs r1, #5
    bl WriteSaveBlockInfo
    add sp, #0x10
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1D84: .4byte 0x03005E70
.L080A1D88: .4byte 0x0203ECC8
.L080A1D8C: .4byte 0x00020112
    func_end func_080A1D18

    thumb_func_start func_080A1D90
func_080A1D90: @ 0x080A1D90
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    mov r8, r0
    mov sl, r1
    movs r0, #5
    bl GetSaveReadAddr
    adds r5, r0, #0
    movs r0, #5
    bl GetSaveWriteAddr
    adds r6, r0, #0
    ldr r0, .L080A1E1C @ =0x03005E70
    mov sb, r0
    movs r4, #0xc8
    mov r7, r8
    muls r7, r4, r7
    adds r0, r5, r7
    mov r1, sb
    ldr r3, [r1]
    ldr r1, .L080A1E20 @ =0x0203ECC8
    movs r2, #0xc8
    bl _call_via_r3
    mov r0, sl
    muls r0, r4, r0
    adds r4, r0, #0
    adds r5, r5, r4
    ldr r1, .L080A1E24 @ =0x0203ED90
    mov r8, r1
    mov r0, sb
    ldr r3, [r0]
    adds r0, r5, #0
    movs r2, #0xc8
    bl _call_via_r3
    adds r4, r6, r4
    ldr r0, .L080A1E20 @ =0x0203ECC8
    adds r1, r4, #0
    movs r2, #0xc8
    bl WriteAndVerifySramFast
    adds r6, r6, r7
    mov r0, r8
    adds r1, r6, #0
    movs r2, #0xc8
    bl WriteAndVerifySramFast
    ldr r0, .L080A1E28 @ =0x00020112
    str r0, [sp]
    mov r1, sp
    movs r0, #2
    strb r0, [r1, #6]
    mov r0, sp
    movs r1, #5
    bl WriteSaveBlockInfo
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1E1C: .4byte 0x03005E70
.L080A1E20: .4byte 0x0203ECC8
.L080A1E24: .4byte 0x0203ED90
.L080A1E28: .4byte 0x00020112
    func_end func_080A1D90

    thumb_func_start func_080A1E2C
func_080A1E2C: @ 0x080A1E2C
    push {r4, r5, r6, lr}
    mov r6, r8
    push {r6}
    sub sp, #0x10
    adds r4, r0, #0
    mov r8, r1
    adds r6, r2, #0
    movs r0, #5
    bl GetSaveWriteAddr
    adds r5, r0, #0
    movs r0, #0xc8
    muls r4, r0, r4
    adds r1, r5, r4
    adds r0, r6, #0
    movs r2, #0xa
    bl WriteAndVerifySramFast
    adds r4, #0x14
    adds r5, r5, r4
    mov r4, r8
    movs r6, #4
.L080A1E58:
    adds r0, r4, #0
    adds r1, r5, #0
    bl func_080A0A60
    adds r5, #0x24
    adds r4, #0x48
    subs r6, #1
    cmp r6, #0
    bge .L080A1E58
    ldr r0, .L080A1E88 @ =0x00020112
    str r0, [sp]
    mov r1, sp
    movs r0, #2
    strb r0, [r1, #6]
    mov r0, sp
    movs r1, #5
    bl WriteSaveBlockInfo
    add sp, #0x10
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1E88: .4byte 0x00020112
    func_end func_080A1E2C

    thumb_func_start func_080A1E8C
func_080A1E8C: @ 0x080A1E8C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    mov r8, r0
    adds r6, r1, #0
    adds r5, r2, #0
    movs r0, #5
    bl GetSaveReadAddr
    adds r7, r0, #0
    ldr r1, .L080A1EE0 @ =0x03005E70
    movs r0, #0xc8
    mov r4, r8
    muls r4, r0, r4
    adds r0, r7, r4
    ldr r3, [r1]
    adds r1, r5, #0
    movs r2, #0xa
    bl _call_via_r3
    adds r4, #0x14
    adds r4, r7, r4
    movs r5, #4
.L080A1EBA:
    adds r0, r4, #0
    adds r1, r6, #0
    bl func_080A0E9C
    adds r6, #0x48
    adds r4, #0x24
    subs r5, #1
    cmp r5, #0
    bge .L080A1EBA
    movs r0, #0xc8
    mov r1, r8
    muls r1, r0, r1
    adds r0, r1, #0
    adds r0, r7, r0
    ldrb r0, [r0]
    cmp r0, #0
    beq .L080A1EE4
    movs r0, #1
    b .L080A1EE6
    .align 2, 0
.L080A1EE0: .4byte 0x03005E70
.L080A1EE4:
    movs r0, #0
.L080A1EE6:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_080A1E8C

    thumb_func_start func_080A1EF0
func_080A1EF0: @ 0x080A1EF0
    push {r4, lr}
    sub sp, #0x10
    adds r4, r0, #0
    movs r0, #5
    bl GetSaveWriteAddr
    adds r1, r0, #0
    ldr r0, .L080A1F24 @ =0x000007D4
    adds r1, r1, r0
    adds r0, r4, #0
    movs r2, #0xa0
    bl WriteAndVerifySramFast
    ldr r0, .L080A1F28 @ =0x00020112
    str r0, [sp]
    mov r1, sp
    movs r0, #2
    strb r0, [r1, #6]
    mov r0, sp
    movs r1, #5
    bl WriteSaveBlockInfo
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1F24: .4byte 0x000007D4
.L080A1F28: .4byte 0x00020112
    func_end func_080A1EF0

    thumb_func_start func_080A1F2C
func_080A1F2C: @ 0x080A1F2C
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #5
    bl GetSaveReadAddr
    ldr r1, .L080A1F4C @ =0x03005E70
    ldr r2, .L080A1F50 @ =0x000007D4
    adds r0, r0, r2
    ldr r3, [r1]
    adds r1, r4, #0
    movs r2, #0xa0
    bl _call_via_r3
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1F4C: .4byte 0x03005E70
.L080A1F50: .4byte 0x000007D4
    func_end func_080A1F2C

    thumb_func_start func_080A1F54
func_080A1F54: @ 0x080A1F54
    push {r4, lr}
    sub sp, #0x10
    adds r4, r0, #0
    movs r0, #5
    bl GetSaveWriteAddr
    adds r1, r0, #0
    movs r0, #0xfa
    lsls r0, r0, #3
    adds r1, r1, r0
    adds r0, r4, #0
    movs r2, #2
    bl WriteAndVerifySramFast
    ldr r0, .L080A1F8C @ =0x00020112
    str r0, [sp]
    mov r1, sp
    movs r0, #2
    strb r0, [r1, #6]
    mov r0, sp
    movs r1, #5
    bl WriteSaveBlockInfo
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1F8C: .4byte 0x00020112
    func_end func_080A1F54

    thumb_func_start func_080A1F90
func_080A1F90: @ 0x080A1F90
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #5
    bl GetSaveReadAddr
    ldr r1, .L080A1FB4 @ =0x03005E70
    movs r2, #0xfa
    lsls r2, r2, #3
    adds r0, r0, r2
    ldr r3, [r1]
    adds r1, r4, #0
    movs r2, #2
    bl _call_via_r3
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A1FB4: .4byte 0x03005E70
    func_end func_080A1F90

    thumb_func_start func_080A1FB8
func_080A1FB8: @ 0x080A1FB8
    push {r4, lr}
    sub sp, #0xc
    movs r0, #5
    bl func_080A1AB4
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080A1FCE
    b .L080A1FE6
.L080A1FCA:
    movs r0, #1
    b .L080A1FE8
.L080A1FCE:
    movs r4, #0
.L080A1FD0:
    adds r0, r4, #0
    mov r1, sp
    bl func_080A1C44
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #1
    beq .L080A1FCA
    adds r4, #1
    cmp r4, #9
    ble .L080A1FD0
.L080A1FE6:
    movs r0, #0
.L080A1FE8:
    add sp, #0xc
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A1FB8

    thumb_func_start func_080A1FF0
func_080A1FF0: @ 0x080A1FF0
    push {r4, r5, lr}
    adds r4, r0, #0
    movs r2, #0
    ldr r0, .L080A2040 @ =gBmMapTerrain
    ldr r0, [r0]
    lsls r1, r1, #2
    adds r1, r1, r0
    ldr r0, [r1]
    adds r5, r0, r4
    ldrb r3, [r5]
    ldr r0, [r1, #4]
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, r3
    bne .L080A2010
    movs r2, #1
.L080A2010:
    lsls r2, r2, #1
    subs r0, r1, #4
    ldr r0, [r0]
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, r3
    bne .L080A2020
    adds r2, #1
.L080A2020:
    lsls r2, r2, #1
    ldrb r0, [r5, #1]
    cmp r0, r3
    bne .L080A202A
    adds r2, #1
.L080A202A:
    lsls r2, r2, #1
    subs r0, r5, #1
    ldrb r0, [r0]
    cmp r0, r3
    bne .L080A2036
    adds r2, #1
.L080A2036:
    adds r0, r2, #0
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L080A2040: .4byte gBmMapTerrain
    func_end func_080A1FF0

    thumb_func_start func_080A2044
func_080A2044: @ 0x080A2044
    cmp r0, #0x36
    beq .L080A2056
    cmp r0, #0x36
    bgt .L080A2052
    cmp r0, #0
    beq .L080A2056
    b .L080A2058
.L080A2052:
    cmp r0, #0x3d
    bne .L080A2058
.L080A2056:
    movs r0, #0x15
.L080A2058:
    bx lr
    func_end func_080A2044

    thumb_func_start func_080A205C
func_080A205C: @ 0x080A205C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    movs r4, #0
    ldr r0, .L080A20EC @ =gBmMapTerrain
    mov r8, r0
    ldr r0, [r0]
    lsls r5, r1, #2
    adds r0, r5, r0
    ldr r0, [r0]
    adds r0, r0, r6
    ldrb r0, [r0]
    bl func_080A2044
    adds r7, r0, #0
    mov r1, r8
    ldr r0, [r1]
    adds r0, r5, r0
    ldr r0, [r0, #4]
    adds r0, r0, r6
    ldrb r0, [r0]
    bl func_080A2044
    cmp r0, r7
    bne .L080A2092
    movs r4, #1
.L080A2092:
    lsls r4, r4, #1
    mov r2, r8
    ldr r0, [r2]
    adds r0, r5, r0
    subs r0, #4
    ldr r0, [r0]
    adds r0, r0, r6
    ldrb r0, [r0]
    bl func_080A2044
    cmp r0, r7
    bne .L080A20AC
    adds r4, #1
.L080A20AC:
    lsls r4, r4, #1
    mov r1, r8
    ldr r0, [r1]
    adds r0, r5, r0
    ldr r0, [r0]
    adds r0, r6, r0
    ldrb r0, [r0, #1]
    bl func_080A2044
    cmp r0, r7
    bne .L080A20C4
    adds r4, #1
.L080A20C4:
    lsls r4, r4, #1
    mov r2, r8
    ldr r0, [r2]
    adds r0, r5, r0
    ldr r0, [r0]
    adds r0, r6, r0
    subs r0, #1
    ldrb r0, [r0]
    bl func_080A2044
    cmp r0, r7
    bne .L080A20DE
    adds r4, #1
.L080A20DE:
    adds r0, r4, #0
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .align 2, 0
.L080A20EC: .4byte gBmMapTerrain
    func_end func_080A205C

    thumb_func_start func_080A20F0
func_080A20F0: @ 0x080A20F0
    cmp r0, #0x17
    beq .L080A2106
    cmp r0, #0x17
    bgt .L080A20FE
    cmp r0, #0
    beq .L080A2106
    b .L080A2108
.L080A20FE:
    cmp r0, #0x1a
    beq .L080A2106
    cmp r0, #0x3f
    bne .L080A2108
.L080A2106:
    movs r0, #0x3c
.L080A2108:
    bx lr
    func_end func_080A20F0

    thumb_func_start func_080A210C
func_080A210C: @ 0x080A210C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    movs r4, #0
    ldr r0, .L080A219C @ =gBmMapTerrain
    mov r8, r0
    ldr r0, [r0]
    lsls r5, r1, #2
    adds r0, r5, r0
    ldr r0, [r0]
    adds r0, r0, r6
    ldrb r0, [r0]
    bl func_080A20F0
    adds r7, r0, #0
    mov r1, r8
    ldr r0, [r1]
    adds r0, r5, r0
    ldr r0, [r0, #4]
    adds r0, r0, r6
    ldrb r0, [r0]
    bl func_080A20F0
    cmp r0, r7
    bne .L080A2142
    movs r4, #1
.L080A2142:
    lsls r4, r4, #1
    mov r2, r8
    ldr r0, [r2]
    adds r0, r5, r0
    subs r0, #4
    ldr r0, [r0]
    adds r0, r0, r6
    ldrb r0, [r0]
    bl func_080A20F0
    cmp r0, r7
    bne .L080A215C
    adds r4, #1
.L080A215C:
    lsls r4, r4, #1
    mov r1, r8
    ldr r0, [r1]
    adds r0, r5, r0
    ldr r0, [r0]
    adds r0, r6, r0
    ldrb r0, [r0, #1]
    bl func_080A20F0
    cmp r0, r7
    bne .L080A2174
    adds r4, #1
.L080A2174:
    lsls r4, r4, #1
    mov r2, r8
    ldr r0, [r2]
    adds r0, r5, r0
    ldr r0, [r0]
    adds r0, r6, r0
    subs r0, #1
    ldrb r0, [r0]
    bl func_080A20F0
    cmp r0, r7
    bne .L080A218E
    adds r4, #1
.L080A218E:
    adds r0, r4, #0
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .align 2, 0
.L080A219C: .4byte gBmMapTerrain
    func_end func_080A210C

    thumb_func_start func_080A21A0
func_080A21A0: @ 0x080A21A0
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    movs r3, #0
    ldr r2, .L080A2240 @ =gBmMapTerrain
    ldr r1, [r2]
    lsls r0, r5, #2
    adds r0, r0, r1
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, #0x10
    beq .L080A21CA
    cmp r0, #0x15
    beq .L080A21CA
    cmp r0, #0x36
    beq .L080A21CA
    cmp r0, #0x16
    beq .L080A21CA
    cmp r0, #0x13
    bne .L080A21CC
.L080A21CA:
    adds r3, #1
.L080A21CC:
    lsls r3, r3, #1
    ldr r0, [r2]
    lsls r1, r5, #2
    adds r0, r1, r0
    subs r0, #4
    ldr r0, [r0]
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, #0x10
    beq .L080A21F0
    cmp r0, #0x15
    beq .L080A21F0
    cmp r0, #0x36
    beq .L080A21F0
    cmp r0, #0x16
    beq .L080A21F0
    cmp r0, #0x13
    bne .L080A21F2
.L080A21F0:
    adds r3, #1
.L080A21F2:
    lsls r3, r3, #1
    ldr r0, [r2]
    adds r0, r1, r0
    ldr r0, [r0]
    adds r0, r4, r0
    ldrb r0, [r0, #1]
    cmp r0, #0x10
    beq .L080A2212
    cmp r0, #0x15
    beq .L080A2212
    cmp r0, #0x36
    beq .L080A2212
    cmp r0, #0x16
    beq .L080A2212
    cmp r0, #0x13
    bne .L080A2214
.L080A2212:
    adds r3, #1
.L080A2214:
    lsls r3, r3, #1
    ldr r0, [r2]
    adds r0, r1, r0
    ldr r0, [r0]
    adds r0, r4, r0
    subs r0, #1
    ldrb r0, [r0]
    cmp r0, #0x10
    beq .L080A2236
    cmp r0, #0x15
    beq .L080A2236
    cmp r0, #0x36
    beq .L080A2236
    cmp r0, #0x16
    beq .L080A2236
    cmp r0, #0x13
    bne .L080A2238
.L080A2236:
    adds r3, #1
.L080A2238:
    adds r0, r3, #0
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L080A2240: .4byte gBmMapTerrain
    func_end func_080A21A0

    thumb_func_start func_080A2244
func_080A2244: @ 0x080A2244
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    ldr r0, .L080A227C @ =gBmMapTerrain
    ldr r0, [r0]
    lsls r1, r1, #2
    adds r1, r1, r0
    ldr r0, [r1]
    adds r2, r0, r4
    ldrb r3, [r2]
    subs r0, r2, #1
    ldrb r6, [r0]
    cmp r6, r3
    beq .L080A2264
    ldrb r5, [r2, #1]
    cmp r5, r3
    bne .L080A229E
.L080A2264:
    subs r0, r1, #4
    ldr r0, [r0]
    adds r0, r0, r4
    ldrb r2, [r0]
    cmp r2, #0x15
    beq .L080A2278
    cmp r2, #0x36
    beq .L080A2278
    cmp r2, #0x16
    bne .L080A2280
.L080A2278:
    movs r0, #4
    b .L080A2364
    .align 2, 0
.L080A227C: .4byte gBmMapTerrain
.L080A2280:
    ldr r0, [r1, #4]
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, #0x15
    beq .L080A2292
    cmp r0, #0x36
    beq .L080A2292
    cmp r0, #0x16
    bne .L080A2296
.L080A2292:
    movs r0, #0
    b .L080A2364
.L080A2296:
    cmp r2, #0xf
    bne .L080A2362
    movs r0, #0xc
    b .L080A2364
.L080A229E:
    subs r0, r1, #4
    ldr r0, [r0]
    adds r2, r0, r4
    ldrb r0, [r2]
    cmp r0, r3
    beq .L080A22B4
    ldr r0, [r1, #4]
    adds r1, r0, r4
    ldrb r0, [r1]
    cmp r0, r3
    bne .L080A22E4
.L080A22B4:
    adds r0, r5, #0
    cmp r0, #0x15
    beq .L080A22C2
    cmp r0, #0x36
    beq .L080A22C2
    cmp r0, #0x16
    bne .L080A22C6
.L080A22C2:
    movs r0, #2
    b .L080A2364
.L080A22C6:
    adds r1, r6, #0
    cmp r1, #0x15
    beq .L080A22D4
    cmp r1, #0x36
    beq .L080A22D4
    cmp r1, #0x16
    bne .L080A22D8
.L080A22D4:
    movs r0, #6
    b .L080A2364
.L080A22D8:
    cmp r0, #0xf
    bne .L080A22E0
    movs r0, #0xd
    b .L080A2364
.L080A22E0:
    movs r0, #9
    b .L080A2364
.L080A22E4:
    subs r0, r1, #1
    ldrb r5, [r0]
    cmp r5, r3
    beq .L080A22F2
    ldrb r4, [r2, #1]
    cmp r4, r3
    bne .L080A2324
.L080A22F2:
    subs r0, r2, #1
    ldrb r2, [r0]
    cmp r2, #0x15
    beq .L080A2302
    cmp r2, #0x36
    beq .L080A2302
    cmp r2, #0x16
    bne .L080A2306
.L080A2302:
    movs r0, #5
    b .L080A2364
.L080A2306:
    ldrb r0, [r1, #1]
    cmp r0, #0x15
    beq .L080A2314
    cmp r0, #0x36
    beq .L080A2314
    cmp r0, #0x16
    bne .L080A2318
.L080A2314:
    movs r0, #1
    b .L080A2364
.L080A2318:
    cmp r2, #0xf
    bne .L080A2320
    movs r0, #0xe
    b .L080A2364
.L080A2320:
    movs r0, #0xa
    b .L080A2364
.L080A2324:
    ldrb r1, [r1, #1]
    cmp r1, r3
    beq .L080A2332
    subs r0, r2, #1
    ldrb r0, [r0]
    cmp r0, r3
    bne .L080A2362
.L080A2332:
    adds r1, r4, #0
    cmp r1, #0x15
    beq .L080A2340
    cmp r1, #0x36
    beq .L080A2340
    cmp r1, #0x16
    bne .L080A2344
.L080A2340:
    movs r0, #3
    b .L080A2364
.L080A2344:
    adds r0, r5, #0
    cmp r0, #0x15
    beq .L080A2352
    cmp r0, #0x36
    beq .L080A2352
    cmp r0, #0x16
    bne .L080A2356
.L080A2352:
    movs r0, #7
    b .L080A2364
.L080A2356:
    cmp r1, #0xf
    bne .L080A235E
    movs r0, #0xf
    b .L080A2364
.L080A235E:
    movs r0, #0xb
    b .L080A2364
.L080A2362:
    movs r0, #8
.L080A2364:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_080A2244

    thumb_func_start func_080A236C
func_080A236C: @ 0x080A236C
    adds r2, r0, #0
    ldr r0, .L080A23A4 @ =gBmMapTerrain
    ldr r0, [r0]
    lsls r1, r1, #2
    adds r1, r1, r0
    subs r0, r1, #4
    ldr r0, [r0]
    adds r0, r0, r2
    ldrb r0, [r0]
    cmp r0, #0x2d
    beq .L080A239E
    ldr r0, [r1, #4]
    adds r0, r0, r2
    ldrb r0, [r0]
    cmp r0, #0x2d
    beq .L080A239E
    ldr r0, [r1]
    adds r1, r2, r0
    subs r0, r1, #1
    ldrb r0, [r0]
    cmp r0, #0x2d
    beq .L080A239E
    ldrb r1, [r1, #1]
    cmp r1, #0x2d
    bne .L080A23A8
.L080A239E:
    movs r0, #0x12
    b .L080A23AA
    .align 2, 0
.L080A23A4: .4byte gBmMapTerrain
.L080A23A8:
    movs r0, #0x11
.L080A23AA:
    bx lr
    func_end func_080A236C

    thumb_func_start func_080A23AC
func_080A23AC: @ 0x080A23AC
    ldr r2, .L080A23C4 @ =gBmMapTerrain
    ldr r2, [r2]
    lsls r1, r1, #2
    adds r1, r1, r2
    ldr r1, [r1]
    adds r0, r0, r1
    ldrb r1, [r0, #1]
    cmp r1, #0x1e
    bne .L080A23C8
    movs r0, #0x16
    b .L080A23D6
    .align 2, 0
.L080A23C4: .4byte gBmMapTerrain
.L080A23C8:
    subs r0, #1
    ldrb r0, [r0]
    cmp r0, #0x1e
    beq .L080A23D4
    movs r0, #7
    b .L080A23D6
.L080A23D4:
    movs r0, #0x17
.L080A23D6:
    bx lr
    func_end func_080A23AC

    thumb_func_start func_080A23D8
func_080A23D8: @ 0x080A23D8
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    ldr r7, .L080A2420 @ =gBmMapTerrain
    ldr r0, [r7]
    lsls r6, r1, #2
    adds r2, r6, r0
    ldr r0, [r2]
    adds r0, r4, r0
    ldrb r1, [r0, #1]
    cmp r1, #0x13
    beq .L080A241C
    subs r0, #1
    ldrb r3, [r0]
    cmp r3, #0x13
    beq .L080A241C
    ldr r0, [r2, #4]
    adds r0, r0, r4
    ldrb r5, [r0]
    cmp r5, #0x13
    beq .L080A242C
    subs r0, r2, #4
    ldr r0, [r0]
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, #0x13
    beq .L080A242C
    cmp r1, #0x10
    beq .L080A242C
    cmp r3, #0x10
    beq .L080A242C
    cmp r5, #0x10
    beq .L080A241C
    cmp r0, #0x10
    bne .L080A2424
.L080A241C:
    movs r0, #0x10
    b .L080A244C
    .align 2, 0
.L080A2420: .4byte gBmMapTerrain
.L080A2424:
    cmp r1, #0x16
    beq .L080A242C
    cmp r3, #0x16
    bne .L080A2430
.L080A242C:
    movs r0, #0x18
    b .L080A244C
.L080A2430:
    ldr r0, [r7]
    adds r1, r6, r0
    ldr r0, [r1, #4]
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, #0x16
    beq .L080A244A
    subs r0, r1, #4
    ldr r0, [r0]
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, #0x16
    bne .L080A244C
.L080A244A:
    movs r0, #0x10
.L080A244C:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_080A23D8

    thumb_func_start func_080A2454
func_080A2454: @ 0x080A2454
    push {lr}
    adds r2, r0, #0
    adds r3, r1, #0
    ldr r0, .L080A2478 @ =gBmMapTerrain
    ldr r1, [r0]
    lsls r0, r3, #2
    adds r0, r0, r1
    ldr r0, [r0]
    adds r0, r0, r2
    ldrb r0, [r0]
    cmp r0, #0x40
    bls .L080A246E
    b .L080A263A
.L080A246E:
    lsls r0, r0, #2
    ldr r1, .L080A247C @ =.L080A2480
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L080A2478: .4byte gBmMapTerrain
.L080A247C: .4byte .L080A2480
.L080A2480: @ jump table
    .4byte .L080A263A @ case 0
    .4byte .L080A2584 @ case 1
    .4byte .L080A2588 @ case 2
    .4byte .L080A2594 @ case 3
    .4byte .L080A2594 @ case 4
    .4byte .L080A2594 @ case 5
    .4byte .L080A2598 @ case 6
    .4byte .L080A2598 @ case 7
    .4byte .L080A259C @ case 8
    .4byte .L080A263A @ case 9
    .4byte .L080A25A0 @ case 10
    .4byte .L080A25A4 @ case 11
    .4byte .L080A25A8 @ case 12
    .4byte .L080A25AC @ case 13
    .4byte .L080A25B0 @ case 14
    .4byte .L080A25B0 @ case 15
    .4byte .L080A25B4 @ case 16
    .4byte .L080A25C0 @ case 17
    .4byte .L080A25C4 @ case 18
    .4byte .L080A25C8 @ case 19
    .4byte .L080A263A @ case 20
    .4byte .L080A25DE @ case 21
    .4byte .L080A25DE @ case 22
    .4byte .L080A25EA @ case 23
    .4byte .L080A25EA @ case 24
    .4byte .L080A262A @ case 25
    .4byte .L080A262A @ case 26
    .4byte .L080A262A @ case 27
    .4byte .L080A262A @ case 28
    .4byte .L080A25EE @ case 29
    .4byte .L080A25F2 @ case 30
    .4byte .L080A25FC @ case 31
    .4byte .L080A2600 @ case 32
    .4byte .L080A2600 @ case 33
    .4byte .L080A262A @ case 34
    .4byte .L080A263A @ case 35
    .4byte .L080A263A @ case 36
    .4byte .L080A2604 @ case 37
    .4byte .L080A260C @ case 38
    .4byte .L080A2618 @ case 39
    .4byte .L080A2618 @ case 40
    .4byte .L080A2618 @ case 41
    .4byte .L080A261C @ case 42
    .4byte .L080A262A @ case 43
    .4byte .L080A262A @ case 44
    .4byte .L080A2620 @ case 45
    .4byte .L080A262A @ case 46
    .4byte .L080A25DE @ case 47
    .4byte .L080A263A @ case 48
    .4byte .L080A2636 @ case 49
    .4byte .L080A263A @ case 50
    .4byte .L080A25A8 @ case 51
    .4byte .L080A25C8 @ case 52
    .4byte .L080A25DE @ case 53
    .4byte .L080A25DE @ case 54
    .4byte .L080A25A4 @ case 55
    .4byte .L080A2594 @ case 56
    .4byte .L080A262A @ case 57
    .4byte .L080A260C @ case 58
    .4byte .L080A2608 @ case 59
    .4byte .L080A25D2 @ case 60
    .4byte .L080A262A @ case 61
    .4byte .L080A25EA @ case 62
    .4byte .L080A262A @ case 63
    .4byte .L080A262A @ case 64
.L080A2584:
    movs r0, #1
    b .L080A263C
.L080A2588:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A1FF0
    adds r0, #0x40
    b .L080A263C
.L080A2594:
    movs r0, #2
    b .L080A263C
.L080A2598:
    movs r0, #3
    b .L080A263C
.L080A259C:
    movs r0, #4
    b .L080A263C
.L080A25A0:
    movs r0, #5
    b .L080A263C
.L080A25A4:
    movs r0, #6
    b .L080A263C
.L080A25A8:
    movs r0, #8
    b .L080A263C
.L080A25AC:
    movs r0, #9
    b .L080A263C
.L080A25B0:
    movs r0, #0xa
    b .L080A263C
.L080A25B4:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A21A0
    adds r0, #0x60
    b .L080A263C
.L080A25C0:
    movs r0, #0xb
    b .L080A263C
.L080A25C4:
    movs r0, #0x14
    b .L080A263C
.L080A25C8:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A23D8
    b .L080A263C
.L080A25D2:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A210C
    adds r0, #0x30
    b .L080A263C
.L080A25DE:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A205C
    adds r0, #0x30
    b .L080A263C
.L080A25EA:
    movs r0, #0xc
    b .L080A263C
.L080A25EE:
    movs r0, #0xd
    b .L080A263C
.L080A25F2:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A23AC
    b .L080A263C
.L080A25FC:
    movs r0, #0xe
    b .L080A263C
.L080A2600:
    movs r0, #0xf
    b .L080A263C
.L080A2604:
    movs r0, #0x1a
    b .L080A263C
.L080A2608:
    movs r0, #0x1b
    b .L080A263C
.L080A260C:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A2244
    adds r0, #0x50
    b .L080A263C
.L080A2618:
    movs r0, #0x13
    b .L080A263C
.L080A261C:
    movs r0, #0x3a
    b .L080A263C
.L080A2620:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A236C
    b .L080A263C
.L080A262A:
    adds r0, r2, #0
    adds r1, r3, #0
    bl func_080A1FF0
    adds r0, #0x20
    b .L080A263C
.L080A2636:
    movs r0, #0x19
    b .L080A263C
.L080A263A:
    movs r0, #0
.L080A263C:
    pop {r1}
    bx r1
    func_end func_080A2454

    thumb_func_start func_080A2640
func_080A2640: @ 0x080A2640
    push {lr}
    bl func_080A2454
    lsls r0, r0, #5
    ldr r1, .L080A2650 @ =gBuf
    adds r0, r0, r1
    pop {r1}
    bx r1
    .align 2, 0
.L080A2650: .4byte gBuf
    func_end func_080A2640

    thumb_func_start func_080A2654
func_080A2654: @ 0x080A2654
    push {r4, r5, lr}
    sub sp, #4
    adds r5, r0, #0
    adds r4, r1, #0
    ldr r1, .L080A2688 @ =0x0840F950
    mov r0, sp
    movs r2, #3
    bl memcpy
    ldr r0, .L080A268C @ =gBmMapUnit
    ldr r0, [r0]
    lsls r4, r4, #2
    adds r4, r4, r0
    ldr r0, [r4]
    adds r0, r0, r5
    ldrb r0, [r0]
    cmp r0, #0
    beq .L080A2694
    asrs r0, r0, #6
    add r0, sp
    ldrb r0, [r0]
    lsls r0, r0, #5
    ldr r1, .L080A2690 @ =gBuf
    adds r0, r0, r1
    b .L080A2696
    .align 2, 0
.L080A2688: .4byte 0x0840F950
.L080A268C: .4byte gBmMapUnit
.L080A2690: .4byte gBuf
.L080A2694:
    ldr r0, .L080A26A0 @ =gBuf
.L080A2696:
    add sp, #4
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L080A26A0: .4byte gBuf
    func_end func_080A2654

    thumb_func_start func_080A26A4
func_080A26A4: @ 0x080A26A4
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    adds r4, r0, #0
    str r1, [sp]
    cmp r4, #0
    bne .L080A26BA
    ldr r4, .L080A26CC @ =0x06000020
.L080A26BA:
    lsls r0, r4, #0xf
    lsrs r7, r0, #0x14
    ldr r0, [sp]
    cmp r0, #0
    bge .L080A26C8
    movs r1, #3
    str r1, [sp]
.L080A26C8:
    movs r2, #0
    b .L080A289E
    .align 2, 0
.L080A26CC: .4byte 0x06000020
.L080A26D0:
    movs r6, #0
    movs r2, #0
    ldrsh r0, [r1, r2]
    mov r3, r8
    adds r3, #2
    str r3, [sp, #0xc]
    cmp r6, r0
    blt .L080A26E2
    b .L080A289C
.L080A26E2:
    movs r0, #1
    add r0, r8
    mov sb, r0
    mov r1, r8
    lsrs r0, r1, #0x1f
    add r0, r8
    asrs r0, r0, #1
    lsls r0, r0, #5
    str r0, [sp, #4]
    movs r2, #1
    mov sl, r2
.L080A26F8:
    adds r0, r6, #0
    mov r1, r8
    bl func_080A2640
    adds r5, r0, #0
    mov r0, sl
    mov r1, r8
    bl func_080A2640
    adds r1, r0, #0
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    adds r5, #4
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    adds r1, #4
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    adds r5, #4
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    adds r1, #4
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r5, #4]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r1, #4]
    strh r0, [r4]
    adds r4, #2
    adds r0, r6, #0
    mov r1, sb
    bl func_080A2640
    adds r5, r0, #0
    mov r0, sl
    mov r1, sb
    bl func_080A2640
    adds r1, r0, #0
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    adds r5, #4
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    adds r1, #4
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    adds r5, #4
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    adds r1, #4
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r5, #4]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r1, #4]
    strh r0, [r4]
    adds r4, #2
    ldr r0, .L080A28BC @ =gBg1Tm
    asrs r2, r6, #0x1f
    subs r1, r6, r2
    asrs r1, r1, #1
    ldr r3, [sp, #4]
    adds r1, r3, r1
    lsls r1, r1, #1
    adds r1, r1, r0
    ldr r3, [sp]
    lsls r0, r3, #0xc
    adds r0, r7, r0
    strh r0, [r1]
    adds r7, #1
    ldr r0, .L080A28C0 @ =gBmMapUnit
    ldr r1, [r0]
    mov r3, r8
    lsls r0, r3, #2
    adds r3, r0, r1
    ldr r0, [r3]
    adds r1, r0, r6
    ldrb r0, [r1]
    str r2, [sp, #8]
    cmp r0, #0
    bne .L080A27D6
    ldrb r0, [r1, #1]
    cmp r0, #0
    bne .L080A27D6
    ldr r0, [r3, #4]
    adds r1, r0, r6
    ldrb r0, [r1]
    cmp r0, #0
    bne .L080A27D6
    ldrb r0, [r1, #1]
    cmp r0, #0
    beq .L080A288A
.L080A27D6:
    adds r0, r6, #0
    mov r1, r8
    bl func_080A2654
    adds r5, r0, #0
    mov r0, sl
    mov r1, r8
    bl func_080A2654
    adds r1, r0, #0
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    adds r5, #4
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    adds r1, #4
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    adds r5, #4
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    adds r1, #4
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r5, #4]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r1, #4]
    strh r0, [r4]
    adds r4, #2
    adds r0, r6, #0
    mov r1, sb
    bl func_080A2654
    adds r5, r0, #0
    mov r0, sl
    mov r1, sb
    bl func_080A2654
    adds r1, r0, #0
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    adds r5, #4
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    adds r1, #4
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    adds r5, #4
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    adds r1, #4
    ldrh r0, [r5]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r1]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r5, #4]
    strh r0, [r4]
    adds r4, #2
    ldrh r0, [r1, #4]
    strh r0, [r4]
    adds r4, #2
    ldr r0, .L080A28C4 @ =gBg0Tm
    ldr r2, [sp, #8]
    subs r1, r6, r2
    asrs r1, r1, #1
    ldr r3, [sp, #4]
    adds r1, r3, r1
    lsls r1, r1, #1
    adds r1, r1, r0
    ldr r0, [sp]
    adds r0, #1
    lsls r0, r0, #0xc
    adds r0, r7, r0
    strh r0, [r1]
    adds r7, #1
.L080A288A:
    movs r0, #2
    add sl, r0
    adds r6, #2
    ldr r0, .L080A28C8 @ =gBmMapSize
    movs r1, #0
    ldrsh r0, [r0, r1]
    cmp r6, r0
    bge .L080A289C
    b .L080A26F8
.L080A289C:
    ldr r2, [sp, #0xc]
.L080A289E:
    mov r8, r2
    ldr r1, .L080A28C8 @ =gBmMapSize
    movs r3, #2
    ldrsh r0, [r1, r3]
    cmp r8, r0
    bge .L080A28AC
    b .L080A26D0
.L080A28AC:
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A28BC: .4byte gBg1Tm
.L080A28C0: .4byte gBmMapUnit
.L080A28C4: .4byte gBg0Tm
.L080A28C8: .4byte gBmMapSize
    func_end func_080A26A4

    thumb_func_start func_080A28CC
func_080A28CC: @ 0x080A28CC
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080A2908 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A28E4
    movs r0, #0xe6
    lsls r0, r0, #2
    bl m4aSongNumStart
.L080A28E4:
    adds r0, r4, #0
    bl func_080A3148
    movs r4, #1
    rsbs r4, r4, #0
    adds r0, r4, #0
    bl func_080A2E6C
    movs r0, #0
    adds r1, r4, #0
    bl func_080A26A4
    movs r0, #3
    bl EnableBgSync
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A2908: .4byte gPlaySt
    func_end func_080A28CC

    thumb_func_start func_080A290C
func_080A290C: @ 0x080A290C
    ldr r0, .L080A2938 @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r1, r0, #0x10
    ldr r3, .L080A293C @ =0x02000508
    cmp r1, #0xa0
    bls .L080A2924
    ldr r0, .L080A2940 @ =0x02000500
    ldr r0, [r0]
    str r0, [r3]
    movs r1, #0
.L080A2924:
    ldr r2, .L080A2944 @ =0x04000040
    ldr r0, [r3]
    lsls r1, r1, #2
    adds r1, r1, r0
    ldrh r3, [r1]
    lsls r0, r3, #8
    ldrh r1, [r1, #2]
    adds r0, r1, r0
    strh r0, [r2]
    bx lr
    .align 2, 0
.L080A2938: .4byte 0x04000006
.L080A293C: .4byte 0x02000508
.L080A2940: .4byte 0x02000500
.L080A2944: .4byte 0x04000040
    func_end func_080A290C

    thumb_func_start func_080A2948
func_080A2948: @ 0x080A2948
    ldr r2, .L080A2958 @ =0x02000500
    ldr r3, [r2]
    ldr r1, .L080A295C @ =0x02000504
    ldr r0, [r1]
    str r0, [r2]
    str r3, [r1]
    bx lr
    .align 2, 0
.L080A2958: .4byte 0x02000500
.L080A295C: .4byte 0x02000504
    func_end func_080A2948

    thumb_func_start func_080A2960
func_080A2960: @ 0x080A2960
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    ldr r1, .L080A2A60 @ =0x02000500
    ldr r2, .L080A2A64 @ =0x02000280
    str r2, [r1]
    ldr r3, .L080A2A68 @ =0x02000504
    ldr r4, .L080A2A6C @ =0xFFFFFD80
    adds r1, r2, r4
    str r1, [r3]
    ldr r1, .L080A2A70 @ =0x02000508
    str r2, [r1]
    ldr r7, .L080A2A74 @ =gDispIo
    mov ip, r7
    movs r1, #0x20
    mov r8, r1
    mov r1, r8
    mov r2, ip
    ldrb r2, [r2, #1]
    orrs r1, r2
    movs r2, #0x41
    rsbs r2, r2, #0
    ands r1, r2
    movs r2, #0x7f
    ands r1, r2
    mov r3, ip
    strb r1, [r3, #1]
    movs r4, #0x34
    add r4, ip
    mov sb, r4
    movs r4, #1
    mov r7, sb
    ldrb r7, [r7]
    orrs r4, r7
    movs r1, #2
    orrs r4, r1
    movs r6, #4
    orrs r4, r6
    movs r5, #8
    orrs r4, r5
    movs r2, #0x10
    orrs r4, r2
    movs r1, #0x36
    add r1, ip
    mov sl, r1
    movs r3, #2
    rsbs r3, r3, #0
    ldrb r7, [r1]
    ands r3, r7
    movs r1, #3
    rsbs r1, r1, #0
    ands r3, r1
    orrs r3, r6
    orrs r3, r5
    orrs r3, r2
    mov r2, ip
    adds r2, #0x2d
    movs r5, #0
    movs r1, #0xf0
    strb r1, [r2]
    mov r1, ip
    adds r1, #0x31
    strb r5, [r1]
    subs r1, #5
    strb r5, [r1]
    adds r2, #3
    movs r1, #0xa0
    strb r1, [r2]
    mov r6, ip
    adds r6, #0x3c
    ldr r1, .L080A2A78 @ =0x0000FFE0
    mov r2, ip
    ldrh r2, [r2, #0x3c]
    ands r1, r2
    movs r2, #0xc
    orrs r1, r2
    ldr r2, .L080A2A7C @ =0x0000E0FF
    ands r1, r2
    movs r7, #0xf8
    lsls r7, r7, #5
    adds r2, r7, #0
    orrs r1, r2
    mov r2, ip
    strh r1, [r2, #0x3c]
    adds r2, #0x3d
    mov r1, r8
    ldrb r7, [r2]
    orrs r1, r7
    strb r1, [r2]
    movs r1, #0xc0
    ldrb r2, [r6]
    orrs r1, r2
    strb r1, [r6]
    mov r2, ip
    adds r2, #0x44
    movs r1, #0x10
    strb r1, [r2]
    mov r1, ip
    adds r1, #0x45
    strb r5, [r1]
    adds r1, #1
    strb r5, [r1]
    mov r7, r8
    orrs r4, r7
    mov r1, sb
    strb r4, [r1]
    subs r2, #0xf
    mov r1, r8
    ldrb r4, [r2]
    orrs r1, r4
    strb r1, [r2]
    orrs r3, r7
    mov r1, sl
    strb r3, [r1]
    adds r0, #0x4c
    strh r5, [r0]
    ldr r0, .L080A2A80 @ =func_080A290C
    bl SetOnHBlankA
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A2A60: .4byte 0x02000500
.L080A2A64: .4byte 0x02000280
.L080A2A68: .4byte 0x02000504
.L080A2A6C: .4byte 0xFFFFFD80
.L080A2A70: .4byte 0x02000508
.L080A2A74: .4byte gDispIo
.L080A2A78: .4byte 0x0000FFE0
.L080A2A7C: .4byte 0x0000E0FF
.L080A2A80: .4byte func_080A290C
    func_end func_080A2960

    thumb_func_start func_080A2A84
func_080A2A84: @ 0x080A2A84
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    str r0, [sp, #0x14]
    ldr r2, .L080A2C24 @ =gDispIo
    adds r1, r2, #0
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r3, [r1]
    orrs r0, r3
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x44
    movs r1, #0
    movs r4, #0x10
    strb r4, [r0]
    adds r0, #1
    strb r1, [r0]
    ldr r6, [sp, #0x14]
    adds r6, #0x4c
    movs r5, #0
    ldrsh r1, [r6, r5]
    cmp r1, #0
    bge .L080A2ABC
    adds r1, #3
.L080A2ABC:
    asrs r1, r1, #2
    adds r0, r2, #0
    adds r0, #0x46
    strb r1, [r0]
    movs r2, #0x80
    lsls r2, r2, #1
    movs r0, #0
    ldrsh r3, [r6, r0]
    str r4, [sp]
    movs r0, #5
    movs r1, #0
    bl Interpolate
    adds r7, r0, #0
    adds r1, r7, #0
    cmp r7, #0
    bge .L080A2AE0
    adds r1, r7, #3
.L080A2AE0:
    asrs r1, r1, #2
    subs r1, #0x40
    add r0, sp, #4
    ldr r3, [sp, #0x14]
    ldr r2, [r3, #0x34]
    rsbs r5, r2, #0
    strh r5, [r0]
    ldr r4, [r3, #0x38]
    rsbs r3, r4, #0
    strh r3, [r0, #2]
    strh r2, [r0, #4]
    strh r3, [r0, #6]
    strh r2, [r0, #8]
    strh r4, [r0, #0xa]
    strh r5, [r0, #0xc]
    strh r4, [r0, #0xe]
    str r6, [sp, #0x18]
    ldr r4, .L080A2C28 @ =0x02000504
    mov sl, r4
    ldr r2, .L080A2C2C @ =0x080C5A48
    movs r0, #0xff
    ands r1, r0
    adds r0, r1, #0
    adds r0, #0x40
    lsls r0, r0, #1
    adds r0, r0, r2
    mov sb, r0
    lsls r1, r1, #1
    adds r1, r1, r2
    mov r8, r1
    add r6, sp, #4
    movs r5, #3
    mov ip, r5
.L080A2B22:
    mov r0, sb
    movs r1, #0
    ldrsh r5, [r0, r1]
    movs r2, #0
    ldrsh r4, [r6, r2]
    adds r2, r5, #0
    muls r2, r4, r2
    mov r3, r8
    movs r0, #0
    ldrsh r1, [r3, r0]
    movs r0, #2
    ldrsh r3, [r6, r0]
    adds r0, r1, #0
    muls r0, r3, r0
    subs r2, r2, r0
    muls r1, r4, r1
    adds r0, r5, #0
    muls r0, r3, r0
    adds r1, r1, r0
    adds r0, r2, #0
    muls r0, r7, r0
    asrs r0, r0, #0x14
    adds r0, #0x78
    strh r0, [r6]
    adds r0, r1, #0
    muls r0, r7, r0
    asrs r0, r0, #0x14
    adds r0, #0x50
    strh r0, [r6, #2]
    adds r6, #4
    movs r1, #1
    rsbs r1, r1, #0
    add ip, r1
    mov r2, ip
    cmp r2, #0
    bge .L080A2B22
    mov r3, sl
    ldr r0, [r3]
    bl func_080133A8
    mov r4, sl
    ldr r0, [r4]
    add r1, sp, #4
    movs r5, #0
    ldrsh r1, [r1, r5]
    add r2, sp, #4
    movs r3, #2
    ldrsh r2, [r2, r3]
    add r3, sp, #4
    movs r4, #4
    ldrsh r3, [r3, r4]
    add r4, sp, #4
    movs r5, #6
    ldrsh r4, [r4, r5]
    str r4, [sp]
    bl func_080133C8
    mov r1, sl
    ldr r0, [r1]
    add r1, sp, #4
    movs r2, #4
    ldrsh r1, [r1, r2]
    add r2, sp, #4
    movs r3, #6
    ldrsh r2, [r2, r3]
    add r3, sp, #4
    movs r4, #8
    ldrsh r3, [r3, r4]
    add r4, sp, #4
    movs r5, #0xa
    ldrsh r4, [r4, r5]
    str r4, [sp]
    bl func_080133C8
    mov r1, sl
    ldr r0, [r1]
    add r1, sp, #4
    movs r2, #8
    ldrsh r1, [r1, r2]
    add r2, sp, #4
    movs r3, #0xa
    ldrsh r2, [r2, r3]
    add r3, sp, #4
    movs r4, #0xc
    ldrsh r3, [r3, r4]
    add r4, sp, #4
    movs r5, #0xe
    ldrsh r4, [r4, r5]
    str r4, [sp]
    bl func_080133C8
    mov r1, sl
    ldr r0, [r1]
    add r1, sp, #4
    movs r2, #0xc
    ldrsh r1, [r1, r2]
    add r2, sp, #4
    movs r3, #0xe
    ldrsh r2, [r2, r3]
    add r3, sp, #4
    movs r4, #0
    ldrsh r3, [r3, r4]
    add r4, sp, #4
    movs r5, #2
    ldrsh r4, [r4, r5]
    str r4, [sp]
    bl func_080133C8
    bl func_080A2948
    ldr r1, [sp, #0x18]
    ldrh r0, [r1]
    adds r0, #1
    strh r0, [r1]
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    cmp r0, #0x10
    ble .L080A2C14
    ldr r0, [sp, #0x14]
    bl Proc_Break
.L080A2C14:
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A2C24: .4byte gDispIo
.L080A2C28: .4byte 0x02000504
.L080A2C2C: .4byte gSinLut
    func_end func_080A2A84

    thumb_func_start func_080A2C30
func_080A2C30: @ 0x080A2C30
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, .L080A2C94 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A2C46
    ldr r0, .L080A2C98 @ =0x00000399
    bl m4aSongNumStart
.L080A2C46:
    ldr r2, .L080A2C9C @ =0x030028AC
    ldr r0, .L080A2CA0 @ =0x0000FFE0
    ldrh r1, [r2]
    ands r0, r1
    movs r1, #0xc
    orrs r0, r1
    ldr r1, .L080A2CA4 @ =0x0000E0FF
    ands r0, r1
    movs r3, #0xf8
    lsls r3, r3, #5
    adds r1, r3, #0
    orrs r0, r1
    strh r0, [r2]
    movs r0, #0xc0
    ldrb r5, [r2]
    orrs r0, r5
    strb r0, [r2]
    movs r3, #0
    movs r0, #0x10
    strb r0, [r2, #8]
    strb r3, [r2, #9]
    movs r0, #4
    strb r0, [r2, #0xa]
    ldr r0, .L080A2CA8 @ =0x02000500
    ldr r1, .L080A2CAC @ =0x02000280
    str r1, [r0]
    ldr r2, .L080A2CB0 @ =0x02000504
    ldr r5, .L080A2CB4 @ =0xFFFFFD80
    adds r0, r1, r5
    str r0, [r2]
    ldr r0, .L080A2CB8 @ =0x02000508
    str r1, [r0]
    adds r0, r4, #0
    adds r0, #0x4c
    strh r3, [r0]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A2C94: .4byte gPlaySt
.L080A2C98: .4byte 0x00000399
.L080A2C9C: .4byte 0x030028AC
.L080A2CA0: .4byte 0x0000FFE0
.L080A2CA4: .4byte 0x0000E0FF
.L080A2CA8: .4byte 0x02000500
.L080A2CAC: .4byte 0x02000280
.L080A2CB0: .4byte 0x02000504
.L080A2CB4: .4byte 0xFFFFFD80
.L080A2CB8: .4byte 0x02000508
    func_end func_080A2C30

    thumb_func_start func_080A2CBC
func_080A2CBC: @ 0x080A2CBC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    str r0, [sp, #0x14]
    ldr r2, .L080A2E60 @ =gDispIo
    adds r1, r2, #0
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r3, [r1]
    orrs r0, r3
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x44
    movs r1, #0
    movs r4, #0x10
    strb r4, [r0]
    adds r0, #1
    strb r1, [r0]
    ldr r6, [sp, #0x14]
    adds r6, #0x4c
    movs r5, #0
    ldrsh r1, [r6, r5]
    cmp r1, #0
    bge .L080A2CF4
    adds r1, #3
.L080A2CF4:
    asrs r1, r1, #2
    movs r0, #4
    subs r0, r0, r1
    adds r1, r2, #0
    adds r1, #0x46
    strb r0, [r1]
    movs r1, #0x80
    lsls r1, r1, #1
    movs r0, #0
    ldrsh r3, [r6, r0]
    str r4, [sp]
    movs r0, #2
    movs r2, #0
    bl Interpolate
    adds r7, r0, #0
    cmp r7, #0
    bge .L080A2D1A
    adds r0, r7, #3
.L080A2D1A:
    asrs r0, r0, #2
    movs r1, #0x40
    subs r1, r1, r0
    add r0, sp, #4
    ldr r3, [sp, #0x14]
    ldr r2, [r3, #0x34]
    rsbs r5, r2, #0
    strh r5, [r0]
    ldr r4, [r3, #0x38]
    rsbs r3, r4, #0
    strh r3, [r0, #2]
    strh r2, [r0, #4]
    strh r3, [r0, #6]
    strh r2, [r0, #8]
    strh r4, [r0, #0xa]
    strh r5, [r0, #0xc]
    strh r4, [r0, #0xe]
    str r6, [sp, #0x18]
    ldr r4, .L080A2E64 @ =0x02000504
    mov sl, r4
    ldr r2, .L080A2E68 @ =0x080C5A48
    movs r0, #0xff
    ands r1, r0
    adds r0, r1, #0
    adds r0, #0x40
    lsls r0, r0, #1
    adds r0, r0, r2
    mov sb, r0
    lsls r1, r1, #1
    adds r1, r1, r2
    mov r8, r1
    add r6, sp, #4
    movs r5, #3
    mov ip, r5
.L080A2D5E:
    mov r0, sb
    movs r1, #0
    ldrsh r5, [r0, r1]
    movs r2, #0
    ldrsh r4, [r6, r2]
    adds r2, r5, #0
    muls r2, r4, r2
    mov r3, r8
    movs r0, #0
    ldrsh r1, [r3, r0]
    movs r0, #2
    ldrsh r3, [r6, r0]
    adds r0, r1, #0
    muls r0, r3, r0
    subs r2, r2, r0
    muls r1, r4, r1
    adds r0, r5, #0
    muls r0, r3, r0
    adds r1, r1, r0
    adds r0, r2, #0
    muls r0, r7, r0
    asrs r0, r0, #0x14
    adds r0, #0x78
    strh r0, [r6]
    adds r0, r1, #0
    muls r0, r7, r0
    asrs r0, r0, #0x14
    adds r0, #0x50
    strh r0, [r6, #2]
    adds r6, #4
    movs r1, #1
    rsbs r1, r1, #0
    add ip, r1
    mov r2, ip
    cmp r2, #0
    bge .L080A2D5E
    mov r3, sl
    ldr r0, [r3]
    bl func_080133A8
    mov r4, sl
    ldr r0, [r4]
    add r1, sp, #4
    movs r5, #0
    ldrsh r1, [r1, r5]
    add r2, sp, #4
    movs r3, #2
    ldrsh r2, [r2, r3]
    add r3, sp, #4
    movs r4, #4
    ldrsh r3, [r3, r4]
    add r4, sp, #4
    movs r5, #6
    ldrsh r4, [r4, r5]
    str r4, [sp]
    bl func_080133C8
    mov r1, sl
    ldr r0, [r1]
    add r1, sp, #4
    movs r2, #4
    ldrsh r1, [r1, r2]
    add r2, sp, #4
    movs r3, #6
    ldrsh r2, [r2, r3]
    add r3, sp, #4
    movs r4, #8
    ldrsh r3, [r3, r4]
    add r4, sp, #4
    movs r5, #0xa
    ldrsh r4, [r4, r5]
    str r4, [sp]
    bl func_080133C8
    mov r1, sl
    ldr r0, [r1]
    add r1, sp, #4
    movs r2, #8
    ldrsh r1, [r1, r2]
    add r2, sp, #4
    movs r3, #0xa
    ldrsh r2, [r2, r3]
    add r3, sp, #4
    movs r4, #0xc
    ldrsh r3, [r3, r4]
    add r4, sp, #4
    movs r5, #0xe
    ldrsh r4, [r4, r5]
    str r4, [sp]
    bl func_080133C8
    mov r1, sl
    ldr r0, [r1]
    add r1, sp, #4
    movs r2, #0xc
    ldrsh r1, [r1, r2]
    add r2, sp, #4
    movs r3, #0xe
    ldrsh r2, [r2, r3]
    add r3, sp, #4
    movs r4, #0
    ldrsh r3, [r3, r4]
    add r4, sp, #4
    movs r5, #2
    ldrsh r4, [r4, r5]
    str r4, [sp]
    bl func_080133C8
    bl func_080A2948
    ldr r1, [sp, #0x18]
    ldrh r0, [r1]
    adds r0, #1
    strh r0, [r1]
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    cmp r0, #0x10
    ble .L080A2E50
    ldr r0, [sp, #0x14]
    bl Proc_Break
.L080A2E50:
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A2E60: .4byte gDispIo
.L080A2E64: .4byte 0x02000504
.L080A2E68: .4byte gSinLut
    func_end func_080A2CBC

    thumb_func_start func_080A2E6C
func_080A2E6C: @ 0x080A2E6C
    push {r4, lr}
    adds r4, r0, #0
    cmp r4, #0
    bge .L080A2E76
    movs r4, #3
.L080A2E76:
    ldr r0, .L080A2E9C @ =0x0840F4D8
    ldr r1, .L080A2EA0 @ =gBuf
    bl Decompress
    ldr r0, .L080A2EA4 @ =0x0840F8B0
    lsls r1, r4, #5
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080A2EA8 @ =0x0840F8D0
    adds r1, r4, #1
    lsls r1, r1, #5
    movs r2, #0x20
    bl ApplyPaletteExt
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A2E9C: .4byte 0x0840F4D8
.L080A2EA0: .4byte gBuf
.L080A2EA4: .4byte 0x0840F8B0
.L080A2EA8: .4byte 0x0840F8D0
    func_end func_080A2E6C

    thumb_func_start func_080A2EAC
func_080A2EAC: @ 0x080A2EAC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    ldr r1, .L080A2F2C @ =0x0200050C
    ldr r0, .L080A2F30 @ =gBuf
    str r0, [r1]
    movs r2, #1
    ldr r0, .L080A2F34 @ =gPal
    mov sl, r0
    movs r0, #0x1f
    mov r8, r0
    mov sb, r1
.L080A2EC8:
    adds r0, r2, #0
    adds r0, #0x40
    lsls r0, r0, #1
    add r0, sl
    ldrh r0, [r0]
    adds r5, r0, #0
    mov r1, r8
    ands r5, r1
    asrs r4, r0, #5
    ands r4, r1
    asrs r3, r0, #0xa
    ands r3, r1
    adds r0, r2, #1
    mov ip, r0
    lsls r6, r2, #1
    movs r7, #7
.L080A2EE8:
    mov r1, sb
    ldr r0, [r1]
    adds r0, r6, r0
    lsls r1, r3, #0xa
    lsls r2, r4, #5
    adds r1, r1, r2
    adds r1, r1, r5
    strh r1, [r0]
    adds r5, #3
    cmp r5, #0x1f
    ble .L080A2F00
    movs r5, #0x1f
.L080A2F00:
    adds r4, #3
    cmp r4, #0x1f
    ble .L080A2F08
    movs r4, #0x1f
.L080A2F08:
    adds r3, #3
    cmp r3, #0x1f
    ble .L080A2F10
    movs r3, #0x1f
.L080A2F10:
    adds r6, #0x20
    subs r7, #1
    cmp r7, #0
    bge .L080A2EE8
    mov r2, ip
    cmp r2, #0xf
    ble .L080A2EC8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A2F2C: .4byte 0x0200050C
.L080A2F30: .4byte gBuf
.L080A2F34: .4byte gPal
    func_end func_080A2EAC

    thumb_func_start func_080A2F38
func_080A2F38: @ 0x080A2F38
    push {lr}
    sub sp, #0x10
    ldr r1, .L080A2F6C @ =0x0840F953
    mov r0, sp
    movs r2, #0x10
    bl memcpy
    bl GetGameTime
    lsrs r0, r0, #2
    movs r1, #0xf
    ands r0, r1
    add r0, sp
    ldr r1, .L080A2F70 @ =0x0200050C
    ldrb r0, [r0]
    lsls r2, r0, #5
    ldr r0, [r1]
    adds r0, r0, r2
    movs r1, #0x80
    movs r2, #0x20
    bl ApplyPaletteExt
    add sp, #0x10
    pop {r0}
    bx r0
    .align 2, 0
.L080A2F6C: .4byte 0x0840F953
.L080A2F70: .4byte 0x0200050C
    func_end func_080A2F38

    thumb_func_start func_080A2F74
func_080A2F74: @ 0x080A2F74
    push {lr}
    sub sp, #0x20
    ldr r1, .L080A2FB0 @ =0x0840F963
    mov r0, sp
    movs r2, #0x20
    bl memcpy
    bl GetGameTime
    movs r1, #0x1f
    ands r1, r0
    mov r2, sp
    adds r0, r2, r1
    ldrb r3, [r0]
    adds r3, #0x10
    ldr r2, .L080A2FB4 @ =gPal
    lsls r0, r3, #0xa
    lsls r1, r3, #5
    adds r0, r0, r1
    adds r0, r0, r3
    movs r1, #0x87
    lsls r1, r1, #2
    adds r2, r2, r1
    strh r0, [r2]
    bl EnablePalSync
    add sp, #0x20
    pop {r0}
    bx r0
    .align 2, 0
.L080A2FB0: .4byte 0x0840F963
.L080A2FB4: .4byte gPal
    func_end func_080A2F74

    thumb_func_start func_080A2FB8
func_080A2FB8: @ 0x080A2FB8
    push {r4, lr}
    sub sp, #0x1c
    adds r4, r0, #0
    ldr r1, .L080A2FFC @ =0x0840F984
    mov r0, sp
    movs r2, #0x1a
    bl memcpy
    ldr r3, .L080A3000 @ =gBmSt
    movs r0, #0xc
    ldrsh r1, [r3, r0]
    cmp r1, #0
    bge .L080A2FD4
    adds r1, #3
.L080A2FD4:
    asrs r1, r1, #2
    ldr r0, [r4, #0x3c]
    adds r2, r0, r1
    movs r1, #0xe
    ldrsh r0, [r3, r1]
    cmp r0, #0
    bge .L080A2FE4
    adds r0, #3
.L080A2FE4:
    asrs r0, r0, #2
    ldr r1, [r4, #0x40]
    adds r1, r1, r0
    adds r0, r2, #0
    mov r2, sp
    movs r3, #0
    bl PutOamHiRam
    add sp, #0x1c
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A2FFC: .4byte 0x0840F984
.L080A3000: .4byte gBmSt
    func_end func_080A2FB8

    thumb_func_start func_080A3004
func_080A3004: @ 0x080A3004
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    ldr r2, .L080A3074 @ =gBmMapSize
    movs r0, #0
    ldrsh r1, [r2, r0]
    lsls r1, r1, #2
    movs r0, #0xf0
    subs r0, r0, r1
    asrs r5, r0, #1
    movs r1, #2
    ldrsh r0, [r2, r1]
    lsls r1, r0, #2
    movs r0, #0xa0
    subs r0, r0, r1
    asrs r4, r0, #1
    cmp r1, #0x90
    ble .L080A3048
    adds r4, r1, #0
    subs r4, #0x90
    ldr r1, .L080A3078 @ =gBmSt
    ldrh r2, [r1, #0xe]
    lsls r0, r2, #0x10
    movs r2, #0x2a
    ldrsh r1, [r1, r2]
    bl __divsi3
    muls r0, r4, r0
    cmp r0, #0
    bge .L080A3042
    ldr r1, .L080A307C @ =0x0000FFFF
    adds r0, r0, r1
.L080A3042:
    asrs r4, r0, #0x10
    movs r0, #8
    subs r4, r0, r4
.L080A3048:
    str r5, [r6, #0x3c]
    str r4, [r6, #0x40]
    rsbs r5, r5, #0
    lsls r5, r5, #0x10
    lsrs r5, r5, #0x10
    rsbs r4, r4, #0
    lsls r4, r4, #0x10
    lsrs r4, r4, #0x10
    movs r0, #0
    adds r1, r5, #0
    adds r2, r4, #0
    bl SetBgOffset
    movs r0, #1
    adds r1, r5, #0
    adds r2, r4, #0
    bl SetBgOffset
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A3074: .4byte gBmMapSize
.L080A3078: .4byte gBmSt
.L080A307C: .4byte 0x0000FFFF
    func_end func_080A3004

    thumb_func_start func_080A3080
func_080A3080: @ 0x080A3080
    push {r4, r5, r6, r7, lr}
    adds r3, r0, #0
    ldr r1, .L080A3140 @ =gBmSt
    movs r0, #0xc
    ldrsh r4, [r1, r0]
    movs r2, #0xe
    ldrsh r5, [r1, r2]
    movs r2, #0xf
    adds r0, r4, #0
    ands r0, r2
    adds r7, r1, #0
    cmp r0, #0
    bne .L080A310A
    adds r0, r5, #0
    ands r0, r2
    cmp r0, #0
    bne .L080A310A
    str r0, [r3, #0x2c]
    str r0, [r3, #0x30]
    ldr r2, .L080A3144 @ =gpKeySt
    ldr r1, [r2]
    movs r0, #0x20
    ldrh r1, [r1, #4]
    ands r0, r1
    cmp r0, #0
    beq .L080A30C2
    movs r0, #8
    rsbs r0, r0, #0
    str r0, [r3, #0x2c]
    adds r1, r3, #0
    adds r1, #0x4a
    movs r0, #1
    strh r0, [r1]
.L080A30C2:
    ldr r1, [r2]
    movs r0, #0x10
    ldrh r2, [r1, #4]
    ands r0, r2
    adds r6, r1, #0
    cmp r0, #0
    beq .L080A30DC
    movs r0, #8
    str r0, [r3, #0x2c]
    adds r2, r3, #0
    adds r2, #0x4a
    movs r0, #1
    strh r0, [r2]
.L080A30DC:
    movs r0, #0x40
    ldrh r6, [r6, #4]
    ands r0, r6
    cmp r0, #0
    beq .L080A30F4
    movs r0, #8
    rsbs r0, r0, #0
    str r0, [r3, #0x30]
    adds r2, r3, #0
    adds r2, #0x4a
    movs r0, #1
    strh r0, [r2]
.L080A30F4:
    movs r0, #0x80
    ldrh r1, [r1, #4]
    ands r0, r1
    cmp r0, #0
    beq .L080A310A
    movs r0, #8
    str r0, [r3, #0x30]
    adds r1, r3, #0
    adds r1, #0x4a
    movs r0, #1
    strh r0, [r1]
.L080A310A:
    ldr r0, [r3, #0x2c]
    adds r4, r4, r0
    ldr r0, [r3, #0x30]
    adds r5, r5, r0
    cmp r4, #0
    bge .L080A3118
    movs r4, #0
.L080A3118:
    adds r1, r7, #0
    movs r2, #0x28
    ldrsh r0, [r1, r2]
    cmp r4, r0
    ble .L080A3124
    adds r4, r0, #0
.L080A3124:
    cmp r5, #0
    bge .L080A312A
    movs r5, #0
.L080A312A:
    movs r2, #0x2a
    ldrsh r0, [r1, r2]
    cmp r5, r0
    ble .L080A3134
    adds r5, r0, #0
.L080A3134:
    strh r4, [r7, #0xc]
    strh r5, [r7, #0xe]
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A3140: .4byte gBmSt
.L080A3144: .4byte gpKeySt
    func_end func_080A3080

    thumb_func_start func_080A3148
func_080A3148: @ 0x080A3148
    adds r2, r0, #0
    adds r2, #0x4a
    movs r1, #0
    strh r1, [r2]
    ldr r2, .L080A3164 @ =gBmMapSize
    movs r3, #0
    ldrsh r1, [r2, r3]
    lsls r1, r1, #1
    str r1, [r0, #0x34]
    movs r3, #2
    ldrsh r1, [r2, r3]
    lsls r1, r1, #1
    str r1, [r0, #0x38]
    bx lr
    .align 2, 0
.L080A3164: .4byte gBmMapSize
    func_end func_080A3148

    thumb_func_start func_080A3168
func_080A3168: @ 0x080A3168
    push {lr}
    adds r0, #0x4a
    movs r1, #0
    ldrsh r0, [r0, r1]
    cmp r0, #0
    beq .L080A3196
    ldr r1, .L080A31A0 @ =gBmSt
    movs r2, #0xc
    ldrsh r0, [r1, r2]
    cmp r0, #0
    bge .L080A3180
    adds r0, #0xf
.L080A3180:
    asrs r0, r0, #4
    adds r0, #7
    movs r2, #0xe
    ldrsh r1, [r1, r2]
    cmp r1, #0
    bge .L080A318E
    adds r1, #0xf
.L080A318E:
    asrs r1, r1, #4
    adds r1, #5
    bl SetMapCursorPosition
.L080A3196:
    movs r0, #0
    bl SetOnHBlankA
    pop {r0}
    bx r0
    .align 2, 0
.L080A31A0: .4byte gBmSt
    func_end func_080A3168

    thumb_func_start func_080A31A4
func_080A31A4: @ 0x080A31A4
    push {r4, r5, lr}
    adds r4, r0, #0
    bl func_080A2F38
    adds r0, r4, #0
    bl func_080A2F74
    adds r0, r4, #0
    bl func_080A3004
    adds r0, r4, #0
    bl func_080A2FB8
    adds r0, r4, #0
    bl func_080A3080
    ldr r0, .L080A3208 @ =gpKeySt
    ldr r0, [r0]
    movs r3, #0xc0
    lsls r3, r3, #2
    ldrh r0, [r0, #4]
    ands r3, r0
    cmp r3, #0
    beq .L080A3218
    ldr r2, .L080A320C @ =0x030028AC
    ldr r0, .L080A3210 @ =0x0000FFE0
    ldrh r1, [r2]
    ands r0, r1
    movs r1, #2
    orrs r0, r1
    ldr r1, .L080A3214 @ =0x0000E0FF
    ands r0, r1
    movs r3, #0xe0
    lsls r3, r3, #5
    adds r1, r3, #0
    orrs r0, r1
    strh r0, [r2]
    movs r0, #0x3f
    ldrb r5, [r2]
    ands r0, r5
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    movs r1, #0
    movs r0, #8
    strb r0, [r2, #8]
    strb r0, [r2, #9]
    strb r1, [r2, #0xa]
    b .L080A3244
    .align 2, 0
.L080A3208: .4byte gpKeySt
.L080A320C: .4byte 0x030028AC
.L080A3210: .4byte 0x0000FFE0
.L080A3214: .4byte 0x0000E0FF
.L080A3218:
    ldr r2, .L080A326C @ =0x030028AC
    ldr r0, .L080A3270 @ =0x0000FFE0
    ldrh r1, [r2]
    ands r0, r1
    movs r1, #0xc
    orrs r0, r1
    ldr r1, .L080A3274 @ =0x0000E0FF
    ands r0, r1
    movs r5, #0xf8
    lsls r5, r5, #5
    adds r1, r5, #0
    orrs r0, r1
    strh r0, [r2]
    movs r0, #0xc0
    ldrb r1, [r2]
    orrs r0, r1
    strb r0, [r2]
    movs r0, #0x10
    strb r0, [r2, #8]
    strb r3, [r2, #9]
    movs r0, #4
    strb r0, [r2, #0xa]
.L080A3244:
    ldr r0, .L080A3278 @ =gBmSt
    ldr r0, [r0, #0xc]
    ldr r1, .L080A327C @ =0x000F000F
    ands r0, r1
    cmp r0, #0
    bne .L080A3264
    ldr r0, .L080A3280 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0xa
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080A3264
    adds r0, r4, #0
    bl Proc_Break
.L080A3264:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A326C: .4byte 0x030028AC
.L080A3270: .4byte 0x0000FFE0
.L080A3274: .4byte 0x0000E0FF
.L080A3278: .4byte gBmSt
.L080A327C: .4byte 0x000F000F
.L080A3280: .4byte gpKeySt
    func_end func_080A31A4

    thumb_func_start StartMinimapPlayerPhase
StartMinimapPlayerPhase: @ 0x080A3284
    push {lr}
    ldr r0, .L080A3294 @ =0x08CE3B6C
    movs r1, #3
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L080A3294: .4byte 0x08CE3B6C
    func_end StartMinimapPlayerPhase

    thumb_func_start func_080A3298
func_080A3298: @ 0x080A3298
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r6, r1, #0
    adds r4, r2, #0
    ldr r0, .L080A32CC @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080A32D0 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    adds r0, r5, #0
    bl InitChapterPreviewMap
    adds r0, r4, #0
    bl func_080A2E6C
    adds r0, r6, #0
    adds r1, r4, #0
    bl func_080A26A4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A32CC: .4byte gBg0Tm
.L080A32D0: .4byte gBg1Tm
    func_end func_080A3298
