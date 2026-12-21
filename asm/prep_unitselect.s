    .include "asm_prelude.inc"

    thumb_func_start func_08092F50
func_08092F50: @ 0x08092F50
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    adds r0, r1, #0
    movs r7, #0
    lsls r1, r0, #1
    mov r8, r1
    movs r1, #7
    bl __modsi3
    mov sl, r0
    movs r2, #0
    mov sb, r2
.L08092F70:
    mov r0, r8
    adds r4, r0, r7
    bl PrepGetUnitAmount
    cmp r4, r0
    bge .L08092FEA
    adds r0, r4, #0
    bl GetUnitFromPrepList
    adds r5, r0, #0
    movs r6, #0
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08092FA2
    ldr r0, [r5]
    ldrb r0, [r0, #4]
    bl IsCharacterForceDeployed
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08092FA2
    movs r6, #4
    b .L08092FAE
.L08092FA2:
    ldr r0, [r5, #0xc]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    beq .L08092FAE
    movs r6, #1
.L08092FAE:
    mov r1, sl
    lsls r4, r1, #1
    adds r4, r4, r7
    lsls r4, r4, #3
    ldr r0, .L0809300C @ =0x02012AA0
    adds r4, r4, r0
    adds r0, r4, #0
    bl ClearText
    ldr r0, [r5]
    ldrh r0, [r0]
    bl DecodeMsg
    movs r1, #0x1f
    mov r2, r8
    ands r1, r2
    lsls r1, r1, #5
    adds r1, #0x10
    add r1, sb
    lsls r1, r1, #1
    ldr r2, .L08093010 @ =gBg2Tm
    adds r1, r1, r2
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    adds r0, r4, #0
    adds r2, r6, #0
    movs r3, #0
    bl PutDrawText
.L08092FEA:
    movs r0, #7
    add sb, r0
    adds r7, #1
    cmp r7, #1
    ble .L08092F70
    movs r0, #4
    bl EnableBgSync
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809300C: .4byte 0x02012AA0
.L08093010: .4byte gBg2Tm
    func_end func_08092F50

    thumb_func_start func_08093014
func_08093014: @ 0x08093014
    push {lr}
    lsls r0, r0, #1
    movs r1, #0x1f
    ands r0, r1
    lsls r0, r0, #6
    ldr r1, .L08093038 @ =0x02023C80
    adds r0, r0, r1
    movs r1, #0xd
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #4
    bl EnableBgSync
    pop {r0}
    bx r0
    .align 2, 0
.L08093038: .4byte 0x02023C80
    func_end func_08093014

    thumb_func_start func_0809303C
func_0809303C: @ 0x0809303C
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r7, r0, #0
    movs r6, #0
    b .L08093078
.L08093046:
    asrs r0, r6, #1
    lsls r0, r0, #4
    ldrh r1, [r7, #0x30]
    subs r5, r0, r1
    adds r0, r5, #0
    adds r0, #0xf
    cmp r0, #0x5f
    bhi .L08093076
    movs r0, #1
    ands r0, r6
    lsls r4, r0, #3
    subs r4, r4, r0
    lsls r4, r4, #3
    adds r4, #0x70
    adds r5, #0x18
    adds r0, r6, #0
    bl GetUnitFromPrepList
    adds r3, r0, #0
    movs r0, #0
    adds r1, r4, #0
    adds r2, r5, #0
    bl func_080260B4
.L08093076:
    adds r6, #1
.L08093078:
    bl PrepGetUnitAmount
    cmp r6, r0
    blt .L08093046
    movs r0, #0xf
    ldrh r2, [r7, #0x30]
    ands r0, r2
    cmp r0, #0
    beq .L08093120
    ldr r0, .L0809311C @ =gDispIo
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
    adds r0, #4
    strb r2, [r0]
    subs r0, #5
    movs r3, #0xf0
    strb r3, [r0]
    mov r1, ip
    adds r1, #0x30
    movs r0, #0x18
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x2f
    strb r2, [r0]
    adds r1, #3
    movs r0, #0x78
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x2e
    strb r3, [r0]
    subs r1, #1
    movs r0, #0xa0
    strb r0, [r1]
    mov r6, ip
    adds r6, #0x34
    movs r2, #1
    ldrb r0, [r6]
    orrs r0, r2
    movs r4, #2
    orrs r0, r4
    movs r5, #5
    rsbs r5, r5, #0
    ands r0, r5
    movs r3, #8
    orrs r0, r3
    movs r1, #0x11
    rsbs r1, r1, #0
    ands r0, r1
    strb r0, [r6]
    mov r1, ip
    adds r1, #0x35
    ldrb r0, [r1]
    orrs r0, r2
    orrs r0, r4
    ands r0, r5
    orrs r0, r3
    movs r5, #0x10
    orrs r0, r5
    strb r0, [r1]
    adds r1, #1
    ldrb r0, [r1]
    orrs r2, r0
    orrs r2, r4
    movs r0, #4
    orrs r2, r0
    orrs r2, r3
    orrs r2, r5
    strb r2, [r1]
    b .L08093136
    .align 2, 0
.L0809311C: .4byte gDispIo
.L08093120:
    ldr r2, .L0809317C @ =gDispIo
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
.L08093136:
    ldr r3, .L08093180 @ =0x08CC4818
    movs r4, #0x40
    str r4, [sp]
    movs r0, #4
    movs r1, #0x80
    movs r2, #0x8e
    bl PutSpriteExt
    adds r1, r7, #0
    adds r1, #0x37
    ldrb r0, [r1]
    cmp r0, #0
    beq .L08093154
    adds r0, #1
    strb r0, [r1]
.L08093154:
    ldrb r1, [r1]
    lsrs r0, r1, #2
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    bne .L08093196
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08093188
    ldr r3, .L08093184 @ =0x08CC4840
    str r4, [sp]
    movs r0, #4
    movs r1, #0x80
    movs r2, #0x7e
    bl PutSpriteExt
    b .L08093196
    .align 2, 0
.L0809317C: .4byte gDispIo
.L08093180: .4byte 0x08CC4818
.L08093184: .4byte 0x08CC4840
.L08093188:
    ldr r3, .L080931A4 @ =0x08CC482C
    str r4, [sp]
    movs r0, #4
    movs r1, #0x80
    movs r2, #0x7e
    bl PutSpriteExt
.L08093196:
    bl func_08025518
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080931A4: .4byte 0x08CC482C
    func_end func_0809303C

    thumb_func_start func_080931A8
func_080931A8: @ 0x080931A8
    push {r4, r5, lr}
    bl ResetText
    ldr r5, .L080931FC @ =0x02012AA0
    movs r4, #0xd
.L080931B2:
    adds r0, r5, #0
    movs r1, #5
    bl InitText
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L080931B2
    ldr r5, .L08093200 @ =0x02012B10
    movs r4, #4
.L080931C6:
    adds r0, r5, #0
    movs r1, #7
    bl InitText
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L080931C6
    ldr r4, .L08093204 @ =0x02012B38
    adds r0, r4, #0
    movs r1, #7
    bl InitText
    adds r0, r4, #0
    adds r0, #8
    movs r1, #0xa
    bl InitText
    adds r4, #0x10
    adds r0, r4, #0
    movs r1, #0xb
    bl InitText
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080931FC: .4byte 0x02012AA0
.L08093200: .4byte 0x02012B10
.L08093204: .4byte 0x02012B38
    func_end func_080931A8

    thumb_func_start func_08093208
func_08093208: @ 0x08093208
    push {lr}
    bl InitIcons
    bl ApplySystemObjectsGraphics
    movs r0, #4
    bl ApplyIconPalettes
    movs r0, #0xc0
    lsls r0, r0, #7
    movs r1, #0xf
    bl PutPrepMenuUiImg
    ldr r0, .L08093240 @ =gBg1Tm
    ldr r1, .L08093244 @ =0x08406FD0
    movs r2, #0xf3
    lsls r2, r2, #8
    bl TmApplyCompressedTsa
    ldr r0, .L08093248 @ =0x0840E0C0
    ldr r1, .L0809324C @ =0x06010800
    bl Decompress
    bl EnablePalSync
    pop {r0}
    bx r0
    .align 2, 0
.L08093240: .4byte gBg1Tm
.L08093244: .4byte 0x08406FD0
.L08093248: .4byte 0x0840E0C0
.L0809324C: .4byte 0x06010800
    func_end func_08093208

    thumb_func_start func_08093250
func_08093250: @ 0x08093250
    push {r4, lr}
    sub sp, #8
    adds r4, r1, #0
    bl NewSysBlackBoxHandler
    adds r0, r4, #0
    bl SysBlackBoxSetGfx
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08093284
    movs r2, #0x90
    lsls r2, r2, #3
    movs r0, #4
    str r0, [sp]
    movs r0, #0xc0
    lsls r0, r0, #4
    str r0, [sp, #4]
    movs r0, #0
    movs r1, #4
    movs r3, #0xc
    bl EnableSysBlackBox
    b .L0809329C
.L08093284:
    movs r2, #0x91
    lsls r2, r2, #3
    movs r0, #3
    str r0, [sp]
    movs r0, #0xc0
    lsls r0, r0, #4
    str r0, [sp, #4]
    movs r0, #0
    movs r1, #4
    movs r3, #0xc
    bl EnableSysBlackBox
.L0809329C:
    movs r2, #0x90
    lsls r2, r2, #3
    movs r0, #4
    str r0, [sp]
    movs r0, #0xc0
    lsls r0, r0, #4
    str r0, [sp, #4]
    movs r0, #1
    movs r1, #0x6c
    movs r3, #0x10
    bl EnableSysBlackBox
    add sp, #8
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08093250

    thumb_func_start func_080932BC
func_080932BC: @ 0x080932BC
    push {r4, lr}
    sub sp, #4
    adds r4, r0, #0
    bl ApplyUnitSpritePalettes
    movs r0, #0
    str r0, [sp]
    ldr r1, .L080932EC @ =0x02022BC0
    ldr r2, .L080932F0 @ =0x01000008
    mov r0, sp
    bl CpuFastSet
    bl MakePrepUnitList
    ldr r0, [r4, #0x14]
    bl PrepAutoCapDeployUnits
    bl PrepUpdateSMS
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080932EC: .4byte 0x02022BC0
.L080932F0: .4byte 0x01000008
    func_end func_080932BC

    thumb_func_start func_080932F4
func_080932F4: @ 0x080932F4
    push {r4, r5, r6, lr}
    mov r6, sb
    mov r5, r8
    push {r5, r6}
    sub sp, #8
    adds r5, r0, #0
    ldr r4, .L080933AC @ =0x02022D2A
    adds r0, r4, #0
    movs r1, #6
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    adds r0, r5, #0
    bl GetUnitPortraitId
    adds r1, r4, #0
    subs r1, #0x88
    movs r2, #0x9c
    lsls r2, r2, #2
    movs r3, #0
    mov sb, r3
    str r3, [sp]
    movs r3, #2
    bl PutFaceChibi
    ldr r0, .L080933B0 @ =0x02012B38
    mov r8, r0
    bl ClearText
    ldr r0, [r5]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r1, r0, #0
    movs r0, #0x38
    bl GetStringTextCenteredPos
    adds r6, r0, #0
    ldr r0, [r5]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r1, r4, #0
    subs r1, #0x80
    mov r2, sb
    str r2, [sp]
    str r0, [sp, #4]
    mov r0, r8
    movs r2, #0
    adds r3, r6, #0
    bl PutDrawText
    adds r0, r4, #0
    movs r1, #3
    movs r2, #0x24
    bl PutSpecialChar
    adds r0, r4, #2
    movs r1, #3
    movs r2, #0x25
    bl PutSpecialChar
    adds r0, r4, #0
    adds r0, #8
    movs r1, #3
    movs r2, #0x1d
    bl PutSpecialChar
    adds r0, r4, #6
    movs r2, #8
    ldrsb r2, [r5, r2]
    movs r1, #2
    bl PutNumberOrBlank
    adds r4, #0xc
    ldrb r2, [r5, #9]
    adds r0, r4, #0
    movs r1, #2
    bl PutNumberOrBlank
    movs r0, #1
    bl EnableBgSync
    add sp, #8
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080933AC: .4byte 0x02022D2A
.L080933B0: .4byte 0x02012B38
    func_end func_080932F4

    thumb_func_start func_080933B4
func_080933B4: @ 0x080933B4
    push {lr}
    ldrh r0, [r0, #0x2e]
    bl GetUnitFromPrepList
    bl func_080932F4
    pop {r0}
    bx r0
    func_end func_080933B4

    thumb_func_start func_080933C4
func_080933C4: @ 0x080933C4
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    adds r7, r0, #0
    bl InitIcons
    ldr r4, .L080934B0 @ =0x02022DA2
    adds r0, r4, #0
    movs r1, #0xb
    movs r2, #0xa
    movs r3, #0
    bl TmFillRect_thm
    adds r0, r7, #0
    bl GetUnitItemCount
    str r0, [sp, #8]
    movs r0, #0
    mov r8, r0
    ldr r2, [sp, #8]
    cmp r8, r2
    bge .L08093498
    movs r0, #0x14
    adds r0, r0, r4
    mov sl, r0
    mov sb, r4
    movs r2, #0xa0
    lsls r2, r2, #1
    str r2, [sp, #0xc]
.L08093404:
    mov r0, r8
    lsls r1, r0, #1
    adds r0, r7, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r4, [r0]
    adds r0, r4, #0
    bl GetItemIconId
    adds r1, r0, #0
    mov r0, sb
    movs r2, #0x80
    lsls r2, r2, #7
    bl PutIcon
    mov r2, r8
    lsls r1, r2, #3
    ldr r0, .L080934B4 @ =0x02012B10
    adds r5, r1, r0
    adds r0, r5, #0
    bl ClearText
    adds r0, r7, #0
    adds r1, r4, #0
    bl IsItemDisplayUsable
    movs r6, #0
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08093442
    movs r6, #1
.L08093442:
    adds r0, r4, #0
    bl GetItemName
    ldr r1, .L080934B8 @ =0x02022C62
    adds r1, #4
    ldr r2, [sp, #0xc]
    adds r1, r2, r1
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    adds r0, r5, #0
    adds r2, r6, #0
    movs r3, #0
    bl PutDrawText
    adds r0, r7, #0
    adds r1, r4, #0
    bl IsItemDisplayUsable
    lsls r0, r0, #0x18
    movs r5, #1
    cmp r0, #0
    beq .L08093472
    movs r5, #2
.L08093472:
    adds r0, r4, #0
    bl GetItemUses
    adds r2, r0, #0
    mov r0, sl
    adds r1, r5, #0
    bl PutNumberOrBlank
    movs r0, #0x80
    add sl, r0
    add sb, r0
    ldr r2, [sp, #0xc]
    adds r2, #0x80
    str r2, [sp, #0xc]
    movs r0, #1
    add r8, r0
    ldr r2, [sp, #8]
    cmp r8, r2
    blt .L08093404
.L08093498:
    movs r0, #1
    bl EnableBgSync
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080934B0: .4byte 0x02022DA2
.L080934B4: .4byte 0x02012B10
.L080934B8: .4byte 0x02022C62
    func_end func_080933C4

    thumb_func_start func_080934BC
func_080934BC: @ 0x080934BC
    push {r4, r5, r6, r7, lr}
    sub sp, #8
    adds r6, r0, #0
    ldr r5, .L08093594 @ =0x02012B48
    lsls r1, r1, #0x18
    asrs r4, r1, #0x18
    cmp r4, #0
    bne .L080934E8
    adds r0, r5, #0
    bl ClearText
    ldr r0, .L08093598 @ =0x00001272
    bl DecodeMsg
    ldr r1, .L0809359C @ =0x02022CBC
    str r4, [sp]
    str r0, [sp, #4]
    adds r0, r5, #0
    movs r2, #0
    movs r3, #0x28
    bl PutDrawText
.L080934E8:
    adds r0, r5, #0
    movs r1, #2
    movs r2, #3
    bl ClearTextPart
    ldr r0, .L080935A0 @ =0x00001271
    bl DecodeMsg
    ldr r7, .L0809359C @ =0x02022CBC
    movs r1, #0
    str r1, [sp]
    str r0, [sp, #4]
    adds r0, r5, #0
    adds r1, r7, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    adds r4, r6, #0
    adds r4, #0x29
    adds r6, #0x2a
    movs r1, #2
    ldrb r0, [r4]
    ldrb r2, [r6]
    cmp r0, r2
    bne .L0809351E
    movs r1, #1
.L0809351E:
    adds r0, r5, #0
    bl Text_SetColor
    adds r0, r5, #0
    movs r1, #0x1c
    bl Text_SetCursor
    ldrb r3, [r6]
    ldrb r0, [r4]
    subs r1, r3, r0
    adds r0, r5, #0
    bl Text_DrawNumber
    adds r0, r5, #0
    adds r1, r7, #0
    bl PutText
    adds r0, r7, #0
    adds r0, #0x16
    movs r1, #4
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    adds r0, r7, #0
    adds r0, #0x18
    movs r1, #2
    ldrb r2, [r4]
    ldrb r3, [r6]
    cmp r2, r3
    bne .L0809355E
    movs r1, #4
.L0809355E:
    ldrb r2, [r4]
    bl PutNumberOrBlank
    adds r0, r7, #0
    adds r0, #0x1a
    movs r1, #0
    movs r2, #0x16
    bl PutSpecialChar
    adds r0, r7, #0
    adds r0, #0x1e
    movs r1, #2
    ldrb r4, [r4]
    ldrb r2, [r6]
    cmp r4, r2
    bne .L08093580
    movs r1, #4
.L08093580:
    ldrb r2, [r6]
    bl PutNumberOrBlank
    movs r0, #1
    bl EnableBgSync
    add sp, #8
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08093594: .4byte 0x02012B48
.L08093598: .4byte 0x00001272
.L0809359C: .4byte 0x02022CBC
.L080935A0: .4byte 0x00001271
    func_end func_080934BC

    thumb_func_start func_080935A4
func_080935A4: @ 0x080935A4
    push {r4, lr}
    adds r4, r0, #0
    adds r2, r1, #0
    adds r1, r4, #0
    adds r1, #0x2a
    adds r3, r4, #0
    adds r3, #0x29
    ldrb r0, [r3]
    ldrb r1, [r1]
    cmp r1, r0
    bls .L080935F8
    adds r0, #1
    strb r0, [r3]
    ldr r0, [r2, #0xc]
    movs r1, #0xb
    rsbs r1, r1, #0
    ands r0, r1
    str r0, [r2, #0xc]
    ldr r0, [r2]
    ldrb r0, [r0, #4]
    bl RegisterSioPid
    ldr r0, .L080935F0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080935E2
    ldr r0, .L080935F4 @ =0x0000038A
    bl m4aSongNumStart
.L080935E2:
    ldrh r0, [r4, #0x2e]
    lsrs r1, r0, #1
    adds r0, r4, #0
    bl func_08092F50
    movs r0, #1
    b .L0809360E
    .align 2, 0
.L080935F0: .4byte gPlaySt
.L080935F4: .4byte 0x0000038A
.L080935F8:
    ldr r0, .L08093614 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809360C
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
.L0809360C:
    movs r0, #0
.L0809360E:
    pop {r4}
    pop {r1}
    bx r1
    .align 2, 0
.L08093614: .4byte gPlaySt
    func_end func_080935A4

    thumb_func_start func_08093618
func_08093618: @ 0x08093618
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r4, r1, #0
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    bl IsCharacterForceDeployed
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08093670
    adds r1, r5, #0
    adds r1, #0x29
    ldrb r0, [r1]
    subs r0, #1
    strb r0, [r1]
    ldr r0, [r4, #0xc]
    movs r1, #0xa
    orrs r0, r1
    str r0, [r4, #0xc]
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    bl RemoveSioPid
    ldr r0, .L08093668 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08093658
    ldr r0, .L0809366C @ =0x0000038B
    bl m4aSongNumStart
.L08093658:
    ldrh r0, [r5, #0x2e]
    lsrs r1, r0, #1
    adds r0, r5, #0
    bl func_08092F50
    movs r0, #1
    b .L08093686
    .align 2, 0
.L08093668: .4byte gPlaySt
.L0809366C: .4byte 0x0000038B
.L08093670:
    ldr r0, .L0809368C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08093684
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
.L08093684:
    movs r0, #0
.L08093686:
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L0809368C: .4byte gPlaySt
    func_end func_08093618

    thumb_func_start func_08093690
func_08093690: @ 0x08093690
    push {r4, r5, lr}
    adds r4, r0, #0
    ldrh r0, [r4, #0x2e]
    bl GetUnitFromPrepList
    adds r5, r0, #0
    ldr r1, [r5, #0xc]
    movs r0, #0x80
    lsls r0, r0, #0x12
    ands r0, r1
    cmp r0, #0
    beq .L080936D0
    ldrh r1, [r4, #0x2e]
    movs r2, #1
    ands r2, r1
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #3
    adds r0, #0x70
    lsrs r1, r1, #1
    lsls r1, r1, #4
    ldrh r2, [r4, #0x30]
    subs r1, r1, r2
    adds r1, #0x18
    ldr r2, .L080936CC @ =0x000003B1
.L080936C2:
    adds r3, r4, #0
    bl func_08090D20
    b .L0809372C
    .align 2, 0
.L080936CC: .4byte 0x000003B1
.L080936D0:
    movs r0, #8
    ands r1, r0
    cmp r1, #0
    beq .L0809371A
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08093710
    adds r0, r5, #0
    bl func_08090DB0
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08093710
    ldrh r1, [r4, #0x2e]
    movs r2, #1
    ands r2, r1
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #3
    adds r0, #0x70
    lsrs r1, r1, #1
    lsls r1, r1, #4
    ldrh r2, [r4, #0x30]
    subs r1, r1, r2
    adds r1, #0x18
    ldr r2, .L0809370C @ =0x000003AD
    b .L080936C2
    .align 2, 0
.L0809370C: .4byte 0x000003AD
.L08093710:
    adds r0, r4, #0
    adds r1, r5, #0
    bl func_080935A4
    b .L08093722
.L0809371A:
    adds r0, r4, #0
    adds r1, r5, #0
    bl func_08093618
.L08093722:
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809372C
    movs r0, #1
    b .L0809372E
.L0809372C:
    movs r0, #0
.L0809372E:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_08093690

    thumb_func_start func_08093734
func_08093734: @ 0x08093734
    push {r4, r5, r6, lr}
    sub sp, #8
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    asrs r6, r0, #0x18
    cmp r6, #0
    bne .L08093780
    ldr r0, .L08093788 @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl GetChapterInfo
    adds r0, #0x8e
    ldrh r0, [r0]
    bl DecodeMsg
    adds r4, r0, #0
    ldr r5, .L0809378C @ =0x02012B40
    adds r0, r5, #0
    bl ClearText
    movs r0, #0x50
    adds r1, r4, #0
    bl GetStringTextCenteredPos
    adds r3, r0, #0
    ldr r1, .L08093790 @ =0x02023062
    str r6, [sp]
    str r4, [sp, #4]
    adds r0, r5, #0
    movs r2, #0
    bl PutDrawText
    movs r0, #1
    bl EnableBgSync
.L08093780:
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08093788: .4byte gPlaySt
.L0809378C: .4byte 0x02012B40
.L08093790: .4byte 0x02023062
    func_end func_08093734

    thumb_func_start func_08093794
func_08093794: @ 0x08093794
    push {r4, r5, lr}
    adds r4, r0, #0
    ldrh r0, [r4, #0x30]
    lsrs r1, r0, #4
    cmp r1, #0
    ble .L080937A8
    ldrh r2, [r4, #0x2e]
    lsrs r0, r2, #1
    cmp r0, r1
    ble .L080937BE
.L080937A8:
    adds r5, r1, #5
    bl PrepGetUnitAmount
    subs r0, #1
    asrs r0, r0, #1
    cmp r5, r0
    bge .L080937C2
    ldrh r4, [r4, #0x2e]
    lsrs r0, r4, #1
    cmp r0, r5
    blt .L080937C2
.L080937BE:
    movs r0, #1
    b .L080937C4
.L080937C2:
    movs r0, #0
.L080937C4:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_08093794

    thumb_func_start func_080937CC
func_080937CC: @ 0x080937CC
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    bl func_08093794
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809380E
    ldrh r0, [r5, #0x2e]
    lsrs r4, r0, #1
    ldrh r0, [r5, #0x30]
    lsrs r6, r0, #4
    bl PrepGetUnitAmount
    subs r0, #1
    asrs r1, r0, #1
    cmp r4, r6
    bgt .L08093800
    cmp r4, #0
    bne .L080937F6
    strh r4, [r5, #0x30]
    b .L080937FC
.L080937F6:
    subs r0, r4, #1
    lsls r0, r0, #4
    strh r0, [r5, #0x30]
.L080937FC:
    cmp r4, r6
    ble .L0809380E
.L08093800:
    cmp r4, r1
    bne .L08093808
    subs r0, r4, #5
    b .L0809380A
.L08093808:
    subs r0, r4, #4
.L0809380A:
    lsls r0, r0, #4
    strh r0, [r5, #0x30]
.L0809380E:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080937CC

    thumb_func_start func_08093814
func_08093814: @ 0x08093814
    push {r4, r5, lr}
    movs r5, #0
    ldrh r0, [r0, #0x30]
    lsrs r4, r0, #4
    bl PrepGetUnitAmount
    subs r0, #1
    asrs r1, r0, #1
    cmp r4, #0
    ble .L0809382A
    movs r5, #1
.L0809382A:
    adds r0, r4, #5
    cmp r0, r1
    bge .L08093834
    movs r0, #2
    orrs r5, r0
.L08093834:
    adds r0, r5, #0
    bl SetUiSpinningArrowConfig
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08093814

    thumb_func_start ProcPrepUnit_OnInit
ProcPrepUnit_OnInit: @ 0x08093840
    push {r4, lr}
    adds r4, r0, #0
    bl MakePrepUnitList
    bl PrepGetLatestCharId
    bl UnitGetIndexInPrepList
    movs r1, #0
    strh r0, [r4, #0x2e]
    ldr r0, [r4, #0x14]
    adds r0, #0x2a
    ldrb r0, [r0]
    adds r2, r4, #0
    adds r2, #0x2a
    strb r0, [r2]
    ldr r0, [r4, #0x14]
    adds r0, #0x2b
    ldrb r0, [r0]
    subs r2, #1
    strb r0, [r2]
    ldr r0, [r4, #0x14]
    ldrh r0, [r0, #0x3c]
    strh r0, [r4, #0x30]
    ldrh r0, [r4, #0x2e]
    strh r0, [r4, #0x2c]
    adds r0, r4, #0
    adds r0, #0x37
    strb r1, [r0]
    pop {r4}
    pop {r0}
    bx r0
    func_end ProcPrepUnit_OnInit

    thumb_func_start ProcPrepUnit_InitScreen
ProcPrepUnit_InitScreen: @ 0x08093880
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r0, .L08093A58 @ =0x08CC3B18
    bl InitBgs
    ldr r4, .L08093A5C @ =gDispIo
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r4, #1]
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
    strb r0, [r4, #1]
    adds r0, r5, #0
    bl func_080937CC
    ldr r0, .L08093A60 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L08093A64 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L08093A68 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r4, #0xc]
    ands r0, r2
    movs r2, #2
    orrs r0, r2
    strb r0, [r4, #0xc]
    adds r0, r1, #0
    ldrb r3, [r4, #0x10]
    ands r0, r3
    orrs r0, r2
    strb r0, [r4, #0x10]
    ldrb r0, [r4, #0x14]
    ands r1, r0
    movs r0, #1
    orrs r1, r0
    strb r1, [r4, #0x14]
    movs r0, #3
    ldrb r1, [r4, #0x18]
    orrs r0, r1
    strb r0, [r4, #0x18]
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldrh r2, [r5, #0x30]
    subs r2, #0x18
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    movs r0, #3
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    bl func_080931A8
    bl func_08093208
    movs r1, #0x80
    lsls r1, r1, #7
    adds r0, r5, #0
    bl func_08093250
    movs r0, #7
    bl EnableBgSync
    adds r2, r4, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r3, [r2]
    ands r0, r3
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r1, r4, #0
    adds r1, #0x44
    movs r3, #0
    movs r0, #0xe
    strb r0, [r1]
    adds r1, #1
    movs r0, #8
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x46
    strb r3, [r0]
    ldr r0, .L08093A6C @ =0x0000FFE0
    ldrh r1, [r4, #0x3c]
    ands r0, r1
    ldr r1, .L08093A70 @ =0x0000E0FF
    ands r0, r1
    movs r3, #0x80
    lsls r3, r3, #4
    adds r1, r3, #0
    orrs r0, r1
    strh r0, [r4, #0x3c]
    movs r1, #0x21
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r3, [r2]
    ands r0, r3
    strb r0, [r2]
    adds r0, r4, #0
    adds r0, #0x3d
    ldrb r2, [r0]
    ands r1, r2
    strb r1, [r0]
    adds r0, r5, #0
    bl func_080932BC
    ldr r0, .L08093A74 @ =func_0809303C
    adds r1, r5, #0
    bl StartParallelWorker
    adds r0, r5, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    ldrh r1, [r5, #0x2e]
    movs r2, #1
    ands r2, r1
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #3
    adds r0, #0x70
    lsrs r1, r1, #1
    lsls r1, r1, #4
    ldrh r2, [r5, #0x30]
    subs r2, #0x18
    subs r1, r1, r2
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #7
    bl ShowSysHandCursor
    adds r0, r5, #0
    bl StartMenuScrollBar
    movs r0, #0xe2
    movs r1, #0x20
    bl PutMenuScrollBarAt
    ldrh r4, [r5, #0x30]
    bl PrepGetUnitAmount
    adds r2, r0, #0
    subs r2, #1
    lsrs r0, r2, #0x1f
    adds r2, r2, r0
    asrs r2, r2, #1
    adds r2, #1
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #0xa
    adds r1, r4, #0
    movs r3, #6
    bl UpdateMenuScrollBarConfig
    movs r0, #0x80
    lsls r0, r0, #2
    movs r1, #2
    bl InitMenuScrollBarImg
    movs r0, #0x20
    movs r1, #0x8c
    adds r2, r5, #0
    bl StartHelpPromptSprite
    ldrh r0, [r5, #0x2e]
    bl GetUnitFromPrepList
    bl func_080933C4
    ldrh r0, [r5, #0x2e]
    bl GetUnitFromPrepList
    bl func_080932F4
    bl func_08093734
    movs r4, #0
.L08093A24:
    ldrh r3, [r5, #0x30]
    lsrs r1, r3, #4
    adds r1, r1, r4
    adds r0, r5, #0
    bl func_08092F50
    adds r4, #1
    cmp r4, #5
    ble .L08093A24
    adds r0, r5, #0
    movs r1, #0
    bl func_080934BC
    adds r0, r5, #0
    bl StartGreenText
    ldr r0, .L08093A78 @ =0x06015000
    movs r1, #5
    bl LoadHelpBoxGfx
    bl PrepRestartMuralBackground
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08093A58: .4byte 0x08CC3B18
.L08093A5C: .4byte gDispIo
.L08093A60: .4byte gBg0Tm
.L08093A64: .4byte gBg1Tm
.L08093A68: .4byte gBg2Tm
.L08093A6C: .4byte 0x0000FFE0
.L08093A70: .4byte 0x0000E0FF
.L08093A74: .4byte func_0809303C
.L08093A78: .4byte 0x06015000
    func_end ProcPrepUnit_InitScreen

    thumb_func_start func_08093A7C
func_08093A7C: @ 0x08093A7C
    push {lr}
    bl EndMenuScrollBar
    bl EndAllParallelWorkers
    bl EndSysBlackBoxs
    bl EndSysHandCursor
    bl EndHelpPromptSprite
    bl EndUiSpinningArrows
    bl EndMuralBackground_
    pop {r0}
    bx r0
    func_end func_08093A7C

    thumb_func_start ProcPrepUnit_Idle
ProcPrepUnit_Idle: @ 0x08093AA0
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    ldrh r0, [r5, #0x2c]
    ldrh r1, [r5, #0x2e]
    cmp r0, r1
    beq .L08093AAE
    b .L08093CD2
.L08093AAE:
    ldr r3, .L08093AFC @ =gpKeySt
    ldr r1, [r3]
    ldrh r6, [r1, #6]
    adds r2, r5, #0
    adds r2, #0x36
    movs r4, #4
    strb r4, [r2]
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r7, [r1, #4]
    ands r0, r7
    cmp r0, #0
    beq .L08093ACE
    ldrh r6, [r1, #4]
    movs r0, #8
    strb r0, [r2]
.L08093ACE:
    ldr r0, [r3]
    ldrh r1, [r0, #8]
    movs r0, #8
    ands r0, r1
    cmp r0, #0
    beq .L08093B28
    adds r0, r5, #0
    adds r0, #0x29
    ldrb r0, [r0]
    cmp r0, #0
    bne .L08093B04
    ldr r0, .L08093B00 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L08093AF2
    b .L08093D4C
.L08093AF2:
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L08093D4C
    .align 2, 0
.L08093AFC: .4byte gpKeySt
.L08093B00: .4byte gPlaySt
.L08093B04:
    ldr r0, .L08093B20 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08093B16
    ldr r0, .L08093B24 @ =0x0000038A
    bl m4aSongNumStart
.L08093B16:
    adds r0, r5, #0
    movs r1, #0x63
    bl Proc_Goto
    b .L08093D4C
    .align 2, 0
.L08093B20: .4byte gPlaySt
.L08093B24: .4byte 0x0000038A
.L08093B28:
    adds r0, r4, #0
    ands r0, r1
    cmp r0, #0
    beq .L08093B54
    ldr r0, .L08093B4C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08093B42
    ldr r0, .L08093B50 @ =0x0000038A
    bl m4aSongNumStart
.L08093B42:
    adds r0, r5, #0
    movs r1, #3
    bl Proc_Goto
    b .L08093D4C
    .align 2, 0
.L08093B4C: .4byte gPlaySt
.L08093B50: .4byte 0x0000038A
.L08093B54:
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08093B68
    adds r0, r5, #0
    movs r1, #4
    bl Proc_Goto
    b .L08093D4C
.L08093B68:
    movs r2, #1
    adds r0, r2, #0
    ands r0, r1
    cmp r0, #0
    beq .L08093B8A
    adds r0, r5, #0
    bl func_08093690
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08093B80
    b .L08093D4C
.L08093B80:
    adds r0, r5, #0
    movs r1, #1
    bl func_080934BC
    b .L08093D4C
.L08093B8A:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L08093BB8
    ldr r0, .L08093BB0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08093BA4
    ldr r0, .L08093BB4 @ =0x0000038B
    bl m4aSongNumStart
.L08093BA4:
    adds r0, r5, #0
    movs r1, #0xa
    bl Proc_Goto
    b .L08093D4C
    .align 2, 0
.L08093BB0: .4byte gPlaySt
.L08093BB4: .4byte 0x0000038B
.L08093BB8:
    movs r0, #0x20
    ands r0, r6
    cmp r0, #0
    beq .L08093BCE
    ldrh r1, [r5, #0x2e]
    adds r0, r2, #0
    ands r0, r1
    cmp r0, #0
    beq .L08093BCE
    subs r0, r1, #1
    strh r0, [r5, #0x2e]
.L08093BCE:
    movs r0, #0x10
    ands r0, r6
    cmp r0, #0
    beq .L08093BF2
    movs r0, #1
    ldrh r1, [r5, #0x2e]
    ands r0, r1
    cmp r0, #0
    bne .L08093BF2
    ldrh r4, [r5, #0x2e]
    bl PrepGetUnitAmount
    subs r0, #1
    cmp r4, r0
    bge .L08093BF2
    ldrh r0, [r5, #0x2e]
    adds r0, #1
    strh r0, [r5, #0x2e]
.L08093BF2:
    movs r0, #0x40
    ands r0, r6
    cmp r0, #0
    beq .L08093C04
    ldrh r0, [r5, #0x2e]
    subs r0, #2
    cmp r0, #0
    blt .L08093C04
    strh r0, [r5, #0x2e]
.L08093C04:
    movs r0, #0x80
    ands r6, r0
    cmp r6, #0
    beq .L08093C20
    ldrh r4, [r5, #0x2e]
    adds r4, #2
    bl PrepGetUnitAmount
    subs r0, #1
    cmp r4, r0
    bgt .L08093C20
    ldrh r0, [r5, #0x2e]
    adds r0, #2
    strh r0, [r5, #0x2e]
.L08093C20:
    ldrh r3, [r5, #0x2c]
    ldrh r7, [r5, #0x2e]
    cmp r3, r7
    bne .L08093C2A
    b .L08093D4C
.L08093C2A:
    ldrh r0, [r5, #0x2e]
    bl GetUnitFromPrepList
    bl func_080933C4
    ldr r0, .L08093C98 @ =func_080933B4
    movs r1, #1
    adds r2, r5, #0
    bl StartParallelFiniteLoop
    ldr r0, .L08093C9C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08093C50
    ldr r0, .L08093CA0 @ =0x00000385
    bl m4aSongNumStart
.L08093C50:
    adds r0, r5, #0
    bl func_08093794
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08093CA4
    ldrh r0, [r5, #0x2e]
    ldrh r1, [r5, #0x2c]
    cmp r0, r1
    bhs .L08093C70
    ldrh r3, [r5, #0x30]
    lsrs r1, r3, #4
    subs r1, #1
    adds r0, r5, #0
    bl func_08092F50
.L08093C70:
    ldrh r7, [r5, #0x2e]
    ldrh r0, [r5, #0x2c]
    cmp r7, r0
    bls .L08093C84
    ldrh r3, [r5, #0x30]
    lsrs r1, r3, #4
    adds r1, #6
    adds r0, r5, #0
    bl func_08092F50
.L08093C84:
    movs r1, #1
    ldrh r7, [r5, #0x2e]
    ands r1, r7
    lsls r0, r1, #3
    subs r0, r0, r1
    lsls r0, r0, #3
    adds r0, #0x70
    bl func_080A94E4
    b .L08093CCA
    .align 2, 0
.L08093C98: .4byte func_080933B4
.L08093C9C: .4byte gPlaySt
.L08093CA0: .4byte 0x00000385
.L08093CA4:
    ldrh r1, [r5, #0x2e]
    strh r1, [r5, #0x2c]
    movs r2, #1
    ands r2, r1
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #3
    adds r0, #0x70
    lsls r1, r1, #0x10
    lsrs r1, r1, #0x11
    lsls r1, r1, #4
    ldrh r2, [r5, #0x30]
    subs r2, #0x18
    subs r1, r1, r2
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #7
    bl ShowSysHandCursor
.L08093CCA:
    ldrh r0, [r5, #0x2c]
    ldrh r1, [r5, #0x2e]
    cmp r0, r1
    beq .L08093D4C
.L08093CD2:
    ldrh r2, [r5, #0x2e]
    ldrh r1, [r5, #0x2c]
    cmp r2, r1
    bhs .L08093CE6
    adds r0, r5, #0
    adds r0, #0x36
    ldrh r3, [r5, #0x30]
    ldrb r0, [r0]
    subs r0, r3, r0
    strh r0, [r5, #0x30]
.L08093CE6:
    cmp r2, r1
    bls .L08093CF6
    adds r0, r5, #0
    adds r0, #0x36
    ldrh r7, [r5, #0x30]
    ldrb r0, [r0]
    adds r0, r7, r0
    strh r0, [r5, #0x30]
.L08093CF6:
    ldrh r1, [r5, #0x30]
    movs r0, #0xf
    ands r0, r1
    cmp r0, #0
    bne .L08093D1C
    lsrs r0, r1, #4
    subs r0, #1
    bl func_08093014
    ldrh r1, [r5, #0x30]
    lsrs r0, r1, #4
    adds r0, #6
    bl func_08093014
    adds r0, r5, #0
    bl func_08093814
    ldrh r0, [r5, #0x2e]
    strh r0, [r5, #0x2c]
.L08093D1C:
    ldrh r2, [r5, #0x30]
    subs r2, #0x18
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    ldrh r4, [r5, #0x30]
    bl PrepGetUnitAmount
    adds r2, r0, #0
    subs r2, #1
    lsrs r0, r2, #0x1f
    adds r2, r2, r0
    asrs r2, r2, #1
    adds r2, #1
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #0xa
    adds r1, r4, #0
    movs r3, #6
    bl UpdateMenuScrollBarConfig
.L08093D4C:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end ProcPrepUnit_Idle

    thumb_func_start func_08093D54
func_08093D54: @ 0x08093D54
    push {r4, lr}
    adds r4, r0, #0
    ldrh r0, [r4, #0x34]
    adds r0, #4
    strh r0, [r4, #0x34]
    ldrh r1, [r4, #0x30]
    adds r1, #4
    strh r1, [r4, #0x30]
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    cmp r0, #0x20
    bne .L08093D72
    adds r0, r4, #0
    bl Proc_Break
.L08093D72:
    ldrh r2, [r4, #0x30]
    subs r2, #0x18
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    ldrh r1, [r4, #0x30]
    movs r0, #0xf
    ands r0, r1
    cmp r0, #0
    bne .L08093D94
    lsrs r0, r1, #4
    subs r0, #1
    bl func_08093014
.L08093D94:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08093D54

    thumb_func_start func_08093D9C
func_08093D9C: @ 0x08093D9C
    push {r4, lr}
    adds r4, r0, #0
    ldrh r1, [r4, #0x30]
    movs r0, #0xf
    ands r0, r1
    cmp r0, #0
    bne .L08093DB4
    lsrs r1, r1, #4
    subs r1, #1
    adds r0, r4, #0
    bl func_08092F50
.L08093DB4:
    ldrh r0, [r4, #0x34]
    subs r0, #4
    strh r0, [r4, #0x34]
    ldrh r1, [r4, #0x30]
    subs r1, #4
    strh r1, [r4, #0x30]
    lsls r0, r0, #0x10
    cmp r0, #0
    bne .L08093DCC
    adds r0, r4, #0
    bl Proc_Break
.L08093DCC:
    ldrh r2, [r4, #0x30]
    subs r2, #0x18
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08093D9C

    thumb_func_start func_08093DE4
func_08093DE4: @ 0x08093DE4
    bx lr
    func_end func_08093DE4

    thumb_func_start func_08093DE8
func_08093DE8: @ 0x08093DE8
    push {lr}
    bl func_08093DE4
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0xd0
    movs r1, #0x68
    movs r2, #0
    bl ShowSysHandCursor
    pop {r0}
    bx r0
    func_end func_08093DE8

    thumb_func_start func_08093E00
func_08093E00: @ 0x08093E00
    push {lr}
    adds r3, r0, #0
    ldrh r1, [r3, #0x2e]
    movs r2, #1
    ands r2, r1
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #3
    adds r0, #0x70
    lsrs r1, r1, #1
    lsls r1, r1, #4
    ldrh r2, [r3, #0x30]
    subs r2, #0x18
    subs r1, r1, r2
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #7
    bl ShowSysHandCursor
    pop {r0}
    bx r0
    func_end func_08093E00

    thumb_func_start func_08093E2C
func_08093E2C: @ 0x08093E2C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08093E80 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08093E52
    ldr r0, .L08093E84 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08093E52
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
.L08093E52:
    ldr r0, .L08093E80 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x40
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L08093E78
    ldr r0, .L08093E84 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08093E72
    ldr r0, .L08093E88 @ =0x00000385
    bl m4aSongNumStart
.L08093E72:
    adds r0, r4, #0
    bl Proc_Break
.L08093E78:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08093E80: .4byte gpKeySt
.L08093E84: .4byte gPlaySt
.L08093E88: .4byte 0x00000385
    func_end func_08093E2C

    thumb_func_start ProcPrepUnit_OnEnd
ProcPrepUnit_OnEnd: @ 0x08093E8C
    push {lr}
    ldr r2, [r0, #0x14]
    ldrh r1, [r0, #0x30]
    strh r1, [r2, #0x3c]
    ldr r1, [r0, #0x14]
    adds r2, r0, #0
    adds r2, #0x29
    ldrb r2, [r2]
    adds r1, #0x2b
    strb r2, [r1]
    ldrh r0, [r0, #0x2e]
    bl GetUnitFromPrepList
    ldr r0, [r0]
    ldrb r0, [r0, #4]
    bl PrepSetLatestCharId
    bl EndMuralBackground_
    pop {r0}
    bx r0
    func_end ProcPrepUnit_OnEnd

    thumb_func_start ProcPrepUnit_OnGameStart
ProcPrepUnit_OnGameStart: @ 0x08093EB8
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x14]
    adds r0, #0x36
    movs r5, #1
    strb r5, [r0]
    ldr r0, [r4, #0x14]
    movs r1, #6
    bl Proc_Goto
    adds r4, #0x37
    strb r5, [r4]
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end ProcPrepUnit_OnGameStart

    thumb_func_start func_08093ED8
func_08093ED8: @ 0x08093ED8
    push {r4, lr}
    adds r4, r0, #0
    ldrh r0, [r4, #0x2e]
    bl GetUnitFromPrepList
    ldr r0, [r0]
    ldrb r0, [r0, #4]
    bl PrepSetLatestCharId
    adds r0, r4, #0
    bl func_0808AB0C
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08093ED8

    thumb_func_start func_08093EF8
func_08093EF8: @ 0x08093EF8
    push {r4, r5, lr}
    adds r4, r0, #0
    bl PrepGetLatestUnitIndex
    movs r1, #0
    strh r0, [r4, #0x2c]
    strh r0, [r4, #0x2e]
    adds r4, #0x29
    strb r1, [r4]
    movs r5, #1
.L08093F0C:
    adds r0, r5, #0
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L08093F2E
    ldr r0, [r1]
    cmp r0, #0
    beq .L08093F2E
    ldr r0, [r1, #0xc]
    ldr r1, .L08093F3C @ =0x0001000C
    ands r0, r1
    cmp r0, #0
    bne .L08093F2E
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
.L08093F2E:
    adds r5, #1
    cmp r5, #0x3f
    ble .L08093F0C
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08093F3C: .4byte 0x0001000C
    func_end func_08093EF8

    thumb_func_start PrepUnitDisableDisp
PrepUnitDisableDisp: @ 0x08093F40
    ldr r2, .L08093F60 @ =gDispIo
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
    bx lr
    .align 2, 0
.L08093F60: .4byte gDispIo
    func_end PrepUnitDisableDisp

    thumb_func_start PrepUnitEnableDisp
PrepUnitEnableDisp: @ 0x08093F64
    ldr r2, .L08093F80 @ =gDispIo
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
.L08093F80: .4byte gDispIo
    func_end PrepUnitEnableDisp

    thumb_func_start func_08093F84
func_08093F84: @ 0x08093F84
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #0x11
    bl SetStatScreenExcludedUnitFlags
    ldrh r0, [r4, #0x2e]
    bl GetUnitFromPrepList
    adds r1, r4, #0
    bl StartStatScreen
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08093F84

    thumb_func_start func_08093FA0
func_08093FA0: @ 0x08093FA0
    push {r4, lr}
    adds r4, r0, #0
    bl MakePrepUnitList
    bl GetLatestUnitIndexInPrepListByUId
    strh r0, [r4, #0x2c]
    strh r0, [r4, #0x2e]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08093FA0
