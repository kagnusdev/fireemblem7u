    .include "asm_prelude.inc"

    thumb_func_start func_080BB0E0
func_080BB0E0: @ 0x080BB0E0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x28
    ldr r1, .L080BB19C @ =0x02007018
    ldr r0, [r1, #4]
    str r0, [sp]
    asrs r0, r0, #0x1f
    str r0, [sp, #4]
    ldr r0, [r1]
    str r0, [sp, #8]
    asrs r0, r0, #0x1f
    str r0, [sp, #0xc]
    ldr r0, [r1, #0xc]
    str r0, [sp, #0x10]
    asrs r0, r0, #0x1f
    str r0, [sp, #0x14]
    ldr r0, [r1, #0x10]
    str r0, [sp, #0x18]
    asrs r0, r0, #0x1f
    str r0, [sp, #0x1c]
    ldr r0, [r1, #0x18]
    cmp r0, #0
    bne .L080BB1AC
    movs r0, #1
    mov sb, r0
    ldr r1, .L080BB1A0 @ =0x080C5A48
    mov sl, r1
    ldr r2, .L080BB1A4 @ =0x00000FFF
    mov r8, r2
.L080BB120:
    mov r0, sb
    asrs r1, r0, #0x1f
    ldr r2, [sp]
    ldr r3, [sp, #4]
    bl __muldi3
    ldr r2, [sp, #8]
    ldr r3, [sp, #0xc]
    adds r0, r0, r2
    adcs r1, r3
    lsls r3, r1, #0x18
    lsrs r2, r0, #8
    adds r6, r3, #0
    orrs r6, r2
    asrs r7, r1, #8
    ldr r3, .L080BB1A8 @ =0x020072B4
    ldr r5, [r3]
    add r5, sb
    movs r4, #0xff
    ands r4, r6
    lsls r0, r4, #1
    add r0, sl
    movs r1, #0
    ldrsh r0, [r0, r1]
    add r0, r8
    asrs r1, r0, #0x1f
    ldr r2, [sp, #0x10]
    ldr r3, [sp, #0x14]
    bl __muldi3
    lsls r3, r1, #0xc
    lsrs r2, r0, #0x14
    adds r0, r3, #0
    orrs r0, r2
    strb r0, [r5]
    ldr r2, .L080BB1A8 @ =0x020072B4
    ldr r5, [r2]
    add r5, sb
    adds r5, #0xa0
    adds r4, #0x40
    lsls r4, r4, #1
    add r4, sl
    movs r3, #0
    ldrsh r0, [r4, r3]
    add r0, r8
    asrs r1, r0, #0x1f
    ldr r2, [sp, #0x18]
    ldr r3, [sp, #0x1c]
    bl __muldi3
    lsls r3, r1, #0xc
    lsrs r2, r0, #0x14
    adds r0, r3, #0
    orrs r0, r2
    strb r0, [r5]
    movs r0, #2
    add sb, r0
    mov r1, sb
    cmp r1, #0x9f
    ble .L080BB120
    b .L080BB27E
    .align 2, 0
.L080BB19C: .4byte 0x02007018
.L080BB1A0: .4byte gSinLut
.L080BB1A4: .4byte 0x00000FFF
.L080BB1A8: .4byte 0x020072B4
.L080BB1AC:
    adds r2, r0, #0
    muls r2, r0, r2
    mov sl, r2
    movs r3, #9
    mov sb, r3
.L080BB1B6:
    ldr r1, .L080BB29C @ =0x02007018
    ldr r0, [r1, #0x14]
    mov r2, sb
    subs r0, r0, r2
    adds r3, r0, #0
    muls r3, r0, r3
    adds r0, r3, #0
    mov r1, sl
    subs r0, r1, r0
    lsls r0, r0, #8
    bl __divsi3
    mov r8, r0
    cmp r0, #0
    ble .L080BB274
    mov r0, sb
    asrs r1, r0, #0x1f
    ldr r2, [sp]
    ldr r3, [sp, #4]
    bl __muldi3
    ldr r2, [sp, #8]
    ldr r3, [sp, #0xc]
    adds r0, r0, r2
    adcs r1, r3
    lsls r3, r1, #0x18
    lsrs r2, r0, #8
    adds r6, r3, #0
    orrs r6, r2
    asrs r7, r1, #8
    movs r1, #0xff
    ands r1, r6
    adds r0, r1, #0
    adds r0, #0x40
    lsls r0, r0, #1
    ldr r3, .L080BB2A0 @ =0x080C5A48
    adds r0, r0, r3
    movs r2, #0
    ldrsh r0, [r0, r2]
    ldr r3, .L080BB2A4 @ =0x00000FFF
    adds r0, r0, r3
    adds r6, r0, #0
    asrs r7, r0, #0x1f
    lsls r1, r1, #1
    ldr r0, .L080BB2A0 @ =0x080C5A48
    adds r1, r1, r0
    movs r2, #0
    ldrsh r0, [r1, r2]
    adds r0, r0, r3
    str r0, [sp, #0x20]
    asrs r0, r0, #0x1f
    str r0, [sp, #0x24]
    adds r1, r7, #0
    adds r0, r6, #0
    ldr r2, [sp, #0x10]
    ldr r3, [sp, #0x14]
    bl __muldi3
    mov r4, r8
    asrs r5, r4, #0x1f
    adds r3, r5, #0
    adds r2, r4, #0
    bl __muldi3
    lsls r3, r1, #4
    lsrs r2, r0, #0x1c
    adds r6, r3, #0
    orrs r6, r2
    asrs r7, r1, #0x1c
    ldr r0, [sp, #0x20]
    ldr r1, [sp, #0x24]
    ldr r2, [sp, #0x18]
    ldr r3, [sp, #0x1c]
    bl __muldi3
    adds r3, r5, #0
    adds r2, r4, #0
    bl __muldi3
    lsls r3, r1, #4
    lsrs r2, r0, #0x1c
    orrs r3, r2
    str r3, [sp, #0x20]
    asrs r0, r1, #0x1c
    str r0, [sp, #0x24]
    ldr r1, .L080BB2A8 @ =0x020072B4
    ldr r0, [r1]
    add r0, sb
    strb r6, [r0]
    ldr r0, [r1]
    add r0, sb
    adds r0, #0xa0
    add r3, sp, #0x20
    ldrb r3, [r3]
    strb r3, [r0]
.L080BB274:
    movs r0, #2
    add sb, r0
    mov r1, sb
    cmp r1, #0x7f
    ble .L080BB1B6
.L080BB27E:
    bl SwapOpScanlineBufs
    ldr r0, .L080BB29C @ =0x02007018
    ldr r1, [r0]
    ldr r2, [r0, #8]
    adds r1, r1, r2
    str r1, [r0]
    add sp, #0x28
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB29C: .4byte 0x02007018
.L080BB2A0: .4byte gSinLut
.L080BB2A4: .4byte 0x00000FFF
.L080BB2A8: .4byte 0x020072B4
    func_end func_080BB0E0

    thumb_func_start func_080BB2AC
func_080BB2AC: @ 0x080BB2AC
    push {r4, lr}
    sub sp, #4
    ldr r0, .L080BB2FC @ =0x00100010
    str r0, [sp]
    ldr r4, .L080BB300 @ =0x02007300
    ldr r2, .L080BB304 @ =0x01000080
    mov r0, sp
    adds r1, r4, #0
    bl CpuFastSet
    ldr r0, .L080BB308 @ =0x02007500
    str r4, [r0]
    movs r1, #0x80
    lsls r1, r1, #1
    adds r4, r4, r1
    str r4, [r0, #4]
    ldr r0, .L080BB30C @ =0x02007508
    movs r4, #0
    str r4, [r0]
    bl InitOpScanlineBuf
    ldr r0, .L080BB310 @ =0x0200751C
    movs r1, #0xa0
    str r1, [r0]
    ldr r0, .L080BB314 @ =0x02007520
    str r1, [r0]
    ldr r1, .L080BB318 @ =0x02007018
    str r4, [r1, #0x18]
    movs r0, #0x50
    str r0, [r1, #0x14]
    movs r0, #0x80
    lsls r0, r0, #5
    str r0, [r1, #4]
    movs r0, #0x80
    lsls r0, r0, #3
    str r0, [r1, #8]
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB2FC: .4byte 0x00100010
.L080BB300: .4byte 0x02007300
.L080BB304: .4byte 0x01000080
.L080BB308: .4byte 0x02007500
.L080BB30C: .4byte 0x02007508
.L080BB310: .4byte 0x0200751C
.L080BB314: .4byte 0x02007520
.L080BB318: .4byte 0x02007018
    func_end func_080BB2AC

    thumb_func_start func_080BB31C
func_080BB31C: @ 0x080BB31C
    ldr r0, .L080BB328 @ =0x02007500
    ldr r2, [r0]
    ldr r1, [r0, #4]
    str r1, [r0]
    str r2, [r0, #4]
    bx lr
    .align 2, 0
.L080BB328: .4byte 0x02007500
    func_end func_080BB31C

    thumb_func_start func_080BB32C
func_080BB32C: @ 0x080BB32C
    push {lr}
    ldr r0, .L080BB34C @ =0x02007508
    ldr r0, [r0]
    lsls r0, r0, #3
    asrs r0, r0, #6
    movs r1, #0x80
    lsls r1, r1, #5
    adds r0, r0, r1
    ldr r1, .L080BB350 @ =0x02007500
    ldr r1, [r1]
    strh r0, [r1]
    bl func_080BB31C
    pop {r0}
    bx r0
    .align 2, 0
.L080BB34C: .4byte 0x02007508
.L080BB350: .4byte 0x02007500
    func_end func_080BB32C

    thumb_func_start func_080BB354
func_080BB354: @ 0x080BB354
    push {r4, r5, r6, lr}
    ldr r0, .L080BB4A4 @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    cmp r4, #0x9f
    bls .L080BB366
    movs r4, #0
.L080BB366:
    movs r1, #1
    adds r0, r4, #0
    ands r0, r1
    ldr r6, .L080BB4A8 @ =0x03001620
    cmp r0, #0
    beq .L080BB3EC
    ldr r0, [r6]
    ands r0, r1
    cmp r0, #0
    beq .L080BB38E
    ldr r2, .L080BB4AC @ =0x04000010
    ldr r0, .L080BB4B0 @ =0x020072B4
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r1, [r0]
    strh r1, [r2]
    ldr r1, .L080BB4B4 @ =0x04000012
    adds r0, #0xa0
    ldrb r0, [r0]
    strh r0, [r1]
.L080BB38E:
    ldr r5, [r6]
    movs r0, #2
    ands r0, r5
    adds r3, r5, #0
    cmp r0, #0
    beq .L080BB3AE
    ldr r2, .L080BB4B8 @ =0x04000014
    ldr r0, .L080BB4B0 @ =0x020072B4
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r1, [r0]
    strh r1, [r2]
    ldr r1, .L080BB4BC @ =0x04000016
    adds r0, #0xa0
    ldrb r0, [r0]
    strh r0, [r1]
.L080BB3AE:
    movs r0, #4
    ands r3, r0
    cmp r3, #0
    beq .L080BB3D0
    ldr r2, .L080BB4C0 @ =0x04000018
    ldr r0, .L080BB4B0 @ =0x020072B4
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r1, [r0]
    strh r1, [r2]
    adds r2, #2
    adds r0, #0xa0
    ldr r1, .L080BB4C4 @ =gDispIo
    ldrb r0, [r0]
    ldrh r1, [r1, #0x26]
    adds r0, r0, r1
    strh r0, [r2]
.L080BB3D0:
    movs r0, #8
    ands r5, r0
    cmp r5, #0
    beq .L080BB3EC
    ldr r2, .L080BB4C8 @ =0x0400001C
    ldr r0, .L080BB4B0 @ =0x020072B4
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r1, [r0]
    strh r1, [r2]
    ldr r1, .L080BB4CC @ =0x0400001E
    adds r0, #0xa0
    ldrb r0, [r0]
    strh r0, [r1]
.L080BB3EC:
    ldr r0, [r6]
    movs r1, #0xc0
    lsls r1, r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080BB462
    cmp r4, #0x83
    bne .L080BB410
    ldr r1, .L080BB4D0 @ =0x04000050
    movs r2, #0xf4
    lsls r2, r2, #4
    adds r0, r2, #0
    strh r0, [r1]
    adds r1, #2
    movs r3, #0x80
    lsls r3, r3, #5
    adds r0, r3, #0
    strh r0, [r1]
.L080BB410:
    cmp r4, #0x83
    bls .L080BB444
    cmp r4, #0x93
    bhi .L080BB430
    adds r1, r4, #0
    subs r1, #0x84
    ldr r0, .L080BB4D4 @ =0x020072BC
    ldr r0, [r0]
    muls r1, r0, r1
    asrs r1, r1, #4
    ldr r2, .L080BB4D8 @ =0x04000052
    movs r0, #0x10
    subs r0, r0, r1
    lsls r0, r0, #8
    adds r1, r1, r0
    strh r1, [r2]
.L080BB430:
    cmp r4, #0x94
    bne .L080BB444
    ldr r2, .L080BB4D8 @ =0x04000052
    ldr r0, .L080BB4D4 @ =0x020072BC
    ldr r1, [r0]
    movs r0, #0x10
    subs r0, r0, r1
    lsls r0, r0, #8
    adds r1, r1, r0
    strh r1, [r2]
.L080BB444:
    cmp r4, #0
    bne .L080BB462
    ldr r2, .L080BB4D0 @ =0x04000050
    ldr r1, .L080BB4DC @ =0x030028AC
    ldrh r0, [r1]
    strh r0, [r2]
    adds r2, #2
    ldrb r3, [r1, #9]
    lsls r0, r3, #8
    ldrb r3, [r1, #8]
    orrs r0, r3
    strh r0, [r2]
    adds r2, #2
    ldrb r0, [r1, #0xa]
    strh r0, [r2]
.L080BB462:
    ldr r0, [r6]
    movs r1, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L080BB47A
    ldr r0, .L080BB4BC @ =0x04000016
    movs r1, #1
    ands r1, r4
    lsrs r2, r4, #1
    adds r1, r1, r2
    rsbs r1, r1, #0
    strh r1, [r0]
.L080BB47A:
    ldr r0, [r6]
    movs r1, #0x60
    ands r0, r1
    cmp r0, #0
    beq .L080BB49E
    cmp r4, #0x9f
    bne .L080BB490
    ldr r1, .L080BB4D0 @ =0x04000050
    ldr r2, .L080BB4E0 @ =0x00000441
    adds r0, r2, #0
    strh r0, [r1]
.L080BB490:
    cmp r4, #1
    bne .L080BB49E
    ldr r1, .L080BB4D8 @ =0x04000052
    ldr r0, .L080BB4E4 @ =0x02007500
    ldr r0, [r0, #4]
    ldrh r0, [r0]
    strh r0, [r1]
.L080BB49E:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB4A4: .4byte 0x04000006
.L080BB4A8: .4byte 0x03001620
.L080BB4AC: .4byte 0x04000010
.L080BB4B0: .4byte 0x020072B4
.L080BB4B4: .4byte 0x04000012
.L080BB4B8: .4byte 0x04000014
.L080BB4BC: .4byte 0x04000016
.L080BB4C0: .4byte 0x04000018
.L080BB4C4: .4byte gDispIo
.L080BB4C8: .4byte 0x0400001C
.L080BB4CC: .4byte 0x0400001E
.L080BB4D0: .4byte 0x04000050
.L080BB4D4: .4byte 0x020072BC
.L080BB4D8: .4byte 0x04000052
.L080BB4DC: .4byte 0x030028AC
.L080BB4E0: .4byte 0x00000441
.L080BB4E4: .4byte 0x02007500
    func_end func_080BB354
