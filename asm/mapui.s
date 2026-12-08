    .include "asm_prelude.inc"

    thumb_func_start func_08084774
func_08084774: @ 0x08084774
    adds r3, r0, #0
    lsls r1, r1, #0x10
    lsrs r0, r1, #0x10
    asrs r1, r1, #0x10
    cmp r1, #5
    ble .L08084782
    movs r0, #5
.L08084782:
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    adds r0, r0, r2
    strh r0, [r3]
    bx lr
    func_end func_08084774

    thumb_func_start func_0808478C
func_0808478C: @ 0x0808478C
    push {r4, r5, lr}
    adds r3, r0, #0
    lsls r1, r1, #0x10
    asrs r4, r1, #0x13
    movs r0, #0xe0
    lsls r0, r0, #0xb
    ands r0, r1
    asrs r0, r0, #0x10
    movs r1, #0
    adds r5, r2, #0
    adds r5, #0xe
    adds r2, #6
    adds r0, r2, r0
.L080847A6:
    cmp r1, r4
    bge .L080847AE
    strh r5, [r3]
    b .L080847B8
.L080847AE:
    cmp r1, r4
    bne .L080847B6
    strh r0, [r3]
    b .L080847B8
.L080847B6:
    strh r2, [r3]
.L080847B8:
    adds r3, #2
    adds r1, #1
    cmp r1, #3
    ble .L080847A6
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0808478C

    thumb_func_start func_080847C8
func_080847C8: @ 0x080847C8
    push {r4, lr}
    adds r4, r0, #0
    lsls r1, r1, #0x10
    lsrs r3, r1, #0x10
    asrs r1, r1, #0x10
    cmp r1, #4
    ble .L080847D8
    movs r3, #5
.L080847D8:
    lsls r0, r3, #0x10
    cmp r0, #0
    bge .L080847E0
    movs r3, #0
.L080847E0:
    adds r1, r2, #0
    adds r1, #0xf
    lsls r0, r3, #0x10
    asrs r0, r0, #0x10
    adds r0, r0, r1
    strh r0, [r4]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080847C8

    thumb_func_start func_080847F4
func_080847F4: @ 0x080847F4
    push {r4, r5, r6, lr}
    mov r6, r8
    push {r6}
    adds r5, r0, #0
    adds r6, r1, #0
    mov r8, r2
    adds r0, r6, #0
    bl GetUnitCurrentHp
    movs r1, #0x2a
    adds r4, r0, #0
    muls r4, r1, r4
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    adds r0, r6, #0
    bl GetUnitMaxHp
    adds r1, r0, #0
    adds r0, r4, #0
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    adds r0, r5, #0
    adds r1, r4, #0
    mov r2, r8
    bl func_08084774
    adds r0, r5, #2
    subs r1, r4, #5
    lsls r1, r1, #0x10
    asrs r1, r1, #0x10
    mov r2, r8
    bl func_0808478C
    adds r5, #0xa
    subs r4, #0x25
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    adds r0, r5, #0
    adds r1, r4, #0
    mov r2, r8
    bl func_080847C8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080847F4

    thumb_func_start func_08084858
func_08084858: @ 0x08084858
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r7, r0, #0
    ldr r1, .L080848A4 @ =0x08CC2B94
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r1, r0, r1
    movs r0, #3
    ldrsb r0, [r1, r0]
    movs r4, #0
    cmp r0, #0
    blt .L0808487A
    movs r4, #0xe
.L0808487A:
    movs r0, #2
    ldrsb r0, [r1, r0]
    cmp r0, #0
    bge .L080848B0
    lsls r5, r4, #5
    lsls r4, r4, #6
    ldr r0, .L080848A8 @ =gBg0Tm
    adds r0, r4, r0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L080848AC @ =gBg1Tm
    adds r0, r4, r0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    b .L080848D0
    .align 2, 0
.L080848A4: .4byte 0x08CC2B94
.L080848A8: .4byte gBg0Tm
.L080848AC: .4byte gBg1Tm
.L080848B0:
    lsls r5, r4, #5
    lsls r4, r4, #6
    ldr r0, .L08084928 @ =0x02022C84
    adds r0, r4, r0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L0808492C @ =0x02023484
    adds r0, r4, r0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
