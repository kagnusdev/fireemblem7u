    .include "asm_prelude.inc"

    thumb_func_start func_080985A0
func_080985A0: @ 0x080985A0
    push {r4, r5, r6, lr}
    sub sp, #4
    ldr r6, .L080985CC @ =0x0000DF80
    movs r5, #0x30
    movs r4, #3
.L080985AA:
    str r6, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x10
    ldr r3, .L080985D0 @ =0x08B905F8
    bl PutSpriteExt
    adds r6, #4
    adds r5, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L080985AA
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080985CC: .4byte 0x0000DF80
.L080985D0: .4byte 0x08B905F8
    func_end func_080985A0

    thumb_func_start func_080985D4
func_080985D4: @ 0x080985D4
    push {r4, r5, lr}
    sub sp, #4
    adds r4, r0, #0
    adds r5, r1, #0
    ldr r0, .L0809860C @ =func_080985A0
    bl StartParallelWorker
    ldr r0, .L08098610 @ =0x08CC4EB4
    lsls r4, r4, #2
    adds r4, r4, r0
    ldr r0, [r4]
    ldr r1, .L08098614 @ =0x08CC4EBC
    ldr r1, [r1]
    bl DecodeMsgInBuffer
    adds r2, r0, #0
    movs r0, #0xe0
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
.L0809860C: .4byte func_080985A0
.L08098610: .4byte 0x08CC4EB4
.L08098614: .4byte 0x08CC4EBC
    func_end func_080985D4

    thumb_func_start func_08098618
func_08098618: @ 0x08098618
    ldr r0, .L08098644 @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r2, r0, #0x10
    cmp r2, #0xa0
    bls .L08098628
    movs r2, #0
.L08098628:
    cmp r2, #0xc
    bne .L08098632
    ldr r1, .L08098648 @ =0x04000050
    movs r0, #0xc8
    strh r0, [r1]
.L08098632:
    cmp r2, #0x34
    beq .L0809863A
    cmp r2, #0
    bne .L08098642
.L0809863A:
    ldr r1, .L08098648 @ =0x04000050
    ldr r2, .L0809864C @ =0x00000242
    adds r0, r2, #0
    strh r0, [r1]
.L08098642:
    bx lr
    .align 2, 0
.L08098644: .4byte 0x04000006
.L08098648: .4byte 0x04000050
.L0809864C: .4byte 0x00000242
    func_end func_08098618

    thumb_func_start func_08098650
