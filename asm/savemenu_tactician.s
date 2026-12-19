    .include "asm_prelude.inc"

    thumb_func_start func_080A6E78
func_080A6E78: @ 0x080A6E78
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r0, .L080A6F2C @ =gPlaySt
    adds r0, #0x2b
    ldrb r0, [r0]
    lsrs r0, r0, #4
    str r0, [r4, #0x2c]
    movs r0, #0
    str r0, [sp]
    movs r0, #2
    movs r1, #0xb
    movs r2, #0x1a
    movs r3, #6
    bl DrawUiFrame2
    movs r0, #2
    bl EnableBgSync
    ldr r5, [r4, #0x2c]
    adds r0, r5, #0
    movs r1, #6
    bl __modsi3
    adds r4, r0, #0
    lsls r4, r4, #5
    adds r4, #0x1a
    adds r0, r5, #0
    movs r1, #6
    bl __divsi3
    adds r1, r0, #0
    lsls r1, r1, #4
    adds r1, #0x60
    movs r3, #0x80
    lsls r3, r3, #4
    adds r0, r4, #0
    movs r2, #2
    bl ShowSysHandCursor
    ldr r4, .L080A6F30 @ =0x0200006C
    adds r0, r4, #0
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    movs r5, #0
    movs r7, #0
    adds r6, r4, #0
    adds r6, #0x20
.L080A6EDE:
    adds r0, r5, #0
    bl TactGetMsg_Birth
    bl DecodeMsg
    adds r3, r0, #0
    strb r7, [r3, #3]
    lsls r4, r5, #5
    adds r0, r6, #0
    adds r1, r4, #0
    movs r2, #0
    bl Text_InsertDrawString
    adds r0, r5, #6
    bl TactGetMsg_Birth
    bl DecodeMsg
    adds r3, r0, #0
    strb r7, [r3, #3]
    adds r0, r6, #0
    adds r0, #8
    adds r1, r4, #0
    movs r2, #0
    bl Text_InsertDrawString
    adds r5, #1
    cmp r5, #5
    ble .L080A6EDE
    movs r0, #0
    bl DecodeMsg
    movs r0, #0
    bl SetTextFont
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A6F2C: .4byte gPlaySt
.L080A6F30: .4byte 0x0200006C
    func_end func_080A6E78

    thumb_func_start func_080A6F34
func_080A6F34: @ 0x080A6F34
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    adds r7, r0, #0
    ldr r0, [r7, #0x2c]
    mov sb, r0
    ldr r6, .L080A6FFC @ =0x0000F4C0
    movs r5, #0x1e
    movs r4, #2
.L080A6F4A:
    str r6, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x60
    ldr r3, .L080A7000 @ =0x08B90600
    bl PutSpriteExt
    adds r6, #8
    adds r5, #0x40
    subs r4, #1
    cmp r4, #0
    bge .L080A6F4A
    ldr r1, .L080A7004 @ =gpKeySt
    ldr r2, [r1]
    ldrh r5, [r2, #8]
    movs r0, #1
    ands r0, r5
    mov r8, r1
    cmp r0, #0
    beq .L080A7020
    ldr r5, .L080A7008 @ =gPlaySt
    adds r0, r5, #0
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A6F86
    ldr r0, .L080A700C @ =0x0000038A
    bl m4aSongNumStart
.L080A6F86:
    ldr r0, [r7, #0x2c]
    adds r5, #0x2b
    lsls r0, r0, #4
    movs r1, #0xf
    ldrb r2, [r5]
    ands r1, r2
    orrs r1, r0
    strb r1, [r5]
    ldr r0, .L080A7010 @ =0x02022DBC
    ldr r2, .L080A7014 @ =0x081C3AC0
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x1c
    lsls r1, r1, #2
    adds r1, r1, r2
    ldr r1, [r1]
    adds r1, #0x79
    movs r2, #0xa0
    lsls r2, r2, #7
    bl PutIcon
    ldr r4, .L080A7018 @ =0x0200006C
    adds r0, r4, #0
    bl SetTextFont
    movs r0, #1
    bl SetTextFontGlyphs
    ldr r0, .L080A701C @ =0x06011000
    movs r1, #8
    movs r2, #8
    bl Tact_ClearNrVrams
    ldrb r5, [r5]
    lsrs r0, r5, #4
    bl TactGetMsg_Birth
    bl DecodeMsg
    adds r5, r0, #0
    adds r4, #0x18
    movs r0, #0x40
    adds r1, r5, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r1, #0x40
    adds r0, r4, #0
    movs r2, #4
    adds r3, r5, #0
    bl Text_InsertDrawString
    movs r0, #0
    bl SetTextFont
    movs r0, #1
    bl EnableBgSync
    b .L080A703A
    .align 2, 0
.L080A6FFC: .4byte 0x0000F4C0
.L080A7000: .4byte 0x08B90600
.L080A7004: .4byte gpKeySt
.L080A7008: .4byte gPlaySt
.L080A700C: .4byte 0x0000038A
.L080A7010: .4byte 0x02022DBC
.L080A7014: .4byte 0x081C3AC0
.L080A7018: .4byte 0x0200006C
.L080A701C: .4byte 0x06011000
.L080A7020:
    movs r0, #2
    ands r0, r5
    cmp r0, #0
    beq .L080A704C
    ldr r0, .L080A7044 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A703A
    ldr r0, .L080A7048 @ =0x0000038B
    bl m4aSongNumStart
.L080A703A:
    adds r0, r7, #0
    bl Proc_Break
    b .L080A7144
    .align 2, 0
.L080A7044: .4byte gPlaySt
.L080A7048: .4byte 0x0000038B
.L080A704C:
    movs r6, #0x40
    adds r0, r6, #0
    ldrh r2, [r2, #6]
    ands r0, r2
    cmp r0, #0
    beq .L080A7076
    ldr r4, [r7, #0x2c]
    adds r0, r4, #0
    movs r1, #6
    bl __divsi3
    cmp r0, #0
    ble .L080A706A
    subs r0, r4, #6
    b .L080A7074
.L080A706A:
    adds r0, r6, #0
    ands r0, r5
    cmp r0, #0
    beq .L080A7076
    adds r0, r4, #6
.L080A7074:
    str r0, [r7, #0x2c]
.L080A7076:
    mov r0, r8
    ldr r5, [r0]
    movs r0, #0x80
    ldrh r1, [r5, #6]
    ands r0, r1
    cmp r0, #0
    beq .L080A70A4
    ldr r4, [r7, #0x2c]
    adds r0, r4, #0
    movs r1, #6
    bl __divsi3
    cmp r0, #0
    bgt .L080A7096
    adds r0, r4, #6
    b .L080A70A2
.L080A7096:
    movs r0, #0x40
    ldrh r5, [r5, #8]
    ands r0, r5
    cmp r0, #0
    beq .L080A70A4
    subs r0, r4, #6
.L080A70A2:
    str r0, [r7, #0x2c]
.L080A70A4:
    mov r2, r8
    ldr r5, [r2]
    movs r6, #0x20
    adds r0, r6, #0
    ldrh r1, [r5, #6]
    ands r0, r1
    cmp r0, #0
    beq .L080A70D4
    ldr r4, [r7, #0x2c]
    adds r0, r4, #0
    movs r1, #6
    bl __modsi3
    cmp r0, #0
    ble .L080A70C6
    subs r0, r4, #1
    b .L080A70D2
.L080A70C6:
    adds r0, r6, #0
    ldrh r5, [r5, #8]
    ands r0, r5
    cmp r0, #0
    beq .L080A70D4
    adds r0, r4, #5
.L080A70D2:
    str r0, [r7, #0x2c]
.L080A70D4:
    mov r2, r8
    ldr r5, [r2]
    movs r6, #0x10
    adds r0, r6, #0
    ldrh r1, [r5, #6]
    ands r0, r1
    cmp r0, #0
    beq .L080A7104
    ldr r4, [r7, #0x2c]
    adds r0, r4, #0
    movs r1, #6
    bl __modsi3
    cmp r0, #4
    bgt .L080A70F6
    adds r0, r4, #1
    b .L080A7102
.L080A70F6:
    adds r0, r6, #0
    ldrh r5, [r5, #8]
    ands r0, r5
    cmp r0, #0
    beq .L080A7104
    subs r0, r4, #5
.L080A7102:
    str r0, [r7, #0x2c]
.L080A7104:
    ldr r5, [r7, #0x2c]
    cmp r5, sb
    beq .L080A7144
    adds r0, r5, #0
    movs r1, #6
    bl __modsi3
    adds r4, r0, #0
    lsls r4, r4, #5
    adds r4, #0x1a
    adds r0, r5, #0
    movs r1, #6
    bl __divsi3
    adds r1, r0, #0
    lsls r1, r1, #4
    adds r1, #0x60
    movs r3, #0x80
    lsls r3, r3, #4
    adds r0, r4, #0
    movs r2, #2
    bl ShowSysHandCursor
    ldr r0, .L080A7154 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A7144
    ldr r0, .L080A7158 @ =0x00000385
    bl m4aSongNumStart
.L080A7144:
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A7154: .4byte gPlaySt
.L080A7158: .4byte 0x00000385
    func_end func_080A6F34

    thumb_func_start func_080A715C
func_080A715C: @ 0x080A715C
    push {r4, lr}
    ldr r0, .L080A718C @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r4, .L080A7190 @ =0x0200006C
    adds r0, r4, #0
    bl SetTextFont
    adds r4, #0x20
    adds r0, r4, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    movs r0, #0
    bl SetTextFont
    movs r0, #2
    bl EnableBgSync
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A718C: .4byte gBg1Tm
.L080A7190: .4byte 0x0200006C
    func_end func_080A715C

    thumb_func_start StartTactBirthSelect
StartTactBirthSelect: @ 0x080A7194
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080A71A4 @ =0x08CE47AC
    bl Proc_StartBlocking
    pop {r0}
    bx r0
    .align 2, 0
.L080A71A4: .4byte 0x08CE47AC
    func_end StartTactBirthSelect

    thumb_func_start func_080A71A8
func_080A71A8: @ 0x080A71A8
    push {r4, r5, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r0, .L080A7220 @ =gPlaySt
    adds r0, #0x2c
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    lsrs r0, r0, #0x1f
    str r0, [r4, #0x2c]
    movs r0, #0
    str r0, [sp]
    movs r0, #0x10
    movs r1, #0xb
    movs r2, #0xa
    movs r3, #4
    bl DrawUiFrame2
    movs r0, #2
    bl EnableBgSync
    ldr r0, [r4, #0x2c]
    lsls r0, r0, #5
    adds r0, #0x88
    movs r3, #0x80
    lsls r3, r3, #4
    movs r1, #0x60
    movs r2, #3
    bl ShowSysHandCursor
    ldr r0, .L080A7224 @ =0x0200006C
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    movs r4, #0
    movs r5, #0
.L080A71F2:
    adds r0, r4, #0
    bl TactGetMsg_Gender
    bl DecodeMsg
    adds r3, r0, #0
    ldr r0, .L080A7228 @ =0x0200008C
    adds r1, r5, #0
    movs r2, #0
    bl Text_InsertDrawString
    adds r5, #0x1f
    adds r4, #1
    cmp r4, #1
    ble .L080A71F2
    movs r0, #0
    bl SetTextFont
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A7220: .4byte gPlaySt
.L080A7224: .4byte 0x0200006C
.L080A7228: .4byte 0x0200008C
    func_end func_080A71A8

    thumb_func_start func_080A722C
func_080A722C: @ 0x080A722C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #4
    adds r7, r0, #0
    ldr r0, [r7, #0x2c]
    mov r8, r0
    ldr r6, .L080A72E0 @ =0x0000F4C0
    movs r5, #0x8c
    movs r4, #2
.L080A7240:
    str r6, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x60
    ldr r3, .L080A72E4 @ =0x08B905F8
    bl PutSpriteExt
    adds r6, #4
    adds r5, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L080A7240
    ldr r1, .L080A72E8 @ =gpKeySt
    ldr r3, [r1]
    ldrh r2, [r3, #8]
    movs r5, #1
    adds r0, r5, #0
    ands r0, r2
    cmp r0, #0
    beq .L080A72FC
    ldr r4, .L080A72EC @ =gPlaySt
    adds r0, r4, #0
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A727C
    ldr r0, .L080A72F0 @ =0x0000038A
    bl m4aSongNumStart
.L080A727C:
    ldr r1, [r7, #0x2c]
    adds r4, #0x2c
    movs r0, #1
    ands r1, r0
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r2, [r4]
    ands r0, r2
    orrs r0, r1
    strb r0, [r4]
    ldr r5, .L080A72F4 @ =0x0200006C
    adds r0, r5, #0
    bl SetTextFont
    movs r0, #1
    bl SetTextFontGlyphs
    ldr r0, .L080A72F8 @ =0x06011000
    movs r1, #0x10
    movs r2, #8
    bl Tact_ClearNrVrams
    ldrb r4, [r4]
    lsls r0, r4, #0x1f
    lsrs r0, r0, #0x1f
    bl TactGetMsg_Gender
    bl DecodeMsg
    adds r4, r0, #0
    adds r5, #0x18
    movs r0, #0x40
    adds r1, r4, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r1, #0x80
    adds r0, r5, #0
    movs r2, #4
    adds r3, r4, #0
    bl Text_InsertDrawString
    movs r0, #0
    bl SetTextFont
    movs r0, #1
    bl EnableBgSync
    b .L080A7316
    .align 2, 0
.L080A72E0: .4byte 0x0000F4C0
.L080A72E4: .4byte 0x08B905F8
.L080A72E8: .4byte gpKeySt
.L080A72EC: .4byte gPlaySt
.L080A72F0: .4byte 0x0000038A
.L080A72F4: .4byte 0x0200006C
.L080A72F8: .4byte 0x06011000
.L080A72FC:
    movs r0, #2
    ands r0, r2
    cmp r0, #0
    beq .L080A7328
    ldr r0, .L080A7320 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A7316
    ldr r0, .L080A7324 @ =0x0000038B
    bl m4aSongNumStart
.L080A7316:
    adds r0, r7, #0
    bl Proc_Break
    b .L080A7398
    .align 2, 0
.L080A7320: .4byte gPlaySt
.L080A7324: .4byte 0x0000038B
.L080A7328:
    movs r4, #0x20
    adds r0, r4, #0
    ldrh r3, [r3, #6]
    ands r0, r3
    cmp r0, #0
    beq .L080A734A
    ldr r0, [r7, #0x2c]
    cmp r0, #0
    ble .L080A7340
    subs r0, #1
    str r0, [r7, #0x2c]
    b .L080A734A
.L080A7340:
    adds r0, r4, #0
    ands r0, r2
    cmp r0, #0
    beq .L080A734A
    str r5, [r7, #0x2c]
.L080A734A:
    ldr r1, [r1]
    movs r2, #0x10
    adds r0, r2, #0
    ldrh r3, [r1, #6]
    ands r0, r3
    cmp r0, #0
    beq .L080A7370
    ldr r0, [r7, #0x2c]
    cmp r0, #0
    bgt .L080A7362
    adds r0, #1
    b .L080A736E
.L080A7362:
    adds r0, r2, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080A7370
    movs r0, #0
.L080A736E:
    str r0, [r7, #0x2c]
.L080A7370:
    ldr r0, [r7, #0x2c]
    cmp r0, r8
    beq .L080A7398
    lsls r0, r0, #5
    adds r0, #0x88
    movs r3, #0x80
    lsls r3, r3, #4
    movs r1, #0x60
    movs r2, #3
    bl ShowSysHandCursor
    ldr r0, .L080A73A4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A7398
    ldr r0, .L080A73A8 @ =0x00000385
    bl m4aSongNumStart
.L080A7398:
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A73A4: .4byte gPlaySt
.L080A73A8: .4byte 0x00000385
    func_end func_080A722C

    thumb_func_start func_080A73AC
func_080A73AC: @ 0x080A73AC
    push {r4, lr}
    ldr r0, .L080A73DC @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r4, .L080A73E0 @ =0x0200006C
    adds r0, r4, #0
    bl SetTextFont
    adds r4, #0x20
    adds r0, r4, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    movs r0, #0
    bl SetTextFont
    movs r0, #2
    bl EnableBgSync
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A73DC: .4byte gBg1Tm
.L080A73E0: .4byte 0x0200006C
    func_end func_080A73AC

    thumb_func_start StartTactGenderSelect
StartTactGenderSelect: @ 0x080A73E4
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080A73F4 @ =0x08CE47DC
    bl Proc_StartBlocking
    pop {r0}
    bx r0
    .align 2, 0
.L080A73F4: .4byte 0x08CE47DC
    func_end StartTactGenderSelect

    thumb_func_start func_080A73F8
func_080A73F8: @ 0x080A73F8
    push {r4, r5, r6, r7, lr}
    adds r2, r0, #0
    ldr r0, .L080A7418 @ =0x02022BDA
    mov ip, r0
    ldr r0, .L080A741C @ =0x084150D8
    ldrh r4, [r0]
    ldrh r7, [r0, #2]
    movs r0, #0x3f
    ands r2, r0
    cmp r2, #0x1f
    bgt .L080A7420
    movs r0, #0x20
    subs r5, r0, r2
    adds r6, r2, #0
    b .L080A7428
    .align 2, 0
.L080A7418: .4byte 0x02022BDA
.L080A741C: .4byte 0x084150D8
.L080A7420:
    adds r5, r2, #0
    subs r5, #0x20
    movs r0, #0x40
    subs r6, r0, r2
.L080A7428:
    movs r3, #0x1f
    movs r1, #0x1f
    adds r0, r4, #0
    ands r0, r1
    adds r2, r0, #0
    muls r2, r5, r2
    adds r0, r7, #0
    ands r0, r1
    muls r0, r6, r0
    adds r2, r2, r0
    asrs r2, r2, #5
    ands r2, r3
    movs r3, #0xf8
    lsls r3, r3, #2
    adds r0, r4, #0
    ands r0, r3
    adds r1, r0, #0
    muls r1, r5, r1
    adds r0, r7, #0
    ands r0, r3
    muls r0, r6, r0
    adds r1, r1, r0
    asrs r1, r1, #5
    ands r1, r3
    adds r2, r2, r1
    movs r3, #0xf8
    lsls r3, r3, #7
    ands r4, r3
    adds r0, r4, #0
    muls r0, r5, r0
    ands r7, r3
    adds r1, r7, #0
    muls r1, r6, r1
    adds r0, r0, r1
    asrs r0, r0, #5
    ands r0, r3
    adds r2, r2, r0
    mov r0, ip
    strh r2, [r0]
    bl EnablePalSync
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080A73F8
