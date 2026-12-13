    .include "asm_prelude.inc"

    thumb_func_start func_08088BE8
func_08088BE8: @ 0x08088BE8
    push {r4, r5, lr}
    ldr r0, .L08088C54 @ =0x0200D668
    bl InitUnitStack
    movs r5, #1
.L08088BF2:
    adds r0, r5, #0
    bl GetUnit
    adds r4, r0, #0
    cmp r4, #0
    beq .L08088C16
    ldr r0, [r4]
    cmp r0, #0
    beq .L08088C16
    adds r0, r4, #0
    bl IsUnitInCurrentRoster
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08088C16
    adds r0, r4, #0
    bl PushUnit
.L08088C16:
    adds r5, #1
    cmp r5, #0x3f
    ble .L08088BF2
    movs r5, #1
.L08088C1E:
    adds r0, r5, #0
    bl GetUnit
    adds r4, r0, #0
    cmp r4, #0
    beq .L08088C42
    ldr r0, [r4]
    cmp r0, #0
    beq .L08088C42
    adds r0, r4, #0
    bl IsUnitInCurrentRoster
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08088C42
    adds r0, r4, #0
    bl PushUnit
.L08088C42:
    adds r5, #1
    cmp r5, #0x3f
    ble .L08088C1E
    bl LoadPlayerUnitsFromUnitStack
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08088C54: .4byte 0x0200D668
    func_end func_08088BE8

    thumb_func_start func_08088C58
func_08088C58: @ 0x08088C58
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #4
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    mov r8, r0
    lsls r1, r1, #0x18
    lsrs r7, r1, #0x18
    lsls r2, r2, #0x18
    lsrs r6, r2, #0x18
    ldr r0, .L08088CD0 @ =0x08CC347C
    ldr r3, [r0]
    movs r0, #0xa0
    lsls r0, r0, #7
    str r0, [sp]
    movs r0, #0xd
    mov r1, r8
    adds r2, r7, #0
    bl PutSpriteExt
    movs r5, #0
    subs r0, r6, #1
    cmp r5, r0
    bge .L08088CAC
    mov r4, r8
    adds r4, #8
