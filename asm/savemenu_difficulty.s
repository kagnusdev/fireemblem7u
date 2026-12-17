    .include "asm_prelude.inc"

    thumb_func_start func_080A6398
func_080A6398: @ 0x080A6398
    push {r4, r5, r6, lr}
    sub sp, #0x48
    adds r5, r1, #0
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    adds r6, r4, #0
    cmp r4, #2
    bhi .L080A645C
    adds r0, r4, #0
    bl IsSaveValid
    lsls r0, r0, #0x18
    asrs r2, r0, #0x18
    cmp r2, #0
    beq .L080A6428
    adds r0, r4, #0
    mov r1, sp
    bl ReadGameSavePlaySt
    mov r0, sp
    bl GetChapterTitle
    adds r1, r5, #0
    adds r1, #0x37
    adds r1, r1, r4
    movs r2, #0
    strb r0, [r1]
    lsls r1, r4, #2
    adds r0, r5, #0
    adds r0, #0x48
    adds r0, r0, r1
    ldr r1, [sp]
    str r1, [r0]
    adds r0, r5, #0
    adds r0, #0x3a
    adds r5, r0, r4
    strb r2, [r5]
    adds r0, r4, #0
    bl func_080A0A10
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A63F6
    movs r0, #1
    ldrb r1, [r5]
    orrs r0, r1
    strb r0, [r5]
.L080A63F6:
    mov r0, sp
    bl func_080A09FC
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A640A
    movs r0, #2
    ldrb r1, [r5]
    orrs r0, r1
    strb r0, [r5]
