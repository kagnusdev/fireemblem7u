    .include "asm_prelude.inc"

    thumb_func_start func_08095BF4
func_08095BF4: @ 0x08095BF4
    push {r4, r5, r6, lr}
    sub sp, #4
    ldr r6, .L08095C20 @ =0x0000DFC0
    movs r5, #0x30
    movs r4, #3
.L08095BFE:
    str r6, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x10
    ldr r3, .L08095C24 @ =0x08B905F8
    bl PutSpriteExt
    adds r6, #4
    adds r5, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L08095BFE
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08095C20: .4byte 0x0000DFC0
.L08095C24: .4byte 0x08B905F8
    func_end func_08095BF4

    thumb_func_start func_08095C28
func_08095C28: @ 0x08095C28
    push {r4, r5, lr}
    sub sp, #4
    adds r4, r0, #0
    adds r5, r1, #0
    ldr r0, .L08095C60 @ =func_08095BF4
    bl StartParallelWorker
    ldr r0, .L08095C64 @ =0x08CC4B7C
    lsls r4, r4, #2
    adds r4, r4, r0
    ldr r0, [r4]
    ldr r1, .L08095C68 @ =0x08CC4B88
    ldr r1, [r1]
    bl DecodeMsgInBuffer
    adds r2, r0, #0
    movs r0, #0xf0
    lsls r0, r0, #7
    str r5, [sp]
    movs r1, #0xd
    movs r3, #1
    bl NewSysboxText
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08095C60: .4byte func_08095BF4
.L08095C64: .4byte 0x08CC4B7C
.L08095C68: .4byte 0x08CC4B88
    func_end func_08095C28

    thumb_func_start func_08095C6C
func_08095C6C: @ 0x08095C6C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08095C98 @ =0x08405EA4
    lsls r1, r1, #5
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L08095C9C @ =0x08405B4C
    movs r2, #0xc0
    lsls r2, r2, #0x13
    adds r1, r4, r2
    bl Decompress
    ldr r0, .L08095CA0 @ =0x08405CE4
    ldr r1, .L08095CA4 @ =0x06000200
    adds r4, r4, r1
    adds r1, r4, #0
    bl Decompress
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08095C98: .4byte 0x08405EA4
.L08095C9C: .4byte 0x08405B4C
.L08095CA0: .4byte 0x08405CE4
.L08095CA4: .4byte 0x06000200
    func_end func_08095C6C

    thumb_func_start func_08095CA8