.L08088C8E:
    ldr r0, .L08088CD0 @ =0x08CC347C
    ldr r3, [r0, #4]
    movs r0, #0xa0
    lsls r0, r0, #7
    str r0, [sp]
    movs r0, #0xd
    adds r1, r4, #0
    adds r2, r7, #0
    bl PutSpriteExt
    adds r4, #0x10
    adds r5, #1
    subs r0, r6, #1
    cmp r5, r0
    blt .L08088C8E
.L08088CAC:
    lsls r1, r5, #4
    add r1, r8
    adds r1, #8
    ldr r0, .L08088CD0 @ =0x08CC347C
    ldr r3, [r0, #8]
    movs r0, #0xa0
    lsls r0, r0, #7
    str r0, [sp]
    movs r0, #0xd
    adds r2, r7, #0
    bl PutSpriteExt
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08088CD0: .4byte 0x08CC347C
    func_end func_08088C58

    thumb_func_start func_08088CD4
func_08088CD4: @ 0x08088CD4
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    lsls r0, r0, #0x18
    lsrs r7, r0, #0x18
    ldr r0, .L08088D30 @ =0x02023CC8
    movs r1, #4
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    ldr r4, .L08088D34 @ =0x0200D660
    adds r0, r4, #0
    bl ClearText
    movs r3, #0
    ldr r0, .L08088D38 @ =0x08CC3578
    mov r8, r0
    adds r5, r4, #0
    mov sb, r8
.L08088CFE:
    movs r2, #0
    lsls r1, r3, #3
    adds r6, r3, #1
    adds r1, r1, r3
    lsls r1, r1, #4
    mov r0, sb
    adds r0, #4
    adds r4, r1, r0
    add r1, r8
.L08088D10:
    ldrb r0, [r1]
    cmp r0, r7
    bne .L08088D68
    cmp r3, #5
    bne .L08088D3C
    cmp r2, #0
    beq .L08088D3C
    adds r1, r2, #0
    adds r1, #0x6f
    ldr r0, .L08088D30 @ =0x02023CC8
    movs r2, #0xa0
    lsls r2, r2, #7
    bl PutIcon
    b .L08088D72
    .align 2, 0
.L08088D30: .4byte 0x02023CC8
.L08088D34: .4byte 0x0200D660
.L08088D38: .4byte 0x08CC3578
.L08088D3C:
    adds r0, r5, #0
    movs r1, #0
    bl Text_SetCursor
    adds r0, r5, #0
    movs r1, #0
    bl Text_SetColor
    ldr r0, [r4]
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    adds r0, r5, #0
    ldr r1, .L08088D64 @ =0x02023CC8
    bl PutText
    b .L08088D72
    .align 2, 0
.L08088D64: .4byte 0x02023CC8
.L08088D68:
    adds r4, #0x10
    adds r1, #0x10
    adds r2, #1
    cmp r2, #8
    ble .L08088D10
.L08088D72:
    adds r3, r6, #0
    cmp r3, #9
    ble .L08088CFE
    movs r0, #4
    bl EnableBgSync
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08088CD4

    thumb_func_start func_08088D8C
func_08088D8C: @ 0x08088D8C
    adds r3, r0, #0
    movs r2, #0
    ldr r1, .L08088DB0 @ =0x0200E66C
.L08088D92:
    ldr r0, [r1]
    cmp r0, r3
    beq .L08088DBC
    adds r1, #4
    adds r2, #1
    cmp r2, #7
    ble .L08088D92
    movs r2, #0
    ldr r1, .L08088DB0 @ =0x0200E66C
.L08088DA4:
    ldr r0, [r1]
    cmp r0, #0xff
    bne .L08088DB4
    str r3, [r1]
    b .L08088DBC
    .align 2, 0
.L08088DB0: .4byte 0x0200E66C
.L08088DB4:
    adds r1, #4
    adds r2, #1
    cmp r2, #7
    ble .L08088DA4
.L08088DBC:
    bx lr
    func_end func_08088D8C

    thumb_func_start func_08088DC0
func_08088DC0: @ 0x08088DC0
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x28
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x14
    ldr r3, .L08088E74 @ =0x0200E668
    movs r2, #0xff
    add r1, sp, #0x1c
.L08088DD2:
    str r2, [r1]
    subs r1, #4
    cmp r1, sp
    bge .L08088DD2
    cmp r0, #0
    ble .L08088DE0
    subs r0, #1
.L08088DE0:
    movs r6, #0
    ldrb r3, [r3]
    cmp r0, r3
    bge .L08088E26
    ldr r1, .L08088E78 @ =0x0200CBF0
    adds r5, r0, #0
    mov r7, sp
    lsls r0, r5, #2
    adds r4, r0, r1
.L08088DF2:
    ldr r0, [r4]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    cmp r0, #0
    beq .L08088E12
    ldr r0, [r4]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemIconId
    str r0, [r7]
.L08088E12:
    adds r5, #1
    adds r7, #4
    adds r4, #4
    adds r6, #1
    cmp r6, #7
    bgt .L08088E26
    ldr r0, .L08088E74 @ =0x0200E668
    ldrb r0, [r0]
    cmp r5, r0
    blt .L08088DF2
.L08088E26:
    movs r6, #0
    ldr r7, .L08088E7C @ =0x0200E66C
    mov r8, r7
.L08088E2C:
    lsls r1, r6, #2
    mov r2, r8
    adds r0, r1, r2
    ldr r0, [r0]
    adds r4, r1, #0
    adds r6, #1
    cmp r0, #0xff
    beq .L08088E64
    movs r5, #0
    adds r1, r0, #0
    mov r2, sp
    movs r3, #7
.L08088E44:
    ldr r0, [r2]
    cmp r0, r1
    bne .L08088E4C
    movs r5, #1
.L08088E4C:
    adds r2, #4
    subs r3, #1
    cmp r3, #0
    bge .L08088E44
    cmp r5, #0
    bne .L08088E64
    adds r4, r4, r7
    ldr r0, [r4]
    bl ClearIcon
    movs r0, #0xff
    str r0, [r4]
.L08088E64:
    cmp r6, #7
    ble .L08088E2C
    add sp, #0x28
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08088E74: .4byte 0x0200E668
.L08088E78: .4byte 0x0200CBF0
.L08088E7C: .4byte 0x0200E66C
    func_end func_08088DC0

    thumb_func_start func_08088E80
func_08088E80: @ 0x08088E80
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r0, r1, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x18
    lsls r0, r0, #0x18
    lsls r2, r2, #0x18
    lsrs r5, r2, #0x18
    lsrs r0, r0, #0x1b
    movs r1, #6
    bl __umodsi3
    lsls r0, r0, #0x18
    lsrs r3, r0, #0x18
    cmp r4, #0
    bne .L08088EE8
    lsls r0, r5, #0x18
    asrs r2, r0, #0x18
    cmp r2, #0
    beq .L08088ED0
    ldr r2, .L08088EC4 @ =gBg2Tm
    ldr r0, .L08088EC8 @ =0xFFFFF368
    adds r1, r3, r0
    movs r4, #0x80
    lsls r4, r4, #1
    adds r0, r2, r4
    strh r1, [r0]
    ldr r0, .L08088ECC @ =0xFFFFF36E
    adds r1, r3, r0
    movs r3, #0xa0
    lsls r3, r3, #1
    adds r0, r2, r3
    strh r1, [r0]
    b .L08088F2A
    .align 2, 0
.L08088EC4: .4byte gBg2Tm
.L08088EC8: .4byte 0xFFFFF368
.L08088ECC: .4byte 0xFFFFF36E
.L08088ED0:
    ldr r1, .L08088EE4 @ =gBg2Tm
    movs r4, #0x80
    lsls r4, r4, #1
    adds r0, r1, r4
    strh r2, [r0]
    movs r3, #0xa0
    lsls r3, r3, #1
    adds r0, r1, r3
    strh r2, [r0]
    b .L08088F2A
    .align 2, 0
.L08088EE4: .4byte gBg2Tm
.L08088EE8:
    lsls r0, r5, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L08088F18
    ldr r2, .L08088F0C @ =gBg2Tm
    ldr r4, .L08088F10 @ =0xFFFFF768
    adds r0, r3, r4
    movs r4, #0x9d
    lsls r4, r4, #1
    adds r1, r2, r4
    strh r0, [r1]
    ldr r1, .L08088F14 @ =0xFFFFF76E
    adds r0, r3, r1
    movs r3, #0xbd
    lsls r3, r3, #1
    adds r1, r2, r3
    b .L08088F28
    .align 2, 0
.L08088F0C: .4byte gBg2Tm
.L08088F10: .4byte 0xFFFFF768
.L08088F14: .4byte 0xFFFFF76E
.L08088F18:
    ldr r1, .L08088F38 @ =gBg2Tm
    movs r4, #0x9d
    lsls r4, r4, #1
    adds r2, r1, r4
    strh r0, [r2]
    movs r2, #0xbd
    lsls r2, r2, #1
    adds r1, r1, r2
.L08088F28:
    strh r0, [r1]
.L08088F2A:
    movs r0, #4
    bl EnableBgSync
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08088F38: .4byte gBg2Tm
    func_end func_08088E80

    thumb_func_start func_08088F3C
func_08088F3C: @ 0x08088F3C
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r4, r0, #0
    lsls r1, r1, #0x18
    lsrs r5, r1, #0x18
    cmp r1, #0
    beq .L08088F7E
    bl PrepGetLatestCharId
    b .L08088F82
.L08088F54:
    adds r0, r4, #0
    adds r0, #0x2c
    strb r3, [r0]
    strh r3, [r4, #0x3e]
    b .L0808902C
.L08088F5E:
    adds r0, r4, #0
    adds r0, #0x2c
    strb r3, [r0]
    strh r1, [r4, #0x3e]
    b .L0808902C
.L08088F68:
    subs r1, r3, r1
    adds r0, r4, #0
    adds r0, #0x2c
    strb r1, [r0]
    b .L0808902C
.L08088F72:
    adds r1, r4, #0
    adds r1, #0x2c
    movs r0, #1
    strb r0, [r1]
    strh r7, [r4, #0x3e]
    b .L0808902C
.L08088F7E:
    bl GetLastStatScreenUnitId
.L08088F82:
    adds r1, r0, #0
    movs r3, #0
    ldr r0, .L08088FBC @ =0x0200E668
    ldrb r6, [r0]
    mov sb, r0
    cmp r3, r6
    bge .L0808902C
    lsls r0, r5, #0x18
    asrs r0, r0, #0x18
    mov r8, r0
    movs r0, #0x2c
    adds r0, r0, r4
    mov ip, r0
    movs r5, #0x40
    rsbs r5, r5, #0
    movs r7, #0x10
    rsbs r7, r7, #0
    ldr r2, .L08088FC0 @ =0x0200CBF0
.L08088FA6:
    mov r0, r8
    cmp r0, #0
    beq .L08088FC4
    ldr r0, [r2]
    ldr r0, [r0]
    ldr r0, [r0]
    ldrb r0, [r0, #4]
    cmp r0, r1
    beq .L08088FD2
    b .L08089020
    .align 2, 0
.L08088FBC: .4byte 0x0200E668
.L08088FC0: .4byte 0x0200CBF0
.L08088FC4:
    ldr r0, [r2]
    ldr r0, [r0]
    ldrb r0, [r0, #0xb]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, r1
    bne .L08089020
.L08088FD2:
    adds r0, r4, #0
    adds r0, #0x30
    movs r1, #0
    strb r3, [r0]
    cmp r3, #0
    beq .L08088F54
    mov r0, sb
    ldrb r2, [r0]
    subs r0, r2, #1
    cmp r3, r0
    bne .L08088FFE
    cmp r2, #6
    bls .L08088F5E
    movs r0, #5
    mov r1, ip
    strb r0, [r1]
    mov r1, sb
    ldrb r0, [r1]
    subs r0, #6
    lsls r0, r0, #4
    strh r0, [r4, #0x3e]
    b .L0808902C
.L08088FFE:
    ldrh r2, [r4, #0x3e]
    lsrs r1, r2, #4
    adds r0, r1, #0
    cmp r3, r0
    ble .L0808900E
    adds r0, #5
    cmp r3, r0
    blt .L08088F68
.L0808900E:
    cmp r2, r7
    bgt .L08088F72
    cmp r2, r5
    bge .L0808902C
    movs r0, #4
    mov r1, ip
    strb r0, [r1]
    strh r5, [r4, #0x3e]
    b .L0808902C
.L08089020:
    adds r5, #0x10
    adds r7, #0x10
    adds r2, #4
    adds r3, #1
    cmp r3, r6
    blt .L08088FA6
.L0808902C:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08088F3C

    thumb_func_start func_08089038
func_08089038: @ 0x08089038
    push {r4, r5, r6, r7, lr}
    lsls r0, r0, #0x18
    asrs r2, r0, #0x18
    cmp r2, #0
    beq .L080890DC
    ldr r0, .L080890D8 @ =gDispIo
    mov ip, r0
    movs r0, #0x20
    mov r1, ip
    ldrb r1, [r1, #1]
    orrs r0, r1
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x7f
    ands r0, r1
    mov r2, ip
    strb r0, [r2, #1]
    mov r0, ip
    adds r0, #0x2d
    movs r2, #0
    strb r2, [r0]
    mov r1, ip
    adds r1, #0x31
    movs r0, #0x38
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x2c
    movs r3, #0xf0
    strb r3, [r0]
    subs r1, #1
    movs r0, #0x98
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x2f
    strb r2, [r0]
    adds r0, #4
    strb r2, [r0]
    subs r0, #5
    strb r3, [r0]
    adds r1, #2
    movs r0, #0x20
    strb r0, [r1]
    adds r1, #2
    movs r0, #1
    ldrb r3, [r1]
    orrs r0, r3
    movs r4, #2
    orrs r0, r4
    movs r3, #4
    orrs r0, r3
    movs r2, #8
    orrs r0, r2
    movs r5, #0x10
    orrs r0, r5
    strb r0, [r1]
    mov r6, ip
    adds r6, #0x35
    movs r1, #2
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r7, [r6]
    ands r0, r7
    orrs r0, r4
    orrs r0, r3
    orrs r0, r2
    orrs r0, r5
    strb r0, [r6]
    mov r5, ip
    adds r5, #0x36
    ldrb r0, [r5]
    ands r1, r0
    orrs r1, r4
    orrs r1, r3
    orrs r1, r2
    movs r0, #0x11
    rsbs r0, r0, #0
    ands r1, r0
    strb r1, [r5]
    b .L0808913C
    .align 2, 0
.L080890D8: .4byte gDispIo
.L080890DC:
    ldr r1, .L08089144 @ =gDispIo
    mov ip, r1
    movs r0, #0x20
    ldrb r3, [r1, #1]
    orrs r0, r3
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    mov r6, ip
    strb r0, [r6, #1]
    mov r0, ip
    adds r0, #0x2d
    strb r2, [r0]
    mov r1, ip
    adds r1, #0x31
    movs r0, #0x38
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x98
    strb r0, [r1]
    adds r1, #4
    movs r0, #1
    ldrb r7, [r1]
    orrs r0, r7
    movs r5, #2
    orrs r0, r5
    movs r4, #4
    orrs r0, r4
    movs r3, #8
    orrs r0, r3
    movs r2, #0x10
    orrs r0, r2
    strb r0, [r1]
    adds r1, #2
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r6, [r1]
    ands r0, r6
    orrs r0, r5
    orrs r0, r4
    orrs r0, r3
    orrs r0, r2
    strb r0, [r1]
.L0808913C:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08089144: .4byte gDispIo
    func_end func_08089038

    thumb_func_start func_08089148
func_08089148: @ 0x08089148
    push {r4, lr}
    adds r4, r0, #0
    bl EndAllMus
    ldr r0, [r4, #0x40]
    bl Proc_End
    ldr r0, [r4, #0x44]
    bl Proc_End
    bl EndGreenText
    ldr r2, .L08089188 @ =gDispIo
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r2, #1]
    ands r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r2, #1]
    adds r0, r4, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #1
    bne .L0808918C
    movs r0, #0x11
    bl SetStatScreenExcludedUnitFlags
    b .L08089192
    .align 2, 0
.L08089188: .4byte gDispIo
.L0808918C:
    movs r0, #0x1f
    bl SetStatScreenExcludedUnitFlags
.L08089192:
    ldr r1, .L080891CC @ =0x0200CBF0
    adds r0, r4, #0
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r0, [r0]
    ldr r0, [r0]
    adds r1, r4, #0
    bl StartStatScreen
    ldr r1, .L080891D0 @ =gPlaySt
    adds r0, r4, #0
    adds r0, #0x34
    ldrb r0, [r0]
    lsls r0, r0, #7
    adds r2, r4, #0
    adds r2, #0x32
    ldrb r2, [r2]
    adds r0, r2, r0
    strb r0, [r1, #0x1a]
    adds r1, r4, #0
    adds r1, #0x29
    movs r0, #4
    strb r0, [r1]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080891CC: .4byte 0x0200CBF0
.L080891D0: .4byte gPlaySt
    func_end func_08089148

    thumb_func_start func_080891D4
func_080891D4: @ 0x080891D4
    push {lr}
    bl func_08089794
    ldr r2, .L080891FC @ =gDispIo
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r2, #1]
    ands r0, r1
    movs r1, #3
    rsbs r1, r1, #0
    ands r0, r1
    subs r1, #2
    ands r0, r1
    subs r1, #4
    ands r0, r1
    subs r1, #8
    ands r0, r1
    strb r0, [r2, #1]
    pop {r0}
    bx r0
    .align 2, 0
.L080891FC: .4byte gDispIo
    func_end func_080891D4

    thumb_func_start func_08089200
func_08089200: @ 0x08089200
    ldr r2, .L0808921C @ =gDispIo
    movs r0, #1
    ldrb r1, [r2, #1]
    orrs r0, r1
    movs r1, #2
    orrs r0, r1
    movs r1, #4
    orrs r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r2, #1]
    bx lr
    .align 2, 0
.L0808921C: .4byte gDispIo
    func_end func_08089200

    thumb_func_start func_08089220
func_08089220: @ 0x08089220
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x14]
    str r0, [r4, #0x2c]
    adds r0, r4, #0
    adds r0, #0x3b
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    ldr r0, [r4, #0x2c]
    ldrh r0, [r0, #0x3e]
    strh r0, [r4, #0x38]
    adds r0, r4, #0
    adds r0, #0x3a
    strb r1, [r0]
    subs r0, #0xa
    strb r1, [r0]
    adds r0, r4, #0
    bl StartMenuScrollBar
    str r0, [r4, #0x34]
    movs r0, #0xe0
    movs r1, #0x40
    bl PutMenuScrollBarAt
    ldr r0, [r4, #0x2c]
    ldrh r1, [r0, #0x3e]
    ldr r0, .L08089278 @ =0x0200E668
    ldrb r2, [r0]
    movs r0, #0xa
    movs r3, #6
    bl UpdateMenuScrollBarConfig
    movs r0, #0xe4
    lsls r0, r0, #7
    movs r1, #1
    bl InitMenuScrollBarImg
    bl ForceSyncUnitSpriteSheet
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08089278: .4byte 0x0200E668
    func_end func_08089220

    thumb_func_start func_0808927C
func_0808927C: @ 0x0808927C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x20
    adds r6, r0, #0
    add r1, sp, #4
    ldr r0, .L080892C8 @ =0x0840F348
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldr r0, [r0]
    str r0, [r1]
    ldr r0, [r6, #0x2c]
    adds r0, #0x34
    ldrb r0, [r0]
    cmp r0, #0
    bne .L080892D0
    adds r4, r6, #0
    adds r4, #0x3b
    ldrb r5, [r4]
    lsrs r0, r5, #3
    movs r1, #3
    ands r0, r1
    lsls r0, r0, #2
    add r0, sp
    adds r0, #4
    ldr r2, [r0]
    adds r2, #7
    ldr r3, .L080892CC @ =0x08CC3488
    movs r0, #0x90
    lsls r0, r0, #8
    str r0, [sp]
    movs r0, #0xb
    movs r1, #0xb8
    bl PutSpriteExt
    b .L080892F6
    .align 2, 0
.L080892C8: .4byte 0x0840F348
.L080892CC: .4byte 0x08CC3488
.L080892D0:
    ldr r1, .L0808936C @ =0x000020B8
    adds r4, r6, #0
    adds r4, #0x3b
    ldrb r2, [r4]
    lsrs r0, r2, #3
    movs r2, #3
    ands r0, r2
    lsls r0, r0, #2
    add r0, sp
    adds r0, #4
    ldr r2, [r0]
    adds r2, #7
    ldr r3, .L08089370 @ =0x08CC3488
    movs r0, #0x90
    lsls r0, r0, #8
    str r0, [sp]
    movs r0, #0xb
    bl PutSpriteExt
.L080892F6:
    str r4, [sp, #0x14]
    ldr r1, .L08089374 @ =0x08CC3550
    ldr r0, [r6, #0x2c]
    adds r0, #0x2f
    ldrb r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r3, [r0]
    movs r5, #0x90
    lsls r5, r5, #8
    str r5, [sp]
    movs r0, #0xd
    movs r1, #0x20
    movs r2, #8
    bl PutSpriteExt
    ldr r3, .L08089378 @ =0x08CC3490
    str r5, [sp]
    movs r0, #0xd
    movs r1, #0xa0
    movs r2, #0
    bl PutSpriteExt
    ldr r0, [r6, #0x2c]
    ldrh r1, [r0, #0x3e]
    ldr r0, .L0808937C @ =0x0200E668
    ldrb r2, [r0]
    movs r0, #0xa
    movs r3, #6
    bl UpdateMenuScrollBarConfig
    ldr r4, [r6, #0x2c]
    adds r0, r4, #0
    adds r0, #0x29
    ldrb r0, [r0]
    cmp r0, #2
    bls .L08089384
    ldr r1, .L08089380 @ =0x08CC3578
    adds r3, r4, #0
    adds r3, #0x2d
    adds r2, r4, #0
    adds r2, #0x2f
    ldrb r5, [r2]
    lsls r0, r5, #3
    adds r0, r0, r5
    ldrb r3, [r3]
    adds r0, r3, r0
    lsls r0, r0, #4
    adds r0, r0, r1
    ldrb r0, [r0, #8]
    subs r0, #2
    adds r1, r4, #0
    adds r1, #0x2c
    ldrb r1, [r1]
    lsls r1, r1, #4
    adds r1, #0x28
    bl PutUiHand
    b .L0808939A
    .align 2, 0
.L0808936C: .4byte 0x000020B8
.L08089370: .4byte 0x08CC3488
.L08089374: .4byte 0x08CC3550
.L08089378: .4byte 0x08CC3490
.L0808937C: .4byte 0x0200E668
.L08089380: .4byte 0x08CC3578
.L08089384:
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    lsls r2, r0, #4
    adds r2, #0x40
    ldr r3, .L080893E8 @ =0x08CC3498
    str r5, [sp]
    movs r0, #0xd
    movs r1, #4
    bl PutSpriteExt
.L0808939A:
    ldr r1, [r6, #0x2c]
    ldrh r0, [r6, #0x38]
    ldrh r2, [r1, #0x3e]
    cmp r0, r2
    bne .L080893AC
    movs r0, #0xf
    ands r0, r2
    cmp r0, #0
    beq .L080893F4
.L080893AC:
    ldr r0, .L080893EC @ =gPal
    ldr r1, .L080893F0 @ =0x02012970
    ldrh r1, [r1, #0x10]
    movs r3, #0xcf
    lsls r3, r3, #2
    adds r0, r0, r3
    strh r1, [r0]
    bl EnablePalSync
    adds r2, r6, #0
    adds r2, #0x3c
    movs r0, #0x20
    strb r0, [r2]
    ldr r0, [r6, #0x2c]
    ldrh r0, [r0, #0x3e]
    strh r0, [r6, #0x38]
    adds r0, r6, #0
    adds r0, #0x3a
    ldrb r1, [r0]
    str r2, [sp, #0x18]
    mov r8, r0
    cmp r1, #0
    bne .L08089430
    movs r0, #1
    bl func_08089038
    movs r0, #1
    mov r4, r8
    strb r0, [r4]
    b .L08089430
    .align 2, 0
.L080893E8: .4byte 0x08CC3498
.L080893EC: .4byte gPal
.L080893F0: .4byte 0x02012970
.L080893F4:
    ldr r2, .L080894D8 @ =gPal
    ldr r3, .L080894DC @ =0x02012970
    adds r4, r6, #0
    adds r4, #0x3c
    ldrb r5, [r4]
    lsrs r0, r5, #2
    movs r1, #0xf
    ands r0, r1
    lsls r0, r0, #1
    adds r0, r0, r3
    ldrh r0, [r0]
    movs r1, #0xcf
    lsls r1, r1, #2
    adds r2, r2, r1
    strh r0, [r2]
    bl EnablePalSync
    adds r0, r6, #0
    adds r0, #0x3a
    str r4, [sp, #0x18]
    mov r8, r0
    ldrb r2, [r0]
    cmp r2, #1
    bne .L08089430
    movs r0, #0
    bl func_08089038
    movs r0, #0
    mov r3, r8
    strb r0, [r3]
.L08089430:
    bl func_08025518
    ldrh r0, [r6, #0x38]
    lsrs r7, r0, #4
    movs r1, #0xf
    ands r0, r1
    rsbs r0, r0, #0
    mov sl, r0
    movs r5, #0
    ldr r0, .L080894E0 @ =0x0200E668
    movs r4, #0x30
    adds r4, r4, r6
    mov sb, r4
    ldrb r0, [r0]
    cmp r7, r0
    bge .L08089482
    ldr r1, .L080894E4 @ =0x0200CBF0
    adds r4, r7, #0
    lsls r0, r7, #2
    adds r0, r0, r1
    str r0, [sp, #0x1c]
.L0808945A:
    lsls r2, r5, #4
    mov r0, sl
    adds r0, #0x38
    adds r2, r2, r0
    ldr r1, [sp, #0x1c]
    ldm r1!, {r0}
    str r1, [sp, #0x1c]
    ldr r3, [r0]
    movs r0, #4
    movs r1, #8
    bl func_080260B4
    adds r4, #1
    adds r5, #1
    cmp r5, #5
    bgt .L08089482
    ldr r0, .L080894E0 @ =0x0200E668
    ldrb r0, [r0]
    cmp r4, r0
    blt .L0808945A
.L08089482:
    mov r2, r8
    ldrb r0, [r2]
    cmp r0, #0
    beq .L080894AE
    adds r3, r5, r7
    ldr r0, .L080894E0 @ =0x0200E668
    ldrb r0, [r0]
    cmp r3, r0
    bge .L080894AE
    lsls r2, r5, #4
    mov r0, sl
    adds r0, #0x38
    adds r2, r2, r0
    ldr r1, .L080894E4 @ =0x0200CBF0
    lsls r0, r3, #2
    adds r0, r0, r1
    ldr r0, [r0]
    ldr r3, [r0]
    movs r0, #4
    movs r1, #8
    bl func_080260B4
.L080894AE:
    ldr r0, [r6, #0x2c]
    adds r1, r0, #0
    adds r1, #0x2f
    adds r2, r0, #0
    adds r2, #0x2e
    ldrb r1, [r1]
    ldrb r2, [r2]
    cmp r1, r2
    bhs .L080894E8
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #3
    beq .L080894E8
    mov r3, sb
    ldrb r1, [r3]
    movs r0, #1
    movs r2, #1
    bl func_08088E80
    b .L080894F4
    .align 2, 0
.L080894D8: .4byte gPal
.L080894DC: .4byte 0x02012970
.L080894E0: .4byte 0x0200E668
.L080894E4: .4byte 0x0200CBF0
.L080894E8:
    mov r4, sb
    ldrb r1, [r4]
    movs r0, #1
    movs r2, #0
    bl func_08088E80
.L080894F4:
    ldr r0, [r6, #0x2c]
    adds r1, r0, #0
    adds r1, #0x2f
    ldrb r1, [r1]
    cmp r1, #1
    bls .L08089516
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #3
    beq .L08089516
    mov r5, sb
    ldrb r1, [r5]
    movs r0, #0
    movs r2, #1
    bl func_08088E80
    b .L08089522
.L08089516:
    mov r0, sb
    ldrb r1, [r0]
    movs r0, #0
    movs r2, #0
    bl func_08088E80
.L08089522:
    mov r1, sb
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x1b
    cmp r0, #5
    bls .L08089536
    movs r0, #0
    strb r0, [r1]
.L08089536:
    ldr r2, [sp, #0x14]
    ldrb r0, [r2]
    adds r0, #1
    strb r0, [r2]
    ldr r3, [sp, #0x18]
    ldrb r0, [r3]
    adds r0, #1
    strb r0, [r3]
    add sp, #0x20
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0808927C

    thumb_func_start func_08089558
func_08089558: @ 0x08089558
    bx lr
    func_end func_08089558

    thumb_func_start func_0808955C
func_0808955C: @ 0x0808955C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r7, r0, #0
    mov r8, r1
    ldr r0, [r7, #0xc]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    bne .L0808957A
    mov r1, r8
    adds r1, #0x3b
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
.L0808957A:
    ldr r5, .L0808965C @ =0x0200C8F0
    ldr r4, .L08089660 @ =0x0200E668
    ldrb r1, [r4]
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #2
    adds r0, r0, r5
    str r7, [r0]
    movs r1, #1
    rsbs r1, r1, #0
    adds r0, r7, #0
    bl BattleGenerateUiStats
    ldrb r0, [r4]
    lsls r1, r0, #1
    adds r1, r1, r0
    lsls r1, r1, #2
    adds r1, r1, r5
    ldr r3, .L08089664 @ =0x0203A3F0
    adds r0, r3, #0
    adds r0, #0x5a
    ldrh r0, [r0]
    adds r0, #1
    movs r2, #0xff
    ands r0, r2
    subs r0, #1
    strh r0, [r1, #4]
    ldrb r0, [r4]
    lsls r1, r0, #1
    adds r1, r1, r0
    lsls r1, r1, #2
    adds r1, r1, r5
    adds r0, r3, #0
    adds r0, #0x60
    ldrh r0, [r0]
    adds r0, #1
    ands r0, r2
    subs r0, #1
    strh r0, [r1, #6]
    ldrb r0, [r4]
    lsls r1, r0, #1
    adds r1, r1, r0
    lsls r1, r1, #2
    adds r1, r1, r5
    adds r0, r3, #0
    adds r0, #0x62
    ldrh r0, [r0]
    adds r0, #1
    ands r0, r2
    subs r0, #1
    strh r0, [r1, #8]
    adds r0, r7, #0
    bl GetUnitSupporterCount
    adds r5, r0, #0
    movs r6, #0
    movs r4, #0
    cmp r6, r5
    bge .L08089606
.L080895F0:
    adds r0, r7, #0
    adds r1, r4, #0
    bl CanUnitSupportNow
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08089600
    adds r6, #1
.L08089600:
    adds r4, #1
    cmp r4, r5
    blt .L080895F0
.L08089606:
    cmp r6, #3
    ble .L08089620
    mov r5, r8
    adds r5, #0x2e
    ldrb r4, [r5]
    subs r0, r6, #1
    movs r1, #3
    bl __divsi3
    adds r0, #6
    cmp r4, r0
    bge .L08089620
    strb r0, [r5]
.L08089620:
    ldr r4, .L0808965C @ =0x0200C8F0
    ldr r3, .L08089660 @ =0x0200E668
    ldrb r1, [r3]
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #2
    adds r0, r0, r4
    strb r6, [r0, #0xa]
    ldr r0, .L08089668 @ =0x0200CBF0
    ldrb r1, [r3]
    lsls r2, r1, #2
    adds r2, r2, r0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #2
    adds r0, r0, r4
    str r0, [r2]
    ldrb r0, [r3]
    adds r0, #1
    strb r0, [r3]
    adds r0, r7, #0
    bl GetUnitSMSId
    bl UseUnitSprite
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808965C: .4byte 0x0200C8F0
.L08089660: .4byte 0x0200E668
.L08089664: .4byte 0x0203A3F0
.L08089668: .4byte 0x0200CBF0
    func_end func_0808955C

    thumb_func_start func_0808966C
func_0808966C: @ 0x0808966C
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    ldr r1, .L080896C0 @ =0x0200E668
    movs r0, #0
    strb r0, [r1]
    adds r0, r6, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #1
    bne .L080896C8
    ldr r0, .L080896C4 @ =gPlaySt
    ldrb r0, [r0, #0xf]
    adds r5, r0, #1
    adds r0, #0x40
    cmp r5, r0
    bge .L08089704
.L0808968C:
    adds r0, r5, #0
    bl GetUnit
    adds r4, r0, #0
    cmp r4, #0
    beq .L080896B2
    ldr r0, [r4]
    cmp r0, #0
    beq .L080896B2
    adds r0, r4, #0
    bl IsUnitInCurrentRoster
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080896B2
    adds r0, r4, #0
    adds r1, r6, #0
    bl func_0808955C
.L080896B2:
    adds r5, #1
    ldr r0, .L080896C4 @ =gPlaySt
    ldrb r0, [r0, #0xf]
    adds r0, #0x40
    cmp r5, r0
    blt .L0808968C
    b .L08089704
    .align 2, 0
.L080896C0: .4byte 0x0200E668
.L080896C4: .4byte gPlaySt
.L080896C8:
    ldr r0, .L080896D0 @ =gPlaySt
    ldrb r0, [r0, #0xf]
    adds r4, r0, #1
    b .L080896FE
    .align 2, 0
.L080896D0: .4byte gPlaySt
.L080896D4:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L080896F8
    ldr r0, [r2]
    cmp r0, #0
    beq .L080896F8
    ldr r0, [r2, #0xc]
    ldr r1, .L0808970C @ =0x0001000C
    ands r0, r1
    cmp r0, #0
    bne .L080896F8
    adds r0, r2, #0
    adds r1, r6, #0
    bl func_0808955C
.L080896F8:
    adds r4, #1
    ldr r0, .L08089710 @ =gPlaySt
    ldrb r0, [r0, #0xf]
.L080896FE:
    adds r0, #0x40
    cmp r4, r0
    blt .L080896D4
.L08089704:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0808970C: .4byte 0x0001000C
.L08089710: .4byte gPlaySt
    func_end func_0808966C

    thumb_func_start func_08089714
func_08089714: @ 0x08089714
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    ldr r1, .L08089758 @ =0x0200E668
    movs r0, #0
    strb r0, [r1]
    adds r0, r6, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #1
    bne .L0808975C
    movs r5, #1
.L0808972A:
    adds r0, r5, #0
    bl GetUnit
    adds r4, r0, #0
    cmp r4, #0
    beq .L08089750
    ldr r0, [r4]
    cmp r0, #0
    beq .L08089750
    adds r0, r4, #0
    bl IsUnitInCurrentRoster
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08089750
    adds r0, r4, #0
    adds r1, r6, #0
    bl func_0808955C
.L08089750:
    adds r5, #1
    cmp r5, #0x3f
    ble .L0808972A
    b .L08089788
    .align 2, 0
.L08089758: .4byte 0x0200E668
.L0808975C:
    movs r4, #1
.L0808975E:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L08089782
    ldr r0, [r2]
    cmp r0, #0
    beq .L08089782
    ldr r0, [r2, #0xc]
    ldr r1, .L08089790 @ =0x0001000C
    ands r0, r1
    cmp r0, #0
    bne .L08089782
    adds r0, r2, #0
    adds r1, r6, #0
    bl func_0808955C
.L08089782:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0808975E
.L08089788:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08089790: .4byte 0x0001000C
    func_end func_08089714

    thumb_func_start func_08089794
func_08089794: @ 0x08089794
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    mov r8, r0
    ldr r2, .L08089878 @ =gDispIo
    movs r6, #1
    ldrb r0, [r2, #1]
    orrs r0, r6
    movs r1, #2
    orrs r0, r1
    movs r1, #4
    orrs r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r2, #1]
    movs r0, #0
    bl SetOnVMatch
    movs r0, #0
    bl InitBgs
    bl ResetText
    bl ResetTextFont
    bl ClearIcons
    bl ApplyUnitSpritePalettes
    movs r4, #0
    str r4, [sp, #4]
    ldr r1, .L0808987C @ =0x02022BC0
    ldr r2, .L08089880 @ =0x01000008
    add r0, sp, #4
    bl CpuFastSet
    bl ApplySystemObjectsGraphics
    mov r0, r8
    bl StartGreenText
    mov r0, r8
    adds r0, #0x3b
    strb r4, [r0]
    subs r0, #0xd
    movs r5, #6
    strb r5, [r0]
    mov r0, r8
    bl func_08089714
    mov r0, r8
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #1
    bne .L08089828
    mov r0, r8
    adds r0, #0x2a
    mov r1, r8
    adds r1, #0x32
    str r1, [sp, #0x18]
    mov r2, r8
    adds r2, #0x29
    str r2, [sp, #0xc]
    movs r1, #0x2f
    add r1, r8
    mov sl, r1
    ldrb r0, [r0]
    cmp r0, #1
    bne .L080898A0
.L08089828:
    ldr r4, .L08089884 @ =gPlaySt
    ldrb r1, [r4, #0x1a]
    mov r3, r8
    adds r3, #0x34
    mov r2, r8
    adds r2, #0x32
    str r2, [sp, #0x18]
    cmp r1, #0
    beq .L0808984C
    lsrs r0, r1, #7
    ands r0, r6
    adds r2, #1
    strb r0, [r2]
    strb r0, [r3]
    movs r0, #0x7f
    ands r1, r0
    ldr r6, [sp, #0x18]
    strb r1, [r6]
.L0808984C:
    mov r0, r8
    adds r0, #0x29
    str r0, [sp, #0xc]
    movs r0, #0x2f
    add r0, r8
    mov sl, r0
    ldr r1, [sp, #0xc]
    ldrb r1, [r1]
    cmp r1, #4
    beq .L08089896
    ldrb r0, [r0]
    cmp r0, #0
    beq .L08089896
    ldrb r4, [r4, #0x19]
    lsrs r1, r4, #4
    cmp r1, #0
    beq .L08089896
    cmp r1, #6
    bls .L08089888
    mov r2, sl
    strb r5, [r2]
    b .L0808988C
    .align 2, 0
.L08089878: .4byte gDispIo
.L0808987C: .4byte 0x02022BC0
.L08089880: .4byte 0x01000008
.L08089884: .4byte gPlaySt
.L08089888:
    mov r6, sl
    strb r1, [r6]
.L0808988C:
    mov r1, sl
    ldrb r0, [r1]
    mov r1, r8
    adds r1, #0x36
    strb r0, [r1]
.L08089896:
    ldr r2, [sp, #0x18]
    ldrb r0, [r2]
    ldrb r1, [r3]
    bl func_0808B5E0
.L080898A0:
    ldr r0, .L0808997C @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r4, .L08089980 @ =gBg1Tm
    adds r0, r4, #0
    movs r1, #0
    bl TmFill
    ldr r0, .L08089984 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    bl InitIcons
    movs r0, #4
    bl ApplyIconPalettes
    bl UnpackUiWindowFrameGraphics
    ldr r0, .L08089988 @ =0x0840D3F8
    ldr r1, .L0808998C @ =0x06014800
    bl Decompress
    ldr r0, .L08089990 @ =0x0840DCE4
    movs r1, #0xc8
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    bl func_08090F30
    ldr r1, .L08089994 @ =0x0840D304
    movs r2, #0x80
    lsls r2, r2, #5
    adds r0, r4, #0
    bl TmApplyCompressedTsa
    movs r4, #0
    mov r6, r8
    adds r6, #0x2e
    str r6, [sp, #0x14]
    mov r0, r8
    adds r0, #0x39
    str r0, [sp, #8]
    mov r1, r8
    adds r1, #0x2b
    str r1, [sp, #0x10]
    ldr r6, .L08089998 @ =0x0200D5A8
    movs r2, #0x10
    adds r2, r2, r6
    mov sb, r2
    adds r5, r6, #0
    movs r7, #0
.L0808990C:
    lsls r0, r4, #3
    ldr r1, .L0808999C @ =0x0200D570
    adds r0, r0, r1
    movs r1, #5
    bl InitText
    adds r0, r5, #0
    movs r1, #7
    bl InitTextDb
    adds r0, r6, #0
    adds r0, #8
    adds r0, r7, r0
    movs r1, #7
    bl InitText
    mov r0, sb
    movs r1, #5
    bl InitText
    movs r0, #0x18
    add sb, r0
    adds r5, #0x18
    adds r7, #0x18
    adds r4, #1
    cmp r4, #6
    ble .L0808990C
    ldr r0, .L080899A0 @ =0x0200D650
    movs r1, #4
    bl InitText
    ldr r0, .L080899A4 @ =0x0200D658
    movs r1, #0x14
    bl InitText
    ldr r0, .L080899A8 @ =0x0200D660
    movs r1, #4
    bl InitText
    ldr r1, [sp, #0x18]
    ldrb r0, [r1]
    bl func_08088CD4
    ldr r2, [sp, #0xc]
    ldrb r2, [r2]
    cmp r2, #4
    bne .L080899AC
    mov r0, r8
    movs r1, #0
    bl func_08088F3C
    movs r0, #0
    ldr r6, [sp, #0xc]
    strb r0, [r6]
    b .L080899BC
    .align 2, 0
.L0808997C: .4byte gBg0Tm
.L08089980: .4byte gBg1Tm
.L08089984: .4byte gBg2Tm
.L08089988: .4byte 0x0840D3F8
.L0808998C: .4byte 0x06014800
.L08089990: .4byte 0x0840DCE4
.L08089994: .4byte 0x0840D304
.L08089998: .4byte 0x0200D5A8
.L0808999C: .4byte 0x0200D570
.L080899A0: .4byte 0x0200D650
.L080899A4: .4byte 0x0200D658
.L080899A8: .4byte 0x0200D660
.L080899AC:
    ldr r0, [sp, #8]
    ldrb r0, [r0]
    cmp r0, #1
    bne .L080899BC
    mov r0, r8
    movs r1, #1
    bl func_08088F3C
.L080899BC:
    movs r1, #0
    movs r0, #0
    mov r2, r8
    strh r0, [r2, #0x3c]
    ldr r6, [sp, #0x10]
    strb r1, [r6]
    ldr r4, .L08089A10 @ =0x0200D650
    adds r0, r4, #0
    bl ClearText
    adds r0, r4, #0
    movs r1, #0
    bl Text_SetCursor
    adds r0, r4, #0
    movs r1, #0
    bl Text_SetColor
    ldr r0, .L08089A14 @ =0x000010F2
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r4, #0
    bl Text_DrawString
    ldr r1, .L08089A18 @ =0x02023DA6
    adds r0, r4, #0
    bl PutText
    ldr r1, .L08089A1C @ =0x0200E66C
    movs r2, #0xff
    adds r0, r1, #0
    adds r0, #0x4c
.L080899FE:
    str r2, [r0]
    subs r0, #4
    cmp r0, r1
    bge .L080899FE
    mov r0, r8
    ldrh r0, [r0, #0x3e]
    lsrs r4, r0, #4
    adds r0, r4, #6
    b .L08089A3E
    .align 2, 0
.L08089A10: .4byte 0x0200D650
.L08089A14: .4byte 0x000010F2
.L08089A18: .4byte 0x02023DA6
.L08089A1C: .4byte 0x0200E66C
.L08089A20:
    lsls r1, r4, #0x18
    lsrs r1, r1, #0x18
    mov r2, sl
    ldrb r3, [r2]
    movs r0, #1
    str r0, [sp]
    mov r0, r8
    ldr r2, .L08089B58 @ =gBg0Tm
    bl func_0808AD00
    adds r4, #1
    mov r6, r8
    ldrh r6, [r6, #0x3e]
    lsrs r0, r6, #4
    adds r0, #6
.L08089A3E:
    cmp r4, r0
    bge .L08089A4A
    ldr r0, .L08089B5C @ =0x0200E668
    ldrb r0, [r0]
    cmp r4, r0
    blt .L08089A20
.L08089A4A:
    ldr r1, [sp, #0x14]
    ldrb r0, [r1]
    mov r2, sl
    ldrb r1, [r2]
    movs r2, #1
    bl func_0808AC90
    ldr r7, .L08089B60 @ =gDispIo
    movs r0, #0x20
    ldrb r6, [r7, #1]
    orrs r0, r6
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r7, #1]
    adds r1, r7, #0
    adds r1, #0x2d
    movs r5, #0x10
    movs r0, #0x10
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x38
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xe0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x98
    strb r0, [r1]
    adds r2, r7, #0
    adds r2, #0x34
    movs r0, #1
    mov sb, r0
    ldrb r0, [r2]
    mov r1, sb
    orrs r0, r1
    movs r4, #2
    orrs r0, r4
    movs r3, #4
    orrs r0, r3
    movs r1, #8
    orrs r0, r1
    orrs r0, r5
    strb r0, [r2]
    adds r2, #2
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r6, [r2]
    ands r0, r6
    orrs r0, r4
    orrs r0, r3
    orrs r0, r1
    orrs r0, r5
    strb r0, [r2]
    movs r0, #0xf
    bl EnableBgSync
    movs r0, #3
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #2
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    mov r0, r8
    ldrh r2, [r0, #0x3e]
    subs r2, #0x38
    movs r0, #0xff
    ands r2, r0
    movs r0, #0
    movs r1, #0
    bl SetBgOffset
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r7, #0xc]
    ands r0, r2
    strb r0, [r7, #0xc]
    adds r0, r1, #0
    ldrb r6, [r7, #0x10]
    ands r0, r6
    orrs r0, r4
    strb r0, [r7, #0x10]
    ldrb r0, [r7, #0x14]
    ands r1, r0
    mov r2, sb
    orrs r1, r2
    strb r1, [r7, #0x14]
    movs r0, #3
    ldrb r6, [r7, #0x18]
    orrs r0, r6
    strb r0, [r7, #0x18]
    ldr r0, .L08089B64 @ =0x0840D224
    ldr r1, .L08089B68 @ =0x02023960
    bl Decompress
    ldr r0, .L08089B6C @ =0x08405B0C
    movs r1, #0xf0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L08089B70 @ =0x08CC3404
    mov r1, r8
    bl Proc_Start
    mov r1, r8
    str r0, [r1, #0x40]
    ldr r2, [sp, #8]
    ldrb r2, [r2]
    cmp r2, #1
    bne .L08089B74
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08089B74
    movs r0, #0
    movs r1, #0xa
    bl StartPrepMuralBackground
    mov r6, r8
    str r0, [r6, #0x44]
    b .L08089B82
    .align 2, 0
.L08089B58: .4byte gBg0Tm
.L08089B5C: .4byte 0x0200E668
.L08089B60: .4byte gDispIo
.L08089B64: .4byte 0x0840D224
.L08089B68: .4byte 0x02023960
.L08089B6C: .4byte 0x08405B0C
.L08089B70: .4byte 0x08CC3404
.L08089B74:
    movs r0, #0
    movs r1, #0
    movs r2, #0xa
    bl StartMuralBackgroundAlt
    mov r1, r8
    str r0, [r1, #0x44]
.L08089B82:
    movs r1, #1
    rsbs r1, r1, #0
    movs r0, #0
    bl LoadHelpBoxGfx
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08089794

    thumb_func_start func_08089B9C
func_08089B9C: @ 0x08089B9C
    push {lr}
    adds r3, r0, #0
    adds r0, #0x29
    movs r1, #0
    strb r1, [r0]
    adds r0, #8
    movs r2, #1
    strb r2, [r0]
    subs r0, #5
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #3
    strb r1, [r0]
    adds r0, #9
    ldrb r0, [r0]
    cmp r0, #3
    bne .L08089BC8
    adds r0, r3, #0
    adds r0, #0x2f
    strb r1, [r0]
    b .L08089BCE
.L08089BC8:
    adds r0, r3, #0
    adds r0, #0x2f
    strb r2, [r0]
.L08089BCE:
    ldrb r0, [r0]
    adds r2, r3, #0
    adds r2, #0x36
    movs r1, #0
    strb r0, [r2]
    movs r2, #0
    strh r1, [r3, #0x3e]
    adds r1, r3, #0
    adds r1, #0x32
    movs r0, #1
    strb r0, [r1]
    subs r1, #8
    strb r2, [r1]
    adds r1, #9
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x34
    strb r2, [r0]
    adds r0, #1
    strb r2, [r0]
    adds r0, r3, #0
    bl func_08089794
    pop {r0}
    bx r0
    func_end func_08089B9C

    thumb_func_start func_08089C00
func_08089C00: @ 0x08089C00
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r2, r0, #0
    adds r5, r1, #0
    adds r0, r5, #0
    adds r0, #0x3a
    adds r6, r5, #0
    adds r6, #0x3b
    ldrb r0, [r0]
    ldrb r1, [r6]
    cmp r0, r1
    bls .L08089C88
    ldr r0, [r2, #0xc]
    movs r1, #0xb
    rsbs r1, r1, #0
    ands r0, r1
    str r0, [r2, #0xc]
    ldr r0, [r2]
    ldrb r0, [r0, #4]
    bl RegisterSioPid
    ldrh r0, [r5, #0x3e]
    lsrs r4, r0, #4
    adds r0, r4, #6
    b .L08089C50
.L08089C32:
    lsls r1, r4, #0x18
    lsrs r1, r1, #0x18
    adds r0, r5, #0
    adds r0, #0x2f
    ldrb r3, [r0]
    movs r0, #1
    str r0, [sp]
    adds r0, r5, #0
    ldr r2, .L08089C78 @ =gBg0Tm
    bl func_0808AD00
    adds r4, #1
    ldrh r1, [r5, #0x3e]
    lsrs r0, r1, #4
    adds r0, #6
.L08089C50:
    cmp r4, r0
    bge .L08089C5C
    ldr r0, .L08089C7C @ =0x0200E668
    ldrb r0, [r0]
    cmp r4, r0
    blt .L08089C32
.L08089C5C:
    ldrb r0, [r6]
    adds r0, #1
    strb r0, [r6]
    ldr r0, .L08089C80 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08089C9C
    ldr r0, .L08089C84 @ =0x0000038A
    bl m4aSongNumStart
    b .L08089C9C
    .align 2, 0
.L08089C78: .4byte gBg0Tm
.L08089C7C: .4byte 0x0200E668
.L08089C80: .4byte gPlaySt
.L08089C84: .4byte 0x0000038A
.L08089C88:
    ldr r0, .L08089CA4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08089C9C
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
.L08089C9C:
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08089CA4: .4byte gPlaySt
    func_end func_08089C00

    thumb_func_start func_08089CA8
func_08089CA8: @ 0x08089CA8
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r4, r0, #0
    adds r5, r1, #0
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    bl IsCharacterForceDeployed
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08089D30
    ldr r0, [r4, #0xc]
    movs r1, #0xa
    orrs r0, r1
    str r0, [r4, #0xc]
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    bl RemoveSioPid
    ldrh r0, [r5, #0x3e]
    lsrs r4, r0, #4
    adds r0, r4, #6
    adds r6, r5, #0
    adds r6, #0x3b
    b .L08089CF8
.L08089CDA:
    lsls r1, r4, #0x18
    lsrs r1, r1, #0x18
    adds r0, r5, #0
    adds r0, #0x2f
    ldrb r3, [r0]
    movs r0, #1
    str r0, [sp]
    adds r0, r5, #0
    ldr r2, .L08089D20 @ =gBg0Tm
    bl func_0808AD00
    adds r4, #1
    ldrh r1, [r5, #0x3e]
    lsrs r0, r1, #4
    adds r0, #6
.L08089CF8:
    cmp r4, r0
    bge .L08089D04
    ldr r0, .L08089D24 @ =0x0200E668
    ldrb r0, [r0]
    cmp r4, r0
    blt .L08089CDA
.L08089D04:
    ldrb r0, [r6]
    subs r0, #1
    strb r0, [r6]
    ldr r0, .L08089D28 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08089D44
    ldr r0, .L08089D2C @ =0x0000038B
    bl m4aSongNumStart
    b .L08089D44
    .align 2, 0
.L08089D20: .4byte gBg0Tm
.L08089D24: .4byte 0x0200E668
.L08089D28: .4byte gPlaySt
.L08089D2C: .4byte 0x0000038B
.L08089D30:
    ldr r0, .L08089D4C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08089D44
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
.L08089D44:
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08089D4C: .4byte gPlaySt
    func_end func_08089CA8

    thumb_func_start func_08089D50
func_08089D50: @ 0x08089D50
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r0, #0x30
    ldr r1, .L08089D7C @ =0x0200CBF0
    ldrb r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r0, [r0]
    ldr r5, [r0]
    ldr r1, [r5, #0xc]
    movs r0, #0x80
    lsls r0, r0, #0x12
    ands r0, r1
    cmp r0, #0
    beq .L08089D84
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    lsls r1, r0, #4
    adds r1, #0x38
    ldr r2, .L08089D80 @ =0x000003B1
    b .L08089DAE
    .align 2, 0
.L08089D7C: .4byte 0x0200CBF0
.L08089D80: .4byte 0x000003B1
.L08089D84:
    movs r0, #8
    ands r1, r0
    cmp r1, #0
    beq .L08089DC6
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08089DBC
    adds r0, r5, #0
    bl func_08090DB0
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08089DBC
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    lsls r1, r0, #4
    adds r1, #0x38
    ldr r2, .L08089DB8 @ =0x000003AD
.L08089DAE:
    movs r0, #0
    adds r3, r4, #0
    bl func_08090D20
    b .L08089DCE
    .align 2, 0
.L08089DB8: .4byte 0x000003AD
.L08089DBC:
    adds r0, r5, #0
    adds r1, r4, #0
    bl func_08089C00
    b .L08089DCE
.L08089DC6:
    adds r0, r5, #0
    adds r1, r4, #0
    bl func_08089CA8
.L08089DCE:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08089D50

    thumb_func_start func_08089DD4
func_08089DD4: @ 0x08089DD4
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    adds r2, r1, #0
    ldr r0, [r6]
    ldr r1, [r6, #4]
    ldr r0, [r0, #0x28]
    ldr r1, [r1, #0x28]
    orrs r0, r1
    movs r1, #0x80
    lsls r1, r1, #2
    ands r0, r1
    cmp r0, #0
    beq .L08089E08
    ldr r0, .L08089E04 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08089E62
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L08089E62
    .align 2, 0
.L08089E04: .4byte gPlaySt
.L08089E08:
    ldr r4, [r6, #0xc]
    movs r5, #0xc0
    lsls r5, r5, #8
    adds r0, r4, #0
    ands r0, r5
    lsrs r1, r0, #0xe
    adds r0, r1, r2
    adds r0, #3
    movs r1, #3
    bl __modsi3
    lsls r1, r0, #0xe
    ldr r0, .L08089E44 @ =0xFFFF3FFF
    ands r4, r0
    orrs r4, r1
    str r4, [r6, #0xc]
    ands r1, r5
    cmp r1, #0
    beq .L08089E50
    ldr r0, .L08089E48 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08089E62
    ldr r0, .L08089E4C @ =0x0000038A
    bl m4aSongNumStart
    b .L08089E62
    .align 2, 0
.L08089E44: .4byte 0xFFFF3FFF
.L08089E48: .4byte gPlaySt
.L08089E4C: .4byte 0x0000038A
.L08089E50:
    ldr r0, .L08089E68 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08089E62
    ldr r0, .L08089E6C @ =0x0000038B
    bl m4aSongNumStart
.L08089E62:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08089E68: .4byte gPlaySt
.L08089E6C: .4byte 0x0000038B
    func_end func_08089DD4

    thumb_func_start func_08089E70
func_08089E70: @ 0x08089E70
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    adds r5, r0, #0
    ldr r2, .L08089E98 @ =gpKeySt
    ldr r1, [r2]
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r1, [r1, #4]
    ands r0, r1
    mov ip, r2
    cmp r0, #0
    beq .L08089E9C
    adds r1, r5, #0
    adds r1, #0x31
    movs r0, #2
    b .L08089EA2
    .align 2, 0
.L08089E98: .4byte gpKeySt
.L08089E9C:
    adds r1, r5, #0
    adds r1, #0x31
    movs r0, #1
.L08089EA2:
    strb r0, [r1]
    mov r8, r1
    mov r0, ip
    ldr r3, [r0]
    ldrh r4, [r3, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r4
    lsls r0, r0, #0x10
    lsrs r7, r0, #0x10
    cmp r7, #0
    beq .L08089EC4
    adds r0, r5, #0
    movs r1, #3
    bl Proc_Goto
    b .L0808A206
.L08089EC4:
    movs r1, #1
    mov sb, r1
    mov r6, sb
    ands r6, r4
    cmp r6, #0
    beq .L08089F34
    adds r0, r5, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #1
    beq .L08089EEC
    cmp r0, #1
    bgt .L08089EE4
    cmp r0, #0
    beq .L08089EF4
    b .L0808A206
.L08089EE4:
    cmp r0, #3
    bne .L08089EEA
    b .L08089FEA
.L08089EEA:
    b .L0808A206
.L08089EEC:
    adds r0, r5, #0
    bl func_08089D50
    b .L0808A206
.L08089EF4:
    ldr r1, .L08089F28 @ =0x0200CBF0
    adds r0, r5, #0
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r0, [r0]
    ldr r0, [r0]
    ldrb r0, [r0, #0xb]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl SetStatScreenLastUnitId
    ldr r0, .L08089F2C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08089F20
    ldr r0, .L08089F30 @ =0x0000038A
    bl m4aSongNumStart
.L08089F20:
    adds r0, r5, #0
    bl Proc_Break
    b .L0808A206
    .align 2, 0
.L08089F28: .4byte 0x0200CBF0
.L08089F2C: .4byte gPlaySt
.L08089F30: .4byte 0x0000038A
.L08089F34:
    ldrh r1, [r3, #6]
    movs r2, #0x20
    adds r0, r2, #0
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r7, r0, #0x10
    cmp r7, #0
    beq .L08089FCC
    adds r0, r5, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #3
    bne .L08089F88
    adds r0, r2, #0
    ands r0, r4
    cmp r0, #0
    bne .L08089F58
    b .L0808A206
.L08089F58:
    ldr r1, .L08089F80 @ =0x0200CBF0
    adds r4, r5, #0
    adds r4, #0x30
    ldrb r3, [r4]
    lsls r0, r3, #2
    adds r0, r0, r1
    ldr r0, [r0]
    ldr r0, [r0]
    movs r1, #1
    rsbs r1, r1, #0
    bl func_08089DD4
    ldrb r1, [r4]
    ldr r2, .L08089F84 @ =gBg0Tm
    adds r0, r5, #0
    adds r0, #0x2f
    ldrb r3, [r0]
    str r6, [sp]
    b .L0808A00C
    .align 2, 0
.L08089F80: .4byte 0x0200CBF0
.L08089F84: .4byte gBg0Tm
.L08089F88:
    adds r0, r5, #0
    adds r0, #0x2f
    ldrb r0, [r0]
    cmp r0, #1
    bhi .L08089F94
    b .L0808A206
.L08089F94:
    adds r1, r5, #0
    adds r1, #0x36
    ldrb r0, [r1]
    subs r0, #1
    strb r0, [r1]
    adds r0, r5, #0
    movs r1, #2
    bl Proc_Goto
    adds r0, r5, #0
    adds r0, #0x2d
    strb r6, [r0]
    ldr r0, .L08089FC4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L08089FBA
    b .L0808A206
.L08089FBA:
    ldr r0, .L08089FC8 @ =0x0000038F
    bl m4aSongNumStart
    b .L0808A206
    .align 2, 0
.L08089FC4: .4byte gPlaySt
.L08089FC8: .4byte 0x0000038F
.L08089FCC:
    movs r6, #0x10
    adds r0, r6, #0
    ands r0, r1
    cmp r0, #0
    beq .L0808A064
    adds r0, r5, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #3
    bne .L0808A01C
    adds r0, r6, #0
    ands r0, r4
    cmp r0, #0
    bne .L08089FEA
    b .L0808A206
.L08089FEA:
    ldr r1, .L0808A014 @ =0x0200CBF0
    adds r4, r5, #0
    adds r4, #0x30
    ldrb r2, [r4]
    lsls r0, r2, #2
    adds r0, r0, r1
    ldr r0, [r0]
    ldr r0, [r0]
    movs r1, #1
    bl func_08089DD4
    ldrb r1, [r4]
    ldr r2, .L0808A018 @ =gBg0Tm
    adds r0, r5, #0
    adds r0, #0x2f
    ldrb r3, [r0]
    str r7, [sp]
.L0808A00C:
    adds r0, r5, #0
    bl func_0808AD00
    b .L0808A206
    .align 2, 0
.L0808A014: .4byte 0x0200CBF0
.L0808A018: .4byte gBg0Tm
.L0808A01C:
    adds r0, r5, #0
    adds r0, #0x2f
    adds r1, r5, #0
    adds r1, #0x2e
    ldrb r0, [r0]
    ldrb r1, [r1]
    cmp r0, r1
    blo .L0808A02E
    b .L0808A206
.L0808A02E:
    adds r1, r5, #0
    adds r1, #0x36
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
    adds r0, r5, #0
    adds r0, #0x2d
    strb r7, [r0]
    ldr r0, .L0808A05C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A050
    ldr r0, .L0808A060 @ =0x0000038F
    bl m4aSongNumStart
.L0808A050:
    adds r0, r5, #0
    movs r1, #2
    bl Proc_Goto
    b .L0808A206
    .align 2, 0
.L0808A05C: .4byte gPlaySt
.L0808A060: .4byte 0x0000038F
.L0808A064:
    movs r7, #0x40
    adds r0, r7, #0
    ands r0, r1
    cmp r0, #0
    bne .L0808A084
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r1, [r3, #4]
    ands r0, r1
    cmp r0, #0
    beq .L0808A14E
    adds r0, r7, #0
    ldrh r3, [r3, #0x10]
    ands r0, r3
    cmp r0, #0
    beq .L0808A14E
.L0808A084:
    adds r6, r5, #0
    adds r6, #0x30
    ldrb r0, [r6]
    cmp r0, #0
    bne .L0808A0BC
    adds r0, r7, #0
    ands r0, r4
    cmp r0, #0
    bne .L0808A098
    b .L0808A206
.L0808A098:
    ldr r0, .L0808A0B4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A0AA
    ldr r0, .L0808A0B8 @ =0x00000386
    bl m4aSongNumStart
.L0808A0AA:
    adds r1, r5, #0
    adds r1, #0x29
    movs r0, #3
    strb r0, [r1]
    b .L0808A206
    .align 2, 0
.L0808A0B4: .4byte gPlaySt
.L0808A0B8: .4byte 0x00000386
.L0808A0BC:
    subs r0, #1
    strb r0, [r6]
    ldr r0, .L0808A13C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A0D2
    ldr r0, .L0808A140 @ =0x00000386
    bl m4aSongNumStart
.L0808A0D2:
    adds r0, r5, #0
    adds r0, #0x2c
    ldrb r1, [r0]
    adds r4, r0, #0
    cmp r1, #1
    bhi .L0808A148
    ldrh r2, [r5, #0x3e]
    lsrs r0, r2, #4
    cmp r0, #0
    beq .L0808A148
    cmp r1, #0
    bne .L0808A0F4
    ldrb r0, [r6]
    adds r0, #1
    strb r0, [r6]
    movs r0, #1
    strb r0, [r4]
.L0808A0F4:
    ldrh r3, [r5, #0x3e]
    lsrs r1, r3, #4
    subs r1, #1
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x18
    ldr r2, .L0808A144 @ =gBg0Tm
    adds r0, r5, #0
    adds r0, #0x2f
    ldrb r3, [r0]
    mov r0, sb
    str r0, [sp]
    adds r0, r5, #0
    bl func_0808AD00
    adds r1, r5, #0
    adds r1, #0x29
    movs r0, #2
    strb r0, [r1]
    mov r1, r8
    ldrb r1, [r1]
    lsls r2, r1, #2
    ldrh r3, [r5, #0x3e]
    subs r2, r3, r2
    strh r2, [r5, #0x3e]
    subs r2, #0x38
    movs r0, #0xff
    ands r2, r0
    movs r0, #0
    movs r1, #0
    bl SetBgOffset
    ldrb r0, [r4]
    cmp r0, #0
    bne .L0808A206
    b .L0808A202
    .align 2, 0
.L0808A13C: .4byte gPlaySt
.L0808A140: .4byte 0x00000386
.L0808A144: .4byte gBg0Tm
.L0808A148:
    ldrb r0, [r4]
    subs r0, #1
    b .L0808A204
.L0808A14E:
    mov r0, ip
    ldr r2, [r0]
    movs r1, #0x80
    adds r0, r1, #0
    ldrh r3, [r2, #6]
    ands r0, r3
    cmp r0, #0
    bne .L0808A174
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r3, [r2, #4]
    ands r0, r3
    cmp r0, #0
    beq .L0808A206
    adds r0, r1, #0
    ldrh r2, [r2, #0x10]
    ands r0, r2
    cmp r0, #0
    beq .L0808A206
.L0808A174:
    adds r6, r5, #0
    adds r6, #0x30
    ldrb r1, [r6]
    ldr r7, .L0808A1F0 @ =0x0200E668
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    bge .L0808A206
    adds r0, r1, #1
    strb r0, [r6]
    ldr r0, .L0808A1F4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A19A
    ldr r0, .L0808A1F8 @ =0x00000386
    bl m4aSongNumStart
.L0808A19A:
    adds r0, r5, #0
    adds r0, #0x2c
    adds r4, r0, #0
    ldrb r0, [r4]
    cmp r0, #4
    bne .L0808A200
    ldrb r1, [r6]
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    beq .L0808A200
    ldrh r2, [r5, #0x3e]
    lsrs r1, r2, #4
    adds r1, #6
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x18
    ldr r2, .L0808A1FC @ =gBg0Tm
    adds r0, r5, #0
    adds r0, #0x2f
    ldrb r3, [r0]
    movs r4, #1
    str r4, [sp]
    adds r0, r5, #0
    bl func_0808AD00
    adds r0, r5, #0
    adds r0, #0x29
    strb r4, [r0]
    mov r3, r8
    ldrb r3, [r3]
    lsls r2, r3, #2
    ldrh r0, [r5, #0x3e]
    adds r2, r0, r2
    strh r2, [r5, #0x3e]
    subs r2, #0x38
    movs r0, #0xff
    ands r2, r0
    movs r0, #0
    movs r1, #0
    bl SetBgOffset
    b .L0808A206
    .align 2, 0
.L0808A1F0: .4byte 0x0200E668
.L0808A1F4: .4byte gPlaySt
.L0808A1F8: .4byte 0x00000386
.L0808A1FC: .4byte gBg0Tm
.L0808A200:
    ldrb r0, [r4]
.L0808A202:
    adds r0, #1
.L0808A204:
    strb r0, [r4]
.L0808A206:
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08089E70

    thumb_func_start func_0808A214
func_0808A214: @ 0x0808A214
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    adds r7, r0, #0
    adds r4, r7, #0
    adds r4, #0x2b
    ldrb r0, [r4]
    ldr r2, .L0808A248 @ =gpKeySt
    cmp r0, #0
    beq .L0808A24C
    ldr r1, [r2]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0808A24C
    bl CloseHelpBox
    movs r0, #0
    strb r0, [r4]
    b .L0808A4F4
    .align 2, 0
.L0808A248: .4byte gpKeySt
.L0808A24C:
    ldr r1, [r2]
    movs r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0808A338
    adds r0, r7, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    cmp r0, #0
    bne .L0808A338
    adds r1, r7, #0
    adds r1, #0x32
    ldrb r0, [r1]
    str r0, [sp, #4]
    adds r2, r7, #0
    adds r2, #0x2a
    movs r0, #1
    strb r0, [r2]
    ldr r0, .L0808A2D4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    mov r8, r1
    cmp r0, #0
    blt .L0808A286
    ldr r0, .L0808A2D8 @ =0x0000038A
    bl m4aSongNumStart
.L0808A286:
    ldr r1, .L0808A2DC @ =0x08CC3578
    adds r6, r7, #0
    adds r6, #0x2d
    adds r5, r7, #0
    adds r5, #0x2f
    ldrb r2, [r5]
    lsls r0, r2, #3
    adds r0, r0, r2
    ldrb r3, [r6]
    adds r0, r3, r0
    lsls r0, r0, #4
    adds r0, r0, r1
    ldrb r0, [r0]
    mov r4, r8
    strb r0, [r4]
    adds r4, r7, #0
    adds r4, #0x33
    ldrb r0, [r4]
    adds r0, #1
    movs r1, #1
    ands r0, r1
    strb r0, [r4]
    mov r1, r8
    ldrb r0, [r1]
    ldrb r1, [r4]
    bl func_0808B5E0
    lsls r0, r0, #0x18
    mov sb, r4
    movs r2, #0x34
    adds r2, r2, r7
    mov sl, r2
    adds r3, r7, #0
    adds r3, #0x35
    str r3, [sp, #8]
    cmp r0, #0
    beq .L0808A30C
    movs r4, #0
    b .L0808A2F8
    .align 2, 0
.L0808A2D4: .4byte gPlaySt
.L0808A2D8: .4byte 0x0000038A
.L0808A2DC: .4byte 0x08CC3578
.L0808A2E0:
    lsls r1, r4, #0x18
    lsrs r1, r1, #0x18
    ldrb r3, [r5]
    movs r0, #1
    str r0, [sp]
    adds r0, r7, #0
    ldr r2, .L0808A330 @ =gBg0Tm
    bl func_0808AD00
    adds r4, #1
    cmp r4, #5
    bgt .L0808A300
.L0808A2F8:
    ldr r0, .L0808A334 @ =0x0200E668
    ldrb r0, [r0]
    cmp r4, r0
    blt .L0808A2E0
.L0808A300:
    ldrh r0, [r7, #0x3e]
    bl func_08088DC0
    movs r0, #1
    bl EnableBgSync
.L0808A30C:
    mov r4, sb
    ldrb r0, [r4]
    mov r1, sl
    strb r0, [r1]
    ldrb r0, [r6]
    ldr r2, [sp, #8]
    strb r0, [r2]
    mov r3, r8
    ldrb r3, [r3]
    ldr r4, [sp, #4]
    cmp r3, r4
    bne .L0808A326
    b .L0808A4F4
.L0808A326:
    mov r6, r8
    ldrb r0, [r6]
    bl func_08088CD4
    b .L0808A4F4
    .align 2, 0
.L0808A330: .4byte gBg0Tm
.L0808A334: .4byte 0x0200E668
.L0808A338:
    ldr r1, [r2]
    movs r0, #0x80
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L0808A378
    adds r0, r7, #0
    adds r0, #0x2b
    ldrb r4, [r0]
    cmp r4, #0
    bne .L0808A378
    ldr r0, .L0808A370 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A360
    ldr r0, .L0808A374 @ =0x00000386
    bl m4aSongNumStart
.L0808A360:
    adds r1, r7, #0
    adds r1, #0x33
    movs r0, #1
    strb r0, [r1]
    adds r0, r7, #0
    adds r0, #0x29
    strb r4, [r0]
    b .L0808A4F4
    .align 2, 0
.L0808A370: .4byte gPlaySt
.L0808A374: .4byte 0x00000386
.L0808A378:
    ldr r1, [r2]
    ldrh r2, [r1, #6]
    movs r0, #0x20
    ands r0, r2
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    cmp r4, #0
    beq .L0808A412
    adds r1, r7, #0
    adds r1, #0x33
    movs r0, #1
    strb r0, [r1]
    subs r1, #6
    ldrb r0, [r1]
    adds r6, r1, #0
    cmp r0, #0
    bne .L0808A40C
    adds r0, r7, #0
    adds r0, #0x2f
    ldrb r0, [r0]
    cmp r0, #1
    bhi .L0808A3A6
    b .L0808A4F4
.L0808A3A6:
    adds r0, r7, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #3
    bne .L0808A3B2
    b .L0808A4F4
.L0808A3B2:
    ldr r0, .L0808A400 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A3C4
    ldr r0, .L0808A404 @ =0x0000038F
    bl m4aSongNumStart
.L0808A3C4:
    adds r1, r7, #0
    adds r1, #0x36
    ldrb r0, [r1]
    subs r0, #1
    strb r0, [r1]
    movs r4, #8
    ldr r2, .L0808A408 @ =0x08CC3578
    lsls r0, r0, #3
    ldrb r1, [r1]
    adds r0, r0, r1
    lsls r1, r0, #4
    adds r0, r1, #0
    adds r0, #0x80
    adds r0, r0, r2
    ldrb r0, [r0, #8]
    cmp r0, #0
    bne .L0808A3FA
    adds r0, r1, r2
    adds r1, r0, #0
    adds r1, #0x80
.L0808A3EC:
    subs r1, #0x10
    subs r4, #1
    cmp r4, #0
    ble .L0808A3FA
    ldrb r0, [r1, #8]
    cmp r0, #0
    beq .L0808A3EC
.L0808A3FA:
    strb r4, [r6]
    b .L0808A47C
    .align 2, 0
.L0808A400: .4byte gPlaySt
.L0808A404: .4byte 0x0000038F
.L0808A408: .4byte 0x08CC3578
.L0808A40C:
    subs r0, #1
    strb r0, [r1]
    b .L0808A496
.L0808A412:
    movs r0, #0x10
    ands r0, r2
    cmp r0, #0
    beq .L0808A4B4
    adds r1, r7, #0
    adds r1, #0x33
    movs r0, #1
    strb r0, [r1]
    adds r2, r7, #0
    adds r2, #0x2d
    adds r5, r7, #0
    adds r5, #0x2f
    ldrb r0, [r2]
    cmp r0, #8
    beq .L0808A448
    ldr r0, .L0808A488 @ =0x08CC3578
    ldrb r3, [r2]
    adds r3, #1
    ldrb r6, [r5]
    lsls r1, r6, #3
    adds r1, r1, r6
    adds r1, r1, r3
    lsls r1, r1, #4
    adds r1, r1, r0
    ldrb r0, [r1, #8]
    cmp r0, #0
    bne .L0808A494
.L0808A448:
    adds r0, r7, #0
    adds r0, #0x2e
    ldrb r5, [r5]
    ldrb r0, [r0]
    cmp r5, r0
    bhs .L0808A4F4
    adds r0, r7, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #3
    beq .L0808A4F4
    strb r4, [r2]
    ldr r0, .L0808A48C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A472
    ldr r0, .L0808A490 @ =0x0000038F
    bl m4aSongNumStart
.L0808A472:
    adds r1, r7, #0
    adds r1, #0x36
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
.L0808A47C:
    adds r0, r7, #0
    movs r1, #2
    bl Proc_Goto
    b .L0808A4F4
    .align 2, 0
.L0808A488: .4byte 0x08CC3578
.L0808A48C: .4byte gPlaySt
.L0808A490: .4byte 0x0000038F
.L0808A494:
    strb r3, [r2]
.L0808A496:
    ldr r0, .L0808A4AC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A4F4
    ldr r0, .L0808A4B0 @ =0x00000387
    bl m4aSongNumStart
    b .L0808A4F4
    .align 2, 0
.L0808A4AC: .4byte gPlaySt
.L0808A4B0: .4byte 0x00000387
.L0808A4B4:
    movs r0, #0x80
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0808A4F4
    adds r1, r7, #0
    adds r1, #0x2b
    ldrb r0, [r1]
    cmp r0, #0
    bne .L0808A4F4
    movs r0, #1
    strb r0, [r1]
    ldr r2, .L0808A504 @ =0x08CC3578
    adds r3, r7, #0
    adds r3, #0x2d
    adds r0, r7, #0
    adds r0, #0x2f
    ldrb r4, [r0]
    lsls r1, r4, #3
    adds r1, r1, r4
    ldrb r3, [r3]
    adds r1, r3, r1
    lsls r1, r1, #4
    adds r0, r1, r2
    ldrb r0, [r0, #8]
    adds r2, #0xc
    adds r1, r1, r2
    ldr r2, [r1]
    movs r1, #0x28
    bl StartHelpBox
.L0808A4F4:
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808A504: .4byte 0x08CC3578
    func_end func_0808A214

    thumb_func_start func_0808A508
func_0808A508: @ 0x0808A508
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r0, #0x2d
    ldrb r6, [r0]
    adds r5, r4, #0
    adds r5, #0x29
    ldrb r0, [r5]
    cmp r0, #1
    beq .L0808A53E
    cmp r0, #1
    bgt .L0808A524
    cmp r0, #0
    beq .L0808A52E
    b .L0808A5A0
.L0808A524:
    cmp r0, #2
    beq .L0808A570
    cmp r0, #3
    beq .L0808A536
    b .L0808A5A0
.L0808A52E:
    adds r0, r4, #0
    bl func_08089E70
    b .L0808A5A0
.L0808A536:
    adds r0, r4, #0
    bl func_0808A214
    b .L0808A5A0
.L0808A53E:
    adds r0, r4, #0
    adds r0, #0x31
    ldrb r0, [r0]
    lsls r2, r0, #2
    ldrh r0, [r4, #0x3e]
    adds r2, r0, r2
    strh r2, [r4, #0x3e]
    subs r2, #0x38
    movs r0, #0xff
    ands r2, r0
    movs r0, #0
    movs r1, #0
    bl SetBgOffset
    movs r0, #0xf
    ldrh r1, [r4, #0x3e]
    ands r0, r1
    cmp r0, #0
    bne .L0808A5A0
    movs r0, #0
    strb r0, [r5]
    ldrh r0, [r4, #0x3e]
    bl func_08088DC0
    b .L0808A5A0
.L0808A570:
    adds r0, r4, #0
    adds r0, #0x31
    ldrb r0, [r0]
    lsls r2, r0, #2
    ldrh r0, [r4, #0x3e]
    subs r2, r0, r2
    strh r2, [r4, #0x3e]
    subs r2, #0x38
    movs r0, #0xff
    ands r2, r0
    movs r0, #0
    movs r1, #0
    bl SetBgOffset
    movs r0, #0xf
    ldrh r1, [r4, #0x3e]
    ands r0, r1
    cmp r0, #0
    bne .L0808A5A0
    movs r0, #0
    strb r0, [r5]
    ldrh r0, [r4, #0x3e]
    bl func_08088DC0
.L0808A5A0:
    ldr r0, .L0808A60C @ =gpKeySt
    ldr r1, [r0]
    movs r0, #2
    ldrh r1, [r1, #8]
    ands r0, r1
    adds r5, r4, #0
    adds r5, #0x2b
    cmp r0, #0
    beq .L0808A5D6
    ldrb r0, [r5]
    cmp r0, #0
    bne .L0808A5DC
    ldr r0, .L0808A610 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808A5CA
    ldr r0, .L0808A614 @ =0x0000038B
    bl m4aSongNumStart
.L0808A5CA:
    movs r0, #0
    bl SetStatScreenLastUnitId
    adds r0, r4, #0
    bl Proc_Break
.L0808A5D6:
    ldrb r0, [r5]
    cmp r0, #0
    beq .L0808A604
.L0808A5DC:
    adds r0, r4, #0
    adds r0, #0x2d
    ldrb r3, [r0]
    cmp r6, r3
    beq .L0808A604
    ldr r2, .L0808A618 @ =0x08CC3578
    adds r0, #9
    ldrb r4, [r0]
    lsls r1, r4, #3
    adds r1, r1, r4
    adds r1, r1, r3
    lsls r1, r1, #4
    adds r0, r1, r2
    ldrb r0, [r0, #8]
    adds r2, #0xc
    adds r1, r1, r2
    ldr r2, [r1]
    movs r1, #0x28
    bl StartHelpBox
.L0808A604:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0808A60C: .4byte gpKeySt
.L0808A610: .4byte gPlaySt
.L0808A614: .4byte 0x0000038B
.L0808A618: .4byte 0x08CC3578
    func_end func_0808A508

    thumb_func_start func_0808A61C
func_0808A61C: @ 0x0808A61C
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #1
    bne .L0808A644
    ldr r1, .L0808A6C4 @ =0x0200CBF0
    adds r0, r4, #0
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r0, [r0]
    ldr r0, [r0]
    ldr r0, [r0]
    ldrb r0, [r0, #4]
    bl PrepSetLatestCharId
    bl func_08088BE8
.L0808A644:
    ldr r2, .L0808A6C8 @ =gPlaySt
    adds r0, r4, #0
    adds r0, #0x34
    ldrb r0, [r0]
    lsls r0, r0, #7
    adds r1, r4, #0
    adds r1, #0x32
    ldrb r1, [r1]
    adds r0, r1, r0
    strb r0, [r2, #0x1a]
    adds r0, r4, #0
    adds r0, #0x2f
    ldrb r1, [r0]
    cmp r1, #0
    beq .L0808A66E
    lsls r1, r1, #4
    movs r0, #0xf
    ldrb r3, [r2, #0x19]
    ands r0, r3
    orrs r0, r1
    strb r0, [r2, #0x19]
.L0808A66E:
    ldr r0, [r4, #0x40]
    bl Proc_End
    ldr r0, [r4, #0x44]
    cmp r0, #0
    beq .L0808A67E
    bl Proc_End
.L0808A67E:
    bl EndGreenText
    ldr r0, .L0808A6CC @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L0808A6D0 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L0808A6D4 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    movs r0, #0xf
    bl EnableBgSync
    ldr r2, .L0808A6D8 @ =gDispIo
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r2, #1]
    ands r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r2, #1]
    bl ResetTextFont
    bl ClearIcons
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0808A6C4: .4byte 0x0200CBF0
.L0808A6C8: .4byte gPlaySt
.L0808A6CC: .4byte gBg0Tm
.L0808A6D0: .4byte gBg1Tm
.L0808A6D4: .4byte gBg2Tm
.L0808A6D8: .4byte gDispIo
    func_end func_0808A61C

    thumb_func_start func_0808A6DC
func_0808A6DC: @ 0x0808A6DC
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r5, r0, #0
    ldr r0, .L0808A700 @ =0x0200CCF0
    movs r1, #0x1f
    movs r2, #0x1f
    movs r3, #0
    bl TmFillRect_thm
    ldrh r0, [r5, #0x3e]
    lsrs r4, r0, #4
    adds r0, r4, #6
    cmp r4, r0
    bge .L0808A72E
    ldr r0, .L0808A704 @ =0x0200E668
    adds r6, r5, #0
    adds r6, #0x2f
    b .L0808A728
    .align 2, 0
.L0808A700: .4byte 0x0200CCF0
.L0808A704: .4byte 0x0200E668
.L0808A708:
    lsls r1, r4, #0x18
    lsrs r1, r1, #0x18
    ldrb r3, [r6]
    movs r0, #0
    str r0, [sp]
    adds r0, r5, #0
    ldr r2, .L0808A764 @ =0x0200CCF0
    bl func_0808AD00
    adds r4, #1
    ldrh r1, [r5, #0x3e]
    lsrs r0, r1, #4
    adds r0, #6
    cmp r4, r0
    bge .L0808A72E
    ldr r0, .L0808A768 @ =0x0200E668
.L0808A728:
    ldrb r0, [r0]
    cmp r4, r0
    blt .L0808A708
.L0808A72E:
    ldr r4, .L0808A76C @ =0x0200D4F0
    adds r0, r4, #0
    movs r1, #0x1f
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    adds r6, r5, #0
    adds r6, #0x2f
    ldrb r1, [r6]
    adds r0, r4, #0
    bl func_0808ABC4
    movs r1, #0
    movs r0, #0
    strh r0, [r5, #0x3c]
    ldrb r0, [r6]
    adds r2, r5, #0
    adds r2, #0x37
    strb r0, [r2]
    adds r0, r5, #0
    adds r0, #0x38
    strb r1, [r0]
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0808A764: .4byte 0x0200CCF0
.L0808A768: .4byte 0x0200E668
.L0808A76C: .4byte 0x0200D4F0
    func_end func_0808A6DC

    thumb_func_start func_0808A770
func_0808A770: @ 0x0808A770
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x38
    ldr r0, .L0808A7D0 @ =0x08CC342C
    ldrh r2, [r5, #0x3c]
    adds r0, r2, r0
    ldrb r2, [r1]
    ldrb r0, [r0]
    adds r0, r2, r0
    strb r0, [r1]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x14
    bls .L0808A79C
    movs r0, #0x14
    strb r0, [r1]
.L0808A79C:
    ldrh r0, [r5, #0x3c]
    adds r0, #1
    strh r0, [r5, #0x3c]
    movs r3, #0
    str r1, [sp, #0xc]
    adds r0, r5, #0
    adds r0, #0x36
    str r0, [sp, #8]
    movs r1, #0x2f
    adds r1, r1, r5
    mov sl, r1
    ldr r2, [sp, #0xc]
    str r2, [sp, #4]
.L0808A7B6:
    ldr r0, [sp, #8]
    ldrb r1, [r0]
    mov r0, sl
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808A7D4
    ldr r1, [sp, #4]
    ldrb r1, [r1]
    adds r0, r1, r3
    cmp r0, #0x14
    bgt .L0808A7DC
    b .L0808A7E2
    .align 2, 0
.L0808A7D0: .4byte 0x08CC342C
.L0808A7D4:
    ldr r2, [sp, #4]
    ldrb r0, [r2]
    cmp r3, r0
    bge .L0808A7E0
.L0808A7DC:
    movs r1, #0
    b .L0808A7E8
.L0808A7E0:
    subs r0, r3, r0
.L0808A7E2:
    adds r0, #8
    lsls r0, r0, #0x18
    lsrs r1, r0, #0x18
.L0808A7E8:
    ldrh r0, [r5, #0x3e]
    lsrs r4, r0, #3
    adds r0, r4, #0
    adds r0, #0xc
    lsls r6, r1, #1
    adds r1, r3, #1
    mov sb, r1
    cmp r4, r0
    bge .L0808A82C
    movs r2, #0x1f
    mov r8, r2
    ldr r0, .L0808A8A8 @ =gBg0Tm
    mov ip, r0
    ldr r7, .L0808A8AC @ =0x0200CCF0
    adds r2, r6, #0
.L0808A806:
    adds r0, r4, #0
    mov r1, r8
    ands r0, r1
    lsls r1, r0, #5
    adds r1, #8
    adds r1, r1, r3
    lsls r1, r1, #1
    add r1, ip
    lsls r0, r0, #6
    adds r0, r2, r0
    adds r0, r0, r7
    ldrh r0, [r0]
    strh r0, [r1]
    adds r4, #1
    ldrh r1, [r5, #0x3e]
    lsrs r0, r1, #3
    adds r0, #0xc
    cmp r4, r0
    blt .L0808A806
.L0808A82C:
    ldr r0, .L0808A8B0 @ =gBg2Tm
    ldr r1, .L0808A8B4 @ =0x0200D4F0
    adds r2, r6, r1
    adds r1, r3, #0
    adds r1, #0xa8
    movs r4, #1
    lsls r1, r1, #1
    adds r1, r1, r0
.L0808A83C:
    ldrh r0, [r2]
    strh r0, [r1]
    adds r2, #0x40
    adds r1, #0x40
    subs r4, #1
    cmp r4, #0
    bge .L0808A83C
    mov r3, sb
    cmp r3, #0x13
    ble .L0808A7B6
    movs r0, #5
    bl EnableBgSync
    ldr r2, [sp, #0xc]
    ldrb r2, [r2]
    cmp r2, #0x13
    bls .L0808A910
    ldr r1, [sp, #8]
    ldrb r0, [r1]
    mov r2, sl
    strb r0, [r2]
    ldr r0, .L0808A8B8 @ =0x02023DB0
    movs r1, #0x16
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L0808A8BC @ =0x02022C70
    movs r1, #0x16
    movs r2, #0x1f
    movs r3, #0
    bl TmFillRect_thm
    adds r4, r5, #0
    adds r4, #0x32
    adds r6, r5, #0
    adds r6, #0x2e
    ldr r1, .L0808A8C0 @ =0x0200E66C
    movs r2, #0xff
    adds r0, r1, #0
    adds r0, #0x4c
.L0808A88E:
    str r2, [r0]
    subs r0, #4
    cmp r0, r1
    bge .L0808A88E
    bl ClearIcons
    ldrb r0, [r4]
    bl func_08088CD4
    ldrh r0, [r5, #0x3e]
    lsrs r4, r0, #4
    adds r0, r4, #6
    b .L0808A8E0
    .align 2, 0
.L0808A8A8: .4byte gBg0Tm
.L0808A8AC: .4byte 0x0200CCF0
.L0808A8B0: .4byte gBg2Tm
.L0808A8B4: .4byte 0x0200D4F0
.L0808A8B8: .4byte 0x02023DB0
.L0808A8BC: .4byte 0x02022C70
.L0808A8C0: .4byte 0x0200E66C
.L0808A8C4:
    lsls r1, r4, #0x18
    lsrs r1, r1, #0x18
    mov r2, sl
    ldrb r3, [r2]
    movs r0, #0
    str r0, [sp]
    adds r0, r5, #0
    ldr r2, .L0808A920 @ =0x0200CCF0
    bl func_0808AD00
    adds r4, #1
    ldrh r1, [r5, #0x3e]
    lsrs r0, r1, #4
    adds r0, #6
.L0808A8E0:
    cmp r4, r0
    bge .L0808A8EC
    ldr r0, .L0808A924 @ =0x0200E668
    ldrb r0, [r0]
    cmp r4, r0
    blt .L0808A8C4
.L0808A8EC:
    ldr r0, .L0808A928 @ =0x0200D4F0
    mov r2, sl
    ldrb r1, [r2]
    bl func_0808ABC4
    ldrb r0, [r6]
    mov r2, sl
    ldrb r1, [r2]
    movs r2, #0
    bl func_0808AC90
    movs r0, #0
    ldr r1, [sp, #0xc]
    strb r0, [r1]
    strh r0, [r5, #0x3c]
    adds r0, r5, #0
    bl Proc_Break
.L0808A910:
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808A920: .4byte 0x0200CCF0
.L0808A924: .4byte 0x0200E668
.L0808A928: .4byte 0x0200D4F0
    func_end func_0808A770

    thumb_func_start func_0808A92C
func_0808A92C: @ 0x0808A92C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    mov r8, r0
    mov r2, r8
    adds r2, #0x38
    ldr r0, .L0808AA14 @ =0x08CC3432
    mov r1, r8
    ldrh r1, [r1, #0x3c]
    adds r0, r1, r0
    ldrb r3, [r2]
    ldrb r0, [r0]
    adds r0, r3, r0
    strb r0, [r2]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x14
    bls .L0808A95A
    movs r0, #0x14
    strb r0, [r2]
.L0808A95A:
    mov r5, r8
    ldrh r0, [r5, #0x3c]
    adds r0, #1
    strh r0, [r5, #0x3c]
    mov r0, r8
    adds r0, #0x36
    mov r1, r8
    adds r1, #0x37
    ldrb r0, [r0]
    ldrb r1, [r1]
    cmp r0, r1
    bls .L0808AA28
    movs r5, #0
    str r2, [sp]
    ldrb r6, [r2]
    cmp r5, r6
    blt .L0808A97E
    b .L0808AAC0
.L0808A97E:
    str r2, [sp, #8]
.L0808A980:
    mov r7, r8
    ldrh r7, [r7, #0x3e]
    lsrs r4, r7, #3
    adds r0, r4, #0
    adds r0, #0xc
    adds r6, r5, #0
    adds r6, #0x1c
    movs r1, #8
    adds r1, r1, r5
    mov ip, r1
    adds r5, #1
    mov sl, r5
    cmp r4, r0
    bge .L0808A9DA
    str r6, [sp, #4]
    lsls r1, r1, #1
    str r1, [sp, #0xc]
    movs r2, #0x1f
    mov sb, r2
.L0808A9A6:
    adds r3, r4, #0
    mov r5, sb
    ands r3, r5
    lsls r1, r3, #5
    ldr r2, [sp, #4]
    ldr r7, [sp, #8]
    ldrb r7, [r7]
    subs r0, r2, r7
    adds r1, r1, r0
    lsls r1, r1, #1
    ldr r0, .L0808AA18 @ =gBg0Tm
    adds r1, r1, r0
    lsls r0, r3, #6
    ldr r2, [sp, #0xc]
    adds r0, r2, r0
    ldr r3, .L0808AA1C @ =0x0200CCF0
    adds r0, r0, r3
    ldrh r0, [r0]
    strh r0, [r1]
    adds r4, #1
    mov r5, r8
    ldrh r5, [r5, #0x3e]
    lsrs r0, r5, #3
    adds r0, #0xc
    cmp r4, r0
    blt .L0808A9A6
.L0808A9DA:
    ldr r7, .L0808AA20 @ =gBg2Tm
    mov sb, r7
    adds r5, r6, #0
    mov r1, ip
    lsls r0, r1, #1
    ldr r3, .L0808AA24 @ =0x0200D4F0
    adds r2, r0, r3
    movs r3, #0xa0
    movs r4, #1
.L0808A9EC:
    ldr r6, [sp, #8]
    ldrb r6, [r6]
    subs r0, r5, r6
    adds r0, r3, r0
    lsls r0, r0, #1
    add r0, sb
    ldrh r1, [r2]
    strh r1, [r0]
    adds r2, #0x40
    adds r3, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L0808A9EC
    mov r5, sl
    ldr r7, [sp, #8]
    ldrb r7, [r7]
    cmp r5, r7
    blt .L0808A980
    b .L0808AAC0
    .align 2, 0
.L0808AA14: .4byte 0x08CC3432
.L0808AA18: .4byte gBg0Tm
.L0808AA1C: .4byte 0x0200CCF0
.L0808AA20: .4byte gBg2Tm
.L0808AA24: .4byte 0x0200D4F0
.L0808AA28:
    movs r5, #0
    str r2, [sp]
    ldrb r0, [r2]
    cmp r5, r0
    bge .L0808AAC0
    str r2, [sp, #8]
.L0808AA34:
    mov r1, r8
    ldrh r1, [r1, #0x3e]
    lsrs r4, r1, #3
    adds r0, r4, #0
    adds r0, #0xc
    adds r6, r5, #0
    adds r6, #0x1c
    adds r2, r5, #1
    mov sl, r2
    cmp r4, r0
    bge .L0808AA8A
    mov ip, r6
    movs r3, #0x1f
    mov sb, r3
.L0808AA50:
    adds r3, r4, #0
    mov r7, sb
    ands r3, r7
    lsls r2, r3, #5
    adds r2, #8
    adds r2, r2, r5
    lsls r2, r2, #1
    ldr r0, .L0808AAE4 @ =gBg0Tm
    adds r2, r2, r0
    str r2, [sp, #0xc]
    mov r2, ip
    ldr r1, [sp, #8]
    ldrb r1, [r1]
    subs r0, r2, r1
    lsls r0, r0, #1
    lsls r1, r3, #6
    adds r0, r0, r1
    ldr r2, .L0808AAE8 @ =0x0200CCF0
    adds r0, r0, r2
    ldrh r0, [r0]
    ldr r3, [sp, #0xc]
    strh r0, [r3]
    adds r4, #1
    mov r7, r8
    ldrh r7, [r7, #0x3e]
    lsrs r0, r7, #3
    adds r0, #0xc
    cmp r4, r0
    blt .L0808AA50
.L0808AA8A:
    movs r4, #0
    ldr r0, .L0808AAEC @ =0x0200D4F0
    mov ip, r0
    adds r3, r6, #0
    adds r0, r5, #0
    adds r0, #0xa8
    lsls r0, r0, #1
    ldr r1, .L0808AAF0 @ =gBg2Tm
    adds r2, r0, r1
.L0808AA9C:
    ldr r5, [sp, #8]
    ldrb r5, [r5]
    subs r0, r3, r5
    lsls r0, r0, #1
    lsls r1, r4, #6
    adds r0, r0, r1
    add r0, ip
    ldrh r0, [r0]
    strh r0, [r2]
    adds r2, #0x40
    adds r4, #1
    cmp r4, #1
    ble .L0808AA9C
    mov r5, sl
    ldr r6, [sp, #8]
    ldrb r6, [r6]
    cmp r5, r6
    blt .L0808AA34
.L0808AAC0:
    movs r0, #5
    bl EnableBgSync
    ldr r7, [sp]
    ldrb r7, [r7]
    cmp r7, #0x13
    bls .L0808AAD4
    mov r0, r8
    bl Proc_Break
.L0808AAD4:
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808AAE4: .4byte gBg0Tm
.L0808AAE8: .4byte 0x0200CCF0
.L0808AAEC: .4byte 0x0200D4F0
.L0808AAF0: .4byte gBg2Tm
    func_end func_0808A92C

    thumb_func_start func_0808AAF4
func_0808AAF4: @ 0x0808AAF4
    push {lr}
    ldr r0, .L0808AB08 @ =0x08CC3194
    movs r1, #3
    bl Proc_Start
    adds r0, #0x39
    movs r1, #0
    strb r1, [r0]
    pop {r0}
    bx r0
    .align 2, 0
.L0808AB08: .4byte 0x08CC3194
    func_end func_0808AAF4

    thumb_func_start func_0808AB0C
func_0808AB0C: @ 0x0808AB0C
    push {r4, lr}
    adds r1, r0, #0
    cmp r1, #0
    bne .L0808AB24
    ldr r0, .L0808AB20 @ =0x08CC32A4
    movs r1, #3
    bl Proc_Start
    b .L0808AB2A
    .align 2, 0
.L0808AB20: .4byte 0x08CC32A4
.L0808AB24:
    ldr r0, .L0808AB48 @ =0x08CC32A4
    bl Proc_StartBlocking
.L0808AB2A:
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x39
    movs r0, #1
    strb r0, [r1]
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #1
    bne .L0808AB4C
    adds r1, r4, #0
    adds r1, #0x3a
    movs r0, #5
    b .L0808AB54
    .align 2, 0
.L0808AB48: .4byte 0x08CC32A4
.L0808AB4C:
    bl GetChapterAllyUnitCount
    adds r1, r4, #0
    adds r1, #0x3a
.L0808AB54:
    strb r0, [r1]
    adds r1, r4, #0
    adds r1, #0x3b
    movs r0, #0
    strb r0, [r1]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0808AB0C

    thumb_func_start func_0808AB64
func_0808AB64: @ 0x0808AB64
    push {lr}
    adds r1, r0, #0
    cmp r1, #0
    bne .L0808AB7C
    ldr r0, .L0808AB78 @ =0x08CC336C
    movs r1, #3
    bl Proc_Start
    b .L0808AB82
    .align 2, 0
.L0808AB78: .4byte 0x08CC336C
.L0808AB7C:
    ldr r0, .L0808AB90 @ =0x08CC336C
    bl Proc_StartBlocking
.L0808AB82:
    adds r1, r0, #0
    adds r1, #0x39
    movs r0, #3
    strb r0, [r1]
    pop {r0}
    bx r0
    .align 2, 0
.L0808AB90: .4byte 0x08CC336C
    func_end func_0808AB64

    thumb_func_start func_0808AB94
func_0808AB94: @ 0x0808AB94
    push {lr}
    adds r1, r0, #0
    cmp r1, #0
    bne .L0808ABAC
    ldr r0, .L0808ABA8 @ =0x08CC32A4
    movs r1, #3
    bl Proc_Start
    b .L0808ABB2
    .align 2, 0
.L0808ABA8: .4byte 0x08CC32A4
.L0808ABAC:
    ldr r0, .L0808ABC0 @ =0x08CC32A4
    bl Proc_StartBlocking
.L0808ABB2:
    adds r1, r0, #0
    adds r1, #0x39
    movs r0, #4
    strb r0, [r1]
    pop {r0}
    bx r0
    .align 2, 0
.L0808ABC0: .4byte 0x08CC32A4
    func_end func_0808AB94

    thumb_func_start func_0808ABC4
func_0808ABC4: @ 0x0808ABC4
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r7, r0, #0
    lsls r1, r1, #0x18
    lsrs r4, r1, #0x18
    adds r6, r7, #0
    adds r6, #0x12
    adds r0, r6, #0
    movs r1, #0x13
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L0808AC0C @ =0x0200D658
    mov r8, r0
    bl ClearText
    cmp r4, #5
    bne .L0808AC10
    movs r5, #0
    adds r4, r6, #0
.L0808ABF2:
    adds r1, r5, #0
    adds r1, #0x70
    adds r0, r4, #0
    movs r2, #0xa0
    lsls r2, r2, #7
    bl PutIcon
    adds r4, #4
    adds r5, #1
    cmp r5, #7
    ble .L0808ABF2
    b .L0808AC74
    .align 2, 0
.L0808AC0C: .4byte 0x0200D658
.L0808AC10:
    movs r5, #1
    ldr r3, .L0808AC88 @ =0x08CC3578
    lsls r0, r4, #3
    adds r0, r0, r4
    lsls r1, r0, #4
    adds r2, r1, #0
    adds r2, #0x10
    adds r0, r2, r3
    ldrb r0, [r0, #8]
    adds r7, #0x10
    mov sb, r7
    cmp r0, #0
    beq .L0808AC6C
    mov r7, r8
    mov r8, r3
    adds r0, r1, r3
    adds r4, r0, #0
    adds r4, #0x10
    adds r6, r2, #0
.L0808AC36:
    ldrb r1, [r4, #8]
    subs r1, #0x40
    adds r0, r7, #0
    bl Text_SetCursor
    adds r0, r7, #0
    movs r1, #0
    bl Text_SetColor
    mov r0, r8
    adds r0, #4
    adds r0, r6, r0
    ldr r0, [r0]
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r7, #0
    bl Text_DrawString
    adds r4, #0x10
    adds r6, #0x10
    adds r5, #1
    cmp r5, #8
    bgt .L0808AC6C
    ldrb r0, [r4, #8]
    cmp r0, #0
    bne .L0808AC36
.L0808AC6C:
    ldr r0, .L0808AC8C @ =0x0200D658
    mov r1, sb
    bl PutText
.L0808AC74:
    movs r0, #4
    bl EnableBgSync
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808AC88: .4byte 0x08CC3578
.L0808AC8C: .4byte 0x0200D658
    func_end func_0808ABC4

    thumb_func_start func_0808AC90
func_0808AC90: @ 0x0808AC90
    push {r4, r5, r6, r7, lr}
    lsls r0, r0, #0x18
    lsrs r6, r0, #0x18
    lsls r1, r1, #0x18
    lsrs r5, r1, #0x18
    lsls r2, r2, #0x18
    lsrs r7, r2, #0x18
    cmp r5, #0
    beq .L0808ACCC
    ldr r4, .L0808ACC8 @ =0x02023CD4
    adds r0, r4, #0
    movs r1, #2
    adds r2, r5, #0
    bl PutNumber
    adds r0, r4, #2
    movs r1, #0
    movs r2, #0x16
    bl PutSpecialChar
    adds r4, #4
    adds r0, r4, #0
    movs r1, #2
    adds r2, r6, #0
    bl PutNumber
    b .L0808ACDE
    .align 2, 0
.L0808ACC8: .4byte 0x02023CD4
.L0808ACCC:
    ldr r0, .L0808ACF8 @ =0x02023492
    movs r1, #6
    movs r2, #3
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #2
    bl EnableBgSync
.L0808ACDE:
    cmp r7, #0
    beq .L0808ACEA
    ldr r0, .L0808ACFC @ =0x02023DA0
    adds r1, r5, #0
    bl func_0808ABC4
.L0808ACEA:
    movs r0, #4
    bl EnableBgSync
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808ACF8: .4byte 0x02023492
.L0808ACFC: .4byte 0x02023DA0
    func_end func_0808AC90

    thumb_func_start func_0808AD00
func_0808AD00: @ 0x0808AD00
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x58
    str r0, [sp, #0x24]
    mov sl, r2
    ldr r4, [sp, #0x78]
    lsls r1, r1, #0x18
    lsrs r7, r1, #0x18
    lsls r3, r3, #0x18
    lsrs r3, r3, #0x18
    str r3, [sp, #0x28]
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x18
    adds r0, r7, #0
    movs r1, #7
    bl __umodsi3
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    str r0, [sp, #0x2c]
    lsls r0, r7, #1
    str r0, [sp, #0x30]
    movs r0, #0x1f
    ldr r1, [sp, #0x30]
    ands r1, r0
    str r1, [sp, #0x30]
    ldr r1, .L0808AD9C @ =0x0200CBF0
    lsls r0, r7, #2
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    ldr r0, [r0, #0xc]
    movs r1, #8
    ands r0, r1
    rsbs r0, r0, #0
    lsrs r0, r0, #0x1f
    mov sb, r0
    cmp r4, #0
    beq .L0808ADDA
    ldr r2, [sp, #0x2c]
    lsls r4, r2, #3
    ldr r0, .L0808ADA0 @ =0x0200D570
    adds r5, r4, r0
    adds r0, r5, #0
    bl ClearText
    adds r0, r5, #0
    movs r1, #0
    bl Text_SetCursor
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    mov r8, r4
    cmp r0, #0
    bne .L0808ADA4
    ldr r0, [sp, #0x24]
    adds r0, #0x39
    ldrb r0, [r0]
    cmp r0, #1
    bne .L0808ADA4
    ldr r0, [r6]
    ldr r0, [r0]
    ldr r0, [r0]
    ldrb r0, [r0, #4]
    bl IsCharacterForceDeployed
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0808ADA4
    adds r0, r5, #0
    movs r1, #4
    bl Text_SetColor
    b .L0808ADAE
    .align 2, 0
.L0808AD9C: .4byte 0x0200CBF0
.L0808ADA0: .4byte 0x0200D570
.L0808ADA4:
    ldr r0, .L0808AE24 @ =0x0200D570
    add r0, r8
    mov r1, sb
    bl Text_SetColor
.L0808ADAE:
    ldr r4, .L0808AE24 @ =0x0200D570
    add r4, r8
    ldr r1, .L0808AE28 @ =0x0200CBF0
    lsls r0, r7, #2
    adds r0, r0, r1
    ldr r0, [r0]
    ldr r0, [r0]
    ldr r0, [r0]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r4, #0
    bl Text_DrawString
    ldr r3, [sp, #0x30]
    lsls r1, r3, #6
    add r1, sl
    adds r1, #6
    adds r0, r4, #0
    bl PutText
.L0808ADDA:
    ldr r4, [sp, #0x2c]
    lsls r5, r4, #1
    adds r0, r5, r4
    lsls r0, r0, #3
    mov r8, r0
    ldr r6, .L0808AE2C @ =0x0200D5A8
    adds r0, r0, r6
    bl ClearText
    adds r0, r6, #0
    adds r0, #8
    add r0, r8
    bl ClearText
    ldr r0, [sp, #0x30]
    lsls r4, r0, #6
    mov r1, sl
    adds r1, r1, r4
    str r1, [sp, #0x34]
    adds r0, r1, #0
    adds r0, #0x10
    movs r1, #0x18
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    str r4, [sp, #0x54]
    str r5, [sp, #0x50]
    ldr r2, [sp, #0x28]
    cmp r2, #5
    bls .L0808AE1A
    b .L0808B448
.L0808AE1A:
    lsls r0, r2, #2
    ldr r1, .L0808AE30 @ =.L0808AE34
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L0808AE24: .4byte 0x0200D570
.L0808AE28: .4byte 0x0200CBF0
.L0808AE2C: .4byte 0x0200D5A8
.L0808AE30: .4byte .L0808AE34
.L0808AE34: @ jump table
    .4byte .L0808AE4C @ case 0
    .4byte .L0808AFC0 @ case 1
    .4byte .L0808B084 @ case 2
    .4byte .L0808B1A2 @ case 3
    .4byte .L0808B2B8 @ case 4
    .4byte .L0808B3E8 @ case 5
.L0808AE4C:
    ldr r0, .L0808AEC0 @ =0x0200CBF0
    lsls r6, r7, #2
    adds r0, r0, r6
    mov r8, r0
    ldr r0, [r0]
    ldr r0, [r0]
    ldr r0, [r0, #4]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r2, r0, #0
    ldr r3, [sp, #0x50]
    ldr r4, [sp, #0x2c]
    adds r5, r3, r4
    lsls r5, r5, #3
    ldr r4, .L0808AEC4 @ =0x0200D5A8
    adds r0, r5, r4
    ldr r7, [sp, #0x54]
    add r7, sl
    adds r1, r7, #0
    adds r1, #0x10
    movs r3, #0
    str r3, [sp]
    str r2, [sp, #4]
    movs r2, #0
    bl PutDrawText
    adds r4, #8
    adds r5, r5, r4
    mov r4, sb
    adds r0, r5, #0
    adds r1, r4, #0
    bl Text_SetColor
    mov r1, r8
    ldr r0, [r1]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    str r6, [sp, #0x4c]
    cmp r0, #0
    bne .L0808AECC
    ldr r0, .L0808AEC8 @ =0x0000127F
    bl DecodeMsg
    adds r1, r7, #0
    adds r1, #0x22
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    adds r0, r5, #0
    adds r2, r4, #0
    movs r3, #0
    bl PutDrawText
    b .L0808AF2A
    .align 2, 0
.L0808AEC0: .4byte 0x0200CBF0
.L0808AEC4: .4byte 0x0200D5A8
.L0808AEC8: .4byte 0x0000127F
.L0808AECC:
    mov r3, r8
    ldr r0, [r3]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemName
    adds r1, r7, #0
    adds r1, #0x22
    movs r6, #0
    str r6, [sp]
    str r0, [sp, #4]
    adds r0, r5, #0
    adds r2, r4, #0
    movs r3, #0
    bl PutDrawText
    adds r4, r7, #0
    adds r4, #0x1e
    mov r1, r8
    ldr r0, [r1]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemIconId
    adds r1, r0, #0
    movs r2, #0x80
    lsls r2, r2, #7
    adds r0, r4, #0
    bl PutIcon
    mov r2, r8
    ldr r0, [r2]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemIconId
    bl func_08088D8C
.L0808AF2A:
    ldr r3, [sp, #0x50]
    ldr r4, [sp, #0x2c]
    adds r0, r3, r4
    lsls r0, r0, #3
    ldr r1, .L0808AF60 @ =0x0200D5B8
    adds r5, r0, r1
    adds r0, r5, #0
    bl ClearText
    ldr r0, .L0808AF64 @ =0x0200CBF0
    ldr r6, [sp, #0x4c]
    adds r0, r6, r0
    ldr r0, [r0]
    ldr r0, [r0]
    ldr r4, [r0, #0xc]
    movs r0, #0xc0
    lsls r0, r0, #8
    ands r4, r0
    movs r0, #0x80
    lsls r0, r0, #7
    cmp r4, r0
    beq .L0808AF72
    cmp r4, r0
    bhi .L0808AF68
    cmp r4, #0
    beq .L0808AFA0
    b .L0808B5B6
    .align 2, 0
.L0808AF60: .4byte 0x0200D5B8
.L0808AF64: .4byte 0x0200CBF0
.L0808AF68:
    movs r0, #0x80
    lsls r0, r0, #8
    cmp r4, r0
    beq .L0808AF7C
    b .L0808B5B6
.L0808AF72:
    ldr r0, .L0808AF78 @ =0x00001274
    b .L0808AF7E
    .align 2, 0
.L0808AF78: .4byte 0x00001274
.L0808AF7C:
    ldr r0, .L0808AF9C @ =0x00001275
.L0808AF7E:
    bl DecodeMsg
    ldr r1, [sp, #0x54]
    add r1, sl
    adds r1, #0x30
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    adds r0, r5, #0
    movs r2, #4
    movs r3, #8
    bl PutDrawText
    b .L0808B5B6
    .align 2, 0
.L0808AF9C: .4byte 0x00001275
.L0808AFA0:
    ldr r0, .L0808AFBC @ =0x00001276
    bl DecodeMsg
    ldr r1, [sp, #0x54]
    add r1, sl
    adds r1, #0x30
    str r4, [sp]
    str r0, [sp, #4]
    adds r0, r5, #0
    movs r2, #1
    movs r3, #4
    bl PutDrawText
    b .L0808B5B6
    .align 2, 0
.L0808AFBC: .4byte 0x00001276
.L0808AFC0:
    ldr r1, .L0808B07C @ =0x0200CBF0
    lsls r0, r7, #2
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    ldr r0, [r0, #4]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r3, r0, #0
    ldr r1, [sp, #0x50]
    ldr r2, [sp, #0x2c]
    adds r0, r1, r2
    lsls r0, r0, #3
    ldr r1, .L0808B080 @ =0x0200D5A8
    adds r0, r0, r1
    ldr r4, [sp, #0x54]
    add r4, sl
    adds r1, r4, #0
    adds r1, #0x10
    mov r8, sb
    movs r2, #0
    str r2, [sp]
    str r3, [sp, #4]
    mov r2, r8
    movs r3, #0
    bl PutDrawText
    adds r3, r4, #0
    adds r3, #0x22
    movs r1, #2
    mov r0, sb
    cmp r0, #0
    beq .L0808B006
    movs r1, #1
.L0808B006:
    ldr r0, [r6]
    ldr r0, [r0]
    movs r2, #8
    ldrsb r2, [r0, r2]
    adds r0, r3, #0
    bl PutNumberOrBlank
    adds r3, r4, #0
    adds r3, #0x28
    movs r1, #2
    mov r2, sb
    cmp r2, #0
    beq .L0808B022
    movs r1, #1
.L0808B022:
    ldr r0, [r6]
    ldr r0, [r0]
    ldrb r2, [r0, #9]
    adds r0, r3, #0
    bl PutNumberOrBlank
    adds r5, r4, #0
    adds r5, #0x2e
    movs r7, #2
    mov r3, sb
    cmp r3, #0
    beq .L0808B03C
    movs r7, #1
.L0808B03C:
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitCurrentHp
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r7, #0
    bl PutNumberOrBlank
    adds r0, r4, #0
    adds r0, #0x30
    mov r1, r8
    movs r2, #0x16
    bl PutSpecialChar
    adds r4, #0x34
    movs r5, #2
    mov r0, sb
    cmp r0, #0
    beq .L0808B066
    movs r5, #1
.L0808B066:
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitMaxHp
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    bl PutNumberOrBlank
    b .L0808B5B6
    .align 2, 0
.L0808B07C: .4byte 0x0200CBF0
.L0808B080: .4byte 0x0200D5A8
.L0808B084:
    ldr r5, [sp, #0x54]
    add r5, sl
    movs r1, #0x12
    adds r1, r1, r5
    mov r8, r1
    ldr r1, .L0808B190 @ =0x0200CBF0
    lsls r0, r7, #2
    adds r4, r0, r1
    ldr r0, [r4]
    ldr r1, [r0]
    ldr r0, [r1, #4]
    movs r6, #2
    ldrb r0, [r0, #0x14]
    ldrb r2, [r1, #0x14]
    cmp r0, r2
    bne .L0808B0A6
    movs r6, #4
.L0808B0A6:
    adds r0, r1, #0
    bl GetUnitPower
    adds r2, r0, #0
    mov r0, r8
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    adds r7, #0x18
    ldr r0, [r4]
    ldr r1, [r0]
    ldr r0, [r1, #4]
    movs r6, #2
    ldrb r0, [r0, #0x15]
    ldrb r3, [r1, #0x15]
    cmp r0, r3
    bne .L0808B0CC
    movs r6, #4
.L0808B0CC:
    adds r0, r1, #0
    bl GetUnitSkill
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    adds r7, #0x1e
    ldr r0, [r4]
    ldr r1, [r0]
    ldr r0, [r1, #4]
    movs r6, #2
    ldrb r0, [r0, #0x16]
    ldrb r2, [r1, #0x16]
    cmp r0, r2
    bne .L0808B0F2
    movs r6, #4
.L0808B0F2:
    adds r0, r1, #0
    bl GetUnitSpeed
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    adds r7, #0x24
    ldr r0, [r4]
    ldr r0, [r0]
    movs r6, #2
    ldrb r3, [r0, #0x19]
    cmp r3, #0x1e
    bne .L0808B114
    movs r6, #4
.L0808B114:
    bl GetUnitLuck
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    adds r7, #0x2a
    ldr r0, [r4]
    ldr r1, [r0]
    ldr r0, [r1, #4]
    movs r6, #2
    ldrb r0, [r0, #0x17]
    ldrb r2, [r1, #0x17]
    cmp r0, r2
    bne .L0808B138
    movs r6, #4
.L0808B138:
    adds r0, r1, #0
    bl GetUnitDefense
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    adds r7, #0x30
    ldr r0, [r4]
    ldr r1, [r0]
    ldr r0, [r1, #4]
    movs r6, #2
    ldrb r0, [r0, #0x18]
    ldrb r3, [r1, #0x18]
    cmp r0, r3
    bne .L0808B15E
    movs r6, #4
.L0808B15E:
    adds r0, r1, #0
    bl GetUnitResistance
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    ldr r0, [r4]
    ldr r0, [r0]
    bl GetUnitAffinityIcon
    adds r1, r0, #0
    movs r0, #1
    rsbs r0, r0, #0
    cmp r1, r0
    bne .L0808B194
    adds r0, r5, #0
    adds r0, #0x34
    movs r1, #2
    movs r2, #0x14
    bl PutSpecialChar
    b .L0808B5B6
    .align 2, 0
.L0808B190: .4byte 0x0200CBF0
.L0808B194:
    adds r0, r5, #0
    adds r0, #0x34
    movs r2, #0xa0
    lsls r2, r2, #7
    bl PutIcon
    b .L0808B5B6
.L0808B1A2:
    ldr r0, .L0808B1E4 @ =0x0200CBF0
    lsls r4, r7, #2
    adds r7, r4, r0
    ldr r0, [r7]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    str r4, [sp, #0x4c]
    cmp r5, #0
    bne .L0808B1F0
    ldr r0, .L0808B1E8 @ =0x0000127F
    bl DecodeMsg
    adds r3, r0, #0
    ldr r4, [sp, #0x50]
    ldr r6, [sp, #0x2c]
    adds r0, r4, r6
    lsls r0, r0, #3
    ldr r1, .L0808B1EC @ =0x0200D5A8
    adds r0, r0, r1
    ldr r1, [sp, #0x54]
    add r1, sl
    adds r1, #0x14
    mov r2, sb
    str r5, [sp]
    str r3, [sp, #4]
    movs r3, #0
    bl PutDrawText
    b .L0808B254
    .align 2, 0
.L0808B1E4: .4byte 0x0200CBF0
.L0808B1E8: .4byte 0x0000127F
.L0808B1EC: .4byte 0x0200D5A8
.L0808B1F0:
    ldr r0, [r7]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemName
    adds r5, r0, #0
    ldr r1, [sp, #0x50]
    ldr r2, [sp, #0x2c]
    adds r0, r1, r2
    lsls r0, r0, #3
    ldr r1, .L0808B2B0 @ =0x0200D5A8
    adds r0, r0, r1
    ldr r4, [sp, #0x54]
    add r4, sl
    adds r1, r4, #0
    adds r1, #0x14
    mov r2, sb
    movs r3, #0
    str r3, [sp]
    str r5, [sp, #4]
    bl PutDrawText
    adds r4, #0x10
    ldr r0, [r7]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemIconId
    adds r1, r0, #0
    movs r2, #0x80
    lsls r2, r2, #7
    adds r0, r4, #0
    bl PutIcon
    ldr r0, [r7]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemIconId
    bl func_08088D8C
.L0808B254:
    ldr r5, [sp, #0x54]
    add r5, sl
    adds r3, r5, #0
    adds r3, #0x24
    movs r1, #2
    mov r4, sb
    cmp r4, #0
    beq .L0808B266
    movs r1, #1
.L0808B266:
    ldr r0, .L0808B2B4 @ =0x0200CBF0
    ldr r6, [sp, #0x4c]
    adds r4, r6, r0
    ldr r0, [r4]
    movs r6, #4
    ldrsh r2, [r0, r6]
    adds r0, r3, #0
    bl PutNumberOrBlank
    adds r3, r5, #0
    adds r3, #0x2c
    movs r1, #2
    mov r0, sb
    cmp r0, #0
    beq .L0808B286
    movs r1, #1
.L0808B286:
    ldr r0, [r4]
    movs r6, #6
    ldrsh r2, [r0, r6]
    adds r0, r3, #0
    bl PutNumberOrBlank
    adds r1, r5, #0
    adds r1, #0x34
    movs r3, #2
    mov r0, sb
    cmp r0, #0
    beq .L0808B2A0
    movs r3, #1
.L0808B2A0:
    ldr r0, [r4]
    movs r4, #8
    ldrsh r2, [r0, r4]
    adds r0, r1, #0
    adds r1, r3, #0
    bl PutNumberOrBlank
    b .L0808B5B6
    .align 2, 0
.L0808B2B0: .4byte 0x0200D5A8
.L0808B2B4: .4byte 0x0200CBF0
.L0808B2B8:
    ldr r0, .L0808B2F8 @ =0x0200CBF0
    lsls r1, r7, #2
    adds r0, r1, r0
    ldr r0, [r0]
    ldr r2, [r0]
    ldr r5, [r2, #0xc]
    movs r0, #0x10
    ands r5, r0
    str r1, [sp, #0x4c]
    cmp r5, #0
    beq .L0808B300
    adds r0, r2, #0
    bl GetUnitRescueName
    adds r5, r0, #0
    ldr r6, [sp, #0x50]
    ldr r1, [sp, #0x2c]
    adds r0, r6, r1
    lsls r0, r0, #3
    ldr r1, .L0808B2FC @ =0x0200D5B0
    adds r0, r0, r1
    ldr r1, [sp, #0x54]
    add r1, sl
    adds r1, #0x24
    mov r2, sb
    rsbs r4, r2, #0
    movs r3, #0
    str r3, [sp]
    str r5, [sp, #4]
    bl PutDrawText
    b .L0808B328
    .align 2, 0
.L0808B2F8: .4byte 0x0200CBF0
.L0808B2FC: .4byte 0x0200D5B0
.L0808B300:
    ldr r0, .L0808B3D8 @ =0x0000127D
    bl DecodeMsg
    adds r3, r0, #0
    ldr r4, [sp, #0x50]
    ldr r6, [sp, #0x2c]
    adds r0, r4, r6
    lsls r0, r0, #3
    ldr r1, .L0808B3DC @ =0x0200D5B0
    adds r0, r0, r1
    ldr r1, [sp, #0x54]
    add r1, sl
    adds r1, #0x24
    mov r2, sb
    rsbs r4, r2, #0
    str r5, [sp]
    str r3, [sp, #4]
    movs r3, #0
    bl PutDrawText
.L0808B328:
    mov r8, r4
    ldr r7, [sp, #0x54]
    add r7, sl
    adds r3, r7, #0
    adds r3, #0x14
    movs r1, #2
    mov r4, sb
    cmp r4, #0
    beq .L0808B33C
    movs r1, #1
.L0808B33C:
    ldr r0, .L0808B3E0 @ =0x0200CBF0
    ldr r6, [sp, #0x4c]
    adds r4, r6, r0
    ldr r0, [r4]
    ldr r0, [r0]
    movs r2, #0x1d
    ldrsb r2, [r0, r2]
    ldr r0, [r0, #4]
    ldrb r0, [r0, #0x12]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r2, r2, r0
    adds r0, r3, #0
    bl PutNumberOrBlank
    adds r3, r7, #0
    adds r3, #0x1a
    movs r5, #2
    mov r0, sb
    cmp r0, #0
    beq .L0808B368
    movs r5, #1
.L0808B368:
    ldr r0, [r4]
    ldr r1, [r0]
    ldr r0, [r1, #4]
    movs r2, #0x11
    ldrsb r2, [r0, r2]
    ldr r0, [r1]
    ldrb r0, [r0, #0x13]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r2, r2, r0
    movs r0, #0x1a
    ldrsb r0, [r1, r0]
    adds r2, r2, r0
    adds r0, r3, #0
    adds r1, r5, #0
    bl PutNumberOrBlank
    adds r5, r7, #0
    adds r5, #0x20
    movs r6, #2
    mov r1, sb
    cmp r1, #0
    beq .L0808B398
    movs r6, #1
.L0808B398:
    ldr r0, [r4]
    ldr r0, [r0]
    bl GetUnitAid
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    ldr r0, [r4]
    ldr r0, [r0]
    bl GetUnitStatusName
    adds r4, r0, #0
    ldr r2, [sp, #0x50]
    ldr r3, [sp, #0x2c]
    adds r0, r2, r3
    lsls r0, r0, #3
    ldr r1, .L0808B3E4 @ =0x0200D5A8
    adds r0, r0, r1
    adds r1, r7, #0
    adds r1, #0x2e
    mov r6, r8
    mov r2, sb
    orrs r6, r2
    lsrs r2, r6, #0x1f
    movs r3, #0
    str r3, [sp]
    str r4, [sp, #4]
    bl PutDrawText
    b .L0808B5B6
    .align 2, 0
.L0808B3D8: .4byte 0x0000127D
.L0808B3DC: .4byte 0x0200D5B0
.L0808B3E0: .4byte 0x0200CBF0
.L0808B3E4: .4byte 0x0200D5A8
.L0808B3E8:
    movs r6, #0
    lsls r3, r7, #2
    ldr r0, .L0808B440 @ =0x0200CBF0
    adds r7, r3, r0
    ldr r5, [sp, #0x54]
    add r5, sl
.L0808B3F4:
    add r1, sp, #8
    ldr r0, .L0808B444 @ =0x0840F358
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldr r0, [r0]
    str r0, [r1]
    ldr r0, [r7]
    ldr r0, [r0]
    adds r0, #0x28
    adds r0, r0, r6
    ldrb r0, [r0]
    bl GetWeaponLevelFromExp
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    lsls r0, r6, #2
    adds r0, #0x14
    adds r3, r5, r0
    movs r1, #2
    cmp r4, #6
    bne .L0808B424
    movs r1, #4
.L0808B424:
    lsls r0, r4, #2
    add r0, sp
    adds r0, #8
    ldr r2, [r0]
    adds r0, r3, #0
    bl PutSpecialChar
    adds r0, r6, #1
    lsls r0, r0, #0x18
    lsrs r6, r0, #0x18
    cmp r6, #7
    bls .L0808B3F4
    b .L0808B5B6
    .align 2, 0
.L0808B440: .4byte 0x0200CBF0
.L0808B444: .4byte 0x0840F358
.L0808B448:
    ldr r1, [sp, #0x28]
    subs r1, #6
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    str r0, [sp, #0x38]
    movs r4, #0
    str r4, [sp, #0x3c]
    ldr r1, .L0808B500 @ =0x0200CBF0
    lsls r0, r7, #2
    adds r5, r0, r1
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitSupporterCount
    str r0, [sp, #0x40]
    adds r0, r6, #0
    adds r0, #0x10
    add r0, r8
    bl ClearText
    movs r6, #0
    ldr r0, [sp, #0x40]
    cmp r4, r0
    bge .L0808B56E
    adds r7, r5, #0
    mov r1, r8
    str r1, [sp, #0x44]
    ldr r2, [sp, #0x34]
    str r2, [sp, #0x48]
    mov r3, sb
    rsbs r3, r3, #0
    mov r0, sb
    orrs r3, r0
    mov r8, r3
.L0808B490:
    ldr r0, [r7]
    ldr r0, [r0]
    adds r1, r6, #0
    bl CanUnitSupportNow
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0808B562
    ldr r1, [sp, #0x3c]
    ldr r2, [sp, #0x38]
    cmp r1, r2
    blo .L0808B558
    ldr r0, [r7]
    ldr r0, [r0]
    adds r1, r6, #0
    bl GetUnitSupportUnit
    ldr r0, [r0, #0xc]
    movs r1, #8
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    cmp r5, #0
    bne .L0808B508
    ldr r0, [r7]
    ldr r0, [r0]
    adds r1, r6, #0
    bl GetUnitSupportPid
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    bl GetCharacterData
    ldrh r0, [r0]
    bl DecodeMsg
    adds r2, r0, #0
    lsls r0, r4, #3
    ldr r1, .L0808B504 @ =0x0200D5A8
    adds r0, r0, r1
    ldr r3, [sp, #0x44]
    adds r0, r3, r0
    lsls r1, r4, #1
    adds r1, r1, r4
    lsls r1, r1, #2
    adds r1, #0x12
    ldr r3, [sp, #0x48]
    adds r1, r3, r1
    str r5, [sp]
    str r2, [sp, #4]
    mov r3, r8
    lsrs r2, r3, #0x1f
    movs r3, #0
    bl PutDrawText
    b .L0808B546
    .align 2, 0
.L0808B500: .4byte 0x0200CBF0
.L0808B504: .4byte 0x0200D5A8
.L0808B508:
    ldr r0, [r7]
    ldr r0, [r0]
    adds r1, r6, #0
    bl GetUnitSupportPid
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    bl GetCharacterData
    ldrh r0, [r0]
    bl DecodeMsg
    adds r3, r0, #0
    lsls r0, r4, #3
    ldr r1, .L0808B554 @ =0x0200D5A8
    adds r0, r0, r1
    ldr r1, [sp, #0x44]
    adds r0, r1, r0
    lsls r1, r4, #1
    adds r1, r1, r4
    lsls r1, r1, #2
    adds r1, #0x12
    ldr r2, [sp, #0x48]
    adds r1, r2, r1
    movs r2, #0
    str r2, [sp]
    str r3, [sp, #4]
    movs r2, #1
    movs r3, #0
    bl PutDrawText
.L0808B546:
    adds r0, r4, #1
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    cmp r4, #3
    beq .L0808B56E
    b .L0808B562
    .align 2, 0
.L0808B554: .4byte 0x0200D5A8
.L0808B558:
    ldr r0, [sp, #0x3c]
    adds r0, #1
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    str r0, [sp, #0x3c]
.L0808B562:
    adds r0, r6, #1
    lsls r0, r0, #0x18
    lsrs r6, r0, #0x18
    ldr r3, [sp, #0x40]
    cmp r6, r3
    blt .L0808B490
.L0808B56E:
    cmp r4, #2
    bhi .L0808B5B6
    ldr r6, [sp, #0x50]
    ldr r1, [sp, #0x2c]
    adds r0, r6, r1
    lsls r5, r0, #3
    ldr r7, [sp, #0x54]
    add r7, sl
    mov r2, sb
    rsbs r6, r2, #0
    orrs r6, r2
.L0808B584:
    ldr r0, .L0808B5CC @ =0x0000127D
    bl DecodeMsg
    adds r3, r0, #0
    lsls r0, r4, #3
    ldr r1, .L0808B5D0 @ =0x0200D5A8
    adds r0, r0, r1
    adds r0, r5, r0
    lsls r1, r4, #1
    adds r1, r1, r4
    lsls r1, r1, #2
    adds r1, #0x12
    adds r1, r7, r1
    movs r2, #0
    str r2, [sp]
    str r3, [sp, #4]
    lsrs r2, r6, #0x1f
    movs r3, #0
    bl PutDrawText
    adds r0, r4, #1
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    cmp r4, #2
    bls .L0808B584
.L0808B5B6:
    movs r0, #1
    bl EnableBgSync
    add sp, #0x58
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808B5CC: .4byte 0x0000127D
.L0808B5D0: .4byte 0x0200D5A8
    func_end func_0808AD00

    thumb_func_start func_0808B5D4
func_0808B5D4: @ 0x0808B5D4
    ldr r0, [r0, #0xc]
    movs r1, #0xc0
    lsls r1, r1, #8
    ands r0, r1
    bx lr
    func_end func_0808B5D4

    thumb_func_start func_0808B5E0
func_0808B5E0: @ 0x0808B5E0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x68
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    lsls r1, r1, #0x18
    lsrs r2, r1, #0x18
    movs r1, #1
    ands r2, r1
    subs r0, #1
    cmp r0, #0x1f
    bls .L0808B602
    bl .L0808D9F0
.L0808B602:
    lsls r0, r0, #2
    ldr r1, .L0808B60C @ =.L0808B610
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L0808B60C: .4byte .L0808B610
.L0808B610: @ jump table
    .4byte .L0808B690 @ case 0
    .4byte .L0808B994 @ case 1
    .4byte .L0808B888 @ case 2
    .4byte .L0808BA98 @ case 3
    .4byte .L0808BB94 @ case 4
    .4byte .L0808BC9C @ case 5
    .4byte .L0808BDA4 @ case 6
    .4byte .L0808BEB0 @ case 7
    .4byte .L0808BFB8 @ case 8
    .4byte .L0808C0C0 @ case 9
    .4byte .L0808C1CC @ case 10
    .4byte .L0808C2D4 @ case 11
    .4byte .L0808C644 @ case 12
    .4byte .L0808C74C @ case 13
    .4byte .L0808C958 @ case 14
    .4byte .L0808CA4C @ case 15
    .4byte .L0808CB40 @ case 16
    .4byte .L0808CC34 @ case 17
    .4byte .L0808C3DC @ case 18
    .4byte .L0808C538 @ case 19
    .4byte .L0808CD64 @ case 20
    .4byte .L0808CE70 @ case 21
    .4byte .L0808CFFC @ case 22
    .4byte .L0808D100 @ case 23
    .4byte .L0808D204 @ case 24
    .4byte .L0808D300 @ case 25
    .4byte .L0808D3FC @ case 26
    .4byte .L0808D4F8 @ case 27
    .4byte .L0808D5F4 @ case 28
    .4byte .L0808D6F0 @ case 29
    .4byte .L0808D7EC @ case 30
    .4byte .L0808D8E4 @ case 31
.L0808B690:
    cmp r2, #0
    bne .L0808B78C
    movs r0, #0
    str r0, [sp, #0x40]
    movs r1, #0
    ldr r3, .L0808B784 @ =0x0200E668
    mov sl, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    bge .L0808B706
    adds r4, r3, #0
    mov sb, r4
    ldr r6, .L0808B788 @ =0x0200CBF0
    mov ip, r6
.L0808B6AE:
    movs r2, #0
    adds r0, r1, #1
    mov r7, sb
    ldrb r7, [r7]
    subs r1, r7, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808B6F8
    mov r8, ip
.L0808B6C0:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r0, [r4]
    ldr r1, [r0]
    lsls r0, r2, #2
    mov r2, r8
    adds r3, r0, r2
    ldr r2, [r3]
    ldr r0, [r2]
    ldr r0, [r0]
    ldrb r1, [r1, #0xa]
    ldrb r0, [r0, #0xa]
    cmp r1, r0
    bhs .L0808B6EA
    str r4, [r3]
    str r2, [r5]
    movs r3, #1
    str r3, [sp, #0x40]
.L0808B6EA:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r4, sb
    ldrb r4, [r4]
    subs r0, r4, r7
    cmp r2, r0
    blt .L0808B6C0
.L0808B6F8:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r6, sl
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808B6AE
.L0808B706:
    movs r1, #0
    ldr r7, .L0808B784 @ =0x0200E668
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    bge .L0808B77E
    mov sl, r7
.L0808B714:
    movs r2, #0
    adds r0, r1, #1
    mov r3, sl
    ldrb r3, [r3]
    subs r1, r3, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808B770
    ldr r4, .L0808B788 @ =0x0200CBF0
    mov sb, r4
    movs r6, #2
    mov r8, r6
    mov ip, r7
.L0808B72E:
    adds r0, r2, #1
    str r0, [sp, #0x60]
    lsls r0, r0, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r0, [r4]
    ldr r1, [r0, #0xc]
    mov r3, r8
    ands r1, r3
    lsls r0, r2, #2
    mov r6, sb
    adds r3, r0, r6
    ldr r2, [r3]
    ldr r0, [r2]
    ldr r0, [r0, #0xc]
    mov r6, r8
    ands r0, r6
    cmp r1, r0
    bhs .L0808B75E
    str r4, [r3]
    str r2, [r5]
    movs r0, #1
    str r0, [sp, #0x40]
.L0808B75E:
    ldr r1, [sp, #0x60]
    lsls r0, r1, #0x18
    lsrs r2, r0, #0x18
    mov r3, sl
    ldrb r3, [r3]
    mov r4, ip
    subs r0, r3, r4
    cmp r2, r0
    blt .L0808B72E
.L0808B770:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r6, .L0808B784 @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808B714
.L0808B77E:
    ldr r7, [sp, #0x40]
    bl .L0808D95C
    .align 2, 0
.L0808B784: .4byte 0x0200E668
.L0808B788: .4byte 0x0200CBF0
.L0808B78C:
    movs r0, #0
    str r0, [sp, #0x44]
    movs r1, #0
    ldr r2, .L0808B880 @ =0x0200E668
    mov sl, r2
    ldrb r0, [r2]
    subs r0, #1
    ldr r3, [sp, #0x44]
    cmp r3, r0
    bge .L0808B800
    adds r4, r2, #0
    mov sb, r4
    ldr r6, .L0808B884 @ =0x0200CBF0
    mov ip, r6
.L0808B7A8:
    movs r2, #0
    adds r0, r1, #1
    mov r7, sb
    ldrb r7, [r7]
    subs r1, r7, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808B7F2
    mov r8, ip
.L0808B7BA:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r0, [r4]
    ldr r1, [r0]
    lsls r0, r2, #2
    mov r2, r8
    adds r3, r0, r2
    ldr r2, [r3]
    ldr r0, [r2]
    ldr r0, [r0]
    ldrb r1, [r1, #0xa]
    ldrb r0, [r0, #0xa]
    cmp r1, r0
    bls .L0808B7E4
    str r4, [r3]
    str r2, [r5]
    movs r3, #1
    str r3, [sp, #0x44]
.L0808B7E4:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r4, sb
    ldrb r4, [r4]
    subs r0, r4, r7
    cmp r2, r0
    blt .L0808B7BA
.L0808B7F2:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r6, sl
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808B7A8
.L0808B800:
    movs r1, #0
    ldr r7, .L0808B880 @ =0x0200E668
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    bge .L0808B878
    mov sl, r7
.L0808B80E:
    movs r2, #0
    adds r0, r1, #1
    mov r3, sl
    ldrb r3, [r3]
    subs r1, r3, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808B86A
    ldr r4, .L0808B884 @ =0x0200CBF0
    mov sb, r4
    movs r6, #2
    mov r8, r6
    mov ip, r7
.L0808B828:
    adds r0, r2, #1
    str r0, [sp, #0x60]
    lsls r0, r0, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r0, [r4]
    ldr r1, [r0, #0xc]
    mov r3, r8
    ands r1, r3
    lsls r0, r2, #2
    mov r6, sb
    adds r3, r0, r6
    ldr r2, [r3]
    ldr r0, [r2]
    ldr r0, [r0, #0xc]
    mov r6, r8
    ands r0, r6
    cmp r1, r0
    bls .L0808B858
    str r4, [r3]
    str r2, [r5]
    movs r0, #1
    str r0, [sp, #0x44]
.L0808B858:
    ldr r1, [sp, #0x60]
    lsls r0, r1, #0x18
    lsrs r2, r0, #0x18
    mov r3, sl
    ldrb r3, [r3]
    mov r4, ip
    subs r0, r3, r4
    cmp r2, r0
    blt .L0808B828
.L0808B86A:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r6, .L0808B880 @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808B80E
.L0808B878:
    ldr r7, [sp, #0x44]
    bl .L0808D95C
    .align 2, 0
.L0808B880: .4byte 0x0200E668
.L0808B884: .4byte 0x0200CBF0
.L0808B888:
    cmp r2, #0
    bne .L0808B910
    movs r0, #0
    mov sl, r0
    movs r1, #0
    ldr r3, .L0808B908 @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808B8A2
    bl .L0808D9DE
.L0808B8A2:
    adds r4, r3, #0
    mov sb, r4
.L0808B8A6:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808B8F6
    ldr r0, .L0808B90C @ =0x0200CBF0
    mov r8, r0
.L0808B8BA:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    ldrb r1, [r1, #8]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    ldrb r0, [r0, #8]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r1, r0
    ble .L0808B8E8
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808B8E8:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808B8BA
.L0808B8F6:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808B8A6
    bl .L0808D9DE
    .align 2, 0
.L0808B908: .4byte 0x0200E668
.L0808B90C: .4byte 0x0200CBF0
.L0808B910:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808B98C @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808B924
    bl .L0808D9DE
.L0808B924:
    adds r3, r2, #0
    mov sb, r3
.L0808B928:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808B978
    ldr r6, .L0808B990 @ =0x0200CBF0
    mov r8, r6
.L0808B93C:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    ldrb r1, [r1, #8]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    ldrb r0, [r0, #8]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r1, r0
    bge .L0808B96A
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808B96A:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808B93C
.L0808B978:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808B928
    bl .L0808D9DE
    .align 2, 0
.L0808B98C: .4byte 0x0200E668
.L0808B990: .4byte 0x0200CBF0
.L0808B994:
    cmp r2, #0
    bne .L0808BA18
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808BA10 @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808B9AC
    bl .L0808D9DE
.L0808B9AC:
    adds r4, r3, #0
    mov sb, r4
.L0808B9B0:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808B9FC
    ldr r0, .L0808BA14 @ =0x0200CBF0
    mov r8, r0
.L0808B9C4:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r0, [r4]
    ldr r1, [r0, #4]
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    ldr r0, [r0, #4]
    ldrb r1, [r1, #0xa]
    ldrb r0, [r0, #0xa]
    cmp r1, r0
    bhs .L0808B9EE
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808B9EE:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808B9C4
.L0808B9FC:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808B9B0
    bl .L0808D9DE
    .align 2, 0
.L0808BA10: .4byte 0x0200E668
.L0808BA14: .4byte 0x0200CBF0
.L0808BA18:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808BA90 @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808BA2C
    bl .L0808D9DE
.L0808BA2C:
    adds r3, r2, #0
    mov sb, r3
.L0808BA30:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808BA7C
    ldr r6, .L0808BA94 @ =0x0200CBF0
    mov r8, r6
.L0808BA44:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r0, [r4]
    ldr r1, [r0, #4]
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    ldr r0, [r0, #4]
    ldrb r1, [r1, #0xa]
    ldrb r0, [r0, #0xa]
    cmp r1, r0
    bls .L0808BA6E
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808BA6E:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808BA44
.L0808BA7C:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808BA30
    bl .L0808D9DE
    .align 2, 0
.L0808BA90: .4byte 0x0200E668
.L0808BA94: .4byte 0x0200CBF0
.L0808BA98:
    cmp r2, #0
    bne .L0808BB18
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808BB10 @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808BAB0
    bl .L0808D9DE
.L0808BAB0:
    adds r4, r3, #0
    mov sb, r4
.L0808BAB4:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808BAFC
    ldr r0, .L0808BB14 @ =0x0200CBF0
    mov r8, r0
.L0808BAC8:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    ldrb r1, [r1, #9]
    ldrb r0, [r0, #9]
    cmp r1, r0
    bls .L0808BAEE
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808BAEE:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808BAC8
.L0808BAFC:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808BAB4
    bl .L0808D9DE
    .align 2, 0
.L0808BB10: .4byte 0x0200E668
.L0808BB14: .4byte 0x0200CBF0
.L0808BB18:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808BB8C @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808BB2C
    bl .L0808D9DE
.L0808BB2C:
    adds r3, r2, #0
    mov sb, r3
.L0808BB30:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808BB78
    ldr r6, .L0808BB90 @ =0x0200CBF0
    mov r8, r6
.L0808BB44:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    ldrb r1, [r1, #9]
    ldrb r0, [r0, #9]
    cmp r1, r0
    bhs .L0808BB6A
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808BB6A:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808BB44
.L0808BB78:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808BB30
    bl .L0808D9DE
    .align 2, 0
.L0808BB8C: .4byte 0x0200E668
.L0808BB90: .4byte 0x0200CBF0
.L0808BB94:
    cmp r2, #0
    bne .L0808BC18
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808BC10 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808BBAA
    bl .L0808D8CE
.L0808BBAA:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808BBFC
    ldr r2, .L0808BC14 @ =0x0200CBF0
    mov sb, r2
.L0808BBBC:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r3, sb
    adds r6, r0, r3
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitCurrentHp
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitCurrentHp
    cmp r4, r0
    ble .L0808BBEC
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r2, #1
    mov sl, r2
.L0808BBEC:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808BC10 @ =0x0200E668
    ldrb r0, [r0]
    mov r3, r8
    subs r0, r0, r3
    cmp r5, r0
    blt .L0808BBBC
.L0808BBFC:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808BC10 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808BBAA
    bl .L0808D8CE
    .align 2, 0
.L0808BC10: .4byte 0x0200E668
.L0808BC14: .4byte 0x0200CBF0
.L0808BC18:
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r2, .L0808BC94 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808BC2C
    bl .L0808D95A
.L0808BC2C:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808BC7E
    ldr r0, .L0808BC98 @ =0x0200CBF0
    mov sb, r0
.L0808BC3E:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitCurrentHp
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r2, sb
    adds r5, r0, r2
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitCurrentHp
    cmp r4, r0
    bge .L0808BC6E
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r3, #1
    mov sl, r3
.L0808BC6E:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808BC94 @ =0x0200E668
    ldrb r0, [r0]
    mov r4, r8
    subs r0, r0, r4
    cmp r5, r0
    blt .L0808BC3E
.L0808BC7E:
    mov r6, r8
    lsls r0, r6, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808BC94 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808BC2C
    bl .L0808D95A
    .align 2, 0
.L0808BC94: .4byte 0x0200E668
.L0808BC98: .4byte 0x0200CBF0
.L0808BC9C:
    cmp r2, #0
    bne .L0808BD24
    movs r0, #0
    mov sl, r0
    movs r1, #0
    ldr r3, .L0808BD1C @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808BCB4
    bl .L0808D9DE
.L0808BCB4:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808BD06
    ldr r1, .L0808BD20 @ =0x0200CBF0
    mov sb, r1
.L0808BCC6:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r2, sb
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitMaxHp
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r3, sb
    adds r5, r0, r3
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitMaxHp
    cmp r4, r0
    ble .L0808BCF6
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r4, #1
    mov sl, r4
.L0808BCF6:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808BD1C @ =0x0200E668
    ldrb r0, [r0]
    mov r6, r8
    subs r0, r0, r6
    cmp r5, r0
    blt .L0808BCC6
.L0808BD06:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808BD1C @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808BCB4
    bl .L0808D9DE
    .align 2, 0
.L0808BD1C: .4byte 0x0200E668
.L0808BD20: .4byte 0x0200CBF0
.L0808BD24:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808BD9C @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808BD36
    bl .L0808D8CE
.L0808BD36:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808BD88
    ldr r2, .L0808BDA0 @ =0x0200CBF0
    mov sb, r2
.L0808BD48:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r3, sb
    adds r6, r0, r3
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitMaxHp
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitMaxHp
    cmp r4, r0
    bge .L0808BD78
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r2, #1
    mov sl, r2
.L0808BD78:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808BD9C @ =0x0200E668
    ldrb r0, [r0]
    mov r3, r8
    subs r0, r0, r3
    cmp r5, r0
    blt .L0808BD48
.L0808BD88:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808BD9C @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808BD36
    bl .L0808D8CE
    .align 2, 0
.L0808BD9C: .4byte 0x0200E668
.L0808BDA0: .4byte 0x0200CBF0
.L0808BDA4:
    cmp r2, #0
    bne .L0808BE2C
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r3, .L0808BE24 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808BDBC
    bl .L0808D95A
.L0808BDBC:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808BE0E
    ldr r0, .L0808BE28 @ =0x0200CBF0
    mov sb, r0
.L0808BDCE:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitPower
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r2, sb
    adds r5, r0, r2
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitPower
    cmp r4, r0
    ble .L0808BDFE
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r3, #1
    mov sl, r3
.L0808BDFE:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808BE24 @ =0x0200E668
    ldrb r0, [r0]
    mov r4, r8
    subs r0, r0, r4
    cmp r5, r0
    blt .L0808BDCE
.L0808BE0E:
    mov r6, r8
    lsls r0, r6, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808BE24 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808BDBC
    bl .L0808D95A
    .align 2, 0
.L0808BE24: .4byte 0x0200E668
.L0808BE28: .4byte 0x0200CBF0
.L0808BE2C:
    movs r0, #0
    mov sl, r0
    movs r1, #0
    ldr r2, .L0808BEA8 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808BE40
    bl .L0808D9DE
.L0808BE40:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808BE92
    ldr r1, .L0808BEAC @ =0x0200CBF0
    mov sb, r1
.L0808BE52:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r2, sb
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitPower
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r3, sb
    adds r5, r0, r3
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitPower
    cmp r4, r0
    bge .L0808BE82
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r4, #1
    mov sl, r4
.L0808BE82:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808BEA8 @ =0x0200E668
    ldrb r0, [r0]
    mov r6, r8
    subs r0, r0, r6
    cmp r5, r0
    blt .L0808BE52
.L0808BE92:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808BEA8 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808BE40
    bl .L0808D9DE
    .align 2, 0
.L0808BEA8: .4byte 0x0200E668
.L0808BEAC: .4byte 0x0200CBF0
.L0808BEB0:
    cmp r2, #0
    bne .L0808BF34
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808BF2C @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808BEC6
    bl .L0808D8CE
.L0808BEC6:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808BF18
    ldr r2, .L0808BF30 @ =0x0200CBF0
    mov sb, r2
.L0808BED8:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r3, sb
    adds r6, r0, r3
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitSkill
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitSkill
    cmp r4, r0
    ble .L0808BF08
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r2, #1
    mov sl, r2
.L0808BF08:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808BF2C @ =0x0200E668
    ldrb r0, [r0]
    mov r3, r8
    subs r0, r0, r3
    cmp r5, r0
    blt .L0808BED8
.L0808BF18:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808BF2C @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808BEC6
    bl .L0808D8CE
    .align 2, 0
.L0808BF2C: .4byte 0x0200E668
.L0808BF30: .4byte 0x0200CBF0
.L0808BF34:
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r2, .L0808BFB0 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808BF48
    bl .L0808D95A
.L0808BF48:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808BF9A
    ldr r0, .L0808BFB4 @ =0x0200CBF0
    mov sb, r0
.L0808BF5A:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitSkill
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r2, sb
    adds r5, r0, r2
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitSkill
    cmp r4, r0
    bge .L0808BF8A
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r3, #1
    mov sl, r3
.L0808BF8A:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808BFB0 @ =0x0200E668
    ldrb r0, [r0]
    mov r4, r8
    subs r0, r0, r4
    cmp r5, r0
    blt .L0808BF5A
.L0808BF9A:
    mov r6, r8
    lsls r0, r6, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808BFB0 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808BF48
    bl .L0808D95A
    .align 2, 0
.L0808BFB0: .4byte 0x0200E668
.L0808BFB4: .4byte 0x0200CBF0
.L0808BFB8:
    cmp r2, #0
    bne .L0808C040
    movs r0, #0
    mov sl, r0
    movs r1, #0
    ldr r3, .L0808C038 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808BFD0
    bl .L0808D9DE
.L0808BFD0:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C022
    ldr r1, .L0808C03C @ =0x0200CBF0
    mov sb, r1
.L0808BFE2:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r2, sb
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitSpeed
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r3, sb
    adds r5, r0, r3
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitSpeed
    cmp r4, r0
    ble .L0808C012
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r4, #1
    mov sl, r4
.L0808C012:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C038 @ =0x0200E668
    ldrb r0, [r0]
    mov r6, r8
    subs r0, r0, r6
    cmp r5, r0
    blt .L0808BFE2
.L0808C022:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808C038 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808BFD0
    bl .L0808D9DE
    .align 2, 0
.L0808C038: .4byte 0x0200E668
.L0808C03C: .4byte 0x0200CBF0
.L0808C040:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808C0B8 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808C052
    bl .L0808D8CE
.L0808C052:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C0A4
    ldr r2, .L0808C0BC @ =0x0200CBF0
    mov sb, r2
.L0808C064:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r3, sb
    adds r6, r0, r3
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitSpeed
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitSpeed
    cmp r4, r0
    bge .L0808C094
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r2, #1
    mov sl, r2
.L0808C094:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C0B8 @ =0x0200E668
    ldrb r0, [r0]
    mov r3, r8
    subs r0, r0, r3
    cmp r5, r0
    blt .L0808C064
.L0808C0A4:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808C0B8 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808C052
    bl .L0808D8CE
    .align 2, 0
.L0808C0B8: .4byte 0x0200E668
.L0808C0BC: .4byte 0x0200CBF0
.L0808C0C0:
    cmp r2, #0
    bne .L0808C148
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r3, .L0808C140 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808C0D8
    bl .L0808D95A
.L0808C0D8:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C12A
    ldr r0, .L0808C144 @ =0x0200CBF0
    mov sb, r0
.L0808C0EA:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitLuck
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r2, sb
    adds r5, r0, r2
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitLuck
    cmp r4, r0
    ble .L0808C11A
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r3, #1
    mov sl, r3
.L0808C11A:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C140 @ =0x0200E668
    ldrb r0, [r0]
    mov r4, r8
    subs r0, r0, r4
    cmp r5, r0
    blt .L0808C0EA
.L0808C12A:
    mov r6, r8
    lsls r0, r6, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808C140 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808C0D8
    bl .L0808D95A
    .align 2, 0
.L0808C140: .4byte 0x0200E668
.L0808C144: .4byte 0x0200CBF0
.L0808C148:
    movs r0, #0
    mov sl, r0
    movs r1, #0
    ldr r2, .L0808C1C4 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808C15C
    bl .L0808D9DE
.L0808C15C:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C1AE
    ldr r1, .L0808C1C8 @ =0x0200CBF0
    mov sb, r1
.L0808C16E:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r2, sb
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitLuck
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r3, sb
    adds r5, r0, r3
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitLuck
    cmp r4, r0
    bge .L0808C19E
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r4, #1
    mov sl, r4
.L0808C19E:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C1C4 @ =0x0200E668
    ldrb r0, [r0]
    mov r6, r8
    subs r0, r0, r6
    cmp r5, r0
    blt .L0808C16E
.L0808C1AE:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808C1C4 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808C15C
    bl .L0808D9DE
    .align 2, 0
.L0808C1C4: .4byte 0x0200E668
.L0808C1C8: .4byte 0x0200CBF0
.L0808C1CC:
    cmp r2, #0
    bne .L0808C250
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808C248 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808C1E2
    bl .L0808D8CE
.L0808C1E2:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C234
    ldr r2, .L0808C24C @ =0x0200CBF0
    mov sb, r2
.L0808C1F4:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r3, sb
    adds r6, r0, r3
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitDefense
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitDefense
    cmp r4, r0
    ble .L0808C224
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r2, #1
    mov sl, r2
.L0808C224:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C248 @ =0x0200E668
    ldrb r0, [r0]
    mov r3, r8
    subs r0, r0, r3
    cmp r5, r0
    blt .L0808C1F4
.L0808C234:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808C248 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808C1E2
    bl .L0808D8CE
    .align 2, 0
.L0808C248: .4byte 0x0200E668
.L0808C24C: .4byte 0x0200CBF0
.L0808C250:
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r2, .L0808C2CC @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808C264
    bl .L0808D95A
.L0808C264:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C2B6
    ldr r0, .L0808C2D0 @ =0x0200CBF0
    mov sb, r0
.L0808C276:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitDefense
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r2, sb
    adds r5, r0, r2
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitDefense
    cmp r4, r0
    bge .L0808C2A6
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r3, #1
    mov sl, r3
.L0808C2A6:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C2CC @ =0x0200E668
    ldrb r0, [r0]
    mov r4, r8
    subs r0, r0, r4
    cmp r5, r0
    blt .L0808C276
.L0808C2B6:
    mov r6, r8
    lsls r0, r6, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808C2CC @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808C264
    bl .L0808D95A
    .align 2, 0
.L0808C2CC: .4byte 0x0200E668
.L0808C2D0: .4byte 0x0200CBF0
.L0808C2D4:
    cmp r2, #0
    bne .L0808C35C
    movs r0, #0
    mov sl, r0
    movs r1, #0
    ldr r3, .L0808C354 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808C2EC
    bl .L0808D9DE
.L0808C2EC:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C33E
    ldr r1, .L0808C358 @ =0x0200CBF0
    mov sb, r1
.L0808C2FE:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r2, sb
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitResistance
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r3, sb
    adds r5, r0, r3
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitResistance
    cmp r4, r0
    ble .L0808C32E
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r4, #1
    mov sl, r4
.L0808C32E:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C354 @ =0x0200E668
    ldrb r0, [r0]
    mov r6, r8
    subs r0, r0, r6
    cmp r5, r0
    blt .L0808C2FE
.L0808C33E:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808C354 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808C2EC
    bl .L0808D9DE
    .align 2, 0
.L0808C354: .4byte 0x0200E668
.L0808C358: .4byte 0x0200CBF0
.L0808C35C:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808C3D4 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808C36E
    bl .L0808D8CE
.L0808C36E:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C3C0
    ldr r2, .L0808C3D8 @ =0x0200CBF0
    mov sb, r2
.L0808C380:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r3, sb
    adds r6, r0, r3
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitResistance
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitResistance
    cmp r4, r0
    bge .L0808C3B0
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r2, #1
    mov sl, r2
.L0808C3B0:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C3D4 @ =0x0200E668
    ldrb r0, [r0]
    mov r3, r8
    subs r0, r0, r3
    cmp r5, r0
    blt .L0808C380
.L0808C3C0:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808C3D4 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808C36E
    bl .L0808D8CE
    .align 2, 0
.L0808C3D4: .4byte 0x0200E668
.L0808C3D8: .4byte 0x0200CBF0
.L0808C3DC:
    cmp r2, #0
    bne .L0808C48C
    movs r7, #0
    str r7, [sp, #0x48]
    movs r1, #0
    ldr r3, .L0808C484 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    bge .L0808C47C
    adds r4, r3, #0
    mov sl, r4
.L0808C3F4:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sl
    ldrb r6, [r6]
    subs r1, r6, r0
    mov sb, r0
    cmp r2, r1
    bge .L0808C46C
    ldr r7, .L0808C488 @ =0x0200CBF0
    mov ip, r7
.L0808C408:
    adds r0, r2, #1
    mov r8, r0
    lsls r0, r0, #2
    mov r1, ip
    adds r7, r0, r1
    ldr r6, [r7]
    ldr r1, [r6]
    ldr r0, [r1, #4]
    movs r3, #0x11
    ldrsb r3, [r0, r3]
    ldr r0, [r1]
    ldrb r0, [r0, #0x13]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r3, r3, r0
    movs r0, #0x1a
    ldrsb r0, [r1, r0]
    adds r3, r3, r0
    lsls r0, r2, #2
    mov r2, ip
    adds r4, r0, r2
    ldr r5, [r4]
    ldr r2, [r5]
    ldr r0, [r2, #4]
    ldrb r0, [r0, #0x11]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    ldr r1, [r2]
    ldrb r1, [r1, #0x13]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    adds r0, r0, r1
    movs r1, #0x1a
    ldrsb r1, [r2, r1]
    adds r0, r0, r1
    cmp r3, r0
    ble .L0808C45A
    str r6, [r4]
    str r5, [r7]
    movs r3, #1
    str r3, [sp, #0x48]
.L0808C45A:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r2, r0, #0x18
    mov r6, sl
    ldrb r6, [r6]
    mov r7, sb
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808C408
.L0808C46C:
    mov r1, sb
    lsls r0, r1, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808C484 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808C3F4
.L0808C47C:
    ldr r3, [sp, #0x48]
    bl .L0808CD4E
    .align 2, 0
.L0808C484: .4byte 0x0200E668
.L0808C488: .4byte 0x0200CBF0
.L0808C48C:
    movs r4, #0
    str r4, [sp, #0x4c]
    movs r1, #0
    ldr r6, .L0808C530 @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r4, r0
    bge .L0808C528
    adds r7, r6, #0
    mov sl, r7
.L0808C4A0:
    movs r2, #0
    adds r0, r1, #1
    mov r3, sl
    ldrb r3, [r3]
    subs r1, r3, r0
    mov sb, r0
    cmp r2, r1
    bge .L0808C518
    ldr r4, .L0808C534 @ =0x0200CBF0
    mov ip, r4
.L0808C4B4:
    adds r6, r2, #1
    mov r8, r6
    lsls r0, r6, #2
    mov r1, ip
    adds r7, r0, r1
    ldr r6, [r7]
    ldr r1, [r6]
    ldr r0, [r1, #4]
    movs r3, #0x11
    ldrsb r3, [r0, r3]
    ldr r0, [r1]
    ldrb r0, [r0, #0x13]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r3, r3, r0
    movs r0, #0x1a
    ldrsb r0, [r1, r0]
    adds r3, r3, r0
    lsls r0, r2, #2
    mov r2, ip
    adds r4, r0, r2
    ldr r5, [r4]
    ldr r2, [r5]
    ldr r0, [r2, #4]
    ldrb r0, [r0, #0x11]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    ldr r1, [r2]
    ldrb r1, [r1, #0x13]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    adds r0, r0, r1
    movs r1, #0x1a
    ldrsb r1, [r2, r1]
    adds r0, r0, r1
    cmp r3, r0
    bge .L0808C506
    str r6, [r4]
    str r5, [r7]
    movs r3, #1
    str r3, [sp, #0x4c]
.L0808C506:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r2, r0, #0x18
    mov r6, sl
    ldrb r6, [r6]
    mov r7, sb
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808C4B4
.L0808C518:
    mov r1, sb
    lsls r0, r1, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808C530 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808C4A0
.L0808C528:
    ldr r3, [sp, #0x4c]
    bl .L0808CD4E
    .align 2, 0
.L0808C530: .4byte 0x0200E668
.L0808C534: .4byte 0x0200CBF0
.L0808C538:
    cmp r2, #0
    bne .L0808C5C0
    movs r4, #0
    mov sl, r4
    movs r1, #0
    ldr r3, .L0808C5B8 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808C550
    bl .L0808D95A
.L0808C550:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C5A2
    ldr r6, .L0808C5BC @ =0x0200CBF0
    mov sb, r6
.L0808C562:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitAid
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r2, sb
    adds r5, r0, r2
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitAid
    cmp r4, r0
    ble .L0808C592
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r3, #1
    mov sl, r3
.L0808C592:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C5B8 @ =0x0200E668
    ldrb r0, [r0]
    mov r4, r8
    subs r0, r0, r4
    cmp r5, r0
    blt .L0808C562
.L0808C5A2:
    mov r6, r8
    lsls r0, r6, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808C5B8 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808C550
    bl .L0808D95A
    .align 2, 0
.L0808C5B8: .4byte 0x0200E668
.L0808C5BC: .4byte 0x0200CBF0
.L0808C5C0:
    movs r0, #0
    mov sl, r0
    movs r1, #0
    ldr r2, .L0808C63C @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808C5D4
    bl .L0808D9DE
.L0808C5D4:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C626
    ldr r1, .L0808C640 @ =0x0200CBF0
    mov sb, r1
.L0808C5E6:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r2, sb
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitAid
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r3, sb
    adds r5, r0, r3
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitAid
    cmp r4, r0
    bge .L0808C616
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r4, #1
    mov sl, r4
.L0808C616:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C63C @ =0x0200E668
    ldrb r0, [r0]
    mov r6, r8
    subs r0, r0, r6
    cmp r5, r0
    blt .L0808C5E6
.L0808C626:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808C63C @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808C5D4
    bl .L0808D9DE
    .align 2, 0
.L0808C63C: .4byte 0x0200E668
.L0808C640: .4byte 0x0200CBF0
.L0808C644:
    cmp r2, #0
    bne .L0808C6C8
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808C6C0 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808C65A
    bl .L0808D8CE
.L0808C65A:
    movs r5, #0
    adds r0, r1, #1
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C6AC
    ldr r2, .L0808C6C4 @ =0x0200CBF0
    mov sb, r2
.L0808C66C:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r3, sb
    adds r6, r0, r3
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitAffinityIcon
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r1, sb
    adds r5, r0, r1
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitAffinityIcon
    cmp r4, r0
    bge .L0808C69C
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r2, #1
    mov sl, r2
.L0808C69C:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C6C0 @ =0x0200E668
    ldrb r0, [r0]
    mov r3, r8
    subs r0, r0, r3
    cmp r5, r0
    blt .L0808C66C
.L0808C6AC:
    mov r4, r8
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r3, .L0808C6C0 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r1, r0
    blt .L0808C65A
    bl .L0808D8CE
    .align 2, 0
.L0808C6C0: .4byte 0x0200E668
.L0808C6C4: .4byte 0x0200CBF0
.L0808C6C8:
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r2, .L0808C744 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808C6DC
    bl .L0808D95A
.L0808C6DC:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808C72E
    ldr r0, .L0808C748 @ =0x0200CBF0
    mov sb, r0
.L0808C6EE:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitAffinityIcon
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r2, sb
    adds r5, r0, r2
    ldr r0, [r5]
    ldr r0, [r0]
    bl GetUnitAffinityIcon
    cmp r4, r0
    ble .L0808C71E
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r3, #1
    mov sl, r3
.L0808C71E:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808C744 @ =0x0200E668
    ldrb r0, [r0]
    mov r4, r8
    subs r0, r0, r4
    cmp r5, r0
    blt .L0808C6EE
.L0808C72E:
    mov r6, r8
    lsls r0, r6, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808C744 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808C6DC
    bl .L0808D95A
    .align 2, 0
.L0808C744: .4byte 0x0200E668
.L0808C748: .4byte 0x0200CBF0
.L0808C74C:
    cmp r2, #0
    beq .L0808C752
    b .L0808C854
.L0808C752:
    movs r0, #0
    str r0, [sp, #0x50]
    movs r4, #0
    ldr r0, .L0808C790 @ =0x0200E668
    ldrb r0, [r0]
    cmp r2, r0
    bhs .L0808C78A
    ldr r5, .L0808C794 @ =0x0200CBF0
.L0808C762:
    lsls r0, r4, #2
    adds r0, r0, r5
    ldr r0, [r0]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemIndex
    mov r2, sp
    adds r1, r2, r4
    strb r0, [r1]
    adds r0, r4, #1
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    ldr r0, .L0808C790 @ =0x0200E668
    ldrb r0, [r0]
    cmp r4, r0
    blo .L0808C762
.L0808C78A:
    movs r4, #0
    b .L0808C842
    .align 2, 0
.L0808C790: .4byte 0x0200E668
.L0808C794: .4byte 0x0200CBF0
.L0808C798:
    movs r6, #0
    adds r0, r4, #1
    ldrb r1, [r1]
    subs r1, r1, r0
    str r0, [sp, #0x58]
    cmp r6, r1
    bge .L0808C83C
    ldr r3, .L0808C7E4 @ =0x0200CBF0
    mov sl, r3
.L0808C7AA:
    adds r0, r6, #1
    mov r4, sp
    adds r4, r4, r0
    mov r8, r4
    mov r7, sp
    adds r5, r7, r6
    ldrb r4, [r4]
    adds r3, r4, #0
    ldrb r2, [r5]
    mov sb, r0
    cmp r3, r2
    bls .L0808C7E8
    adds r1, r2, #0
    strb r4, [r5]
    mov r0, r8
    strb r1, [r0]
    lsls r2, r6, #2
    add r2, sl
    ldr r3, [r2]
    mov r4, sb
    lsls r1, r4, #2
    add r1, sl
    ldr r0, [r1]
    str r0, [r2]
    str r3, [r1]
    movs r6, #1
    str r6, [sp, #0x50]
    b .L0808C82A
    .align 2, 0
.L0808C7E4: .4byte 0x0200CBF0
.L0808C7E8:
    cmp r3, r2
    bne .L0808C82A
    mov r7, sb
    lsls r0, r7, #2
    mov r1, sl
    adds r7, r0, r1
    ldr r0, [r7]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    adds r4, r0, #0
    lsls r0, r6, #2
    mov r2, sl
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r4, r4, #0x10
    lsls r0, r0, #0x10
    cmp r4, r0
    bls .L0808C82A
    ldrb r1, [r5]
    mov r3, r8
    ldrb r0, [r3]
    strb r0, [r5]
    strb r1, [r3]
    ldr r3, [r6]
    ldr r0, [r7]
    str r0, [r6]
    str r3, [r7]
    movs r4, #1
    str r4, [sp, #0x50]
.L0808C82A:
    mov r6, sb
    lsls r0, r6, #0x18
    lsrs r6, r0, #0x18
    ldr r0, .L0808C850 @ =0x0200E668
    ldrb r0, [r0]
    ldr r7, [sp, #0x58]
    subs r0, r0, r7
    cmp r6, r0
    blt .L0808C7AA
.L0808C83C:
    ldr r1, [sp, #0x58]
    lsls r0, r1, #0x18
    lsrs r4, r0, #0x18
.L0808C842:
    ldr r1, .L0808C850 @ =0x0200E668
    ldrb r0, [r1]
    subs r0, #1
    cmp r4, r0
    blt .L0808C798
    ldr r2, [sp, #0x50]
    b .L0808C946
    .align 2, 0
.L0808C850: .4byte 0x0200E668
.L0808C854:
    movs r3, #0
    str r3, [sp, #0x54]
    movs r4, #0
    ldr r0, .L0808C890 @ =0x0200E668
    ldrb r0, [r0]
    cmp r3, r0
    bhs .L0808C88C
    ldr r5, .L0808C894 @ =0x0200CBF0
.L0808C864:
    lsls r0, r4, #2
    adds r0, r0, r5
    ldr r0, [r0]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl GetItemIndex
    mov r6, sp
    adds r1, r6, r4
    strb r0, [r1]
    adds r0, r4, #1
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    ldr r0, .L0808C890 @ =0x0200E668
    ldrb r0, [r0]
    cmp r4, r0
    blo .L0808C864
.L0808C88C:
    movs r4, #0
    b .L0808C93A
    .align 2, 0
.L0808C890: .4byte 0x0200E668
.L0808C894: .4byte 0x0200CBF0
.L0808C898:
    movs r6, #0
    adds r0, r4, #1
    ldrb r1, [r1]
    subs r1, r1, r0
    str r0, [sp, #0x5c]
    cmp r6, r1
    bge .L0808C934
    ldr r7, .L0808C8DC @ =0x0200CBF0
    mov sl, r7
.L0808C8AA:
    adds r0, r6, #1
    mov r1, sp
    adds r1, r1, r0
    mov r8, r1
    mov r2, sp
    adds r5, r2, r6
    ldrb r4, [r1]
    adds r3, r4, #0
    ldrb r2, [r5]
    mov sb, r0
    cmp r3, r2
    bhs .L0808C8E0
    adds r1, r2, #0
    strb r4, [r5]
    mov r3, r8
    strb r1, [r3]
    lsls r2, r6, #2
    add r2, sl
    ldr r3, [r2]
    lsls r1, r0, #2
    add r1, sl
    ldr r0, [r1]
    str r0, [r2]
    str r3, [r1]
    b .L0808C91E
    .align 2, 0
.L0808C8DC: .4byte 0x0200CBF0
.L0808C8E0:
    cmp r3, r2
    bne .L0808C922
    mov r7, sb
    lsls r0, r7, #2
    mov r1, sl
    adds r7, r0, r1
    ldr r0, [r7]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    adds r4, r0, #0
    lsls r0, r6, #2
    mov r2, sl
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl GetUnitEquippedWeapon
    lsls r4, r4, #0x10
    lsls r0, r0, #0x10
    cmp r4, r0
    bhs .L0808C922
    ldrb r1, [r5]
    mov r3, r8
    ldrb r0, [r3]
    strb r0, [r5]
    strb r1, [r3]
    ldr r3, [r6]
    ldr r0, [r7]
    str r0, [r6]
    str r3, [r7]
.L0808C91E:
    movs r4, #1
    str r4, [sp, #0x54]
.L0808C922:
    mov r6, sb
    lsls r0, r6, #0x18
    lsrs r6, r0, #0x18
    ldr r0, .L0808C954 @ =0x0200E668
    ldrb r0, [r0]
    ldr r7, [sp, #0x5c]
    subs r0, r0, r7
    cmp r6, r0
    blt .L0808C8AA
.L0808C934:
    ldr r1, [sp, #0x5c]
    lsls r0, r1, #0x18
    lsrs r4, r0, #0x18
.L0808C93A:
    ldr r1, .L0808C954 @ =0x0200E668
    ldrb r0, [r1]
    subs r0, #1
    cmp r4, r0
    blt .L0808C898
    ldr r2, [sp, #0x54]
.L0808C946:
    cmp r2, #0
    bne .L0808C94E
    bl .L0808D9F0
.L0808C94E:
    movs r0, #1
    bl .L0808D9F2
    .align 2, 0
.L0808C954: .4byte 0x0200E668
.L0808C958:
    cmp r2, #0
    bne .L0808C9D4
    movs r3, #0
    mov ip, r3
    movs r1, #0
    ldr r4, .L0808C9CC @ =0x0200E668
    ldrb r0, [r4]
    subs r0, #1
    cmp r2, r0
    bge .L0808C9C6
    adds r6, r4, #0
    mov sl, r6
.L0808C970:
    movs r2, #0
    adds r0, r1, #1
    mov r7, sl
    ldrb r7, [r7]
    subs r1, r7, r0
    mov sb, r0
    cmp r2, r1
    bge .L0808C9B6
    mov r8, sb
.L0808C982:
    adds r6, r2, #1
    lsls r0, r6, #2
    ldr r1, .L0808C9D0 @ =0x0200CBF0
    adds r5, r0, r1
    ldr r4, [r5]
    lsls r0, r2, #2
    adds r2, r0, r1
    ldr r3, [r2]
    movs r7, #4
    ldrsh r1, [r4, r7]
    movs r7, #4
    ldrsh r0, [r3, r7]
    cmp r1, r0
    ble .L0808C9A6
    str r4, [r2]
    str r3, [r5]
    movs r0, #1
    mov ip, r0
.L0808C9A6:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r1, sl
    ldrb r1, [r1]
    mov r3, r8
    subs r0, r1, r3
    cmp r2, r0
    blt .L0808C982
.L0808C9B6:
    mov r4, sb
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r6, .L0808C9CC @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808C970
.L0808C9C6:
    mov r7, ip
    bl .L0808D95C
    .align 2, 0
.L0808C9CC: .4byte 0x0200E668
.L0808C9D0: .4byte 0x0200CBF0
.L0808C9D4:
    movs r0, #0
    mov ip, r0
    movs r1, #0
    ldr r2, .L0808CA44 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp ip, r0
    bge .L0808CA3E
    adds r3, r2, #0
    mov sl, r3
.L0808C9E8:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sl
    ldrb r4, [r4]
    subs r1, r4, r0
    mov sb, r0
    cmp r2, r1
    bge .L0808CA2E
    mov r8, sb
.L0808C9FA:
    adds r6, r2, #1
    lsls r0, r6, #2
    ldr r7, .L0808CA48 @ =0x0200CBF0
    adds r5, r0, r7
    ldr r4, [r5]
    lsls r0, r2, #2
    adds r2, r0, r7
    ldr r3, [r2]
    movs r0, #4
    ldrsh r1, [r4, r0]
    movs r7, #4
    ldrsh r0, [r3, r7]
    cmp r1, r0
    bge .L0808CA1E
    str r4, [r2]
    str r3, [r5]
    movs r0, #1
    mov ip, r0
.L0808CA1E:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r1, sl
    ldrb r1, [r1]
    mov r3, r8
    subs r0, r1, r3
    cmp r2, r0
    blt .L0808C9FA
.L0808CA2E:
    mov r4, sb
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r6, .L0808CA44 @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808C9E8
.L0808CA3E:
    mov r7, ip
    bl .L0808D95C
    .align 2, 0
.L0808CA44: .4byte 0x0200E668
.L0808CA48: .4byte 0x0200CBF0
.L0808CA4C:
    cmp r2, #0
    bne .L0808CAC8
    movs r0, #0
    mov ip, r0
    movs r1, #0
    ldr r3, .L0808CAC0 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    bge .L0808CABA
    adds r4, r3, #0
    mov sl, r4
.L0808CA64:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sl
    ldrb r6, [r6]
    subs r1, r6, r0
    mov sb, r0
    cmp r2, r1
    bge .L0808CAAA
    mov r8, sb
.L0808CA76:
    adds r6, r2, #1
    lsls r0, r6, #2
    ldr r7, .L0808CAC4 @ =0x0200CBF0
    adds r5, r0, r7
    ldr r4, [r5]
    lsls r0, r2, #2
    adds r2, r0, r7
    ldr r3, [r2]
    movs r0, #6
    ldrsh r1, [r4, r0]
    movs r7, #6
    ldrsh r0, [r3, r7]
    cmp r1, r0
    ble .L0808CA9A
    str r4, [r2]
    str r3, [r5]
    movs r0, #1
    mov ip, r0
.L0808CA9A:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r1, sl
    ldrb r1, [r1]
    mov r3, r8
    subs r0, r1, r3
    cmp r2, r0
    blt .L0808CA76
.L0808CAAA:
    mov r4, sb
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r6, .L0808CAC0 @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808CA64
.L0808CABA:
    mov r7, ip
    bl .L0808D95C
    .align 2, 0
.L0808CAC0: .4byte 0x0200E668
.L0808CAC4: .4byte 0x0200CBF0
.L0808CAC8:
    movs r0, #0
    mov ip, r0
    movs r1, #0
    ldr r2, .L0808CB38 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp ip, r0
    bge .L0808CB32
    adds r3, r2, #0
    mov sl, r3
.L0808CADC:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sl
    ldrb r4, [r4]
    subs r1, r4, r0
    mov sb, r0
    cmp r2, r1
    bge .L0808CB22
    mov r8, sb
.L0808CAEE:
    adds r6, r2, #1
    lsls r0, r6, #2
    ldr r7, .L0808CB3C @ =0x0200CBF0
    adds r5, r0, r7
    ldr r4, [r5]
    lsls r0, r2, #2
    adds r2, r0, r7
    ldr r3, [r2]
    movs r0, #6
    ldrsh r1, [r4, r0]
    movs r7, #6
    ldrsh r0, [r3, r7]
    cmp r1, r0
    bge .L0808CB12
    str r4, [r2]
    str r3, [r5]
    movs r0, #1
    mov ip, r0
.L0808CB12:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r1, sl
    ldrb r1, [r1]
    mov r3, r8
    subs r0, r1, r3
    cmp r2, r0
    blt .L0808CAEE
.L0808CB22:
    mov r4, sb
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r6, .L0808CB38 @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808CADC
.L0808CB32:
    mov r7, ip
    bl .L0808D95C
    .align 2, 0
.L0808CB38: .4byte 0x0200E668
.L0808CB3C: .4byte 0x0200CBF0
.L0808CB40:
    cmp r2, #0
    bne .L0808CBBC
    movs r0, #0
    mov ip, r0
    movs r1, #0
    ldr r3, .L0808CBB4 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    bge .L0808CBAE
    adds r4, r3, #0
    mov sl, r4
.L0808CB58:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sl
    ldrb r6, [r6]
    subs r1, r6, r0
    mov sb, r0
    cmp r2, r1
    bge .L0808CB9E
    mov r8, sb
.L0808CB6A:
    adds r6, r2, #1
    lsls r0, r6, #2
    ldr r7, .L0808CBB8 @ =0x0200CBF0
    adds r5, r0, r7
    ldr r4, [r5]
    lsls r0, r2, #2
    adds r2, r0, r7
    ldr r3, [r2]
    movs r0, #8
    ldrsh r1, [r4, r0]
    movs r7, #8
    ldrsh r0, [r3, r7]
    cmp r1, r0
    ble .L0808CB8E
    str r4, [r2]
    str r3, [r5]
    movs r0, #1
    mov ip, r0
.L0808CB8E:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r1, sl
    ldrb r1, [r1]
    mov r3, r8
    subs r0, r1, r3
    cmp r2, r0
    blt .L0808CB6A
.L0808CB9E:
    mov r4, sb
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r6, .L0808CBB4 @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808CB58
.L0808CBAE:
    mov r7, ip
    bl .L0808D95C
    .align 2, 0
.L0808CBB4: .4byte 0x0200E668
.L0808CBB8: .4byte 0x0200CBF0
.L0808CBBC:
    movs r0, #0
    mov ip, r0
    movs r1, #0
    ldr r2, .L0808CC2C @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp ip, r0
    bge .L0808CC26
    adds r3, r2, #0
    mov sl, r3
.L0808CBD0:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sl
    ldrb r4, [r4]
    subs r1, r4, r0
    mov sb, r0
    cmp r2, r1
    bge .L0808CC16
    mov r8, sb
.L0808CBE2:
    adds r6, r2, #1
    lsls r0, r6, #2
    ldr r7, .L0808CC30 @ =0x0200CBF0
    adds r5, r0, r7
    ldr r4, [r5]
    lsls r0, r2, #2
    adds r2, r0, r7
    ldr r3, [r2]
    movs r0, #8
    ldrsh r1, [r4, r0]
    movs r7, #8
    ldrsh r0, [r3, r7]
    cmp r1, r0
    bge .L0808CC06
    str r4, [r2]
    str r3, [r5]
    movs r0, #1
    mov ip, r0
.L0808CC06:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r1, sl
    ldrb r1, [r1]
    mov r3, r8
    subs r0, r1, r3
    cmp r2, r0
    blt .L0808CBE2
.L0808CC16:
    mov r4, sb
    lsls r0, r4, #0x18
    lsrs r1, r0, #0x18
    ldr r6, .L0808CC2C @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp r1, r0
    blt .L0808CBD0
.L0808CC26:
    mov r7, ip
    bl .L0808D95C
    .align 2, 0
.L0808CC2C: .4byte 0x0200E668
.L0808CC30: .4byte 0x0200CBF0
.L0808CC34:
    cmp r2, #0
    bne .L0808CCC8
    movs r0, #0
    mov ip, r0
    movs r1, #0
    ldr r3, .L0808CCC0 @ =0x0200E668
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808CC4A
    b .L0808CD4C
.L0808CC4A:
    adds r4, r3, #0
    mov sl, r4
.L0808CC4E:
    movs r3, #0
    adds r0, r1, #1
    mov r6, sl
    ldrb r6, [r6]
    subs r1, r6, r0
    mov r8, r0
    cmp r3, r1
    bge .L0808CCAE
    ldr r7, .L0808CCC4 @ =0x0200CBF0
    mov sb, r7
.L0808CC62:
    adds r7, r3, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r5, [r6]
    ldr r0, [r5]
    movs r2, #0x1d
    ldrsb r2, [r0, r2]
    ldr r0, [r0, #4]
    ldrb r0, [r0, #0x12]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r2, r2, r0
    lsls r0, r3, #2
    adds r3, r0, r1
    ldr r4, [r3]
    ldr r0, [r4]
    movs r1, #0x1d
    ldrsb r1, [r0, r1]
    ldr r0, [r0, #4]
    ldrb r0, [r0, #0x12]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r1, r1, r0
    cmp r2, r1
    ble .L0808CC9E
    str r5, [r3]
    str r4, [r6]
    movs r2, #1
    mov ip, r2
.L0808CC9E:
    lsls r0, r7, #0x18
    lsrs r3, r0, #0x18
    mov r4, sl
    ldrb r4, [r4]
    mov r6, r8
    subs r0, r4, r6
    cmp r3, r0
    blt .L0808CC62
.L0808CCAE:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808CCC0 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808CC4E
    b .L0808CD4C
    .align 2, 0
.L0808CCC0: .4byte 0x0200E668
.L0808CCC4: .4byte 0x0200CBF0
.L0808CCC8:
    movs r4, #0
    mov ip, r4
    movs r1, #0
    ldr r6, .L0808CD5C @ =0x0200E668
    ldrb r0, [r6]
    subs r0, #1
    cmp ip, r0
    bge .L0808CD4C
    adds r7, r6, #0
    mov sl, r7
.L0808CCDC:
    movs r3, #0
    adds r0, r1, #1
    mov r2, sl
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r3, r1
    bge .L0808CD3C
    ldr r4, .L0808CD60 @ =0x0200CBF0
    mov sb, r4
.L0808CCF0:
    adds r7, r3, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r5, [r6]
    ldr r0, [r5]
    movs r2, #0x1d
    ldrsb r2, [r0, r2]
    ldr r0, [r0, #4]
    ldrb r0, [r0, #0x12]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r2, r2, r0
    lsls r0, r3, #2
    adds r3, r0, r1
    ldr r4, [r3]
    ldr r0, [r4]
    movs r1, #0x1d
    ldrsb r1, [r0, r1]
    ldr r0, [r0, #4]
    ldrb r0, [r0, #0x12]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r1, r1, r0
    cmp r2, r1
    bge .L0808CD2C
    str r5, [r3]
    str r4, [r6]
    movs r2, #1
    mov ip, r2
.L0808CD2C:
    lsls r0, r7, #0x18
    lsrs r3, r0, #0x18
    mov r4, sl
    ldrb r4, [r4]
    mov r6, r8
    subs r0, r4, r6
    cmp r3, r0
    blt .L0808CCF0
.L0808CD3C:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808CD5C @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808CCDC
.L0808CD4C:
    mov r3, ip
.L0808CD4E:
    cmp r3, #0
    bne .L0808CD56
    bl .L0808D9F0
.L0808CD56:
    movs r0, #1
    bl .L0808D9F2
    .align 2, 0
.L0808CD5C: .4byte 0x0200E668
.L0808CD60: .4byte 0x0200CBF0
.L0808CD64:
    cmp r2, #0
    bne .L0808CDEC
    movs r4, #0
    mov sl, r4
    movs r1, #0
    ldr r6, .L0808CDE4 @ =0x0200E668
    mov ip, r6
    ldrb r0, [r6]
    subs r0, #1
    cmp r2, r0
    blt .L0808CD7E
    bl .L0808D9DE
.L0808CD7E:
    adds r7, r6, #0
    mov sb, r7
.L0808CD82:
    movs r2, #0
    adds r0, r1, #1
    mov r3, sb
    ldrb r3, [r3]
    subs r1, r3, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808CDD2
    ldr r4, .L0808CDE8 @ =0x0200CBF0
    mov r8, r4
.L0808CD96:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r0, [r4]
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r1, r0, #0x1c
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #0x1c
    cmp r1, r0
    bls .L0808CDC4
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808CDC4:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808CD96
.L0808CDD2:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808CD82
    bl .L0808D9DE
    .align 2, 0
.L0808CDE4: .4byte 0x0200E668
.L0808CDE8: .4byte 0x0200CBF0
.L0808CDEC:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808CE68 @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808CE00
    bl .L0808D9DE
.L0808CE00:
    adds r3, r2, #0
    mov sb, r3
.L0808CE04:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808CE54
    ldr r6, .L0808CE6C @ =0x0200CBF0
    mov r8, r6
.L0808CE18:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r0, [r4]
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r1, r0, #0x1c
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #0x1c
    cmp r1, r0
    bhs .L0808CE46
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808CE46:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808CE18
.L0808CE54:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808CE04
    bl .L0808D9DE
    .align 2, 0
.L0808CE68: .4byte 0x0200E668
.L0808CE6C: .4byte 0x0200CBF0
.L0808CE70:
    cmp r2, #0
    bne .L0808CF38
    movs r1, #0
    mov sb, r1
    movs r3, #0
    ldr r0, .L0808CEA4 @ =0x0200E668
    ldrb r1, [r0]
    cmp r2, r1
    bhs .L0808CEBC
    ldr r6, .L0808CEA8 @ =0x0200CBF0
    adds r2, r1, #0
    movs r5, #0x10
    movs r4, #1
.L0808CE8A:
    lsls r0, r3, #2
    adds r0, r0, r6
    ldr r0, [r0]
    ldr r0, [r0]
    ldr r1, [r0, #0xc]
    ands r1, r5
    cmp r1, #0
    beq .L0808CEAC
    mov r7, sp
    adds r0, r7, r3
    strb r4, [r0]
    b .L0808CEB2
    .align 2, 0
.L0808CEA4: .4byte 0x0200E668
.L0808CEA8: .4byte 0x0200CBF0
.L0808CEAC:
    mov r7, sp
    adds r0, r7, r3
    strb r1, [r0]
.L0808CEB2:
    adds r0, r3, #1
    lsls r0, r0, #0x18
    lsrs r3, r0, #0x18
    cmp r3, r2
    blo .L0808CE8A
.L0808CEBC:
    movs r3, #0
    ldr r1, .L0808CF30 @ =0x0200E668
    ldrb r0, [r1]
    subs r0, #1
    cmp r3, r0
    bge .L0808CF28
    mov r8, r1
    ldr r2, .L0808CF34 @ =0x0200CBF0
    mov ip, r2
    mov sl, r8
.L0808CED0:
    movs r2, #0
    adds r0, r3, #1
    mov r3, r8
    ldrb r3, [r3]
    subs r1, r3, r0
    adds r6, r0, #0
    cmp r2, r1
    bge .L0808CF1A
    mov r7, ip
.L0808CEE2:
    adds r5, r2, #1
    mov r0, sp
    adds r4, r0, r5
    adds r1, r0, r2
    ldrb r3, [r4]
    ldrb r0, [r1]
    cmp r3, r0
    bls .L0808CF0C
    ldrb r0, [r1]
    strb r3, [r1]
    strb r0, [r4]
    lsls r2, r2, #2
    adds r2, r2, r7
    ldr r3, [r2]
    lsls r1, r5, #2
    adds r1, r1, r7
    ldr r0, [r1]
    str r0, [r2]
    str r3, [r1]
    movs r1, #1
    mov sb, r1
.L0808CF0C:
    lsls r0, r5, #0x18
    lsrs r2, r0, #0x18
    mov r3, r8
    ldrb r3, [r3]
    subs r0, r3, r6
    cmp r2, r0
    blt .L0808CEE2
.L0808CF1A:
    lsls r0, r6, #0x18
    lsrs r3, r0, #0x18
    mov r4, sl
    ldrb r0, [r4]
    subs r0, #1
    cmp r3, r0
    blt .L0808CED0
.L0808CF28:
    mov r6, sb
    bl .L0808D8D0
    .align 2, 0
.L0808CF30: .4byte 0x0200E668
.L0808CF34: .4byte 0x0200CBF0
.L0808CF38:
    movs r7, #0
    mov sb, r7
    movs r3, #0
    ldr r0, .L0808CF68 @ =0x0200E668
    ldrb r1, [r0]
    cmp sb, r1
    bhs .L0808CF80
    ldr r6, .L0808CF6C @ =0x0200CBF0
    adds r2, r1, #0
    movs r5, #0x10
    movs r4, #1
.L0808CF4E:
    lsls r0, r3, #2
    adds r0, r0, r6
    ldr r0, [r0]
    ldr r0, [r0]
    ldr r1, [r0, #0xc]
    ands r1, r5
    cmp r1, #0
    beq .L0808CF70
    mov r1, sp
    adds r0, r1, r3
    strb r4, [r0]
    b .L0808CF76
    .align 2, 0
.L0808CF68: .4byte 0x0200E668
.L0808CF6C: .4byte 0x0200CBF0
.L0808CF70:
    mov r7, sp
    adds r0, r7, r3
    strb r1, [r0]
.L0808CF76:
    adds r0, r3, #1
    lsls r0, r0, #0x18
    lsrs r3, r0, #0x18
    cmp r3, r2
    blo .L0808CF4E
.L0808CF80:
    movs r3, #0
    ldr r1, .L0808CFF4 @ =0x0200E668
    ldrb r0, [r1]
    subs r0, #1
    cmp r3, r0
    bge .L0808CFEC
    mov r8, r1
    ldr r2, .L0808CFF8 @ =0x0200CBF0
    mov ip, r2
    mov sl, r8
.L0808CF94:
    movs r2, #0
    adds r0, r3, #1
    mov r3, r8
    ldrb r3, [r3]
    subs r1, r3, r0
    adds r6, r0, #0
    cmp r2, r1
    bge .L0808CFDE
    mov r7, ip
.L0808CFA6:
    adds r5, r2, #1
    mov r0, sp
    adds r4, r0, r5
    adds r1, r0, r2
    ldrb r3, [r4]
    ldrb r0, [r1]
    cmp r3, r0
    bhs .L0808CFD0
    ldrb r0, [r1]
    strb r3, [r1]
    strb r0, [r4]
    lsls r2, r2, #2
    adds r2, r2, r7
    ldr r3, [r2]
    lsls r1, r5, #2
    adds r1, r1, r7
    ldr r0, [r1]
    str r0, [r2]
    str r3, [r1]
    movs r1, #1
    mov sb, r1
.L0808CFD0:
    lsls r0, r5, #0x18
    lsrs r2, r0, #0x18
    mov r3, r8
    ldrb r3, [r3]
    subs r0, r3, r6
    cmp r2, r0
    blt .L0808CFA6
.L0808CFDE:
    lsls r0, r6, #0x18
    lsrs r3, r0, #0x18
    mov r4, sl
    ldrb r0, [r4]
    subs r0, #1
    cmp r3, r0
    blt .L0808CF94
.L0808CFEC:
    mov r6, sb
    bl .L0808D8D0
    .align 2, 0
.L0808CFF4: .4byte 0x0200E668
.L0808CFF8: .4byte 0x0200CBF0
.L0808CFFC:
    cmp r2, #0
    bne .L0808D080
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r0, .L0808D078 @ =0x0200E668
    mov ip, r0
    ldrb r0, [r0]
    subs r0, #1
    cmp r2, r0
    blt .L0808D016
    bl .L0808D9DE
.L0808D016:
    ldr r2, .L0808D078 @ =0x0200E668
    mov sb, r2
.L0808D01A:
    movs r2, #0
    adds r0, r1, #1
    mov r3, sb
    ldrb r3, [r3]
    subs r1, r3, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D066
    ldr r4, .L0808D07C @ =0x0200CBF0
    mov r8, r4
.L0808D02E:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x28
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x28
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808D058
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D058:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D02E
.L0808D066:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D01A
    bl .L0808D9DE
    .align 2, 0
.L0808D078: .4byte 0x0200E668
.L0808D07C: .4byte 0x0200CBF0
.L0808D080:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808D0F8 @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808D094
    bl .L0808D9DE
.L0808D094:
    adds r3, r2, #0
    mov sb, r3
.L0808D098:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D0E4
    ldr r6, .L0808D0FC @ =0x0200CBF0
    mov r8, r6
.L0808D0AC:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x28
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x28
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bhs .L0808D0D6
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D0D6:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D0AC
.L0808D0E4:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D098
    bl .L0808D9DE
    .align 2, 0
.L0808D0F8: .4byte 0x0200E668
.L0808D0FC: .4byte 0x0200CBF0
.L0808D100:
    cmp r2, #0
    bne .L0808D184
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808D17C @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808D118
    bl .L0808D9DE
.L0808D118:
    adds r4, r3, #0
    mov sb, r4
.L0808D11C:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D168
    ldr r0, .L0808D180 @ =0x0200CBF0
    mov r8, r0
.L0808D130:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x29
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x29
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808D15A
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D15A:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D130
.L0808D168:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D11C
    bl .L0808D9DE
    .align 2, 0
.L0808D17C: .4byte 0x0200E668
.L0808D180: .4byte 0x0200CBF0
.L0808D184:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808D1FC @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808D198
    bl .L0808D9DE
.L0808D198:
    adds r3, r2, #0
    mov sb, r3
.L0808D19C:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D1E8
    ldr r6, .L0808D200 @ =0x0200CBF0
    mov r8, r6
.L0808D1B0:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x29
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x29
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bhs .L0808D1DA
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D1DA:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D1B0
.L0808D1E8:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D19C
    bl .L0808D9DE
    .align 2, 0
.L0808D1FC: .4byte 0x0200E668
.L0808D200: .4byte 0x0200CBF0
.L0808D204:
    cmp r2, #0
    bne .L0808D284
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808D27C @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808D21A
    b .L0808D9DE
.L0808D21A:
    adds r4, r3, #0
    mov sb, r4
.L0808D21E:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D26A
    ldr r0, .L0808D280 @ =0x0200CBF0
    mov r8, r0
.L0808D232:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2a
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2a
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808D25C
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D25C:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D232
.L0808D26A:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D21E
    b .L0808D9DE
    .align 2, 0
.L0808D27C: .4byte 0x0200E668
.L0808D280: .4byte 0x0200CBF0
.L0808D284:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808D2F8 @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808D296
    b .L0808D9DE
.L0808D296:
    adds r3, r2, #0
    mov sb, r3
.L0808D29A:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D2E6
    ldr r6, .L0808D2FC @ =0x0200CBF0
    mov r8, r6
.L0808D2AE:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2a
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2a
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bhs .L0808D2D8
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D2D8:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D2AE
.L0808D2E6:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D29A
    b .L0808D9DE
    .align 2, 0
.L0808D2F8: .4byte 0x0200E668
.L0808D2FC: .4byte 0x0200CBF0
.L0808D300:
    cmp r2, #0
    bne .L0808D380
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808D378 @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808D316
    b .L0808D9DE
.L0808D316:
    adds r4, r3, #0
    mov sb, r4
.L0808D31A:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D366
    ldr r0, .L0808D37C @ =0x0200CBF0
    mov r8, r0
.L0808D32E:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2b
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2b
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808D358
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D358:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D32E
.L0808D366:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D31A
    b .L0808D9DE
    .align 2, 0
.L0808D378: .4byte 0x0200E668
.L0808D37C: .4byte 0x0200CBF0
.L0808D380:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808D3F4 @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808D392
    b .L0808D9DE
.L0808D392:
    adds r3, r2, #0
    mov sb, r3
.L0808D396:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D3E2
    ldr r6, .L0808D3F8 @ =0x0200CBF0
    mov r8, r6
.L0808D3AA:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2b
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2b
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bhs .L0808D3D4
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D3D4:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D3AA
.L0808D3E2:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D396
    b .L0808D9DE
    .align 2, 0
.L0808D3F4: .4byte 0x0200E668
.L0808D3F8: .4byte 0x0200CBF0
.L0808D3FC:
    cmp r2, #0
    bne .L0808D47C
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808D474 @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808D412
    b .L0808D9DE
.L0808D412:
    adds r4, r3, #0
    mov sb, r4
.L0808D416:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D462
    ldr r0, .L0808D478 @ =0x0200CBF0
    mov r8, r0
.L0808D42A:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2c
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2c
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808D454
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D454:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D42A
.L0808D462:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D416
    b .L0808D9DE
    .align 2, 0
.L0808D474: .4byte 0x0200E668
.L0808D478: .4byte 0x0200CBF0
.L0808D47C:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808D4F0 @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808D48E
    b .L0808D9DE
.L0808D48E:
    adds r3, r2, #0
    mov sb, r3
.L0808D492:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D4DE
    ldr r6, .L0808D4F4 @ =0x0200CBF0
    mov r8, r6
.L0808D4A6:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2c
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2c
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bhs .L0808D4D0
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D4D0:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D4A6
.L0808D4DE:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D492
    b .L0808D9DE
    .align 2, 0
.L0808D4F0: .4byte 0x0200E668
.L0808D4F4: .4byte 0x0200CBF0
.L0808D4F8:
    cmp r2, #0
    bne .L0808D578
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808D570 @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808D50E
    b .L0808D9DE
.L0808D50E:
    adds r4, r3, #0
    mov sb, r4
.L0808D512:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D55E
    ldr r0, .L0808D574 @ =0x0200CBF0
    mov r8, r0
.L0808D526:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2d
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2d
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808D550
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D550:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D526
.L0808D55E:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D512
    b .L0808D9DE
    .align 2, 0
.L0808D570: .4byte 0x0200E668
.L0808D574: .4byte 0x0200CBF0
.L0808D578:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808D5EC @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808D58A
    b .L0808D9DE
.L0808D58A:
    adds r3, r2, #0
    mov sb, r3
.L0808D58E:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D5DA
    ldr r6, .L0808D5F0 @ =0x0200CBF0
    mov r8, r6
.L0808D5A2:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2d
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2d
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bhs .L0808D5CC
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D5CC:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D5A2
.L0808D5DA:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D58E
    b .L0808D9DE
    .align 2, 0
.L0808D5EC: .4byte 0x0200E668
.L0808D5F0: .4byte 0x0200CBF0
.L0808D5F4:
    cmp r2, #0
    bne .L0808D674
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808D66C @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808D60A
    b .L0808D9DE
.L0808D60A:
    adds r4, r3, #0
    mov sb, r4
.L0808D60E:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D65A
    ldr r0, .L0808D670 @ =0x0200CBF0
    mov r8, r0
.L0808D622:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2e
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2e
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808D64C
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D64C:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D622
.L0808D65A:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D60E
    b .L0808D9DE
    .align 2, 0
.L0808D66C: .4byte 0x0200E668
.L0808D670: .4byte 0x0200CBF0
.L0808D674:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808D6E8 @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808D686
    b .L0808D9DE
.L0808D686:
    adds r3, r2, #0
    mov sb, r3
.L0808D68A:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D6D6
    ldr r6, .L0808D6EC @ =0x0200CBF0
    mov r8, r6
.L0808D69E:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2e
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2e
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bhs .L0808D6C8
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D6C8:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D69E
.L0808D6D6:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D68A
    b .L0808D9DE
    .align 2, 0
.L0808D6E8: .4byte 0x0200E668
.L0808D6EC: .4byte 0x0200CBF0
.L0808D6F0:
    cmp r2, #0
    bne .L0808D770
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808D768 @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    blt .L0808D706
    b .L0808D9DE
.L0808D706:
    adds r4, r3, #0
    mov sb, r4
.L0808D70A:
    movs r2, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D756
    ldr r0, .L0808D76C @ =0x0200CBF0
    mov r8, r0
.L0808D71E:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2f
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2f
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bls .L0808D748
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D748:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D71E
.L0808D756:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D70A
    b .L0808D9DE
    .align 2, 0
.L0808D768: .4byte 0x0200E668
.L0808D76C: .4byte 0x0200CBF0
.L0808D770:
    movs r1, #0
    mov sl, r1
    ldr r2, .L0808D7E4 @ =0x0200E668
    mov ip, r2
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    blt .L0808D782
    b .L0808D9DE
.L0808D782:
    adds r3, r2, #0
    mov sb, r3
.L0808D786:
    movs r2, #0
    adds r0, r1, #1
    mov r4, sb
    ldrb r4, [r4]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r2, r1
    bge .L0808D7D2
    ldr r6, .L0808D7E8 @ =0x0200CBF0
    mov r8, r6
.L0808D79A:
    adds r6, r2, #1
    lsls r0, r6, #2
    mov r1, r8
    adds r5, r0, r1
    ldr r4, [r5]
    ldr r1, [r4]
    adds r1, #0x2f
    lsls r0, r2, #2
    mov r3, r8
    adds r2, r0, r3
    ldr r3, [r2]
    ldr r0, [r3]
    adds r0, #0x2f
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    bhs .L0808D7C4
    str r4, [r2]
    str r3, [r5]
    movs r4, #1
    mov sl, r4
.L0808D7C4:
    lsls r0, r6, #0x18
    lsrs r2, r0, #0x18
    mov r6, sb
    ldrb r6, [r6]
    subs r0, r6, r7
    cmp r2, r0
    blt .L0808D79A
.L0808D7D2:
    lsls r0, r7, #0x18
    lsrs r1, r0, #0x18
    mov r7, ip
    ldrb r0, [r7]
    subs r0, #1
    cmp r1, r0
    blt .L0808D786
    b .L0808D9DE
    .align 2, 0
.L0808D7E4: .4byte 0x0200E668
.L0808D7E8: .4byte 0x0200CBF0
.L0808D7EC:
    cmp r2, #0
    bne .L0808D864
    movs r1, #0
    mov sl, r1
    ldr r3, .L0808D85C @ =0x0200E668
    mov ip, r3
    ldrb r0, [r3]
    subs r0, #1
    cmp r2, r0
    bge .L0808D8CE
    adds r4, r3, #0
    mov sb, r4
.L0808D804:
    movs r4, #0
    adds r0, r1, #1
    mov r6, sb
    ldrb r6, [r6]
    subs r1, r6, r0
    mov r8, r0
    cmp r4, r1
    bge .L0808D848
    ldr r6, .L0808D860 @ =0x0200CBF0
    mov r7, r8
    str r7, [sp, #0x64]
.L0808D81A:
    adds r5, r4, #1
    lsls r0, r5, #2
    adds r3, r0, r6
    ldr r2, [r3]
    lsls r0, r4, #2
    adds r0, r0, r6
    ldr r1, [r0]
    ldrb r4, [r2, #0xa]
    ldrb r7, [r1, #0xa]
    cmp r4, r7
    bls .L0808D838
    str r2, [r0]
    str r1, [r3]
    movs r0, #1
    mov sl, r0
.L0808D838:
    lsls r0, r5, #0x18
    lsrs r4, r0, #0x18
    mov r1, sb
    ldrb r1, [r1]
    ldr r2, [sp, #0x64]
    subs r0, r1, r2
    cmp r4, r0
    blt .L0808D81A
.L0808D848:
    mov r3, r8
    lsls r0, r3, #0x18
    lsrs r1, r0, #0x18
    mov r4, ip
    ldrb r0, [r4]
    subs r0, #1
    cmp r1, r0
    blt .L0808D804
    b .L0808D8CE
    .align 2, 0
.L0808D85C: .4byte 0x0200E668
.L0808D860: .4byte 0x0200CBF0
.L0808D864:
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r0, .L0808D8DC @ =0x0200E668
    mov ip, r0
    ldrb r0, [r0]
    subs r0, #1
    cmp sl, r0
    bge .L0808D8CE
    ldr r2, .L0808D8DC @ =0x0200E668
    mov sb, r2
.L0808D87A:
    movs r4, #0
    adds r0, r1, #1
    mov r3, sb
    ldrb r3, [r3]
    subs r1, r3, r0
    mov r8, r0
    cmp r4, r1
    bge .L0808D8BE
    ldr r6, .L0808D8E0 @ =0x0200CBF0
    mov r7, r8
    str r7, [sp, #0x64]
.L0808D890:
    adds r5, r4, #1
    lsls r0, r5, #2
    adds r3, r0, r6
    ldr r2, [r3]
    lsls r0, r4, #2
    adds r0, r0, r6
    ldr r1, [r0]
    ldrb r4, [r2, #0xa]
    ldrb r7, [r1, #0xa]
    cmp r4, r7
    bhs .L0808D8AE
    str r2, [r0]
    str r1, [r3]
    movs r0, #1
    mov sl, r0
.L0808D8AE:
    lsls r0, r5, #0x18
    lsrs r4, r0, #0x18
    mov r1, sb
    ldrb r1, [r1]
    ldr r2, [sp, #0x64]
    subs r0, r1, r2
    cmp r4, r0
    blt .L0808D890
.L0808D8BE:
    mov r3, r8
    lsls r0, r3, #0x18
    lsrs r1, r0, #0x18
    mov r4, ip
    ldrb r0, [r4]
    subs r0, #1
    cmp r1, r0
    blt .L0808D87A
.L0808D8CE:
    mov r6, sl
.L0808D8D0:
    cmp r6, #0
    bne .L0808D8D6
    b .L0808D9F0
.L0808D8D6:
    movs r0, #1
    b .L0808D9F2
    .align 2, 0
.L0808D8DC: .4byte 0x0200E668
.L0808D8E0: .4byte 0x0200CBF0
.L0808D8E4:
    cmp r2, #0
    bne .L0808D96C
    movs r7, #0
    mov sl, r7
    movs r1, #0
    ldr r2, .L0808D964 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp sl, r0
    bge .L0808D95A
.L0808D8F8:
    movs r5, #0
    adds r0, r1, #1
    ldrb r2, [r2]
    subs r1, r2, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808D94A
    ldr r0, .L0808D968 @ =0x0200CBF0
    mov sb, r0
.L0808D90A:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r1, sb
    adds r6, r0, r1
    ldr r0, [r6]
    ldr r0, [r0]
    bl func_0808B5D4
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r2, sb
    adds r5, r0, r2
    ldr r0, [r5]
    ldr r0, [r0]
    bl func_0808B5D4
    cmp r4, r0
    ble .L0808D93A
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r3, #1
    mov sl, r3
.L0808D93A:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808D964 @ =0x0200E668
    ldrb r0, [r0]
    mov r4, r8
    subs r0, r0, r4
    cmp r5, r0
    blt .L0808D90A
.L0808D94A:
    mov r6, r8
    lsls r0, r6, #0x18
    lsrs r1, r0, #0x18
    ldr r2, .L0808D964 @ =0x0200E668
    ldrb r0, [r2]
    subs r0, #1
    cmp r1, r0
    blt .L0808D8F8
.L0808D95A:
    mov r7, sl
.L0808D95C:
    cmp r7, #0
    beq .L0808D9F0
    movs r0, #1
    b .L0808D9F2
    .align 2, 0
.L0808D964: .4byte 0x0200E668
.L0808D968: .4byte 0x0200CBF0
.L0808D96C:
    movs r0, #0
    mov sl, r0
    movs r2, #0
    ldr r1, .L0808D9E8 @ =0x0200E668
    ldrb r0, [r1]
    subs r0, #1
    cmp sl, r0
    bge .L0808D9DE
.L0808D97C:
    movs r5, #0
    adds r0, r2, #1
    ldrb r1, [r1]
    subs r1, r1, r0
    mov r8, r0
    cmp r5, r1
    bge .L0808D9CE
    ldr r1, .L0808D9EC @ =0x0200CBF0
    mov sb, r1
.L0808D98E:
    adds r7, r5, #1
    lsls r0, r7, #2
    mov r2, sb
    adds r6, r0, r2
    ldr r0, [r6]
    ldr r0, [r0]
    bl func_0808B5D4
    adds r4, r0, #0
    lsls r0, r5, #2
    mov r3, sb
    adds r5, r0, r3
    ldr r0, [r5]
    ldr r0, [r0]
    bl func_0808B5D4
    cmp r4, r0
    bge .L0808D9BE
    ldr r1, [r5]
    ldr r0, [r6]
    str r0, [r5]
    str r1, [r6]
    movs r4, #1
    mov sl, r4
.L0808D9BE:
    lsls r0, r7, #0x18
    lsrs r5, r0, #0x18
    ldr r0, .L0808D9E8 @ =0x0200E668
    ldrb r0, [r0]
    mov r6, r8
    subs r0, r0, r6
    cmp r5, r0
    blt .L0808D98E
.L0808D9CE:
    mov r7, r8
    lsls r0, r7, #0x18
    lsrs r2, r0, #0x18
    ldr r1, .L0808D9E8 @ =0x0200E668
    ldrb r0, [r1]
    subs r0, #1
    cmp r2, r0
    blt .L0808D97C
.L0808D9DE:
    mov r0, sl
    cmp r0, #0
    beq .L0808D9F0
    movs r0, #1
    b .L0808D9F2
    .align 2, 0
.L0808D9E8: .4byte 0x0200E668
.L0808D9EC: .4byte 0x0200CBF0
.L0808D9F0:
    movs r0, #0
.L0808D9F2:
    add sp, #0x68
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0808B5E0