.L080848D0:
    mov r8, r5
    adds r6, r4, #0
    movs r0, #3
    bl EnableBgSync
    ldr r1, .L08084930 @ =0x08CC2BF0
    ldr r0, [r7, #0x58]
    adds r0, r0, r1
    movs r5, #0
    ldrsb r5, [r0, r5]
    ldr r1, .L08084934 @ =0x08CC2B94
    adds r0, r7, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r0, r0, r1
    ldrb r0, [r0, #2]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L08084948
    movs r4, #0xc
    subs r4, r4, r5
    lsls r4, r4, #1
    ldr r0, .L08084938 @ =0x0200323C
    adds r0, r4, r0
    ldr r1, .L0808493C @ =gBg0Tm
    adds r1, r6, r1
    adds r2, r5, #0
    movs r3, #6
    bl TmCopyRect_thm
    ldr r0, .L08084940 @ =0x0200373C
    adds r4, r4, r0
    ldr r1, .L08084944 @ =gBg1Tm
    adds r1, r6, r1
    adds r0, r4, #0
    adds r2, r5, #0
    movs r3, #6
    bl TmCopyRect_thm
    b .L0808496E
    .align 2, 0
.L08084928: .4byte 0x02022C84
.L0808492C: .4byte 0x02023484
.L08084930: .4byte 0x08CC2BF0
.L08084934: .4byte 0x08CC2B94
.L08084938: .4byte 0x0200323C
.L0808493C: .4byte gBg0Tm
.L08084940: .4byte 0x0200373C
.L08084944: .4byte gBg1Tm
.L08084948:
    ldr r0, .L080849B8 @ =0x0200323C
    mov r4, r8
    adds r4, #0x1e
    subs r4, r4, r5
    lsls r4, r4, #1
    ldr r1, .L080849BC @ =gBg0Tm
    adds r1, r4, r1
    adds r2, r5, #0
    movs r3, #6
    bl TmCopyRect_thm
    ldr r0, .L080849C0 @ =0x0200373C
    ldr r1, .L080849C4 @ =gBg1Tm
    adds r4, r4, r1
    adds r1, r4, #0
    adds r2, r5, #0
    movs r3, #6
    bl TmCopyRect_thm
.L0808496E:
    ldr r0, [r7, #0x58]
    adds r0, #1
    str r0, [r7, #0x58]
    cmp r0, #4
    bne .L080849AC
    adds r1, r7, #0
    adds r1, #0x55
    movs r0, #0
    strb r0, [r1]
    str r0, [r7, #0x58]
    adds r0, r7, #0
    bl Proc_Break
    ldr r2, .L080849C8 @ =gBmSt
    movs r1, #0x16
    ldrsh r0, [r2, r1]
    ldr r1, .L080849CC @ =gBmMapUnit
    ldr r1, [r1]
    lsls r0, r0, #2
    adds r0, r0, r1
    movs r3, #0x14
    ldrsh r1, [r2, r3]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    bl GetUnit
    adds r1, r0, #0
    adds r0, r7, #0
    bl func_08084FB4
.L080849AC:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080849B8: .4byte 0x0200323C
.L080849BC: .4byte gBg0Tm
.L080849C0: .4byte 0x0200373C
.L080849C4: .4byte gBg1Tm
.L080849C8: .4byte gBmSt
.L080849CC: .4byte gBmMapUnit
    func_end func_08084858

    thumb_func_start func_080849D0
func_080849D0: @ 0x080849D0
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    ldr r3, .L08084A30 @ =0x08CC2B94
    adds r2, r6, #0
    adds r2, #0x50
    movs r0, #0
    ldrsb r0, [r2, r0]
    lsls r0, r0, #3
    adds r0, r0, r3
    ldrb r0, [r0, #3]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    movs r4, #0
    cmp r0, #0
    blt .L080849F4
    movs r4, #0xe
.L080849F4:
    adds r1, r6, #0
    adds r1, #0x55
    movs r0, #1
    strb r0, [r1]
    movs r0, #0
    ldrsb r0, [r2, r0]
    lsls r0, r0, #3
    adds r0, r0, r3
    ldrb r0, [r0, #2]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L08084A3C
    lsls r5, r4, #5
    lsls r4, r4, #6
    ldr r0, .L08084A34 @ =gBg0Tm
    adds r0, r4, r0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08084A38 @ =gBg1Tm
    adds r0, r4, r0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    b .L08084A5C
    .align 2, 0
.L08084A30: .4byte 0x08CC2B94
.L08084A34: .4byte gBg0Tm
.L08084A38: .4byte gBg1Tm
.L08084A3C:
    lsls r5, r4, #5
    lsls r4, r4, #6
    ldr r0, .L08084AB4 @ =0x02022C84
    adds r0, r4, r0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08084AB8 @ =0x02023484
    adds r0, r4, r0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
.L08084A5C:
    mov r8, r5
    adds r7, r4, #0
    movs r0, #3
    bl EnableBgSync
    ldr r1, .L08084ABC @ =0x08CC2BF4
    ldr r0, [r6, #0x58]
    adds r0, r0, r1
    movs r5, #0
    ldrsb r5, [r0, r5]
    ldr r1, .L08084AC0 @ =0x08CC2B94
    adds r0, r6, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r0, r0, r1
    ldrb r0, [r0, #2]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L08084AD4
    movs r4, #0xc
    subs r4, r4, r5
    lsls r4, r4, #1
    ldr r0, .L08084AC4 @ =0x0200323C
    adds r0, r4, r0
    ldr r1, .L08084AC8 @ =gBg0Tm
    adds r1, r7, r1
    adds r2, r5, #0
    movs r3, #6
    bl TmCopyRect_thm
    ldr r0, .L08084ACC @ =0x0200373C
    adds r4, r4, r0
    ldr r1, .L08084AD0 @ =gBg1Tm
    adds r1, r7, r1
    adds r0, r4, #0
    adds r2, r5, #0
    movs r3, #6
    bl TmCopyRect_thm
    b .L08084AFA
    .align 2, 0
.L08084AB4: .4byte 0x02022C84
.L08084AB8: .4byte 0x02023484
.L08084ABC: .4byte 0x08CC2BF4
.L08084AC0: .4byte 0x08CC2B94
.L08084AC4: .4byte 0x0200323C
.L08084AC8: .4byte gBg0Tm
.L08084ACC: .4byte 0x0200373C
.L08084AD0: .4byte gBg1Tm
.L08084AD4:
    ldr r0, .L08084B24 @ =0x0200323C
    mov r4, r8
    adds r4, #0x1e
    subs r4, r4, r5
    lsls r4, r4, #1
    ldr r1, .L08084B28 @ =gBg0Tm
    adds r1, r4, r1
    adds r2, r5, #0
    movs r3, #6
    bl TmCopyRect_thm
    ldr r0, .L08084B2C @ =0x0200373C
    ldr r1, .L08084B30 @ =gBg1Tm
    adds r4, r4, r1
    adds r1, r4, #0
    adds r2, r5, #0
    movs r3, #6
    bl TmCopyRect_thm
.L08084AFA:
    ldr r0, [r6, #0x58]
    adds r0, #1
    str r0, [r6, #0x58]
    cmp r0, #3
    bne .L08084B1A
    adds r1, r6, #0
    adds r1, #0x56
    movs r0, #0
    strb r0, [r1]
    str r0, [r6, #0x58]
    adds r1, #1
    movs r0, #0xff
    strb r0, [r1]
    adds r0, r6, #0
    bl Proc_Break
.L08084B1A:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08084B24: .4byte 0x0200323C
.L08084B28: .4byte gBg0Tm
.L08084B2C: .4byte 0x0200373C
.L08084B30: .4byte gBg1Tm
    func_end func_080849D0

    thumb_func_start func_08084B34
func_08084B34: @ 0x08084B34
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    ldr r1, .L08084B6C @ =0x08CC2B94
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r0, r0, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L08084B78
    ldr r0, .L08084B70 @ =0x02022FA0
    movs r1, #6
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08084B74 @ =0x020237A0
    movs r1, #6
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    b .L08084B90
    .align 2, 0
.L08084B6C: .4byte 0x08CC2B94
.L08084B70: .4byte 0x02022FA0
.L08084B74: .4byte 0x020237A0
.L08084B78:
    ldr r0, .L08084BE4 @ =0x02022FD0
    movs r1, #6
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08084BE8 @ =0x020237D0
    movs r1, #6
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
.L08084B90:
    movs r0, #3
    bl EnableBgSync
    ldr r1, .L08084BEC @ =0x08CC2BF7
    ldr r0, [r6, #0x58]
    adds r0, r0, r1
    movs r5, #0
    ldrsb r5, [r0, r5]
    ldr r1, .L08084BF0 @ =0x08CC2B94
    adds r0, r6, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r0, r0, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L08084C04
    movs r4, #0xa3
    lsls r4, r4, #1
    subs r4, r4, r5
    lsls r4, r4, #1
    ldr r0, .L08084BF4 @ =0x0200323C
    adds r0, r4, r0
    ldr r1, .L08084BF8 @ =0x02022FA0
    adds r2, r5, #0
    movs r3, #7
    bl TmCopyRect_thm
    ldr r0, .L08084BFC @ =0x0200373C
    adds r4, r4, r0
    ldr r1, .L08084C00 @ =0x020237A0
    adds r0, r4, #0
    adds r2, r5, #0
    movs r3, #7
    bl TmCopyRect_thm
    b .L08084C2A
    .align 2, 0
.L08084BE4: .4byte 0x02022FD0
.L08084BE8: .4byte 0x020237D0
.L08084BEC: .4byte 0x08CC2BF7
.L08084BF0: .4byte 0x08CC2B94
.L08084BF4: .4byte 0x0200323C
.L08084BF8: .4byte 0x02022FA0
.L08084BFC: .4byte 0x0200373C
.L08084C00: .4byte 0x020237A0
.L08084C04:
    ldr r0, .L08084C4C @ =0x020034BC
    movs r4, #0xdf
    lsls r4, r4, #1
    subs r4, r4, r5
    lsls r4, r4, #1
    ldr r1, .L08084C50 @ =gBg0Tm
    adds r1, r4, r1
    adds r2, r5, #0
    movs r3, #7
    bl TmCopyRect_thm
    ldr r0, .L08084C54 @ =0x020039BC
    ldr r1, .L08084C58 @ =gBg1Tm
    adds r4, r4, r1
    adds r1, r4, #0
    adds r2, r5, #0
    movs r3, #7
    bl TmCopyRect_thm
.L08084C2A:
    ldr r0, [r6, #0x58]
    adds r0, #1
    str r0, [r6, #0x58]
    cmp r0, #3
    bne .L08084C44
    movs r0, #0
    str r0, [r6, #0x58]
    adds r1, r6, #0
    adds r1, #0x55
    strb r0, [r1]
    adds r0, r6, #0
    bl Proc_Break
.L08084C44:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08084C4C: .4byte 0x020034BC
.L08084C50: .4byte gBg0Tm
.L08084C54: .4byte 0x020039BC
.L08084C58: .4byte gBg1Tm
    func_end func_08084B34

    thumb_func_start func_08084C5C
func_08084C5C: @ 0x08084C5C
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    adds r1, r6, #0
    adds r1, #0x55
    movs r0, #1
    strb r0, [r1]
    ldr r1, .L08084C9C @ =0x08CC2B94
    adds r0, r6, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r0, r0, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L08084CA8
    ldr r0, .L08084CA0 @ =0x02022FA0
    movs r1, #6
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08084CA4 @ =0x020237A0
    movs r1, #6
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    b .L08084CC0
    .align 2, 0
.L08084C9C: .4byte 0x08CC2B94
.L08084CA0: .4byte 0x02022FA0
.L08084CA4: .4byte 0x020237A0
.L08084CA8:
    ldr r0, .L08084D14 @ =0x02022FD0
    movs r1, #6
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08084D18 @ =0x020237D0
    movs r1, #6
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
.L08084CC0:
    movs r0, #3
    bl EnableBgSync
    ldr r1, .L08084D1C @ =0x08CC2BFA
    ldr r0, [r6, #0x58]
    adds r0, r0, r1
    movs r5, #0
    ldrsb r5, [r0, r5]
    ldr r1, .L08084D20 @ =0x08CC2B94
    adds r0, r6, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r0, r0, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L08084D34
    movs r4, #0xa3
    lsls r4, r4, #1
    subs r4, r4, r5
    lsls r4, r4, #1
    ldr r0, .L08084D24 @ =0x0200323C
    adds r0, r4, r0
    ldr r1, .L08084D28 @ =0x02022FA0
    adds r2, r5, #0
    movs r3, #7
    bl TmCopyRect_thm
    ldr r0, .L08084D2C @ =0x0200373C
    adds r4, r4, r0
    ldr r1, .L08084D30 @ =0x020237A0
    adds r0, r4, #0
    adds r2, r5, #0
    movs r3, #7
    bl TmCopyRect_thm
    b .L08084D5A
    .align 2, 0
.L08084D14: .4byte 0x02022FD0
.L08084D18: .4byte 0x020237D0
.L08084D1C: .4byte 0x08CC2BFA
.L08084D20: .4byte 0x08CC2B94
.L08084D24: .4byte 0x0200323C
.L08084D28: .4byte 0x02022FA0
.L08084D2C: .4byte 0x0200373C
.L08084D30: .4byte 0x020237A0
.L08084D34:
    ldr r0, .L08084D80 @ =0x020034BC
    movs r4, #0xdf
    lsls r4, r4, #1
    subs r4, r4, r5
    lsls r4, r4, #1
    ldr r1, .L08084D84 @ =gBg0Tm
    adds r1, r4, r1
    adds r2, r5, #0
    movs r3, #7
    bl TmCopyRect_thm
    ldr r0, .L08084D88 @ =0x020039BC
    ldr r1, .L08084D8C @ =gBg1Tm
    adds r4, r4, r1
    adds r1, r4, #0
    adds r2, r5, #0
    movs r3, #7
    bl TmCopyRect_thm
.L08084D5A:
    ldr r0, [r6, #0x58]
    adds r0, #1
    str r0, [r6, #0x58]
    cmp r0, #3
    bne .L08084D78
    movs r0, #0
    str r0, [r6, #0x58]
    adds r1, r6, #0
    adds r1, #0x55
    strb r0, [r1]
    adds r1, #1
    strb r0, [r1]
    adds r0, r6, #0
    bl Proc_Break
.L08084D78:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08084D80: .4byte 0x020034BC
.L08084D84: .4byte gBg0Tm
.L08084D88: .4byte 0x020039BC
.L08084D8C: .4byte gBg1Tm
    func_end func_08084C5C

    thumb_func_start func_08084D90
func_08084D90: @ 0x08084D90
    push {lr}
    ldr r1, .L08084DD8 @ =0x08CC2B94
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r1, r0, r1
    movs r0, #2
    ldrsb r0, [r1, r0]
    movs r2, #0x12
    cmp r0, #0
    bge .L08084DAC
    movs r2, #0
.L08084DAC:
    movs r0, #3
    ldrsb r0, [r1, r0]
    movs r1, #0xe
    cmp r0, #0
    bge .L08084DB8
    movs r1, #0
.L08084DB8:
    ldr r0, .L08084DDC @ =0x0200323C
    lsls r1, r1, #5
    adds r1, r1, r2
    lsls r1, r1, #1
    ldr r2, .L08084DE0 @ =gBg0Tm
    adds r1, r1, r2
    movs r2, #0xc
    movs r3, #6
    bl TmCopyRect_thm
    movs r0, #3
    bl EnableBgSync
    pop {r0}
    bx r0
    .align 2, 0
.L08084DD8: .4byte 0x08CC2B94
.L08084DDC: .4byte 0x0200323C
.L08084DE0: .4byte gBg0Tm
    func_end func_08084D90

    thumb_func_start func_08084DE4
func_08084DE4: @ 0x08084DE4
    push {lr}
    ldr r1, .L08084E1C @ =0x08CC2B94
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r0, r0, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    movs r1, #0x18
    cmp r0, #0
    bge .L08084E02
    movs r1, #0
.L08084E02:
    ldr r0, .L08084E20 @ =0x020034BC
    lsls r1, r1, #1
    ldr r2, .L08084E24 @ =0x02022FA0
    adds r1, r1, r2
    movs r2, #6
    movs r3, #7
    bl TmCopyRect_thm
    movs r0, #3
    bl EnableBgSync
    pop {r0}
    bx r0
    .align 2, 0
.L08084E1C: .4byte 0x08CC2B94
.L08084E20: .4byte 0x020034BC
.L08084E24: .4byte 0x02022FA0
    func_end func_08084DE4

    thumb_func_start func_08084E28
func_08084E28: @ 0x08084E28
    push {r4, r5, lr}
    adds r5, r1, #0
    movs r4, #0
    cmp r0, #0x40
    beq .L08084E54
    cmp r0, #0x40
    bgt .L08084E3C
    cmp r0, #0
    beq .L08084E42
    b .L08084E5C
.L08084E3C:
    cmp r0, #0x80
    beq .L08084E4C
    b .L08084E5C
.L08084E42:
    ldr r4, .L08084E48 @ =0x0840453C
    b .L08084E60
    .align 2, 0
.L08084E48: .4byte 0x0840453C
.L08084E4C:
    ldr r4, .L08084E50 @ =0x0840455C
    b .L08084E60
    .align 2, 0
.L08084E50: .4byte 0x0840455C
.L08084E54:
    ldr r4, .L08084E58 @ =0x0840457C
    b .L08084E60
    .align 2, 0
.L08084E58: .4byte 0x0840457C
.L08084E5C:
    bl func_08019450
.L08084E60:
    lsls r1, r5, #5
    adds r0, r4, #0
    movs r2, #0x20
    bl ApplyPaletteExt
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08084E28

    thumb_func_start func_08084E70
func_08084E70: @ 0x08084E70
    ldr r0, .L08084E88 @ =gBmSt
    movs r2, #0x14
    ldrsh r1, [r0, r2]
    lsls r1, r1, #4
    movs r2, #0xc
    ldrsh r0, [r0, r2]
    subs r1, r1, r0
    cmp r1, #0x6f
    ble .L08084E8C
    movs r0, #1
    rsbs r0, r0, #0
    b .L08084E8E
    .align 2, 0
.L08084E88: .4byte gBmSt
.L08084E8C:
    movs r0, #1
.L08084E8E:
    bx lr
    func_end func_08084E70

    thumb_func_start func_08084E90
func_08084E90: @ 0x08084E90
    ldr r0, .L08084EA8 @ =gBmSt
    movs r2, #0x14
    ldrsh r1, [r0, r2]
    lsls r1, r1, #4
    movs r2, #0xc
    ldrsh r0, [r0, r2]
    subs r1, r1, r0
    cmp r1, #0x70
    bgt .L08084EAC
    movs r0, #1
    b .L08084EB0
    .align 2, 0
.L08084EA8: .4byte gBmSt
.L08084EAC:
    movs r0, #1
    rsbs r0, r0, #0
.L08084EB0:
    bx lr
    func_end func_08084E90

    thumb_func_start func_08084EB4
func_08084EB4: @ 0x08084EB4
    movs r2, #0x90
    lsls r2, r2, #1
    adds r1, r2, #0
    strh r1, [r0]
    ldr r3, .L08084ED8 @ =0x00000121
    adds r1, r3, #0
    strh r1, [r0, #2]
    movs r2, #0
    strh r2, [r0, #4]
    adds r3, #0x1d
    adds r1, r3, #0
    strh r1, [r0, #6]
    adds r3, #1
    adds r1, r3, #0
    strh r1, [r0, #8]
    strh r2, [r0, #0xa]
    bx lr
    .align 2, 0
.L08084ED8: .4byte 0x00000121
    func_end func_08084EB4

    thumb_func_start func_08084EDC
func_08084EDC: @ 0x08084EDC
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    movs r4, #0x80
    lsls r4, r4, #1
    cmp r1, #0
    beq .L08084FA4
    adds r1, #0x30
    ldrb r2, [r1]
    lsls r0, r2, #0x1c
    lsrs r0, r0, #0x1c
    adds r6, r1, #0
    cmp r0, #8
    bhi .L08084F3A
    lsls r0, r0, #2
    ldr r1, .L08084F00 @ =.L08084F04
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L08084F00: .4byte .L08084F04
.L08084F04: @ jump table
    .4byte .L08084FA4 @ case 0
    .4byte .L08084F2C @ case 1
    .4byte .L08084F28 @ case 2
    .4byte .L08084F34 @ case 3
    .4byte .L08084F30 @ case 4
    .4byte .L08084F38 @ case 5
    .4byte .L08084F38 @ case 6
    .4byte .L08084F38 @ case 7
    .4byte .L08084F38 @ case 8
.L08084F28:
    adds r4, #0x60
    b .L08084F3A
.L08084F2C:
    adds r4, #0x64
    b .L08084F3A
.L08084F30:
    adds r4, #0x68
    b .L08084F3A
.L08084F34:
    adds r4, #0x6c
    b .L08084F3A
.L08084F38:
    adds r4, #0x70
.L08084F3A:
    ldrb r1, [r6]
    lsls r0, r1, #0x1c
    lsrs r0, r0, #0x1c
    cmp r0, #6
    beq .L08084F60
    cmp r0, #6
    bgt .L08084F4E
    cmp r0, #5
    beq .L08084F58
    b .L08084F86
.L08084F4E:
    cmp r0, #7
    beq .L08084F68
    cmp r0, #8
    beq .L08084F7C
    b .L08084F86
.L08084F58:
    ldr r0, .L08084F5C @ =0x0840433C
    b .L08084F6A
    .align 2, 0
.L08084F5C: .4byte 0x0840433C
.L08084F60:
    ldr r0, .L08084F64 @ =0x084043BC
    b .L08084F6A
    .align 2, 0
.L08084F64: .4byte 0x084043BC
.L08084F68:
    ldr r0, .L08084F74 @ =0x0840443C
.L08084F6A:
    ldr r1, .L08084F78 @ =0x06002E00
    movs r2, #0x20
    bl CpuFastSet
    b .L08084F86
    .align 2, 0
.L08084F74: .4byte 0x0840443C
.L08084F78: .4byte 0x06002E00
.L08084F7C:
    ldr r0, .L08084FAC @ =0x084044BC
    ldr r1, .L08084FB0 @ =0x06002E00
    movs r2, #0x20
    bl CpuFastSet
.L08084F86:
    strh r4, [r5]
    adds r4, #1
    strh r4, [r5, #2]
    adds r4, #1
    strh r4, [r5, #4]
    adds r4, #1
    strh r4, [r5, #6]
    movs r0, #0
    strh r0, [r5, #8]
    ldrb r6, [r6]
    lsrs r0, r6, #4
    movs r2, #0x94
    lsls r2, r2, #1
    adds r0, r0, r2
    strh r0, [r5, #0xa]
.L08084FA4:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08084FAC: .4byte 0x084044BC
.L08084FB0: .4byte 0x06002E00
    func_end func_08084EDC

    thumb_func_start func_08084FB4
func_08084FB4: @ 0x08084FB4
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    adds r4, r1, #0
    adds r0, #0x44
    ldrh r1, [r0]
    movs r0, #0x3f
    ands r0, r1
    cmp r0, #0
    bne .L08085058
    movs r0, #0x40
    ands r0, r1
    cmp r0, #0
    beq .L08084FE2
    ldr r0, [r6, #0x40]
    adds r1, r4, #0
    bl func_08084EDC
    movs r0, #1
    bl EnableBgSync
    b .L08085058
.L08084FE2:
    ldr r0, [r6, #0x40]
    adds r1, r4, #0
    bl func_08084EB4
    movs r0, #1
    bl EnableBgSync
    adds r0, r4, #0
    bl GetUnitCurrentHp
    cmp r0, #0x63
    ble .L08085002
    movs r0, #0xff
    bl func_08005080
    b .L0808500C
.L08085002:
    adds r0, r4, #0
    bl GetUnitCurrentHp
    bl func_08005080
.L0808500C:
    ldr r1, .L08085034 @ =gNumberStr
    ldrb r0, [r1, #6]
    subs r0, #0x30
    adds r2, r6, #0
    adds r2, #0x51
    strb r0, [r2]
    ldrb r0, [r1, #7]
    subs r0, #0x30
    adds r1, r6, #0
    adds r1, #0x52
    strb r0, [r1]
    adds r0, r4, #0
    bl GetUnitMaxHp
    cmp r0, #0x63
    ble .L08085038
    movs r0, #0xff
    bl func_08005080
    b .L08085042
    .align 2, 0
.L08085034: .4byte gNumberStr
.L08085038:
    adds r0, r4, #0
    bl GetUnitMaxHp
    bl func_08005080
.L08085042:
    ldr r1, .L08085104 @ =gNumberStr
    ldrb r0, [r1, #6]
    subs r0, #0x30
    adds r2, r6, #0
    adds r2, #0x53
    strb r0, [r2]
    ldrb r1, [r1, #7]
    subs r1, #0x30
    adds r0, r6, #0
    adds r0, #0x54
    strb r1, [r0]
.L08085058:
    adds r0, r6, #0
    adds r0, #0x55
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L080850F8
    adds r1, r6, #0
    adds r1, #0x44
    movs r0, #0x40
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L08085082
    adds r1, r4, #0
    adds r1, #0x30
    movs r0, #0xf
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L080850F8
.L08085082:
    adds r0, r6, #0
    adds r0, #0x46
    movs r1, #0
    ldrsh r0, [r0, r1]
    lsls r7, r0, #3
    adds r1, r7, #0
    adds r1, #0x10
    adds r0, r6, #0
    adds r0, #0x48
    movs r2, #0
    ldrsh r0, [r0, r2]
    lsls r5, r0, #3
    adds r0, r6, #0
    adds r0, #0x51
    ldrb r4, [r0]
    cmp r4, #0xf0
    beq .L080850B4
    ldr r2, .L08085108 @ =0x08B905B0
    adds r0, r4, #0
    ldr r4, .L0808510C @ =0x000082E0
    adds r3, r0, r4
    adds r0, r1, #0
    adds r1, r5, #0
    bl PutOamHiRam
.L080850B4:
    adds r0, r7, #0
    adds r0, #0x17
    ldr r1, .L08085108 @ =0x08B905B0
    mov r8, r1
    adds r1, r6, #0
    adds r1, #0x52
    ldr r4, .L0808510C @ =0x000082E0
    ldrb r1, [r1]
    adds r3, r1, r4
    adds r1, r5, #0
    mov r2, r8
    bl PutOamHiRam
    adds r0, r7, #0
    adds r0, #0x22
    adds r1, r6, #0
    adds r1, #0x53
    ldrb r1, [r1]
    adds r3, r1, r4
    adds r1, r5, #0
    mov r2, r8
    bl PutOamHiRam
    adds r0, r7, #0
    adds r0, #0x29
    adds r1, r6, #0
    adds r1, #0x54
    ldrb r1, [r1]
    adds r4, r1, r4
    adds r1, r5, #0
    mov r2, r8
    adds r3, r4, #0
    bl PutOamHiRam
.L080850F8:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08085104: .4byte gNumberStr
.L08085108: .4byte 0x08B905B0
.L0808510C: .4byte 0x000082E0
    func_end func_08084FB4

    thumb_func_start func_08085110
func_08085110: @ 0x08085110
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    adds r7, r0, #0
    mov r8, r1
    movs r0, #0
    mov sl, r0
    str r0, [sp, #4]
    ldr r1, .L080851C8 @ =0x0200323C
    mov sb, r1
    ldr r2, .L080851CC @ =0x01000060
    add r0, sp, #4
    bl CpuFastSet
    mov r2, r8
    ldr r0, [r2]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r6, r0, #0
    movs r0, #0x30
    adds r1, r6, #0
    bl GetStringTextCenteredPos
    adds r5, r0, #0
    adds r4, r7, #0
    adds r4, #0x2c
    adds r0, r4, #0
    bl ClearText
    adds r0, r4, #0
    adds r1, r5, #0
    movs r2, #5
    bl Text_SetParams
    adds r0, r4, #0
    adds r1, r6, #0
    bl Text_DrawString
    mov r1, sb
    adds r1, #0x4a
    adds r0, r4, #0
    bl PutText
    mov r0, r8
    bl GetUnitMiniPortraitId
    adds r2, r0, #0
    mov r1, r8
    ldr r0, [r1, #0xc]
    movs r1, #0x80
    lsls r1, r1, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L08085186
    adds r2, #1
.L08085186:
    mov r1, sb
    adds r1, #0x42
    mov r0, sl
    str r0, [sp]
    adds r0, r2, #0
    movs r2, #0xf0
    movs r3, #4
    bl PutFaceChibi
    mov r0, sb
    adds r0, #0xca
    str r0, [r7, #0x40]
    adds r0, r7, #0
    adds r0, #0x44
    mov r1, sl
    strh r1, [r0]
    ldr r2, .L080851D0 @ =0x08CC2B94
    adds r1, r7, #0
    adds r1, #0x50
    movs r0, #0
    ldrsb r0, [r1, r0]
    lsls r0, r0, #3
    adds r0, r0, r2
    ldrb r0, [r0, #2]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L080851D4
    adds r2, r7, #0
    adds r2, #0x46
    movs r0, #5
    b .L080851DA
    .align 2, 0
.L080851C8: .4byte 0x0200323C
.L080851CC: .4byte 0x01000060
.L080851D0: .4byte 0x08CC2B94
.L080851D4:
    adds r2, r7, #0
    adds r2, #0x46
    movs r0, #0x17
.L080851DA:
    strh r0, [r2]
    ldr r0, .L080851F8 @ =0x08CC2B94
    ldrb r1, [r1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    lsls r1, r1, #3
    adds r1, r1, r0
    movs r0, #3
    ldrsb r0, [r1, r0]
    cmp r0, #0
    bge .L080851FC
    adds r1, r7, #0
    adds r1, #0x48
    movs r0, #3
    b .L08085202
    .align 2, 0
.L080851F8: .4byte 0x08CC2B94
.L080851FC:
    adds r1, r7, #0
    adds r1, #0x48
    movs r0, #0x11
.L08085202:
    strh r0, [r1]
    adds r0, r7, #0
    mov r1, r8
    bl func_08084FB4
    ldr r0, .L08085244 @ =0x02003346
    movs r2, #0xc5
    lsls r2, r2, #6
    mov r1, r8
    bl func_080847F4
    ldr r0, .L08085248 @ =0x0200373C
    ldr r1, .L0808524C @ =0x084045F4
    movs r2, #0xc4
    lsls r2, r2, #6
    bl TmApplyTsa_thm
    movs r0, #0xc0
    mov r2, r8
    ldrb r2, [r2, #0xb]
    ands r0, r2
    movs r1, #3
    bl func_08084E28
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08085244: .4byte 0x02003346
.L08085248: .4byte 0x0200373C
.L0808524C: .4byte 0x084045F4
    func_end func_08085110

    thumb_func_start func_08085250
func_08085250: @ 0x08085250
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r4, r1, #0
    bl func_08084730
    adds r1, r0, #0
    movs r2, #1
    cmp r4, #5
    ble .L08085274
    cmp r4, #0xb
    bgt .L08085276
    ldr r0, .L0808528C @ =0x08CC2B94
    lsls r1, r1, #3
    adds r1, r1, r0
    movs r0, #5
    ldrsb r0, [r1, r0]
    cmp r0, #0
    bge .L08085276
.L08085274:
    movs r2, #4
.L08085276:
    cmp r5, #1
    bgt .L0808527C
    subs r2, #1
.L0808527C:
    cmp r5, #0x16
    ble .L08085282
    adds r2, #1
.L08085282:
    adds r0, r2, #0
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L0808528C: .4byte 0x08CC2B94
    func_end func_08085250

    thumb_func_start func_08085290
func_08085290: @ 0x08085290
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    adds r7, r0, #0
    str r1, [sp]
    movs r0, #0x10
    ldrsb r0, [r1, r0]
    lsls r0, r0, #4
    ldr r2, .L080853D8 @ =gBmSt
    movs r3, #0xc
    ldrsh r1, [r2, r3]
    subs r0, r0, r1
    cmp r0, #0
    bge .L080852B4
    adds r0, #7
.L080852B4:
    asrs r0, r0, #3
    mov sl, r0
    ldr r1, [sp]
    movs r0, #0x11
    ldrsb r0, [r1, r0]
    lsls r0, r0, #4
    movs r3, #0xe
    ldrsh r1, [r2, r3]
    subs r0, r0, r1
    cmp r0, #0
    bge .L080852CC
    adds r0, #7
.L080852CC:
    asrs r4, r0, #3
    mov r0, sl
    adds r1, r4, #0
    bl func_08085250
    mov r8, r0
    ldr r0, .L080853DC @ =0x08CC2BCC
    add r0, r8
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    add sl, r0
    ldr r0, .L080853E0 @ =0x08CC2BD2
    add r0, r8
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r4, r4, r0
    adds r0, r7, #0
    adds r0, #0x3c
    mov r1, sl
    strb r1, [r0]
    adds r0, #1
    strb r4, [r0]
    adds r1, r7, #0
    adds r1, #0x3e
    movs r0, #8
    strb r0, [r1]
    adds r1, #1
    movs r0, #5
    strb r0, [r1]
    ldr r2, [sp]
    ldr r0, [r2]
    ldrh r0, [r0]
    bl DecodeMsg
    mov sb, r0
    movs r0, #0x30
    mov r1, sb
    bl GetStringTextCenteredPos
    adds r6, r0, #0
    adds r5, r7, #0
    adds r5, #0x2c
    adds r0, r5, #0
    bl ClearText
    adds r0, r5, #0
    adds r1, r6, #0
    movs r2, #5
    bl Text_SetParams
    adds r0, r5, #0
    mov r1, sb
    bl Text_DrawString
    ldr r0, .L080853E4 @ =0x08CC2BBA
    add r0, r8
    movs r1, #0
    ldrsb r1, [r0, r1]
    adds r1, r4, r1
    lsls r1, r1, #5
    ldr r0, .L080853E8 @ =0x08CC2BB4
    add r0, r8
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    add r0, sl
    adds r1, r1, r0
    lsls r1, r1, #1
    ldr r6, .L080853EC @ =gBg0Tm
    adds r1, r1, r6
    adds r0, r5, #0
    bl PutText
    adds r1, r4, #3
    lsls r0, r1, #5
    adds r0, #1
    add r0, sl
    lsls r0, r0, #1
    adds r0, r0, r6
    str r0, [r7, #0x40]
    adds r0, r7, #0
    adds r0, #0x44
    movs r3, #0
    strh r3, [r0]
    mov r0, sl
    adds r0, #1
    adds r2, r7, #0
    adds r2, #0x46
    strh r0, [r2]
    adds r0, r7, #0
    adds r0, #0x48
    strh r1, [r0]
    adds r0, r7, #0
    ldr r1, [sp]
    bl func_08084FB4
    lsls r4, r4, #5
    add r4, sl
    lsls r4, r4, #1
    ldr r0, .L080853F0 @ =gBg1Tm
    adds r4, r4, r0
    ldr r0, .L080853F4 @ =0x08CC2BD8
    mov r1, r8
    lsls r1, r1, #2
    mov r8, r1
    add r8, r0
    mov r2, r8
    ldr r1, [r2]
    movs r2, #0xc4
    lsls r2, r2, #6
    adds r0, r4, #0
    bl TmApplyTsa_thm
    movs r0, #3
    bl EnableBgSync
    movs r0, #0xc0
    ldr r3, [sp]
    ldrb r3, [r3, #0xb]
    ands r0, r3
    movs r1, #3
    bl func_08084E28
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080853D8: .4byte gBmSt
.L080853DC: .4byte 0x08CC2BCC
.L080853E0: .4byte 0x08CC2BD2
.L080853E4: .4byte 0x08CC2BBA
.L080853E8: .4byte 0x08CC2BB4
.L080853EC: .4byte gBg0Tm
.L080853F0: .4byte gBg1Tm
.L080853F4: .4byte 0x08CC2BD8
    func_end func_08085290

    thumb_func_start func_080853F8
func_080853F8: @ 0x080853F8
    push {r4, r5, r6, r7, lr}
    adds r2, r0, #0
    movs r0, #0xa1
    lsls r0, r0, #3
    ldrh r1, [r2, #0x3e]
    cmp r1, r0
    bne .L0808546A
    adds r7, r2, #0
    adds r7, #0x3d
    movs r0, #0
    ldrsb r0, [r7, r0]
    lsls r0, r0, #5
    adds r5, r2, #0
    adds r5, #0x3c
    movs r1, #0
    ldrsb r1, [r5, r1]
    adds r0, r0, r1
    lsls r0, r0, #1
    ldr r1, .L08085470 @ =gBg0Tm
    adds r0, r0, r1
    adds r6, r2, #0
    adds r6, #0x3e
    movs r1, #0
    ldrsb r1, [r6, r1]
    subs r1, #1
    adds r4, r2, #0
    adds r4, #0x3f
    movs r2, #0
    ldrsb r2, [r4, r2]
    subs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #0
    ldrsb r0, [r7, r0]
    lsls r0, r0, #5
    movs r1, #0
    ldrsb r1, [r5, r1]
    adds r0, r0, r1
    lsls r0, r0, #1
    ldr r1, .L08085474 @ =gBg1Tm
    adds r0, r0, r1
    movs r1, #0
    ldrsb r1, [r6, r1]
    subs r1, #1
    movs r2, #0
    ldrsb r2, [r4, r2]
    subs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #3
    bl EnableBgSync
    movs r0, #0
    strb r0, [r6]
    strb r0, [r4]
.L0808546A:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08085470: .4byte gBg0Tm
.L08085474: .4byte gBg1Tm
    func_end func_080853F8

    thumb_func_start func_08085478
func_08085478: @ 0x08085478
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r4, r0, #0
    ldr r0, .L08085564 @ =gBmSt
    mov sb, r0
    movs r1, #0x16
    ldrsh r0, [r0, r1]
    ldr r1, .L08085568 @ =gBmMapTerrain
    ldr r1, [r1]
    lsls r0, r0, #2
    adds r0, r0, r1
    mov r2, sb
    movs r3, #0x14
    ldrsh r1, [r2, r3]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r7, [r0]
    ldr r0, .L0808556C @ =0x020034BC
    mov r8, r0
    movs r1, #0xe
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08085570 @ =0x020039BC
    movs r1, #0xe
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    adds r0, r7, #0
    bl GetTerrainName
    adds r5, r0, #0
    movs r0, #0x20
    adds r1, r5, #0
    bl GetStringTextCenteredPos
    adds r6, r0, #0
    adds r4, #0x2c
    adds r0, r4, #0
    bl ClearText
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #0
    bl Text_SetParams
    adds r0, r4, #0
    adds r1, r5, #0
    bl Text_DrawString
    mov r1, r8
    adds r1, #0x82
    adds r0, r4, #0
    bl PutText
    movs r6, #0x81
    lsls r6, r6, #1
    add r6, r8
    ldr r1, .L08085574 @ =0x08404880
    movs r2, #0x80
    lsls r2, r2, #1
    mov sl, r2
    adds r0, r6, #0
    bl TmApplyTsa_thm
    ldr r0, .L08085578 @ =0x08BE398C
    adds r0, r7, r0
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    ble .L08085554
    ldr r0, .L0808557C @ =0x08BE453A
    adds r0, r7, r0
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl func_08005044
    movs r0, #0x84
    lsls r0, r0, #1
    add r0, r8
    ldr r4, .L08085580 @ =0x02028D4B
    movs r5, #0x94
    lsls r5, r5, #1
    adds r1, r4, #0
    adds r2, r5, #0
    movs r3, #2
    bl PutDigits
    ldr r0, .L08085584 @ =0x08BE44F9
    adds r0, r7, r0
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl func_08005044
    movs r0, #0xa4
    lsls r0, r0, #1
    add r0, r8
    adds r1, r4, #0
    adds r2, r5, #0
    movs r3, #2
    bl PutDigits
.L08085554:
    cmp r7, #0x29
    bgt .L08085588
    cmp r7, #0x27
    bge .L080855EC
    cmp r7, #0x1b
    beq .L0808558C
    b .L0808561A
    .align 2, 0
.L08085564: .4byte gBmSt
.L08085568: .4byte gBmMapTerrain
.L0808556C: .4byte 0x020034BC
.L08085570: .4byte 0x020039BC
.L08085574: .4byte 0x08404880
.L08085578: .4byte 0x08BE398C
.L0808557C: .4byte 0x08BE453A
.L08085580: .4byte 0x02028D4B
.L08085584: .4byte 0x08BE44F9
.L08085588:
    cmp r7, #0x33
    bne .L0808561A
.L0808558C:
    ldr r4, .L080855C0 @ =0x020035BE
    ldr r1, .L080855C4 @ =0x08404894
    movs r2, #0x84
    lsls r2, r2, #6
    adds r0, r4, #0
    bl TmApplyTsa_thm
    ldr r1, .L080855C8 @ =gBmSt
    movs r3, #0x14
    ldrsh r0, [r1, r3]
    movs r2, #0x16
    ldrsh r1, [r1, r2]
    bl func_0802BCBC
    adds r6, r0, #0
    cmp r6, #0x64
    bne .L080855D0
    adds r0, r4, #0
    adds r0, #0x44
    ldr r1, .L080855CC @ =0x084048A0
    movs r2, #0x80
    lsls r2, r2, #1
    bl TmApplyTsa_thm
    b .L0808561A
    .align 2, 0
.L080855C0: .4byte 0x020035BE
.L080855C4: .4byte 0x08404894
.L080855C8: .4byte gBmSt
.L080855CC: .4byte 0x084048A0
.L080855D0:
    adds r0, r6, #0
    bl func_08005044
    adds r0, r4, #0
    adds r0, #0x46
    ldr r1, .L080855E8 @ =0x02028D4B
    movs r2, #0x94
    lsls r2, r2, #1
    movs r3, #2
    bl PutDigits
    b .L0808561A
    .align 2, 0
.L080855E8: .4byte 0x02028D4B
.L080855EC:
    ldr r1, .L08085634 @ =0x0840488C
    adds r0, r6, #0
    mov r2, sl
    bl TmApplyTsa_thm
    mov r3, sb
    movs r1, #0x14
    ldrsh r0, [r3, r1]
    movs r2, #0x16
    ldrsh r1, [r3, r2]
    bl func_0802BCBC
    bl func_08005044
    movs r0, #0x84
    lsls r0, r0, #1
    add r0, r8
    ldr r1, .L08085638 @ =0x02028D4B
    movs r2, #0x94
    lsls r2, r2, #1
    movs r3, #2
    bl PutDigits
.L0808561A:
    ldr r0, .L0808563C @ =0x020039BC
    ldr r1, .L08085640 @ =0x0840459C
    movs r2, #0x88
    lsls r2, r2, #5
    bl TmApplyTsa_thm
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08085634: .4byte 0x0840488C
.L08085638: .4byte 0x02028D4B
.L0808563C: .4byte 0x020039BC
.L08085640: .4byte 0x0840459C
    func_end func_08085478

    thumb_func_start func_08085644
func_08085644: @ 0x08085644
    push {lr}
    adds r2, r0, #0
    adds r1, r2, #0
    adds r1, #0x57
    movs r0, #0xff
    strb r0, [r1]
    subs r1, #1
    movs r0, #0
    strb r0, [r1]
    str r0, [r2, #0x58]
    subs r1, #6
    movs r0, #1
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x2c
    movs r1, #4
    bl InitTextDb
    pop {r0}
    bx r0
    func_end func_08085644

    thumb_func_start func_0808566C
func_0808566C: @ 0x0808566C
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x55
    movs r0, #1
    strb r0, [r1]
    bl func_08084730
    adds r1, r5, #0
    adds r1, #0x50
    strb r0, [r1]
    ldr r0, .L08085700 @ =0x08CC2B94
    ldrb r1, [r1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    lsls r1, r1, #3
    adds r1, r1, r0
    movs r0, #0
    ldrsb r0, [r1, r0]
    ldrb r1, [r1, #1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    bl func_08084714
    adds r6, r0, #0
    ldr r0, .L08085704 @ =0x08CC2C60
    bl Proc_Find
    adds r4, r0, #0
    cmp r4, #0
    beq .L080856BA
    adds r1, r4, #0
    adds r1, #0x57
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    blt .L080856BA
    cmp r0, r6
    beq .L080856F8
.L080856BA:
    ldr r0, .L08085708 @ =0x08CC2D38
    bl Proc_Find
    cmp r4, #0
    beq .L080856D4
    adds r1, r0, #0
    adds r1, #0x57
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    blt .L080856D4
    cmp r0, r6
    beq .L080856F8
.L080856D4:
    adds r0, r5, #0
    adds r0, #0x57
    strb r6, [r0]
    adds r0, r5, #0
    bl func_08085478
    ldr r0, .L0808570C @ =gBmSt
    ldrh r1, [r0, #0x14]
    adds r2, r5, #0
    adds r2, #0x4e
    strb r1, [r2]
    ldrh r0, [r0, #0x16]
    adds r1, r5, #0
    adds r1, #0x4f
    strb r0, [r1]
    adds r0, r5, #0
    bl Proc_Break
.L080856F8:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08085700: .4byte 0x08CC2B94
.L08085704: .4byte 0x08CC2C60
.L08085708: .4byte 0x08CC2D38
.L0808570C: .4byte gBmSt
    func_end func_0808566C

    thumb_func_start func_08085710
func_08085710: @ 0x08085710
    push {r4, lr}
    adds r4, r0, #0
    adds r3, r4, #0
    adds r3, #0x4e
    ldrb r0, [r3]
    adds r2, r4, #0
    adds r2, #0x4c
    strb r0, [r2]
    movs r0, #0x4f
    adds r0, r0, r4
    mov ip, r0
    ldrb r0, [r0]
    adds r1, r4, #0
    adds r1, #0x4d
    strb r0, [r1]
    ldr r1, .L08085790 @ =gBmSt
    ldrh r0, [r1, #0x14]
    strb r0, [r3]
    ldrh r0, [r1, #0x16]
    mov r1, ip
    strb r0, [r1]
    ldr r0, .L08085794 @ =0x0000FFFF
    adds r1, r0, #0
    ldrh r3, [r3]
    ands r1, r3
    ldrh r2, [r2]
    ands r0, r2
    cmp r1, r0
    beq .L080857AE
    ldr r0, .L08085798 @ =ProcScr_MoveCamera
    bl Proc_Find
    cmp r0, #0
    bne .L080857A0
    bl func_08084730
    adds r1, r0, #0
    adds r0, r4, #0
    adds r0, #0x50
    movs r2, #0
    ldrsb r2, [r0, r2]
    cmp r1, r2
    beq .L08085780
    ldr r0, .L0808579C @ =0x08CC2B94
    lsls r1, r1, #3
    adds r3, r1, r0
    lsls r1, r2, #3
    adds r1, r1, r0
    ldrb r2, [r3]
    ldrb r0, [r1]
    cmp r2, r0
    bne .L080857A0
    ldrb r3, [r3, #1]
    ldrb r1, [r1, #1]
    cmp r3, r1
    bne .L080857A0
.L08085780:
    adds r0, r4, #0
    bl func_08085478
    adds r0, r4, #0
    bl func_08084DE4
    b .L080857AE
    .align 2, 0
.L08085790: .4byte gBmSt
.L08085794: .4byte 0x0000FFFF
.L08085798: .4byte ProcScr_MoveCamera
.L0808579C: .4byte 0x08CC2B94
.L080857A0:
    adds r1, r4, #0
    adds r1, #0x56
    movs r0, #1
    strb r0, [r1]
    adds r0, r4, #0
    bl Proc_Break
.L080857AE:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08085710

    thumb_func_start func_080857B4
func_080857B4: @ 0x080857B4
    push {r4, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x57
    movs r0, #0xff
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x2c
    movs r1, #6
    bl InitTextDb
    movs r1, #0
    str r1, [r4, #0x58]
    adds r0, r4, #0
    adds r0, #0x56
    strb r1, [r0]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080857B4

    thumb_func_start func_080857DC
func_080857DC: @ 0x080857DC
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    ldr r2, .L08085878 @ =gBmSt
    movs r1, #0x16
    ldrsh r0, [r2, r1]
    ldr r1, .L0808587C @ =gBmMapUnit
    ldr r1, [r1]
    lsls r0, r0, #2
    adds r0, r0, r1
    movs r3, #0x14
    ldrsh r1, [r2, r3]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    bl GetUnit
    adds r6, r0, #0
    cmp r6, #0
    beq .L08085870
    adds r1, r4, #0
    adds r1, #0x55
    movs r0, #1
    strb r0, [r1]
    bl func_08084730
    adds r1, r4, #0
    adds r1, #0x50
    strb r0, [r1]
    ldr r0, .L08085880 @ =0x08CC2B94
    ldrb r1, [r1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    lsls r1, r1, #3
    adds r1, r1, r0
    movs r0, #2
    ldrsb r0, [r1, r0]
    ldrb r1, [r1, #3]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    bl func_08084714
    adds r5, r0, #0
    ldr r0, .L08085884 @ =0x08CC2C00
    bl Proc_Find
    cmp r0, #0
    beq .L0808584A
    adds r1, r0, #0
    adds r1, #0x57
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    blt .L0808584A
    cmp r0, r5
    beq .L08085870
.L0808584A:
    adds r0, r4, #0
    adds r0, #0x57
    strb r5, [r0]
    ldr r0, .L08085878 @ =gBmSt
    ldrh r1, [r0, #0x14]
    adds r2, r4, #0
    adds r2, #0x4e
    strb r1, [r2]
    ldrh r0, [r0, #0x16]
    adds r1, r4, #0
    adds r1, #0x4f
    strb r0, [r1]
    adds r0, r4, #0
    adds r1, r6, #0
    bl func_08085110
    adds r0, r4, #0
    bl Proc_Break
.L08085870:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08085878: .4byte gBmSt
.L0808587C: .4byte gBmMapUnit
.L08085880: .4byte 0x08CC2B94
.L08085884: .4byte 0x08CC2C00
    func_end func_080857DC

    thumb_func_start func_08085888
func_08085888: @ 0x08085888
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    ldr r6, .L08085940 @ =gBmSt
    movs r1, #0x16
    ldrsh r0, [r6, r1]
    ldr r1, .L08085944 @ =gBmMapUnit
    ldr r1, [r1]
    lsls r0, r0, #2
    adds r0, r0, r1
    movs r2, #0x14
    ldrsh r1, [r6, r2]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    bl GetUnit
    adds r7, r0, #0
    adds r4, r5, #0
    adds r4, #0x44
    ldrh r0, [r4]
    adds r0, #1
    strh r0, [r4]
    adds r0, r5, #0
    adds r1, r7, #0
    bl func_08084FB4
    movs r0, #0x3f
    ldrh r4, [r4]
    ands r0, r4
    cmp r0, #0
    bne .L080858CC
    adds r0, r5, #0
    bl func_08084D90
.L080858CC:
    adds r3, r5, #0
    adds r3, #0x4e
    ldrb r0, [r3]
    adds r2, r5, #0
    adds r2, #0x4c
    strb r0, [r2]
    adds r4, r5, #0
    adds r4, #0x4f
    ldrb r0, [r4]
    adds r1, r5, #0
    adds r1, #0x4d
    strb r0, [r1]
    ldrh r0, [r6, #0x14]
    strb r0, [r3]
    ldrh r0, [r6, #0x16]
    strb r0, [r4]
    ldr r0, .L08085948 @ =0x0000FFFF
    adds r1, r0, #0
    ldrh r3, [r3]
    ands r1, r3
    ldrh r2, [r2]
    ands r0, r2
    cmp r1, r0
    beq .L08085962
    cmp r7, #0
    beq .L08085954
    ldr r0, .L0808594C @ =ProcScr_MoveCamera
    bl Proc_Find
    cmp r0, #0
    bne .L08085954
    bl func_08084730
    adds r1, r0, #0
    adds r0, r5, #0
    adds r0, #0x50
    movs r2, #0
    ldrsb r2, [r0, r2]
    cmp r1, r2
    beq .L08085936
    ldr r0, .L08085950 @ =0x08CC2B94
    lsls r1, r1, #3
    adds r3, r1, r0
    lsls r1, r2, #3
    adds r1, r1, r0
    ldrb r0, [r3, #2]
    ldrb r2, [r1, #2]
    cmp r0, r2
    bne .L08085954
    ldrb r3, [r3, #3]
    ldrb r1, [r1, #3]
    cmp r3, r1
    bne .L08085954
.L08085936:
    adds r0, r5, #0
    movs r1, #1
    bl Proc_Goto
    b .L08085962
    .align 2, 0
.L08085940: .4byte gBmSt
.L08085944: .4byte gBmMapUnit
.L08085948: .4byte 0x0000FFFF
.L0808594C: .4byte ProcScr_MoveCamera
.L08085950: .4byte 0x08CC2B94
.L08085954:
    adds r1, r5, #0
    adds r1, #0x56
    movs r0, #1
    strb r0, [r1]
    adds r0, r5, #0
    bl Proc_Break
.L08085962:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08085888

    thumb_func_start func_08085968
func_08085968: @ 0x08085968
    push {r4, lr}
    adds r4, r0, #0
    ldr r2, .L08085998 @ =gBmSt
    movs r1, #0x16
    ldrsh r0, [r2, r1]
    ldr r1, .L0808599C @ =gBmMapUnit
    ldr r1, [r1]
    lsls r0, r0, #2
    adds r0, r0, r1
    movs r3, #0x14
    ldrsh r1, [r2, r3]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    bne .L080859A0
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
    b .L080859AC
    .align 2, 0
.L08085998: .4byte gBmSt
.L0808599C: .4byte gBmMapUnit
.L080859A0:
    adds r0, r4, #0
    bl func_08085110
    adds r0, r4, #0
    bl func_08084D90
.L080859AC:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08085968

    thumb_func_start func_080859B4
func_080859B4: @ 0x080859B4
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x2c
    movs r1, #6
    bl InitTextDb
    adds r0, r4, #0
    adds r0, #0x4b
    movs r1, #0
    strb r1, [r0]
    adds r0, #0xa
    strb r1, [r0]
    str r1, [r4, #0x58]
    subs r0, #0x17
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #0x17
    strb r1, [r0]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080859B4

    thumb_func_start func_080859E0
func_080859E0: @ 0x080859E0
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r5, r4, #0
    adds r5, #0x4b
    ldrb r0, [r5]
    adds r3, r4, #0
    adds r3, #0x4a
    strb r0, [r3]
    ldr r2, .L08085A24 @ =gBmSt
    movs r1, #0x16
    ldrsh r0, [r2, r1]
    ldr r1, .L08085A28 @ =gBmMapUnit
    ldr r1, [r1]
    lsls r0, r0, #2
    adds r0, r0, r1
    movs r6, #0x14
    ldrsh r1, [r2, r6]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    strb r0, [r5]
    ldrb r1, [r3]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r1, r0
    beq .L08085A2C
    cmp r1, #0
    beq .L08085A2C
    adds r0, r4, #0
    bl func_080853F8
    movs r0, #0
    str r0, [r4, #0x58]
    b .L08085AD4
    .align 2, 0
.L08085A24: .4byte gBmSt
.L08085A28: .4byte gBmMapUnit
.L08085A2C:
    adds r0, r4, #0
    adds r0, #0x4b
    ldrb r1, [r0]
    adds r6, r0, #0
    cmp r1, #0
    beq .L08085AD4
    ldr r0, .L08085A7C @ =ProcScr_MoveCamera
    bl Proc_Find
    cmp r0, #0
    bne .L08085AD4
    ldr r0, .L08085A80 @ =0x08CC2C00
    bl Proc_Find
    adds r5, r0, #0
    cmp r5, #0
    beq .L08085A5A
    adds r0, #0x55
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L08085A70
.L08085A5A:
    ldr r0, .L08085A84 @ =0x08CC2D38
    bl Proc_Find
    cmp r0, #0
    beq .L08085A88
    adds r0, #0x55
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L08085A88
.L08085A70:
    ldr r0, [r4, #0x58]
    cmp r0, #3
    bgt .L08085AD4
    adds r0, #1
    str r0, [r4, #0x58]
    b .L08085AD4
    .align 2, 0
.L08085A7C: .4byte ProcScr_MoveCamera
.L08085A80: .4byte 0x08CC2C00
.L08085A84: .4byte 0x08CC2D38
.L08085A88:
    ldr r0, [r4, #0x58]
    adds r0, #1
    str r0, [r4, #0x58]
    cmp r0, #7
    ble .L08085AD4
    cmp r0, #8
    bne .L08085AA6
    ldrb r0, [r6]
    bl GetUnit
    adds r1, r0, #0
    adds r0, r4, #0
    bl func_08085290
    b .L08085AD4
.L08085AA6:
    adds r1, r4, #0
    adds r1, #0x44
    ldrh r0, [r1]
    adds r0, #1
    strh r0, [r1]
    cmp r5, #0
    beq .L08085ABE
    adds r0, r5, #0
    adds r0, #0x55
    ldrb r0, [r0]
    adds r1, #0x11
    b .L08085AC4
.L08085ABE:
    adds r1, r4, #0
    adds r1, #0x55
    movs r0, #0
.L08085AC4:
    strb r0, [r1]
    ldrb r0, [r6]
    bl GetUnit
    adds r1, r0, #0
    adds r0, r4, #0
    bl func_08084FB4
.L08085AD4:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080859E0

    thumb_func_start func_08085ADC
func_08085ADC: @ 0x08085ADC
    push {r4, r5, lr}
    ldr r5, .L08085BDC @ =gDispIo
    movs r4, #0x21
    rsbs r4, r4, #0
    adds r0, r4, #0
    ldrb r1, [r5, #1]
    ands r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r5, #1]
    adds r2, r5, #0
    adds r2, #0x36
    movs r0, #1
    ldrb r1, [r2]
    orrs r0, r1
    movs r1, #2
    orrs r0, r1
    movs r1, #4
    orrs r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x10
    orrs r0, r1
    movs r1, #0x20
    orrs r0, r1
    strb r0, [r2]
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #2
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    adds r2, r5, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r1, r5, #0
    adds r1, #0x44
    movs r3, #0
    movs r0, #0xf
    strb r0, [r1]
    adds r1, #1
    movs r0, #4
    strb r0, [r1]
    adds r0, r5, #0
    adds r0, #0x46
    strb r3, [r0]
    ldr r0, .L08085BE0 @ =0x0000FFE0
    ldrh r1, [r5, #0x3c]
    ands r0, r1
    movs r1, #2
    orrs r0, r1
    strh r0, [r5, #0x3c]
    ldrb r0, [r2]
    ands r4, r0
    strb r4, [r2]
    ldr r0, .L08085BE4 @ =0x0000E0FF
    ldrh r1, [r5, #0x3c]
    ands r0, r1
    movs r2, #0xe0
    lsls r2, r2, #5
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r5, #0x3c]
    ldr r0, .L08085BE8 @ =0x08403BC4
    ldr r1, .L08085BEC @ =0x06002000
    bl Decompress
    ldr r0, .L08085BF0 @ =0x06002500
    ldr r1, .L08085BF4 @ =0x06015C00
    movs r2, #0x50
    bl CpuFastSet
    ldr r0, .L08085BF8 @ =0x06002EA0
    ldr r1, .L08085BFC @ =0x06015D40
    movs r2, #8
    bl CpuFastSet
    ldr r0, .L08085C00 @ =gPal
    movs r1, #0xc0
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    movs r0, #1
    movs r1, #2
    bl ApplyIconPalette
    bl ResetTextFont
    ldr r4, .L08085C04 @ =gPlaySt
    adds r0, r4, #0
    adds r0, #0x40
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08085BC6
    ldr r0, .L08085C08 @ =0x08CC2C00
    movs r1, #3
    bl Proc_Start
.L08085BC6:
    ldr r1, .L08085C0C @ =gBmSt
    movs r0, #0x10
    ldrb r1, [r1, #4]
    ands r0, r1
    cmp r0, #0
    beq .L08085C14
    ldr r0, .L08085C10 @ =0x08CC2D98
    movs r1, #3
    bl Proc_Start
    b .L08085C28
    .align 2, 0
.L08085BDC: .4byte gDispIo
.L08085BE0: .4byte 0x0000FFE0
.L08085BE4: .4byte 0x0000E0FF
.L08085BE8: .4byte 0x08403BC4
.L08085BEC: .4byte 0x06002000
.L08085BF0: .4byte 0x06002500
.L08085BF4: .4byte 0x06015C00
.L08085BF8: .4byte 0x06002EA0
.L08085BFC: .4byte 0x06015D40
.L08085C00: .4byte gPal
.L08085C04: .4byte gPlaySt
.L08085C08: .4byte 0x08CC2C00
.L08085C0C: .4byte gBmSt
.L08085C10: .4byte 0x08CC2D98
.L08085C14:
    adds r0, r4, #0
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    cmp r0, #0
    bne .L08085C28
    ldr r0, .L08085C58 @ =0x08CC2D38
    movs r1, #3
    bl Proc_Start
.L08085C28:
    ldr r0, .L08085C5C @ =gPlaySt
    adds r4, r0, #0
    adds r4, #0x40
    ldrb r1, [r4]
    lsls r0, r1, #0x1c
    lsrs r0, r0, #0x1e
    cmp r0, #0
    bne .L08085C40
    ldr r0, .L08085C60 @ =0x08CC2C60
    movs r1, #3
    bl Proc_Start
.L08085C40:
    ldrb r4, [r4]
    lsls r0, r4, #0x1c
    lsrs r0, r0, #0x1e
    cmp r0, #1
    bne .L08085C52
    ldr r0, .L08085C64 @ =0x08CC2CE8
    movs r1, #3
    bl Proc_Start
.L08085C52:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08085C58: .4byte 0x08CC2D38
.L08085C5C: .4byte gPlaySt
.L08085C60: .4byte 0x08CC2C60
.L08085C64: .4byte 0x08CC2CE8
    func_end func_08085ADC

    thumb_func_start StartMapWindows
StartMapWindows: @ 0x08085C68
    push {lr}
    ldr r0, .L08085C78 @ =0x08CC2D18
    movs r1, #3
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L08085C78: .4byte 0x08CC2D18
    func_end StartMapWindows

    thumb_func_start EndPlayerPhaseSideWindows
EndPlayerPhaseSideWindows: @ 0x08085C7C
    push {lr}
    ldr r0, .L08085CC4 @ =0x08CC2C60
    bl Proc_EndEach
    ldr r0, .L08085CC8 @ =0x08CC2CE8
    bl Proc_EndEach
    ldr r0, .L08085CCC @ =0x08CC2C00
    bl Proc_EndEach
    ldr r0, .L08085CD0 @ =0x08CC2D38
    bl Proc_EndEach
    ldr r0, .L08085CD4 @ =0x08CC2D98
    bl Proc_EndEach
    ldr r3, .L08085CD8 @ =gDispIo
    adds r1, r3, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    adds r1, #8
    movs r2, #0
    movs r0, #0x10
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x45
    strb r2, [r0]
    adds r0, #1
    strb r2, [r0]
    bl ClearUi
    pop {r0}
    bx r0
    .align 2, 0
.L08085CC4: .4byte 0x08CC2C60
.L08085CC8: .4byte 0x08CC2CE8
.L08085CCC: .4byte 0x08CC2C00
.L08085CD0: .4byte 0x08CC2D38
.L08085CD4: .4byte 0x08CC2D98
.L08085CD8: .4byte gDispIo
    func_end EndPlayerPhaseSideWindows

    thumb_func_start func_08085CDC
func_08085CDC: @ 0x08085CDC
    ldr r0, .L08085CF4 @ =gBmSt
    movs r2, #0x16
    ldrsh r1, [r0, r2]
    lsls r1, r1, #4
    movs r2, #0xe
    ldrsh r0, [r0, r2]
    subs r1, r1, r0
    cmp r1, #0x40
    bgt .L08085CF8
    movs r0, #0
    b .L08085CFA
    .align 2, 0
.L08085CF4: .4byte gBmSt
.L08085CF8:
    movs r0, #1
.L08085CFA:
    bx lr
    func_end func_08085CDC

    thumb_func_start func_08085CFC
func_08085CFC: @ 0x08085CFC
    push {lr}
    bl func_08085CDC
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08085D24
    bl func_08084E70
    movs r1, #1
    rsbs r1, r1, #0
    cmp r0, r1
    bne .L08085D18
    movs r0, #2
    b .L08085D42
.L08085D18:
    bl func_08084E70
    cmp r0, #1
    bne .L08085D40
    movs r0, #1
    b .L08085D42
.L08085D24:
    bl func_08084E90
    movs r1, #1
    rsbs r1, r1, #0
    cmp r0, r1
    bne .L08085D34
    movs r0, #4
    b .L08085D42
.L08085D34:
    bl func_08084E90
    cmp r0, #1
    bne .L08085D40
    movs r0, #3
    b .L08085D42
.L08085D40:
    movs r0, #0
.L08085D42:
    pop {r1}
    bx r1
    func_end func_08085CFC

    thumb_func_start func_08085D48
func_08085D48: @ 0x08085D48
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    ldr r7, .L08085DBC @ =0x020039E4
    adds r0, r7, #0
    movs r1, #0xb
    movs r2, #9
    movs r3, #0
    bl TmFillRect_thm
    ldr r6, .L08085DC0 @ =0x02003564
    adds r0, r6, #0
    movs r1, #0xb
    movs r2, #9
    movs r3, #0
    bl TmFillRect_thm
    adds r5, r4, #0
    adds r5, #0x44
    movs r1, #0
    ldrsh r0, [r5, r1]
    cmp r0, #0
    bne .L08085D8C
    ldr r1, .L08085DC4 @ =0x0840493C
    movs r2, #0x88
    lsls r2, r2, #5
    adds r0, r7, #0
    bl TmApplyTsa_thm
    adds r0, r4, #0
    adds r0, #0x2c
    adds r1, r6, #0
    adds r1, #0x42
    bl PutText
.L08085D8C:
    ldrh r5, [r5]
    cmp r5, #1
    bne .L08085DB6
    ldr r1, .L08085DC8 @ =0x084048B4
    movs r2, #0x88
    lsls r2, r2, #5
    adds r0, r7, #0
    bl TmApplyTsa_thm
    adds r0, r4, #0
    adds r0, #0x2c
    adds r1, r6, #0
    adds r1, #0x42
    bl PutText
    adds r0, r4, #0
    adds r0, #0x34
    adds r1, r6, #0
    adds r1, #0xc2
    bl PutText
.L08085DB6:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08085DBC: .4byte 0x020039E4
.L08085DC0: .4byte 0x02003564
.L08085DC4: .4byte 0x0840493C
.L08085DC8: .4byte 0x084048B4
    func_end func_08085D48

    thumb_func_start func_08085DCC
func_08085DCC: @ 0x08085DCC
    push {r4, r5, r6, r7, lr}
    adds r7, r0, #0
    movs r1, #0
    str r1, [r7, #0x58]
    adds r0, #0x56
    strb r1, [r0]
    subs r0, #6
    strb r1, [r0]
    adds r1, r7, #0
    adds r1, #0x57
    movs r0, #0xff
    strb r0, [r1]
    adds r5, r7, #0
    adds r5, #0x2c
    adds r0, r5, #0
    movs r1, #9
    bl InitText
    adds r4, r7, #0
    adds r4, #0x34
    adds r0, r4, #0
    movs r1, #8
    bl InitText
    adds r0, r7, #0
    bl StartGreenText
    adds r0, r5, #0
    bl ClearText
    adds r0, r4, #0
    bl ClearText
    ldr r6, .L08085E54 @ =gPlaySt
    movs r0, #0xe
    ldrsb r0, [r6, r0]
    bl GetChapterInfo
    adds r0, #0x8e
    ldrh r0, [r0]
    bl DecodeMsg
    adds r4, r0, #0
    movs r0, #0x48
    adds r1, r4, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r0, r5, #0
    movs r2, #0
    adds r3, r4, #0
    bl Text_InsertDrawString
    movs r0, #0xe
    ldrsb r0, [r6, r0]
    bl GetChapterInfo
    adds r0, #0x90
    ldrb r0, [r0]
    cmp r0, #4
    bls .L08085E48
    b .L08085F60
.L08085E48:
    lsls r0, r0, #2
    ldr r1, .L08085E58 @ =.L08085E5C
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L08085E54: .4byte gPlaySt
.L08085E58: .4byte .L08085E5C
.L08085E5C: @ jump table
    .4byte .L08085E70 @ case 0
    .4byte .L08085E78 @ case 1
    .4byte .L08085ECC @ case 2
    .4byte .L08085E70 @ case 3
    .4byte .L08085E70 @ case 4
.L08085E70:
    adds r1, r7, #0
    adds r1, #0x44
    movs r0, #0
    b .L08085F5E
.L08085E78:
    adds r4, r7, #0
    adds r4, #0x34
    ldr r0, .L08085EAC @ =0x0000128D
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x10
    movs r2, #0
    bl Text_InsertDrawString
    ldr r0, .L08085EB0 @ =gPlaySt
    ldrb r0, [r0, #0xd]
    cmp r0, #0
    beq .L08085EB8
    ldr r0, .L08085EB4 @ =0x0000127C
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x28
    movs r2, #1
    bl Text_InsertDrawString
    b .L08085F58
    .align 2, 0
.L08085EAC: .4byte 0x0000128D
.L08085EB0: .4byte gPlaySt
.L08085EB4: .4byte 0x0000127C
.L08085EB8:
    movs r0, #0x80
    bl CountUnitsByFaction
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x30
    movs r2, #2
    bl Text_InsertDrawNumberOrBlank
    b .L08085F58
.L08085ECC:
    ldr r5, .L08085F04 @ =gPlaySt
    ldrh r4, [r5, #0x10]
    movs r0, #0xe
    ldrsb r0, [r5, r0]
    bl GetChapterInfo
    adds r0, #0x91
    ldrb r0, [r0]
    subs r0, #1
    cmp r4, r0
    blt .L08085F0C
    ldr r0, .L08085F08 @ =0x0000128E
    bl DecodeMsg
    adds r5, r0, #0
    adds r4, r7, #0
    adds r4, #0x34
    movs r0, #0x40
    adds r1, r5, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r0, r4, #0
    movs r2, #4
    adds r3, r5, #0
    bl Text_InsertDrawString
    b .L08085F58
    .align 2, 0
.L08085F04: .4byte gPlaySt
.L08085F08: .4byte 0x0000128E
.L08085F0C:
    adds r4, r7, #0
    adds r4, #0x34
    ldrh r3, [r5, #0x10]
    adds r0, r4, #0
    movs r1, #0xa
    movs r2, #2
    bl Text_InsertDrawNumberOrBlank
    ldr r0, .L08085F68 @ =0x000012B0
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x13
    movs r2, #0
    bl Text_InsertDrawString
    movs r0, #0xe
    ldrsb r0, [r5, r0]
    bl GetChapterInfo
    adds r0, #0x91
    ldrb r3, [r0]
    subs r3, #1
    adds r0, r4, #0
    movs r1, #0x22
    movs r2, #2
    bl Text_InsertDrawNumberOrBlank
    ldr r0, .L08085F6C @ =0x0000128F
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x2b
    movs r2, #0
    bl Text_InsertDrawString
.L08085F58:
    adds r1, r7, #0
    adds r1, #0x44
    movs r0, #1
.L08085F5E:
    strh r0, [r1]
.L08085F60:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08085F68: .4byte 0x000012B0
.L08085F6C: .4byte 0x0000128F
    func_end func_08085DCC

    thumb_func_start func_08085F70
func_08085F70: @ 0x08085F70
    push {r4, r5, lr}
    adds r4, r0, #0
    movs r0, #0
    str r0, [r4, #0x58]
    adds r1, r4, #0
    adds r1, #0x55
    movs r0, #1
    strb r0, [r1]
    bl func_08084730
    adds r1, r4, #0
    adds r1, #0x50
    strb r0, [r1]
    ldr r0, .L08085FFC @ =0x08CC2B94
    ldrb r1, [r1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    lsls r1, r1, #3
    adds r1, r1, r0
    movs r0, #4
    ldrsb r0, [r1, r0]
    ldrb r1, [r1, #5]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    bl func_08084714
    adds r5, r0, #0
    ldr r0, .L08086000 @ =0x08CC2C00
    bl Proc_Find
    cmp r0, #0
    beq .L08085FC0
    adds r1, r0, #0
    adds r1, #0x57
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    blt .L08085FC0
    cmp r0, r5
    beq .L08085FF4
.L08085FC0:
    adds r0, r4, #0
    adds r0, #0x57
    strb r5, [r0]
    adds r0, r4, #0
    bl func_08085D48
    ldr r1, .L08086004 @ =gBmSt
    ldrh r0, [r1, #0x14]
    adds r2, r4, #0
    adds r2, #0x4e
    strb r0, [r2]
    ldrh r0, [r1, #0x16]
    adds r3, r4, #0
    adds r3, #0x4f
    strb r0, [r3]
    ldrb r1, [r2]
    adds r0, r4, #0
    adds r0, #0x4c
    strb r1, [r0]
    ldrb r0, [r3]
    adds r1, r4, #0
    adds r1, #0x4d
    strb r0, [r1]
    adds r0, r4, #0
    bl Proc_Break
.L08085FF4:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08085FFC: .4byte 0x08CC2B94
.L08086000: .4byte 0x08CC2C00
.L08086004: .4byte gBmSt
    func_end func_08085F70

    thumb_func_start func_08086008
func_08086008: @ 0x08086008
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r7, r1, #0
    mov sl, r2
    ldr r1, .L08086190 @ =0x08CC2B94
    lsls r0, r0, #3
    adds r0, r0, r1
    movs r1, #4
    ldrsb r1, [r0, r1]
    mov r8, r1
    ldrb r0, [r0, #5]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    mov sb, r0
    cmp r1, #0
    bge .L08086076
    cmp r0, #0
    bge .L08086076
    ldr r4, .L08086194 @ =gBg1Tm
    adds r0, r4, #0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r5, .L08086198 @ =gBg0Tm
    adds r0, r5, #0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #0x10
    subs r0, r0, r7
    lsls r0, r0, #6
    ldr r1, .L0808619C @ =0x02003764
    adds r0, r0, r1
    adds r1, r4, #0
    movs r2, #0xc
    adds r3, r7, #0
    bl TmCopyRect_thm
    movs r0, #0x12
    subs r0, r0, r7
    lsls r0, r0, #6
    ldr r1, .L080861A0 @ =0x02003264
    adds r0, r0, r1
    adds r1, r5, #0
    movs r2, #0xc
    adds r3, r7, #0
    bl TmCopyRect_thm
.L08086076:
    mov r0, r8
    cmp r0, #0
    ble .L080860C6
    mov r1, sb
    cmp r1, #0
    bge .L080860C6
    ldr r4, .L080861A4 @ =0x02023486
    adds r0, r4, #0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r5, .L080861A8 @ =0x02022C86
    adds r0, r5, #0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #0x10
    subs r0, r0, r7
    lsls r0, r0, #6
    ldr r1, .L0808619C @ =0x02003764
    adds r0, r0, r1
    adds r1, r4, #0
    movs r2, #0xc
    adds r3, r7, #0
    bl TmCopyRect_thm
    movs r0, #0x12
    subs r0, r0, r7
    lsls r0, r0, #6
    ldr r1, .L080861A0 @ =0x02003264
    adds r0, r0, r1
    adds r1, r5, #0
    movs r2, #0xc
    adds r3, r7, #0
    bl TmCopyRect_thm
.L080860C6:
    mov r0, r8
    cmp r0, #0
    bge .L08086120
    mov r1, sb
    cmp r1, #0
    ble .L08086120
    ldr r5, .L080861AC @ =0x020237E0
    adds r0, r5, #0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r6, .L080861B0 @ =0x02022FE0
    adds r0, r6, #0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L080861B4 @ =0x020039E4
    movs r4, #1
    mov r1, sl
    subs r4, r4, r1
    lsls r4, r4, #1
    adds r4, #0x14
    subs r4, r4, r7
    lsls r4, r4, #6
    ldr r1, .L080861B8 @ =0xFFFFFC80
    adds r5, r5, r1
    adds r5, r4, r5
    adds r1, r5, #0
    movs r2, #0xc
    adds r3, r7, #0
    bl TmCopyRect_thm
    ldr r0, .L080861BC @ =0x02003564
    ldr r1, .L080861B8 @ =0xFFFFFC80
    adds r6, r6, r1
    adds r4, r4, r6
    adds r1, r4, #0
    movs r2, #0xc
    adds r3, r7, #0
    bl TmCopyRect_thm
.L08086120:
    mov r0, r8
    cmp r0, #0
    ble .L0808617A
    mov r1, sb
    cmp r1, #0
    ble .L0808617A
    ldr r5, .L080861C0 @ =0x02023806
    adds r0, r5, #0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r6, .L080861C4 @ =0x02023006
    adds r0, r6, #0
    movs r1, #0xc
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L080861B4 @ =0x020039E4
    movs r4, #1
    mov r1, sl
    subs r4, r4, r1
    lsls r4, r4, #1
    adds r4, #0x14
    subs r4, r4, r7
    lsls r4, r4, #6
    ldr r1, .L080861B8 @ =0xFFFFFC80
    adds r5, r5, r1
    adds r5, r4, r5
    adds r1, r5, #0
    movs r2, #0xc
    adds r3, r7, #0
    bl TmCopyRect_thm
    ldr r0, .L080861BC @ =0x02003564
    ldr r1, .L080861B8 @ =0xFFFFFC80
    adds r6, r6, r1
    adds r4, r4, r6
    adds r1, r4, #0
    movs r2, #0xc
    adds r3, r7, #0
    bl TmCopyRect_thm
.L0808617A:
    movs r0, #3
    bl EnableBgSync
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08086190: .4byte 0x08CC2B94
.L08086194: .4byte gBg1Tm
.L08086198: .4byte gBg0Tm
.L0808619C: .4byte 0x02003764
.L080861A0: .4byte 0x02003264
.L080861A4: .4byte 0x02023486
.L080861A8: .4byte 0x02022C86
.L080861AC: .4byte 0x020237E0
.L080861B0: .4byte 0x02022FE0
.L080861B4: .4byte 0x020039E4
.L080861B8: .4byte 0xFFFFFC80
.L080861BC: .4byte 0x02003564
.L080861C0: .4byte 0x02023806
.L080861C4: .4byte 0x02023006
    func_end func_08086008

    thumb_func_start func_080861C8
func_080861C8: @ 0x080861C8
    push {r4, lr}
    adds r4, r0, #0
    ldr r1, .L0808620C @ =0x08CC2D30
    ldr r0, [r4, #0x58]
    adds r0, r0, r1
    movs r1, #0
    ldrsb r1, [r0, r1]
    adds r0, r4, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r2, r4, #0
    adds r2, #0x44
    movs r3, #0
    ldrsh r2, [r2, r3]
    bl func_08086008
    ldr r0, [r4, #0x58]
    adds r0, #1
    str r0, [r4, #0x58]
    cmp r0, #5
    bne .L08086206
    movs r0, #0
    str r0, [r4, #0x58]
    adds r1, r4, #0
    adds r1, #0x55
    strb r0, [r1]
    adds r0, r4, #0
    bl Proc_Break
.L08086206:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0808620C: .4byte 0x08CC2D30
    func_end func_080861C8

    thumb_func_start func_08086210
func_08086210: @ 0x08086210
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r6, r4, #0
    adds r6, #0x55
    movs r5, #0
    movs r0, #1
    strb r0, [r6]
    ldr r1, .L08086268 @ =0x08CC2D35
    ldr r0, [r4, #0x58]
    adds r0, r0, r1
    movs r1, #0
    ldrsb r1, [r0, r1]
    adds r0, r4, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r2, r4, #0
    adds r2, #0x44
    movs r3, #0
    ldrsh r2, [r2, r3]
    bl func_08086008
    ldr r0, [r4, #0x58]
    adds r0, #1
    str r0, [r4, #0x58]
    cmp r0, #3
    bne .L08086260
    str r5, [r4, #0x58]
    strb r5, [r6]
    adds r0, r4, #0
    adds r0, #0x56
    strb r5, [r0]
    adds r1, r4, #0
    adds r1, #0x57
    movs r0, #0xff
    strb r0, [r1]
    adds r0, r4, #0
    bl Proc_Break
.L08086260:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08086268: .4byte 0x08CC2D35
    func_end func_08086210

    thumb_func_start func_0808626C
func_0808626C: @ 0x0808626C
    bx lr
    func_end func_0808626C

    thumb_func_start func_08086270
func_08086270: @ 0x08086270
    bx lr
    func_end func_08086270

    thumb_func_start func_08086274
func_08086274: @ 0x08086274
    bx lr
    func_end func_08086274

    thumb_func_start func_08086278
func_08086278: @ 0x08086278
    push {r4, lr}
    adds r4, r0, #0
    adds r3, r4, #0
    adds r3, #0x4e
    ldrb r0, [r3]
    adds r2, r4, #0
    adds r2, #0x4c
    strb r0, [r2]
    movs r0, #0x4f
    adds r0, r0, r4
    mov ip, r0
    ldrb r0, [r0]
    adds r1, r4, #0
    adds r1, #0x4d
    strb r0, [r1]
    ldr r1, .L080862FC @ =gBmSt
    ldrh r0, [r1, #0x14]
    strb r0, [r3]
    ldrh r0, [r1, #0x16]
    mov r1, ip
    strb r0, [r1]
    ldr r0, .L08086300 @ =0x0000FFFF
    adds r1, r0, #0
    ldrh r3, [r3]
    ands r1, r3
    ldrh r2, [r2]
    ands r0, r2
    cmp r1, r0
    beq .L080862F6
    ldr r0, .L08086304 @ =ProcScr_MoveCamera
    bl Proc_Find
    cmp r0, #0
    bne .L080862E8
    bl func_08084730
    adds r1, r0, #0
    adds r0, r4, #0
    adds r0, #0x50
    movs r2, #0
    ldrsb r2, [r0, r2]
    cmp r1, r2
    beq .L080862F6
    ldr r0, .L08086308 @ =0x08CC2B94
    lsls r1, r1, #3
    adds r3, r1, r0
    lsls r1, r2, #3
    adds r1, r1, r0
    ldrb r2, [r3, #4]
    ldrb r0, [r1, #4]
    cmp r2, r0
    bne .L080862E8
    ldrb r3, [r3, #5]
    ldrb r1, [r1, #5]
    cmp r3, r1
    beq .L080862F6
.L080862E8:
    adds r1, r4, #0
    adds r1, #0x56
    movs r0, #1
    strb r0, [r1]
    adds r0, r4, #0
    bl Proc_Break
.L080862F6:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080862FC: .4byte gBmSt
.L08086300: .4byte 0x0000FFFF
.L08086304: .4byte ProcScr_MoveCamera
.L08086308: .4byte 0x08CC2B94
    func_end func_08086278

    thumb_func_start func_0808630C
func_0808630C: @ 0x0808630C
    push {lr}
    ldr r0, .L08086354 @ =0x08CC2C60
    bl Proc_Find
    cmp r0, #0
    beq .L08086324
    adds r0, #0x56
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L08086350
.L08086324:
    ldr r0, .L08086358 @ =0x08CC2C00
    bl Proc_Find
    cmp r0, #0
    beq .L0808633A
    adds r0, #0x56
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L08086350
.L0808633A:
    ldr r0, .L0808635C @ =0x08CC2D38
    bl Proc_Find
    cmp r0, #0
    beq .L08086360
    adds r0, #0x56
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L08086360
.L08086350:
    movs r0, #1
    b .L08086362
    .align 2, 0
.L08086354: .4byte 0x08CC2C60
.L08086358: .4byte 0x08CC2C00
.L0808635C: .4byte 0x08CC2D38
.L08086360:
    movs r0, #0
.L08086362:
    pop {r1}
    bx r1
    func_end func_0808630C

    thumb_func_start func_08086368
func_08086368: @ 0x08086368
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08086390 @ =0x08405170
    ldr r1, .L08086394 @ =0x06015000
    bl Decompress
    adds r1, r4, #0
    adds r1, #0x46
    movs r2, #0
    movs r0, #0xa0
    strh r0, [r1]
    adds r1, #2
    movs r0, #0x8c
    strh r0, [r1]
    adds r0, r4, #0
    adds r0, #0x56
    strb r2, [r0]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08086390: .4byte 0x08405170
.L08086394: .4byte 0x06015000
    func_end func_08086368

    thumb_func_start func_08086398
func_08086398: @ 0x08086398
    push {r4, r5, lr}
    adds r3, r0, #0
    adds r5, r2, #0
    ldr r0, .L0808641C @ =0x08CC2B94
    lsls r1, r1, #3
    adds r1, r1, r0
    movs r2, #4
    ldrsb r2, [r1, r2]
    movs r4, #5
    ldrsb r4, [r1, r4]
    cmp r2, #0
    bge .L080863C6
    cmp r4, #0
    bge .L080863C6
    adds r1, r3, #0
    adds r1, #0x46
    movs r0, #8
    strh r0, [r1]
    adds r1, r5, #0
    subs r1, #0x18
    adds r0, r3, #0
    adds r0, #0x48
    strh r1, [r0]
.L080863C6:
    cmp r2, #0
    ble .L080863E0
    cmp r4, #0
    bge .L080863E0
    adds r1, r3, #0
    adds r1, #0x46
    movs r0, #0xa0
    strh r0, [r1]
    adds r1, r5, #0
    subs r1, #0x18
    adds r0, r3, #0
    adds r0, #0x48
    strh r1, [r0]
.L080863E0:
    cmp r2, #0
    bge .L080863F8
    cmp r4, #0
    ble .L080863F8
    adds r1, r3, #0
    adds r1, #0x46
    movs r0, #8
    strh r0, [r1]
    movs r0, #0xa0
    subs r0, r0, r5
    adds r1, #2
    strh r0, [r1]
.L080863F8:
    cmp r2, #0
    ble .L08086416
    cmp r4, #0
    ble .L08086416
    movs r0, #0x46
    adds r0, r0, r3
    mov ip, r0
    movs r0, #0xa0
    movs r1, #0xa0
    mov r2, ip
    strh r1, [r2]
    subs r0, r0, r5
    adds r1, r3, #0
    adds r1, #0x48
    strh r0, [r1]
.L08086416:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0808641C: .4byte 0x08CC2B94
    func_end func_08086398

    thumb_func_start func_08086420
func_08086420: @ 0x08086420
    push {r4, r5, r6, lr}
    mov r6, r8
    push {r6}
    sub sp, #4
    adds r4, r0, #0
    adds r5, r1, #0
    ldr r0, .L080864A0 @ =0x000001FF
    mov r8, r0
    adds r1, r4, #0
    ands r1, r0
    movs r0, #0xff
    ands r5, r0
    ldr r6, .L080864A4 @ =0x08B905F8
    movs r0, #0xa0
    lsls r0, r0, #2
    str r0, [sp]
    movs r0, #4
    adds r2, r5, #0
    adds r3, r6, #0
    bl PutSprite
    adds r1, r4, #0
    adds r1, #0x20
    mov r0, r8
    ands r1, r0
    movs r0, #0xa1
    lsls r0, r0, #2
    str r0, [sp]
    movs r0, #4
    adds r2, r5, #0
    adds r3, r6, #0
    bl PutSprite
    adds r1, r4, #0
    adds r1, #0x40
    mov r0, r8
    ands r1, r0
    movs r0, #0xa2
    lsls r0, r0, #2
    str r0, [sp]
    movs r0, #4
    adds r2, r5, #0
    adds r3, r6, #0
    bl PutSprite
    adds r4, #0x60
    mov r0, r8
    ands r4, r0
    ldr r3, .L080864A8 @ =0x08B905D0
    movs r0, #0xa3
    lsls r0, r0, #2
    str r0, [sp]
    movs r0, #4
    adds r1, r4, #0
    adds r2, r5, #0
    bl PutSprite
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080864A0: .4byte 0x000001FF
.L080864A4: .4byte 0x08B905F8
.L080864A8: .4byte 0x08B905D0
    func_end func_08086420

    thumb_func_start func_080864AC
func_080864AC: @ 0x080864AC
    push {r4, r5, lr}
    adds r4, r0, #0
    bl func_08084730
    adds r1, r4, #0
    adds r1, #0x50
    movs r5, #0
    strb r0, [r1]
    ldrb r1, [r1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    ldr r2, [r4, #0x58]
    adds r0, r4, #0
    bl func_08086398
    str r5, [r4, #0x58]
    ldr r1, .L080864E4 @ =gBmSt
    ldrh r0, [r1, #0x14]
    adds r2, r4, #0
    adds r2, #0x4e
    strb r0, [r2]
    ldrh r0, [r1, #0x16]
    adds r4, #0x4f
    strb r0, [r4]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080864E4: .4byte gBmSt
    func_end func_080864AC

    thumb_func_start func_080864E8
func_080864E8: @ 0x080864E8
    push {r4, lr}
    adds r4, r0, #0
    ldr r2, [r4, #0x58]
    adds r2, #4
    str r2, [r4, #0x58]
    adds r0, #0x50
    movs r1, #0
    ldrsb r1, [r0, r1]
    adds r0, r4, #0
    bl func_08086398
    adds r0, r4, #0
    adds r0, #0x46
    movs r1, #0
    ldrsh r0, [r0, r1]
    adds r1, r4, #0
    adds r1, #0x48
    movs r2, #0
    ldrsh r1, [r1, r2]
    bl func_08086420
    ldr r0, [r4, #0x58]
    cmp r0, #0x18
    bne .L08086526
    adds r0, r4, #0
    bl Proc_Break
    adds r1, r4, #0
    adds r1, #0x56
    movs r0, #0
    strb r0, [r1]
.L08086526:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080864E8

    thumb_func_start func_0808652C
func_0808652C: @ 0x0808652C
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x46
    movs r1, #0
    ldrsh r0, [r0, r1]
    adds r1, r4, #0
    adds r1, #0x48
    movs r2, #0
    ldrsh r1, [r1, r2]
    bl func_08086420
    adds r3, r4, #0
    adds r3, #0x4e
    ldrb r0, [r3]
    adds r2, r4, #0
    adds r2, #0x4c
    strb r0, [r2]
    movs r0, #0x4f
    adds r0, r0, r4
    mov ip, r0
    ldrb r0, [r0]
    adds r1, r4, #0
    adds r1, #0x4d
    strb r0, [r1]
    ldr r1, .L080865C4 @ =gBmSt
    ldrh r0, [r1, #0x14]
    strb r0, [r3]
    ldrh r0, [r1, #0x16]
    mov r1, ip
    strb r0, [r1]
    ldr r0, .L080865C8 @ =0x0000FFFF
    adds r1, r0, #0
    ldrh r3, [r3]
    ands r1, r3
    ldrh r2, [r2]
    ands r0, r2
    cmp r1, r0
    beq .L080865BC
    ldr r0, .L080865CC @ =ProcScr_MoveCamera
    bl Proc_Find
    cmp r0, #0
    bne .L080865AE
    bl func_08084730
    adds r1, r0, #0
    adds r0, r4, #0
    adds r0, #0x50
    movs r2, #0
    ldrsb r2, [r0, r2]
    cmp r1, r2
    beq .L080865BC
    ldr r0, .L080865D0 @ =0x08CC2B94
    lsls r1, r1, #3
    adds r3, r1, r0
    lsls r1, r2, #3
    adds r1, r1, r0
    ldrb r2, [r3, #4]
    ldrb r0, [r1, #4]
    cmp r2, r0
    bne .L080865AE
    ldrb r3, [r3, #5]
    ldrb r1, [r1, #5]
    cmp r3, r1
    beq .L080865BC
.L080865AE:
    adds r1, r4, #0
    adds r1, #0x56
    movs r0, #1
    strb r0, [r1]
    adds r0, r4, #0
    bl Proc_Break
.L080865BC:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080865C4: .4byte gBmSt
.L080865C8: .4byte 0x0000FFFF
.L080865CC: .4byte ProcScr_MoveCamera
.L080865D0: .4byte 0x08CC2B94
    func_end func_0808652C

    thumb_func_start func_080865D4
func_080865D4: @ 0x080865D4
    push {r4, lr}
    adds r4, r0, #0
    ldr r2, [r4, #0x58]
    subs r2, #4
    str r2, [r4, #0x58]
    adds r0, #0x50
    movs r1, #0
    ldrsb r1, [r0, r1]
    adds r0, r4, #0
    bl func_08086398
    adds r0, r4, #0
    adds r0, #0x46
    movs r1, #0
    ldrsh r0, [r0, r1]
    adds r1, r4, #0
    adds r1, #0x48
    movs r2, #0
    ldrsh r1, [r1, r2]
    bl func_08086420
    ldr r1, [r4, #0x58]
    cmp r1, #0
    bne .L08086610
    adds r0, r4, #0
    adds r0, #0x56
    strb r1, [r0]
    adds r0, r4, #0
    bl Proc_Break
.L08086610:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080865D4