func_08098650: @ 0x08098650
    movs r2, #0
    movs r1, #0
    strh r1, [r0, #0x34]
    movs r1, #0xff
    strh r1, [r0, #0x32]
    adds r0, #0x30
    strb r2, [r0]
    bx lr
    func_end func_08098650

    thumb_func_start func_08098660
func_08098660: @ 0x08098660
    push {r4, r5, lr}
    ldr r4, .L08098700 @ =0x02012B50
    ldr r1, .L08098704 @ =0x06011000
    adds r0, r4, #0
    movs r2, #0xb
    bl InitSpriteTextFont
    ldr r0, .L08098708 @ =0x08194674
    movs r1, #0xd8
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    adds r5, r4, #0
    adds r5, #0x90
    adds r0, r5, #0
    bl InitSpriteText
    adds r0, r4, #0
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    adds r0, r5, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    movs r0, #0x93
    lsls r0, r0, #5
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r5, #0
    movs r1, #0
    movs r2, #0
    bl Text_InsertDrawString
    ldr r0, .L0809870C @ =0x00001265
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r5, #0
    movs r1, #0x20
    movs r2, #0
    bl Text_InsertDrawString
    ldr r0, .L08098710 @ =0x00001266
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r5, #0
    movs r1, #0x40
    movs r2, #0
    bl Text_InsertDrawString
    ldr r0, .L08098714 @ =0x00001267
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r5, #0
    movs r1, #0x80
    movs r2, #3
    bl Text_InsertDrawString
    ldr r0, .L08098718 @ =0x00001259
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r5, #0
    movs r1, #0xc0
    movs r2, #3
    bl Text_InsertDrawString
    movs r0, #0
    bl SetTextFont
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08098700: .4byte 0x02012B50
.L08098704: .4byte 0x06011000
.L08098708: .4byte 0x08194674
.L0809870C: .4byte 0x00001265
.L08098710: .4byte 0x00001266
.L08098714: .4byte 0x00001267
.L08098718: .4byte 0x00001259
    func_end func_08098660

    thumb_func_start func_0809871C
func_0809871C: @ 0x0809871C
    push {r4, lr}
    sub sp, #4
    movs r0, #0xaa
    lsls r0, r0, #8
    str r0, [sp]
    movs r0, #0xa0
    movs r1, #0x68
    movs r2, #8
    movs r3, #4
    bl PrepItemDrawPopupBox
    ldr r4, .L0809877C @ =0x08B905F8
    ldr r0, .L08098780 @ =0x0000B088
    str r0, [sp]
    movs r0, #4
    movs r1, #0xb0
    movs r2, #0x6c
    adds r3, r4, #0
    bl PutSpriteExt
    ldr r0, .L08098784 @ =0x0000B08C
    str r0, [sp]
    movs r0, #4
    movs r1, #0xd0
    movs r2, #0x6c
    adds r3, r4, #0
    bl PutSpriteExt
    ldr r0, .L08098788 @ =0x0000B080
    str r0, [sp]
    movs r0, #4
    movs r1, #0xa8
    movs r2, #0x7c
    adds r3, r4, #0
    bl PutSpriteExt
    ldr r0, .L0809878C @ =0x0000B084
    str r0, [sp]
    movs r0, #4
    movs r1, #0xc8
    movs r2, #0x7c
    adds r3, r4, #0
    bl PutSpriteExt
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809877C: .4byte 0x08B905F8
.L08098780: .4byte 0x0000B088
.L08098784: .4byte 0x0000B08C
.L08098788: .4byte 0x0000B080
.L0809878C: .4byte 0x0000B084
    func_end func_0809871C

    thumb_func_start func_08098790
func_08098790: @ 0x08098790
    push {r4, lr}
    sub sp, #4
    ldr r4, .L080987D0 @ =0x08B905F8
    ldr r0, .L080987D4 @ =0x0000B090
    str r0, [sp]
    movs r0, #4
    movs r1, #0x8c
    movs r2, #0x58
    adds r3, r4, #0
    bl PutSpriteExt
    ldr r3, .L080987D8 @ =0x08B905D0
    ldr r0, .L080987DC @ =0x0000B094
    str r0, [sp]
    movs r0, #4
    movs r1, #0xac
    movs r2, #0x58
    bl PutSpriteExt
    ldr r0, .L080987E0 @ =0x0000B098
    str r0, [sp]
    movs r0, #4
    movs r1, #0x90
    movs r2, #0x38
    adds r3, r4, #0
    bl PutSpriteExt
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080987D0: .4byte 0x08B905F8
.L080987D4: .4byte 0x0000B090
.L080987D8: .4byte 0x08B905D0
.L080987DC: .4byte 0x0000B094
.L080987E0: .4byte 0x0000B098
    func_end func_08098790

    thumb_func_start func_080987E4
func_080987E4: @ 0x080987E4
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    ldr r6, .L0809883C @ =0x02022F48
    adds r0, r6, #0
    movs r1, #0xa
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    cmp r4, #0
    beq .L08098856
    adds r0, r4, #0
    bl func_080B1D90
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    cmp r5, #0
    beq .L08098816
    adds r0, r4, #0
    bl GetItemAttributes
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L08098840
.L08098816:
    adds r0, r6, #0
    adds r0, #0xa
    movs r1, #1
    movs r2, #0x14
    bl PutSpecialChar
    adds r0, r6, #0
    adds r0, #0xc
    movs r1, #1
    movs r2, #0x14
    bl PutSpecialChar
    adds r0, r6, #0
    adds r0, #0xe
    movs r1, #1
    movs r2, #0x14
    bl PutSpecialChar
    b .L0809884C
    .align 2, 0
.L0809883C: .4byte 0x02022F48
.L08098840:
    adds r0, r6, #0
    adds r0, #0xc
    movs r1, #2
    adds r2, r5, #0
    bl PutNumber
.L0809884C:
    ldr r0, .L08098864 @ =0x02022F56
    movs r1, #3
    movs r2, #0x1e
    bl PutSpecialChar
.L08098856:
    movs r0, #1
    bl EnableBgSync
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08098864: .4byte 0x02022F56
    func_end func_080987E4

    thumb_func_start func_08098868
func_08098868: @ 0x08098868
    push {r4, r5, lr}
    ldr r4, .L080988A4 @ =0x02022E48
    adds r0, r4, #0
    movs r1, #0xa
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    adds r5, r4, #0
    adds r5, #0xe
    bl GetGold
    adds r2, r0, #0
    adds r0, r5, #0
    movs r1, #2
    bl PutNumber
    adds r4, #0x10
    adds r0, r4, #0
    movs r1, #3
    movs r2, #0x1e
    bl PutSpecialChar
    movs r0, #1
    bl EnableBgSync
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080988A4: .4byte 0x02022E48
    func_end func_08098868

    thumb_func_start func_080988A8
func_080988A8: @ 0x080988A8
    push {r4, lr}
    sub sp, #8
    movs r0, #0
    bl SetTextFont
    ldr r4, .L080988FC @ =0x02022CC8
    adds r0, r4, #0
    movs r1, #0xc
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08098900 @ =0x0000125A
    bl DecodeMsg
    ldr r3, .L08098904 @ =0x02012B68
    adds r1, r4, #0
    adds r1, #0xda
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    adds r0, r3, #0
    movs r3, #2
    bl PutDrawText
    subs r4, #0x26
    movs r2, #0x9c
    lsls r2, r2, #2
    movs r0, #1
    str r0, [sp]
    movs r0, #0x4a
    adds r1, r4, #0
    movs r3, #2
    bl PutFaceChibi
    movs r0, #1
    bl EnableBgSync
    add sp, #8
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080988FC: .4byte 0x02022CC8
.L08098900: .4byte 0x0000125A
.L08098904: .4byte 0x02012B68
    func_end func_080988A8

    thumb_func_start func_08098908
func_08098908: @ 0x08098908
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    mov sb, r0
    ldr r7, .L08098B54 @ =gDispIo
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r1, [r7]
    ands r0, r1
    strb r0, [r7]
    movs r0, #0
    bl InitBgs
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
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r7, #0xc]
    ands r0, r2
    strb r0, [r7, #0xc]
    adds r0, r1, #0
    ldrb r3, [r7, #0x10]
    ands r0, r3
    movs r6, #2
    mov r8, r6
    mov r2, r8
    orrs r0, r2
    strb r0, [r7, #0x10]
    ldrb r3, [r7, #0x14]
    ands r1, r3
    strb r1, [r7, #0x14]
    movs r0, #3
    ldrb r6, [r7, #0x18]
    orrs r0, r6
    strb r0, [r7, #0x18]
    bl InitFaces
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
    ldr r0, .L08098B58 @ =0x06012800
    movs r1, #1
    rsbs r1, r1, #0
    bl LoadHelpBoxGfx
    movs r0, #4
    bl ApplyIconPalettes
    bl PrepRestartMuralBackground
    movs r0, #0xa0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    movs r0, #0x80
    lsls r0, r0, #7
    movs r1, #0xa
    bl func_08091994
    ldr r0, .L08098B5C @ =gBg1Tm
    ldr r1, .L08098B60 @ =0x0840E6AC
    movs r2, #0xa5
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    movs r0, #7
    bl EnableBgSync
    mov r1, sb
    ldr r0, [r1, #0x2c]
    bl GetUnitPortraitId
    adds r1, r0, #0
    ldr r0, .L08098B64 @ =0x00000503
    str r0, [sp]
    movs r0, #0
    movs r2, #0x44
    movs r3, #0x4a
    bl StartBmFace
    mov r0, sb
    bl StartUiCursorHand
    mov r0, sb
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    movs r5, #0x20
    ldrb r0, [r7, #1]
    orrs r0, r5
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r7, #1]
    adds r1, r7, #0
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
    movs r2, #0x34
    adds r2, r2, r7
    mov sl, r2
    movs r0, #1
    ldrb r1, [r2]
    orrs r1, r0
    mov r3, r8
    orrs r1, r3
    movs r2, #4
    orrs r1, r2
    movs r4, #8
    orrs r1, r4
    movs r3, #0x10
    orrs r1, r3
    movs r6, #0x36
    adds r6, r6, r7
    mov ip, r6
    ldrb r2, [r6]
    orrs r0, r2
    mov r6, r8
    orrs r0, r6
    movs r2, #5
    rsbs r2, r2, #0
    ands r0, r2
    orrs r0, r4
    orrs r0, r3
    orrs r1, r5
    mov r2, sl
    strb r1, [r2]
    orrs r0, r5
    mov r3, ip
    strb r0, [r3]
    adds r1, r7, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r6, [r1]
    ands r0, r6
    strb r0, [r1]
    adds r0, r7, #0
    adds r0, #0x44
    movs r1, #8
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    mov r0, sb
    bl StartGreenText
    movs r0, #0xc8
    movs r1, #0x90
    mov r2, sb
    bl StartHelpPromptSprite
    ldr r4, .L08098B68 @ =0x02012B68
    adds r0, r4, #0
    movs r1, #4
    bl InitText
    adds r0, r4, #0
    adds r0, #8
    movs r1, #2
    bl InitText
    bl func_08098660
    adds r4, #0x10
    movs r5, #4
.L08098AC4:
    adds r0, r4, #0
    movs r1, #7
    bl InitText
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bge .L08098AC4
    movs r0, #0
    bl SetOnHBlankA
    ldr r0, .L08098B6C @ =func_08098618
    bl SetOnHBlankA
    movs r0, #4
    bl EnableBgSync
    ldr r0, .L08098B70 @ =0x02022EA4
    ldr r1, .L08098B74 @ =0x02012B78
    mov r3, sb
    ldr r2, [r3, #0x2c]
    movs r3, #0
    bl func_08094230
    bl func_080988A8
    ldr r0, .L08098B78 @ =func_08098790
    mov r1, sb
    bl StartParallelWorker
    mov r6, sb
    ldr r0, [r6, #0x2c]
    mov r1, sb
    adds r1, #0x30
    ldrb r1, [r1]
    lsls r1, r1, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r0, [r0]
    bl func_080987E4
    bl func_08098868
    movs r1, #0xe0
    lsls r1, r1, #4
    movs r3, #0xc0
    lsls r3, r3, #4
    movs r0, #0
    str r0, [sp]
    str r6, [sp, #4]
    movs r0, #0xd
    movs r2, #0xf
    bl StartSysBrownBox
    movs r0, #0
    movs r1, #1
    bl SetSysBrownBoxWidth
    movs r0, #0
    movs r1, #0x88
    movs r2, #0x36
    movs r3, #2
    bl EnableSysBrownBox
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08098B54: .4byte gDispIo
.L08098B58: .4byte 0x06012800
.L08098B5C: .4byte gBg1Tm
.L08098B60: .4byte 0x0840E6AC
.L08098B64: .4byte 0x00000503
.L08098B68: .4byte 0x02012B68
.L08098B6C: .4byte func_08098618
.L08098B70: .4byte 0x02022EA4
.L08098B74: .4byte 0x02012B78
.L08098B78: .4byte func_08098790
    func_end func_08098908

    thumb_func_start func_08098B7C
func_08098B7C: @ 0x08098B7C
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    ldr r6, .L08098BAC @ =gpKeySt
    ldr r0, [r6]
    ldrh r1, [r0, #6]
    movs r7, #0x40
    adds r0, r7, #0
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    cmp r5, #0
    beq .L08098BC2
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r3, r0, #0
    adds r2, r4, #0
    adds r2, #0x30
    ldrb r0, [r2]
    cmp r0, #0
    beq .L08098BB0
    subs r0, #1
    strb r0, [r2]
    b .L08098BF2
    .align 2, 0
.L08098BAC: .4byte gpKeySt
.L08098BB0:
    ldr r1, [r6]
    adds r0, r7, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08098C10
    subs r0, r3, #1
    strb r0, [r2]
    b .L08098BF2
.L08098BC2:
    movs r7, #0x80
    adds r0, r7, #0
    ands r0, r1
    cmp r0, #0
    beq .L08098C10
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r2, r4, #0
    adds r2, #0x30
    ldrb r1, [r2]
    subs r0, #1
    cmp r1, r0
    bge .L08098BE4
    adds r0, r1, #1
    strb r0, [r2]
    b .L08098BF2
.L08098BE4:
    ldr r1, [r6]
    adds r0, r7, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08098C10
    strb r5, [r2]
.L08098BF2:
    ldr r0, .L08098C08 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08098C04
    ldr r0, .L08098C0C @ =0x00000386
    bl m4aSongNumStart
.L08098C04:
    movs r0, #1
    b .L08098C12
    .align 2, 0
.L08098C08: .4byte gPlaySt
.L08098C0C: .4byte 0x00000386
.L08098C10:
    movs r0, #0
.L08098C12:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_08098B7C

    thumb_func_start func_08098C18
func_08098C18: @ 0x08098C18
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, .L08098C6C @ =0x02022EA4
    ldr r1, .L08098C70 @ =0x02012B78
    ldr r2, [r4, #0x2c]
    movs r3, #0
    bl func_08094230
    ldr r0, [r4, #0x2c]
    adds r5, r4, #0
    adds r5, #0x30
    ldrb r2, [r5]
    lsls r1, r2, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r0, [r0]
    bl func_080987E4
    movs r0, #0
    bl DisableUiCursorHand
    ldr r0, .L08098C74 @ =func_0809871C
    bl GetParallelWorker
    bl Proc_End
    ldrb r5, [r5]
    lsls r1, r5, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #3
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    movs r0, #0
    adds r1, r4, #0
    bl func_080985D4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08098C6C: .4byte 0x02022EA4
.L08098C70: .4byte 0x02012B78
.L08098C74: .4byte func_0809871C
    func_end func_08098C18

    thumb_func_start func_08098C78
func_08098C78: @ 0x08098C78
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    ldrh r0, [r4, #0x34]
    cmp r0, #1
    bne .L08098CA0
    ldr r0, .L08098C9C @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08098D74
    bl CloseHelpBox
    movs r0, #0
    strh r0, [r4, #0x34]
    b .L08098DC6
    .align 2, 0
.L08098C9C: .4byte gpKeySt
.L08098CA0:
    ldr r0, .L08098CD8 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08098CDC
    ldr r0, [r4, #0x2c]
    adds r1, r4, #0
    adds r1, #0x30
    ldrb r3, [r1]
    lsls r1, r3, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    bne .L08098CC6
    b .L08098DC6
.L08098CC6:
    lsls r1, r3, #4
    adds r1, #0x48
    movs r0, #0x10
    bl StartItemHelpBox
    movs r0, #1
    strh r0, [r4, #0x34]
    b .L08098DC6
    .align 2, 0
.L08098CD8: .4byte gpKeySt
.L08098CDC:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08098D48
    ldr r0, [r4, #0x2c]
    adds r6, r4, #0
    adds r6, #0x30
    ldrb r2, [r6]
    lsls r1, r2, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r5, [r0]
    adds r0, r5, #0
    bl func_080B1D90
    lsls r0, r0, #0x10
    cmp r0, #0
    beq .L08098D0E
    adds r0, r5, #0
    bl GetItemAttributes
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L08098D24
.L08098D0E:
    ldrb r6, [r6]
    lsls r1, r6, #4
    adds r1, #0x48
    ldr r2, .L08098D20 @ =0x0000073A
    movs r0, #0x10
    adds r3, r4, #0
    bl func_08090D20
    b .L08098DC6
    .align 2, 0
.L08098D20: .4byte 0x0000073A
.L08098D24:
    adds r0, r4, #0
    movs r1, #2
    bl Proc_Goto
    ldr r0, .L08098D40 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08098DC6
    ldr r0, .L08098D44 @ =0x0000038A
    bl m4aSongNumStart
    b .L08098DC6
    .align 2, 0
.L08098D40: .4byte gPlaySt
.L08098D44: .4byte 0x0000038A
.L08098D48:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L08098D74
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
    ldr r0, .L08098D6C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08098DC6
    ldr r0, .L08098D70 @ =0x0000038B
    bl m4aSongNumStart
    b .L08098DC6
    .align 2, 0
.L08098D6C: .4byte gPlaySt
.L08098D70: .4byte 0x0000038B
.L08098D74:
    adds r0, r4, #0
    bl func_08098B7C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08098DC6
    adds r5, r4, #0
    adds r5, #0x30
    ldrb r0, [r5]
    lsls r1, r0, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #3
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    ldr r0, [r4, #0x2c]
    ldrb r2, [r5]
    lsls r1, r2, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r0, [r0]
    bl func_080987E4
    ldrh r0, [r4, #0x34]
    cmp r0, #1
    bne .L08098DC6
    ldr r0, [r4, #0x2c]
    ldrb r3, [r5]
    lsls r1, r3, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    beq .L08098DC6
    lsls r1, r3, #4
    adds r1, #0x48
    movs r0, #0x10
    bl StartItemHelpBox
.L08098DC6:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_08098C78

    thumb_func_start func_08098DCC
func_08098DCC: @ 0x08098DCC
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r4, #0
    adds r5, #0x31
    movs r0, #1
    strb r0, [r5]
    ldr r0, .L08098E14 @ =func_0809871C
    adds r1, r4, #0
    bl StartParallelWorker
    adds r0, r4, #0
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r2, r0, #4
    adds r2, #0x48
    movs r0, #0
    movs r1, #0x10
    movs r3, #2
    bl SetUiCursorHandConfig
    ldrb r5, [r5]
    lsls r0, r5, #5
    adds r0, #0xa4
    movs r3, #0x80
    lsls r3, r3, #3
    movs r1, #0x7c
    movs r2, #0
    bl ShowSysHandCursor
    movs r0, #1
    adds r1, r4, #0
    bl func_080985D4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08098E14: .4byte func_0809871C
    func_end func_08098DCC

    thumb_func_start func_08098E18
func_08098E18: @ 0x08098E18
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x2c]
    adds r5, r4, #0
    adds r5, #0x30
    ldrb r2, [r5]
    lsls r1, r2, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r0, [r0]
    bl func_080B1D90
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl AddGold
    ldr r0, [r4, #0x2c]
    ldrb r2, [r5]
    lsls r1, r2, #1
    adds r0, #0x1e
    adds r0, r0, r1
    movs r1, #0
    strh r1, [r0]
    ldr r0, [r4, #0x2c]
    bl UnitRemoveInvalidItems
    ldr r0, .L08098E84 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08098E5E
    movs r0, #0xb9
    bl m4aSongNumStart
.L08098E5E:
    bl func_08098868
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    cmp r0, #0
    bne .L08098E90
    ldr r0, .L08098E88 @ =0x02022EA4
    ldr r1, .L08098E8C @ =0x02012B78
    ldr r2, [r4, #0x2c]
    movs r3, #0
    bl func_08094230
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
    b .L08098EA2
    .align 2, 0
.L08098E84: .4byte gPlaySt
.L08098E88: .4byte 0x02022EA4
.L08098E8C: .4byte 0x02012B78
.L08098E90:
    ldrb r1, [r5]
    cmp r0, r1
    bne .L08098E9A
    subs r0, #1
    strb r0, [r5]
.L08098E9A:
    adds r0, r4, #0
    movs r1, #1
    bl Proc_Goto
.L08098EA2:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08098E18

    thumb_func_start func_08098EA8
func_08098EA8: @ 0x08098EA8
    push {r4, r5, r6, lr}
    adds r2, r0, #0
    adds r4, r2, #0
    adds r4, #0x31
    ldrb r5, [r4]
    ldr r6, .L08098ECC @ =gpKeySt
    ldr r1, [r6]
    ldrh r3, [r1, #8]
    movs r0, #1
    ands r0, r3
    cmp r0, #0
    beq .L08098ED0
    cmp r5, #0
    bne .L08098EDC
    adds r0, r2, #0
    bl func_08098E18
    b .L08098F46
    .align 2, 0
.L08098ECC: .4byte gpKeySt
.L08098ED0:
    movs r0, #2
    ands r0, r3
    lsls r0, r0, #0x10
    lsrs r3, r0, #0x10
    cmp r3, #0
    beq .L08098F00
.L08098EDC:
    adds r0, r2, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L08098EF8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08098F46
    ldr r0, .L08098EFC @ =0x0000038B
    bl m4aSongNumStart
    b .L08098F46
    .align 2, 0
.L08098EF8: .4byte gPlaySt
.L08098EFC: .4byte 0x0000038B
.L08098F00:
    movs r0, #0x20
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L08098F0C
    strb r3, [r4]
.L08098F0C:
    ldr r1, [r6]
    movs r0, #0x10
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L08098F1C
    movs r0, #1
    strb r0, [r4]
.L08098F1C:
    ldrb r0, [r4]
    cmp r5, r0
    beq .L08098F46
    ldr r0, .L08098F4C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08098F34
    ldr r0, .L08098F50 @ =0x00000387
    bl m4aSongNumStart
.L08098F34:
    ldrb r4, [r4]
    lsls r0, r4, #5
    adds r0, #0xa4
    movs r3, #0x80
    lsls r3, r3, #3
    movs r1, #0x7c
    movs r2, #0
    bl ShowSysHandCursor
.L08098F46:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08098F4C: .4byte gPlaySt
.L08098F50: .4byte 0x00000387
    func_end func_08098EA8

    thumb_func_start func_08098F54
func_08098F54: @ 0x08098F54
    push {lr}
    bl func_080A9D08
    bl EndMuralBackground_
    movs r0, #0
    bl EndFaceById
    movs r0, #0
    bl SetOnHBlankA
    pop {r0}
    bx r0
    func_end func_08098F54

    thumb_func_start func_08098F70
func_08098F70: @ 0x08098F70
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08098F84 @ =0x08CC4EC0
    bl Proc_StartBlocking
    str r4, [r0, #0x2c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08098F84: .4byte 0x08CC4EC0
    func_end func_08098F70
