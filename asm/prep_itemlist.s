    .include "asm_prelude.inc"

    thumb_func_start func_0809750C
func_0809750C: @ 0x0809750C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08097550 @ =0x08CC3BDC
    bl Proc_Find
    movs r2, #0
    movs r1, #0
    strh r1, [r4, #0x36]
    movs r1, #0xff
    strh r1, [r4, #0x34]
    adds r0, #0x31
    ldrb r0, [r0]
    adds r1, r4, #0
    adds r1, #0x33
    strb r0, [r1]
    subs r1, #2
    movs r0, #4
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x30
    strb r2, [r0]
    movs r2, #0
    adds r0, #8
    movs r1, #8
.L0809753C:
    strh r2, [r0]
    strh r2, [r0, #0x12]
    adds r0, #2
    subs r1, #1
    cmp r1, #0
    bge .L0809753C
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08097550: .4byte 0x08CC3BDC
    func_end func_0809750C

    thumb_func_start func_08097554
func_08097554: @ 0x08097554
    push {r4, lr}
    sub sp, #8
    ldr r4, .L08097590 @ =0x02022CC8
    adds r0, r4, #0
    movs r1, #0xc
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L08097594 @ =0x00001262
    bl DecodeMsg
    ldr r2, .L08097598 @ =0x02012BE0
    movs r1, #0
    str r1, [sp]
    str r0, [sp, #4]
    adds r0, r2, #0
    adds r1, r4, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    movs r0, #1
    bl EnableBgSync
    add sp, #8
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08097590: .4byte 0x02022CC8
.L08097594: .4byte 0x00001262
.L08097598: .4byte 0x02012BE0
    func_end func_08097554

    thumb_func_start func_0809759C
func_0809759C: @ 0x0809759C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #8
    adds r6, r0, #0
    adds r6, #0x33
    ldrb r2, [r6]
    lsls r1, r2, #1
    adds r5, r0, #0
    adds r5, #0x38
    adds r1, r5, r1
    ldrh r4, [r1]
    ldr r0, .L080975E8 @ =0x02022CD0
    mov r8, r0
    movs r1, #0xa
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    ldr r7, .L080975EC @ =0x02012B70
    adds r0, r7, #0
    bl ClearText
    ldr r0, .L080975F0 @ =0x02012466
    ldrh r0, [r0]
    cmp r0, r4
    bgt .L080975F8
    ldr r0, .L080975F4 @ =0x0000127D
    bl DecodeMsg
    movs r1, #0
    str r1, [sp]
    str r0, [sp, #4]
    adds r0, r7, #0
    mov r1, r8
    movs r2, #1
    b .L0809761C
    .align 2, 0
.L080975E8: .4byte 0x02022CD0
.L080975EC: .4byte 0x02012B70
.L080975F0: .4byte 0x02012466
.L080975F4: .4byte 0x0000127D
.L080975F8:
    ldr r0, .L08097624 @ =0x020117E4
    ldrb r6, [r6]
    lsls r1, r6, #1
    adds r1, r5, r1
    ldrh r1, [r1]
    lsls r1, r1, #2
    adds r1, r1, r0
    ldrb r4, [r1]
    cmp r4, #0
    bne .L0809762C
    ldr r0, .L08097628 @ =0x0000125A
    bl DecodeMsg
    str r4, [sp]
    str r0, [sp, #4]
    adds r0, r7, #0
    mov r1, r8
    movs r2, #3
.L0809761C:
    movs r3, #0
    bl PutDrawText
    b .L0809764C
    .align 2, 0
.L08097624: .4byte 0x020117E4
.L08097628: .4byte 0x0000125A
.L0809762C:
    adds r0, r4, #0
    bl GetUnitFromCharId
    ldr r0, [r0]
    ldrh r0, [r0]
    bl DecodeMsg
    movs r1, #0
    str r1, [sp]
    str r0, [sp, #4]
    adds r0, r7, #0
    mov r1, r8
    movs r2, #0
    movs r3, #0
    bl PutDrawText
.L0809764C:
    movs r0, #1
    bl EnableBgSync
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809759C

    thumb_func_start func_08097660
func_08097660: @ 0x08097660
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    adds r7, r6, #0
    adds r7, #0x33
    ldrb r0, [r7]
    lsls r4, r0, #1
    adds r4, r4, r0
    lsls r4, r4, #2
    adds r4, #0x7c
    bl GetGameTime
    ldr r2, .L080976D8 @ =gPal
    lsrs r0, r0, #2
    movs r1, #0xf
    ands r0, r1
    lsls r0, r0, #1
    ldr r1, .L080976DC @ =0x08407400
    adds r0, r0, r1
    ldrh r0, [r0]
    ldr r1, .L080976E0 @ =0x0000029A
    adds r2, r2, r1
    strh r0, [r2]
    bl EnablePalSync
    ldr r1, .L080976E4 @ =0x08CC4FA0
    ldrb r2, [r7]
    lsls r0, r2, #2
    adds r0, r0, r1
    ldr r3, [r0]
    movs r5, #0x85
    lsls r5, r5, #7
    str r5, [sp]
    movs r0, #4
    adds r1, r4, #0
    movs r2, #0x18
    bl PutSprite
    ldr r3, .L080976E8 @ =0x08CC4F90
    str r5, [sp]
    movs r0, #4
    adds r1, r4, #0
    movs r2, #0x18
    bl PutSprite
    ldrb r7, [r7]
    lsls r0, r7, #1
    adds r6, #0x4a
    adds r6, r6, r0
    ldrh r1, [r6]
    ldr r0, .L080976EC @ =0x02012466
    ldrh r2, [r0]
    movs r0, #0xb
    movs r3, #7
    bl UpdateMenuScrollBarConfig
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080976D8: .4byte gPal
.L080976DC: .4byte 0x08407400
.L080976E0: .4byte 0x0000029A
.L080976E4: .4byte 0x08CC4FA0
.L080976E8: .4byte 0x08CC4F90
.L080976EC: .4byte 0x02012466
    func_end func_08097660

    thumb_func_start func_080976F0
func_080976F0: @ 0x080976F0
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #8
    adds r7, r0, #0
    ldr r0, .L08097A30 @ =gDispIo
    mov r8, r0
    movs r0, #8
    rsbs r0, r0, #0
    mov r1, r8
    ldrb r1, [r1]
    ands r0, r1
    mov r2, r8
    strb r0, [r2]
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
    mov r3, r8
    ldrb r3, [r3, #0xc]
    ands r0, r3
    movs r4, #1
    orrs r0, r4
    mov r2, r8
    strb r0, [r2, #0xc]
    adds r0, r1, #0
    ldrb r3, [r2, #0x10]
    ands r0, r3
    movs r2, #2
    mov sb, r2
    mov r3, sb
    orrs r0, r3
    mov r2, r8
    strb r0, [r2, #0x10]
    ldrb r3, [r2, #0x14]
    ands r1, r3
    strb r1, [r2, #0x14]
    movs r0, #3
    ldrb r1, [r2, #0x18]
    orrs r0, r1
    strb r0, [r2, #0x18]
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
    adds r0, r7, #0
    adds r0, #0x33
    ldrb r0, [r0]
    lsls r1, r0, #1
    adds r0, r7, #0
    adds r0, #0x4a
    adds r0, r0, r1
    ldrh r2, [r0]
    subs r2, #0x28
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    ldr r0, .L08097A34 @ =0x06012000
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
    ldr r0, .L08097A38 @ =gBg1Tm
    ldr r1, .L08097A3C @ =0x0840E780
    movs r2, #0xa5
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    movs r0, #7
    bl EnableBgSync
    adds r0, r7, #0
    bl StartUiCursorHand
    adds r0, r7, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    movs r0, #0x20
    mov r2, r8
    ldrb r2, [r2, #1]
    orrs r0, r2
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    mov r3, r8
    strb r0, [r3, #1]
    mov r1, r8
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
    mov r2, r8
    adds r2, #0x34
    ldrb r0, [r2]
    orrs r0, r4
    mov r1, sb
    orrs r0, r1
    movs r1, #4
    orrs r0, r1
    movs r5, #8
    orrs r0, r5
    movs r3, #0x10
    orrs r0, r3
    strb r0, [r2]
    mov r1, r8
    adds r1, #0x36
    ldrb r2, [r1]
    orrs r4, r2
    mov r0, sb
    orrs r4, r0
    movs r0, #5
    rsbs r0, r0, #0
    ands r4, r0
    orrs r4, r5
    orrs r4, r3
    strb r4, [r1]
    adds r0, r7, #0
    bl StartGreenText
    movs r0, #0xc8
    movs r1, #0x90
    adds r2, r7, #0
    bl StartHelpPromptSprite
    ldr r4, .L08097A40 @ =0x02012B68
    adds r0, r4, #0
    movs r1, #6
    bl InitText
    adds r0, r4, #0
    adds r0, #8
    movs r1, #5
    bl InitText
    adds r0, r4, #0
    adds r0, #0x78
    movs r1, #4
    bl InitText
    adds r4, #0x10
    movs r5, #4
.L0809788C:
    adds r0, r4, #0
    movs r1, #7
    bl InitText
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bge .L0809788C
    movs r1, #0x33
    adds r1, r1, r7
    mov r8, r1
    adds r6, r7, #0
    adds r6, #0x4a
    ldr r4, .L08097A44 @ =0x02012BA0
    movs r5, #7
.L080978AA:
    adds r0, r4, #0
    movs r1, #7
    bl InitTextDb
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bge .L080978AA
    movs r4, #0x80
    lsls r4, r4, #7
    adds r0, r4, #0
    movs r1, #6
    bl func_08095C6C
    ldr r2, .L08097A48 @ =0x02022D3E
    mov sb, r2
    mov r0, sb
    adds r1, r4, #0
    movs r2, #6
    bl func_08096260
    ldr r0, .L08097A4C @ =0x08405754
    ldr r1, .L08097A50 @ =0x06015000
    bl Decompress
    adds r0, r7, #0
    bl StartMenuScrollBar
    movs r0, #0xb0
    lsls r0, r0, #7
    movs r1, #4
    bl InitMenuScrollBarImg
    movs r0, #0xe2
    movs r1, #0x30
    bl PutMenuScrollBarAt
    bl TryHideMenuScrollBar
    ldr r0, [r7, #0x2c]
    mov r3, r8
    ldrb r1, [r3]
    movs r2, #3
    bl func_08091138
    adds r0, r7, #0
    bl func_08097DD4
    ldr r5, .L08097A44 @ =0x02012BA0
    ldr r1, .L08097A54 @ =0x02023C7E
    mov r2, r8
    ldrb r2, [r2]
    lsls r0, r2, #1
    adds r0, r6, r0
    ldrh r0, [r0]
    lsrs r2, r0, #4
    ldr r3, [r7, #0x2c]
    adds r0, r5, #0
    bl func_08095CA8
    movs r0, #4
    bl EnableBgSync
    movs r0, #0xb3
    lsls r0, r0, #1
    add r0, sb
    adds r1, r5, #0
    subs r1, #0x28
    ldr r2, [r7, #0x2c]
    movs r3, #0
    bl func_08094230
    bl func_08097554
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
    ldr r0, .L08097A58 @ =func_08097660
    adds r1, r7, #0
    bl StartParallelWorker
    ldr r0, [r7, #0x2c]
    bl GetUnitPortraitId
    adds r1, r0, #0
    movs r3, #4
    rsbs r3, r3, #0
    ldr r0, .L08097A5C @ =0x00000203
    str r0, [sp]
    movs r0, #0
    movs r2, #0x40
    bl StartBmFace
    ldr r0, [r7, #0x2c]
    ldr r0, [r0]
    ldrh r0, [r0]
    bl DecodeMsg
    mov r8, r0
    movs r1, #0xe0
    lsls r1, r1, #4
    movs r3, #0xc0
    lsls r3, r3, #4
    movs r0, #0x80
    lsls r0, r0, #3
    str r0, [sp]
    str r7, [sp, #4]
    movs r0, #0xd
    movs r2, #0xf
    bl StartSysBrownBox
    movs r1, #0x28
    rsbs r1, r1, #0
    movs r2, #1
    rsbs r2, r2, #0
    movs r0, #0
    movs r3, #1
    bl EnableSysBrownBox
    movs r0, #1
    movs r1, #0x98
    movs r2, #6
    movs r3, #2
    bl EnableSysBrownBox
    ldr r3, .L08097A30 @ =gDispIo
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
    movs r4, #0
    movs r0, #0xe
    strb r0, [r1]
    adds r1, #1
    movs r0, #4
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x46
    strb r4, [r0]
    ldr r0, .L08097A60 @ =0x0000FFE0
    ldrh r2, [r3, #0x3c]
    ands r0, r2
    ldr r1, .L08097A64 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0x80
    lsls r2, r2, #4
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    movs r0, #0x30
    mov r1, r8
    bl GetStringTextCenteredPos
    adds r3, r0, #0
    subs r5, #0x38
    str r4, [sp]
    mov r0, r8
    str r0, [sp, #4]
    adds r0, r5, #0
    ldr r1, .L08097A68 @ =gBg0Tm
    movs r2, #0
    bl PutDrawText
    adds r0, r7, #0
    bl func_0809759C
    add sp, #8
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08097A30: .4byte gDispIo
.L08097A34: .4byte 0x06012000
.L08097A38: .4byte gBg1Tm
.L08097A3C: .4byte 0x0840E780
.L08097A40: .4byte 0x02012B68
.L08097A44: .4byte 0x02012BA0
.L08097A48: .4byte 0x02022D3E
.L08097A4C: .4byte 0x08405754
.L08097A50: .4byte 0x06015000
.L08097A54: .4byte 0x02023C7E
.L08097A58: .4byte func_08097660
.L08097A5C: .4byte 0x00000203
.L08097A60: .4byte 0x0000FFE0
.L08097A64: .4byte 0x0000E0FF
.L08097A68: .4byte gBg0Tm
    func_end func_080976F0

    thumb_func_start func_08097A6C
func_08097A6C: @ 0x08097A6C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08097A98 @ =0x08CC3BDC
    bl Proc_Find
    adds r1, r4, #0
    adds r1, #0x33
    ldrb r1, [r1]
    adds r0, #0x31
    strb r1, [r0]
    adds r0, r4, #0
    bl EndAllProcChildren
    movs r0, #0
    bl EndFaceById
    bl EndMuralBackground_
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08097A98: .4byte 0x08CC3BDC
    func_end func_08097A6C

    thumb_func_start func_08097A9C
func_08097A9C: @ 0x08097A9C
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    bl InitIcons
    ldr r0, [r4, #0x2c]
    adds r5, r4, #0
    adds r5, #0x33
    ldrb r1, [r5]
    movs r2, #3
    bl func_08091138
    adds r0, r4, #0
    bl func_08097CAC
    ldr r0, .L08097B3C @ =0x02012BA0
    ldr r1, .L08097B40 @ =0x02023C7E
    ldrb r3, [r5]
    lsls r2, r3, #1
    adds r6, r4, #0
    adds r6, #0x4a
    adds r2, r6, r2
    ldrh r2, [r2]
    lsrs r2, r2, #4
    ldr r3, [r4, #0x2c]
    bl func_08095CA8
    ldr r0, .L08097B44 @ =0x02022EA4
    ldr r1, [r4, #0x2c]
    bl func_08094314
    ldrb r1, [r5]
    lsls r0, r1, #1
    adds r7, r4, #0
    adds r7, #0x38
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
    ldr r0, .L08097B48 @ =func_0809759C
    movs r1, #2
    adds r2, r4, #0
    bl StartParallelFiniteLoop
    ldrh r0, [r4, #0x36]
    cmp r0, #0
    beq .L08097B5C
    ldr r0, .L08097B4C @ =0x02012466
    ldrh r0, [r0]
    cmp r0, #0
    beq .L08097B54
    ldr r2, .L08097B50 @ =0x020117E4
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
    b .L08097B5A
    .align 2, 0
.L08097B3C: .4byte 0x02012BA0
.L08097B40: .4byte 0x02023C7E
.L08097B44: .4byte 0x02022EA4
.L08097B48: .4byte func_0809759C
.L08097B4C: .4byte 0x02012466
.L08097B50: .4byte 0x020117E4
.L08097B54:
    bl CloseHelpBox
    movs r0, #0xff
.L08097B5A:
    strh r0, [r4, #0x36]
.L08097B5C:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08097A9C

    thumb_func_start func_08097B64
func_08097B64: @ 0x08097B64
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r3, #0
    movs r7, #4
    adds r1, r6, #0
    adds r1, #0x32
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
    ldrb r4, [r1]
    cmp r4, #4
    bge .L08097B92
    subs r1, r7, r4
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #5
    muls r0, r1, r0
    movs r1, #0x10
    bl __divsi3
    adds r3, r0, #0
    subs r3, #0x60
.L08097B92:
    adds r5, r6, #0
    adds r5, #0x33
    cmp r4, #4
    bne .L08097BB2
    ldrb r0, [r5]
    cmp r0, #0
    bne .L08097BA4
    movs r0, #8
    b .L08097BA6
.L08097BA4:
    subs r0, #1
.L08097BA6:
    strb r0, [r5]
    adds r0, r6, #0
    str r3, [sp]
    bl func_08097A9C
    ldr r3, [sp]
.L08097BB2:
    adds r4, r6, #0
    adds r4, #0x32
    ldrb r1, [r4]
    cmp r1, r7
    blt .L08097BD2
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
.L08097BD2:
    movs r0, #0xff
    ands r3, r0
    ldrb r5, [r5]
    lsls r1, r5, #1
    adds r0, r6, #0
    adds r0, #0x4a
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
    bne .L08097C00
    adds r0, r6, #0
    movs r1, #1
    bl Proc_Goto
.L08097C00:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08097B64

    thumb_func_start func_08097C08
func_08097C08: @ 0x08097C08
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r3, #0
    movs r7, #4
    adds r1, r6, #0
    adds r1, #0x32
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
    ldrb r4, [r1]
    cmp r4, #4
    bge .L08097C36
    subs r1, r7, r4
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #5
    muls r0, r1, r0
    movs r1, #0x10
    bl __divsi3
    movs r1, #0x60
    subs r3, r1, r0
.L08097C36:
    adds r5, r6, #0
    adds r5, #0x33
    cmp r4, #4
    bne .L08097C56
    ldrb r0, [r5]
    cmp r0, #8
    bne .L08097C48
    movs r0, #0
    b .L08097C4A
.L08097C48:
    adds r0, #1
.L08097C4A:
    strb r0, [r5]
    adds r0, r6, #0
    str r3, [sp]
    bl func_08097A9C
    ldr r3, [sp]
.L08097C56:
    adds r4, r6, #0
    adds r4, #0x32
    ldrb r1, [r4]
    cmp r1, r7
    blt .L08097C76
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
.L08097C76:
    movs r0, #0xff
    ands r3, r0
    ldrb r5, [r5]
    lsls r1, r5, #1
    adds r0, r6, #0
    adds r0, #0x4a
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
    bne .L08097CA4
    adds r0, r6, #0
    movs r1, #1
    bl Proc_Goto
.L08097CA4:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08097C08

    thumb_func_start func_08097CAC
func_08097CAC: @ 0x08097CAC
    push {r4, r5, lr}
    mov ip, r0
    ldr r0, .L08097CD4 @ =0x02012466
    ldrh r4, [r0]
    adds r5, r0, #0
    cmp r4, #0
    bne .L08097CD8
    mov r3, ip
    adds r3, #0x33
    ldrb r1, [r3]
    lsls r0, r1, #1
    mov r1, ip
    adds r1, #0x38
    adds r1, r1, r0
    mov r2, ip
    adds r2, #0x4a
    adds r0, r2, r0
    strh r4, [r0]
    strh r4, [r1]
    b .L08097CF6
    .align 2, 0
.L08097CD4: .4byte 0x02012466
.L08097CD8:
    mov r2, ip
    adds r2, #0x33
    ldrb r0, [r2]
    lsls r1, r0, #1
    mov r0, ip
    adds r0, #0x38
    adds r0, r0, r1
    ldrh r4, [r5]
    subs r4, #1
    adds r3, r2, #0
    adds r2, #0x17
    ldrh r1, [r0]
    cmp r1, r4
    ble .L08097CF6
    strh r4, [r0]
.L08097CF6:
    ldrh r0, [r5]
    cmp r0, #6
    bls .L08097D14
    ldrb r1, [r3]
    lsls r0, r1, #1
    adds r4, r2, r0
    ldrh r1, [r4]
    lsrs r0, r1, #4
    adds r0, #7
    ldrh r1, [r5]
    cmp r0, r1
    ble .L08097D14
    subs r0, r1, #7
    lsls r0, r0, #4
    strh r0, [r4]
.L08097D14:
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
    func_end func_08097CAC

    thumb_func_start func_08097D30
func_08097D30: @ 0x08097D30
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r4, r0, #0
    adds r7, r1, #0
    bl InitIcons
    ldr r0, .L08097DC8 @ =0x02023C7E
    mov r8, r0
    adds r6, r4, #0
    adds r6, #0x33
    ldrb r1, [r6]
    lsls r0, r1, #1
    adds r5, r4, #0
    adds r5, #0x4a
    adds r0, r5, r0
    ldrh r0, [r0]
    lsrs r1, r0, #4
    mov r0, r8
    bl func_08095DC0
    ldr r0, .L08097DCC @ =0x02022EA4
    ldr r1, [r4, #0x2c]
    bl func_08094314
    movs r0, #5
    bl EnableBgSync
    cmp r7, #0
    bge .L08097D82
    ldr r0, .L08097DD0 @ =0x02012BA0
    ldrb r2, [r6]
    lsls r1, r2, #1
    adds r1, r5, r1
    ldrh r1, [r1]
    lsrs r2, r1, #4
    subs r2, #1
    ldr r3, [r4, #0x2c]
    mov r1, r8
    bl func_08095E24
.L08097D82:
    cmp r7, #0
    ble .L08097D9C
    ldr r0, .L08097DD0 @ =0x02012BA0
    ldrb r2, [r6]
    lsls r1, r2, #1
    adds r1, r5, r1
    ldrh r1, [r1]
    lsrs r2, r1, #4
    adds r2, #7
    ldr r3, [r4, #0x2c]
    mov r1, r8
    bl func_08095E24
.L08097D9C:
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
.L08097DC8: .4byte 0x02023C7E
.L08097DCC: .4byte 0x02022EA4
.L08097DD0: .4byte 0x02012BA0
    func_end func_08097D30

    thumb_func_start func_08097DD4
func_08097DD4: @ 0x08097DD4
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    mov ip, r0
    adds r0, #0x33
    ldrb r0, [r0]
    lsls r2, r0, #1
    mov r0, ip
    adds r0, #0x38
    adds r4, r0, r2
    ldrh r3, [r4]
    lsls r1, r3, #4
    adds r0, #0x12
    adds r0, r0, r2
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    cmp r1, #0x37
    bgt .L08097E02
    cmp r3, #0
    beq .L08097E02
    adds r0, r3, #1
    strh r0, [r4]
.L08097E02:
    mov r4, ip
    adds r4, #0x33
    ldrb r1, [r4]
    lsls r0, r1, #1
    mov r3, ip
    adds r3, #0x38
    adds r6, r3, r0
    ldrh r5, [r6]
    lsls r1, r5, #4
    mov r2, ip
    adds r2, #0x4a
    adds r0, r2, r0
    ldrh r0, [r0]
    subs r0, #0x28
    subs r1, r1, r0
    adds r7, r3, #0
    mov r8, r2
    cmp r1, #0x78
    ble .L08097E36
    ldr r0, .L08097E64 @ =0x02012466
    ldrh r0, [r0]
    subs r0, #1
    cmp r5, r0
    beq .L08097E36
    subs r0, r5, #1
    strh r0, [r6]
.L08097E36:
    mov r0, ip
    bl func_08097CAC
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
.L08097E64: .4byte 0x02012466
    func_end func_08097DD4

    thumb_func_start func_08097E68
func_08097E68: @ 0x08097E68
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r4, r0, #0
    adds r6, r4, #0
    adds r6, #0x33
    ldrb r0, [r6]
    lsls r1, r0, #1
    movs r2, #0x38
    adds r2, r2, r4
    mov r8, r2
    adds r0, r2, r1
    ldrh r0, [r0]
    mov sb, r0
    adds r5, r4, #0
    adds r5, #0x4a
    adds r7, r5, r1
    movs r3, #0xf
    ldrh r0, [r7]
    ands r0, r3
    mov sl, r0
    cmp r0, #0
    beq .L08097E9C
    b .L080980F0
.L08097E9C:
    ldrh r0, [r4, #0x36]
    cmp r0, #0
    beq .L08097EA8
    cmp r0, #0xff
    beq .L08097EA8
    b .L08097FA4
.L08097EA8:
    ldr r1, .L08097EE4 @ =gpKeySt
    ldr r0, [r1]
    ldrh r3, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r3
    mov r8, r1
    cmp r0, #0
    beq .L08097EF0
    ldr r0, .L08097EE8 @ =0x02012466
    ldrh r0, [r0]
    cmp r0, #0
    beq .L08097F00
    ldr r1, .L08097EEC @ =0x020117E4
    mov r2, sb
    lsls r0, r2, #2
    adds r0, r0, r1
    ldrh r2, [r0, #2]
    mov r3, sb
    lsls r1, r3, #4
    ldrh r0, [r7]
    subs r0, #0x28
    subs r1, r1, r0
    movs r0, #0x80
    bl StartItemHelpBox
    movs r0, #1
    strh r0, [r4, #0x36]
    b .L08098266
    .align 2, 0
.L08097EE4: .4byte gpKeySt
.L08097EE8: .4byte 0x02012466
.L08097EEC: .4byte 0x020117E4
.L08097EF0:
    movs r0, #1
    ands r0, r3
    cmp r0, #0
    beq .L08097F74
    ldr r0, .L08097F18 @ =0x02012466
    ldrh r0, [r0]
    cmp r0, #0
    bne .L08097F20
.L08097F00:
    ldr r0, .L08097F1C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L08097F0E
    b .L08098266
.L08097F0E:
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L08098266
    .align 2, 0
.L08097F18: .4byte 0x02012466
.L08097F1C: .4byte gPlaySt
.L08097F20:
    ldr r0, .L08097F48 @ =0x020117E4
    mov r2, sb
    lsls r1, r2, #2
    adds r1, r1, r0
    ldrb r0, [r1]
    cmp r0, #0
    bne .L08097F4C
    lsls r2, r2, #4
    ldrh r0, [r7]
    subs r0, #0x28
    subs r2, r2, r0
    movs r0, #0
    movs r1, #0x80
    movs r3, #2
    bl SetUiCursorHandConfig
    adds r0, r4, #0
    movs r1, #7
    b .L08097F50
    .align 2, 0
.L08097F48: .4byte 0x020117E4
.L08097F4C:
    adds r0, r4, #0
    movs r1, #6
.L08097F50:
    bl Proc_Goto
    ldr r0, .L08097F6C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L08097F62
    b .L08098266
.L08097F62:
    ldr r0, .L08097F70 @ =0x0000038A
    bl m4aSongNumStart
    b .L08098266
    .align 2, 0
.L08097F6C: .4byte gPlaySt
.L08097F70: .4byte 0x0000038A
.L08097F74:
    movs r0, #2
    ands r0, r3
    cmp r0, #0
    beq .L08097FC4
    adds r0, r4, #0
    movs r1, #8
    bl Proc_Goto
    ldr r0, .L08097F9C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08097F96
    ldr r0, .L08097FA0 @ =0x0000038B
    bl m4aSongNumStart
.L08097F96:
    mov r3, sl
    strh r3, [r4, #0x36]
    b .L08098266
    .align 2, 0
.L08097F9C: .4byte gPlaySt
.L08097FA0: .4byte 0x0000038B
.L08097FA4:
    ldr r2, .L08097FC0 @ =gpKeySt
    ldr r1, [r2]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    mov r8, r2
    cmp r0, #0
    beq .L08097FC4
    bl CloseHelpBox
    mov r0, sl
    strh r0, [r4, #0x36]
    b .L08098266
    .align 2, 0
.L08097FC0: .4byte gpKeySt
.L08097FC4:
    mov r1, r8
    ldr r2, [r1]
    ldrh r1, [r2, #6]
    movs r0, #0x20
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    cmp r5, #0
    beq .L08098010
    movs r0, #0
    bl SetUiSpinningArrowFastMaybe
    ldr r0, .L08098008 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08097FEE
    ldr r0, .L0809800C @ =0x00000387
    bl m4aSongNumStart
.L08097FEE:
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
    adds r1, r4, #0
    adds r1, #0x32
    movs r0, #0
    strb r0, [r1]
    adds r0, r4, #0
    bl func_08097B64
    b .L08098266
    .align 2, 0
.L08098008: .4byte gPlaySt
.L0809800C: .4byte 0x00000387
.L08098010:
    movs r0, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L08098050
    movs r0, #1
    bl SetUiSpinningArrowFastMaybe
    ldr r0, .L08098048 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08098030
    ldr r0, .L0809804C @ =0x00000387
    bl m4aSongNumStart
.L08098030:
    adds r0, r4, #0
    movs r1, #4
    bl Proc_Goto
    adds r0, r4, #0
    adds r0, #0x32
    strb r5, [r0]
    adds r0, r4, #0
    bl func_08097C08
    b .L08098266
    .align 2, 0
.L08098048: .4byte gPlaySt
.L0809804C: .4byte 0x00000387
.L08098050:
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r2, [r2, #4]
    ands r0, r2
    cmp r0, #0
    beq .L08098064
    adds r1, r4, #0
    adds r1, #0x31
    movs r0, #8
    b .L0809806A
.L08098064:
    adds r1, r4, #0
    adds r1, #0x31
    movs r0, #4
.L0809806A:
    strb r0, [r1]
    adds r5, r1, #0
    mov r2, r8
    ldr r1, [r2]
    movs r2, #0x40
    adds r0, r2, #0
    ldrh r3, [r1, #6]
    ands r0, r3
    cmp r0, #0
    bne .L08098096
    adds r0, r2, #0
    ldrh r1, [r1, #4]
    ands r0, r1
    adds r7, r4, #0
    adds r7, #0x33
    adds r6, r4, #0
    adds r6, #0x38
    cmp r0, #0
    beq .L080980B2
    ldrb r0, [r5]
    cmp r0, #8
    bne .L080980B2
.L08098096:
    adds r0, r4, #0
    adds r0, #0x33
    ldrb r2, [r0]
    lsls r1, r2, #1
    adds r2, r4, #0
    adds r2, #0x38
    adds r3, r2, r1
    ldrh r1, [r3]
    adds r7, r0, #0
    adds r6, r2, #0
    cmp r1, #0
    beq .L080980B2
    subs r0, r1, #1
    strh r0, [r3]
.L080980B2:
    mov r3, r8
    ldr r1, [r3]
    movs r2, #0x80
    adds r0, r2, #0
    ldrh r3, [r1, #6]
    ands r0, r3
    cmp r0, #0
    bne .L080980D2
    adds r0, r2, #0
    ldrh r1, [r1, #4]
    ands r0, r1
    cmp r0, #0
    beq .L08098150
    ldrb r5, [r5]
    cmp r5, #8
    bne .L08098150
.L080980D2:
    ldrb r1, [r7]
    lsls r0, r1, #1
    adds r2, r6, r0
    ldrh r1, [r2]
    ldr r0, .L080980EC @ =0x02012466
    ldrh r0, [r0]
    subs r0, #1
    cmp r1, r0
    bge .L08098150
    adds r0, r1, #1
    strh r0, [r2]
    b .L08098150
    .align 2, 0
.L080980EC: .4byte 0x02012466
.L080980F0:
    mov r2, sb
    lsls r0, r2, #4
    ldrh r2, [r7]
    adds r1, r2, #0
    subs r1, #0x28
    subs r0, r0, r1
    cmp r0, #0x37
    bgt .L0809810E
    adds r0, r4, #0
    adds r0, #0x31
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    subs r0, r2, r0
    strh r0, [r7]
.L0809810E:
    ldrb r3, [r6]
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
    ble .L08098136
    adds r0, r4, #0
    adds r0, #0x31
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r0, r2, r0
    strh r0, [r3]
.L08098136:
    ldrb r2, [r6]
    lsls r0, r2, #1
    adds r0, r5, r0
    ldrh r2, [r0]
    subs r2, #0x28
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    adds r7, r6, #0
    mov r6, r8
.L08098150:
    ldrb r3, [r7]
    lsls r0, r3, #1
    adds r0, r6, r0
    ldrh r0, [r0]
    cmp sb, r0
    bne .L0809815E
    b .L08098266
.L0809815E:
    ldr r5, .L080981D8 @ =0x020117E4
    lsls r0, r0, #2
    adds r0, r0, r5
    ldrh r0, [r0, #2]
    mov sl, r0
    ldr r0, .L080981DC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809817A
    ldr r0, .L080981E0 @ =0x00000386
    bl m4aSongNumStart
.L0809817A:
    ldrb r1, [r7]
    lsls r0, r1, #1
    adds r0, r6, r0
    ldrh r0, [r0]
    lsls r1, r0, #2
    adds r1, r1, r5
    mov r2, sb
    lsls r0, r2, #2
    adds r0, r0, r5
    ldrb r1, [r1]
    ldrb r0, [r0]
    cmp r1, r0
    beq .L0809819A
    adds r0, r4, #0
    bl func_0809759C
.L0809819A:
    ldrb r3, [r7]
    lsls r1, r3, #1
    adds r0, r6, r1
    ldrh r5, [r0]
    lsls r3, r5, #4
    adds r2, r4, #0
    adds r2, #0x4a
    adds r1, r2, r1
    ldrh r0, [r1]
    subs r0, #0x28
    subs r1, r3, r0
    mov r8, r2
    cmp r1, #0x37
    bgt .L080981E4
    cmp r5, #0
    beq .L080981E4
    ldrh r0, [r4, #0x36]
    cmp r0, #0
    beq .L080981CA
    adds r1, #0x10
    movs r0, #0x80
    mov r2, sl
    bl StartItemHelpBox
.L080981CA:
    adds r0, r4, #0
    adds r0, #0x31
    movs r1, #0
    ldrsb r1, [r0, r1]
    rsbs r1, r1, #0
    b .L0809821C
    .align 2, 0
.L080981D8: .4byte 0x020117E4
.L080981DC: .4byte gPlaySt
.L080981E0: .4byte 0x00000386
.L080981E4:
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
    ble .L08098228
    ldr r0, .L08098224 @ =0x02012466
    ldrh r0, [r0]
    subs r0, #1
    cmp r2, r0
    beq .L08098228
    ldrh r0, [r4, #0x36]
    cmp r0, #0
    beq .L08098214
    subs r1, #0x10
    movs r0, #0x80
    mov r2, sl
    bl StartItemHelpBox
.L08098214:
    adds r0, r4, #0
    adds r0, #0x31
    movs r1, #0
    ldrsb r1, [r0, r1]
.L0809821C:
    adds r0, r4, #0
    bl func_08097D30
    b .L08098266
    .align 2, 0
.L08098224: .4byte 0x02012466
.L08098228:
    ldrh r0, [r4, #0x36]
    cmp r0, #0
    beq .L08098248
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
    mov r2, sl
    bl StartItemHelpBox
.L08098248:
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
.L08098266:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08097E68

    thumb_func_start func_08098274
func_08098274: @ 0x08098274
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r1, r0, #0
    adds r0, r4, #0
    adds r0, #0x30
    ldrb r7, [r0]
    adds r3, r1, #0
    cmp r3, #5
    bne .L08098290
    movs r3, #4
    b .L08098298
.L08098290:
    ldrh r0, [r4, #0x36]
    cmp r0, #0
    beq .L08098298
    subs r3, #1
.L08098298:
    cmp r1, #0
    beq .L08098318
    ldr r1, .L080982BC @ =gpKeySt
    ldr r5, [r1]
    movs r6, #0x40
    adds r0, r6, #0
    ldrh r2, [r5, #6]
    ands r0, r2
    adds r2, r4, #0
    adds r2, #0x30
    cmp r0, #0
    beq .L080982CC
    ldrb r0, [r2]
    cmp r0, #0
    beq .L080982C0
    subs r0, #1
    strb r0, [r2]
    b .L080982CC
    .align 2, 0
.L080982BC: .4byte gpKeySt
.L080982C0:
    adds r0, r6, #0
    ldrh r5, [r5, #8]
    ands r0, r5
    cmp r0, #0
    beq .L080982CC
    strb r3, [r2]
.L080982CC:
    ldr r1, [r1]
    movs r4, #0x80
    adds r0, r4, #0
    ldrh r5, [r1, #6]
    ands r0, r5
    cmp r0, #0
    beq .L080982F2
    ldrb r0, [r2]
    cmp r0, r3
    bge .L080982E4
    adds r0, #1
    b .L080982F0
.L080982E4:
    adds r0, r4, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080982F2
    movs r0, #0
.L080982F0:
    strb r0, [r2]
.L080982F2:
    ldrb r2, [r2]
    cmp r7, r2
    beq .L08098318
    ldr r0, .L08098310 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809830A
    ldr r0, .L08098314 @ =0x00000386
    bl m4aSongNumStart
.L0809830A:
    movs r0, #1
    b .L0809831A
    .align 2, 0
.L08098310: .4byte gPlaySt
.L08098314: .4byte 0x00000386
.L08098318:
    movs r0, #0
.L0809831A:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_08098274

    thumb_func_start func_08098320
func_08098320: @ 0x08098320
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r1, r0, #0
    cmp r1, #5
    bne .L0809833C
    adds r1, r4, #0
    adds r1, #0x30
    movs r0, #4
    strb r0, [r1]
    adds r0, r1, #0
    b .L08098342
.L0809833C:
    adds r0, r4, #0
    adds r0, #0x30
    strb r1, [r0]
.L08098342:
    ldrb r0, [r0]
    lsls r1, r0, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08098320

    thumb_func_start func_0809835C
func_0809835C: @ 0x0809835C
    push {r4, r5, r6, r7, lr}
    adds r6, r0, #0
    adds r7, r6, #0
    adds r7, #0x33
    ldrb r1, [r7]
    lsls r0, r1, #1
    adds r2, r6, #0
    adds r2, #0x38
    adds r2, r2, r0
    ldr r1, [r6, #0x2c]
    adds r0, r6, #0
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #1
    adds r1, #0x1e
    adds r1, r1, r0
    ldrh r5, [r1]
    ldr r0, .L080983FC @ =0x020117E4
    ldrh r2, [r2]
    lsls r4, r2, #2
    adds r4, r4, r0
    ldrh r0, [r4, #2]
    strh r0, [r1]
    ldr r0, [r6, #0x2c]
    bl UnitRemoveInvalidItems
    strh r5, [r4, #2]
    bl func_0809120C
    cmp r5, #0
    bne .L080983A4
    ldr r0, [r6, #0x2c]
    ldrb r1, [r7]
    movs r2, #3
    bl func_08091138
.L080983A4:
    adds r0, r6, #0
    bl func_08097CAC
    ldr r0, .L08098400 @ =0x02022EA4
    ldr r4, .L08098404 @ =0x02012B78
    ldr r2, [r6, #0x2c]
    adds r1, r4, #0
    movs r3, #0
    bl func_08094230
    adds r4, #0x28
    ldr r1, .L08098408 @ =0x02023C7E
    ldrb r7, [r7]
    lsls r2, r7, #1
    adds r0, r6, #0
    adds r0, #0x4a
    adds r0, r0, r2
    ldrh r0, [r0]
    lsrs r2, r0, #4
    ldr r3, [r6, #0x2c]
    adds r0, r4, #0
    bl func_08095CA8
    ldr r0, .L0809840C @ =func_0809759C
    movs r1, #1
    adds r2, r6, #0
    bl StartParallelFiniteLoop
    movs r0, #4
    bl EnableBgSync
    ldr r0, .L08098410 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080983F4
    ldr r0, .L08098414 @ =0x0000038A
    bl m4aSongNumStart
.L080983F4:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080983FC: .4byte 0x020117E4
.L08098400: .4byte 0x02022EA4
.L08098404: .4byte 0x02012B78
.L08098408: .4byte 0x02023C7E
.L0809840C: .4byte func_0809759C
.L08098410: .4byte gPlaySt
.L08098414: .4byte 0x0000038A
    func_end func_0809835C

    thumb_func_start func_08098418
func_08098418: @ 0x08098418
    push {r4, r5, lr}
    adds r5, r0, #0
    ldrh r0, [r5, #0x36]
    cmp r0, #1
    bne .L08098440
    ldr r0, .L0809843C @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08098508
    bl CloseHelpBox
    movs r0, #0
    strh r0, [r5, #0x36]
    b .L0809854A
    .align 2, 0
.L0809843C: .4byte gpKeySt
.L08098440:
    ldr r0, .L08098474 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08098478
    ldr r0, [r5, #0x2c]
    adds r1, r5, #0
    adds r1, #0x30
    ldrb r3, [r1]
    lsls r1, r3, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    beq .L0809854A
    lsls r1, r3, #4
    adds r1, #0x48
    movs r0, #0x10
    bl StartItemHelpBox
    movs r0, #1
    strh r0, [r5, #0x36]
    b .L0809854A
    .align 2, 0
.L08098474: .4byte gpKeySt
.L08098478:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080984D8
    ldr r0, [r5, #0x2c]
    adds r1, r5, #0
    adds r1, #0x30
    ldrb r1, [r1]
    ldr r4, .L080984BC @ =0x020117E4
    adds r2, r5, #0
    adds r2, #0x33
    ldrb r2, [r2]
    lsls r3, r2, #1
    adds r2, r5, #0
    adds r2, #0x38
    adds r2, r2, r3
    ldrh r2, [r2]
    lsls r2, r2, #2
    adds r2, r2, r4
    ldrh r2, [r2, #2]
    bl func_08090E90
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080984C4
    movs r1, #1
    rsbs r1, r1, #0
    ldr r2, .L080984C0 @ =0x000003AE
    adds r0, r1, #0
    adds r3, r5, #0
    bl func_08090D20
    b .L0809854A
    .align 2, 0
.L080984BC: .4byte 0x020117E4
.L080984C0: .4byte 0x000003AE
.L080984C4:
    movs r0, #0
    bl DisableUiCursorHand
    adds r0, r5, #0
    bl Proc_Break
    adds r0, r5, #0
    bl func_0809835C
    b .L0809854A
.L080984D8:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L08098508
    movs r0, #0
    bl DisableUiCursorHand
    adds r0, r5, #0
    bl Proc_Break
    ldr r0, .L08098500 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809854A
    ldr r0, .L08098504 @ =0x0000038B
    bl m4aSongNumStart
    b .L0809854A
    .align 2, 0
.L08098500: .4byte gPlaySt
.L08098504: .4byte 0x0000038B
.L08098508:
    adds r0, r5, #0
    bl func_08098274
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809854A
    adds r4, r5, #0
    adds r4, #0x30
    ldrb r0, [r4]
    lsls r1, r0, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    ldrh r0, [r5, #0x36]
    cmp r0, #1
    bne .L0809854A
    ldr r0, [r5, #0x2c]
    ldrb r3, [r4]
    lsls r1, r3, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    beq .L0809854A
    lsls r1, r3, #4
    adds r1, #0x48
    movs r0, #0x10
    bl StartItemHelpBox
.L0809854A:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08098418

    thumb_func_start func_08098550
func_08098550: @ 0x08098550
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r0, #0x33
    ldrb r0, [r0]
    lsls r1, r0, #1
    adds r0, r5, #0
    adds r0, #0x38
    adds r0, r0, r1
    ldrh r0, [r0]
    lsls r4, r0, #2
    ldr r0, .L08098584 @ =0x020117E4
    adds r4, r4, r0
    ldr r6, [r5, #0x2c]
    ldrb r0, [r4]
    bl GetUnitFromCharId
    adds r1, r0, #0
    ldrb r2, [r4, #1]
    adds r0, r6, #0
    adds r3, r5, #0
    bl func_0809496C
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08098584: .4byte 0x020117E4
    func_end func_08098550

    thumb_func_start func_08098588
func_08098588: @ 0x08098588
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L0809859C @ =0x08CC4DBC
    bl Proc_StartBlocking
    str r4, [r0, #0x2c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809859C: .4byte 0x08CC4DBC
    func_end func_08098588
