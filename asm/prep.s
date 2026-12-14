    .include "asm_prelude.inc"

    thumb_func_start func_0809D778
func_0809D778: @ 0x0809D778
    push {r4, lr}
    ldrb r3, [r1]
    str r3, [r0, #8]
    ldrb r4, [r1, #2]
    lsls r2, r4, #8
    ldrb r1, [r1, #1]
    orrs r2, r1
    str r2, [r0, #4]
    str r3, [r0, #0xc]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809D778

    thumb_func_start func_0809D790
func_0809D790: @ 0x0809D790
    ldr r2, [r0, #8]
    strb r2, [r1]
    ldr r0, [r0, #4]
    strb r0, [r1, #1]
    asrs r0, r0, #0x10
    strb r0, [r1, #2]
    bx lr
    func_end func_0809D790

    thumb_func_start func_0809D7A0
func_0809D7A0: @ 0x0809D7A0
    adds r2, r0, #0
    ldr r1, [r2, #0xc]
    movs r0, #0xd
    muls r0, r1, r0
    adds r0, #1
    movs r1, #0xff
    ands r0, r1
    str r0, [r2, #0xc]
    bx lr
    func_end func_0809D7A0

    thumb_func_start func_0809D7B4
func_0809D7B4: @ 0x0809D7B4
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    adds r7, r1, #0
    ldr r0, .L0809D7F0 @ =0x020143FC
    str r4, [r0]
    ldr r1, .L0809D7F4 @ =0x02014400
    movs r0, #1
    lsls r0, r4
    subs r0, #1
    str r0, [r1]
    ldr r6, .L0809D7F8 @ =0x02014404
    movs r0, #0x1e
    adds r1, r4, #0
    bl __divsi3
    adds r5, r0, #0
    str r5, [r6]
    movs r0, #0x1e
    adds r1, r4, #0
    bl __modsi3
    cmp r0, #0
    ble .L0809D7E6
    adds r0, r5, #1
    str r0, [r6]
.L0809D7E6:
    ldr r0, .L0809D7FC @ =0x02014408
    str r7, [r0]
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D7F0: .4byte 0x020143FC
.L0809D7F4: .4byte 0x02014400
.L0809D7F8: .4byte 0x02014404
.L0809D7FC: .4byte 0x02014408
    func_end func_0809D7B4

    thumb_func_start func_0809D800
func_0809D800: @ 0x0809D800
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    ldr r0, .L0809D828 @ =0x020143FC
    ldr r4, [r0]
    adds r0, r5, #0
    adds r1, r4, #0
    bl __divsi3
    adds r6, r0, #0
    adds r0, r5, #0
    adds r1, r4, #0
    bl __modsi3
    cmp r0, #0
    ble .L0809D820
    adds r6, #1
.L0809D820:
    adds r0, r6, #0
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L0809D828: .4byte 0x020143FC
    func_end func_0809D800

    thumb_func_start func_0809D82C
func_0809D82C: @ 0x0809D82C
    ldr r2, .L0809D840 @ =0x02014434
    ldr r1, [r2]
    movs r0, #0xd
    muls r0, r1, r0
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    str r0, [r2]
    bx lr
    .align 2, 0
.L0809D840: .4byte 0x02014434
    func_end func_0809D82C

    thumb_func_start func_0809D844
func_0809D844: @ 0x0809D844
    push {r4, r5, r6, lr}
    movs r4, #0
    ldr r1, .L0809D878 @ =0x02014404
    ldr r0, [r1]
    cmp r4, r0
    bge .L0809D870
    ldr r6, .L0809D87C @ =0x02014438
    adds r5, r1, #0
.L0809D854:
    ldr r0, [r5]
    adds r0, r4, r0
    lsls r1, r4, #1
    adds r0, r0, r1
    adds r0, r0, r6
    ldrb r3, [r0]
    adds r2, r4, r6
    ldrb r1, [r2]
    strb r1, [r0]
    strb r3, [r2]
    adds r4, #1
    ldr r0, [r5]
    cmp r4, r0
    blt .L0809D854
.L0809D870:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D878: .4byte 0x02014404
.L0809D87C: .4byte 0x02014438
    func_end func_0809D844

    thumb_func_start func_0809D880
func_0809D880: @ 0x0809D880
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    str r0, [sp]
    mov sl, r1
    mov r8, r2
    mov sb, r3
    bl func_0809D82C
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    add r8, r0
    movs r0, #1
    mov r1, sb
    lsls r0, r1
    subs r0, #1
    mov r1, r8
    ands r1, r0
    mov r8, r1
    movs r2, #0
    cmp r2, sb
    bge .L0809D900
.L0809D8B2:
    ldr r0, .L0809D910 @ =0x020143FC
    mov r1, sl
    ldr r6, [r1]
    ldr r4, [r0]
    adds r0, r6, #0
    adds r1, r4, #0
    str r2, [sp, #4]
    bl __divsi3
    ldr r1, [sp]
    adds r7, r1, r0
    movs r5, #1
    ldr r2, [sp, #4]
    lsls r5, r2
    mov r0, r8
    ands r5, r0
    asrs r5, r2
    adds r0, r6, #0
    adds r1, r4, #0
    bl __modsi3
    adds r1, r0, #0
    ldr r2, [sp, #4]
    cmp r1, #0
    bge .L0809D8E6
    adds r0, r1, #7
.L0809D8E6:
    asrs r0, r0, #3
    lsls r0, r0, #3
    subs r0, r1, r0
    lsls r5, r0
    ldrb r1, [r7]
    orrs r5, r1
    strb r5, [r7]
    adds r0, r6, #1
    mov r1, sl
    str r0, [r1]
    adds r2, #1
    cmp r2, sb
    blt .L0809D8B2
.L0809D900:
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D910: .4byte 0x020143FC
    func_end func_0809D880

    thumb_func_start func_0809D914
func_0809D914: @ 0x0809D914
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    str r0, [sp]
    mov r8, r1
    mov sb, r2
    movs r0, #0
    mov sl, r0
    movs r7, #0
    cmp sl, sb
    bge .L0809D978
.L0809D930:
    ldr r0, .L0809D9A0 @ =0x020143FC
    mov r1, r8
    ldr r6, [r1]
    ldr r4, [r0]
    adds r0, r6, #0
    adds r1, r4, #0
    bl __divsi3
    ldr r2, [sp]
    adds r0, r2, r0
    ldrb r5, [r0]
    adds r0, r6, #0
    adds r1, r4, #0
    bl __modsi3
    adds r1, r0, #0
    cmp r1, #0
    bge .L0809D956
    adds r0, r1, #7
.L0809D956:
    asrs r0, r0, #3
    lsls r0, r0, #3
    subs r0, r1, r0
    movs r1, #1
    lsls r1, r0
    ands r5, r1
    asrs r5, r0
    lsls r5, r7
    mov r0, sl
    orrs r0, r5
    mov sl, r0
    adds r0, r6, #1
    mov r1, r8
    str r0, [r1]
    adds r7, #1
    cmp r7, sb
    blt .L0809D930
.L0809D978:
    bl func_0809D82C
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    mov r2, sl
    subs r0, r2, r0
    movs r1, #1
    mov r2, sb
    lsls r1, r2
    subs r1, #1
    ands r0, r1
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .align 2, 0
.L0809D9A0: .4byte 0x020143FC
    func_end func_0809D914

    thumb_func_start func_0809D9A4
func_0809D9A4: @ 0x0809D9A4
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r3, r1, #0
    movs r2, #0
    movs r1, #0
    cmp r2, r3
    bge .L0809D9CA
.L0809D9B2:
    adds r0, r4, r1
    ldrb r6, [r0]
    adds r5, r6, #0
    muls r5, r6, r5
    adds r0, r5, #0
    adds r1, #1
    muls r0, r1, r0
    adds r0, r2, r0
    lsls r0, r0, #0x10
    lsrs r2, r0, #0x10
    cmp r1, r3
    blt .L0809D9B2
.L0809D9CA:
    lsrs r0, r2, #8
    adds r0, r2, r0
    asrs r1, r2, #0x10
    adds r0, r0, r1
    ldr r2, .L0809D9E0 @ =0x000003FF
    adds r1, r2, #0
    ands r0, r1
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L0809D9E0: .4byte 0x000003FF
    func_end func_0809D9A4

    thumb_func_start func_0809D9E4
func_0809D9E4: @ 0x0809D9E4
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    movs r6, #0
    ldr r0, .L0809DA1C @ =0x02014404
    ldr r0, [r0]
    ldr r5, .L0809DA20 @ =0x02014438
    adds r0, r0, r5
    ldr r4, .L0809DA24 @ =0x020144D8
    ldrh r1, [r4, #6]
    bl func_0809D9A4
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    mov sb, r0
    adds r7, r5, #0
    mov r8, r4
.L0809DA08:
    adds r0, r6, #0
    movs r1, #3
    bl __modsi3
    adds r5, r0, #0
    cmp r5, #0
    bne .L0809DA28
    mov r0, r8
    ldrh r4, [r0]
    b .L0809DA40
    .align 2, 0
.L0809DA1C: .4byte 0x02014404
.L0809DA20: .4byte 0x02014438
.L0809DA24: .4byte 0x020144D8
.L0809DA28:
    cmp r5, #1
    bne .L0809DA3C
    mov r0, r8
    ldrh r4, [r0, #2]
    adds r0, r6, #0
    movs r1, #3
    bl __divsi3
    adds r1, r5, #0
    b .L0809DA4A
.L0809DA3C:
    mov r0, r8
    ldrh r4, [r0, #4]
.L0809DA40:
    adds r0, r6, #0
    movs r1, #3
    bl __divsi3
    movs r1, #1
.L0809DA4A:
    lsls r1, r0
    ands r4, r1
    asrs r4, r0
    ldr r5, .L0809DAA8 @ =0x020143FC
    ldr r1, [r5]
    adds r0, r6, #0
    bl __modsi3
    lsls r4, r0
    ldrb r0, [r7]
    orrs r4, r0
    strb r4, [r7]
    adds r6, #1
    ldr r1, [r5]
    adds r0, r6, #0
    bl __modsi3
    cmp r0, #0
    bne .L0809DA72
    adds r7, #1
.L0809DA72:
    cmp r6, #0x1e
    bne .L0809DA08
    movs r2, #0
    ldr r3, .L0809DAAC @ =0x02014404
    ldr r0, [r3]
    cmp r2, r0
    bge .L0809DA98
    ldr r5, .L0809DAB0 @ =0x02014438
    ldr r4, .L0809DAB4 @ =0x02014400
.L0809DA84:
    adds r0, r2, r5
    ldrb r1, [r0]
    add r1, sb
    ldrb r6, [r4]
    ands r1, r6
    strb r1, [r0]
    adds r2, #1
    ldr r0, [r3]
    cmp r2, r0
    blt .L0809DA84
.L0809DA98:
    bl func_0809D844
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809DAA8: .4byte 0x020143FC
.L0809DAAC: .4byte 0x02014404
.L0809DAB0: .4byte 0x02014438
.L0809DAB4: .4byte 0x02014400
    func_end func_0809D9E4

    thumb_func_start func_0809DAB8
func_0809DAB8: @ 0x0809DAB8
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    movs r0, #0
    mov sl, r0
    movs r7, #0
    bl func_0809D844
    ldr r4, .L0809DB50 @ =0x02014404
    ldr r0, [r4]
    ldr r5, .L0809DB54 @ =0x02014438
    adds r0, r0, r5
    ldr r1, .L0809DB58 @ =0x020144D8
    ldrh r1, [r1, #6]
    bl func_0809D9A4
    lsls r0, r0, #0x10
    lsrs r3, r0, #0x10
    movs r2, #0
    ldr r0, [r4]
    cmp sl, r0
    bge .L0809DB02
    mov r8, r5
    ldr r5, .L0809DB5C @ =0x02014400
.L0809DAEC:
    mov r1, r8
    adds r0, r2, r1
    ldrb r6, [r0]
    subs r1, r6, r3
    ldrb r6, [r5]
    ands r1, r6
    strb r1, [r0]
    adds r2, #1
    ldr r0, [r4]
    cmp r2, r0
    blt .L0809DAEC
.L0809DB02:
    ldr r0, .L0809DB58 @ =0x020144D8
    movs r1, #0
    strh r1, [r0]
    strh r1, [r0, #2]
    strh r1, [r0, #4]
    ldr r1, .L0809DB54 @ =0x02014438
    ldr r2, .L0809DB60 @ =0x020143FC
    mov sb, r2
    mov r8, r0
    mov r0, sl
    adds r6, r0, r1
.L0809DB18:
    adds r0, r7, #0
    movs r1, #3
    bl __modsi3
    adds r5, r0, #0
    cmp r5, #0
    bne .L0809DB64
    ldrb r4, [r6]
    mov r2, sb
    ldr r1, [r2]
    adds r0, r7, #0
    bl __modsi3
    asrs r4, r0
    movs r0, #1
    ands r4, r0
    adds r0, r7, #0
    movs r1, #3
    bl __divsi3
    lsls r4, r0
    mov r0, r8
    ldrh r0, [r0]
    orrs r4, r0
    mov r1, r8
    strh r4, [r1]
    b .L0809DBB4
    .align 2, 0
.L0809DB50: .4byte 0x02014404
.L0809DB54: .4byte 0x02014438
.L0809DB58: .4byte 0x020144D8
.L0809DB5C: .4byte 0x02014400
.L0809DB60: .4byte 0x020143FC
.L0809DB64:
    cmp r5, #1
    bne .L0809DB8E
    ldrb r4, [r6]
    mov r2, sb
    ldr r1, [r2]
    adds r0, r7, #0
    bl __modsi3
    asrs r4, r0
    ands r4, r5
    adds r0, r7, #0
    movs r1, #3
    bl __divsi3
    lsls r4, r0
    mov r0, r8
    ldrh r0, [r0, #2]
    orrs r4, r0
    mov r1, r8
    strh r4, [r1, #2]
    b .L0809DBB4
.L0809DB8E:
    ldrb r4, [r6]
    mov r2, sb
    ldr r1, [r2]
    adds r0, r7, #0
    bl __modsi3
    asrs r4, r0
    movs r0, #1
    ands r4, r0
    adds r0, r7, #0
    movs r1, #3
    bl __divsi3
    lsls r4, r0
    mov r0, r8
    ldrh r0, [r0, #4]
    orrs r4, r0
    mov r1, r8
    strh r4, [r1, #4]
.L0809DBB4:
    adds r7, #1
    mov r2, sb
    ldr r1, [r2]
    adds r0, r7, #0
    bl __modsi3
    cmp r0, #0
    bne .L0809DBC6
    adds r6, #1
.L0809DBC6:
    cmp r7, #0x1e
    bne .L0809DB18
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809DAB8

    thumb_func_start func_0809DBD8
func_0809DBD8: @ 0x0809DBD8
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r3, r0, #0
    movs r0, #0
    str r0, [sp]
    ldr r6, .L0809DC90 @ =0x02014438
    ldr r5, .L0809DC94 @ =0x02014404
    adds r2, r6, #0
    movs r1, #0
    adds r0, r6, #0
    adds r0, #0x9f
.L0809DBEE:
    strb r1, [r0]
    subs r0, #1
    cmp r0, r2
    bge .L0809DBEE
    ldr r1, [r5]
    adds r1, r1, r6
    mov r0, sp
    bl _call_via_r3
    ldr r0, [sp]
    bl func_0809D800
    ldr r4, .L0809DC98 @ =0x020144D8
    strh r0, [r4, #6]
    ldr r0, [r5]
    adds r0, r0, r6
    ldrh r1, [r4, #6]
    bl func_0809D9A4
    strh r0, [r4, #2]
    bl GetGameTime
    lsrs r0, r0, #3
    ldrh r1, [r4, #2]
    adds r0, r1, r0
    ldr r5, .L0809DC9C @ =0x000003FF
    ands r0, r5
    strh r0, [r4]
    ldr r1, .L0809DCA0 @ =0x02014434
    ldrh r0, [r4]
    str r0, [r1]
    bl func_0809D82C
    ldrh r1, [r4, #2]
    adds r0, r0, r1
    ands r0, r5
    strh r0, [r4, #2]
    movs r5, #0
    ldrh r4, [r4, #6]
    cmp r5, r4
    bge .L0809DC64
    adds r4, r6, #0
.L0809DC42:
    bl func_0809D82C
    ldr r1, .L0809DC94 @ =0x02014404
    ldr r2, [r1]
    adds r2, r5, r2
    adds r2, r2, r4
    ldrb r1, [r2]
    adds r0, r1, r0
    ldr r1, .L0809DCA4 @ =0x02014400
    ldrb r1, [r1]
    ands r0, r1
    strb r0, [r2]
    adds r5, #1
    ldr r0, .L0809DC98 @ =0x020144D8
    ldrh r0, [r0, #6]
    cmp r5, r0
    blt .L0809DC42
.L0809DC64:
    ldr r0, .L0809DC94 @ =0x02014404
    ldr r0, [r0]
    ldr r1, .L0809DC90 @ =0x02014438
    adds r0, r0, r1
    ldr r5, .L0809DC98 @ =0x020144D8
    ldrh r1, [r5, #6]
    bl func_0809D9A4
    adds r4, r0, #0
    bl func_0809D82C
    adds r4, r4, r0
    ldr r1, .L0809DC9C @ =0x000003FF
    adds r0, r1, #0
    ands r4, r0
    strh r4, [r5, #4]
    bl func_0809D9E4
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809DC90: .4byte 0x02014438
.L0809DC94: .4byte 0x02014404
.L0809DC98: .4byte 0x020144D8
.L0809DC9C: .4byte 0x000003FF
.L0809DCA0: .4byte 0x02014434
.L0809DCA4: .4byte 0x02014400
    func_end func_0809DBD8

    thumb_func_start func_0809DCA8
func_0809DCA8: @ 0x0809DCA8
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #8
    mov sb, r0
    movs r0, #0
    str r0, [sp, #4]
    bl func_0809DAB8
    ldr r1, .L0809DD54 @ =0x02014434
    ldr r4, .L0809DD58 @ =0x020144D8
    ldrh r0, [r4]
    str r0, [r1]
    ldr r0, .L0809DD5C @ =0x02014404
    ldr r0, [r0]
    ldr r7, .L0809DD60 @ =0x02014438
    adds r0, r0, r7
    ldrh r1, [r4, #6]
    bl func_0809D9A4
    lsls r0, r0, #0x10
    lsrs r6, r0, #0x10
    bl func_0809D82C
    mov r1, sp
    strh r0, [r1]
    movs r5, #0
    add r0, sp, #4
    mov r8, r0
    ldrh r4, [r4, #6]
    cmp r5, r4
    bge .L0809DD0E
    adds r4, r7, #0
.L0809DCEC:
    bl func_0809D82C
    ldr r1, .L0809DD5C @ =0x02014404
    ldr r2, [r1]
    adds r2, r5, r2
    adds r2, r2, r4
    ldrb r1, [r2]
    subs r0, r1, r0
    ldr r1, .L0809DD64 @ =0x02014400
    ldrb r1, [r1]
    ands r0, r1
    strb r0, [r2]
    adds r5, #1
    ldr r0, .L0809DD58 @ =0x020144D8
    ldrh r0, [r0, #6]
    cmp r5, r0
    blt .L0809DCEC
.L0809DD0E:
    bl func_0809D82C
    mov r1, sp
    strh r0, [r1, #2]
    ldr r5, .L0809DD5C @ =0x02014404
    ldr r1, [r5]
    ldr r4, .L0809DD60 @ =0x02014438
    adds r1, r1, r4
    mov r0, r8
    bl _call_via_r9
    ldr r0, [r5]
    adds r0, r0, r4
    ldr r4, .L0809DD58 @ =0x020144D8
    ldrh r1, [r4, #6]
    bl func_0809D9A4
    mov r1, sp
    ldrh r1, [r1]
    adds r0, r1, r0
    ldr r1, .L0809DD68 @ =0x000003FF
    adds r2, r1, #0
    ands r0, r2
    mov r1, sp
    ldrh r1, [r1, #2]
    adds r6, r6, r1
    ands r6, r2
    ldrh r1, [r4, #2]
    cmp r1, r0
    bne .L0809DD50
    ldrh r4, [r4, #4]
    cmp r4, r6
    beq .L0809DD6C
.L0809DD50:
    movs r0, #0
    b .L0809DD6E
    .align 2, 0
.L0809DD54: .4byte 0x02014434
.L0809DD58: .4byte 0x020144D8
.L0809DD5C: .4byte 0x02014404
.L0809DD60: .4byte 0x02014438
.L0809DD64: .4byte 0x02014400
.L0809DD68: .4byte 0x000003FF
.L0809DD6C:
    movs r0, #1
.L0809DD6E:
    add sp, #8
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809DCA8

    thumb_func_start func_0809DD7C
func_0809DD7C: @ 0x0809DD7C
    adds r3, r0, #0
    movs r2, #0
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    beq .L0809DDA2
    ldrh r3, [r3]
.L0809DD8A:
    ldrh r0, [r1]
    cmp r0, r3
    bne .L0809DD96
    lsls r0, r2, #0x10
    lsrs r0, r0, #0x10
    b .L0809DDA4
.L0809DD96:
    adds r1, #2
    adds r2, #1
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    bne .L0809DD8A
.L0809DDA2:
    ldr r0, .L0809DDA8 @ =0x0000FFFF
.L0809DDA4:
    bx lr
    .align 2, 0
.L0809DDA8: .4byte 0x0000FFFF
    func_end func_0809DD7C

    thumb_func_start func_0809DDAC
func_0809DDAC: @ 0x0809DDAC
    push {r4, r5, r6, lr}
    adds r2, r0, #0
    adds r6, r1, #0
    movs r5, #0
    movs r0, #0
    ldrsb r0, [r2, r0]
    cmp r0, #0
    beq .L0809DDD8
    adds r4, r2, #0
.L0809DDBE:
    adds r0, r4, #0
    adds r1, r6, #0
    bl func_0809DD7C
    ldr r1, .L0809DDE0 @ =0x02014438
    adds r1, r5, r1
    strb r0, [r1]
    adds r4, #2
    adds r5, #1
    movs r0, #0
    ldrsb r0, [r4, r0]
    cmp r0, #0
    bne .L0809DDBE
.L0809DDD8:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809DDE0: .4byte 0x02014438
    func_end func_0809DDAC

    thumb_func_start func_0809DDE4
func_0809DDE4: @ 0x0809DDE4
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    adds r5, r1, #0
    ldr r1, .L0809DECC @ =0x02014434
    ldr r0, .L0809DED0 @ =0x02014408
    ldr r0, [r0]
    str r0, [r1]
    ldr r4, .L0809DED4 @ =0x020144E0
    ldrb r2, [r4]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #2
    bl func_0809D880
    ldrb r2, [r4, #1]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #1
    bl func_0809D880
    ldrb r2, [r4, #2]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #1
    bl func_0809D880
    ldrb r2, [r4, #0xa]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #8
    bl func_0809D880
    bl GetGameTime
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #5
    bl func_0809D880
    ldrb r2, [r4, #3]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #3
    bl func_0809D880
    ldrb r2, [r4, #4]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #3
    bl func_0809D880
    ldrb r2, [r4, #5]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #3
    bl func_0809D880
    ldrb r2, [r4, #6]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #3
    bl func_0809D880
    ldrb r2, [r4, #7]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #3
    bl func_0809D880
    ldrb r2, [r4, #9]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #8
    bl func_0809D880
    ldrb r2, [r4, #8]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #6
    bl func_0809D880
    ldrh r2, [r4, #0xc]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #0xa
    bl func_0809D880
    ldrb r2, [r4, #0xe]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #6
    bl func_0809D880
    ldrb r2, [r4, #0xf]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #6
    bl func_0809D880
    ldrb r2, [r4, #0xb]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #8
    bl func_0809D880
    ldr r2, [r4, #0x10]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r3, #0x18
    bl func_0809D880
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809DECC: .4byte 0x02014434
.L0809DED0: .4byte 0x02014408
.L0809DED4: .4byte 0x020144E0
    func_end func_0809DDE4

    thumb_func_start func_0809DED8
func_0809DED8: @ 0x0809DED8
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    adds r4, r1, #0
    ldr r1, .L0809DFB8 @ =0x02014434
    ldr r0, .L0809DFBC @ =0x02014408
    ldr r0, [r0]
    str r0, [r1]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #2
    bl func_0809D914
    ldr r5, .L0809DFC0 @ =0x020144E0
    strb r0, [r5]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #1
    bl func_0809D914
    strb r0, [r5, #1]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #1
    bl func_0809D914
    strb r0, [r5, #2]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #8
    bl func_0809D914
    strb r0, [r5, #0xa]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #5
    bl func_0809D914
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #3
    bl func_0809D914
    strb r0, [r5, #3]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #3
    bl func_0809D914
    strb r0, [r5, #4]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #3
    bl func_0809D914
    strb r0, [r5, #5]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #3
    bl func_0809D914
    strb r0, [r5, #6]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #3
    bl func_0809D914
    strb r0, [r5, #7]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #8
    bl func_0809D914
    strb r0, [r5, #9]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #6
    bl func_0809D914
    strb r0, [r5, #8]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #0xa
    bl func_0809D914
    strh r0, [r5, #0xc]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #6
    bl func_0809D914
    strb r0, [r5, #0xe]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #6
    bl func_0809D914
    strb r0, [r5, #0xf]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #8
    bl func_0809D914
    strb r0, [r5, #0xb]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #0x18
    bl func_0809D914
    str r0, [r5, #0x10]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809DFB8: .4byte 0x02014434
.L0809DFBC: .4byte 0x02014408
.L0809DFC0: .4byte 0x020144E0
    func_end func_0809DED8

    thumb_func_start func_0809DFC4
func_0809DFC4: @ 0x0809DFC4
    push {r4, r5, r6, lr}
    sub sp, #0x1c
    adds r5, r0, #0
    adds r6, r1, #0
    add r0, sp, #0x18
    movs r1, #0
    strh r1, [r0]
    ldr r4, .L0809E07C @ =0x020144E0
    ldr r2, .L0809E080 @ =0x0100000A
    adds r1, r4, #0
    bl CpuSet
    mov r0, sp
    adds r1, r5, #0
    adds r2, r6, #0
    bl func_0809F224
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809E088
    strb r5, [r4]
    strb r6, [r4, #2]
    mov r0, sp
    ldrb r0, [r0]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x1d
    strb r0, [r4, #3]
    mov r0, sp
    ldrh r0, [r0]
    lsls r0, r0, #0x16
    lsrs r0, r0, #0x1d
    strb r0, [r4, #4]
    mov r0, sp
    ldrb r1, [r0, #1]
    lsls r0, r1, #0x1b
    lsrs r0, r0, #0x1d
    strb r0, [r4, #5]
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x1d
    strb r1, [r4, #6]
    strb r1, [r4, #7]
    mov r0, sp
    ldrh r0, [r0, #2]
    lsrs r0, r0, #7
    strb r0, [r4, #9]
    mov r0, sp
    ldrh r0, [r0, #0xa]
    lsls r0, r0, #0x15
    lsrs r0, r0, #0x1a
    strb r0, [r4, #8]
    mov r0, sp
    ldrb r0, [r0, #2]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x1f
    strb r0, [r4, #1]
    ldr r0, [sp, #4]
    lsls r0, r0, #0xf
    lsrs r0, r0, #0x16
    strh r0, [r4, #0xc]
    mov r0, sp
    ldrb r0, [r0, #6]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x1a
    strb r0, [r4, #0xe]
    mov r0, sp
    ldrh r0, [r0, #6]
    lsls r0, r0, #0x13
    lsrs r0, r0, #0x1a
    strb r0, [r4, #0xf]
    mov r0, sp
    ldrb r0, [r0, #7]
    lsrs r2, r0, #5
    ldr r0, [sp, #8]
    ldr r1, .L0809E084 @ =0x001FFFFF
    ands r0, r1
    lsls r0, r0, #3
    orrs r0, r2
    str r0, [r4, #0x10]
    mov r0, sp
    ldrb r0, [r0, #0x17]
    strb r0, [r4, #0xa]
    mov r2, sp
    ldrb r1, [r2, #3]
    lsrs r1, r1, #7
    movs r0, #0x7f
    ldrb r2, [r2, #4]
    ands r0, r2
    lsls r0, r0, #1
    orrs r0, r1
    strb r0, [r4, #0xb]
    movs r0, #1
    b .L0809E08A
    .align 2, 0
.L0809E07C: .4byte 0x020144E0
.L0809E080: .4byte 0x0100000A
.L0809E084: .4byte 0x001FFFFF
.L0809E088:
    movs r0, #0
.L0809E08A:
    add sp, #0x1c
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_0809DFC4

    thumb_func_start func_0809E094
func_0809E094: @ 0x0809E094
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x18
    mov sb, r0
    str r1, [sp, #0xc]
    add r1, sp, #8
    movs r0, #0
    strb r0, [r1, #1]
    movs r0, #4
    bl EnableBgSync
    movs r0, #0
    str r0, [sp, #0x10]
    add r1, sp, #8
    mov sl, r1
    movs r0, #0xe0
    lsls r0, r0, #1
    mov r8, r0
    movs r1, #0
    str r1, [sp, #0x14]
    movs r6, #0
.L0809E0C4:
    mov r1, sb
    adds r0, r1, r6
    bl ClearText
    movs r5, #2
    bl InitTalkTextFont
    movs r4, #0
    ldr r7, [sp, #0x14]
.L0809E0D6:
    adds r2, r7, r4
    ldr r1, .L0809E14C @ =0x020144D8
    ldr r0, .L0809E150 @ =0x02014404
    ldr r0, [r0]
    ldrh r1, [r1, #6]
    adds r0, r1, r0
    cmp r2, r0
    beq .L0809E13A
    ldr r0, .L0809E154 @ =0x02014438
    adds r0, r2, r0
    ldrb r0, [r0]
    ldr r1, [sp, #0xc]
    adds r0, r0, r1
    ldrb r0, [r0]
    mov r1, sl
    strb r0, [r1]
    movs r0, #0
    str r0, [sp]
    add r1, sp, #8
    str r1, [sp, #4]
    mov r1, sb
    adds r0, r1, r6
    ldr r1, .L0809E158 @ =0x02023C68
    add r1, r8
    movs r2, #1
    adds r3, r5, #0
    bl PutDrawText
    adds r5, #0xb
    adds r4, #1
    adds r0, r4, #0
    movs r1, #5
    bl __modsi3
    cmp r0, #0
    bne .L0809E120
    adds r5, #0xb
.L0809E120:
    cmp r4, #0xd
    ble .L0809E0D6
    movs r0, #0xc0
    add r8, r0
    ldr r1, [sp, #0x14]
    adds r1, #0xe
    str r1, [sp, #0x14]
    adds r6, #8
    ldr r0, [sp, #0x10]
    adds r0, #1
    str r0, [sp, #0x10]
    cmp r0, #2
    ble .L0809E0C4
.L0809E13A:
    add sp, #0x18
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809E14C: .4byte 0x020144D8
.L0809E150: .4byte 0x02014404
.L0809E154: .4byte 0x02014438
.L0809E158: .4byte 0x02023C68
    func_end func_0809E094

    thumb_func_start func_0809E15C
func_0809E15C: @ 0x0809E15C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r6, r0, #0
    lsls r4, r6, #6
    ldr r7, .L0809E254 @ =0x02023C64
    adds r0, r4, r7
    ldr r5, .L0809E258 @ =0x020144E0
    ldrb r2, [r5]
    movs r1, #2
    bl PutNumberOrBlank
    adds r0, r7, #6
    mov r8, r0
    adds r0, r4, r0
    ldrb r2, [r5, #2]
    movs r1, #2
    bl PutNumberOrBlank
    movs r1, #0x14
    adds r1, r1, r7
    mov sl, r1
    adds r0, r4, r1
    ldrb r2, [r5, #0xb]
    movs r1, #2
    bl PutNumberOrBlank
    movs r0, #0x1e
    adds r0, r0, r7
    mov sb, r0
    add r4, sb
    ldrb r2, [r5, #0xa]
    adds r0, r4, #0
    movs r1, #2
    bl PutNumberOrBlank
    adds r4, r6, #2
    lsls r4, r4, #6
    adds r0, r4, r7
    ldrb r2, [r5, #3]
    movs r1, #2
    bl PutNumberOrBlank
    add r8, r4
    ldrb r2, [r5, #4]
    mov r0, r8
    movs r1, #2
    bl PutNumberOrBlank
    movs r1, #0xc
    adds r1, r1, r7
    mov r8, r1
    adds r0, r4, r1
    ldrb r2, [r5, #5]
    movs r1, #2
    bl PutNumberOrBlank
    adds r0, r7, #0
    adds r0, #0x12
    adds r0, r4, r0
    ldrb r2, [r5, #6]
    movs r1, #2
    bl PutNumberOrBlank
    adds r0, r7, #0
    adds r0, #0x18
    adds r0, r4, r0
    ldrb r2, [r5, #7]
    movs r1, #2
    bl PutNumberOrBlank
    add sb, r4
    ldrb r2, [r5, #9]
    mov r0, sb
    movs r1, #2
    bl PutNumberOrBlank
    adds r0, r7, #0
    adds r0, #0x24
    adds r4, r4, r0
    ldrb r2, [r5, #8]
    adds r0, r4, #0
    movs r1, #2
    bl PutNumberOrBlank
    adds r6, #4
    lsls r6, r6, #6
    add r8, r6
    ldr r2, [r5, #0x10]
    mov r0, r8
    movs r1, #2
    bl PutNumber
    add sl, r6
    ldrh r2, [r5, #0xc]
    mov r0, sl
    movs r1, #2
    bl PutNumber
    adds r0, r7, #0
    adds r0, #0x1a
    adds r0, r6, r0
    ldrb r2, [r5, #0xe]
    movs r1, #2
    bl PutNumber
    adds r0, r7, #0
    adds r0, #0x20
    adds r6, r6, r0
    ldrb r2, [r5, #0xf]
    adds r0, r6, #0
    movs r1, #2
    bl PutNumber
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809E254: .4byte 0x02023C64
.L0809E258: .4byte 0x020144E0
    func_end func_0809E15C

    thumb_func_start func_0809E25C
func_0809E25C: @ 0x0809E25C
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r0, #0
    bl InitBgs
    bl ResetTextFont
    bl ResetText
    ldr r4, .L0809E354 @ =gDispIo
    movs r2, #1
    ldrb r0, [r4, #1]
    orrs r0, r2
    movs r3, #2
    orrs r0, r3
    movs r1, #4
    orrs r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x11
    rsbs r1, r1, #0
    ands r0, r1
    strb r0, [r4, #1]
    adds r1, #0xd
    adds r0, r1, #0
    ldrb r5, [r4, #0xc]
    ands r0, r5
    orrs r0, r2
    strb r0, [r4, #0xc]
    adds r0, r1, #0
    ldrb r2, [r4, #0x10]
    ands r0, r2
    orrs r0, r3
    strb r0, [r4, #0x10]
    ldrb r5, [r4, #0x14]
    ands r1, r5
    strb r1, [r4, #0x14]
    movs r0, #3
    ldrb r1, [r4, #0x18]
    orrs r0, r1
    strb r0, [r4, #0x18]
    bl UnpackUiWindowFrameGraphics
    bl EnablePalSync
    ldr r0, .L0809E358 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L0809E35C @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L0809E360 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L0809E364 @ =gBg3Tm
    movs r1, #0
    bl TmFill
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
    movs r0, #3
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r2, [r4, #1]
    ands r0, r2
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r4, #1]
    movs r0, #2
    str r0, [sp]
    movs r1, #6
    movs r2, #0x1a
    movs r3, #7
    bl DrawUiFrame2
    movs r0, #0xf
    bl EnableBgSync
    ldr r5, .L0809E368 @ =0x0201440C
    movs r4, #2
.L0809E32C:
    adds r0, r5, #0
    movs r1, #0x1b
    bl InitText
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L0809E32C
    ldr r0, [r6, #0x30]
    ldr r1, [r6, #0x34]
    bl func_0809DFC4
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809E36C
    adds r0, r6, #0
    movs r1, #0x63
    bl Proc_Goto
    b .L0809E38E
    .align 2, 0
.L0809E354: .4byte gDispIo
.L0809E358: .4byte gBg0Tm
.L0809E35C: .4byte gBg1Tm
.L0809E360: .4byte gBg2Tm
.L0809E364: .4byte gBg3Tm
.L0809E368: .4byte 0x0201440C
.L0809E36C:
    movs r0, #5
    movs r1, #0x11
    bl func_0809D7B4
    ldr r0, .L0809E398 @ =func_0809DDE4
    bl func_0809DBD8
    ldr r0, .L0809E39C @ =0x0201440C
    ldr r1, .L0809E3A0 @ =0x08CC5ACC
    bl func_0809E094
    movs r0, #0
    movs r1, #0
    movs r2, #0xa
    bl StartMuralBackgroundAlt
    str r0, [r6, #0x2c]
.L0809E38E:
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809E398: .4byte func_0809DDE4
.L0809E39C: .4byte 0x0201440C
.L0809E3A0: .4byte 0x08CC5ACC
    func_end func_0809E25C

    thumb_func_start func_0809E3A4
func_0809E3A4: @ 0x0809E3A4
    bx lr
    func_end func_0809E3A4

    thumb_func_start func_0809E3A8
func_0809E3A8: @ 0x0809E3A8
    push {lr}
    ldr r0, [r0, #0x2c]
    bl Proc_End
    ldr r2, .L0809E3D4 @ =gDispIo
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
.L0809E3D4: .4byte gDispIo
    func_end func_0809E3A8

    thumb_func_start func_0809E3D8
func_0809E3D8: @ 0x0809E3D8
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r1, r2, #0
    ldr r0, .L0809E3F0 @ =0x08CC5AF0
    bl Proc_StartBlocking
    str r4, [r0, #0x30]
    str r5, [r0, #0x34]
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L0809E3F0: .4byte 0x08CC5AF0
    func_end func_0809E3D8

    thumb_func_start func_0809E3F4
func_0809E3F4: @ 0x0809E3F4
    ldr r0, .L0809E3FC @ =0x0203E790
    movs r1, #0
    strb r1, [r0]
    bx lr
    .align 2, 0
.L0809E3FC: .4byte 0x0203E790
    func_end func_0809E3F4

    thumb_func_start func_0809E400
func_0809E400: @ 0x0809E400
    bx lr
    func_end func_0809E400
