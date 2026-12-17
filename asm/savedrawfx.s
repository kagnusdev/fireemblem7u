    .include "asm_prelude.inc"

    thumb_func_start func_080A5CF8
func_080A5CF8: @ 0x080A5CF8
    adds r2, r0, #0
    adds r1, r2, #0
    adds r1, #0x31
    movs r0, #0
    strb r0, [r1]
    movs r1, #0
    strh r0, [r2, #0x2a]
    adds r0, r2, #0
    adds r0, #0x2d
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #2
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #2
    strb r1, [r0]
    subs r0, #9
    strb r1, [r0]
    bx lr
    func_end func_080A5CF8

    thumb_func_start func_080A5D2C
func_080A5D2C: @ 0x080A5D2C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    adds r7, r0, #0
    ldr r1, .L080A5DA4 @ =0x08418DA0
    add r0, sp, #4
    movs r2, #8
    bl memcpy
    ldrh r0, [r7, #0x2a]
    adds r0, #1
    strh r0, [r7, #0x2a]
    adds r2, r7, #0
    adds r2, #0x2c
    ldrb r0, [r2]
    cmp r0, #3
    bhi .L080A5D58
    adds r0, #1
    strb r0, [r2]
.L080A5D58:
    adds r0, r7, #0
    adds r0, #0x31
    ldrb r1, [r0]
    mov sl, r0
    cmp r1, #0
    beq .L080A5E34
    adds r1, r7, #0
    adds r1, #0x2f
    ldrb r0, [r1]
    mov r8, r0
    adds r0, r7, #0
    adds r0, #0x2d
    ldrb r3, [r0]
    mov sb, r1
    mov ip, r0
    adds r4, r7, #0
    adds r4, #0x30
    adds r5, r7, #0
    adds r5, #0x2e
    ldrb r2, [r2]
    cmp r2, #3
    bhi .L080A5D92
    ldrb r0, [r4]
    add r0, r8
    lsrs r0, r0, #1
    mov r8, r0
    ldrb r1, [r5]
    adds r0, r1, r3
    lsrs r3, r0, #1
.L080A5D92:
    adds r0, r7, #0
    adds r0, #0x35
    ldrb r1, [r0]
    adds r2, r0, #0
    cmp r1, #0
    bne .L080A5DA8
    adds r0, r3, #0
    adds r0, #0x86
    b .L080A5DAC
    .align 2, 0
.L080A5DA4: .4byte 0x08418DA0
.L080A5DA8:
    adds r0, r3, #0
    adds r0, #0xb0
.L080A5DAC:
    lsls r0, r0, #0x18
    lsrs r6, r0, #0x18
    mov r1, sb
    ldrb r0, [r1]
    strb r0, [r4]
    mov r1, ip
    ldrb r0, [r1]
    strb r0, [r5]
    ldrb r0, [r2]
    cmp r0, #0
    bne .L080A5E08
    ldrh r2, [r7, #0x2a]
    lsrs r0, r2, #3
    movs r5, #7
    ands r0, r5
    add r0, sp
    adds r0, #4
    ldrb r2, [r0]
    add r2, r8
    ldr r0, .L080A5E04 @ =0x08CE41AC
    mov sb, r0
    movs r4, #0x80
    lsls r4, r4, #5
    str r4, [sp]
    movs r0, #4
    adds r1, r3, #0
    mov r3, sb
    bl PutSpriteExt
    orrs r6, r4
    ldrh r1, [r7, #0x2a]
    lsrs r0, r1, #3
    ands r0, r5
    add r0, sp
    adds r0, #4
    ldrb r2, [r0]
    add r2, r8
    str r4, [sp]
    movs r0, #4
    adds r1, r6, #0
    mov r3, sb
    bl PutSpriteExt
    b .L080A5E28
    .align 2, 0
.L080A5E04: .4byte 0x08CE41AC
.L080A5E08:
    ldrh r2, [r7, #0x2a]
    lsrs r0, r2, #3
    movs r1, #7
    ands r0, r1
    add r0, sp
    adds r0, #4
    ldrb r2, [r0]
    add r2, r8
    ldr r3, .L080A5E30 @ =0x08CE41AC
    movs r0, #0x80
    lsls r0, r0, #6
    str r0, [sp]
    movs r0, #4
    movs r1, #4
    bl PutSpriteExt
.L080A5E28:
    adds r1, r7, #0
    adds r1, #0x2c
    movs r0, #0
    b .L080A5E3E
    .align 2, 0
.L080A5E30: .4byte 0x08CE41AC
.L080A5E34:
    ldrb r2, [r2]
    cmp r2, #4
    bne .L080A5E40
    movs r0, #0
    mov r1, sl
.L080A5E3E:
    strb r0, [r1]
.L080A5E40:
    adds r4, r7, #0
    adds r4, #0x33
    ldrb r0, [r4]
    cmp r0, #0
    beq .L080A5E60
    adds r0, r7, #0
    adds r0, #0x32
    ldrb r2, [r0]
    ldr r3, .L080A5E88 @ =0x08CE41AC
    movs r0, #0x80
    lsls r0, r0, #6
    str r0, [sp]
    movs r0, #4
    movs r1, #6
    bl PutSpriteExt
.L080A5E60:
    adds r1, r7, #0
    adds r1, #0x34
    ldrb r0, [r1]
    cmp r0, #0
    beq .L080A5E6E
    movs r0, #0
    strb r0, [r4]
.L080A5E6E:
    movs r0, #0
    mov r2, sl
    strb r0, [r2]
    movs r0, #1
    strb r0, [r1]
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A5E88: .4byte 0x08CE41AC
    func_end func_080A5D2C

    thumb_func_start func_080A5E8C
func_080A5E8C: @ 0x080A5E8C
    push {r4, lr}
    ldr r3, [r3, #0x34]
    movs r4, #0x2f
    strb r2, [r4, r3]
    adds r2, r3, #0
    adds r2, #0x2d
    strb r1, [r2]
    adds r2, #4
    movs r1, #1
    strb r1, [r2]
    adds r1, r3, #0
    adds r1, #0x35
    strb r0, [r1]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080A5E8C

    thumb_func_start func_080A5EAC
func_080A5EAC: @ 0x080A5EAC
    push {r4, lr}
    ldr r3, [r2, #0x34]
    movs r2, #0x32
    adds r2, r2, r3
    mov ip, r2
    movs r2, #0
    mov r4, ip
    strb r1, [r4]
    movs r1, #0x33
    adds r1, r1, r3
    mov ip, r1
    movs r1, #1
    mov r4, ip
    strb r1, [r4]
    adds r1, r3, #0
    adds r1, #0x35
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x34
    strb r2, [r0]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080A5EAC

    thumb_func_start func_080A5EDC
func_080A5EDC: @ 0x080A5EDC
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080A5EEC @ =0x08CE433C
    bl Proc_Start
    pop {r1}
    bx r1
    .align 2, 0
.L080A5EEC: .4byte 0x08CE433C
    func_end func_080A5EDC

    thumb_func_start func_080A5EF0
func_080A5EF0: @ 0x080A5EF0
    push {lr}
    ldr r0, .L080A5F0C @ =0x02000044
    ldr r1, .L080A5F10 @ =0x0600C020
    movs r2, #1
    movs r3, #4
    bl InitTextFont
    ldr r0, .L080A5F14 @ =gpBanimModesLeft
    movs r1, #0xa
    bl InitText
    pop {r0}
    bx r0
    .align 2, 0
.L080A5F0C: .4byte 0x02000044
.L080A5F10: .4byte 0x0600C020
.L080A5F14: .4byte gpBanimModesLeft
    func_end func_080A5EF0

    thumb_func_start func_080A5F18
func_080A5F18: @ 0x080A5F18
    push {r4, r5, lr}
    lsls r1, r1, #0x18
    cmp r1, #0
    beq .L080A5F7C
    bl DecodeMsg
    adds r5, r0, #0
    ldr r0, .L080A5F6C @ =0x02000044
    bl SetTextFont
    ldr r4, .L080A5F70 @ =gpBanimModesLeft
    adds r0, r4, #0
    bl ClearText
    adds r0, r4, #0
    movs r1, #0
    bl Text_SetCursor
    adds r0, r4, #0
    movs r1, #0
    bl Text_SetColor
    adds r0, r4, #0
    adds r1, r5, #0
    bl Text_DrawString
    adds r0, r4, #0
    movs r1, #0x28
    bl Text_SetCursor
    ldr r0, .L080A5F74 @ =0x00001265
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r4, #0
    bl Text_DrawString
    ldr r1, .L080A5F78 @ =0x020238AE
    adds r0, r4, #0
    bl PutText
    b .L080A5F88
    .align 2, 0
.L080A5F6C: .4byte 0x02000044
.L080A5F70: .4byte gpBanimModesLeft
.L080A5F74: .4byte 0x00001265
.L080A5F78: .4byte 0x020238AE
.L080A5F7C:
    ldr r0, .L080A5F94 @ =0x020238AE
    movs r1, #0xa
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
.L080A5F88:
    movs r0, #2
    bl EnableBgSync
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A5F94: .4byte 0x020238AE
    func_end func_080A5F18

    thumb_func_start func_080A5F98
func_080A5F98: @ 0x080A5F98
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    lsls r4, r1, #0x18
    lsrs r4, r4, #0x18
    ldr r5, .L080A5FCC @ =0x08CE435C
    adds r0, #0x42
    ldrb r0, [r0]
    bl func_080A33E0
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x16
    adds r0, r0, r5
    ldr r0, [r0]
    lsls r4, r4, #0x18
    asrs r4, r4, #0x18
    adds r1, r4, #0
    bl func_080A5F18
    cmp r4, #0
    bne .L080A5FC6
    adds r0, r6, #0
    adds r0, #0x36
    strb r4, [r0]
.L080A5FC6:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A5FCC: .4byte 0x08CE435C
    func_end func_080A5F98

    thumb_func_start func_080A5FD0
func_080A5FD0: @ 0x080A5FD0
    push {r4, r5, lr}
    sub sp, #8
    movs r4, #0
    str r4, [sp]
    ldr r1, .L080A5FF8 @ =0x06008000
    ldr r5, .L080A5FFC @ =0x01000200
    mov r0, sp
    adds r2, r5, #0
    bl CpuFastSet
    str r4, [sp, #4]
    add r0, sp, #4
    ldr r1, .L080A6000 @ =0x0600C000
    adds r2, r5, #0
    bl CpuFastSet
    add sp, #8
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A5FF8: .4byte 0x06008000
.L080A5FFC: .4byte 0x01000200
.L080A6000: .4byte 0x0600C000
    func_end func_080A5FD0

    thumb_func_start func_080A6004
func_080A6004: @ 0x080A6004
    adds r2, r0, #0
    adds r2, #0x30
    ldrb r3, [r2]
    orrs r1, r3
    strb r1, [r2]
    adds r0, #0x31
    ldrb r1, [r0]
    adds r1, #1
    strb r1, [r0]
    bx lr
    func_end func_080A6004

    thumb_func_start func_080A6018
func_080A6018: @ 0x080A6018
    adds r2, r0, #0
    adds r2, #0x32
    ldrb r3, [r2]
    orrs r1, r3
    strb r1, [r2]
    adds r0, #0x33
    ldrb r1, [r0]
    adds r1, #1
    strb r1, [r0]
    bx lr
    func_end func_080A6018

    thumb_func_start func_080A602C
func_080A602C: @ 0x080A602C
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    movs r5, #0
    adds r0, #0x31
    strb r5, [r0]
    subs r0, #1
    strb r5, [r0]
    adds r6, r4, #0
    adds r6, #0x32
    strb r5, [r6]
    adds r0, #3
    strb r5, [r0]
    adds r1, r4, #0
    adds r1, #0x44
    movs r0, #0x80
    lsls r0, r0, #1
    ldrh r1, [r1]
    cmp r1, r0
    bne .L080A605A
    adds r0, r4, #0
    movs r1, #1
    bl func_080A6004
.L080A605A:
    movs r1, #0
    adds r2, r4, #0
    adds r2, #0x37
.L080A6060:
    adds r0, r2, r1
    ldrb r0, [r0]
    cmp r0, #0xff
    beq .L080A606A
    adds r5, #1
.L080A606A:
    adds r1, #1
    cmp r1, #2
    ble .L080A6060
    cmp r5, #0
    ble .L080A6090
    adds r0, r4, #0
    movs r1, #2
    bl func_080A6004
    cmp r5, #2
    bgt .L080A6088
    adds r0, r4, #0
    movs r1, #4
    bl func_080A6004
.L080A6088:
    adds r0, r4, #0
    movs r1, #8
    bl func_080A6004
.L080A6090:
    cmp r5, #2
    bgt .L080A609C
    adds r0, r4, #0
    movs r1, #0x10
    bl func_080A6004
.L080A609C:
    bl func_0809EA80
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A60AE
    adds r0, r4, #0
    movs r1, #1
    bl func_080A6018
.L080A60AE:
    bl func_0809EAB8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A60C0
    adds r0, r4, #0
    movs r1, #2
    bl func_080A6018
.L080A60C0:
    bl func_0809EAE0
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A60D2
    adds r0, r4, #0
    movs r1, #4
    bl func_080A6018
.L080A60D2:
    bl func_0809EAFC
    cmp r0, #0
    beq .L080A60E2
    adds r0, r4, #0
    movs r1, #8
    bl func_080A6018
.L080A60E2:
    bl func_0809EB78
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A60F4
    adds r0, r4, #0
    movs r1, #0x20
    bl func_080A6018
.L080A60F4:
    ldrb r0, [r6]
    cmp r0, #0
    beq .L080A610E
    adds r1, r4, #0
    adds r1, #0x30
    movs r0, #0x20
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    adds r1, #1
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
.L080A610E:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080A602C

    thumb_func_start func_080A6114
func_080A6114: @ 0x080A6114
    push {r4, r5, r6, lr}
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x18
    lsls r2, r2, #0x18
    cmp r2, #0
    ble .L080A6152
    movs r5, #0
    lsls r6, r1, #0x18
.L080A6128:
    adds r0, r4, #0
    bl IsSaveValid
    lsls r0, r0, #0x18
    cmp r0, r6
    beq .L080A614E
    cmp r4, #2
    bne .L080A613C
    movs r4, #0
    b .L080A6142
.L080A613C:
    adds r0, r4, #1
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
.L080A6142:
    adds r0, r5, #1
    lsls r0, r0, #0x18
    lsrs r5, r0, #0x18
    cmp r5, #2
    bls .L080A6128
    b .L080A617A
.L080A614E:
    adds r0, r4, #0
    b .L080A617C
.L080A6152:
    movs r5, #0
    lsls r6, r1, #0x18
.L080A6156:
    adds r0, r4, #0
    bl IsSaveValid
    lsls r0, r0, #0x18
    cmp r0, r6
    beq .L080A614E
    cmp r4, #0
    bne .L080A616A
    movs r4, #2
    b .L080A6170
.L080A616A:
    subs r0, r4, #1
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
.L080A6170:
    adds r0, r5, #1
    lsls r0, r0, #0x18
    lsrs r5, r0, #0x18
    cmp r5, #2
    bls .L080A6156
.L080A617A:
    movs r0, #0xff
.L080A617C:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_080A6114

    thumb_func_start func_080A6184
func_080A6184: @ 0x080A6184
    push {r4, r5, lr}
    mov ip, r0
    lsls r1, r1, #0x18
    lsrs r2, r1, #0x18
    movs r1, #0
    adds r0, #0x2c
    ldrb r5, [r0]
    adds r0, #0x16
    ldrh r0, [r0]
    cmp r0, #4
    beq .L080A61BC
    cmp r0, #4
    bgt .L080A61A8
    cmp r0, #1
    beq .L080A6218
    cmp r0, #2
    beq .L080A61C6
    b .L080A61C8
.L080A61A8:
    cmp r0, #0x10
    beq .L080A61C8
    cmp r0, #0x10
    bgt .L080A61B6
    cmp r0, #8
    beq .L080A61C6
    b .L080A61C8
.L080A61B6:
    cmp r0, #0x80
    bne .L080A61C8
    b .L080A61C6
.L080A61BC:
    mov r0, ip
    adds r0, #0x2d
    ldrb r0, [r0]
    cmp r0, #0xff
    bne .L080A61C8
.L080A61C6:
    movs r1, #1
.L080A61C8:
    lsls r0, r2, #0x18
    adds r2, r0, #0
    cmp r2, #0
    ble .L080A61E4
    mov r0, ip
    adds r0, #0x2c
    ldrb r3, [r0]
    adds r4, r0, #0
    cmp r3, #2
    bne .L080A61E0
    movs r0, #0
    b .L080A61F6
.L080A61E0:
    adds r0, r3, #1
    b .L080A61F6
.L080A61E4:
    mov r0, ip
    adds r0, #0x2c
    ldrb r3, [r0]
    adds r4, r0, #0
    cmp r3, #0
    bne .L080A61F4
    movs r0, #2
    b .L080A61F6
.L080A61F4:
    subs r0, r3, #1
.L080A61F6:
    strb r0, [r4]
    mov r0, ip
    adds r0, #0x42
    ldrh r0, [r0]
    cmp r0, #0x40
    beq .L080A6214
    ldrb r0, [r4]
    asrs r2, r2, #0x18
    bl func_080A6114
    strb r0, [r4]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r5, r0
    beq .L080A6218
.L080A6214:
    movs r0, #1
    b .L080A621A
.L080A6218:
    movs r0, #0
.L080A621A:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_080A6184

    thumb_func_start func_080A6220
func_080A6220: @ 0x080A6220
    adds r1, r0, #0
    adds r1, #0x42
    adds r0, #0x30
    ldrb r0, [r0]
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L080A6234
    movs r0, #0
    b .L080A6236
.L080A6234:
    movs r0, #1
.L080A6236:
    bx lr
    func_end func_080A6220

    thumb_func_start func_080A6238
func_080A6238: @ 0x080A6238
    push {r4, lr}
    mov ip, r0
    mov r2, ip
    adds r2, #0x29
    adds r0, #0x2b
    ldrb r1, [r2]
    ldrb r0, [r0]
    adds r0, r1, r0
    strb r0, [r2]
    ldr r3, .L080A62A8 @ =gDispIo
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r4, [r3, #1]
    ands r0, r4
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r3, #1]
    mov r0, ip
    adds r0, #0x2a
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    ble .L080A62AC
    ldrb r1, [r2]
    lsls r0, r1, #1
    adds r0, r0, r1
    adds r1, r3, #0
    adds r1, #0x2f
    strb r0, [r1]
    ldrb r4, [r2]
    lsls r0, r4, #1
    adds r1, #4
    strb r0, [r1]
    ldrb r1, [r2]
    lsls r0, r1, #1
    adds r0, r0, r1
    movs r4, #0x10
    rsbs r4, r4, #0
    adds r1, r4, #0
    subs r1, r1, r0
    adds r0, r3, #0
    adds r0, #0x2e
    strb r1, [r0]
    ldrb r2, [r2]
    lsls r1, r2, #1
    movs r2, #0x60
    rsbs r2, r2, #0
    adds r0, r2, #0
    subs r0, r0, r1
    adds r1, r3, #0
    adds r1, #0x32
    b .L080A62E0
    .align 2, 0
.L080A62A8: .4byte gDispIo
.L080A62AC:
    ldrb r4, [r2]
    lsls r0, r4, #1
    adds r0, r0, r4
    movs r1, #0x78
    subs r1, r1, r0
    adds r0, r3, #0
    adds r0, #0x2f
    strb r1, [r0]
    ldrb r0, [r2]
    lsls r1, r0, #1
    movs r0, #0x50
    subs r0, r0, r1
    adds r1, r3, #0
    adds r1, #0x33
    strb r0, [r1]
    ldrb r1, [r2]
    lsls r0, r1, #1
    adds r0, r0, r1
    adds r0, #0x78
    adds r1, r3, #0
    adds r1, #0x2e
    strb r0, [r1]
    ldrb r2, [r2]
    lsls r0, r2, #1
    adds r0, #0x50
    adds r1, #4
.L080A62E0:
    strb r0, [r1]
    adds r2, r3, #0
    adds r2, #0x35
    movs r0, #1
    ldrb r4, [r2]
    orrs r0, r4
    movs r1, #2
    orrs r0, r1
    movs r1, #4
    orrs r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r2]
    adds r2, #1
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r2]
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
    strb r0, [r2]
    mov r0, ip
    adds r0, #0x29
    ldrb r0, [r0]
    cmp r0, #0x27
    bls .L080A632C
    mov r0, ip
    bl Proc_Break
.L080A632C:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080A6238

    thumb_func_start func_080A6334
func_080A6334: @ 0x080A6334
    push {r4, r5, lr}
    adds r3, r0, #0
    adds r4, r1, #0
    adds r5, r2, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x18
    lsls r5, r5, #0x18
    lsrs r5, r5, #0x18
    ldr r0, .L080A6364 @ =0x08CE4378
    adds r1, r3, #0
    bl Proc_StartBlocking
    adds r2, r0, #0
    adds r2, #0x2a
    movs r1, #0
    strb r4, [r2]
    adds r2, #1
    strb r5, [r2]
    adds r0, #0x29
    strb r1, [r0]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A6364: .4byte 0x08CE4378
    func_end func_080A6334

    thumb_func_start func_080A6368
func_080A6368: @ 0x080A6368
    push {lr}
    ldr r0, .L080A637C @ =gBg2Tm
    ldr r1, .L080A6380 @ =0x06007000
    movs r2, #0x80
    lsls r2, r2, #4
    bl RegisterDataMove
    pop {r0}
    bx r0
    .align 2, 0
.L080A637C: .4byte gBg2Tm
.L080A6380: .4byte 0x06007000
    func_end func_080A6368

    thumb_func_start func_080A6384
func_080A6384: @ 0x080A6384
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080A6394 @ =0x08CE4398
    bl Proc_Start
    pop {r1}
    bx r1
    .align 2, 0
.L080A6394: .4byte 0x08CE4398
    func_end func_080A6384
