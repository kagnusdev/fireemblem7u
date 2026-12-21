    .include "asm_prelude.inc"

    thumb_func_start func_08093FB8
func_08093FB8: @ 0x08093FB8
    push {r4, r5, r6, lr}
    adds r6, r2, #0
    lsls r1, r1, #1
    adds r4, r0, #0
    adds r4, #0x1e
    adds r4, r4, r1
    ldrh r5, [r4]
    lsls r3, r3, #1
    adds r1, r6, #0
    adds r1, #0x1e
    adds r1, r1, r3
    ldrh r2, [r1]
    strh r2, [r4]
    strh r5, [r1]
    bl UnitRemoveInvalidItems
    adds r0, r6, #0
    bl UnitRemoveInvalidItems
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_08093FB8

    thumb_func_start func_08093FE4
func_08093FE4: @ 0x08093FE4
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r5, [r4, #0x34]
    ldr r0, .L08094044 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x20
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L0809405E
    movs r0, #8
    ands r0, r5
    cmp r0, #0
    beq .L0809405E
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r2, r0, #0
    ldr r3, [r4, #0x38]
    cmp r3, #0xff
    beq .L0809402E
    ldr r0, [r4, #0x3c]
    cmp r0, #0xff
    bne .L0809402E
    ldr r0, [r4, #0x34]
    adds r0, #8
    asrs r0, r0, #3
    movs r1, #1
    ands r0, r1
    asrs r1, r3, #3
    cmp r0, r1
    beq .L0809402E
    movs r0, #5
    cmp r2, #5
    beq .L0809402C
    adds r0, r2, #1
.L0809402C:
    adds r2, r0, #0
.L0809402E:
    cmp r2, #0
    ble .L0809405E
    ldr r1, [r4, #0x34]
    movs r0, #7
    ands r0, r1
    cmp r2, r0
    ble .L08094048
    adds r0, r1, #0
    subs r0, #8
    b .L0809404A
    .align 2, 0
.L08094044: .4byte gpKeySt
.L08094048:
    subs r0, r2, #1
.L0809404A:
    str r0, [r4, #0x34]
    ldr r0, .L080940B8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809405E
    ldr r0, .L080940BC @ =0x00000387
    bl m4aSongNumStart
.L0809405E:
    ldr r0, .L080940C0 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x10
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L080940DA
    ldr r0, [r4, #0x34]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    bne .L080940DA
    ldr r0, [r4, #0x30]
    bl GetUnitItemCount
    adds r2, r0, #0
    ldr r3, [r4, #0x38]
    cmp r3, #0xff
    beq .L080940A4
    ldr r0, [r4, #0x3c]
    cmp r0, #0xff
    bne .L080940A4
    ldr r0, [r4, #0x34]
    adds r0, #8
    asrs r0, r0, #3
    movs r1, #1
    ands r0, r1
    asrs r1, r3, #3
    cmp r0, r1
    beq .L080940A4
    movs r0, #5
    cmp r2, #5
    beq .L080940A2
    adds r0, r2, #1
.L080940A2:
    adds r2, r0, #0
.L080940A4:
    cmp r2, #0
    ble .L080940DA
    ldr r1, [r4, #0x34]
    movs r0, #7
    ands r0, r1
    cmp r2, r0
    ble .L080940C4
    adds r0, r1, #0
    adds r0, #8
    b .L080940C6
    .align 2, 0
.L080940B8: .4byte gPlaySt
.L080940BC: .4byte 0x00000387
.L080940C0: .4byte gpKeySt
.L080940C4:
    adds r0, r2, #7
.L080940C6:
    str r0, [r4, #0x34]
    ldr r0, .L08094140 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080940DA
    ldr r0, .L08094144 @ =0x00000387
    bl m4aSongNumStart
.L080940DA:
    ldr r0, .L08094148 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x40
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L0809417A
    ldr r0, [r4, #0x34]
    asrs r0, r0, #3
    lsls r0, r0, #2
    adds r1, r4, #0
    adds r1, #0x2c
    adds r1, r1, r0
    ldr r0, [r1]
    bl GetUnitItemCount
    adds r3, r0, #0
    ldr r1, [r4, #0x38]
    cmp r1, #0xff
    beq .L0809411C
    ldr r0, [r4, #0x3c]
    cmp r0, #0xff
    bne .L0809411C
    ldr r0, [r4, #0x34]
    asrs r0, r0, #3
    asrs r1, r1, #3
    cmp r0, r1
    beq .L0809411C
    movs r0, #5
    cmp r3, #5
    beq .L0809411A
    adds r0, r3, #1
.L0809411A:
    adds r3, r0, #0
.L0809411C:
    ldr r2, [r4, #0x34]
    movs r0, #7
    ands r0, r2
    cmp r0, #0
    ble .L08094150
    subs r0, r2, #1
    str r0, [r4, #0x34]
    ldr r0, .L08094140 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809417A
    ldr r0, .L0809414C @ =0x00000386
    bl m4aSongNumStart
    b .L0809417A
    .align 2, 0
.L08094140: .4byte gPlaySt
.L08094144: .4byte 0x00000387
.L08094148: .4byte gpKeySt
.L0809414C: .4byte 0x00000386
.L08094150:
    ldr r0, .L080941E0 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x40
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0809417A
    movs r0, #8
    ands r2, r0
    adds r0, r2, r3
    subs r0, #1
    str r0, [r4, #0x34]
    ldr r0, .L080941E4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809417A
    ldr r0, .L080941E8 @ =0x00000386
    bl m4aSongNumStart
.L0809417A:
    ldr r0, .L080941E0 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x80
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L08094212
    ldr r0, [r4, #0x34]
    asrs r0, r0, #3
    lsls r0, r0, #2
    adds r1, r4, #0
    adds r1, #0x2c
    adds r1, r1, r0
    ldr r0, [r1]
    bl GetUnitItemCount
    adds r3, r0, #0
    ldr r1, [r4, #0x38]
    cmp r1, #0xff
    beq .L080941BC
    ldr r0, [r4, #0x3c]
    cmp r0, #0xff
    bne .L080941BC
    ldr r0, [r4, #0x34]
    asrs r0, r0, #3
    asrs r1, r1, #3
    cmp r0, r1
    beq .L080941BC
    movs r0, #5
    cmp r3, #5
    beq .L080941BA
    adds r0, r3, #1
.L080941BA:
    adds r3, r0, #0
.L080941BC:
    ldr r2, [r4, #0x34]
    movs r0, #7
    ands r0, r2
    subs r1, r3, #1
    cmp r0, r1
    bge .L080941EC
    adds r0, r2, #1
    str r0, [r4, #0x34]
    ldr r0, .L080941E4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08094212
    ldr r0, .L080941E8 @ =0x00000386
    bl m4aSongNumStart
    b .L08094212
    .align 2, 0
.L080941E0: .4byte gpKeySt
.L080941E4: .4byte gPlaySt
.L080941E8: .4byte 0x00000386
.L080941EC:
    ldr r0, .L0809421C @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x80
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08094212
    movs r0, #8
    ands r2, r0
    str r2, [r4, #0x34]
    ldr r0, .L08094220 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08094212
    ldr r0, .L08094224 @ =0x00000386
    bl m4aSongNumStart
.L08094212:
    ldr r0, [r4, #0x34]
    cmp r5, r0
    bne .L08094228
    movs r0, #0
    b .L0809422A
    .align 2, 0
.L0809421C: .4byte gpKeySt
.L08094220: .4byte gPlaySt
.L08094224: .4byte 0x00000386
.L08094228:
    movs r0, #1
.L0809422A:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_08093FE4

    thumb_func_start func_08094230
func_08094230: @ 0x08094230
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x18
    adds r4, r0, #0
    mov sb, r1
    mov sl, r2
    lsls r3, r3, #0x18
    lsrs r3, r3, #0x18
    str r3, [sp, #8]
    movs r1, #0xb
    movs r2, #9
    movs r3, #0
    bl TmFillRect_thm
    mov r0, sl
    bl GetUnitItemCount
    str r0, [sp, #0x10]
    movs r0, #0
    str r0, [sp, #0xc]
    ldr r1, [sp, #0x10]
    cmp r0, r1
    bge .L08094304
    adds r0, r4, #4
    str r0, [sp, #0x14]
    mov r8, r4
.L0809426A:
    ldr r0, [sp, #0xc]
    lsls r1, r0, #1
    mov r0, sl
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r6, [r0]
    ldr r1, [sp, #8]
    cmp r1, #0
    beq .L08094286
    mov r0, sl
    adds r1, r6, #0
    bl func_0802803C
    b .L0809428E
.L08094286:
    mov r0, sl
    adds r1, r6, #0
    bl IsItemDisplayUsable
.L0809428E:
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
    mov r0, sb
    bl ClearText
    adds r0, r6, #0
    bl GetItemName
    adds r1, r0, #0
    movs r2, #0
    lsls r0, r4, #0x18
    asrs r5, r0, #0x18
    cmp r5, #0
    bne .L080942AC
    movs r2, #1
.L080942AC:
    movs r0, #0
    str r0, [sp]
    str r1, [sp, #4]
    mov r0, sb
    ldr r1, [sp, #0x14]
    movs r3, #0
    bl PutDrawText
    mov r4, r8
    adds r4, #0x16
    movs r7, #1
    cmp r5, #0
    beq .L080942C8
    movs r7, #2
.L080942C8:
    adds r0, r6, #0
    bl GetItemUses
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r7, #0
    bl PutNumberOrBlank
    adds r0, r6, #0
    bl GetItemIconId
    adds r1, r0, #0
    mov r0, r8
    movs r2, #0x80
    lsls r2, r2, #7
    bl PutIcon
    movs r0, #8
    add sb, r0
    ldr r1, [sp, #0x14]
    adds r1, #0x80
    str r1, [sp, #0x14]
    movs r0, #0x80
    add r8, r0
    ldr r1, [sp, #0xc]
    adds r1, #1
    str r1, [sp, #0xc]
    ldr r0, [sp, #0x10]
    cmp r1, r0
    blt .L0809426A
.L08094304:
    add sp, #0x18
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08094230

    thumb_func_start func_08094314
func_08094314: @ 0x08094314
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    adds r7, r1, #0
    adds r0, r7, #0
    bl GetUnitItemCount
    adds r6, r0, #0
    movs r5, #0
    cmp r5, r6
    bge .L0809434A
.L08094328:
    lsls r1, r5, #1
    adds r0, r7, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r0, [r0]
    bl GetItemIconId
    adds r1, r0, #0
    adds r0, r4, #0
    movs r2, #0x80
    lsls r2, r2, #7
    bl PutIcon
    adds r4, #0x80
    adds r5, #1
    cmp r5, r6
    blt .L08094328
.L0809434A:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08094314

    thumb_func_start func_08094350
func_08094350: @ 0x08094350
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #0x28
    mov r8, r0
    add r1, sp, #8
    ldr r0, .L08094448 @ =0x0840F3C4
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3}
    stm r1!, {r2, r3}
    ldr r0, .L0809444C @ =0x08CC3B18
    ldrh r0, [r0]
    bl InitBgs
    add r0, sp, #8
    bl SetFaceConfig
    ldr r3, .L08094450 @ =gDispIo
    movs r2, #4
    rsbs r2, r2, #0
    adds r0, r2, #0
    ldrb r4, [r3, #0xc]
    ands r0, r4
    movs r1, #1
    orrs r0, r1
    strb r0, [r3, #0xc]
    adds r0, r2, #0
    ldrb r1, [r3, #0x10]
    ands r0, r1
    movs r1, #2
    orrs r0, r1
    strb r0, [r3, #0x10]
    ldrb r4, [r3, #0x14]
    ands r2, r4
    strb r2, [r3, #0x14]
    movs r0, #3
    ldrb r1, [r3, #0x18]
    orrs r0, r1
    strb r0, [r3, #0x18]
    movs r0, #0
    bl GetBgTilemap
    movs r1, #0
    bl TmFill
    movs r0, #1
    bl GetBgTilemap
    movs r1, #0
    bl TmFill
    movs r0, #2
    bl GetBgTilemap
    movs r1, #0
    bl TmFill
    bl ResetText
    bl InitIcons
    bl UnpackUiWindowFrameGraphics
    bl ApplySystemObjectsGraphics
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
    ldr r0, .L08094454 @ =0x06014000
    movs r1, #1
    rsbs r1, r1, #0
    bl LoadHelpBoxGfx
    movs r0, #4
    bl ApplyIconPalettes
    bl PrepRestartMuralBackground
    ldr r0, .L08094458 @ =0x02012A20
    adds r6, r0, #0
    adds r6, #0x28
    adds r5, r0, #0
    movs r4, #4
.L08094416:
    adds r0, r5, #0
    movs r1, #7
    bl InitTextDb
    adds r0, r6, #0
    movs r1, #7
    bl InitTextDb
    adds r6, #8
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L08094416
    movs r0, #0xff
    mov r2, r8
    str r0, [r2, #0x38]
    ldr r1, [r2, #0x40]
    movs r0, #1
    rsbs r0, r0, #0
    cmp r1, r0
    beq .L0809445C
    adds r0, r1, #0
    adds r0, #8
    str r0, [r2, #0x34]
    b .L08094476
    .align 2, 0
.L08094448: .4byte 0x0840F3C4
.L0809444C: .4byte 0x08CC3B18
.L08094450: .4byte gDispIo
.L08094454: .4byte 0x06014000
.L08094458: .4byte 0x02012A20
.L0809445C:
    mov r3, r8
    ldr r0, [r3, #0x2c]
    bl GetUnitItemCount
    cmp r0, #0
    bne .L08094470
    movs r0, #8
    mov r4, r8
    str r0, [r4, #0x34]
    b .L08094476
.L08094470:
    movs r0, #0
    mov r1, r8
    str r0, [r1, #0x34]
.L08094476:
    movs r0, #0xff
    mov r2, r8
    str r0, [r2, #0x3c]
    ldr r0, [r2, #0x2c]
    bl GetUnitPortraitId
    adds r1, r0, #0
    movs r4, #4
    rsbs r4, r4, #0
    ldr r0, .L08094614 @ =0x00000203
    str r0, [sp]
    movs r0, #0
    movs r2, #0x40
    adds r3, r4, #0
    bl StartBmFace
    mov r3, r8
    ldr r0, [r3, #0x30]
    bl GetUnitPortraitId
    adds r1, r0, #0
    ldr r0, .L08094618 @ =0x00000202
    str r0, [sp]
    movs r0, #1
    movs r2, #0xae
    adds r3, r4, #0
    bl StartBmFace
    movs r6, #0
    str r6, [sp]
    movs r0, #1
    movs r1, #8
    movs r2, #0xe
    movs r3, #0xc
    bl DrawUiFrame2
    str r6, [sp]
    movs r0, #0xf
    movs r1, #8
    movs r2, #0xe
    movs r3, #0xc
    bl DrawUiFrame2
    movs r0, #7
    bl EnableBgSync
    mov r4, r8
    ldr r0, [r4, #0x2c]
    ldr r0, [r0]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r7, r0, #0
    bl GetStringTextLen
    adds r3, r0, #0
    movs r4, #0x30
    subs r3, r4, r3
    lsrs r0, r3, #0x1f
    adds r3, r3, r0
    asrs r3, r3, #1
    ldr r0, .L0809461C @ =gBg0Tm
    mov sb, r0
    movs r5, #6
    str r5, [sp]
    str r7, [sp, #4]
    movs r0, #0
    mov r1, sb
    movs r2, #0
    bl PutDrawText
    mov r1, r8
    ldr r0, [r1, #0x30]
    ldr r0, [r0]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r7, r0, #0
    bl GetStringTextLen
    subs r4, r4, r0
    lsrs r0, r4, #0x1f
    adds r4, r4, r0
    asrs r4, r4, #1
    mov r1, sb
    adds r1, #0x30
    str r5, [sp]
    str r7, [sp, #4]
    movs r0, #0
    movs r2, #0
    adds r3, r4, #0
    bl PutDrawText
    movs r0, #0x91
    lsls r0, r0, #2
    add r0, sb
    ldr r4, .L08094620 @ =0x02012A20
    mov r3, r8
    ldr r2, [r3, #0x2c]
    adds r1, r4, #0
    movs r3, #0
    bl func_08094230
    movs r0, #0x98
    lsls r0, r0, #2
    add r0, sb
    adds r4, #0x28
    mov r1, r8
    ldr r2, [r1, #0x30]
    adds r1, r4, #0
    movs r3, #0
    bl func_08094230
    mov r0, r8
    bl StartUiCursorHand
    mov r0, r8
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    mov r2, r8
    ldr r1, [r2, #0x34]
    asrs r2, r1, #3
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #4
    adds r0, #0x10
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #4
    adds r1, #0x48
    movs r5, #0x80
    lsls r5, r5, #4
    movs r2, #0xb
    adds r3, r5, #0
    bl ShowSysHandCursor
    movs r0, #0xc8
    movs r1, #0x90
    mov r2, r8
    bl StartHelpPromptSprite
    movs r1, #0xe0
    lsls r1, r1, #4
    movs r3, #0xc0
    lsls r3, r3, #4
    movs r0, #0x80
    lsls r0, r0, #3
    str r0, [sp]
    mov r4, r8
    str r4, [sp, #4]
    movs r0, #0xd
    movs r2, #0xf
    bl StartSysBrownBox
    movs r1, #0x28
    rsbs r1, r1, #0
    movs r4, #1
    rsbs r4, r4, #0
    movs r0, #0
    adds r2, r4, #0
    movs r3, #1
    bl EnableSysBrownBox
    movs r0, #1
    movs r1, #0xb8
    adds r2, r4, #0
    movs r3, #0
    bl EnableSysBrownBox
    ldr r3, .L08094624 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r1, r3, #0
    adds r1, #0x44
    movs r0, #0xe
    strb r0, [r1]
    adds r1, #1
    movs r0, #4
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x46
    strb r6, [r0]
    ldr r0, .L08094628 @ =0x0000FFE0
    ldrh r2, [r3, #0x3c]
    ands r0, r2
    ldr r1, .L0809462C @ =0x0000E0FF
    ands r0, r1
    orrs r0, r5
    strh r0, [r3, #0x3c]
    add sp, #0x28
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08094614: .4byte 0x00000203
.L08094618: .4byte 0x00000202
.L0809461C: .4byte gBg0Tm
.L08094620: .4byte 0x02012A20
.L08094624: .4byte gDispIo
.L08094628: .4byte 0x0000FFE0
.L0809462C: .4byte 0x0000E0FF
    func_end func_08094350

    thumb_func_start func_08094630
func_08094630: @ 0x08094630
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    ldr r2, [r6, #0x3c]
    cmp r2, #0xff
    beq .L0809465C
    ldr r0, .L08094658 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    bne .L08094650
    b .L080948C4
.L08094650:
    bl CloseHelpBox
    movs r0, #0xff
    b .L08094924
    .align 2, 0
.L08094658: .4byte gpKeySt
.L0809465C:
    ldr r0, .L08094698 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L0809469C
    ldr r2, [r6, #0x34]
    asrs r3, r2, #3
    lsls r1, r3, #2
    adds r0, r6, #0
    adds r0, #0x2c
    adds r0, r0, r1
    ldr r0, [r0]
    movs r4, #7
    ands r4, r2
    lsls r1, r4, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    bne .L0809468C
    b .L08094926
.L0809468C:
    lsls r0, r3, #3
    subs r0, r0, r3
    lsls r0, r0, #4
    adds r0, #0x10
    lsls r1, r4, #4
    b .L0809491C
    .align 2, 0
.L08094698: .4byte gpKeySt
.L0809469C:
    ldr r4, [r6, #0x38]
    cmp r4, #0xff
    bne .L080946A4
    b .L08094804
.L080946A4:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    bne .L080946AE
    b .L080947B8
.L080946AE:
    asrs r0, r4, #3
    lsls r0, r0, #2
    adds r7, r6, #0
    adds r7, #0x2c
    adds r0, r7, r0
    ldr r0, [r0]
    movs r1, #7
    mov r8, r1
    ands r4, r1
    ldr r3, [r6, #0x34]
    asrs r1, r3, #3
    lsls r1, r1, #2
    adds r1, r7, r1
    ldr r2, [r1]
    mov r1, r8
    ands r3, r1
    adds r1, r4, #0
    bl func_08090DEC
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080946F0
    movs r1, #1
    rsbs r1, r1, #0
    ldr r2, .L080946EC @ =0x000003AE
    adds r0, r1, #0
    adds r3, r6, #0
    bl func_08090D20
    b .L08094926
    .align 2, 0
.L080946EC: .4byte 0x000003AE
.L080946F0:
    ldr r1, [r6, #0x38]
    asrs r0, r1, #3
    lsls r0, r0, #2
    adds r0, r7, r0
    ldr r0, [r0]
    mov r2, r8
    ands r1, r2
    ldr r3, [r6, #0x34]
    asrs r2, r3, #3
    lsls r2, r2, #2
    adds r2, r7, r2
    ldr r2, [r2]
    mov r4, r8
    ands r3, r4
    bl func_08093FB8
    ldr r4, .L08094754 @ =0x02022EA4
    ldr r5, .L08094758 @ =0x02012A20
    ldr r2, [r6, #0x2c]
    adds r0, r4, #0
    adds r1, r5, #0
    movs r3, #0
    bl func_08094230
    adds r4, #0x1c
    adds r5, #0x28
    ldr r2, [r6, #0x30]
    adds r0, r4, #0
    adds r1, r5, #0
    movs r3, #0
    bl func_08094230
    movs r0, #1
    bl EnableBgSync
    ldr r0, [r6, #0x38]
    asrs r0, r0, #3
    lsls r0, r0, #2
    adds r0, r7, r0
    ldr r0, [r0]
    bl GetUnitItemCount
    adds r2, r0, #0
    cmp r2, #0
    bne .L0809475C
    ldr r0, [r6, #0x38]
    adds r0, #8
    movs r1, #8
    ands r0, r1
    b .L08094770
    .align 2, 0
.L08094754: .4byte 0x02022EA4
.L08094758: .4byte 0x02012A20
.L0809475C:
    ldr r1, [r6, #0x38]
    adds r0, r1, #0
    mov r3, r8
    ands r0, r3
    cmp r2, r0
    bgt .L08094772
    movs r0, #8
    ands r1, r0
    adds r0, r1, r2
    subs r0, #1
.L08094770:
    str r0, [r6, #0x38]
.L08094772:
    ldr r0, .L080947B0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08094784
    ldr r0, .L080947B4 @ =0x0000038A
    bl m4aSongNumStart
.L08094784:
    movs r0, #0
    bl DisableUiCursorHand
    ldr r1, [r6, #0x38]
    str r1, [r6, #0x34]
    movs r0, #0xff
    str r0, [r6, #0x38]
    asrs r2, r1, #3
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #4
    adds r0, #0x10
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #0xb
    bl ShowSysHandCursor
    b .L08094926
    .align 2, 0
.L080947B0: .4byte gPlaySt
.L080947B4: .4byte 0x0000038A
.L080947B8:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    bne .L080947C2
    b .L080948C4
.L080947C2:
    str r4, [r6, #0x34]
    str r2, [r6, #0x38]
    asrs r1, r4, #3
    lsls r0, r1, #3
    subs r0, r0, r1
    lsls r0, r0, #4
    adds r0, #0x10
    movs r1, #7
    ands r4, r1
    lsls r1, r4, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #0xb
    bl ShowSysHandCursor
    ldr r0, .L080947FC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080947F4
    ldr r0, .L08094800 @ =0x0000038B
    bl m4aSongNumStart
.L080947F4:
    movs r0, #0
    bl DisableUiCursorHand
    b .L08094926
    .align 2, 0
.L080947FC: .4byte gPlaySt
.L08094800: .4byte 0x0000038B
.L08094804:
    movs r2, #1
    adds r0, r2, #0
    ands r0, r1
    cmp r0, #0
    beq .L08094898
    ldr r0, [r6, #0x34]
    asrs r0, r0, #3
    adds r0, #1
    ands r0, r2
    lsls r0, r0, #2
    adds r1, r6, #0
    adds r1, #0x2c
    adds r1, r1, r0
    ldr r0, [r1]
    bl GetUnitItemCount
    adds r4, r0, #0
    ldr r2, [r6, #0x34]
    str r2, [r6, #0x38]
    asrs r0, r2, #3
    lsls r1, r0, #3
    subs r1, r1, r0
    lsls r1, r1, #4
    adds r1, #0x10
    movs r0, #7
    ands r2, r0
    lsls r2, r2, #4
    adds r2, #0x48
    movs r0, #0
    movs r3, #0
    bl SetUiCursorHandConfig
    cmp r4, #4
    bgt .L08094854
    ldr r0, [r6, #0x34]
    adds r0, #8
    movs r1, #8
    ands r0, r1
    adds r0, r0, r4
    b .L0809485C
.L08094854:
    ldr r0, [r6, #0x34]
    adds r0, #8
    movs r1, #0xf
    ands r0, r1
.L0809485C:
    str r0, [r6, #0x34]
    ldr r1, [r6, #0x34]
    asrs r2, r1, #3
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #4
    adds r0, #0x10
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #0xb
    bl ShowSysHandCursor
    ldr r0, .L08094890 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08094926
    ldr r0, .L08094894 @ =0x0000038A
    bl m4aSongNumStart
    b .L08094926
    .align 2, 0
.L08094890: .4byte gPlaySt
.L08094894: .4byte 0x0000038A
.L08094898:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080948C4
    adds r0, r6, #0
    bl Proc_Break
    ldr r0, .L080948BC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08094926
    ldr r0, .L080948C0 @ =0x0000038B
    bl m4aSongNumStart
    b .L08094926
    .align 2, 0
.L080948BC: .4byte gPlaySt
.L080948C0: .4byte 0x0000038B
.L080948C4:
    adds r0, r6, #0
    bl func_08093FE4
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08094926
    ldr r1, [r6, #0x34]
    asrs r2, r1, #3
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #4
    adds r0, #0x10
    movs r5, #7
    ands r1, r5
    lsls r1, r1, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #0xb
    bl ShowSysHandCursor
    ldr r0, [r6, #0x3c]
    cmp r0, #0xff
    beq .L08094926
    ldr r2, [r6, #0x34]
    asrs r4, r2, #3
    lsls r1, r4, #2
    adds r0, r6, #0
    adds r0, #0x2c
    adds r0, r0, r1
    ldr r0, [r0]
    adds r3, r5, #0
    ands r3, r2
    lsls r1, r3, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    beq .L08094926
    lsls r0, r4, #3
    subs r0, r0, r4
    lsls r0, r0, #4
    adds r0, #0x10
    lsls r1, r3, #4
.L0809491C:
    adds r1, #0x48
    bl StartItemHelpBox
    ldr r0, [r6, #0x34]
.L08094924:
    str r0, [r6, #0x3c]
.L08094926:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08094630

    thumb_func_start func_08094930
func_08094930: @ 0x08094930
    push {lr}
    bl EndMuralBackground_
    movs r0, #0
    bl EndFaceById
    movs r0, #1
    bl EndFaceById
    pop {r0}
    bx r0
    func_end func_08094930

    thumb_func_start func_08094948
func_08094948: @ 0x08094948
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r1, r2, #0
    ldr r0, .L08094968 @ =0x08CC49E4
    bl Proc_StartBlocking
    str r4, [r0, #0x2c]
    str r5, [r0, #0x30]
    movs r1, #1
    rsbs r1, r1, #0
    str r1, [r0, #0x40]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08094968: .4byte 0x08CC49E4
    func_end func_08094948

    thumb_func_start func_0809496C
func_0809496C: @ 0x0809496C
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r6, r2, #0
    adds r1, r3, #0
    ldr r0, .L08094988 @ =0x08CC49E4
    bl Proc_StartBlocking
    str r4, [r0, #0x2c]
    str r5, [r0, #0x30]
    str r6, [r0, #0x40]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08094988: .4byte 0x08CC49E4
    func_end func_0809496C
