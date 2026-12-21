    .include "asm_prelude.inc"

    thumb_func_start PrepItemScreen_Init
PrepItemScreen_Init: @ 0x08091354
    push {r4, lr}
    adds r4, r0, #0
    adds r2, r4, #0
    adds r2, #0x2a
    movs r0, #0xff
    ldrb r1, [r2]
    orrs r1, r0
    strb r1, [r2]
    adds r1, r4, #0
    adds r1, #0x2c
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    adds r1, #1
    movs r0, #0
    strb r0, [r1]
    strh r0, [r4, #0x32]
    str r0, [r4, #0x44]
    str r0, [r4, #0x40]
    bl func_0808EEF8
    adds r1, r4, #0
    adds r1, #0x2b
    strb r0, [r1]
    pop {r4}
    pop {r0}
    bx r0
    func_end PrepItemScreen_Init

    thumb_func_start PrepItemScreen_DrawFunds
PrepItemScreen_DrawFunds: @ 0x0809138C
    push {r4, r5, lr}
    ldr r0, .L080913D0 @ =0x02012A90
    ldr r4, .L080913D4 @ =0x020230C6
    adds r1, r4, #0
    bl PutText
    adds r5, r4, #0
    adds r5, #0x12
    bl GetGold
    adds r2, r0, #0
    adds r0, r5, #0
    movs r1, #2
    bl PutNumber
    adds r4, #0x14
    adds r0, r4, #0
    movs r1, #3
    movs r2, #0x1e
    bl PutSpecialChar
    movs r0, #0
    movs r1, #0x88
    movs r2, #0x8b
    movs r3, #2
    bl EnableSysBrownBox
    movs r0, #1
    bl EnableBgSync
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080913D0: .4byte 0x02012A90
.L080913D4: .4byte 0x020230C6
    func_end PrepItemScreen_DrawFunds

    thumb_func_start PrepItemScreen_HideFunds
PrepItemScreen_HideFunds: @ 0x080913D8
    push {lr}
    ldr r0, .L080913F8 @ =0x020230C6
    movs r1, #0xa
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #0
    bl DisableSysBrownBox
    movs r0, #1
    bl EnableBgSync
    pop {r0}
    bx r0
    .align 2, 0
.L080913F8: .4byte 0x020230C6
    func_end PrepItemScreen_HideFunds

    thumb_func_start PrepItemScreen_SetupGfx
PrepItemScreen_SetupGfx: @ 0x080913FC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x34
    mov r8, r0
    add r1, sp, #8
    ldr r0, .L080917C0 @ =0x0840F394
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3}
    stm r1!, {r2, r3}
    ldr r0, .L080917C4 @ =0x08CC3B18
    bl InitBgs
    ldr r4, .L080917C8 @ =gDispIo
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r1, [r4]
    ands r0, r1
    strb r0, [r4]
    add r0, sp, #8
    bl SetFaceConfig
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r2, [r4, #1]
    ands r0, r2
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
    ldr r0, .L080917CC @ =0x06017800
    movs r1, #0
    bl SetupDebugFontForOBJ
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r3, [r4, #0xc]
    ands r0, r3
    strb r0, [r4, #0xc]
    adds r0, r1, #0
    ldrb r2, [r4, #0x10]
    ands r0, r2
    movs r2, #2
    orrs r0, r2
    strb r0, [r4, #0x10]
    ldrb r3, [r4, #0x14]
    ands r1, r3
    strb r1, [r4, #0x14]
    movs r0, #3
    ldrb r1, [r4, #0x18]
    orrs r0, r1
    strb r0, [r4, #0x18]
    bl ResetText
    bl InitIcons
    movs r0, #4
    bl ApplyIconPalettes
    bl UnpackUiWindowFrameGraphics
    bl ApplySystemObjectsGraphics
    bl MakePrepUnitList
    bl PrepGetLatestCharId
    bl UnitGetIndexInPrepList
    mov r1, r8
    adds r1, #0x29
    movs r4, #0
    strb r0, [r1]
    mov r0, r8
    bl ResetSysHandCursor
    ldr r0, .L080917D0 @ =func_08092C44
    mov r1, r8
    bl StartParallelWorker
    mov r0, r8
    bl StartUiCursorHand
    movs r0, #0
    bl SetOnHBlankA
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
    ldr r0, .L080917D4 @ =gPal
    strh r4, [r0]
    bl EnablePalSync
    mov r2, sp
    adds r2, #0x28
    str r2, [sp, #0x2c]
    ldr r5, .L080917D8 @ =0x020129A8
    movs r4, #0xe
.L080914F6:
    adds r0, r5, #0
    movs r1, #5
    bl InitText
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L080914F6
    movs r3, #0x2a
    add r3, r8
    mov sb, r3
    mov r4, r8
    adds r4, #0x2b
    str r4, [sp, #0x30]
    ldr r0, .L080917DC @ =0x02012A20
    adds r6, r0, #0
    adds r6, #0x28
    adds r5, r0, #0
    movs r4, #4
.L0809151C:
    adds r0, r5, #0
    movs r1, #7
    bl InitText
    adds r0, r6, #0
    movs r1, #7
    bl InitText
    adds r6, #8
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L0809151C
    ldr r4, .L080917E0 @ =0x02012A70
    adds r0, r4, #0
    movs r1, #8
    bl InitTextDb
    adds r0, r4, #0
    adds r0, #8
    movs r1, #8
    bl InitTextDb
    ldr r0, .L080917E4 @ =0x02012A80
    movs r1, #8
    bl InitText
    ldr r0, .L080917E8 @ =0x02012A90
    movs r1, #7
    bl InitText
    adds r0, r4, #0
    adds r0, #0x28
    movs r1, #5
    bl InitText
    ldr r0, .L080917EC @ =0x06014000
    movs r1, #1
    rsbs r1, r1, #0
    bl LoadHelpBoxGfx
    ldr r7, .L080917C8 @ =gDispIo
    movs r0, #0x3c
    adds r0, r0, r7
    mov sl, r0
    movs r1, #0x21
    rsbs r1, r1, #0
    adds r0, r1, #0
    mov r2, sl
    ldrb r2, [r2]
    ands r0, r2
    mov r3, sl
    strb r0, [r3]
    adds r0, r7, #0
    adds r0, #0x3d
    ldrb r4, [r0]
    ands r1, r4
    strb r1, [r0]
    ldr r0, .L080917F0 @ =0x0000FFE0
    ldrh r1, [r7, #0x3c]
    ands r0, r1
    ldr r2, .L080917F4 @ =0x0000E0FF
    ands r0, r2
    strh r0, [r7, #0x3c]
    movs r3, #0x36
    adds r3, r3, r7
    mov ip, r3
    movs r0, #0x20
    ldrb r2, [r3]
    orrs r2, r0
    ldrb r4, [r7, #1]
    orrs r0, r4
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r7, #1]
    adds r0, r7, #0
    adds r0, #0x2d
    movs r1, #0
    strb r1, [r0]
    adds r1, r7, #0
    adds r1, #0x31
    movs r4, #4
    movs r0, #4
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x44
    strb r0, [r1]
    adds r5, r7, #0
    adds r5, #0x34
    movs r6, #1
    ldrb r0, [r5]
    orrs r0, r6
    movs r3, #2
    orrs r0, r3
    orrs r0, r4
    movs r4, #8
    orrs r0, r4
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r5]
    orrs r2, r6
    orrs r2, r3
    movs r0, #5
    rsbs r0, r0, #0
    ands r2, r0
    orrs r2, r4
    orrs r2, r1
    mov r3, ip
    strb r2, [r3]
    ldr r2, .L080917F8 @ =0x0000FFFC
    movs r0, #0
    movs r1, #4
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldr r1, .L080917FC @ =0x0000FFD8
    mov r4, r8
    ldrh r2, [r4, #0x32]
    subs r2, #4
    movs r0, #0xff
    ands r2, r0
    movs r0, #2
    bl SetBgOffset
    movs r0, #7
    bl EnableBgSync
    bl ApplyUnitSpritePalettes
    movs r0, #0
    str r0, [sp, #0x28]
    ldr r1, .L08091800 @ =0x02022BC0
    ldr r2, .L08091804 @ =0x01000008
    ldr r0, [sp, #0x2c]
    bl CpuFastSet
    bl ForceSyncUnitSpriteSheet
    ldr r0, .L08091808 @ =0x0840E098
    ldr r1, .L0809180C @ =0x06013E00
    bl Decompress
    movs r0, #0x3c
    str r0, [sp]
    movs r0, #0
    movs r1, #0
    movs r2, #0
    movs r3, #0xd0
    bl UiCursorHand_SetPosition
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    bl PrepRestartMuralBackground
    mov r1, sb
    ldrb r0, [r1]
    cmp r0, #0xff
    beq .L080916BA
    adds r5, r0, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x18
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r2, r0, #0
    lsls r2, r2, #0x18
    lsrs r2, r2, #0x14
    mov r3, r8
    ldrh r0, [r3, #0x32]
    subs r0, #4
    subs r2, r2, r0
    movs r0, #0
    adds r1, r4, #0
    movs r3, #2
    bl SetUiCursorHandConfig
    mov r4, sb
    ldrb r0, [r4]
    bl GetUnitFromPrepList
    adds r1, r0, #0
    ldr r0, .L08091810 @ =0x00000503
    str r0, [sp]
    movs r0, #0
    movs r2, #0x44
    movs r3, #0x4e
    bl func_080928EC
.L080916BA:
    mov r0, r8
    bl StartMenuScrollBar
    movs r5, #0x80
    lsls r5, r5, #2
    adds r0, r5, #0
    movs r1, #4
    bl InitMenuScrollBarImg
    movs r0, #0xd8
    movs r1, #0xc
    bl PutMenuScrollBarAt
    mov r0, r8
    ldrh r4, [r0, #0x32]
    bl PrepGetUnitAmount
    subs r0, #1
    movs r1, #3
    bl __divsi3
    adds r2, r0, #0
    adds r2, #1
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #6
    adds r1, r4, #0
    movs r3, #4
    bl UpdateMenuScrollBarConfig
    bl TryHideMenuScrollBar
    bl PrepUpdateSMS
    movs r0, #0x3f
    mov r1, sl
    ldrb r1, [r1]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    mov r2, sl
    strb r0, [r2]
    adds r0, r7, #0
    adds r0, #0x44
    movs r1, #8
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    movs r3, #0
    strb r3, [r0]
    ldr r0, .L080917F0 @ =0x0000FFE0
    ldrh r4, [r7, #0x3c]
    ands r0, r4
    movs r1, #2
    orrs r0, r1
    ldr r1, .L080917F4 @ =0x0000E0FF
    ands r0, r1
    orrs r0, r5
    strh r0, [r7, #0x3c]
    ldr r0, .L08091814 @ =PrepItemScreen_OnHBlank
    bl SetOnHBlankA
    movs r1, #0xe0
    lsls r1, r1, #4
    movs r3, #0xc0
    lsls r3, r3, #4
    movs r0, #0x80
    lsls r0, r0, #3
    str r0, [sp]
    mov r2, r8
    str r2, [sp, #4]
    movs r0, #6
    movs r2, #8
    bl StartSysBrownBox
    movs r0, #0
    movs r1, #1
    bl SetSysBrownBoxWidth
    ldr r0, .L080917E8 @ =0x02012A90
    movs r1, #3
    bl Text_SetColor
    ldr r0, .L08091818 @ =0x00001259
    bl DecodeMsg
    adds r1, r0, #0
    ldr r0, .L080917E8 @ =0x02012A90
    bl Text_DrawString
    movs r1, #0
    ldr r3, [sp, #0x30]
    movs r0, #0
    ldrsb r0, [r3, r0]
    cmp r0, #0
    bne .L0809177E
    movs r1, #1
.L0809177E:
    ldr r0, .L080917E4 @ =0x02012A80
    bl Text_SetColor
    ldr r0, .L080917E4 @ =0x02012A80
    movs r1, #0
    bl Text_SetCursor
    ldr r0, .L0809181C @ =0x0000125A
    bl DecodeMsg
    adds r1, r0, #0
    ldr r0, .L080917E4 @ =0x02012A80
    bl Text_DrawString
    ldr r0, .L080917E4 @ =0x02012A80
    movs r1, #0x20
    bl Text_SetCursor
    ldr r0, .L08091820 @ =0x0000125B
    bl DecodeMsg
    adds r1, r0, #0
    ldr r0, .L080917E4 @ =0x02012A80
    bl Text_DrawString
    add sp, #0x34
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080917C0: .4byte 0x0840F394
.L080917C4: .4byte 0x08CC3B18
.L080917C8: .4byte gDispIo
.L080917CC: .4byte 0x06017800
.L080917D0: .4byte func_08092C44
.L080917D4: .4byte gPal
.L080917D8: .4byte 0x020129A8
.L080917DC: .4byte 0x02012A20
.L080917E0: .4byte 0x02012A70
.L080917E4: .4byte 0x02012A80
.L080917E8: .4byte 0x02012A90
.L080917EC: .4byte 0x06014000
.L080917F0: .4byte 0x0000FFE0
.L080917F4: .4byte 0x0000E0FF
.L080917F8: .4byte 0x0000FFFC
.L080917FC: .4byte 0x0000FFD8
.L08091800: .4byte 0x02022BC0
.L08091804: .4byte 0x01000008
.L08091808: .4byte 0x0840E098
.L0809180C: .4byte 0x06013E00
.L08091810: .4byte 0x00000503
.L08091814: .4byte PrepItemScreen_OnHBlank
.L08091818: .4byte 0x00001259
.L0809181C: .4byte 0x0000125A
.L08091820: .4byte 0x0000125B
    func_end PrepItemScreen_SetupGfx

    thumb_func_start PrepItemScreen_OnEnd
PrepItemScreen_OnEnd: @ 0x08091824
    push {lr}
    adds r0, #0x29
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    ldr r0, [r0]
    ldrb r0, [r0, #4]
    bl PrepSetLatestCharId
    bl EndAllParallelWorkers
    bl EndSysHandCursor
    bl EndUiCursorHand
    movs r0, #0
    bl func_080929A4
    movs r0, #1
    bl func_080929A4
    bl EndMuralBackground_
    bl EndHelpPromptSprite
    bl EndMenuScrollBar
    bl EndSysBrownBox
    movs r0, #0
    bl SetOnHBlankA
    pop {r0}
    bx r0
    func_end PrepItemScreen_OnEnd

    thumb_func_start func_08091868
func_08091868: @ 0x08091868
    push {r4, r5, lr}
    sub sp, #8
    adds r5, r0, #0
    movs r1, #0xa
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r4, .L080918AC @ =0x02012A70
    adds r0, r4, #0
    bl ClearText
    adds r0, r4, #0
    adds r0, #8
    bl ClearText
    ldr r0, .L080918B0 @ =0x0000125C
    bl DecodeMsg
    adds r5, #0x42
    movs r1, #0
    str r1, [sp]
    str r0, [sp, #4]
    adds r0, r4, #0
    adds r1, r5, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    add sp, #8
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080918AC: .4byte 0x02012A70
.L080918B0: .4byte 0x0000125C
    func_end func_08091868

    thumb_func_start func_080918B4
func_080918B4: @ 0x080918B4
    push {lr}
    sub sp, #4
    ldr r0, .L080918D0 @ =0x0000A580
    str r0, [sp]
    movs r0, #0x88
    movs r1, #0x58
    movs r2, #9
    movs r3, #4
    bl PrepItemDrawPopupBox
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L080918D0: .4byte 0x0000A580
    func_end func_080918B4

    thumb_func_start func_080918D4
func_080918D4: @ 0x080918D4
    push {lr}
    sub sp, #4
    ldr r0, .L080918F0 @ =0x0000A580
    str r0, [sp]
    movs r0, #8
    movs r1, #0x5c
    movs r2, #0xa
    movs r3, #5
    bl PrepItemDrawPopupBox
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L080918F0: .4byte 0x0000A580
    func_end func_080918D4

    thumb_func_start func_080918F4
func_080918F4: @ 0x080918F4
    push {lr}
    sub sp, #4
    ldr r0, .L08091910 @ =0x0000A980
    str r0, [sp]
    movs r0, #0x82
    movs r1, #0x50
    movs r2, #9
    movs r3, #6
    bl PrepItemDrawPopupBox
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L08091910: .4byte 0x0000A980
    func_end func_080918F4

    thumb_func_start func_08091914
func_08091914: @ 0x08091914
    push {lr}
    ldr r0, .L08091938 @ =func_080918B4
    bl GetParallelWorker
    bl Proc_End
    ldr r0, .L0809193C @ =func_080918D4
    bl GetParallelWorker
    bl Proc_End
    ldr r0, .L08091940 @ =func_080918F4
    bl GetParallelWorker
    bl Proc_End
    pop {r0}
    bx r0
    .align 2, 0
.L08091938: .4byte func_080918B4
.L0809193C: .4byte func_080918D4
.L08091940: .4byte func_080918F4
    func_end func_08091914

    thumb_func_start func_08091944
func_08091944: @ 0x08091944
    push {r4, r5, r6, lr}
    sub sp, #0x10
    adds r2, r0, #0
    adds r4, r1, #0
    mov r1, sp
    ldr r0, .L08091988 @ =0x0840F3B4
    ldm r0!, {r3, r5, r6}
    stm r1!, {r3, r5, r6}
    ldr r0, [r0]
    str r0, [r1]
    ldr r0, .L0809198C @ =0x08406528
    movs r1, #0xc0
    lsls r1, r1, #0x13
    adds r2, r2, r1
    adds r1, r2, #0
    bl Decompress
    ldr r1, .L08091990 @ =gPlaySt
    adds r1, #0x41
    movs r0, #0xc
    ldrb r1, [r1]
    ands r0, r1
    add r0, sp
    ldr r0, [r0]
    lsls r4, r4, #5
    adds r1, r4, #0
    movs r2, #0xa0
    bl ApplyPaletteExt
    add sp, #0x10
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08091988: .4byte 0x0840F3B4
.L0809198C: .4byte 0x08406528
.L08091990: .4byte gPlaySt
    func_end func_08091944

    thumb_func_start func_08091994
func_08091994: @ 0x08091994
    push {r4, lr}
    adds r2, r0, #0
    adds r4, r1, #0
    ldr r0, .L080919BC @ =0x0840E368
    ldr r1, .L080919C0 @ =0x06010000
    adds r2, r2, r1
    adds r1, r2, #0
    bl Decompress
    ldr r0, .L080919C4 @ =0x0840E3EC
    adds r4, #0x10
    lsls r4, r4, #5
    adds r1, r4, #0
    movs r2, #0x20
    bl ApplyPaletteExt
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080919BC: .4byte 0x0840E368
.L080919C0: .4byte 0x06010000
.L080919C4: .4byte 0x0840E3EC
    func_end func_08091994

    thumb_func_start PrepItemScreen_Reinit
PrepItemScreen_Reinit: @ 0x080919C8
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    bl func_08092AE4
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
    movs r0, #0xc0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    movs r0, #0xc0
    lsls r0, r0, #6
    movs r1, #0xa
    bl func_08091994
    ldr r0, .L08091AC0 @ =gBg1Tm
    ldr r1, .L08091AC4 @ =0x084070BC
    movs r2, #0xa6
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    adds r7, r6, #0
    adds r7, #0x29
    ldrb r0, [r7]
    bl GetUnitFromPrepList
    adds r1, r0, #0
    ldr r0, .L08091AC8 @ =0x00000503
    str r0, [sp]
    movs r0, #0
    movs r2, #0x44
    movs r3, #0x4e
    bl func_080928EC
    ldr r5, .L08091ACC @ =0x02012A20
    ldr r4, .L08091AD0 @ =0x02022EA4
    ldrb r0, [r7]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r4, #0
    movs r3, #2
    bl func_080929D0
    adds r4, #0x60
    adds r0, r4, #0
    bl func_08091868
    adds r1, r6, #0
    adds r1, #0x31
    movs r0, #0
    strb r0, [r1]
    ldrb r5, [r7]
    adds r0, r5, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x18
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r1, r0, #0
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x14
    ldrh r0, [r6, #0x32]
    subs r0, #4
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    adds r0, r4, #0
    movs r2, #7
    bl ShowSysHandCursor
    adds r0, r6, #0
    movs r1, #0
    bl func_08092ED4
    bl UnblockUiCursorHand
    bl DisableAllUiCursorHand
    movs r0, #0xc9
    movs r1, #0x7b
    adds r2, r6, #0
    bl StartHelpPromptSprite
    bl func_08091914
    ldr r0, .L08091AD4 @ =func_080918B4
    adds r1, r6, #0
    bl StartParallelWorker
    bl PrepItemScreen_DrawFunds
    movs r0, #7
    bl EnableBgSync
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08091AC0: .4byte gBg1Tm
.L08091AC4: .4byte 0x084070BC
.L08091AC8: .4byte 0x00000503
.L08091ACC: .4byte 0x02012A20
.L08091AD0: .4byte 0x02022EA4
.L08091AD4: .4byte func_080918B4
    func_end PrepItemScreen_Reinit

    thumb_func_start func_08091AD8
func_08091AD8: @ 0x08091AD8
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    mov r8, r0
    mov r2, r8
    adds r2, #0x29
    ldrb r7, [r2]
    ldr r0, .L08091BB4 @ =gpKeySt
    ldr r1, [r0]
    ldrh r5, [r1, #6]
    mov r3, r8
    adds r3, #0x30
    movs r0, #4
    strb r0, [r3]
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r4, [r1, #4]
    ands r0, r4
    cmp r0, #0
    beq .L08091B06
    ldrh r5, [r1, #4]
    movs r0, #8
    strb r0, [r3]
.L08091B06:
    movs r0, #0x40
    ands r0, r5
    cmp r0, #0
    beq .L08091B18
    ldrb r0, [r2]
    subs r0, #3
    cmp r0, #0
    blt .L08091B18
    strb r0, [r2]
.L08091B18:
    movs r0, #0x80
    ands r0, r5
    mov r6, r8
    adds r6, #0x29
    cmp r0, #0
    beq .L08091B36
    ldrb r4, [r6]
    adds r4, #3
    bl PrepGetUnitAmount
    cmp r4, r0
    bge .L08091B36
    ldrb r0, [r6]
    adds r0, #3
    strb r0, [r6]
.L08091B36:
    movs r0, #0x20
    ands r0, r5
    cmp r0, #0
    beq .L08091B52
    ldrb r4, [r6]
    adds r0, r4, #0
    movs r1, #3
    bl __umodsi3
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08091B52
    subs r0, r4, #1
    strb r0, [r6]
.L08091B52:
    movs r0, #0x10
    ands r5, r0
    cmp r5, #0
    beq .L08091B7C
    ldrb r4, [r6]
    adds r0, r4, #0
    movs r1, #3
    bl __umodsi3
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #1
    bhi .L08091B7C
    adds r4, #1
    bl PrepGetUnitAmount
    cmp r4, r0
    bge .L08091B7C
    ldrb r0, [r6]
    adds r0, #1
    strb r0, [r6]
.L08091B7C:
    ldrb r0, [r6]
    cmp r0, r7
    beq .L08091C3C
    movs r1, #3
    bl __udivsi3
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x14
    bl PrepGetUnitAmount
    subs r0, #1
    movs r1, #3
    bl __divsi3
    lsls r2, r0, #4
    mov r0, r8
    ldrh r1, [r0, #0x32]
    subs r0, r4, r1
    cmp r0, #0x20
    ble .L08091BB8
    adds r0, r1, #0
    adds r0, #0x30
    cmp r0, r2
    bge .L08091BB8
    lsrs r1, r1, #4
    adds r1, #4
    b .L08091BCC
    .align 2, 0
.L08091BB4: .4byte gpKeySt
.L08091BB8:
    mov r1, r8
    ldrh r0, [r1, #0x32]
    subs r1, r4, r0
    adds r7, r0, #0
    cmp r1, #0xf
    bgt .L08091BEC
    cmp r7, #0
    beq .L08091BEC
    lsrs r1, r7, #4
    subs r1, #1
.L08091BCC:
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x18
    mov r0, r8
    movs r2, #0
    bl func_08092B6C
    ldrb r0, [r6]
    movs r1, #3
    bl __umodsi3
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x12
    adds r0, #0x18
    bl func_080A94E4
    b .L08091C1C
.L08091BEC:
    ldrb r5, [r6]
    adds r0, r5, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x18
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r1, r0, #0
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x14
    subs r0, r7, #4
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    adds r0, r4, #0
    movs r2, #7
    bl ShowSysHandCursor
.L08091C1C:
    ldr r0, .L08091C34 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08091C2E
    ldr r0, .L08091C38 @ =0x00000385
    bl m4aSongNumStart
.L08091C2E:
    movs r0, #1
    b .L08091C3E
    .align 2, 0
.L08091C34: .4byte gPlaySt
.L08091C38: .4byte 0x00000385
.L08091C3C:
    movs r0, #0
.L08091C3E:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_08091AD8

    thumb_func_start func_08091C48
func_08091C48: @ 0x08091C48
    push {r4, r5, r6, r7, lr}
    adds r6, r0, #0
    adds r0, #0x29
    ldrb r0, [r0]
    movs r1, #3
    bl __udivsi3
    lsls r0, r0, #0x18
    lsrs r7, r0, #0x14
    bl PrepGetUnitAmount
    subs r0, #1
    movs r1, #3
    bl __divsi3
    lsls r2, r0, #4
    ldrh r1, [r6, #0x32]
    subs r0, r7, r1
    cmp r0, #0x20
    ble .L08091CE8
    adds r0, r1, #0
    adds r0, #0x30
    cmp r0, r2
    bge .L08091CE8
    adds r0, r6, #0
    adds r0, #0x30
    ldrb r0, [r0]
    adds r2, r0, r1
    strh r2, [r6, #0x32]
    ldr r1, .L08091D6C @ =0x0000FFD8
    subs r2, #4
    movs r0, #0xff
    ands r2, r0
    movs r0, #2
    bl SetBgOffset
    adds r1, r6, #0
    adds r1, #0x2a
    ldrb r0, [r1]
    cmp r0, #0xff
    beq .L08091CC8
    adds r5, r0, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x18
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r2, r0, #0
    lsls r2, r2, #0x18
    lsrs r2, r2, #0x14
    ldrh r0, [r6, #0x32]
    subs r0, #4
    subs r2, r2, r0
    movs r0, #0
    adds r1, r4, #0
    movs r3, #2
    bl SetUiCursorHandConfig
.L08091CC8:
    ldrh r4, [r6, #0x32]
    bl PrepGetUnitAmount
    subs r0, #1
    movs r1, #3
    bl __divsi3
    adds r2, r0, #0
    adds r2, #1
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #6
    adds r1, r4, #0
    movs r3, #4
    bl UpdateMenuScrollBarConfig
.L08091CE8:
    ldrh r2, [r6, #0x32]
    subs r0, r7, r2
    cmp r0, #0xf
    bgt .L08091D64
    cmp r2, #0
    beq .L08091D64
    adds r0, r6, #0
    adds r0, #0x30
    ldrb r0, [r0]
    subs r2, r2, r0
    strh r2, [r6, #0x32]
    ldr r1, .L08091D6C @ =0x0000FFD8
    subs r2, #4
    movs r0, #0xff
    ands r2, r0
    movs r0, #2
    bl SetBgOffset
    adds r1, r6, #0
    adds r1, #0x2a
    ldrb r0, [r1]
    cmp r0, #0xff
    beq .L08091D44
    adds r5, r0, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x18
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r2, r0, #0
    lsls r2, r2, #0x18
    lsrs r2, r2, #0x14
    ldrh r0, [r6, #0x32]
    subs r0, #4
    subs r2, r2, r0
    movs r0, #0
    adds r1, r4, #0
    movs r3, #2
    bl SetUiCursorHandConfig
.L08091D44:
    ldrh r4, [r6, #0x32]
    bl PrepGetUnitAmount
    subs r0, #1
    movs r1, #3
    bl __divsi3
    adds r2, r0, #0
    adds r2, #1
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #6
    adds r1, r4, #0
    movs r3, #4
    bl UpdateMenuScrollBarConfig
.L08091D64:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08091D6C: .4byte 0x0000FFD8
    func_end func_08091C48

    thumb_func_start PrepItemScreen_StartStatScreen
PrepItemScreen_StartStatScreen: @ 0x08091D70
    push {r4, lr}
    adds r4, r0, #0
    bl PrepItemScreen_OnEnd
    movs r0, #0x31
    bl SetStatScreenExcludedUnitFlags
    adds r0, r4, #0
    adds r0, #0x29
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r1, r4, #0
    bl StartStatScreen
    adds r0, r4, #0
    bl Proc_Break
    pop {r4}
    pop {r0}
    bx r0
    func_end PrepItemScreen_StartStatScreen

    thumb_func_start PrepItemScreen_ResumeFromStatScreen
PrepItemScreen_ResumeFromStatScreen: @ 0x08091D9C
    push {r4, lr}
    adds r4, r0, #0
    bl PrepItemScreen_SetupGfx
    bl GetLatestUnitIndexInPrepListByUId
    adds r1, r4, #0
    adds r1, #0x29
    strb r0, [r1]
    adds r0, r4, #0
    bl func_08092AE4
    pop {r4}
    pop {r0}
    bx r0
    func_end PrepItemScreen_ResumeFromStatScreen

    thumb_func_start func_08091DBC
func_08091DBC: @ 0x08091DBC
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r0, #0xf
    ldrh r1, [r6, #0x32]
    ands r0, r1
    cmp r0, #0
    beq .L08091DCE
    b .L08091EEA
.L08091DCE:
    ldr r0, .L08091DE8 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08091DEC
    adds r0, r6, #0
    bl Proc_Break
    b .L08091EF0
    .align 2, 0
.L08091DE8: .4byte gpKeySt
.L08091DEC:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08091E7C
    adds r4, r6, #0
    adds r4, #0x29
    ldrb r0, [r4]
    adds r5, r6, #0
    adds r5, #0x2a
    strb r0, [r5]
    ldrb r7, [r4]
    adds r0, r7, #0
    movs r1, #3
    bl __umodsi3
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #1
    bhi .L08091E22
    bl PrepGetUnitAmount
    subs r0, #1
    cmp r7, r0
    bge .L08091E22
    ldrb r0, [r4]
    adds r0, #1
    b .L08091E26
.L08091E22:
    ldrb r0, [r4]
    subs r0, #1
.L08091E26:
    strb r0, [r4]
    ldrb r5, [r5]
    adds r0, r5, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x18
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r2, r0, #0
    lsls r2, r2, #0x18
    lsrs r2, r2, #0x14
    ldrh r0, [r6, #0x32]
    subs r0, #4
    subs r2, r2, r0
    movs r0, #0
    adds r1, r4, #0
    movs r3, #2
    bl SetUiCursorHandConfig
    adds r0, r6, #0
    movs r1, #2
    bl Proc_Goto
    ldr r0, .L08091E74 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08091EF0
    ldr r0, .L08091E78 @ =0x0000038A
    bl m4aSongNumStart
    b .L08091EF0
    .align 2, 0
.L08091E74: .4byte gPlaySt
.L08091E78: .4byte 0x0000038A
.L08091E7C:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L08091EA8
    adds r0, r6, #0
    movs r1, #0xc
    bl Proc_Goto
    ldr r0, .L08091EA0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08091EF0
    ldr r0, .L08091EA4 @ =0x0000038B
    bl m4aSongNumStart
    b .L08091EF0
    .align 2, 0
.L08091EA0: .4byte gPlaySt
.L08091EA4: .4byte 0x0000038B
.L08091EA8:
    adds r0, r6, #0
    bl func_08091AD8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08091EEA
    adds r7, r6, #0
    adds r7, #0x29
    ldrb r0, [r7]
    bl GetUnitFromPrepList
    adds r1, r0, #0
    ldr r0, .L08091EF8 @ =0x00000503
    str r0, [sp]
    movs r0, #0
    movs r2, #0x44
    movs r3, #0x4e
    bl func_080928EC
    ldr r4, .L08091EFC @ =0x02012A20
    ldr r5, .L08091F00 @ =0x02022EA4
    ldrb r0, [r7]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    movs r3, #2
    bl func_080929D0
    movs r0, #1
    bl EnableBgSync
.L08091EEA:
    adds r0, r6, #0
    bl func_08091C48
.L08091EF0:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08091EF8: .4byte 0x00000503
.L08091EFC: .4byte 0x02012A20
.L08091F00: .4byte 0x02022EA4
    func_end func_08091DBC

    thumb_func_start func_08091F04
func_08091F04: @ 0x08091F04
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    mov sb, r0
    adds r6, r1, #0
    mov r8, r2
    adds r0, r6, #0
    movs r1, #0xa
    movs r2, #6
    movs r3, #0
    bl TmFillRect_thm
    ldr r4, .L08091FFC @ =0x02012A70
    adds r0, r4, #0
    bl ClearText
    adds r7, r4, #0
    adds r7, #8
    adds r0, r7, #0
    bl ClearText
    bl PrepGetUnitAmount
    movs r5, #0
    cmp r0, #1
    bgt .L08091F3C
    movs r5, #1
.L08091F3C:
    ldr r0, .L08092000 @ =0x0000125D
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0
    adds r2, r5, #0
    bl Text_InsertDrawString
    bl PrepGetUnitAmount
    movs r5, #0
    cmp r0, #1
    bgt .L08091F5A
    movs r5, #1
.L08091F5A:
    ldr r0, .L08092004 @ =0x0000125E
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x20
    adds r2, r5, #0
    bl Text_InsertDrawString
    adds r1, r6, #0
    adds r1, #0x40
    adds r0, r4, #0
    bl PutText
    mov r0, r8
    bl func_080912EC
    movs r4, #0
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08091F86
    movs r4, #1
.L08091F86:
    ldr r0, .L08092008 @ =0x0000125F
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r7, #0
    movs r1, #0
    adds r2, r4, #0
    bl Text_InsertDrawString
    adds r5, r7, #0
    movs r4, #0
    mov r0, sb
    adds r0, #0x2b
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L08091FBE
    mov r0, r8
    bl GetUnitItemCount
    cmp r0, #0
    ble .L08091FBE
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08091FC0
.L08091FBE:
    movs r4, #1
.L08091FC0:
    movs r0, #0x93
    lsls r0, r0, #5
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r5, #0
    movs r1, #0x20
    adds r2, r4, #0
    bl Text_InsertDrawString
    ldr r4, .L0809200C @ =0x02012A78
    adds r1, r6, #0
    adds r1, #0xc0
    adds r0, r4, #0
    bl PutText
    adds r4, #8
    movs r0, #0xa0
    lsls r0, r0, #1
    adds r1, r6, r0
    adds r0, r4, #0
    bl PutText
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08091FFC: .4byte 0x02012A70
.L08092000: .4byte 0x0000125D
.L08092004: .4byte 0x0000125E
.L08092008: .4byte 0x0000125F
.L0809200C: .4byte 0x02012A78
    func_end func_08091F04

    thumb_func_start func_08092010
func_08092010: @ 0x08092010
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #8
    adds r5, r0, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    mov r8, r0
    adds r1, r5, #0
    adds r1, #0x31
    movs r0, #1
    strb r0, [r1]
    ldr r0, .L080920F8 @ =gBg1Tm
    ldr r1, .L080920FC @ =0x08407188
    movs r2, #0xa6
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    movs r4, #0
.L0809203A:
    ldrh r1, [r5, #0x32]
    lsrs r0, r1, #3
    adds r0, r0, r4
    movs r1, #0x1f
    ands r0, r1
    adds r0, #4
    lsls r0, r0, #6
    ldr r1, .L08092100 @ =gBg2Tm
    adds r0, r0, r1
    movs r1, #9
    movs r2, #0
    movs r3, #0
    bl TmFillRect_thm
    adds r4, #1
    cmp r4, #7
    ble .L0809203A
    mov r0, r8
    bl GetUnitPortraitId
    ldr r7, .L08092104 @ =0x02022D66
    movs r2, #0x9c
    lsls r2, r2, #2
    movs r6, #0
    str r6, [sp]
    adds r1, r7, #0
    movs r3, #2
    bl PutFaceChibi
    ldr r5, .L08092108 @ =0x02012A98
    adds r0, r5, #0
    bl ClearText
    mov r1, r8
    ldr r0, [r1]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r4, r0, #0
    movs r0, #0x28
    adds r1, r4, #0
    bl GetStringTextCenteredPos
    adds r3, r0, #0
    adds r1, r7, #0
    adds r1, #0xa
    str r6, [sp]
    str r4, [sp, #4]
    adds r0, r5, #0
    movs r2, #0
    bl PutDrawText
    adds r0, r7, #0
    adds r0, #0x8a
    movs r1, #3
    movs r2, #0x24
    bl PutSpecialChar
    adds r0, r7, #0
    adds r0, #0x8c
    movs r1, #3
    movs r2, #0x25
    bl PutSpecialChar
    adds r0, r7, #0
    adds r0, #0x92
    movs r1, #3
    movs r2, #0x1d
    bl PutSpecialChar
    adds r0, r7, #0
    adds r0, #0x90
    mov r1, r8
    movs r2, #8
    ldrsb r2, [r1, r2]
    movs r1, #2
    bl PutNumberOrBlank
    adds r0, r7, #0
    adds r0, #0x96
    mov r1, r8
    ldrb r2, [r1, #9]
    movs r1, #2
    bl PutNumberOrBlank
    movs r0, #7
    bl EnableBgSync
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080920F8: .4byte gBg1Tm
.L080920FC: .4byte 0x08407188
.L08092100: .4byte gBg2Tm
.L08092104: .4byte 0x02022D66
.L08092108: .4byte 0x02012A98
    func_end func_08092010

    thumb_func_start func_0809210C
func_0809210C: @ 0x0809210C
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    ldr r0, .L08092174 @ =0x02022EBE
    movs r1, #0xc
    movs r2, #0x14
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #0xc0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    movs r0, #0xc0
    lsls r0, r0, #6
    movs r1, #0xa
    bl func_08091994
    adds r0, r6, #0
    bl func_08092010
    adds r0, r6, #0
    adds r0, #0x2a
    ldrb r5, [r0]
    adds r0, r5, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x14
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r1, r0, #0
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x14
    ldrh r0, [r6, #0x32]
    subs r0, #4
    subs r1, r1, r0
    adds r0, r4, #0
    bl func_08092C34
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08092178
    bl BlockUiCursorHand
    b .L0809217C
    .align 2, 0
.L08092174: .4byte 0x02022EBE
.L08092178:
    bl UnblockUiCursorHand
.L0809217C:
    bl func_08091914
    movs r0, #1
    bl EnableBgSync
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_0809210C

    thumb_func_start func_0809218C
func_0809218C: @ 0x0809218C
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r5, .L080921E0 @ =0x02022EC4
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    bl func_08091F04
    ldr r0, .L080921E4 @ =func_080918F4
    adds r1, r4, #0
    bl StartParallelWorker
    movs r0, #0xc9
    movs r1, #0x7b
    adds r2, r4, #0
    bl StartHelpPromptSprite
    adds r4, #0x2d
    ldrb r1, [r4]
    movs r0, #1
    ands r0, r1
    lsls r0, r0, #5
    adds r0, #0x88
    lsrs r1, r1, #1
    lsls r1, r1, #4
    adds r1, #0x54
    movs r3, #0x80
    lsls r3, r3, #3
    movs r2, #3
    bl ShowSysHandCursor
    movs r0, #1
    bl EnableBgSync
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080921E0: .4byte 0x02022EC4
.L080921E4: .4byte func_080918F4
    func_end func_0809218C

    thumb_func_start func_080921E8
func_080921E8: @ 0x080921E8
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r5, r0, #0
    adds r0, r4, #0
    movs r1, #0
    bl func_08092ED4
    ldr r0, .L08092218 @ =0x02012A20
    ldr r1, .L0809221C @ =0x02022EA4
    adds r2, r5, #0
    movs r3, #0
    bl func_080929D0
    movs r0, #4
    bl EnableBgSync
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08092218: .4byte 0x02012A20
.L0809221C: .4byte 0x02022EA4
    func_end func_080921E8

    thumb_func_start func_08092220
func_08092220: @ 0x08092220
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    adds r2, r5, #0
    adds r2, #0x2d
    ldrb r7, [r2]
    adds r4, r5, #0
    adds r4, #0x2c
    ldrb r0, [r4]
    cmp r0, #0xff
    beq .L08092236
    b .L08092444
.L08092236:
    ldr r0, .L08092268 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08092270
    strb r7, [r4]
    ldrb r1, [r2]
    movs r0, #1
    ands r0, r1
    lsls r0, r0, #5
    adds r0, #0x88
    lsrs r1, r1, #1
    lsls r1, r1, #4
    adds r1, #0x54
    ldr r3, .L0809226C @ =0x08CC4430
    ldrb r2, [r2]
    lsls r2, r2, #2
    adds r2, r2, r3
    ldr r2, [r2]
    bl StartHelpBox
    b .L08092564
    .align 2, 0
.L08092268: .4byte gpKeySt
.L0809226C: .4byte 0x08CC4430
.L08092270:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    bne .L0809227A
    b .L08092400
.L0809227A:
    cmp r7, #5
    bls .L08092280
    b .L080923E4
.L08092280:
    lsls r0, r7, #2
    ldr r1, .L0809228C @ =.L08092290
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L0809228C: .4byte .L08092290
.L08092290: @ jump table
    .4byte .L080922A8 @ case 0
    .4byte .L080922BC @ case 1
    .4byte .L080922D0 @ case 2
    .4byte .L080922F0 @ case 3
    .4byte .L08092324 @ case 4
    .4byte .L0809233C @ case 5
.L080922A8:
    bl PrepGetUnitAmount
    cmp r0, #1
    bgt .L080922B2
    b .L080923E4
.L080922B2:
    adds r0, r5, #0
    movs r1, #4
    bl Proc_Goto
    b .L080923BC
.L080922BC:
    bl PrepGetUnitAmount
    cmp r0, #1
    bgt .L080922C6
    b .L080923E4
.L080922C6:
    adds r0, r5, #0
    movs r1, #8
    bl Proc_Goto
    b .L080923BC
.L080922D0:
    adds r0, r5, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    bl func_080912EC
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080922E6
    b .L080923E4
.L080922E6:
    adds r0, r5, #0
    movs r1, #9
    bl Proc_Goto
    b .L080923BC
.L080922F0:
    adds r0, r5, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080923E4
    adds r0, r5, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    bl GetUnitItemCount
    cmp r0, #0
    ble .L080923E4
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080923E4
    adds r0, r5, #0
    movs r1, #0xb
    bl Proc_Goto
    b .L080923BC
.L08092324:
    adds r0, r5, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080923E4
    adds r0, r5, #0
    movs r1, #0xa
    bl Proc_Goto
    b .L080923BC
.L0809233C:
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809236C
    adds r0, r5, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    ldr r0, [r0, #0xc]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    bne .L0809236C
    subs r1, #9
    ldr r2, .L08092368 @ =0x000003AE
    adds r0, r1, #0
    adds r3, r5, #0
    bl func_08090D20
    b .L08092564
    .align 2, 0
.L08092368: .4byte 0x000003AE
.L0809236C:
    adds r0, r5, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080923E4
    adds r6, r5, #0
    adds r6, #0x2a
    ldrb r0, [r6]
    bl GetUnitFromPrepList
    bl func_08092F08
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080923E4
    ldr r4, .L080923D4 @ =0x02022EC4
    ldrb r0, [r6]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r4, #0
    bl func_08091F04
    ldr r5, .L080923D8 @ =0x02012A20
    subs r4, #0x20
    ldrb r0, [r6]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r4, #0
    movs r3, #0
    bl func_080929D0
    movs r0, #1
    bl EnableBgSync
.L080923BC:
    ldr r0, .L080923DC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L080923CA
    b .L08092564
.L080923CA:
    ldr r0, .L080923E0 @ =0x0000038A
    bl m4aSongNumStart
    b .L08092564
    .align 2, 0
.L080923D4: .4byte 0x02022EC4
.L080923D8: .4byte 0x02012A20
.L080923DC: .4byte gPlaySt
.L080923E0: .4byte 0x0000038A
.L080923E4:
    ldr r0, .L080923FC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L080923F2
    b .L08092564
.L080923F2:
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L08092564
    .align 2, 0
.L080923FC: .4byte gPlaySt
.L08092400:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L0809245C
    adds r2, r5, #0
    adds r2, #0x2a
    ldrb r0, [r2]
    adds r1, r5, #0
    adds r1, #0x29
    strb r0, [r1]
    movs r0, #0xff
    strb r0, [r2]
    movs r0, #0
    bl DisableUiCursorHand
    ldr r0, .L0809243C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08092430
    ldr r0, .L08092440 @ =0x0000038B
    bl m4aSongNumStart
.L08092430:
    adds r0, r5, #0
    movs r1, #0
    bl Proc_Goto
    b .L08092564
    .align 2, 0
.L0809243C: .4byte gPlaySt
.L08092440: .4byte 0x0000038B
.L08092444:
    ldr r0, .L08092480 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0809245C
    bl CloseHelpBox
    movs r0, #0xff
    strb r0, [r4]
.L0809245C:
    ldr r1, .L08092480 @ =gpKeySt
    ldr r3, [r1]
    movs r6, #0x20
    adds r0, r6, #0
    ldrh r2, [r3, #6]
    ands r0, r2
    adds r4, r5, #0
    adds r4, #0x2d
    cmp r0, #0
    beq .L08092492
    ldrb r2, [r4]
    movs r0, #1
    ands r0, r2
    cmp r0, #0
    beq .L08092484
    subs r0, r2, #1
    b .L08092490
    .align 2, 0
.L08092480: .4byte gpKeySt
.L08092484:
    adds r0, r6, #0
    ldrh r3, [r3, #8]
    ands r0, r3
    cmp r0, #0
    beq .L08092492
    adds r0, r2, #1
.L08092490:
    strb r0, [r4]
.L08092492:
    ldr r3, [r1]
    movs r6, #0x10
    adds r0, r6, #0
    ldrh r2, [r3, #6]
    ands r0, r2
    cmp r0, #0
    beq .L080924BC
    ldrb r2, [r4]
    movs r0, #1
    ands r0, r2
    cmp r0, #0
    bne .L080924AE
    adds r0, r2, #1
    b .L080924BA
.L080924AE:
    adds r0, r6, #0
    ldrh r3, [r3, #8]
    ands r0, r3
    cmp r0, #0
    beq .L080924BC
    subs r0, r2, #1
.L080924BA:
    strb r0, [r4]
.L080924BC:
    ldr r3, [r1]
    movs r6, #0x40
    adds r0, r6, #0
    ldrh r2, [r3, #6]
    ands r0, r2
    cmp r0, #0
    beq .L080924E2
    ldrb r2, [r4]
    cmp r2, #1
    bls .L080924D4
    subs r0, r2, #2
    b .L080924E0
.L080924D4:
    adds r0, r6, #0
    ldrh r3, [r3, #8]
    ands r0, r3
    cmp r0, #0
    beq .L080924E2
    adds r0, r2, #4
.L080924E0:
    strb r0, [r4]
.L080924E2:
    ldr r1, [r1]
    movs r3, #0x80
    adds r0, r3, #0
    ldrh r2, [r1, #6]
    ands r0, r2
    cmp r0, #0
    beq .L08092508
    ldrb r2, [r4]
    cmp r2, #3
    bhi .L080924FA
    adds r0, r2, #2
    b .L08092506
.L080924FA:
    adds r0, r3, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08092508
    subs r0, r2, #4
.L08092506:
    strb r0, [r4]
.L08092508:
    ldrb r0, [r4]
    cmp r7, r0
    beq .L08092564
    ldr r0, .L0809256C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08092520
    ldr r0, .L08092570 @ =0x00000385
    bl m4aSongNumStart
.L08092520:
    ldrb r1, [r4]
    movs r6, #1
    adds r0, r6, #0
    ands r0, r1
    lsls r0, r0, #5
    adds r0, #0x88
    lsrs r1, r1, #1
    lsls r1, r1, #4
    adds r1, #0x54
    movs r3, #0x80
    lsls r3, r3, #3
    movs r2, #3
    bl ShowSysHandCursor
    adds r0, r5, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    cmp r0, #0xff
    beq .L08092564
    ldrb r1, [r4]
    adds r0, r6, #0
    ands r0, r1
    lsls r0, r0, #5
    adds r0, #0x88
    lsrs r1, r1, #1
    lsls r1, r1, #4
    adds r1, #0x54
    ldr r3, .L08092574 @ =0x08CC4430
    ldrb r4, [r4]
    lsls r2, r4, #2
    adds r2, r2, r3
    ldr r2, [r2]
    bl StartHelpBox
.L08092564:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809256C: .4byte gPlaySt
.L08092570: .4byte 0x00000385
.L08092574: .4byte 0x08CC4430
    func_end func_08092220

    thumb_func_start func_08092578
func_08092578: @ 0x08092578
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    movs r0, #0
    bl GetBgTilemap
    movs r1, #0
    bl TmFill
    ldr r4, .L080925C8 @ =0x02012A20
    ldr r5, .L080925CC @ =0x02022EA4
    adds r0, r6, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    movs r3, #0
    bl func_080929D0
    adds r4, #0x28
    adds r5, #0x1a
    adds r6, #0x29
    ldrb r0, [r6]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    movs r3, #0
    bl func_080929D0
    movs r0, #1
    bl EnableBgSync
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080925C8: .4byte 0x02012A20
.L080925CC: .4byte 0x02022EA4
    func_end func_08092578

    thumb_func_start func_080925D0
func_080925D0: @ 0x080925D0
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r0, #1
    bl GetBgTilemap
    movs r1, #0
    bl TmFill
    movs r0, #2
    bl GetBgTilemap
    movs r1, #0
    bl TmFill
    ldr r0, .L080926E0 @ =gBg0Tm
    movs r1, #0x1f
    movs r2, #8
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #0xc0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    movs r0, #0xc0
    lsls r0, r0, #6
    movs r1, #0xa
    bl func_08091994
    ldr r0, .L080926E4 @ =gBg1Tm
    ldr r1, .L080926E8 @ =0x08407270
    movs r2, #0xa6
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    adds r1, r6, #0
    adds r1, #0x31
    movs r0, #0
    strb r0, [r1]
    adds r7, r6, #0
    adds r7, #0x29
    ldrb r5, [r7]
    adds r0, r5, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x18
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r1, r0, #0
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x14
    ldrh r0, [r6, #0x32]
    subs r0, #4
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    adds r0, r4, #0
    movs r2, #7
    bl ShowSysHandCursor
    adds r0, r6, #0
    movs r1, #0
    bl func_08092ED4
    movs r0, #7
    bl EnableBgSync
    adds r4, r6, #0
    adds r4, #0x2a
    ldrb r0, [r4]
    bl GetUnitFromPrepList
    adds r1, r0, #0
    ldr r0, .L080926EC @ =0x00000503
    str r0, [sp]
    movs r0, #0
    movs r2, #0x44
    movs r3, #0x4e
    bl func_080928EC
    ldrb r0, [r7]
    bl GetUnitFromPrepList
    adds r1, r0, #0
    ldr r0, .L080926F0 @ =0x00000502
    str r0, [sp]
    movs r0, #1
    movs r2, #0xac
    movs r3, #0x4e
    bl func_080928EC
    ldrb r5, [r4]
    adds r0, r5, #0
    movs r1, #3
    bl __umodsi3
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x12
    adds r4, #0x18
    adds r0, r5, #0
    movs r1, #3
    bl __udivsi3
    adds r2, r0, #0
    lsls r2, r2, #0x18
    lsrs r2, r2, #0x14
    ldrh r0, [r6, #0x32]
    subs r0, #4
    subs r2, r2, r0
    movs r0, #0
    adds r1, r4, #0
    movs r3, #2
    bl SetUiCursorHandConfig
    ldr r0, .L080926F4 @ =func_08092578
    movs r1, #1
    adds r2, r6, #0
    bl StartParallelFiniteLoop
    bl UnblockUiCursorHand
    bl EndHelpPromptSprite
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080926E0: .4byte gBg0Tm
.L080926E4: .4byte gBg1Tm
.L080926E8: .4byte 0x08407270
.L080926EC: .4byte 0x00000503
.L080926F0: .4byte 0x00000502
.L080926F4: .4byte func_08092578
    func_end func_080925D0

    thumb_func_start func_080926F8
func_080926F8: @ 0x080926F8
    push {lr}
    bl func_08091914
    movs r0, #1
    bl EnableBgSync
    pop {r0}
    bx r0
    func_end func_080926F8

    thumb_func_start PrepItemScreen_Loop_MainKeyHandler
PrepItemScreen_Loop_MainKeyHandler: @ 0x08092708
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r0, #0xf
    ldrh r1, [r6, #0x32]
    ands r0, r1
    cmp r0, #0
    beq .L0809271A
    b .L08092840
.L0809271A:
    ldr r0, .L08092734 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L08092738
    adds r0, r6, #0
    bl Proc_Break
    b .L08092846
    .align 2, 0
.L08092734: .4byte gpKeySt
.L08092738:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080927B0
    adds r5, r6, #0
    adds r5, #0x29
    ldrb r0, [r5]
    bl GetUnitFromPrepList
    bl GetUnitItemCount
    adds r7, r0, #0
    adds r4, r6, #0
    adds r4, #0x2a
    ldrb r0, [r4]
    bl GetUnitFromPrepList
    bl GetUnitItemCount
    ldrb r5, [r5]
    ldrb r4, [r4]
    cmp r5, r4
    beq .L08092794
    cmp r7, #0
    bgt .L0809276E
    cmp r0, #0
    ble .L08092794
.L0809276E:
    adds r0, r6, #0
    movs r1, #6
    bl Proc_Goto
    ldr r0, .L0809278C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08092846
    ldr r0, .L08092790 @ =0x0000038A
    bl m4aSongNumStart
    b .L08092846
    .align 2, 0
.L0809278C: .4byte gPlaySt
.L08092790: .4byte 0x0000038A
.L08092794:
    ldr r0, .L080927AC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08092846
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L08092846
    .align 2, 0
.L080927AC: .4byte gPlaySt
.L080927B0:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080927E4
    movs r0, #1
    bl func_080929A4
    adds r0, r6, #0
    movs r1, #2
    bl Proc_Goto
    ldr r0, .L080927DC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08092846
    ldr r0, .L080927E0 @ =0x0000038B
    bl m4aSongNumStart
    b .L08092846
    .align 2, 0
.L080927DC: .4byte gPlaySt
.L080927E0: .4byte 0x0000038B
.L080927E4:
    adds r0, r6, #0
    bl func_08091AD8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08092840
    adds r7, r6, #0
    adds r7, #0x29
    ldrb r0, [r7]
    bl GetUnitFromPrepList
    adds r1, r0, #0
    ldr r0, .L08092850 @ =0x00000502
    str r0, [sp]
    movs r0, #1
    movs r2, #0xac
    movs r3, #0x4e
    bl func_080928EC
    ldr r4, .L08092854 @ =0x02012A48
    ldr r5, .L08092858 @ =0x02022EBE
    ldrb r0, [r7]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    movs r3, #2
    bl func_080929D0
    subs r4, #0x28
    subs r5, #0x1a
    adds r0, r6, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    movs r3, #1
    bl func_080929D0
    movs r0, #1
    bl EnableBgSync
.L08092840:
    adds r0, r6, #0
    bl func_08091C48
.L08092846:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08092850: .4byte 0x00000502
.L08092854: .4byte 0x02012A48
.L08092858: .4byte 0x02022EBE
    func_end PrepItemScreen_Loop_MainKeyHandler

    thumb_func_start StartPrepItemTradeScreen
StartPrepItemTradeScreen: @ 0x0809285C
    push {r4, r5, lr}
    adds r4, r0, #0
    bl PrepItemScreen_OnEnd
    adds r0, r4, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r5, r0, #0
    adds r0, r4, #0
    adds r0, #0x29
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r1, r0, #0
    adds r0, r5, #0
    adds r2, r4, #0
    bl func_08094948
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end StartPrepItemTradeScreen

    thumb_func_start func_0809288C
func_0809288C: @ 0x0809288C
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r1, r4, #0
    bl func_080958B0
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809288C

    thumb_func_start func_080928A4
func_080928A4: @ 0x080928A4
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r1, r4, #0
    bl func_0809746C
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080928A4

    thumb_func_start StartPrepArmory
StartPrepArmory: @ 0x080928BC
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r1, r4, #0
    bl func_08098F70
    pop {r4}
    pop {r0}
    bx r0
    func_end StartPrepArmory

    thumb_func_start func_080928D4
func_080928D4: @ 0x080928D4
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    bl GetUnitFromPrepList
    adds r1, r4, #0
    bl func_08098588
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080928D4

    thumb_func_start func_080928EC
func_080928EC: @ 0x080928EC
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    adds r4, r0, #0
    adds r6, r1, #0
    ldr r0, [sp, #0x20]
    lsls r2, r2, #0x10
    lsrs r7, r2, #0x10
    lsls r3, r3, #0x10
    lsrs r3, r3, #0x10
    mov r8, r3
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    mov sb, r0
    ldr r0, .L0809294C @ =0x08CC4448
    bl Proc_Find
    adds r5, r0, #0
    lsls r1, r4, #2
    adds r0, #0x40
    adds r0, r0, r1
    ldr r0, [r0]
    cmp r0, r6
    beq .L08092950
    cmp r0, #0
    beq .L0809292A
    adds r0, r4, #0
    bl EndFaceById
.L0809292A:
    cmp r6, #0
    beq .L0809296C
    adds r0, r6, #0
    bl GetUnitPortraitId
    adds r1, r0, #0
    lsls r2, r7, #0x10
    asrs r2, r2, #0x10
    mov r0, r8
    lsls r3, r0, #0x10
    asrs r3, r3, #0x10
    mov r0, sb
    str r0, [sp]
    adds r0, r4, #0
    bl StartBmFace
    b .L0809296C
    .align 2, 0
.L0809294C: .4byte 0x08CC4448
.L08092950:
    cmp r6, #0
    beq .L0809296C
    lsls r1, r7, #0x10
    asrs r1, r1, #0x10
    mov r0, r8
    lsls r2, r0, #0x10
    asrs r2, r2, #0x10
    adds r0, r4, #0
    bl func_08007CF0
    adds r0, r4, #0
    mov r1, sb
    bl SetFaceDispById
.L0809296C:
    lsls r1, r4, #2
    adds r0, r5, #0
    adds r0, #0x40
    adds r0, r0, r1
    str r6, [r0]
    lsls r1, r4, #1
    adds r0, r5, #0
    adds r0, #0x34
    adds r0, r0, r1
    strh r7, [r0]
    adds r0, r5, #0
    adds r0, #0x38
    adds r0, r0, r1
    mov r2, r8
    strh r2, [r0]
    adds r0, r5, #0
    adds r0, #0x3c
    adds r0, r0, r1
    mov r1, sb
    strh r1, [r0]
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080928EC

    thumb_func_start func_080929A4
func_080929A4: @ 0x080929A4
    push {lr}
    sub sp, #4
    movs r1, #0
    str r1, [sp]
    movs r2, #0
    movs r3, #0
    bl func_080928EC
    add sp, #4
    pop {r0}
    bx r0
    func_end func_080929A4

    thumb_func_start func_080929BC
func_080929BC: @ 0x080929BC
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080929CC @ =0x08CC4448
    bl Proc_StartBlocking
    pop {r1}
    bx r1
    .align 2, 0
.L080929CC: .4byte 0x08CC4448
    func_end func_080929BC

    thumb_func_start func_080929D0
func_080929D0: @ 0x080929D0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    adds r6, r0, #0
    adds r4, r1, #0
    mov r8, r2
    lsls r3, r3, #0x10
    lsrs r3, r3, #0x10
    str r3, [sp]
    adds r0, r4, #0
    movs r1, #0xc
    movs r2, #0x14
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #2
    ldr r1, [sp]
    ands r0, r1
    cmp r0, #0
    beq .L08092A02
    bl ClearIcons
.L08092A02:
    mov r0, r8
    cmp r0, #0
    beq .L08092AD2
    bl GetUnitItemCount
    str r0, [sp, #4]
    movs r1, #0
    mov sb, r1
    cmp sb, r0
    bge .L08092AD2
    adds r0, r4, #0
    adds r0, #0x18
    str r0, [sp, #8]
    adds r1, r4, #6
    str r1, [sp, #0xc]
    adds r4, #2
    mov sl, r4
.L08092A24:
    mov r1, sb
    lsls r0, r1, #1
    mov r1, r8
    adds r1, #0x1e
    adds r1, r1, r0
    ldrh r5, [r1]
    movs r0, #4
    ldr r1, [sp]
    ands r0, r1
    cmp r0, #0
    beq .L08092A44
    mov r0, r8
    adds r1, r5, #0
    bl func_0802803C
    b .L08092A4C
.L08092A44:
    mov r0, r8
    adds r1, r5, #0
    bl IsItemDisplayUsable
.L08092A4C:
    movs r7, #0
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08092A56
    movs r7, #1
.L08092A56:
    movs r0, #1
    ldr r1, [sp]
    ands r0, r1
    cmp r0, #0
    bne .L08092A84
    adds r0, r6, #0
    bl ClearText
    adds r0, r6, #0
    adds r1, r7, #0
    bl Text_SetColor
    adds r0, r6, #0
    movs r1, #0
    bl Text_SetCursor
    adds r0, r5, #0
    bl GetItemName
    adds r1, r0, #0
    adds r0, r6, #0
    bl Text_DrawString
.L08092A84:
    adds r0, r5, #0
    bl GetItemIconId
    adds r1, r0, #0
    mov r0, sl
    movs r2, #0x80
    lsls r2, r2, #7
    bl PutIcon
    adds r0, r6, #0
    ldr r1, [sp, #0xc]
    bl PutText
    movs r4, #1
    cmp r7, #0
    bne .L08092AA6
    movs r4, #2
.L08092AA6:
    adds r0, r5, #0
    bl GetItemUses
    adds r2, r0, #0
    ldr r0, [sp, #8]
    adds r1, r4, #0
    bl PutNumberOrBlank
    adds r6, #8
    ldr r0, [sp, #8]
    adds r0, #0x80
    str r0, [sp, #8]
    ldr r1, [sp, #0xc]
    adds r1, #0x80
    str r1, [sp, #0xc]
    movs r0, #0x80
    add sl, r0
    movs r1, #1
    add sb, r1
    ldr r0, [sp, #4]
    cmp sb, r0
    blt .L08092A24
.L08092AD2:
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080929D0

    thumb_func_start func_08092AE4
func_08092AE4: @ 0x08092AE4
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r0, #0x29
    ldrb r0, [r0]
    movs r1, #3
    bl __udivsi3
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x14
    adds r6, r4, #0
    bl PrepGetUnitAmount
    subs r0, #1
    movs r1, #3
    bl __divsi3
    lsls r0, r0, #4
    ldrh r2, [r5, #0x32]
    subs r1, r4, r2
    cmp r1, #0x20
    ble .L08092B1E
    cmp r4, r0
    bne .L08092B18
    adds r0, r4, #0
    subs r0, #0x30
    b .L08092B2E
.L08092B18:
    adds r0, r4, #0
    subs r0, #0x20
    b .L08092B2E
.L08092B1E:
    cmp r1, #0xf
    bgt .L08092B30
    cmp r4, #0
    bne .L08092B2A
    strh r4, [r5, #0x32]
    b .L08092B30
.L08092B2A:
    adds r0, r6, #0
    subs r0, #0x10
.L08092B2E:
    strh r0, [r5, #0x32]
.L08092B30:
    ldr r1, .L08092B68 @ =0x0000FFD8
    ldrh r2, [r5, #0x32]
    subs r2, #4
    movs r0, #0xff
    ands r2, r0
    movs r0, #2
    bl SetBgOffset
    ldrh r4, [r5, #0x32]
    bl PrepGetUnitAmount
    subs r0, #1
    movs r1, #3
    bl __divsi3
    adds r2, r0, #0
    adds r2, #1
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #6
    adds r1, r4, #0
    movs r3, #4
    bl UpdateMenuScrollBarConfig
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08092B68: .4byte 0x0000FFD8
    func_end func_08092AE4

    thumb_func_start func_08092B6C
func_08092B6C: @ 0x08092B6C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    adds r4, r2, #0
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x18
    mov sl, r1
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x18
    lsls r0, r1, #1
    add r0, sl
    str r0, [sp]
    movs r1, #0xf
    bl __modsi3
    lsls r0, r0, #3
    ldr r1, .L08092C2C @ =0x020129A8
    adds r6, r0, r1
    movs r0, #0
    mov r8, r0
    lsls r4, r4, #0x18
    asrs r4, r4, #0x18
    mov sb, r4
.L08092BA0:
    mov r1, sb
    cmp r1, #0
    bne .L08092BAC
    adds r0, r6, #0
    bl ClearText
.L08092BAC:
    ldr r4, [sp]
    add r4, r8
    bl PrepGetUnitAmount
    cmp r4, r0
    bge .L08092C08
    mov r0, r8
    movs r1, #3
    bl __modsi3
    lsls r7, r0, #3
    mov r0, sl
    lsls r5, r0, #1
    movs r0, #0x1f
    ands r5, r0
    mov r1, sb
    cmp r1, #0
    bne .L08092BF8
    adds r0, r4, #0
    bl GetUnitFromPrepList
    adds r4, r0, #0
    adds r0, r6, #0
    movs r1, #0
    bl Text_SetCursor
    adds r0, r6, #0
    movs r1, #0
    bl Text_SetColor
    ldr r0, [r4]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r6, #0
    bl Text_DrawString
.L08092BF8:
    lsls r1, r5, #5
    adds r1, r1, r7
    lsls r1, r1, #1
    ldr r0, .L08092C30 @ =gBg2Tm
    adds r1, r1, r0
    adds r0, r6, #0
    bl PutText
.L08092C08:
    adds r6, #8
    movs r0, #1
    add r8, r0
    mov r1, r8
    cmp r1, #2
    ble .L08092BA0
    movs r0, #4
    bl EnableBgSync
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08092C2C: .4byte 0x020129A8
.L08092C30: .4byte gBg2Tm
    func_end func_08092B6C

    thumb_func_start func_08092C34
func_08092C34: @ 0x08092C34
    cmp r0, #0x60
    bhi .L08092C40
    cmp r1, #0x1f
    ble .L08092C40
    movs r0, #1
    b .L08092C42
.L08092C40:
    movs r0, #0
.L08092C42:
    bx lr
    func_end func_08092C34

    thumb_func_start func_08092C44
func_08092C44: @ 0x08092C44
    push {r4, r5, r6, r7, lr}
    adds r7, r0, #0
    movs r6, #0
    b .L08092CA4
.L08092C4C:
    adds r0, r6, #0
    movs r1, #3
    bl __modsi3
    lsls r5, r0, #6
    adds r0, r6, #0
    movs r1, #3
    bl __divsi3
    lsls r0, r0, #4
    ldrh r1, [r7, #0x32]
    subs r4, r0, r1
    adds r0, r4, #0
    adds r0, #0x14
    cmp r0, #0x44
    bhi .L08092CA2
    adds r0, r7, #0
    adds r0, #0x31
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L08092C88
    adds r0, r5, #0
    adds r1, r4, #0
    bl func_08092C34
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L08092CA2
.L08092C88:
    adds r5, #0x18
    adds r4, #4
    movs r0, #0xff
    ands r4, r0
    adds r0, r6, #0
    bl GetUnitFromPrepList
    adds r3, r0, #0
    movs r0, #0
    adds r1, r5, #0
    adds r2, r4, #0
    bl func_080260B4
.L08092CA2:
    adds r6, #1
.L08092CA4:
    bl PrepGetUnitAmount
    cmp r6, r0
    blt .L08092C4C
    bl func_08025518
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08092C44

    thumb_func_start PrepItemDrawPopupBox
PrepItemDrawPopupBox: @ 0x08092CB8
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    str r0, [sp, #4]
    mov sl, r1
    str r2, [sp, #8]
    str r3, [sp, #0xc]
    cmp r2, #0
    bgt .L08092CD2
    b .L08092EB2
.L08092CD2:
    cmp r3, #0
    bgt .L08092CD8
    b .L08092EB2
.L08092CD8:
    ldr r5, .L08092EC4 @ =0x08B905B0
    ldr r0, [sp, #0x3c]
    str r0, [sp]
    movs r0, #4
    ldr r1, [sp, #4]
    mov r2, sl
    adds r3, r5, #0
    bl PutSpriteExt
    ldr r1, [sp, #8]
    lsls r1, r1, #3
    mov sb, r1
    ldr r4, [sp, #4]
    add r4, sb
    movs r2, #0x80
    lsls r2, r2, #5
    adds r1, r4, r2
    ldr r3, [sp, #0x3c]
    str r3, [sp]
    movs r0, #4
    mov r2, sl
    adds r3, r5, #0
    bl PutSpriteExt
    movs r0, #0xc0
    lsls r0, r0, #6
    adds r4, r4, r0
    ldr r1, [sp, #0xc]
    lsls r1, r1, #3
    mov r8, r1
    mov r6, sl
    add r6, r8
    ldr r2, [sp, #0x3c]
    str r2, [sp]
    movs r0, #4
    adds r1, r4, #0
    adds r2, r6, #0
    adds r3, r5, #0
    bl PutSpriteExt
    ldr r3, [sp, #4]
    movs r0, #0x80
    lsls r0, r0, #6
    adds r1, r3, r0
    ldr r2, [sp, #0x3c]
    str r2, [sp]
    movs r0, #4
    adds r2, r6, #0
    adds r3, r5, #0
    bl PutSpriteExt
    movs r5, #1
    mov r3, sb
    str r3, [sp, #0x18]
    mov sb, r8
    ldr r0, [sp, #8]
    subs r0, #1
    str r0, [sp, #0x10]
    cmp r5, r0
    bge .L08092D8C
    ldr r1, .L08092EC8 @ =0x08B905E8
    mov r8, r1
    ldr r7, [sp, #0x3c]
    adds r7, #1
    ldr r2, [sp, #4]
    ldr r3, .L08092ECC @ =0x00002008
    adds r6, r2, r3
    adds r4, r2, #0
    adds r4, #8
.L08092D62:
    str r7, [sp]
    movs r0, #4
    adds r1, r4, #0
    mov r2, sl
    mov r3, r8
    bl PutSpriteExt
    str r7, [sp]
    movs r0, #4
    adds r1, r6, #0
    mov r2, sl
    add r2, sb
    mov r3, r8
    bl PutSpriteExt
    adds r6, #0x10
    adds r4, #0x10
    adds r5, #2
    ldr r0, [sp, #0x10]
    cmp r5, r0
    blt .L08092D62
.L08092D8C:
    ldr r1, [sp, #8]
    cmp r5, r1
    bge .L08092DD4
    ldr r2, .L08092EC4 @ =0x08B905B0
    mov r8, r2
    ldr r7, [sp, #0x3c]
    adds r7, #1
    lsls r1, r5, #3
    movs r3, #0x80
    lsls r3, r3, #6
    adds r0, r1, r3
    ldr r2, [sp, #4]
    adds r6, r0, r2
    adds r4, r1, r2
    ldr r3, [sp, #8]
    subs r5, r3, r5
.L08092DAC:
    str r7, [sp]
    movs r0, #4
    adds r1, r4, #0
    mov r2, sl
    mov r3, r8
    bl PutSpriteExt
    str r7, [sp]
    movs r0, #4
    adds r1, r6, #0
    mov r2, sl
    add r2, sb
    mov r3, r8
    bl PutSpriteExt
    adds r6, #8
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bne .L08092DAC
.L08092DD4:
    ldr r0, [sp, #0xc]
    cmp r0, #1
    ble .L08092E18
    ldr r7, .L08092EC4 @ =0x08B905B0
    ldr r5, [sp, #0x3c]
    adds r5, #3
    mov r4, sl
    adds r4, #8
    ldr r1, [sp, #4]
    ldr r2, [sp, #0x18]
    adds r1, r1, r2
    mov r8, r1
    adds r6, r0, #0
    subs r6, #1
.L08092DF0:
    str r5, [sp]
    movs r0, #4
    ldr r1, [sp, #4]
    adds r2, r4, #0
    adds r3, r7, #0
    bl PutSpriteExt
    str r5, [sp]
    movs r0, #4
    movs r1, #0x80
    lsls r1, r1, #5
    add r1, r8
    adds r2, r4, #0
    adds r3, r7, #0
    bl PutSpriteExt
    adds r4, #8
    subs r6, #1
    cmp r6, #0
    bne .L08092DF0
.L08092E18:
    movs r6, #1
    ldr r3, [sp, #0xc]
    cmp r6, r3
    bge .L08092EB2
    ldr r0, [sp, #8]
    subs r0, #3
    mov sb, r0
    ldr r1, [sp, #0x3c]
    adds r1, #4
    mov r8, r1
.L08092E2C:
    movs r5, #1
    adds r2, r6, #1
    str r2, [sp, #0x14]
    cmp r5, sb
    bge .L08092E56
    ldr r4, [sp, #4]
    adds r4, #8
    lsls r7, r6, #3
.L08092E3C:
    mov r3, r8
    str r3, [sp]
    movs r0, #4
    adds r1, r4, #0
    mov r3, sl
    adds r2, r3, r7
    ldr r3, .L08092ED0 @ =0x08B90608
    bl PutSpriteExt
    adds r4, #0x20
    adds r5, #4
    cmp r5, sb
    blt .L08092E3C
.L08092E56:
    ldr r0, [sp, #0x10]
    cmp r5, r0
    bge .L08092E80
    lsls r0, r5, #3
    ldr r1, [sp, #4]
    adds r4, r0, r1
    lsls r7, r6, #3
.L08092E64:
    mov r2, r8
    str r2, [sp]
    movs r0, #4
    adds r1, r4, #0
    mov r3, sl
    adds r2, r3, r7
    ldr r3, .L08092EC8 @ =0x08B905E8
    bl PutSpriteExt
    adds r4, #0x10
    adds r5, #2
    ldr r0, [sp, #0x10]
    cmp r5, r0
    blt .L08092E64
.L08092E80:
    ldr r1, [sp, #8]
    cmp r5, r1
    bge .L08092EAA
    lsls r0, r5, #3
    ldr r2, [sp, #4]
    adds r4, r0, r2
    lsls r6, r6, #3
    subs r5, r1, r5
.L08092E90:
    mov r3, r8
    str r3, [sp]
    movs r0, #4
    adds r1, r4, #0
    mov r3, sl
    adds r2, r3, r6
    ldr r3, .L08092EC4 @ =0x08B905B0
    bl PutSpriteExt
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bne .L08092E90
.L08092EAA:
    ldr r6, [sp, #0x14]
    ldr r0, [sp, #0xc]
    cmp r6, r0
    blt .L08092E2C
.L08092EB2:
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08092EC4: .4byte 0x08B905B0
.L08092EC8: .4byte 0x08B905E8
.L08092ECC: .4byte 0x00002008
.L08092ED0: .4byte 0x08B90608
    func_end PrepItemDrawPopupBox

    thumb_func_start func_08092ED4
func_08092ED4: @ 0x08092ED4
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x18
    ldrh r0, [r5, #0x32]
    lsrs r4, r0, #4
    adds r0, r4, #4
    cmp r4, r0
    bge .L08092F00
    lsls r6, r1, #0x18
.L08092EE8:
    lsls r1, r4, #0x18
    lsrs r1, r1, #0x18
    adds r0, r5, #0
    asrs r2, r6, #0x18
    bl func_08092B6C
    adds r4, #1
    ldrh r1, [r5, #0x32]
    lsrs r0, r1, #4
    adds r0, #4
    cmp r4, r0
    blt .L08092EE8
.L08092F00:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_08092ED4

    thumb_func_start func_08092F08
func_08092F08: @ 0x08092F08
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    bl GetUnitItemCount
    adds r7, r0, #0
    bl func_08090C48
    lsls r0, r0, #0x18
    lsrs r6, r0, #0x18
    movs r4, #0
    cmp r4, r7
    bge .L08092F3E
    cmp r6, #0x63
    bgt .L08092F3E
.L08092F24:
    ldrh r0, [r5, #0x1e]
    bl func_0802E790
    adds r0, r5, #0
    movs r1, #0
    bl UnitRemoveItem
    adds r4, #1
    cmp r4, r7
    bge .L08092F3E
    adds r0, r4, r6
    cmp r0, #0x63
    ble .L08092F24
.L08092F3E:
    cmp r4, #0
    bgt .L08092F46
    movs r0, #0
    b .L08092F48
.L08092F46:
    movs r0, #1
.L08092F48:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_08092F08
