    .include "asm_prelude.inc"

    thumb_func_start func_08090C44
func_08090C44: @ 0x08090C44
    movs r0, #0
    bx lr
    func_end func_08090C44

    thumb_func_start func_08090C48
func_08090C48: @ 0x08090C48
    push {lr}
    bl func_0802E770
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    pop {r1}
    bx r1
    func_end func_08090C48

    thumb_func_start ViewCounter_Loop
ViewCounter_Loop: @ 0x08090C58
    push {r4, lr}
    adds r4, r0, #0
    ldrh r0, [r4, #0x2a]
    ldrh r1, [r4, #0x2c]
    cmp r0, r1
    bne .L08090C84
    ldr r2, .L08090C90 @ =gDispIo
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
    adds r0, r4, #0
    bl Proc_Break
.L08090C84:
    ldrh r0, [r4, #0x2c]
    adds r0, #1
    strh r0, [r4, #0x2c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08090C90: .4byte gDispIo
    func_end ViewCounter_Loop

    thumb_func_start func_08090C94
func_08090C94: @ 0x08090C94
    push {r4, lr}
    adds r4, r0, #0
    lsls r4, r4, #0x10
    lsrs r4, r4, #0x10
    ldr r0, .L08090CCC @ =0x08CC43D4
    bl Proc_Start
    movs r1, #0
    strh r1, [r0, #0x2c]
    strh r4, [r0, #0x2a]
    ldr r2, .L08090CD0 @ =gDispIo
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
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08090CCC: .4byte 0x08CC43D4
.L08090CD0: .4byte gDispIo
    func_end func_08090C94

    thumb_func_start TryLockProc
TryLockProc: @ 0x08090CD4
    cmp r0, #0
    beq .L08090CE2
    adds r1, r0, #0
    adds r1, #0x28
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
.L08090CE2:
    bx lr
    func_end TryLockProc

    thumb_func_start TryUnlockProc
TryUnlockProc: @ 0x08090CE4
    cmp r0, #0
    beq .L08090CF6
    adds r1, r0, #0
    adds r1, #0x28
    ldrb r0, [r1]
    cmp r0, #0
    beq .L08090CF6
    subs r0, #1
    strb r0, [r1]
.L08090CF6:
    bx lr
    func_end TryUnlockProc

    thumb_func_start PrepHbKeyListener_Loop
PrepHbKeyListener_Loop: @ 0x08090CF8
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08090D1C @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0xf3
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08090D14
    bl CloseHelpBox
    adds r0, r4, #0
    bl Proc_Break
.L08090D14:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08090D1C: .4byte gpKeySt
    func_end PrepHbKeyListener_Loop

    thumb_func_start func_08090D20
func_08090D20: @ 0x08090D20
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r5, r2, #0
    adds r6, r3, #0
    cmp r4, #0
    bge .L08090D3C
    cmp r1, #0
    bge .L08090D3C
    bl GetUiHandPrevX
    adds r4, r0, #0
    bl GetUiHandPrevY
    adds r1, r0, #0
.L08090D3C:
    adds r0, r4, #0
    adds r2, r5, #0
    bl StartHelpBox
    ldr r0, .L08090D54 @ =0x08CC43F4
    adds r1, r6, #0
    bl Proc_StartBlocking
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L08090D54: .4byte 0x08CC43F4
    func_end func_08090D20

    thumb_func_start func_08090D58
func_08090D58: @ 0x08090D58
    push {r4, lr}
    adds r4, r1, #0
    bl CanUnitUseWeapon
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090D78
    adds r0, r4, #0
    bl GetItemAttributes
    movs r1, #0x80
    ands r1, r0
    cmp r1, #0
    bne .L08090D78
    movs r0, #1
    b .L08090D7A
.L08090D78:
    movs r0, #0
.L08090D7A:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_08090D58

    thumb_func_start func_08090D80
func_08090D80: @ 0x08090D80
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    movs r6, #0
    movs r4, #0
.L08090D88:
    lsls r1, r4, #1
    adds r0, r5, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r1, [r0]
    adds r0, r5, #0
    bl func_08090D58
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #1
    bne .L08090DA2
    adds r6, #1
.L08090DA2:
    adds r4, #1
    cmp r4, #4
    ble .L08090D88
    adds r0, r6, #0
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_08090D80

    thumb_func_start func_08090DB0
func_08090DB0: @ 0x08090DB0
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, [r4]
    ldr r1, [r4, #4]
    ldr r0, [r0, #0x28]
    ldr r1, [r1, #0x28]
    orrs r0, r1
    movs r1, #0x80
    lsls r1, r1, #2
    ands r0, r1
    cmp r0, #0
    bne .L08090DE2
    adds r0, r4, #0
    bl func_0802F158
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090DE2
    adds r0, r4, #0
    bl func_08090D80
    cmp r0, #0
    beq .L08090DE2
    movs r0, #1
    b .L08090DE4
.L08090DE2:
    movs r0, #0
.L08090DE4:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_08090DB0

    thumb_func_start func_08090DEC
func_08090DEC: @ 0x08090DEC
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    adds r7, r1, #0
    adds r5, r2, #0
    adds r6, r3, #0
    cmp r4, r5
    beq .L08090E88
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090E88
    ldr r0, [r4, #0xc]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    bne .L08090E44
    lsls r1, r7, #1
    adds r0, r4, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r1, [r0]
    adds r0, r4, #0
    bl func_08090D58
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090E44
    adds r0, r4, #0
    bl func_08090D80
    cmp r0, #1
    bgt .L08090E44
    lsls r1, r6, #1
    adds r0, r5, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r1, [r0]
    adds r0, r4, #0
    bl func_08090D58
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090E84
.L08090E44:
    ldr r0, [r5, #0xc]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    bne .L08090E88
    lsls r1, r6, #1
    adds r0, r5, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r1, [r0]
    adds r0, r5, #0
    bl func_08090D58
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090E88
    adds r0, r5, #0
    bl func_08090D80
    cmp r0, #1
    bgt .L08090E88
    lsls r1, r7, #1
    adds r0, r4, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r1, [r0]
    adds r0, r5, #0
    bl func_08090D58
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08090E88
.L08090E84:
    movs r0, #0
    b .L08090E8A
.L08090E88:
    movs r0, #1
.L08090E8A:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_08090DEC

    thumb_func_start func_08090E90
func_08090E90: @ 0x08090E90
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r6, r2, #0
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090EDE
    ldr r0, [r4, #0xc]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    bne .L08090EDE
    lsls r1, r5, #1
    adds r0, r4, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r1, [r0]
    adds r0, r4, #0
    bl func_08090D58
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090EDE
    adds r0, r4, #0
    bl func_08090D80
    cmp r0, #1
    bne .L08090EDE
    adds r0, r4, #0
    adds r1, r6, #0
    bl func_08090D58
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08090EDE
    movs r0, #0
    b .L08090EE0
.L08090EDE:
    movs r0, #1
.L08090EE0:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_08090E90

    thumb_func_start func_08090EE8
func_08090EE8: @ 0x08090EE8
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090F26
    ldr r0, [r4, #0xc]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    bne .L08090F26
    lsls r1, r5, #1
    adds r0, r4, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r1, [r0]
    adds r0, r4, #0
    bl func_08090D58
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08090F26
    adds r0, r4, #0
    bl func_08090D80
    cmp r0, #1
    bne .L08090F26
    movs r0, #0
    b .L08090F28
.L08090F26:
    movs r0, #1
.L08090F28:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_08090EE8

    thumb_func_start func_08090F30
func_08090F30: @ 0x08090F30
    push {r4, r5, lr}
    movs r1, #0
    ldr r4, .L08090F5C @ =0x0202BC39
    ldr r2, .L08090F60 @ =0x02012970
    ldr r3, .L08090F64 @ =0x0840DD24
.L08090F3A:
    ldrb r5, [r4]
    lsls r0, r5, #0x1c
    lsrs r0, r0, #0x1e
    lsls r0, r0, #4
    adds r0, r0, r1
    lsls r0, r0, #1
    adds r0, r0, r3
    ldrh r0, [r0]
    strh r0, [r2]
    adds r2, #2
    adds r1, #1
    cmp r1, #0xf
    ble .L08090F3A
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08090F5C: .4byte 0x0202BC39
.L08090F60: .4byte 0x02012970
.L08090F64: .4byte 0x0840DD24
    func_end func_08090F30

    thumb_func_start func_08090F68
func_08090F68: @ 0x08090F68
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    movs r5, #0
    ldr r4, .L08090F88 @ =0x08CC440C
.L08090F70:
    adds r0, r6, #0
    bl GetItemType
    ldrb r1, [r4]
    cmp r0, r1
    blt .L08090F8C
    ldrb r1, [r4, #1]
    cmp r0, r1
    bgt .L08090F8C
    adds r0, r5, #0
    b .L08090F96
    .align 2, 0
.L08090F88: .4byte 0x08CC440C
.L08090F8C:
    adds r4, #4
    adds r5, #1
    cmp r5, #8
    ble .L08090F70
    movs r0, #8
.L08090F96:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_08090F68

    thumb_func_start func_08090F9C
func_08090F9C: @ 0x08090F9C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    mov sb, r0
    ldr r0, .L08091054 @ =0x02011E24
    mov r8, r0
    ldr r0, .L08091058 @ =0x02012466
    movs r1, #0
    strh r1, [r0]
    movs r4, #0
    ldr r1, .L0809105C @ =0x02012464
    mov sl, r0
    adds r2, r1, #0
    ldrh r1, [r2]
    cmp r4, r1
    bge .L08091008
    ldr r1, .L08091060 @ =0x08CC440C
    mov r3, sb
    lsls r0, r3, #2
    adds r6, r0, r1
    mov r7, sl
.L08090FCC:
    ldr r1, .L08091064 @ =0x020117E4
    lsls r0, r4, #2
    adds r5, r0, r1
    ldrh r0, [r5, #2]
    str r2, [sp]
    bl GetItemType
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    ldr r2, [sp]
    ldrb r1, [r6]
    cmp r0, r1
    blo .L08090FFE
    ldrb r3, [r6, #1]
    cmp r0, r3
    bhi .L08090FFE
    ldr r0, [r5]
    mov r1, r8
    adds r1, #4
    mov r8, r1
    subs r1, #4
    stm r1!, {r0}
    ldrh r0, [r7]
    adds r0, #1
    strh r0, [r7]
.L08090FFE:
    adds r4, #1
    ldr r0, .L0809105C @ =0x02012464
    ldrh r0, [r0]
    cmp r4, r0
    blt .L08090FCC
.L08091008:
    movs r4, #0
    ldrh r2, [r2]
    cmp r4, r2
    bge .L0809104A
    ldr r1, .L08091060 @ =0x08CC440C
    mov r2, sb
    lsls r0, r2, #2
    adds r6, r0, r1
.L08091018:
    ldr r1, .L08091064 @ =0x020117E4
    lsls r0, r4, #2
    adds r5, r0, r1
    ldrh r0, [r5, #2]
    bl GetItemType
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    ldrb r3, [r6]
    cmp r0, r3
    blo .L08091034
    ldrb r1, [r6, #1]
    cmp r0, r1
    bls .L08091040
.L08091034:
    ldr r0, [r5]
    mov r2, r8
    adds r2, #4
    mov r8, r2
    subs r2, #4
    stm r2!, {r0}
.L08091040:
    adds r4, #1
    ldr r0, .L0809105C @ =0x02012464
    ldrh r0, [r0]
    cmp r4, r0
    blt .L08091018
.L0809104A:
    movs r2, #1
    ldr r5, .L08091054 @ =0x02011E24
    ldr r3, .L08091058 @ =0x02012466
    mov sl, r3
    b .L0809106E
    .align 2, 0
.L08091054: .4byte 0x02011E24
.L08091058: .4byte 0x02012466
.L0809105C: .4byte 0x02012464
.L08091060: .4byte 0x08CC440C
.L08091064: .4byte 0x020117E4
.L08091068:
    lsls r0, r2, #1
    adds r0, r0, r2
    adds r2, r0, #1
.L0809106E:
    mov r1, sl
    ldrh r0, [r1]
    movs r1, #3
    str r2, [sp]
    bl __udivsi3
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    ldr r2, [sp]
    cmp r2, r0
    blt .L08091068
    cmp r2, #0
    ble .L08091110
.L08091088:
    adds r4, r2, #0
    mov r3, sl
    ldrh r3, [r3]
    cmp r2, r3
    bge .L08091102
    ldr r0, .L0809112C @ =0x02012466
    mov sl, r0
.L08091096:
    subs r7, r4, r2
    adds r4, #1
    mov sb, r4
    cmp r7, #0
    blt .L080910F6
    ldr r1, .L08091130 @ =0x02011E24
    mov r8, r1
.L080910A4:
    lsls r0, r7, #2
    mov r3, r8
    adds r6, r0, r3
    ldrh r0, [r6, #2]
    str r2, [sp]
    bl GetItemIndex
    adds r4, r0, #0
    ldr r2, [sp]
    adds r0, r7, r2
    lsls r0, r0, #2
    mov r1, r8
    adds r5, r0, r1
    ldrh r0, [r5, #2]
    bl GetItemIndex
    ldr r2, [sp]
    cmp r4, r0
    bgt .L080910E8
    ldrh r0, [r6, #2]
    str r2, [sp]
    bl GetItemIndex
    adds r4, r0, #0
    ldrh r0, [r5, #2]
    bl GetItemIndex
    ldr r2, [sp]
    cmp r4, r0
    bne .L080910F6
    ldrh r3, [r6, #2]
    ldrh r0, [r5, #2]
    cmp r3, r0
    bls .L080910F0
.L080910E8:
    ldr r1, [r6]
    ldr r0, [r5]
    str r0, [r6]
    str r1, [r5]
.L080910F0:
    subs r7, r7, r2
    cmp r7, #0
    bge .L080910A4
.L080910F6:
    mov r4, sb
    ldr r0, .L0809112C @ =0x02012466
    ldr r5, .L08091130 @ =0x02011E24
    ldrh r0, [r0]
    cmp r4, r0
    blt .L08091096
.L08091102:
    adds r0, r2, #0
    movs r1, #3
    bl __divsi3
    adds r2, r0, #0
    cmp r2, #0
    bgt .L08091088
.L08091110:
    ldr r1, .L08091134 @ =0x020117E4
    movs r2, #0xc8
    lsls r2, r2, #1
    adds r0, r5, #0
    bl CpuFastSet
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809112C: .4byte 0x02012466
.L08091130: .4byte 0x02011E24
.L08091134: .4byte 0x020117E4
    func_end func_08090F9C

    thumb_func_start func_08091138
func_08091138: @ 0x08091138
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    mov r8, r0
    mov sl, r1
    mov sb, r2
    ldr r6, .L08091200 @ =0x020117E4
    ldr r1, .L08091204 @ =0x02012464
    movs r0, #0
    strh r0, [r1]
    movs r0, #2
    ands r0, r2
    cmp r0, #0
    beq .L080911B2
    movs r5, #1
.L0809115A:
    adds r0, r5, #0
    bl GetUnit
    adds r4, r0, #0
    adds r7, r5, #1
    cmp r4, #0
    beq .L080911AC
    ldr r0, [r4]
    cmp r0, #0
    beq .L080911AC
    ldr r0, [r4, #0xc]
    ldr r1, .L08091208 @ =0x00010004
    ands r0, r1
    cmp r0, #0
    bne .L080911AC
    cmp r4, r8
    beq .L080911AC
    adds r0, r4, #0
    bl GetUnitItemCount
    adds r5, r0, #0
    movs r2, #0
    cmp r2, r5
    bge .L080911AC
    ldr r3, .L08091204 @ =0x02012464
    adds r1, r4, #0
    adds r1, #0x1e
.L08091190:
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    strb r0, [r6]
    ldrh r0, [r1]
    strh r0, [r6, #2]
    strb r2, [r6, #1]
    adds r6, #4
    ldrh r0, [r3]
    adds r0, #1
    strh r0, [r3]
    adds r1, #2
    adds r2, #1
    cmp r2, r5
    blt .L08091190
.L080911AC:
    adds r5, r7, #0
    cmp r5, #0x3f
    ble .L0809115A
.L080911B2:
    movs r0, #1
    mov r1, sb
    ands r0, r1
    cmp r0, #0
    beq .L080911EC
    bl func_0802E700
    adds r1, r0, #0
    movs r2, #0
    ldrh r0, [r1]
    cmp r0, #0
    beq .L080911EC
    movs r4, #0
    ldr r3, .L08091204 @ =0x02012464
.L080911CE:
    ldrh r0, [r1]
    strh r0, [r6, #2]
    strb r4, [r6]
    strb r2, [r6, #1]
    adds r6, #4
    ldrh r0, [r3]
    adds r0, #1
    strh r0, [r3]
    adds r1, #2
    adds r2, #1
    cmp r2, #0x63
    bgt .L080911EC
    ldrh r0, [r1]
    cmp r0, #0
    bne .L080911CE
.L080911EC:
    mov r0, sl
    bl func_08090F9C
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08091200: .4byte 0x020117E4
.L08091204: .4byte 0x02012464
.L08091208: .4byte 0x00010004
    func_end func_08091138

    thumb_func_start func_0809120C
func_0809120C: @ 0x0809120C
    push {r4, r5, lr}
    bl func_0802E708
    movs r4, #0
    ldr r0, .L08091248 @ =0x02012464
    ldrh r0, [r0]
    cmp r4, r0
    bhs .L08091240
    ldr r5, .L0809124C @ =0x020117E4
.L0809121E:
    lsls r0, r4, #2
    adds r1, r0, r5
    ldrb r0, [r1]
    cmp r0, #0
    bne .L08091232
    ldrh r0, [r1, #2]
    cmp r0, #0
    beq .L08091232
    bl func_0802E790
.L08091232:
    adds r0, r4, #1
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    ldr r0, .L08091248 @ =0x02012464
    ldrh r0, [r0]
    cmp r4, r0
    blo .L0809121E
.L08091240:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08091248: .4byte 0x02012464
.L0809124C: .4byte 0x020117E4
    func_end func_0809120C

    thumb_func_start func_08091250
func_08091250: @ 0x08091250
    push {r4, r5, lr}
    bl func_0802E708
    movs r4, #0
    movs r5, #0x87
.L0809125A:
    subs r0, r5, r4
    bl func_0802E790
    adds r0, r4, #1
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    cmp r4, #0x63
    bls .L0809125A
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08091250

    thumb_func_start func_08091270
func_08091270: @ 0x08091270
    push {r4, lr}
    lsls r0, r0, #0x10
    lsrs r3, r0, #0x10
    movs r2, #0
    movs r1, #0
    movs r4, #1
.L0809127C:
    adds r0, r3, #0
    asrs r0, r1
    ands r0, r4
    cmp r0, #0
    beq .L08091288
    adds r2, #1
.L08091288:
    adds r1, #1
    cmp r1, #0xf
    ble .L0809127C
    adds r0, r2, #0
    pop {r4}
    pop {r1}
    bx r1
    func_end func_08091270

    thumb_func_start func_08091298
func_08091298: @ 0x08091298
    push {r4, r5, lr}
    adds r5, r1, #0
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    movs r3, #0
    movs r2, #0
    movs r1, #1
.L080912A6:
    adds r0, r4, #0
    asrs r0, r2
    ands r0, r1
    cmp r0, #0
    beq .L080912BC
    cmp r3, r5
    bne .L080912BA
    adds r0, r1, #0
    lsls r0, r2
    b .L080912C4
.L080912BA:
    adds r3, #1
.L080912BC:
    adds r2, #1
    cmp r2, #0xf
    ble .L080912A6
    movs r0, #0
.L080912C4:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_08091298

    thumb_func_start func_080912CC
func_080912CC: @ 0x080912CC
    lsls r0, r0, #0x10
    lsrs r2, r0, #0x10
    movs r1, #0
    movs r3, #1
.L080912D4:
    adds r0, r2, #0
    asrs r0, r1
    ands r0, r3
    cmp r0, #0
    beq .L080912E2
    adds r0, r1, #0
    b .L080912EA
.L080912E2:
    adds r1, #1
    cmp r1, #0xf
    ble .L080912D4
    movs r0, #0
.L080912EA:
    bx lr
    func_end func_080912CC

    thumb_func_start func_080912EC
func_080912EC: @ 0x080912EC
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    bl GetUnitItemCount
    adds r6, r0, #0
    movs r4, #0
    cmp r4, r6
    bge .L0809131C
.L080912FC:
    lsls r1, r4, #1
    adds r0, r5, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r1, [r0]
    adds r0, r5, #0
    bl func_0802803C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08091316
    movs r0, #1
    b .L0809131E
.L08091316:
    adds r4, #1
    cmp r4, r6
    blt .L080912FC
.L0809131C:
    movs r0, #0
.L0809131E:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_080912EC
