    .include "asm_prelude.inc"

    thumb_func_start func_080867F8
func_080867F8: @ 0x080867F8
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08086814 @ =0x06014800
    movs r1, #9
    bl LoadHelpBoxGfx
    ldr r0, .L08086818 @ =0x08CE5D74
    adds r1, r4, #0
    bl StartMovingHelpBox
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08086814: .4byte 0x06014800
.L08086818: .4byte 0x08CE5D74
    func_end func_080867F8

    thumb_func_start GetStatusSceenLeaderUnit
GetStatusSceenLeaderUnit: @ 0x0808681C
    push {r4, lr}
    movs r4, #1
.L08086820:
    adds r0, r4, #0
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L08086836
    ldr r0, [r1]
    cmp r0, #0
    beq .L08086836
    adds r0, r1, #0
    b .L0808683E
.L08086836:
    adds r4, #1
    cmp r4, #0x3f
    ble .L08086820
    movs r0, #0
.L0808683E:
    pop {r4}
    pop {r1}
    bx r1
    func_end GetStatusSceenLeaderUnit

    thumb_func_start func_08086844
func_08086844: @ 0x08086844
    push {r4, lr}
    movs r4, #0x81
.L08086848:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L08086870
    ldr r1, [r2]
    cmp r1, #0
    beq .L08086870
    ldr r0, [r2, #4]
    ldr r1, [r1, #0x28]
    ldr r0, [r0, #0x28]
    orrs r1, r0
    movs r0, #0x80
    lsls r0, r0, #8
    ands r1, r0
    cmp r1, #0
    beq .L08086870
    adds r0, r2, #0
    b .L08086878
.L08086870:
    adds r4, #1
    cmp r4, #0xbf
    ble .L08086848
    movs r0, #0
.L08086878:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_08086844

    thumb_func_start func_08086880
func_08086880: @ 0x08086880
    push {r4, r5, lr}
    movs r5, #0
    movs r4, #0x81
.L08086886:
    adds r0, r4, #0
    bl GetUnit
    cmp r0, #0
    beq .L080868AA
    ldr r1, [r0]
    cmp r1, #0
    beq .L080868AA
    ldr r0, [r0, #4]
    ldr r1, [r1, #0x28]
    ldr r0, [r0, #0x28]
    orrs r1, r0
    movs r0, #0x80
    lsls r0, r0, #8
    ands r1, r0
    cmp r1, #0
    beq .L080868AA
    adds r5, #1
.L080868AA:
    adds r4, #1
    cmp r4, #0xbf
    ble .L08086886
    adds r0, r5, #0
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_08086880

    thumb_func_start CountUnitsByFaction
CountUnitsByFaction: @ 0x080868B8
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    movs r6, #0
    adds r4, r5, #1
    b .L080868E4
.L080868C2:
    adds r0, r4, #0
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L080868E0
    ldr r0, [r1]
    cmp r0, #0
    beq .L080868E0
    ldr r0, [r1, #0xc]
    ldr r1, .L080868F4 @ =0x0001000C
    ands r0, r1
    cmp r0, #0
    bne .L080868E0
    adds r6, #1
.L080868E0:
    adds r4, #1
    adds r0, r5, #0
.L080868E4:
    adds r0, #0x40
    cmp r4, r0
    blt .L080868C2
    adds r0, r6, #0
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L080868F4: .4byte 0x0001000C
    func_end CountUnitsByFaction

    thumb_func_start func_080868F8
func_080868F8: @ 0x080868F8
    push {r4, r5, lr}
    bl GetGameTime
    lsrs r1, r0, #1
    movs r2, #0x1f
    ands r1, r2
    ldr r0, .L08086958 @ =0x08403974
    adds r0, #0x5e
    ldrh r4, [r0]
    ldr r5, .L0808695C @ =0x02022B56
    cmp r1, #0x10
    ble .L08086918
    movs r0, #0xf
    ands r0, r1
    movs r1, #0x10
    subs r1, r1, r0
.L08086918:
    movs r3, #0x1f
    adds r0, r4, #0
    ands r0, r2
    movs r2, #0x10
    subs r2, r2, r1
    adds r1, r0, #0
    muls r1, r2, r1
    asrs r1, r1, #4
    ands r1, r3
    movs r3, #0xf8
    lsls r3, r3, #2
    adds r0, r4, #0
    ands r0, r3
    muls r0, r2, r0
    asrs r0, r0, #4
    ands r0, r3
    adds r1, r1, r0
    movs r3, #0xf8
    lsls r3, r3, #7
    ands r4, r3
    adds r0, r4, #0
    muls r0, r2, r0
    asrs r0, r0, #4
    ands r0, r3
    adds r1, r1, r0
    strh r1, [r5]
    strh r1, [r5, #0x20]
    bl EnablePalSync
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08086958: .4byte 0x08403974
.L0808695C: .4byte 0x02022B56
    func_end func_080868F8

    thumb_func_start func_08086960
func_08086960: @ 0x08086960
    push {lr}
    sub sp, #4
    adds r1, r0, #0
    cmp r1, #0
    beq .L0808697E
    ldrb r0, [r1]
    cmp r0, #0
    beq .L0808697E
.L08086970:
    ldrb r0, [r1]
    cmp r0, #0
    beq .L0808697E
    cmp r0, #1
    bne .L08086982
    adds r0, r1, #1
    b .L0808698E
.L0808697E:
    movs r0, #0
    b .L0808698E
.L08086982:
    adds r0, r1, #0
    mov r1, sp
    bl GetCharTextLen
    adds r1, r0, #0
    b .L08086970
.L0808698E:
    add sp, #4
    pop {r1}
    bx r1
    func_end func_08086960

    thumb_func_start func_08086994
func_08086994: @ 0x08086994
    push {lr}
    sub sp, #4
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080869BC
    movs r0, #0
    str r0, [sp]
    ldr r1, .L080869B4 @ =0x02022C00
    ldr r2, .L080869B8 @ =0x01000008
    mov r0, sp
    bl CpuFastSet
    bl EnablePalSync
    b .L080869C0
    .align 2, 0
.L080869B4: .4byte 0x02022C00
.L080869B8: .4byte 0x01000008
.L080869BC:
    bl ApplyUnitSpritePalettes
.L080869C0:
    add sp, #4
    pop {r0}
    bx r0
    func_end func_08086994

    thumb_func_start func_080869C8
func_080869C8: @ 0x080869C8
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    mov r8, r0
    movs r0, #0
    bl InitBgs
    ldr r7, .L08086AE0 @ =gDispIo
    movs r4, #4
    rsbs r4, r4, #0
    adds r2, r4, #0
    ldrb r0, [r7, #0x10]
    ands r2, r0
    movs r1, #1
    mov ip, r1
    mov r6, ip
    orrs r2, r6
    adds r1, r4, #0
    ldrb r0, [r7, #0x14]
    ands r1, r0
    movs r5, #2
    orrs r1, r5
    movs r3, #3
    ldrb r6, [r7, #0x18]
    orrs r3, r6
    adds r0, r4, #0
    ldrb r6, [r7, #0xc]
    ands r0, r6
    strb r0, [r7, #0xc]
    ands r2, r4
    mov r0, ip
    orrs r2, r0
    strb r2, [r7, #0x10]
    ands r1, r4
    orrs r1, r5
    strb r1, [r7, #0x14]
    ands r3, r4
    orrs r3, r5
    strb r3, [r7, #0x18]
    bl ResetText
    movs r5, #0
    movs r0, #0
    mov r1, r8
    strh r0, [r1, #0x3c]
    mov r0, r8
    adds r0, #0x3e
    strb r5, [r0]
    subs r0, #0x14
    strb r5, [r0]
    ldr r4, .L08086AE4 @ =0x0000FFFE
    ldr r2, .L08086AE8 @ =0x0000FFFC
    movs r0, #0
    adds r1, r4, #0
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    adds r2, r4, #0
    bl SetBgOffset
    ldr r2, .L08086AEC @ =0x0000FFEC
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    movs r0, #3
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    bl ClearUi
    ldr r0, .L08086AF0 @ =0x084032B4
    movs r1, #0x20
    movs r2, #0x60
    bl ApplyPaletteExt
    ldr r0, .L08086AF4 @ =0x08402FF0
    ldr r1, .L08086AF8 @ =0x06005800
    bl Decompress
    ldr r0, .L08086AFC @ =gBg2Tm
    ldr r1, .L08086B00 @ =0x08403314
    movs r2, #0x96
    lsls r2, r2, #5
    bl TmApplyCompressedTsa
    adds r1, r7, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    adds r1, #8
    movs r0, #0x10
    strb r0, [r1]
    adds r0, r7, #0
    adds r0, #0x45
    strb r5, [r0]
    adds r0, #1
    strb r5, [r0]
    movs r0, #0xf
    bl EnableBgSync
    mov r0, r8
    adds r0, #0x2d
    strb r5, [r0]
    adds r0, #1
    strb r5, [r0]
    bl GetStatusSceenLeaderUnit
    mov r4, r8
    str r0, [r4, #0x34]
    movs r0, #0
    bl CountUnitsByFaction
    mov r1, r8
    adds r1, #0x2f
    strb r0, [r1]
    bl GetGlobalCompletionCount
    mov r1, r8
    adds r1, #0x2b
    strb r0, [r1]
    ldr r2, [r4, #0x34]
    ldr r1, [r2, #0xc]
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L08086B04
    movs r0, #3
    rsbs r0, r0, #0
    ands r1, r0
    str r1, [r2, #0xc]
    mov r1, r8
    adds r1, #0x29
    movs r0, #1
    strb r0, [r1]
    b .L08086B0A
    .align 2, 0
.L08086AE0: .4byte gDispIo
.L08086AE4: .4byte 0x0000FFFE
.L08086AE8: .4byte 0x0000FFFC
.L08086AEC: .4byte 0x0000FFEC
.L08086AF0: .4byte 0x084032B4
.L08086AF4: .4byte 0x08402FF0
.L08086AF8: .4byte 0x06005800
.L08086AFC: .4byte gBg2Tm
.L08086B00: .4byte 0x08403314
.L08086B04:
    mov r0, r8
    adds r0, #0x29
    strb r5, [r0]
.L08086B0A:
    bl func_08086880
    cmp r0, #0
    beq .L08086B1C
    bl func_08086844
    mov r6, r8
    str r0, [r6, #0x38]
    b .L08086B20
.L08086B1C:
    mov r1, r8
    str r0, [r1, #0x38]
.L08086B20:
    movs r0, #0x80
    bl CountUnitsByFaction
    mov r1, r8
    adds r1, #0x30
    strb r0, [r1]
    bl ApplyUnitSpritePalettes
    mov r4, r8
    adds r4, #0x34
    movs r5, #1
.L08086B36:
    ldr r0, [r4]
    cmp r0, #0
    beq .L08086B44
    bl GetUnitSMSId
    bl UseUnitSprite
.L08086B44:
    adds r4, #4
    subs r5, #1
    cmp r5, #0
    bge .L08086B36
    bl ForceSyncUnitSpriteSheet
    ldr r6, .L08086C04 @ =gDispIo
    movs r0, #0x20
    ldrb r2, [r6, #1]
    orrs r0, r2
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r6, #1]
    adds r1, r6, #0
    adds r1, #0x2d
    movs r0, #0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x28
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x48
    strb r0, [r1]
    adds r4, r6, #0
    adds r4, #0x34
    movs r1, #1
    ldrb r0, [r4]
    orrs r0, r1
    movs r2, #2
    orrs r0, r2
    movs r5, #4
    orrs r0, r5
    movs r3, #8
    orrs r0, r3
    movs r2, #0x10
    orrs r0, r2
    strb r0, [r4]
    adds r0, r6, #0
    adds r0, #0x36
    ldrb r4, [r0]
    orrs r1, r4
    movs r4, #3
    rsbs r4, r4, #0
    ands r1, r4
    orrs r1, r5
    orrs r1, r3
    orrs r1, r2
    strb r1, [r0]
    mov r0, r8
    movs r1, #0
    movs r2, #0xe
    bl StartMuralBackgroundAlt
    ldr r0, .L08086C08 @ =0x08403A08
    movs r1, #0xe0
    lsls r1, r1, #1
    movs r2, #0x40
    bl ApplyPaletteExt
    movs r0, #0xc0
    movs r1, #0xe
    mov r2, r8
    bl StartHelpPromptSprite
    ldr r0, .L08086C0C @ =0x08CC3000
    mov r1, r8
    bl Proc_Start
    mov r0, r8
    bl NewSysBlackBoxHandler
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r6, #1]
    ands r0, r1
    ands r0, r4
    movs r1, #5
    rsbs r1, r1, #0
    ands r0, r1
    subs r1, #4
    ands r0, r1
    subs r1, #8
    ands r0, r1
    strb r0, [r6, #1]
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08086C04: .4byte gDispIo
.L08086C08: .4byte 0x08403A08
.L08086C0C: .4byte 0x08CC3000
    func_end func_080869C8

    thumb_func_start func_08086C10
func_08086C10: @ 0x08086C10
    push {r4, r5, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r5, .L08086CA0 @ =0x020040CC
    ldr r0, .L08086CA4 @ =0x02022F12
    movs r1, #3
    movs r2, #4
    movs r3, #0
    bl TmFillRect_thm
    adds r0, r5, #0
    adds r0, #8
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    adds r0, r5, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    cmp r4, #0
    bne .L08086C40
    b .L08086D78
.L08086C40:
    ldr r0, [r4, #0xc]
    movs r1, #0xa0
    lsls r1, r1, #2
    ands r0, r1
    cmp r0, #0
    beq .L08086CAC
    adds r0, r5, #0
    movs r1, #2
    bl Text_SetColor
    adds r0, r5, #0
    movs r1, #0x80
    bl Text_SetCursor
    ldr r4, .L08086CA8 @ =0x0000127C
    adds r0, r4, #0
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    adds r0, r5, #0
    movs r1, #0xa0
    bl Text_SetCursor
    adds r0, r4, #0
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    adds r0, r5, #0
    movs r1, #0xb8
    bl Text_SetCursor
    adds r0, r4, #0
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    movs r0, #1
    bl func_08086994
    b .L08086DC4
    .align 2, 0
.L08086CA0: .4byte 0x020040CC
.L08086CA4: .4byte 0x02022F12
.L08086CA8: .4byte 0x0000127C
.L08086CAC:
    adds r0, r5, #0
    movs r1, #0
    bl Text_SetColor
    ldr r0, [r4]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    adds r0, r5, #0
    movs r1, #2
    bl Text_SetColor
    adds r0, r5, #0
    movs r1, #0x88
    bl Text_SetCursor
    movs r1, #8
    ldrsb r1, [r4, r1]
    adds r0, r5, #0
    bl Text_DrawNumberOrBlank
    adds r0, r4, #0
    bl GetUnitCurrentHp
    cmp r0, #0x63
    ble .L08086D04
    adds r0, r5, #0
    movs r1, #0xa0
    bl Text_SetCursor
    ldr r0, .L08086D00 @ =0x0000127C
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    b .L08086D1A
    .align 2, 0
.L08086D00: .4byte 0x0000127C
.L08086D04:
    adds r0, r5, #0
    movs r1, #0xa8
    bl Text_SetCursor
    adds r0, r4, #0
    bl GetUnitCurrentHp
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawNumberOrBlank
.L08086D1A:
    adds r0, r4, #0
    bl GetUnitMaxHp
    cmp r0, #0x63
    ble .L08086D40
    adds r0, r5, #0
    movs r1, #0xb8
    bl Text_SetCursor
    ldr r0, .L08086D3C @ =0x0000127C
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    b .L08086D56
    .align 2, 0
.L08086D3C: .4byte 0x0000127C
.L08086D40:
    adds r0, r5, #0
    movs r1, #0xc0
    bl Text_SetCursor
    adds r0, r4, #0
    bl GetUnitMaxHp
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawNumberOrBlank
.L08086D56:
    adds r0, r4, #0
    bl GetUnitMiniPortraitId
    ldr r1, .L08086D74 @ =0x02022F12
    movs r2, #0xa0
    lsls r2, r2, #2
    movs r3, #0
    str r3, [sp]
    movs r3, #4
    bl PutFaceChibi
    movs r0, #0
    bl func_08086994
    b .L08086DC4
    .align 2, 0
.L08086D74: .4byte 0x02022F12
.L08086D78:
    adds r0, r5, #0
    movs r1, #2
    bl Text_SetColor
    adds r0, r5, #0
    movs r1, #0x80
    bl Text_SetCursor
    ldr r4, .L08086E2C @ =0x0000127C
    adds r0, r4, #0
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    adds r0, r5, #0
    movs r1, #0xa0
    bl Text_SetCursor
    adds r0, r4, #0
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    adds r0, r5, #0
    movs r1, #0xb8
    bl Text_SetCursor
    adds r0, r4, #0
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
.L08086DC4:
    adds r0, r5, #0
    movs r1, #0
    bl Text_SetColor
    adds r0, r5, #0
    movs r1, #0xb1
    bl Text_SetCursor
    ldr r0, .L08086E30 @ =0x000012B0
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    movs r0, #0
    bl SetTextFont
    movs r0, #1
    bl EnableBgSync
    ldr r2, .L08086E34 @ =0x030028AC
    ldr r0, .L08086E38 @ =0x0000FFE0
    ldrh r1, [r2]
    ands r0, r1
    ldr r1, .L08086E3C @ =0x0000E0FF
    ands r0, r1
    movs r3, #0x80
    lsls r3, r3, #4
    adds r1, r3, #0
    orrs r0, r1
    strh r0, [r2]
    movs r1, #0x3f
    ldrb r0, [r2]
    ands r1, r0
    movs r0, #0x40
    orrs r1, r0
    movs r3, #0
    movs r0, #7
    strb r0, [r2, #8]
    strb r0, [r2, #9]
    strb r3, [r2, #0xa]
    subs r0, #0x28
    ands r1, r0
    strb r1, [r2]
    ldrb r1, [r2, #1]
    ands r0, r1
    strb r0, [r2, #1]
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08086E2C: .4byte 0x0000127C
.L08086E30: .4byte 0x000012B0
.L08086E34: .4byte 0x030028AC
.L08086E38: .4byte 0x0000FFE0
.L08086E3C: .4byte 0x0000E0FF
    func_end func_08086C10

    thumb_func_start func_08086E40
func_08086E40: @ 0x08086E40
    ldr r2, .L08086E5C @ =gDispIo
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
.L08086E5C: .4byte gDispIo
    func_end func_08086E40

    thumb_func_start func_08086E60
func_08086E60: @ 0x08086E60
    push {r4, lr}
    ldr r0, .L08086E9C @ =0x08194674
    movs r1, #0xd0
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r4, .L08086EA0 @ =0x020040D4
    ldr r1, .L08086EA4 @ =0x06017800
    adds r0, r4, #0
    movs r2, #0x1a
    bl InitSpriteTextFont
    adds r0, r4, #0
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    subs r4, #8
    adds r0, r4, #0
    bl InitSpriteText
    movs r0, #0
    bl SetTextFont
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08086E9C: .4byte 0x08194674
.L08086EA0: .4byte 0x020040D4
.L08086EA4: .4byte 0x06017800
    func_end func_08086E60

    thumb_func_start func_08086EA8
func_08086EA8: @ 0x08086EA8
    push {r4, lr}
    ldr r4, .L08086EE4 @ =0x02022FA0
    adds r0, r4, #0
    movs r1, #0xf
    movs r2, #7
    movs r3, #0
    bl TmFillRect_thm
    adds r0, r4, #0
    adds r0, #0x18
    ldr r1, .L08086EE8 @ =gPlaySt
    ldrh r2, [r1, #0x10]
    movs r1, #2
    bl PutNumber
    adds r4, #0x96
    bl GetGold
    adds r2, r0, #0
    adds r0, r4, #0
    movs r1, #2
    bl PutNumber
    movs r0, #1
    bl EnableBgSync
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08086EE4: .4byte 0x02022FA0
.L08086EE8: .4byte gPlaySt
    func_end func_08086EA8

    thumb_func_start func_08086EEC
func_08086EEC: @ 0x08086EEC
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    ldr r0, .L08086F48 @ =0x08CC2E88
    bl InitTextList
    adds r0, r6, #0
    bl func_08086E60
    adds r0, r6, #0
    adds r0, #0x2e
    ldrb r0, [r0]
    lsls r1, r0, #2
    adds r0, r6, #0
    adds r0, #0x34
    adds r0, r0, r1
    ldr r0, [r0]
    bl func_08086C10
    ldr r4, .L08086F4C @ =0x02023608
    adds r0, r6, #0
    adds r0, #0x2f
    ldrb r2, [r0]
    adds r0, r4, #0
    movs r1, #2
    bl PutNumber
    ldr r0, .L08086F50 @ =gPlaySt
    ldrb r0, [r0, #0xd]
    cmp r0, #0
    beq .L08086F54
    adds r0, r4, #0
    adds r0, #0xa
    movs r1, #2
    movs r2, #0x14
    bl PutSpecialChar
    adds r0, r4, #0
    adds r0, #0xc
    movs r1, #2
    movs r2, #0x14
    bl PutSpecialChar
    b .L08086F64
    .align 2, 0
.L08086F48: .4byte 0x08CC2E88
.L08086F4C: .4byte 0x02023608
.L08086F50: .4byte gPlaySt
.L08086F54:
    adds r0, r4, #0
    adds r0, #0xc
    adds r1, r6, #0
    adds r1, #0x30
    ldrb r2, [r1]
    movs r1, #2
    bl PutNumber
.L08086F64:
    adds r7, r6, #0
    adds r7, #0x2c
    movs r0, #1
    strb r0, [r7]
    ldr r0, .L08086FE4 @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl GetChapterInfo
    adds r0, #0x8c
    ldrh r0, [r0]
    bl DecodeMsg
    adds r5, r0, #0
    ldr r0, .L08086FE8 @ =0x020040BC
    mov r8, r0
    movs r0, #0x70
    adds r1, r5, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    subs r1, #2
    mov r0, r8
    movs r2, #0
    adds r3, r5, #0
    bl Text_InsertDrawString
    adds r0, r5, #0
    bl func_08086960
    adds r5, r0, #0
    cmp r5, #0
    beq .L08086FC4
    mov r4, r8
    adds r4, #8
    movs r0, #0x6e
    adds r1, r5, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r0, r4, #0
    movs r2, #0
    adds r3, r5, #0
    bl Text_InsertDrawString
    movs r0, #2
    strb r0, [r7]
.L08086FC4:
    ldrb r7, [r7]
    cmp r7, #2
    bne .L08086FF0
    ldr r4, .L08086FEC @ =0x02022E62
    mov r0, r8
    adds r1, r4, #0
    bl PutText
    mov r0, r8
    adds r0, #8
    adds r4, #0x80
    adds r1, r4, #0
    bl PutText
    b .L08086FF8
    .align 2, 0
.L08086FE4: .4byte gPlaySt
.L08086FE8: .4byte 0x020040BC
.L08086FEC: .4byte 0x02022E62
.L08086FF0:
    ldr r1, .L08087024 @ =0x02022EA2
    mov r0, r8
    bl PutText
.L08086FF8:
    adds r1, r6, #0
    adds r1, #0x2b
    ldrb r0, [r1]
    cmp r0, #0
    beq .L0808700E
    ldr r0, .L08087028 @ =0x02022C92
    ldrb r2, [r1]
    adds r2, #1
    movs r1, #2
    bl PutNumberOrBlank
.L0808700E:
    bl func_08086EA8
    movs r0, #1
    bl EnableBgSync
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08087024: .4byte 0x02022EA2
.L08087028: .4byte 0x02022C92
    func_end func_08086EEC

    thumb_func_start func_0808702C
func_0808702C: @ 0x0808702C
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    adds r3, r5, #0
    adds r3, #0x2e
    ldrb r7, [r3]
    adds r4, r5, #0
    adds r4, #0x3e
    movs r0, #0
    strb r0, [r4]
    ldr r1, .L0808705C @ =gpKeySt
    ldr r6, [r1]
    ldrh r2, [r6, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r2
    cmp r0, #0
    beq .L08087060
    movs r0, #1
    strb r0, [r4]
    adds r0, r5, #0
    bl func_080867F8
    b .L0808713A
    .align 2, 0
.L0808705C: .4byte gpKeySt
.L08087060:
    movs r0, #1
    ands r0, r2
    cmp r0, #0
    beq .L080870B8
    ldrb r3, [r3]
    lsls r1, r3, #2
    adds r0, r5, #0
    adds r0, #0x34
    adds r0, r0, r1
    ldr r2, [r0]
    cmp r2, #0
    beq .L08087094
    ldr r0, [r2, #0xc]
    movs r1, #0xa0
    lsls r1, r1, #2
    ands r0, r1
    cmp r0, #0
    bne .L08087094
    movs r0, #0xb
    ldrsb r0, [r2, r0]
    bl SetStatScreenLastUnitId
    adds r1, r5, #0
    adds r1, #0x2a
    movs r0, #1
    strb r0, [r1]
.L08087094:
    ldr r0, .L080870B0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080870A6
    ldr r0, .L080870B4 @ =0x0000038A
    bl m4aSongNumStart
.L080870A6:
    adds r0, r5, #0
    movs r1, #1
    bl Proc_Goto
    b .L0808713A
    .align 2, 0
.L080870B0: .4byte gPlaySt
.L080870B4: .4byte 0x0000038A
.L080870B8:
    movs r0, #2
    ands r0, r2
    cmp r0, #0
    beq .L080870E4
    adds r0, r5, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L080870DC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808713A
    ldr r0, .L080870E0 @ =0x0000038B
    bl m4aSongNumStart
    b .L0808713A
    .align 2, 0
.L080870DC: .4byte gPlaySt
.L080870E0: .4byte 0x0000038B
.L080870E4:
    movs r0, #0x20
    ldrh r6, [r6, #6]
    ands r0, r6
    cmp r0, #0
    beq .L080870F8
    ldrb r0, [r3]
    cmp r0, #0
    beq .L080870F8
    subs r0, #1
    strb r0, [r3]
.L080870F8:
    ldr r1, [r1]
    movs r0, #0x10
    ldrh r1, [r1, #6]
    ands r0, r1
    adds r4, r5, #0
    adds r4, #0x2e
    cmp r0, #0
    beq .L08087112
    ldrb r0, [r4]
    cmp r0, #0
    bne .L08087112
    adds r0, #1
    strb r0, [r4]
.L08087112:
    ldrb r0, [r4]
    cmp r0, r7
    beq .L0808713A
    ldr r0, .L08087140 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808712A
    ldr r0, .L08087144 @ =0x00000386
    bl m4aSongNumStart
.L0808712A:
    ldrb r4, [r4]
    lsls r0, r4, #2
    adds r1, r5, #0
    adds r1, #0x34
    adds r1, r1, r0
    ldr r0, [r1]
    bl func_08086C10
.L0808713A:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08087140: .4byte gPlaySt
.L08087144: .4byte 0x00000386
    func_end func_0808702C

    thumb_func_start func_08087148
func_08087148: @ 0x08087148
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08087170 @ =0x08CC3000
    bl Proc_EndEach
    bl EndHelpPromptSprite
    adds r0, r4, #0
    adds r0, #0x29
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0808716A
    ldr r0, [r4, #0x34]
    ldr r1, [r0, #0xc]
    movs r2, #2
    orrs r1, r2
    str r1, [r0, #0xc]
.L0808716A:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08087170: .4byte 0x08CC3000
    func_end func_08087148

    thumb_func_start func_08087174
func_08087174: @ 0x08087174
    push {lr}
    adds r1, r0, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    cmp r0, #0
    beq .L08087186
    ldr r0, .L0808718C @ =0x08B9367C
    bl Proc_StartBlocking
.L08087186:
    pop {r0}
    bx r0
    .align 2, 0
.L0808718C: .4byte 0x08B9367C
    func_end func_08087174

    thumb_func_start func_08087190
func_08087190: @ 0x08087190
    push {r4, lr}
    adds r4, r0, #0
    cmp r4, #0
    beq .L080871B0
    ldr r0, .L080871AC @ =0x08CC2EA0
    adds r1, r4, #0
    bl Proc_StartBlocking
    adds r1, r0, #0
    adds r1, #0x3f
    movs r0, #0
    strb r0, [r1]
    b .L080871BC
    .align 2, 0
.L080871AC: .4byte 0x08CC2EA0
.L080871B0:
    ldr r0, .L080871C4 @ =0x08CC2EA0
    movs r1, #3
    bl Proc_Start
    adds r0, #0x3f
    strb r4, [r0]
.L080871BC:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080871C4: .4byte 0x08CC2EA0
    func_end func_08087190

    thumb_func_start func_080871C8
func_080871C8: @ 0x080871C8
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080871DC @ =0x08CC2F58
    bl Proc_StartBlocking
    adds r0, #0x3f
    movs r1, #1
    strb r1, [r0]
    pop {r0}
    bx r0
    .align 2, 0
.L080871DC: .4byte 0x08CC2F58
    func_end func_080871C8

    thumb_func_start func_080871E0
func_080871E0: @ 0x080871E0
    push {r4, r5, lr}
    sub sp, #8
    adds r4, r0, #0
    ldr r5, [r4, #0x14]
    bl ApplySystemObjectsGraphics
    ldr r0, .L08087294 @ =0x08403914
    movs r1, #0xa0
    lsls r1, r1, #2
    movs r2, #0x60
    bl ApplyPaletteExt
    ldr r0, .L08087298 @ =0x08403974
    movs r1, #0xb8
    lsls r1, r1, #2
    movs r2, #0x40
    bl ApplyPaletteExt
    ldr r0, .L0808729C @ =0x08403410
    ldr r1, .L080872A0 @ =0x06016000
    bl Decompress
    adds r4, #0x64
    movs r0, #0
    strh r0, [r4]
    movs r0, #0xc0
    lsls r0, r0, #2
    bl SysBlackBoxSetGfx
    adds r0, r5, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0
    bne .L0808723A
    ldr r2, .L080872A4 @ =0x00000405
    movs r0, #3
    str r0, [sp]
    movs r0, #0x80
    lsls r0, r0, #4
    str r0, [sp, #4]
    movs r0, #0
    movs r1, #7
    movs r3, #0x17
    bl EnableSysBlackBox
.L0808723A:
    adds r0, r5, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0808725A
    ldr r2, .L080872A8 @ =0x00000404
    movs r0, #2
    str r0, [sp]
    movs r0, #0x80
    lsls r0, r0, #4
    str r0, [sp, #4]
    movs r0, #1
    movs r1, #0xc2
    movs r3, #5
    bl EnableSysBlackBox
.L0808725A:
    ldr r2, .L080872AC @ =0x0000044E
    movs r0, #6
    str r0, [sp]
    movs r0, #0x80
    lsls r0, r0, #4
    str r0, [sp, #4]
    movs r0, #2
    movs r1, #0x84
    movs r3, #0xd
    bl EnableSysBlackBox
    movs r0, #0x80
    movs r1, #0x13
    bl PutChapterTitlePalette
    movs r4, #0xb8
    lsls r4, r4, #4
    ldr r0, .L080872B0 @ =gPlaySt
    bl GetChapterTitle
    adds r1, r0, #0
    adds r0, r4, #0
    bl PutChapterTitleGfx
    add sp, #8
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08087294: .4byte 0x08403914
.L08087298: .4byte 0x08403974
.L0808729C: .4byte 0x08403410
.L080872A0: .4byte 0x06016000
.L080872A4: .4byte 0x00000405
.L080872A8: .4byte 0x00000404
.L080872AC: .4byte 0x0000044E
.L080872B0: .4byte gPlaySt
    func_end func_080871E0

    thumb_func_start func_080872B4
func_080872B4: @ 0x080872B4
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    ldr r6, [r0, #0x14]
    adds r0, r6, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0
    bne .L080872D8
    ldr r3, .L08087430 @ =0x08CC2FD8
    str r0, [sp]
    movs r0, #4
    movs r1, #4
    movs r2, #9
    bl PutSprite
.L080872D8:
    adds r5, r6, #0
    adds r5, #0x2e
    ldrb r2, [r5]
    movs r0, #0x34
    adds r1, r2, #0
    muls r1, r0, r1
    adds r1, #0x80
    ldr r3, .L08087434 @ =0x08CC2E6C
    movs r0, #0xf
    ands r2, r0
    lsls r2, r2, #0xc
    str r2, [sp]
    movs r0, #4
    movs r2, #0x1c
    bl PutSprite
    ldr r3, .L08087438 @ =0x08CC2DF8
    movs r4, #0
    str r4, [sp]
    movs r0, #4
    movs r1, #0x8a
    movs r2, #0x83
    bl PutSprite
    ldr r3, .L0808743C @ =0x08CC2E0E
    str r4, [sp]
    movs r0, #4
    movs r1, #0x8b
    movs r2, #0x26
    bl PutSprite
    ldr r3, .L08087440 @ =0x08CC2E1C
    str r4, [sp]
    movs r0, #4
    movs r1, #0xc0
    movs r2, #0x26
    bl PutSprite
    ldr r3, .L08087444 @ =0x08CC2E2A
    str r4, [sp]
    movs r0, #4
    movs r1, #0x12
    movs r2, #0x6a
    bl PutSprite
    ldr r3, .L08087448 @ =0x08CC2E46
    str r4, [sp]
    movs r0, #4
    movs r1, #0x12
    movs r2, #0x7a
    bl PutSprite
    ldr r3, .L0808744C @ =0x08CC2E4E
    str r4, [sp]
    movs r0, #4
    movs r1, #0x63
    movs r2, #0x7c
    bl PutSprite
    ldr r3, .L08087450 @ =0x08CC2E32
    str r4, [sp]
    movs r0, #4
    movs r1, #0x28
    movs r2, #0x30
    bl PutSprite
    adds r7, r5, #0
    movs r0, #0x34
    adds r0, r0, r6
    mov r8, r0
    adds r6, #0x2b
    mov sb, r6
    ldr r6, .L08087454 @ =0x0000A3C0
    movs r5, #0xa0
    movs r4, #1
.L0808736E:
    str r6, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x56
    ldr r3, .L08087458 @ =0x08B905F8
    bl PutSprite
    adds r6, #4
    adds r5, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L0808736E
    ldr r3, .L0808745C @ =0x08CC2E56
    movs r4, #0
    str r4, [sp]
    movs r0, #4
    movs r1, #0x88
    movs r2, #0x5f
    bl PutSprite
    ldr r3, .L08087458 @ =0x08B905F8
    ldr r0, .L08087460 @ =0x0000A3D0
    str r0, [sp]
    movs r0, #4
    movs r1, #0xb4
    movs r2, #0x61
    bl PutSprite
    ldr r3, .L08087464 @ =0x08CC2E5E
    str r4, [sp]
    movs r0, #4
    movs r1, #0x88
    movs r2, #0x6c
    bl PutSprite
    ldr r6, .L08087468 @ =0x0000A3D4
    movs r5, #0x9c
    movs r4, #1
.L080873BA:
    str r6, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x6e
    ldr r3, .L08087458 @ =0x08B905F8
    bl PutSprite
    adds r6, #4
    adds r5, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L080873BA
    ldr r4, .L0808746C @ =0x02023086
    bl GetGameTime
    adds r2, r0, #0
    adds r0, r4, #0
    movs r1, #2
    movs r3, #0
    bl PutTime
    movs r0, #1
    bl EnableBgSync
    ldrb r7, [r7]
    lsls r0, r7, #2
    add r0, r8
    ldr r3, [r0]
    cmp r3, #0
    beq .L08087400
    movs r0, #4
    movs r1, #0x88
    movs r2, #0x52
    bl func_080260B4
.L08087400:
    bl func_08025518
    mov r1, sb
    ldrb r0, [r1]
    cmp r0, #0
    beq .L0808741C
    ldr r3, .L08087470 @ =0x08CC2E06
    movs r0, #0
    str r0, [sp]
    movs r0, #4
    movs r1, #0xd4
    movs r2, #3
    bl PutSprite
.L0808741C:
    bl func_080868F8
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08087430: .4byte 0x08CC2FD8
.L08087434: .4byte 0x08CC2E6C
.L08087438: .4byte 0x08CC2DF8
.L0808743C: .4byte 0x08CC2E0E
.L08087440: .4byte 0x08CC2E1C
.L08087444: .4byte 0x08CC2E2A
.L08087448: .4byte 0x08CC2E46
.L0808744C: .4byte 0x08CC2E4E
.L08087450: .4byte 0x08CC2E32
.L08087454: .4byte 0x0000A3C0
.L08087458: .4byte 0x08B905F8
.L0808745C: .4byte 0x08CC2E56
.L08087460: .4byte 0x0000A3D0
.L08087464: .4byte 0x08CC2E5E
.L08087468: .4byte 0x0000A3D4
.L0808746C: .4byte 0x02023086
.L08087470: .4byte 0x08CC2E06
    func_end func_080872B4