func_08095CA8: @ 0x08095CA8
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    str r0, [sp]
    mov sl, r1
    str r2, [sp, #4]
    str r3, [sp, #8]
    mov r0, sl
    movs r1, #0xc
    movs r2, #0x1f
    movs r3, #0
    bl TmFillRect_thm
    ldr r1, .L08095CF4 @ =0x02012466
    ldrh r0, [r1]
    cmp r0, #0
    bne .L08095CFC
    ldr r0, [sp]
    bl ClearText
    ldr r0, .L08095CF8 @ =0x0000126D
    bl DecodeMsg
    adds r3, r0, #0
    ldr r0, [sp]
    movs r1, #0
    movs r2, #1
    bl Text_InsertDrawString
    mov r1, sl
    adds r1, #6
    ldr r0, [sp]
    bl PutText
    b .L08095DA6
    .align 2, 0
.L08095CF4: .4byte 0x02012466
.L08095CF8: .4byte 0x0000126D
.L08095CFC:
    ldr r6, [sp, #4]
    adds r0, r6, #7
    cmp r6, r0
    bge .L08095DA6
    ldrh r1, [r1]
    cmp r6, r1
    bge .L08095DA6
.L08095D0A:
    movs r0, #7
    ands r0, r6
    lsls r0, r0, #3
    ldr r1, [sp]
    adds r1, r1, r0
    mov r8, r1
    ldr r1, .L08095DB8 @ =0x020117E4
    lsls r0, r6, #2
    adds r0, r0, r1
    ldrh r7, [r0, #2]
    ldr r0, [sp, #8]
    adds r1, r7, #0
    bl IsItemDisplayUsable
    movs r1, #0
    mov sb, r1
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08095D34
    movs r0, #1
    mov sb, r0
.L08095D34:
    mov r0, r8
    bl ClearText
    adds r0, r7, #0
    bl GetItemName
    adds r3, r0, #0
    mov r0, r8
    movs r1, #0
    mov r2, sb
    bl Text_InsertDrawString
    lsls r5, r6, #1
    movs r0, #0x1f
    ands r5, r0
    lsls r5, r5, #6
    adds r4, r5, #2
    add r4, sl
    adds r0, r7, #0
    bl GetItemIconId
    adds r1, r0, #0
    adds r0, r4, #0
    movs r2, #0x80
    lsls r2, r2, #7
    bl PutIcon
    adds r1, r5, #6
    add r1, sl
    mov r0, r8
    bl PutText
    adds r5, #0x18
    mov r1, sl
    adds r4, r1, r5
    movs r5, #1
    mov r0, sb
    cmp r0, #0
    bne .L08095D84
    movs r5, #2
.L08095D84:
    adds r0, r7, #0
    bl GetItemUses
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    bl PutNumberOrBlank
    adds r6, #1
    ldr r0, [sp, #4]
    adds r0, #7
    cmp r6, r0
    bge .L08095DA6
    ldr r0, .L08095DBC @ =0x02012466
    ldrh r0, [r0]
    cmp r6, r0
    blt .L08095D0A
.L08095DA6:
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08095DB8: .4byte 0x020117E4
.L08095DBC: .4byte 0x02012466
    func_end func_08095CA8

    thumb_func_start func_08095DC0
func_08095DC0: @ 0x08095DC0
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    mov r8, r0
    adds r5, r1, #0
    adds r7, r5, #0
    adds r0, r5, #7
    cmp r5, r0
    bge .L08095E10
    ldr r0, .L08095E1C @ =0x02012466
    ldrh r0, [r0]
    cmp r5, r0
    bge .L08095E10
    ldr r1, .L08095E20 @ =0x020117E4
    lsls r0, r5, #2
    adds r6, r0, r1
.L08095DE0:
    ldrh r0, [r6, #2]
    lsls r4, r5, #1
    movs r1, #0x1f
    ands r4, r1
    lsls r4, r4, #6
    adds r4, #2
    add r4, r8
    bl GetItemIconId
    adds r1, r0, #0
    adds r0, r4, #0
    movs r2, #0x80
    lsls r2, r2, #7
    bl PutIcon
    adds r6, #4
    adds r5, #1
    adds r0, r7, #7
    cmp r5, r0
    bge .L08095E10
    ldr r0, .L08095E1C @ =0x02012466
    ldrh r0, [r0]
    cmp r5, r0
    blt .L08095DE0
.L08095E10:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08095E1C: .4byte 0x02012466
.L08095E20: .4byte 0x020117E4
    func_end func_08095DC0

    thumb_func_start func_08095E24
func_08095E24: @ 0x08095E24
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r5, r0, #0
    mov sb, r1
    ldr r0, .L08095ED0 @ =0x02012466
    ldrh r0, [r0]
    cmp r0, r2
    ble .L08095EC4
    lsls r4, r2, #1
    movs r0, #0x1f
    ands r4, r0
    movs r0, #7
    ands r0, r2
    lsls r0, r0, #3
    adds r7, r5, r0
    ldr r1, .L08095ED4 @ =0x020117E4
    lsls r0, r2, #2
    adds r0, r0, r1
    ldrh r6, [r0, #2]
    adds r0, r3, #0
    adds r1, r6, #0
    bl IsItemDisplayUsable
    movs r1, #0
    mov r8, r1
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08095E64
    movs r0, #1
    mov r8, r0
.L08095E64:
    lsls r4, r4, #6
    add r4, sb
    adds r0, r4, #0
    movs r1, #0xc
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    adds r0, r7, #0
    bl ClearText
    adds r0, r6, #0
    bl GetItemName
    adds r3, r0, #0
    adds r0, r7, #0
    movs r1, #0
    mov r2, r8
    bl Text_InsertDrawString
    adds r5, r4, #2
    adds r0, r6, #0
    bl GetItemIconId
    adds r1, r0, #0
    movs r2, #0x80
    lsls r2, r2, #7
    adds r0, r5, #0
    bl PutIcon
    adds r1, r4, #6
    adds r0, r7, #0
    bl PutText
    adds r4, #0x18
    movs r5, #1
    mov r1, r8
    cmp r1, #0
    bne .L08095EB4
    movs r5, #2
.L08095EB4:
    adds r0, r6, #0
    bl GetItemUses
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    bl PutNumberOrBlank
.L08095EC4:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08095ED0: .4byte 0x02012466
.L08095ED4: .4byte 0x020117E4
    func_end func_08095E24

    thumb_func_start func_08095ED8
func_08095ED8: @ 0x08095ED8
    ldr r0, .L08095F0C @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r2, r0, #0x10
    cmp r2, #0xa0
    bls .L08095EE8
    movs r2, #0
.L08095EE8:
    cmp r2, #0xc
    bne .L08095EF8
    ldr r1, .L08095F10 @ =0x04000050
    movs r0, #0xc8
    strh r0, [r1]
    adds r1, #4
    movs r0, #8
    strh r0, [r1]
.L08095EF8:
    cmp r2, #0x34
    beq .L08095F00
    cmp r2, #0
    bne .L08095F0A
.L08095F00:
    ldr r0, .L08095F10 @ =0x04000050
    movs r1, #0
    strh r1, [r0]
    adds r0, #4
    strh r1, [r0]
.L08095F0A:
    bx lr
    .align 2, 0
.L08095F0C: .4byte 0x04000006
.L08095F10: .4byte 0x04000050
    func_end func_08095ED8

    thumb_func_start func_08095F14
func_08095F14: @ 0x08095F14
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #0
    strh r0, [r4, #0x38]
    movs r0, #0xff
    strh r0, [r4, #0x36]
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    cmp r0, #0
    bne .L08095F32
    adds r1, r4, #0
    adds r1, #0x33
    movs r0, #1
    b .L08095F38
.L08095F32:
    adds r1, r4, #0
    adds r1, #0x33
    movs r0, #0
.L08095F38:
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x30
    ldrb r0, [r0]
    cmp r0, #0
    bne .L08095F58
    ldr r0, .L08095F54 @ =0x08CC3BDC
    bl Proc_Find
    adds r0, #0x32
    ldrb r0, [r0]
    adds r1, r4, #0
    adds r1, #0x35
    b .L08095F5E
    .align 2, 0
.L08095F54: .4byte 0x08CC3BDC
.L08095F58:
    adds r1, r4, #0
    adds r1, #0x35
    movs r0, #0
.L08095F5E:
    strb r0, [r1]
    adds r2, r4, #0
    adds r2, #0x32
    movs r1, #0
    movs r0, #4
    strb r0, [r2]
    adds r0, r4, #0
    adds r0, #0x31
    strb r1, [r0]
    movs r3, #0
    adds r1, r4, #0
    adds r1, #0x4c
    adds r0, #9
    movs r2, #8
.L08095F7A:
    strh r3, [r0]
    strh r3, [r1]
    adds r1, #2
    adds r0, #2
    subs r2, #1
    cmp r2, #0
    bge .L08095F7A
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08095F14

    thumb_func_start func_08095F90
func_08095F90: @ 0x08095F90
    push {r4, lr}
    ldr r4, .L08095FC0 @ =0x02012B50
    ldr r1, .L08095FC4 @ =0x06011000
    adds r0, r4, #0
    movs r2, #0xb
    bl InitSpriteTextFont
    ldr r0, .L08095FC8 @ =0x08194674
    movs r1, #0xd8
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    adds r4, #0x90
    adds r0, r4, #0
    bl InitSpriteText
    movs r0, #0
    bl SetTextFont
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08095FC0: .4byte 0x02012B50
.L08095FC4: .4byte 0x06011000
.L08095FC8: .4byte 0x08194674
    func_end func_08095F90

    thumb_func_start func_08095FCC
func_08095FCC: @ 0x08095FCC
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    bl func_08090C48
    adds r5, r0, #0
    lsls r5, r5, #0x18
    lsrs r5, r5, #0x18
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r6, r0, #0
    ldr r4, .L08096044 @ =0x02012B50
    adds r0, r4, #0
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    adds r4, #0x90
    adds r0, r4, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    adds r7, r4, #0
    movs r4, #0
    cmp r5, #0x64
    beq .L08096006
    cmp r6, #0
    bne .L08096008
.L08096006:
    movs r4, #1
.L08096008:
    ldr r0, .L08096048 @ =0x0000126E
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r7, #0
    movs r1, #0
    adds r2, r4, #0
    bl Text_InsertDrawString
    ldr r5, .L0809604C @ =0x02012BE0
    movs r4, #0
    cmp r6, #5
    bne .L08096024
    movs r4, #1
.L08096024:
    ldr r0, .L08096050 @ =0x0000126F
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r5, #0
    movs r1, #0x40
    adds r2, r4, #0
    bl Text_InsertDrawString
    movs r0, #0
    bl SetTextFont
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08096044: .4byte 0x02012B50
.L08096048: .4byte 0x0000126E
.L0809604C: .4byte 0x02012BE0
.L08096050: .4byte 0x0000126F
    func_end func_08095FCC

    thumb_func_start func_08096054
func_08096054: @ 0x08096054
    push {r4, r5, r6, lr}
    sub sp, #8
    movs r0, #0
    bl SetTextFont
    ldr r6, .L08096100 @ =0x02022CC8
    adds r0, r6, #0
    movs r1, #0xc
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08096104 @ =0x0000125A
    bl DecodeMsg
    ldr r4, .L08096108 @ =0x02012B68
    adds r1, r6, #0
    adds r1, #0xda
    movs r5, #0
    str r5, [sp]
    str r0, [sp, #4]
    adds r0, r4, #0
    movs r2, #0
    movs r3, #2
    bl PutDrawText
    adds r1, r6, #0
    subs r1, #0x26
    movs r2, #0x9c
    lsls r2, r2, #2
    movs r0, #1
    str r0, [sp]
    movs r0, #0x4a
    movs r3, #2
    bl PutFaceChibi
    ldr r0, .L0809610C @ =0x00001270
    bl DecodeMsg
    adds r4, #8
    str r5, [sp]
    str r0, [sp, #4]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    adds r5, r6, #0
    adds r5, #0xa
    bl func_08090C48
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r4, #2
    cmp r0, #0x64
    bne .L080960C8
    movs r4, #4
.L080960C8:
    bl func_08090C48
    adds r2, r0, #0
    lsls r2, r2, #0x18
    lsrs r2, r2, #0x18
    adds r0, r5, #0
    adds r1, r4, #0
    bl PutNumber
    adds r0, r6, #0
    adds r0, #0xc
    movs r1, #0
    movs r2, #0x16
    bl PutSpecialChar
    adds r0, r6, #0
    adds r0, #0x12
    movs r1, #2
    movs r2, #0x64
    bl PutNumber
    movs r0, #1
    bl EnableBgSync
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08096100: .4byte 0x02022CC8
.L08096104: .4byte 0x0000125A
.L08096108: .4byte 0x02012B68
.L0809610C: .4byte 0x00001270
    func_end func_08096054

    thumb_func_start func_08096110
func_08096110: @ 0x08096110
    push {r4, lr}
    sub sp, #4
    ldr r0, .L08096150 @ =0x0000A980
    str r0, [sp]
    movs r0, #0x40
    movs r1, #0x22
    movs r2, #5
    movs r3, #4
    bl PrepItemDrawPopupBox
    ldr r4, .L08096154 @ =0x08B905F8
    ldr r0, .L08096158 @ =0x0000B080
    str r0, [sp]
    movs r0, #4
    movs r1, #0x48
    movs r2, #0x26
    adds r3, r4, #0
    bl PutSpriteExt
    ldr r0, .L0809615C @ =0x0000B088
    str r0, [sp]
    movs r0, #4
    movs r1, #0x48
    movs r2, #0x36
    adds r3, r4, #0
    bl PutSpriteExt
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08096150: .4byte 0x0000A980
.L08096154: .4byte 0x08B905F8
.L08096158: .4byte 0x0000B080
.L0809615C: .4byte 0x0000B088
    func_end func_08096110

    thumb_func_start func_08096160
func_08096160: @ 0x08096160
    push {lr}
    sub sp, #4
    ldr r0, .L0809618C @ =0x0000A980
    str r0, [sp]
    movs r0, #0x40
    movs r1, #0x22
    movs r2, #5
    movs r3, #2
    bl PrepItemDrawPopupBox
    ldr r3, .L08096190 @ =0x08B905F8
    ldr r0, .L08096194 @ =0x0000B080
    str r0, [sp]
    movs r0, #4
    movs r1, #0x48
    movs r2, #0x26
    bl PutSpriteExt
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L0809618C: .4byte 0x0000A980
.L08096190: .4byte 0x08B905F8
.L08096194: .4byte 0x0000B080
    func_end func_08096160

    thumb_func_start func_08096198
func_08096198: @ 0x08096198
    push {lr}
    sub sp, #4
    ldr r0, .L080961C4 @ =0x0000A980
    str r0, [sp]
    movs r0, #0x40
    movs r1, #0x32
    movs r2, #5
    movs r3, #2
    bl PrepItemDrawPopupBox
    ldr r3, .L080961C8 @ =0x08B905F8
    ldr r0, .L080961CC @ =0x0000B088
    str r0, [sp]
    movs r0, #4
    movs r1, #0x48
    movs r2, #0x36
    bl PutSpriteExt
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L080961C4: .4byte 0x0000A980
.L080961C8: .4byte 0x08B905F8
.L080961CC: .4byte 0x0000B088
    func_end func_08096198

    thumb_func_start func_080961D0
func_080961D0: @ 0x080961D0
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    adds r7, r6, #0
    adds r7, #0x35
    ldrb r0, [r7]
    lsls r4, r0, #1
    adds r4, r4, r0
    lsls r4, r4, #2
    adds r4, #0x7c
    bl GetGameTime
    ldr r2, .L08096248 @ =gPal
    lsrs r0, r0, #2
    movs r1, #0xf
    ands r0, r1
    lsls r0, r0, #1
    ldr r1, .L0809624C @ =0x08407400
    adds r0, r0, r1
    ldrh r0, [r0]
    ldr r1, .L08096250 @ =0x000002DA
    adds r2, r2, r1
    strh r0, [r2]
    bl EnablePalSync
    ldr r1, .L08096254 @ =0x08CC4FA0
    ldrb r2, [r7]
    lsls r0, r2, #2
    adds r0, r0, r1
    ldr r3, [r0]
    movs r5, #0xc5
    lsls r5, r5, #7
    str r5, [sp]
    movs r0, #4
    adds r1, r4, #0
    movs r2, #0x18
    bl PutSprite
    ldr r3, .L08096258 @ =0x08CC4F90
    str r5, [sp]
    movs r0, #4
    adds r1, r4, #0
    movs r2, #0x18
    bl PutSprite
    ldrb r7, [r7]
    lsls r0, r7, #1
    adds r6, #0x4c
    adds r6, r6, r0
    ldrh r1, [r6]
    ldr r0, .L0809625C @ =0x02012466
    ldrh r2, [r0]
    movs r0, #0xb
    movs r3, #7
    bl UpdateMenuScrollBarConfig
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08096248: .4byte gPal
.L0809624C: .4byte 0x08407400
.L08096250: .4byte 0x000002DA
.L08096254: .4byte 0x08CC4FA0
.L08096258: .4byte 0x08CC4F90
.L0809625C: .4byte 0x02012466
    func_end func_080961D0

    thumb_func_start func_08096260
func_08096260: @ 0x08096260
    push {r4, r5, r6, lr}
    movs r5, #0
    lsls r2, r2, #0xc
    ldr r4, .L0809629C @ =0x0001FFFF
    adds r3, r1, #0
    ands r3, r4
    lsrs r3, r3, #5
    adds r6, r2, r3
    movs r3, #0x80
    lsls r3, r3, #2
    adds r1, r1, r3
    ands r1, r4
    lsrs r1, r1, #5
    adds r2, r2, r1
    adds r3, r0, #0
    adds r3, #0x40
    adds r1, r0, #0
.L08096282:
    adds r0, r6, r5
    strh r0, [r1]
    adds r0, r2, r5
    strh r0, [r3]
    adds r3, #2
    adds r1, #2
    adds r5, #1
    cmp r5, #0xe
    ble .L08096282
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809629C: .4byte 0x0001FFFF
    func_end func_08096260

    thumb_func_start func_080962A0
func_080962A0: @ 0x080962A0
    push {r4, r5, r6, lr}
    mov r6, sl
    mov r5, sb
    mov r4, r8
    push {r4, r5, r6}
    ldr r5, .L0809636C @ =gDispIo
    movs r4, #2
    rsbs r4, r4, #0
    adds r0, r4, #0
    ldrb r1, [r5, #1]
    ands r0, r1
    movs r1, #3
    rsbs r1, r1, #0
    mov sl, r1
    ands r0, r1
    subs r1, #2
    mov sb, r1
    ands r0, r1
    subs r1, #4
    mov r8, r1
    ands r0, r1
    movs r6, #0x11
    rsbs r6, r6, #0
    ands r0, r6
    strb r0, [r5, #1]
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r1, [r5]
    ands r0, r1
    strb r0, [r5]
    movs r0, #0
    bl InitBgs
    movs r0, #0
    bl SetOnHBlankA
    ldrb r0, [r5, #1]
    ands r4, r0
    mov r1, sl
    ands r4, r1
    mov r0, sb
    ands r4, r0
    mov r1, r8
    ands r4, r1
    ands r4, r6
    strb r4, [r5, #1]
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
    movs r2, #4
    rsbs r2, r2, #0
    adds r0, r2, #0
    ldrb r1, [r5, #0xc]
    ands r0, r1
    movs r1, #1
    orrs r0, r1
    strb r0, [r5, #0xc]
    adds r0, r2, #0
    ldrb r1, [r5, #0x10]
    ands r0, r1
    movs r1, #2
    orrs r0, r1
    strb r0, [r5, #0x10]
    ldrb r0, [r5, #0x14]
    ands r2, r0
    strb r2, [r5, #0x14]
    movs r0, #3
    ldrb r1, [r5, #0x18]
    orrs r0, r1
    strb r0, [r5, #0x18]
    bl InitFaces
    bl ResetText
    bl InitIcons
    bl UnpackUiWindowFrameGraphics
    bl PrepRestartMuralBackground
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809636C: .4byte gDispIo
    func_end func_080962A0

    thumb_func_start func_08096370
func_08096370: @ 0x08096370
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    adds r7, r0, #0
    bl ApplySystemObjectsGraphics
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    adds r0, r7, #0
    adds r0, #0x35
    ldrb r0, [r0]
    lsls r1, r0, #1
    adds r0, r7, #0
    adds r0, #0x4c
    adds r0, r0, r1
    ldrh r2, [r0]
    subs r2, #0x28
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    ldr r0, .L080965D4 @ =0x06016000
    movs r1, #1
    rsbs r1, r1, #0
    bl LoadHelpBoxGfx
    movs r0, #4
    bl ApplyIconPalettes
    movs r0, #0xa0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    movs r0, #0xc0
    lsls r0, r0, #6
    movs r1, #0xa
    bl func_08091994
    ldr r0, .L080965D8 @ =gBg1Tm
    ldr r1, .L080965DC @ =0x0840E5D4
    movs r2, #0xa5
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    movs r0, #7
    bl EnableBgSync
    movs r1, #0xe0
    lsls r1, r1, #4
    movs r3, #0xc0
    lsls r3, r3, #4
    movs r0, #0
    mov sb, r0
    str r0, [sp]
    str r7, [sp, #4]
    movs r0, #0xd
    movs r2, #0xf
    bl StartSysBrownBox
    movs r0, #0
    movs r1, #0x98
    movs r2, #6
    movs r3, #2
    bl EnableSysBrownBox
    ldr r0, [r7, #0x2c]
    ldr r0, [r0]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r0, r7, #0
    bl StartUiCursorHand
    adds r0, r7, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    ldr r1, .L080965E0 @ =gDispIo
    mov ip, r1
    movs r6, #0x20
    ldrb r0, [r1, #1]
    orrs r0, r6
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    mov r2, ip
    strb r0, [r2, #1]
    mov r1, ip
    adds r1, #0x2d
    movs r0, #0x80
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x28
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xe0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x98
    strb r0, [r1]
    movs r5, #0x34
    add r5, ip
    mov r8, r5
    movs r0, #1
    ldrb r1, [r5]
    orrs r1, r0
    movs r2, #2
    orrs r1, r2
    movs r2, #4
    orrs r1, r2
    movs r4, #8
    orrs r1, r4
    movs r3, #0x10
    orrs r1, r3
    movs r5, #0x36
    add r5, ip
    mov sl, r5
    ldrb r2, [r5]
    orrs r0, r2
    movs r5, #2
    orrs r0, r5
    movs r2, #5
    rsbs r2, r2, #0
    ands r0, r2
    orrs r0, r4
    orrs r0, r3
    orrs r1, r6
    mov r2, r8
    strb r1, [r2]
    orrs r0, r6
    mov r5, sl
    strb r0, [r5]
    mov r1, ip
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x44
    mov r5, sb
    strb r5, [r0]
    adds r0, #1
    strb r5, [r0]
    adds r1, #0xa
    movs r0, #8
    strb r0, [r1]
    adds r0, r7, #0
    bl StartGreenText
    movs r0, #0xc8
    movs r1, #0x90
    adds r2, r7, #0
    bl StartHelpPromptSprite
    ldr r4, .L080965E4 @ =0x02012B68
    adds r0, r4, #0
    movs r1, #4
    bl InitText
    adds r0, r4, #0
    adds r0, #8
    movs r1, #4
    bl InitText
    bl func_08095F90
    adds r4, #0x10
    movs r5, #4
.L080964EA:
    adds r0, r4, #0
    movs r1, #7
    bl InitText
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bge .L080964EA
    adds r6, r7, #0
    adds r6, #0x35
    movs r0, #0x4c
    adds r0, r0, r7
    mov r8, r0
    ldr r4, .L080965E8 @ =0x02012BA0
    movs r5, #7
.L08096508:
    adds r0, r4, #0
    movs r1, #7
    bl InitTextDb
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bge .L08096508
    ldr r0, .L080965EC @ =func_08095ED8
    bl SetOnHBlankA
    movs r4, #0x80
    lsls r4, r4, #7
    adds r0, r4, #0
    movs r1, #6
    bl func_08095C6C
    ldr r5, .L080965F0 @ =0x02022D3E
    adds r0, r5, #0
    adds r1, r4, #0
    movs r2, #6
    bl func_08096260
    ldr r0, .L080965F4 @ =0x08405754
    ldr r1, .L080965F8 @ =0x06015000
    bl Decompress
    adds r0, r7, #0
    bl StartMenuScrollBar
    movs r0, #0xb0
    lsls r0, r0, #7
    movs r1, #6
    bl InitMenuScrollBarImg
    movs r0, #0xe2
    movs r1, #0x30
    bl PutMenuScrollBarAt
    bl TryHideMenuScrollBar
    ldr r0, [r7, #0x2c]
    ldrb r1, [r6]
    movs r2, #1
    bl func_08091138
    ldr r4, .L080965E8 @ =0x02012BA0
    ldr r1, .L080965FC @ =0x02023C7E
    ldrb r6, [r6]
    lsls r0, r6, #1
    add r0, r8
    ldrh r0, [r0]
    lsrs r2, r0, #4
    ldr r3, [r7, #0x2c]
    adds r0, r4, #0
    bl func_08095CA8
    movs r0, #4
    bl EnableBgSync
    movs r1, #0xb3
    lsls r1, r1, #1
    adds r5, r5, r1
    subs r4, #0x28
    ldr r2, [r7, #0x2c]
    adds r0, r5, #0
    adds r1, r4, #0
    movs r3, #0
    bl func_08094230
    bl func_08096054
    adds r0, r7, #0
    bl StartUiSpinningArrows
    movs r1, #0xa0
    lsls r1, r1, #2
    movs r0, #0
    movs r2, #2
    bl LoadUiSpinningArrowGfx
    movs r0, #0x78
    movs r1, #0x18
    movs r2, #0xea
    movs r3, #0x18
    bl SetUiSpinningArrowPositions
    movs r0, #3
    bl SetUiSpinningArrowConfig
    ldr r0, .L08096600 @ =func_080961D0
    adds r1, r7, #0
    bl StartParallelWorker
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080965D4: .4byte 0x06016000
.L080965D8: .4byte gBg1Tm
.L080965DC: .4byte 0x0840E5D4
.L080965E0: .4byte gDispIo
.L080965E4: .4byte 0x02012B68
.L080965E8: .4byte 0x02012BA0
.L080965EC: .4byte func_08095ED8
.L080965F0: .4byte 0x02022D3E
.L080965F4: .4byte 0x08405754
.L080965F8: .4byte 0x06015000
.L080965FC: .4byte 0x02023C7E
.L08096600: .4byte func_080961D0
    func_end func_08096370

    thumb_func_start func_08096604
func_08096604: @ 0x08096604
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #0
    adds r1, r4, #0
    bl func_08095C28
    movs r0, #0
    bl DisableUiCursorHand
    adds r0, r4, #0
    bl func_08095FCC
    adds r0, r4, #0
    adds r0, #0x33
    ldrb r0, [r0]
    lsls r1, r0, #4
    adds r1, #0x24
    movs r3, #0x80
    lsls r3, r3, #3
    movs r0, #0x44
    movs r2, #4
    bl ShowSysHandCursor
    ldr r0, .L0809665C @ =func_08096160
    bl GetParallelWorker
    bl Proc_End
    ldr r0, .L08096660 @ =func_08096198
    bl GetParallelWorker
    bl Proc_End
    ldr r0, .L08096664 @ =func_08096110
    adds r1, r4, #0
    bl StartParallelWorker
    movs r0, #7
    bl EnableBgSync
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809665C: .4byte func_08096160
.L08096660: .4byte func_08096198
.L08096664: .4byte func_08096110
    func_end func_08096604

    thumb_func_start func_08096668
func_08096668: @ 0x08096668
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    adds r4, r5, #0
    adds r4, #0x33
    ldrb r6, [r4]
    ldrh r0, [r5, #0x38]
    cmp r0, #0
    beq .L0809667A
    b .L080967D4
.L0809667A:
    ldr r1, .L08096698 @ =gpKeySt
    ldr r0, [r1]
    ldrh r3, [r0, #8]
    movs r7, #1
    adds r0, r7, #0
    ands r0, r3
    adds r2, r1, #0
    cmp r0, #0
    bne .L0809668E
    b .L08096784
.L0809668E:
    cmp r6, #0
    beq .L0809669C
    cmp r6, #1
    beq .L08096708
    b .L08096888
    .align 2, 0
.L08096698: .4byte gpKeySt
.L0809669C:
    bl func_08090C48
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x63
    bhi .L08096768
    ldr r0, [r5, #0x2c]
    bl GetUnitItemCount
    cmp r0, #0
    ble .L08096768
    ldrb r4, [r4]
    lsls r2, r4, #4
    adds r2, #0x24
    movs r0, #0
    movs r1, #0x44
    movs r3, #2
    bl SetUiCursorHandConfig
    ldr r0, .L080966F8 @ =func_08096110
    bl GetParallelWorker
    bl Proc_End
    ldr r0, .L080966FC @ =func_08096160
    adds r1, r5, #0
    bl StartParallelWorker
    movs r0, #1
    adds r1, r5, #0
    bl func_08095C28
    ldr r0, .L08096700 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080966EE
    ldr r0, .L08096704 @ =0x0000038A
    bl m4aSongNumStart
.L080966EE:
    adds r0, r5, #0
    movs r1, #3
    bl Proc_Goto
    b .L08096888
    .align 2, 0
.L080966F8: .4byte func_08096110
.L080966FC: .4byte func_08096160
.L08096700: .4byte gPlaySt
.L08096704: .4byte 0x0000038A
.L08096708:
    ldr r0, [r5, #0x2c]
    bl GetUnitItemCount
    cmp r0, #4
    bgt .L08096768
    ldrb r4, [r4]
    lsls r2, r4, #4
    adds r2, #0x24
    movs r0, #0
    movs r1, #0x44
    movs r3, #2
    bl SetUiCursorHandConfig
    ldr r0, .L08096758 @ =func_08096110
    bl GetParallelWorker
    bl Proc_End
    ldr r0, .L0809675C @ =func_08096198
    adds r1, r5, #0
    bl StartParallelWorker
    movs r0, #2
    adds r1, r5, #0
    bl func_08095C28
    ldr r0, .L08096760 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809674E
    ldr r0, .L08096764 @ =0x0000038A
    bl m4aSongNumStart
.L0809674E:
    adds r0, r5, #0
    movs r1, #4
    bl Proc_Goto
    b .L08096888
    .align 2, 0
.L08096758: .4byte func_08096110
.L0809675C: .4byte func_08096198
.L08096760: .4byte gPlaySt
.L08096764: .4byte 0x0000038A
.L08096768:
    ldr r0, .L08096780 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L08096776
    b .L08096888
.L08096776:
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L08096888
    .align 2, 0
.L08096780: .4byte gPlaySt
.L08096784:
    movs r0, #2
    ands r0, r3
    cmp r0, #0
    beq .L080967B0
    adds r0, r5, #0
    movs r1, #8
    bl Proc_Goto
    ldr r0, .L080967A8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08096888
    ldr r0, .L080967AC @ =0x0000038B
    bl m4aSongNumStart
    b .L08096888
    .align 2, 0
.L080967A8: .4byte gPlaySt
.L080967AC: .4byte 0x0000038B
.L080967B0:
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r3
    cmp r0, #0
    beq .L080967F4
    lsls r1, r6, #4
    adds r1, #0x24
    ldr r2, .L080967D0 @ =0x08CC4B8C
    lsls r0, r6, #2
    adds r0, r0, r2
    ldr r2, [r0]
    movs r0, #0x44
    bl StartHelpBox
    strh r7, [r5, #0x38]
    b .L08096888
    .align 2, 0
.L080967D0: .4byte 0x08CC4B8C
.L080967D4:
    ldr r2, .L080967F0 @ =gpKeySt
    ldr r1, [r2]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080967F4
    bl CloseHelpBox
    movs r0, #0
    strh r0, [r5, #0x38]
    b .L08096888
    .align 2, 0
.L080967F0: .4byte gpKeySt
.L080967F4:
    ldr r3, [r2]
    movs r1, #0x40
    adds r0, r1, #0
    ldrh r4, [r3, #6]
    ands r0, r4
    adds r4, r5, #0
    adds r4, #0x33
    cmp r0, #0
    beq .L0809681E
    ldrb r0, [r4]
    cmp r0, #0
    beq .L08096810
    subs r0, #1
    b .L0809681C
.L08096810:
    adds r0, r1, #0
    ldrh r3, [r3, #8]
    ands r0, r3
    cmp r0, #0
    beq .L0809681E
    movs r0, #1
.L0809681C:
    strb r0, [r4]
.L0809681E:
    ldr r1, [r2]
    movs r2, #0x80
    adds r0, r2, #0
    ldrh r3, [r1, #6]
    ands r0, r3
    cmp r0, #0
    beq .L08096844
    ldrb r0, [r4]
    cmp r0, #0
    bne .L08096836
    adds r0, #1
    b .L08096842
.L08096836:
    adds r0, r2, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08096844
    movs r0, #0
.L08096842:
    strb r0, [r4]
.L08096844:
    ldrb r0, [r4]
    cmp r6, r0
    beq .L08096888
    ldr r0, .L08096890 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809685C
    ldr r0, .L08096894 @ =0x00000386
    bl m4aSongNumStart
.L0809685C:
    ldrb r3, [r4]
    lsls r1, r3, #4
    adds r1, #0x24
    movs r3, #0x80
    lsls r3, r3, #3
    movs r0, #0x44
    movs r2, #4
    bl ShowSysHandCursor
    ldrh r0, [r5, #0x38]
    cmp r0, #0
    beq .L08096888
    ldrb r0, [r4]
    lsls r1, r0, #4
    adds r1, #0x24
    ldr r2, .L08096898 @ =0x08CC4B8C
    lsls r0, r0, #2
    adds r0, r0, r2
    ldr r2, [r0]
    movs r0, #0x44
    bl StartHelpBox
.L08096888:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08096890: .4byte gPlaySt
.L08096894: .4byte 0x00000386
.L08096898: .4byte 0x08CC4B8C
    func_end func_08096668

    thumb_func_start func_0809689C
func_0809689C: @ 0x0809689C
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    bl InitIcons
    ldr r0, [r4, #0x2c]
    adds r5, r4, #0
    adds r5, #0x35
    ldrb r1, [r5]
    movs r2, #1
    bl func_08091138
    ldr r0, .L0809692C @ =0x02012BA0
    ldr r1, .L08096930 @ =0x02023C7E
    ldrb r3, [r5]
    lsls r2, r3, #1
    adds r6, r4, #0
    adds r6, #0x4c
    adds r2, r6, r2
    ldrh r2, [r2]
    lsrs r2, r2, #4
    ldr r3, [r4, #0x2c]
    bl func_08095CA8
    ldr r0, .L08096934 @ =0x02022EA4
    ldr r1, [r4, #0x2c]
    bl func_08094314
    ldrb r1, [r5]
    lsls r0, r1, #1
    adds r7, r4, #0
    adds r7, #0x3a
    adds r1, r7, r0
    ldrh r1, [r1]
    lsls r1, r1, #4
    adds r0, r6, r0
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x80
    movs r2, #0xb
    bl ShowSysHandCursor
    movs r0, #5
    bl EnableBgSync
    ldrh r0, [r4, #0x38]
    cmp r0, #0
    beq .L08096948
    ldr r0, .L08096938 @ =0x02012466
    ldrh r0, [r0]
    cmp r0, #0
    beq .L08096940
    ldr r2, .L0809693C @ =0x020117E4
    ldrb r5, [r5]
    lsls r3, r5, #1
    adds r0, r7, r3
    ldrh r1, [r0]
    lsls r0, r1, #2
    adds r0, r0, r2
    ldrh r2, [r0, #2]
    lsls r1, r1, #4
    adds r3, r6, r3
    ldrh r0, [r3]
    subs r0, #0x28
    subs r1, r1, r0
    movs r0, #0x80
    bl StartItemHelpBox
    movs r0, #1
    b .L08096946
    .align 2, 0
.L0809692C: .4byte 0x02012BA0
.L08096930: .4byte 0x02023C7E
.L08096934: .4byte 0x02022EA4
.L08096938: .4byte 0x02012466
.L0809693C: .4byte 0x020117E4
.L08096940:
    bl CloseHelpBox
    movs r0, #0xff
.L08096946:
    strh r0, [r4, #0x38]
.L08096948:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809689C

    thumb_func_start func_08096950
func_08096950: @ 0x08096950
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r3, #0
    movs r7, #4
    adds r0, #0x34
    ldrb r1, [r0]
    adds r1, #1
    strb r1, [r0]
    ldrb r4, [r0]
    cmp r4, #4
    bge .L0809697C
    subs r1, r7, r4
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #5
    muls r0, r1, r0
    movs r1, #0x10
    bl __divsi3
    adds r3, r0, #0
    subs r3, #0x60
.L0809697C:
    adds r5, r6, #0
    adds r5, #0x35
    cmp r4, #4
    bne .L0809699C
    ldrb r0, [r5]
    cmp r0, #0
    bne .L0809698E
    movs r0, #8
    b .L08096990
.L0809698E:
    subs r0, #1
.L08096990:
    strb r0, [r5]
    adds r0, r6, #0
    str r3, [sp]
    bl func_0809689C
    ldr r3, [sp]
.L0809699C:
    adds r4, r6, #0
    adds r4, #0x34
    ldrb r1, [r4]
    cmp r1, r7
    blt .L080969BC
    subs r1, r1, r7
    subs r1, r7, r1
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #5
    muls r0, r1, r0
    adds r1, r7, #0
    muls r1, r7, r1
    bl __divsi3
    adds r3, r0, #0
.L080969BC:
    movs r0, #0xff
    ands r3, r0
    ldrb r5, [r5]
    lsls r1, r5, #1
    adds r0, r6, #0
    adds r0, #0x4c
    adds r0, r0, r1
    ldrh r2, [r0]
    subs r2, #0x28
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    adds r1, r3, #0
    bl SetBgOffset
    lsls r0, r7, #1
    ldrb r4, [r4]
    cmp r4, r0
    bne .L080969EA
    adds r0, r6, #0
    movs r1, #4
    bl Proc_Goto
.L080969EA:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08096950

    thumb_func_start func_080969F4
func_080969F4: @ 0x080969F4
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r3, #0
    movs r7, #4
    adds r0, #0x34
    ldrb r1, [r0]
    adds r1, #1
    strb r1, [r0]
    ldrb r4, [r0]
    cmp r4, #4
    bge .L08096A20
    subs r1, r7, r4
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #5
    muls r0, r1, r0
    movs r1, #0x10
    bl __divsi3
    movs r1, #0x60
    subs r3, r1, r0
.L08096A20:
    adds r5, r6, #0
    adds r5, #0x35
    cmp r4, #4
    bne .L08096A40
    ldrb r0, [r5]
    cmp r0, #8
    bne .L08096A32
    movs r0, #0
    b .L08096A34
.L08096A32:
    adds r0, #1
.L08096A34:
    strb r0, [r5]
    adds r0, r6, #0
    str r3, [sp]
    bl func_0809689C
    ldr r3, [sp]
.L08096A40:
    adds r4, r6, #0
    adds r4, #0x34
    ldrb r1, [r4]
    cmp r1, r7
    blt .L08096A60
    subs r1, r1, r7
    subs r1, r7, r1
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #5
    muls r0, r1, r0
    adds r1, r7, #0
    muls r1, r7, r1
    bl __divsi3
    rsbs r3, r0, #0
.L08096A60:
    movs r0, #0xff
    ands r3, r0
    ldrb r5, [r5]
    lsls r1, r5, #1
    adds r0, r6, #0
    adds r0, #0x4c
    adds r0, r0, r1
    ldrh r2, [r0]
    subs r2, #0x28
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    adds r1, r3, #0
    bl SetBgOffset
    lsls r0, r7, #1
    ldrb r4, [r4]
    cmp r4, r0
    bne .L08096A8E
    adds r0, r6, #0
    movs r1, #4
    bl Proc_Goto
.L08096A8E:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080969F4

    thumb_func_start func_08096A98
func_08096A98: @ 0x08096A98
    push {r4, r5, lr}
    mov ip, r0
    ldr r0, .L08096AC0 @ =0x02012466
    ldrh r4, [r0]
    adds r5, r0, #0
    cmp r4, #0
    bne .L08096AC4
    mov r3, ip
    adds r3, #0x35
    ldrb r1, [r3]
    lsls r0, r1, #1
    mov r1, ip
    adds r1, #0x3a
    adds r1, r1, r0
    mov r2, ip
    adds r2, #0x4c
    adds r0, r2, r0
    strh r4, [r0]
    strh r4, [r1]
    b .L08096AE2
    .align 2, 0
.L08096AC0: .4byte 0x02012466
.L08096AC4:
    mov r2, ip
    adds r2, #0x35
    ldrb r0, [r2]
    lsls r1, r0, #1
    mov r0, ip
    adds r0, #0x3a
    adds r0, r0, r1
    ldrh r4, [r5]
    subs r4, #1
    adds r3, r2, #0
    adds r2, #0x17
    ldrh r1, [r0]
    cmp r1, r4
    ble .L08096AE2
    strh r4, [r0]
.L08096AE2:
    ldrh r0, [r5]
    cmp r0, #6
    bls .L08096B00
    ldrb r1, [r3]
    lsls r0, r1, #1
    adds r4, r2, r0
    ldrh r1, [r4]
    lsrs r0, r1, #4
    adds r0, #7
    ldrh r1, [r5]
    cmp r0, r1
    ble .L08096B00
    subs r0, r1, #7
    lsls r0, r0, #4
    strh r0, [r4]
.L08096B00:
    ldrb r3, [r3]
    lsls r0, r3, #1
    adds r0, r2, r0
    ldrh r2, [r0]
    subs r2, #0x28
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08096A98

    thumb_func_start func_08096B1C
func_08096B1C: @ 0x08096B1C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    mov ip, r0
    adds r0, #0x35
    ldrb r0, [r0]
    lsls r2, r0, #1
    mov r0, ip
    adds r0, #0x3a
    adds r4, r0, r2
    ldrh r3, [r4]
    lsls r1, r3, #4
    adds r0, #0x12
    adds r0, r0, r2
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    cmp r1, #0x37
    bgt .L08096B4A
    cmp r3, #0
    beq .L08096B4A
    adds r0, r3, #1
    strh r0, [r4]
.L08096B4A:
    mov r4, ip
    adds r4, #0x35
    ldrb r1, [r4]
    lsls r0, r1, #1
    mov r3, ip
    adds r3, #0x3a
    adds r6, r3, r0
    ldrh r5, [r6]
    lsls r1, r5, #4
    mov r2, ip
    adds r2, #0x4c
    adds r0, r2, r0
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    adds r7, r3, #0
    mov r8, r2
    cmp r1, #0x78
    ble .L08096B7E
    ldr r0, .L08096BAC @ =0x02012466
    ldrh r0, [r0]
    subs r0, #1
    cmp r5, r0
    beq .L08096B7E
    subs r0, r5, #1
    strh r0, [r6]
.L08096B7E:
    mov r0, ip
    bl func_08096A98
    ldrb r4, [r4]
    lsls r0, r4, #1
    adds r1, r7, r0
    ldrh r1, [r1]
    lsls r1, r1, #4
    add r0, r8
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x80
    movs r2, #0xb
    bl ShowSysHandCursor
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08096BAC: .4byte 0x02012466
    func_end func_08096B1C

    thumb_func_start func_08096BB0
func_08096BB0: @ 0x08096BB0
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r4, r0, #0
    adds r7, r1, #0
    bl InitIcons
    ldr r0, .L08096C48 @ =0x02023C7E
    mov r8, r0
    adds r6, r4, #0
    adds r6, #0x35
    ldrb r1, [r6]
    lsls r0, r1, #1
    adds r5, r4, #0
    adds r5, #0x4c
    adds r0, r5, r0
    ldrh r0, [r0]
    lsrs r1, r0, #4
    mov r0, r8
    bl func_08095DC0
    ldr r0, .L08096C4C @ =0x02022EA4
    ldr r1, [r4, #0x2c]
    bl func_08094314
    movs r0, #5
    bl EnableBgSync
    cmp r7, #0
    bge .L08096C02
    ldr r0, .L08096C50 @ =0x02012BA0
    ldrb r2, [r6]
    lsls r1, r2, #1
    adds r1, r5, r1
    ldrh r1, [r1]
    lsrs r2, r1, #4
    subs r2, #1
    ldr r3, [r4, #0x2c]
    mov r1, r8
    bl func_08095E24
.L08096C02:
    cmp r7, #0
    ble .L08096C1C
    ldr r0, .L08096C50 @ =0x02012BA0
    ldrb r2, [r6]
    lsls r1, r2, #1
    adds r1, r5, r1
    ldrh r1, [r1]
    lsrs r2, r1, #4
    adds r2, #7
    ldr r3, [r4, #0x2c]
    mov r1, r8
    bl func_08095E24
.L08096C1C:
    ldrb r1, [r6]
    lsls r0, r1, #1
    adds r0, r5, r0
    ldrh r2, [r0]
    adds r1, r2, r7
    strh r1, [r0]
    ldrb r6, [r6]
    lsls r0, r6, #1
    adds r0, r5, r0
    ldrh r2, [r0]
    subs r2, #0x28
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08096C48: .4byte 0x02023C7E
.L08096C4C: .4byte 0x02022EA4
.L08096C50: .4byte 0x02012BA0
    func_end func_08096BB0

    thumb_func_start func_08096C54
func_08096C54: @ 0x08096C54
    push {lr}
    bl func_08096054
    pop {r0}
    bx r0
    func_end func_08096C54

    thumb_func_start func_08096C60
func_08096C60: @ 0x08096C60
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r7, r0, #0
    ldr r0, [r7, #0x2c]
    bl GetUnitItemCount
    adds r2, r0, #0
    cmp r2, #5
    beq .L08096C7C
    ldr r0, .L08096C94 @ =0x02012466
    ldrh r0, [r0]
    cmp r0, #0
    bne .L08096C9C
.L08096C7C:
    ldr r0, .L08096C98 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L08096C8A
    b .L08096DAE
.L08096C8A:
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L08096DAE
    .align 2, 0
.L08096C94: .4byte 0x02012466
.L08096C98: .4byte gPlaySt
.L08096C9C:
    movs r5, #0
    strh r5, [r7, #0x38]
    ldr r1, [r7, #0x2c]
    lsls r0, r2, #1
    adds r1, #0x1e
    adds r1, r1, r0
    ldr r4, .L08096D7C @ =0x020117E4
    movs r0, #0x35
    adds r0, r0, r7
    mov r8, r0
    ldrb r2, [r0]
    lsls r0, r2, #1
    adds r6, r7, #0
    adds r6, #0x3a
    adds r0, r6, r0
    ldrh r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r4
    ldrh r0, [r0, #2]
    strh r0, [r1]
    ldr r0, [r7, #0x2c]
    bl UnitRemoveInvalidItems
    mov r3, r8
    ldrb r3, [r3]
    lsls r0, r3, #1
    adds r0, r6, r0
    ldrh r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r4
    strh r5, [r0, #2]
    bl func_0809120C
    ldr r0, [r7, #0x2c]
    mov r2, r8
    ldrb r1, [r2]
    movs r2, #1
    bl func_08091138
    adds r0, r7, #0
    bl func_08096A98
    bl InitIcons
    ldr r0, .L08096D80 @ =0x02022EA4
    ldr r4, .L08096D84 @ =0x02012B78
    ldr r2, [r7, #0x2c]
    adds r1, r4, #0
    movs r3, #0
    bl func_08094230
    adds r4, #0x28
    ldr r1, .L08096D88 @ =0x02023C7E
    mov r3, r8
    ldrb r3, [r3]
    lsls r0, r3, #1
    adds r5, r7, #0
    adds r5, #0x4c
    adds r0, r5, r0
    ldrh r0, [r0]
    lsrs r2, r0, #4
    ldr r3, [r7, #0x2c]
    adds r0, r4, #0
    bl func_08095CA8
    ldr r0, .L08096D8C @ =func_08096C54
    movs r1, #1
    adds r2, r7, #0
    bl StartParallelFiniteLoop
    mov r1, r8
    ldrb r1, [r1]
    lsls r0, r1, #1
    adds r6, r6, r0
    ldrh r6, [r6]
    lsls r1, r6, #4
    adds r5, r5, r0
    ldrh r0, [r5]
    subs r0, #0x28
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x80
    movs r2, #0xb
    bl ShowSysHandCursor
    movs r0, #5
    bl EnableBgSync
    ldr r1, .L08096D90 @ =gActionSt
    movs r0, #0x19
    strb r0, [r1, #0x11]
    ldr r0, [r7, #0x2c]
    bl GetUnitItemCount
    cmp r0, #5
    bne .L08096D9C
    adds r0, r7, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L08096D94 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08096DAE
    ldr r0, .L08096D98 @ =0x0000038B
    bl m4aSongNumStart
    b .L08096DAE
    .align 2, 0
.L08096D7C: .4byte 0x020117E4
.L08096D80: .4byte 0x02022EA4
.L08096D84: .4byte 0x02012B78
.L08096D88: .4byte 0x02023C7E
.L08096D8C: .4byte func_08096C54
.L08096D90: .4byte gActionSt
.L08096D94: .4byte gPlaySt
.L08096D98: .4byte 0x0000038B
.L08096D9C:
    ldr r0, .L08096DB8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08096DAE
    ldr r0, .L08096DBC @ =0x0000038A
    bl m4aSongNumStart
.L08096DAE:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08096DB8: .4byte gPlaySt
.L08096DBC: .4byte 0x0000038A
    func_end func_08096C60

    thumb_func_start func_08096DC0
func_08096DC0: @ 0x08096DC0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r4, r0, #0
    adds r7, r4, #0
    adds r7, #0x35
    ldrb r0, [r7]
    lsls r1, r0, #1
    movs r2, #0x3a
    adds r2, r2, r4
    mov r8, r2
    adds r0, r2, r1
    ldrh r0, [r0]
    mov sl, r0
    adds r5, r4, #0
    adds r5, #0x4c
    adds r6, r5, r1
    movs r3, #0xf
    ldrh r0, [r6]
    ands r0, r3
    mov sb, r0
    cmp r0, #0
    beq .L08096DF4
    b .L08096FEC
.L08096DF4:
    ldrh r0, [r4, #0x38]
    cmp r0, #0
    beq .L08096DFE
    cmp r0, #0xff
    bne .L08096EA0
.L08096DFE:
    ldr r1, .L08096E38 @ =gpKeySt
    ldr r0, [r1]
    ldrh r3, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r3
    mov r8, r1
    cmp r0, #0
    beq .L08096E60
    ldr r0, .L08096E3C @ =0x02012466
    ldrh r0, [r0]
    cmp r0, #0
    beq .L08096E44
    ldr r1, .L08096E40 @ =0x020117E4
    mov r2, sl
    lsls r0, r2, #2
    adds r0, r0, r1
    ldrh r2, [r0, #2]
    mov r3, sl
    lsls r1, r3, #4
    ldrh r0, [r6]
    subs r0, #0x28
    subs r1, r1, r0
    movs r0, #0x80
    bl StartItemHelpBox
    movs r0, #1
    strh r0, [r4, #0x38]
    b .L0809713E
    .align 2, 0
.L08096E38: .4byte gpKeySt
.L08096E3C: .4byte 0x02012466
.L08096E40: .4byte 0x020117E4
.L08096E44:
    ldr r0, .L08096E5C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L08096E52
    b .L0809713E
.L08096E52:
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L0809713E
    .align 2, 0
.L08096E5C: .4byte gPlaySt
.L08096E60:
    movs r0, #1
    ands r0, r3
    cmp r0, #0
    beq .L08096E70
    adds r0, r4, #0
    bl func_08096C60
    b .L0809713E
.L08096E70:
    movs r0, #2
    ands r0, r3
    cmp r0, #0
    beq .L08096EC0
    adds r0, r4, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L08096E98 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08096E92
    ldr r0, .L08096E9C @ =0x0000038B
    bl m4aSongNumStart
.L08096E92:
    mov r0, sb
    strh r0, [r4, #0x38]
    b .L0809713E
    .align 2, 0
.L08096E98: .4byte gPlaySt
.L08096E9C: .4byte 0x0000038B
.L08096EA0:
    ldr r2, .L08096EBC @ =gpKeySt
    ldr r1, [r2]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    mov r8, r2
    cmp r0, #0
    beq .L08096EC0
    bl CloseHelpBox
    mov r1, sb
    strh r1, [r4, #0x38]
    b .L0809713E
    .align 2, 0
.L08096EBC: .4byte gpKeySt
.L08096EC0:
    mov r3, r8
    ldr r2, [r3]
    ldrh r1, [r2, #6]
    movs r0, #0x20
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    cmp r5, #0
    beq .L08096F0C
    movs r0, #0
    bl SetUiSpinningArrowFastMaybe
    ldr r0, .L08096F04 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08096EEA
    ldr r0, .L08096F08 @ =0x00000387
    bl m4aSongNumStart
.L08096EEA:
    adds r0, r4, #0
    movs r1, #5
    bl Proc_Goto
    adds r1, r4, #0
    adds r1, #0x34
    movs r0, #0
    strb r0, [r1]
    adds r0, r4, #0
    bl func_08096950
    b .L0809713E
    .align 2, 0
.L08096F04: .4byte gPlaySt
.L08096F08: .4byte 0x00000387
.L08096F0C:
    movs r0, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L08096F4C
    movs r0, #1
    bl SetUiSpinningArrowFastMaybe
    ldr r0, .L08096F44 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08096F2C
    ldr r0, .L08096F48 @ =0x00000387
    bl m4aSongNumStart
.L08096F2C:
    adds r0, r4, #0
    movs r1, #6
    bl Proc_Goto
    adds r0, r4, #0
    adds r0, #0x34
    strb r5, [r0]
    adds r0, r4, #0
    bl func_080969F4
    b .L0809713E
    .align 2, 0
.L08096F44: .4byte gPlaySt
.L08096F48: .4byte 0x00000387
.L08096F4C:
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r2, [r2, #4]
    ands r0, r2
    cmp r0, #0
    beq .L08096F60
    adds r1, r4, #0
    adds r1, #0x32
    movs r0, #8
    b .L08096F66
.L08096F60:
    adds r1, r4, #0
    adds r1, #0x32
    movs r0, #4
.L08096F66:
    strb r0, [r1]
    adds r5, r1, #0
    mov r0, r8
    ldr r1, [r0]
    movs r2, #0x40
    adds r0, r2, #0
    ldrh r3, [r1, #6]
    ands r0, r3
    cmp r0, #0
    bne .L08096F92
    adds r0, r2, #0
    ldrh r1, [r1, #4]
    ands r0, r1
    adds r7, r4, #0
    adds r7, #0x35
    adds r6, r4, #0
    adds r6, #0x3a
    cmp r0, #0
    beq .L08096FAE
    ldrb r0, [r5]
    cmp r0, #8
    bne .L08096FAE
.L08096F92:
    adds r0, r4, #0
    adds r0, #0x35
    ldrb r2, [r0]
    lsls r1, r2, #1
    adds r2, r4, #0
    adds r2, #0x3a
    adds r3, r2, r1
    ldrh r1, [r3]
    adds r7, r0, #0
    adds r6, r2, #0
    cmp r1, #0
    beq .L08096FAE
    subs r0, r1, #1
    strh r0, [r3]
.L08096FAE:
    mov r3, r8
    ldr r1, [r3]
    movs r2, #0x80
    adds r0, r2, #0
    ldrh r3, [r1, #6]
    ands r0, r3
    cmp r0, #0
    bne .L08096FCE
    adds r0, r2, #0
    ldrh r1, [r1, #4]
    ands r0, r1
    cmp r0, #0
    beq .L0809704A
    ldrb r5, [r5]
    cmp r5, #8
    bne .L0809704A
.L08096FCE:
    ldrb r1, [r7]
    lsls r0, r1, #1
    adds r2, r6, r0
    ldrh r1, [r2]
    ldr r0, .L08096FE8 @ =0x02012466
    ldrh r0, [r0]
    subs r0, #1
    cmp r1, r0
    bge .L0809704A
    adds r0, r1, #1
    strh r0, [r2]
    b .L0809704A
    .align 2, 0
.L08096FE8: .4byte 0x02012466
.L08096FEC:
    mov r2, sl
    lsls r0, r2, #4
    ldrh r2, [r6]
    adds r1, r2, #0
    subs r1, #0x28
    subs r0, r0, r1
    cmp r0, #0x37
    bgt .L0809700A
    adds r0, r4, #0
    adds r0, #0x32
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    subs r0, r2, r0
    strh r0, [r6]
.L0809700A:
    ldrb r3, [r7]
    lsls r2, r3, #1
    mov r1, r8
    adds r0, r1, r2
    ldrh r0, [r0]
    lsls r1, r0, #4
    adds r3, r5, r2
    ldrh r2, [r3]
    adds r0, r2, #0
    subs r0, #0x28
    subs r1, r1, r0
    cmp r1, #0x78
    ble .L08097032
    adds r0, r4, #0
    adds r0, #0x32
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r0, r2, r0
    strh r0, [r3]
.L08097032:
    ldrb r2, [r7]
    lsls r0, r2, #1
    adds r0, r5, r0
    ldrh r2, [r0]
    subs r2, #0x28
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    mov r6, r8
.L0809704A:
    ldrb r3, [r7]
    lsls r0, r3, #1
    adds r0, r6, r0
    ldrh r0, [r0]
    cmp sl, r0
    beq .L0809713E
    ldr r1, .L080970B0 @ =0x020117E4
    lsls r0, r0, #2
    adds r0, r0, r1
    ldrh r0, [r0, #2]
    mov sb, r0
    ldr r0, .L080970B4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08097072
    ldr r0, .L080970B8 @ =0x00000386
    bl m4aSongNumStart
.L08097072:
    ldrb r0, [r7]
    lsls r1, r0, #1
    adds r0, r6, r1
    ldrh r5, [r0]
    lsls r3, r5, #4
    adds r2, r4, #0
    adds r2, #0x4c
    adds r1, r2, r1
    ldrh r0, [r1]
    subs r0, #0x28
    subs r1, r3, r0
    mov r8, r2
    cmp r1, #0x37
    bgt .L080970BC
    cmp r5, #0
    beq .L080970BC
    ldrh r0, [r4, #0x38]
    cmp r0, #0
    beq .L080970A2
    adds r1, #0x10
    movs r0, #0x80
    mov r2, sb
    bl StartItemHelpBox
.L080970A2:
    adds r0, r4, #0
    adds r0, #0x32
    movs r1, #0
    ldrsb r1, [r0, r1]
    rsbs r1, r1, #0
    b .L080970F4
    .align 2, 0
.L080970B0: .4byte 0x020117E4
.L080970B4: .4byte gPlaySt
.L080970B8: .4byte 0x00000386
.L080970BC:
    ldrb r1, [r7]
    lsls r0, r1, #1
    adds r1, r6, r0
    ldrh r2, [r1]
    lsls r1, r2, #4
    add r0, r8
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    cmp r1, #0x78
    ble .L08097100
    ldr r0, .L080970FC @ =0x02012466
    ldrh r0, [r0]
    subs r0, #1
    cmp r2, r0
    beq .L08097100
    ldrh r0, [r4, #0x38]
    cmp r0, #0
    beq .L080970EC
    subs r1, #0x10
    movs r0, #0x80
    mov r2, sb
    bl StartItemHelpBox
.L080970EC:
    adds r0, r4, #0
    adds r0, #0x32
    movs r1, #0
    ldrsb r1, [r0, r1]
.L080970F4:
    adds r0, r4, #0
    bl func_08096BB0
    b .L0809713E
    .align 2, 0
.L080970FC: .4byte 0x02012466
.L08097100:
    ldrh r0, [r4, #0x38]
    cmp r0, #0
    beq .L08097120
    ldrb r2, [r7]
    lsls r0, r2, #1
    adds r1, r6, r0
    ldrh r1, [r1]
    lsls r1, r1, #4
    add r0, r8
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    movs r0, #0x80
    mov r2, sb
    bl StartItemHelpBox
.L08097120:
    ldrb r7, [r7]
    lsls r0, r7, #1
    adds r1, r6, r0
    ldrh r1, [r1]
    lsls r1, r1, #4
    add r0, r8
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x80
    movs r2, #0xb
    bl ShowSysHandCursor
.L0809713E:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08096DC0

    thumb_func_start func_0809714C
func_0809714C: @ 0x0809714C
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    ldr r6, .L0809717C @ =gpKeySt
    ldr r0, [r6]
    ldrh r1, [r0, #6]
    movs r7, #0x40
    adds r0, r7, #0
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    cmp r5, #0
    beq .L08097192
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r3, r0, #0
    adds r2, r4, #0
    adds r2, #0x31
    ldrb r0, [r2]
    cmp r0, #0
    beq .L08097180
    subs r0, #1
    strb r0, [r2]
    b .L080971C2
    .align 2, 0
.L0809717C: .4byte gpKeySt
.L08097180:
    ldr r1, [r6]
    adds r0, r7, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080971E0
    subs r0, r3, #1
    strb r0, [r2]
    b .L080971C2
.L08097192:
    movs r7, #0x80
    adds r0, r7, #0
    ands r0, r1
    cmp r0, #0
    beq .L080971E0
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r2, r4, #0
    adds r2, #0x31
    ldrb r1, [r2]
    subs r0, #1
    cmp r1, r0
    bge .L080971B4
    adds r0, r1, #1
    strb r0, [r2]
    b .L080971C2
.L080971B4:
    ldr r1, [r6]
    adds r0, r7, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080971E0
    strb r5, [r2]
.L080971C2:
    ldr r0, .L080971D8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080971D4
    ldr r0, .L080971DC @ =0x00000386
    bl m4aSongNumStart
.L080971D4:
    movs r0, #1
    b .L080971E2
    .align 2, 0
.L080971D8: .4byte gPlaySt
.L080971DC: .4byte 0x00000386
.L080971E0:
    movs r0, #0
.L080971E2:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809714C

    thumb_func_start func_080971E8
func_080971E8: @ 0x080971E8
    push {lr}
    adds r0, #0x31
    ldrb r0, [r0]
    lsls r1, r0, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    pop {r0}
    bx r0
    func_end func_080971E8

    thumb_func_start func_08097204
func_08097204: @ 0x08097204
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    ldr r0, [r5, #0x2c]
    adds r7, r5, #0
    adds r7, #0x31
    ldrb r1, [r7]
    lsls r2, r1, #1
    adds r1, r0, #0
    adds r1, #0x1e
    adds r1, r1, r2
    ldrh r4, [r1]
    bl GetUnitItemCount
    ldr r0, [r5, #0x2c]
    ldrb r2, [r7]
    lsls r1, r2, #1
    adds r0, #0x1e
    adds r0, r0, r1
    movs r1, #0
    strh r1, [r0]
    ldr r0, [r5, #0x2c]
    bl UnitRemoveInvalidItems
    adds r0, r4, #0
    bl func_08090F68
    adds r6, r5, #0
    adds r6, #0x35
    strb r0, [r6]
    adds r0, r4, #0
    bl func_0802E790
    ldr r0, [r5, #0x2c]
    ldrb r1, [r6]
    movs r2, #1
    bl func_08091138
    adds r0, r5, #0
    bl func_08096A98
    bl InitIcons
    ldr r0, .L080972CC @ =0x02022EA4
    ldr r4, .L080972D0 @ =0x02012B78
    ldr r2, [r5, #0x2c]
    adds r1, r4, #0
    movs r3, #0
    bl func_08094230
    adds r4, #0x28
    ldr r1, .L080972D4 @ =0x02023C7E
    ldrb r6, [r6]
    lsls r2, r6, #1
    adds r0, r5, #0
    adds r0, #0x4c
    adds r0, r0, r2
    ldrh r0, [r0]
    lsrs r2, r0, #4
    ldr r3, [r5, #0x2c]
    adds r0, r4, #0
    bl func_08095CA8
    ldr r0, .L080972D8 @ =func_08096C54
    movs r1, #1
    adds r2, r5, #0
    bl StartParallelFiniteLoop
    movs r0, #4
    bl EnableBgSync
    ldr r0, [r5, #0x2c]
    bl GetUnitItemCount
    adds r4, r0, #0
    ldr r1, .L080972DC @ =gActionSt
    movs r0, #0x19
    strb r0, [r1, #0x11]
    cmp r4, #0
    beq .L080972AE
    bl func_08090C48
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x64
    bne .L080972E8
.L080972AE:
    adds r0, r5, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L080972E0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08097314
    ldr r0, .L080972E4 @ =0x0000038B
    bl m4aSongNumStart
    b .L08097314
    .align 2, 0
.L080972CC: .4byte 0x02022EA4
.L080972D0: .4byte 0x02012B78
.L080972D4: .4byte 0x02023C7E
.L080972D8: .4byte func_08096C54
.L080972DC: .4byte gActionSt
.L080972E0: .4byte gPlaySt
.L080972E4: .4byte 0x0000038B
.L080972E8:
    ldr r0, .L0809731C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080972FA
    ldr r0, .L08097320 @ =0x0000038A
    bl m4aSongNumStart
.L080972FA:
    ldrb r0, [r7]
    cmp r4, r0
    bgt .L08097314
    subs r0, r4, #1
    strb r0, [r7]
    lsls r1, r0, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
.L08097314:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809731C: .4byte gPlaySt
.L08097320: .4byte 0x0000038A
    func_end func_08097204

    thumb_func_start func_08097324
func_08097324: @ 0x08097324
    push {r4, r5, lr}
    adds r4, r0, #0
    ldrh r0, [r4, #0x38]
    cmp r0, #1
    bne .L0809734C
    ldr r0, .L08097348 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080973E8
    bl CloseHelpBox
    movs r0, #0
    strh r0, [r4, #0x38]
    b .L0809742A
    .align 2, 0
.L08097348: .4byte gpKeySt
.L0809734C:
    ldr r0, .L08097380 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08097384
    ldr r0, [r4, #0x2c]
    adds r1, r4, #0
    adds r1, #0x31
    ldrb r3, [r1]
    lsls r1, r3, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    beq .L0809742A
    lsls r1, r3, #4
    adds r1, #0x48
    movs r0, #0x10
    bl StartItemHelpBox
    movs r0, #1
    strh r0, [r4, #0x38]
    b .L0809742A
    .align 2, 0
.L08097380: .4byte gpKeySt
.L08097384:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080973BC
    ldr r0, [r4, #0x2c]
    adds r1, r4, #0
    adds r1, #0x31
    ldrb r1, [r1]
    bl func_08090EE8
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080973B4
    movs r1, #1
    rsbs r1, r1, #0
    ldr r2, .L080973B0 @ =0x000003AE
    adds r0, r1, #0
    adds r3, r4, #0
    bl func_08090D20
    b .L0809742A
    .align 2, 0
.L080973B0: .4byte 0x000003AE
.L080973B4:
    adds r0, r4, #0
    bl func_08097204
    b .L0809742A
.L080973BC:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080973E8
    adds r0, r4, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L080973E0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809742A
    ldr r0, .L080973E4 @ =0x0000038B
    bl m4aSongNumStart
    b .L0809742A
    .align 2, 0
.L080973E0: .4byte gPlaySt
.L080973E4: .4byte 0x0000038B
.L080973E8:
    adds r0, r4, #0
    bl func_0809714C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809742A
    adds r5, r4, #0
    adds r5, #0x31
    ldrb r0, [r5]
    lsls r1, r0, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    ldrh r0, [r4, #0x38]
    cmp r0, #1
    bne .L0809742A
    ldr r0, [r4, #0x2c]
    ldrb r3, [r5]
    lsls r1, r3, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    beq .L0809742A
    lsls r1, r3, #4
    adds r1, #0x48
    movs r0, #0x10
    bl StartItemHelpBox
.L0809742A:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08097324

    thumb_func_start func_08097430
func_08097430: @ 0x08097430
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x30
    ldrb r0, [r0]
    cmp r0, #0
    bne .L0809744C
    ldr r0, .L08097468 @ =0x08CC3BDC
    bl Proc_Find
    adds r1, r4, #0
    adds r1, #0x35
    ldrb r1, [r1]
    adds r0, #0x32
    strb r1, [r0]
.L0809744C:
    bl func_080A9D08
    adds r0, r4, #0
    bl EndAllProcChildren
    bl EndMuralBackground_
    movs r0, #0
    bl SetOnHBlankA
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08097468: .4byte 0x08CC3BDC
    func_end func_08097430

    thumb_func_start func_0809746C
func_0809746C: @ 0x0809746C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08097484 @ =0x08CC4B94
    bl Proc_StartBlocking
    str r4, [r0, #0x2c]
    adds r0, #0x30
    movs r1, #0
    strb r1, [r0]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08097484: .4byte 0x08CC4B94
    func_end func_0809746C

    thumb_func_start func_08097488
func_08097488: @ 0x08097488
    push {r4, lr}
    ldr r4, .L080974A4 @ =gActiveUnit
    ldr r0, [r4]
    cmp r0, #0
    beq .L0809749C
    bl EndAllMus
    ldr r0, [r4]
    bl ShowUnitSprite
.L0809749C:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080974A4: .4byte gActiveUnit
    func_end func_08097488

    thumb_func_start func_080974A8
func_080974A8: @ 0x080974A8
    push {r4, lr}
    ldr r4, .L080974C8 @ =gActiveUnit
    ldr r0, [r4]
    cmp r0, #0
    beq .L080974C0
    bl HideUnitSprite
    ldr r0, [r4]
    bl StartMu
    bl MU_SetDefaultFacing_Auto
.L080974C0:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080974C8: .4byte gActiveUnit
    func_end func_080974A8

    thumb_func_start func_080974CC
func_080974CC: @ 0x080974CC
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080974E8 @ =0x08CC4C74
    movs r1, #3
    bl Proc_Start
    str r4, [r0, #0x2c]
    adds r0, #0x30
    movs r1, #1
    strb r1, [r0]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080974E8: .4byte 0x08CC4C74
    func_end func_080974CC

    thumb_func_start func_080974EC
func_080974EC: @ 0x080974EC
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08097508 @ =0x08CC4C74
    movs r1, #3
    bl Proc_Start
    str r4, [r0, #0x2c]
    adds r0, #0x30
    movs r1, #2
    strb r1, [r0]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08097508: .4byte 0x08CC4C74
    func_end func_080974EC