.L080A640A:
    ldr r0, .L080A6420 @ =0x02000064
    adds r0, r4, r0
    mov r1, sp
    ldrb r1, [r1, #0x14]
    strb r1, [r0]
    ldr r0, .L080A6424 @ =0x02000068
    adds r0, r4, r0
    mov r1, sp
    ldrb r1, [r1, #0x1b]
    strb r1, [r0]
    b .L080A6492
    .align 2, 0
.L080A6420: .4byte 0x02000064
.L080A6424: .4byte 0x02000068
.L080A6428:
    adds r0, r5, #0
    adds r0, #0x37
    adds r0, r0, r6
    movs r1, #0xff
    strb r1, [r0]
    adds r0, r5, #0
    adds r0, #0x3a
    adds r0, r0, r6
    strb r2, [r0]
    lsls r1, r6, #2
    adds r0, r5, #0
    adds r0, #0x48
    adds r0, r0, r1
    str r2, [r0]
    ldr r0, .L080A6454 @ =0x02000064
    adds r0, r6, r0
    strb r2, [r0]
    ldr r0, .L080A6458 @ =0x02000068
    adds r0, r6, r0
    strb r2, [r0]
    b .L080A6492
    .align 2, 0
.L080A6454: .4byte 0x02000064
.L080A6458: .4byte 0x02000068
.L080A645C:
    adds r4, r5, #0
    adds r4, #0x44
    movs r0, #0x80
    lsls r0, r0, #1
    ldrh r1, [r4]
    cmp r1, r0
    bne .L080A6492
    movs r0, #3
    bl IsValidSuspendSave
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A648E
    movs r0, #3
    mov r1, sp
    bl func_080A13D8
    mov r0, sp
    ldrb r0, [r0, #0xc]
    adds r1, r5, #0
    adds r1, #0x3f
    strb r0, [r1]
    ldr r0, [sp]
    str r0, [r5, #0x54]
    b .L080A6492
.L080A648E:
    movs r0, #0xf0
    strh r0, [r4]
.L080A6492:
    add sp, #0x48
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080A6398

    thumb_func_start func_080A649C
func_080A649C: @ 0x080A649C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    mov r8, r0
    movs r5, #0
    movs r7, #0x1b
    movs r6, #0x1a
.L080A64AE:
    ldr r1, .L080A6524 @ =0x02000064
    adds r1, r5, r1
    movs r0, #0x40
    ldrb r1, [r1]
    ands r0, r1
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    rsbs r0, r0, #0
    asrs r4, r0, #0x1f
    movs r0, #4
    ands r4, r0
    ldr r0, .L080A6528 @ =0x02000068
    adds r0, r5, r0
    ldrb r1, [r0]
    cmp r1, #1
    bne .L080A64D2
    movs r0, #0x10
    orrs r4, r0
.L080A64D2:
    cmp r1, #2
    bne .L080A64DE
    movs r0, #0x20
    orrs r4, r0
    lsls r0, r4, #0x18
    lsrs r4, r0, #0x18
.L080A64DE:
    cmp r1, #3
    bne .L080A64EA
    movs r0, #0x40
    orrs r4, r0
    lsls r0, r4, #0x18
    lsrs r4, r0, #0x18
.L080A64EA:
    cmp r5, r8
    beq .L080A64F6
    movs r0, #2
    orrs r4, r0
    lsls r0, r4, #0x18
    lsrs r4, r0, #0x18
.L080A64F6:
    movs r1, #1
    adds r0, r4, #0
    orrs r0, r1
    adds r1, r6, #0
    bl PutChapterTitlePalette
    adds r0, r4, #0
    adds r1, r7, #0
    bl PutChapterTitlePalette
    adds r7, #2
    adds r6, #2
    adds r5, #1
    cmp r5, #2
    ble .L080A64AE
    bl EnablePalSync
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A6524: .4byte 0x02000064
.L080A6528: .4byte 0x02000068
    func_end func_080A649C

    thumb_func_start func_080A652C
func_080A652C: @ 0x080A652C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    adds r5, r0, #0
    str r1, [sp]
    asrs r5, r5, #1
    movs r0, #0x1f
    ands r5, r0
    cmp r5, #0x10
    ble .L080A654E
    movs r0, #0xf
    ands r0, r5
    movs r1, #0x10
    subs r5, r1, r0
.L080A654E:
    movs r2, #0
.L080A6550:
    ldr r0, .L080A6580 @ =0x02000064
    adds r1, r2, r0
    movs r0, #0x40
    ldrb r1, [r1]
    ands r0, r1
    adds r1, r2, #1
    str r1, [sp, #4]
    cmp r0, #0
    beq .L080A6612
    lsls r0, r2, #6
    movs r1, #0xa0
    lsls r1, r1, #1
    adds r0, r0, r1
    ldr r1, .L080A6584 @ =0x02022A72
    adds r0, r0, r1
    mov r8, r0
    ldr r0, [sp]
    cmp r2, r0
    bne .L080A6590
    ldr r1, .L080A6588 @ =0x083FE30A
    mov ip, r1
    ldr r6, .L080A658C @ =0x083FE40A
    b .L080A6596
    .align 2, 0
.L080A6580: .4byte 0x02000064
.L080A6584: .4byte 0x02022A72
.L080A6588: .4byte 0x083FE30A
.L080A658C: .4byte 0x083FE40A
.L080A6590:
    ldr r0, .L080A662C @ =0x083FE32A
    mov ip, r0
    ldr r6, .L080A6630 @ =0x083FE42A
.L080A6596:
    adds r2, #1
    str r2, [sp, #4]
    movs r0, #0x10
    subs r7, r0, r5
    movs r1, #0xf8
    lsls r1, r1, #7
    mov sl, r1
    movs r0, #6
    mov sb, r0
.L080A65A8:
    mov r1, ip
    ldrh r4, [r1]
    movs r0, #0x1f
    ands r0, r4
    adds r2, r0, #0
    muls r2, r5, r2
    ldrh r3, [r6]
    movs r0, #0x1f
    ands r0, r3
    muls r0, r7, r0
    adds r2, r2, r0
    asrs r2, r2, #4
    movs r0, #0x1f
    ands r2, r0
    movs r0, #0xf8
    lsls r0, r0, #2
    ands r0, r4
    adds r1, r0, #0
    muls r1, r5, r1
    movs r0, #0xf8
    lsls r0, r0, #2
    ands r0, r3
    muls r0, r7, r0
    adds r1, r1, r0
    asrs r1, r1, #4
    movs r0, #0xf8
    lsls r0, r0, #2
    ands r1, r0
    adds r2, r2, r1
    mov r0, sl
    ands r0, r4
    adds r1, r0, #0
    muls r1, r5, r1
    mov r0, sl
    ands r0, r3
    muls r0, r7, r0
    adds r1, r1, r0
    asrs r1, r1, #4
    mov r0, sl
    ands r1, r0
    adds r2, r2, r1
    mov r1, r8
    strh r2, [r1]
    movs r0, #2
    add r8, r0
    add ip, r0
    adds r6, #2
    movs r1, #1
    rsbs r1, r1, #0
    add sb, r1
    mov r0, sb
    cmp r0, #0
    bge .L080A65A8
.L080A6612:
    ldr r2, [sp, #4]
    cmp r2, #2
    ble .L080A6550
    bl EnablePalSync
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A662C: .4byte 0x083FE32A
.L080A6630: .4byte 0x083FE42A
    func_end func_080A652C

    thumb_func_start func_080A6634
func_080A6634: @ 0x080A6634
    push {r4, lr}
    adds r4, r1, #0
    lsls r0, r0, #0x18
    lsrs r3, r0, #0x18
    movs r1, #0
    movs r2, #1
    cmp r2, r3
    bge .L080A665A
    adds r0, r4, #0
    adds r0, #0x30
    ldrb r4, [r0]
.L080A664A:
    adds r0, r4, #0
    ands r0, r2
    cmp r0, #0
    beq .L080A6654
    adds r1, #1
.L080A6654:
    lsls r2, r2, #1
    cmp r2, r3
    blt .L080A664A
.L080A665A:
    lsls r0, r1, #0x18
    lsrs r0, r0, #0x18
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A6634
