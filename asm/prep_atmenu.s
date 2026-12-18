    .include "asm_prelude.inc"

    thumb_func_start AtMenu_UpdateDesc
AtMenu_UpdateDesc: @ 0x0808E980
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    bl GetActivePrepMenuItemIndex
    adds r6, r0, #0
    adds r4, r5, #0
    adds r4, #0x35
    ldrb r0, [r4]
    cmp r0, r6
    beq .L0808E9A0
    bl GetPrepMainMenuInfoxMsg
    adds r1, r5, #0
    bl StartPrepMenuDescHandler
    strb r6, [r4]
.L0808E9A0:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end AtMenu_UpdateDesc

    thumb_func_start func_0808E9A8
func_0808E9A8: @ 0x0808E9A8
    push {r4, r5, r6, r7, lr}
    sub sp, #8
    adds r7, r0, #0
    ldr r5, .L0808EA20 @ =0x02010694
    adds r0, #0x2f
    ldrb r0, [r0]
    bl GetPrepOptionCount
    adds r3, r0, #0
    lsls r3, r3, #1
    adds r3, #2
    movs r0, #1
    str r0, [sp]
    movs r0, #5
    movs r1, #6
    movs r2, #9
    bl DrawUiFrame2
    movs r4, #0
    movs r6, #0xe0
    lsls r6, r6, #1
.L0808E9D2:
    adds r0, r7, #0
    adds r0, #0x2f
    ldrb r0, [r0]
    asrs r0, r4
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L0808EA0A
    adds r0, r5, #0
    bl ClearText
    ldr r1, .L0808EA24 @ =0x08CC50A0
    lsls r0, r4, #2
    adds r0, r0, r1
    ldr r0, [r0]
    bl DecodeMsg
    ldr r1, .L0808EA28 @ =0x02022C6C
    adds r1, r6, r1
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    adds r0, r5, #0
    movs r3, #0
    bl PutDrawText
    adds r5, #8
    adds r6, #0x80
.L0808EA0A:
    adds r4, #1
    cmp r4, #3
    ble .L0808E9D2
    movs r0, #3
    bl EnableBgSync
    add sp, #8
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808EA20: .4byte 0x02010694
.L0808EA24: .4byte 0x08CC50A0
.L0808EA28: .4byte 0x02022C6C
    func_end func_0808E9A8

    thumb_func_start func_0808EA2C
func_0808EA2C: @ 0x0808EA2C
    push {lr}
    ldr r0, .L0808EA50 @ =0x02022DEA
    movs r1, #8
    movs r2, #9
    movs r3, #0
    bl TmFillRect_thm
    ldr r0, .L0808EA54 @ =0x020235EA
    movs r1, #8
    movs r2, #9
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #3
    bl EnableBgSync
    pop {r0}
    bx r0
    .align 2, 0
.L0808EA50: .4byte 0x02022DEA
.L0808EA54: .4byte 0x020235EA
    func_end func_0808EA2C

    thumb_func_start AtMenu_SetupCtrlUI
AtMenu_SetupCtrlUI: @ 0x0808EA58
    push {r4, lr}
    adds r4, r0, #0
    bl ShowPrepScreenMenuFrozenHand
    adds r0, r4, #0
    bl func_0808E9A8
    adds r4, #0x2e
    ldrb r4, [r4]
    lsls r1, r4, #4
    adds r1, #0x38
    movs r3, #0x80
    lsls r3, r3, #3
    movs r0, #0x2c
    movs r2, #7
    bl ShowSysHandCursor
    pop {r4}
    pop {r0}
    bx r0
    func_end AtMenu_SetupCtrlUI

    thumb_func_start AtMenu_CtrlLoop
AtMenu_CtrlLoop: @ 0x0808EA80
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x14
    adds r6, r0, #0
    add r1, sp, #4
    ldr r0, .L0808EAD4 @ =0x0840F384
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldr r0, [r0]
    str r0, [r1]
    adds r5, r6, #0
    adds r5, #0x2e
    ldrb r0, [r5]
    mov sb, r0
    movs r1, #0x2c
    mov sl, r1
    lsls r0, r0, #4
    adds r7, r0, #0
    adds r7, #0x38
    adds r4, r6, #0
    adds r4, #0x34
    ldrb r2, [r4]
    mov r8, r2
    cmp r2, #0
    beq .L0808EADC
    ldr r0, .L0808EAD8 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0808EBB4
    bl CloseHelpBox
    movs r0, #0
    strb r0, [r4]
    b .L0808EC76
    .align 2, 0
.L0808EAD4: .4byte 0x0840F384
.L0808EAD8: .4byte gpKeySt
.L0808EADC:
    ldr r0, .L0808EB30 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L0808EB3C
    ldr r0, .L0808EB34 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808EAFC
    ldr r0, .L0808EB38 @ =0x0000038A
    bl m4aSongNumStart
.L0808EAFC:
    ldrb r0, [r5]
    adds r1, r6, #0
    adds r1, #0x2f
    ldrb r1, [r1]
    bl PrepOptionCountToRealIndexByMask
    cmp r0, #3
    bne .L0808EB1E
    movs r2, #0x80
    lsls r2, r2, #1
    mov r3, r8
    str r3, [sp]
    movs r0, #0x5e
    adds r1, r2, #0
    movs r3, #0x20
    bl CallSomeSoundMaybe
.L0808EB1E:
    adds r1, r6, #0
    adds r1, #0x33
    movs r0, #4
    strb r0, [r1]
    adds r0, r6, #0
    movs r1, #8
    bl Proc_Goto
    b .L0808EC76
    .align 2, 0
.L0808EB30: .4byte gpKeySt
.L0808EB34: .4byte gPlaySt
.L0808EB38: .4byte 0x0000038A
.L0808EB3C:
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L0808EB68
    movs r0, #1
    strb r0, [r4]
    ldrb r0, [r5]
    adds r1, r6, #0
    adds r1, #0x2f
    ldrb r1, [r1]
    bl PrepOptionCountToRealIndexByMask
    lsls r0, r0, #2
    add r0, sp
    adds r0, #4
    ldr r2, [r0]
    movs r0, #0x2c
    adds r1, r7, #0
    bl StartHelpBox
    b .L0808EC76
.L0808EB68:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L0808EBB4
    adds r0, r6, #0
    bl func_0808EA2C
    ldr r0, .L0808EBA4 @ =0x02023578
    ldr r1, .L0808EBA8 @ =0x084050D8
    movs r2, #0xcf
    lsls r2, r2, #6
    bl TmApplyCompressedTsa
    movs r0, #1
    movs r1, #4
    bl DrawPrepScreenMenuFrameAt
    ldr r0, .L0808EBAC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808EB9C
    ldr r0, .L0808EBB0 @ =0x0000038B
    bl m4aSongNumStart
.L0808EB9C:
    adds r0, r6, #0
    bl Proc_Break
    b .L0808EC76
    .align 2, 0
.L0808EBA4: .4byte 0x02023578
.L0808EBA8: .4byte 0x084050D8
.L0808EBAC: .4byte gPlaySt
.L0808EBB0: .4byte 0x0000038B
.L0808EBB4:
    ldr r0, .L0808EC10 @ =gpKeySt
    ldr r1, [r0]
    movs r2, #0x40
    adds r0, r2, #0
    ldrh r4, [r1, #6]
    ands r0, r4
    adds r5, r6, #0
    adds r5, #0x2e
    cmp r0, #0
    beq .L0808EBE6
    ldrb r0, [r5]
    cmp r0, #0
    bne .L0808EBE2
    adds r0, r2, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0808EBE6
    adds r0, r6, #0
    adds r0, #0x2f
    ldrb r0, [r0]
    bl GetPrepOptionCount
.L0808EBE2:
    subs r0, #1
    strb r0, [r5]
.L0808EBE6:
    ldr r7, .L0808EC10 @ =gpKeySt
    ldr r1, [r7]
    movs r0, #0x80
    mov r8, r0
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L0808EC24
    ldrb r4, [r5]
    adds r0, r6, #0
    adds r0, #0x2f
    ldrb r0, [r0]
    bl GetPrepOptionCount
    subs r0, #1
    cmp r4, r0
    bge .L0808EC14
    ldrb r0, [r5]
    adds r0, #1
    b .L0808EC22
    .align 2, 0
.L0808EC10: .4byte gpKeySt
.L0808EC14:
    ldr r1, [r7]
    mov r0, r8
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0808EC24
    movs r0, #0
.L0808EC22:
    strb r0, [r5]
.L0808EC24:
    ldrb r2, [r5]
    cmp sb, r2
    beq .L0808EC76
    lsls r0, r2, #4
    adds r7, r0, #0
    adds r7, #0x38
    adds r0, r6, #0
    adds r0, #0x34
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0808EC56
    adds r0, r6, #0
    adds r0, #0x2f
    ldrb r1, [r0]
    adds r0, r2, #0
    bl PrepOptionCountToRealIndexByMask
    lsls r0, r0, #2
    add r0, sp
    adds r0, #4
    ldr r2, [r0]
    mov r0, sl
    adds r1, r7, #0
    bl StartHelpBox
.L0808EC56:
    movs r3, #0x80
    lsls r3, r3, #3
    mov r0, sl
    adds r1, r7, #0
    movs r2, #7
    bl ShowSysHandCursor
    ldr r0, .L0808EC88 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808EC76
    ldr r0, .L0808EC8C @ =0x00000386
    bl m4aSongNumStart
.L0808EC76:
    add sp, #0x14
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808EC88: .4byte gPlaySt
.L0808EC8C: .4byte 0x00000386
    func_end AtMenu_CtrlLoop

    thumb_func_start AtMenuSetUnitStateAndEndFlag
AtMenuSetUnitStateAndEndFlag: @ 0x0808EC90
    push {r4, r5, lr}
    adds r5, r0, #0
    movs r4, #1
.L0808EC96:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L0808ECB0
    ldr r0, [r2]
    cmp r0, #0
    beq .L0808ECB0
    ldr r0, [r2, #0xc]
    ldr r1, .L0808ECC4 @ =0xFDFFFFFF
    ands r0, r1
    str r0, [r2, #0xc]
.L0808ECB0:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0808EC96
    adds r1, r5, #0
    adds r1, #0x36
    movs r0, #1
    strb r0, [r1]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0808ECC4: .4byte 0xFDFFFFFF
    func_end AtMenuSetUnitStateAndEndFlag

    thumb_func_start AtMenu_ResetScreenEffect
AtMenu_ResetScreenEffect: @ 0x0808ECC8
    push {r4, lr}
    adds r4, r0, #0
    bl EndAllProcChildren
    bl EndMuralBackground_
    bl EndPrepSpecialCharEffect
    movs r0, #0
    bl InitBgs
    ldr r3, .L0808ED2C @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0xc0
    ldrb r1, [r2]
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r1, r3, #0
    adds r1, #0x46
    movs r0, #0x10
    strb r0, [r1]
    ldr r0, .L0808ED30 @ =0x0000FFE0
    ldrh r1, [r3, #0x3c]
    ands r0, r1
    movs r1, #0x1f
    orrs r0, r1
    strh r0, [r3, #0x3c]
    movs r0, #0x20
    ldrb r1, [r2]
    orrs r0, r1
    strb r0, [r2]
    adds r0, r4, #0
    adds r0, #0x36
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0808ED24
    adds r0, r4, #0
    bl func_0807CC38
.L0808ED24:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0808ED2C: .4byte gDispIo
.L0808ED30: .4byte 0x0000FFE0
    func_end AtMenu_ResetScreenEffect

    thumb_func_start AtMenu_ResetBmUiEffect
AtMenu_ResetBmUiEffect: @ 0x0808ED34
    push {r4, lr}
    adds r4, r0, #0
    bl ReorderPlayerUnitsBasedOnDeployment
    adds r4, #0x36
    ldrb r0, [r4]
    cmp r0, #0
    beq .L0808ED4A
    bl func_080311E0
    b .L0808ED58
.L0808ED4A:
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0808ED58
    bl func_0803DA24
.L0808ED58:
    bl func_0800F164
    bl ResetUnitSprites
    bl RefreshEntityMaps
    bl RefreshUnitSprites
    pop {r4}
    pop {r0}
    bx r0
    func_end AtMenu_ResetBmUiEffect

    thumb_func_start AtMenu_StartSubmenu
AtMenu_StartSubmenu: @ 0x0808ED70
    push {r4, lr}
    adds r4, r0, #0
    bl StartPrepAtSubMenuUI
    adds r0, r4, #0
    adds r0, #0x33
    ldrb r0, [r0]
    subs r0, #1
    cmp r0, #4
    bhi .L0808EDF8
    lsls r0, r0, #2
    ldr r1, .L0808ED90 @ =.L0808ED94
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L0808ED90: .4byte .L0808ED94
.L0808ED94: @ jump table
    .4byte .L0808EDB8 @ case 0
    .4byte .L0808EDB0 @ case 1
    .4byte .L0808EDE0 @ case 2
    .4byte .L0808EDC8 @ case 3
    .4byte .L0808EDA8 @ case 4
.L0808EDA8:
    adds r0, r4, #0
    bl func_080871C8
    b .L0808EDF8
.L0808EDB0:
    adds r0, r4, #0
    bl func_080929BC
    b .L0808EDF8
.L0808EDB8:
    ldr r0, .L0808EDC4 @ =0x08CC4854
    adds r1, r4, #0
    bl Proc_StartBlocking
    b .L0808EDF8
    .align 2, 0
.L0808EDC4: .4byte 0x08CC4854
.L0808EDC8:
    adds r0, r4, #0
    adds r0, #0x2e
    ldrb r0, [r0]
    adds r1, r4, #0
    adds r1, #0x2f
    ldrb r1, [r1]
    bl PrepOptionCountToRealIndexByMask
    adds r1, r4, #0
    bl func_080991DC
    b .L0808EDF8
.L0808EDE0:
    movs r0, #0x80
    lsls r0, r0, #1
    movs r1, #0x80
    movs r2, #0x20
    movs r3, #0
    bl StartBgmVolumeChange
    bl func_0800F164
    adds r0, r4, #0
    bl func_080A4E0C
.L0808EDF8:
    adds r0, r4, #0
    bl Proc_Break
    pop {r4}
    pop {r0}
    bx r0
    func_end AtMenu_StartSubmenu

    thumb_func_start AtMenu_OnSubmenuEnd
AtMenu_OnSubmenuEnd: @ 0x0808EE04
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r4, #0
    adds r5, #0x33
    ldrb r0, [r5]
    cmp r0, #3
    bne .L0808EE20
    movs r1, #0x80
    lsls r1, r1, #1
    movs r0, #0x80
    movs r2, #0x20
    movs r3, #0
    bl StartBgmVolumeChange
.L0808EE20:
    ldrb r0, [r5]
    subs r0, #1
    cmp r0, #4
    bhi .L0808EE68
    lsls r0, r0, #2
    ldr r1, .L0808EE34 @ =.L0808EE38
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L0808EE34: .4byte .L0808EE38
.L0808EE38: @ jump table
    .4byte .L0808EE60 @ case 0
    .4byte .L0808EE60 @ case 1
    .4byte .L0808EE56 @ case 2
    .4byte .L0808EE4C @ case 3
    .4byte .L0808EE60 @ case 4
.L0808EE4C:
    adds r0, r4, #0
    movs r1, #0xd
    bl Proc_Goto
    b .L0808EE68
.L0808EE56:
    adds r0, r4, #0
    movs r1, #7
    bl Proc_Goto
    b .L0808EE68
.L0808EE60:
    adds r0, r4, #0
    movs r1, #9
    bl Proc_Goto
.L0808EE68:
    adds r1, r4, #0
    adds r1, #0x33
    movs r0, #0
    strb r0, [r1]
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end AtMenu_OnSubmenuEnd

    thumb_func_start func_0808EE78
func_0808EE78: @ 0x0808EE78
    ldr r2, .L0808EE94 @ =gDispIo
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
.L0808EE94: .4byte gDispIo
    func_end func_0808EE78

    thumb_func_start AtMenu_LockGame
AtMenu_LockGame: @ 0x0808EE98
    push {lr}
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0808EEAC
    bl LockGame
    bl LockBmDisplay
.L0808EEAC:
    pop {r0}
    bx r0
    func_end AtMenu_LockGame

    thumb_func_start AtMenu_UnlockGame
AtMenu_UnlockGame: @ 0x0808EEB0
    push {lr}
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0808EEC4
    bl UnlockBmDisplay
    bl UnlockGame
.L0808EEC4:
    pop {r0}
    bx r0
    func_end AtMenu_UnlockGame

    thumb_func_start func_0808EEC8
func_0808EEC8: @ 0x0808EEC8
    push {lr}
    ldr r0, .L0808EED8 @ =0x08CC3BDC
    movs r1, #3
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L0808EED8: .4byte 0x08CC3BDC
    func_end func_0808EEC8

    thumb_func_start func_0808EEDC
func_0808EEDC: @ 0x0808EEDC
    push {lr}
    ldr r0, .L0808EEF4 @ =0x08CC3BDC
    movs r1, #3
    bl Proc_Start
    bl RemoveSomeUnitItems
    bl ResetSioPidPool
    pop {r0}
    bx r0
    .align 2, 0
.L0808EEF4: .4byte 0x08CC3BDC
    func_end func_0808EEDC

    thumb_func_start func_0808EEF8
func_0808EEF8: @ 0x0808EEF8
    push {r4, lr}
    cmp r0, #0
    beq .L0808EF04
    cmp r0, #1
    beq .L0808EF34
    b .L0808EF86
.L0808EF04:
    movs r4, #1
.L0808EF06:
    adds r0, r4, #0
    bl GetUnit
    cmp r0, #0
    beq .L0808EF28
    ldr r1, [r0]
    cmp r1, #0
    beq .L0808EF28
    ldr r0, [r0, #4]
    ldr r1, [r1, #0x28]
    ldr r0, [r0, #0x28]
    orrs r1, r0
    movs r0, #0x80
    lsls r0, r0, #2
    ands r1, r0
    cmp r1, #0
    bne .L0808EF30
.L0808EF28:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0808EF06
    b .L0808EF86
.L0808EF30:
    movs r0, #1
    b .L0808EF88
.L0808EF34:
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0808EF86
    ldr r4, .L0808EF90 @ =gPlaySt
    movs r0, #0xe
    ldrsb r0, [r4, r0]
    bl GetChapterInfo
    movs r1, #0
    ldrb r4, [r4, #0x1b]
    cmp r4, #3
    bne .L0808EF52
    movs r1, #1
.L0808EF52:
    adds r0, #0x86
    adds r0, r0, r1
    ldrb r0, [r0]
    cmp r0, #0xff
    beq .L0808EF86
    movs r4, #1
.L0808EF5E:
    adds r0, r4, #0
    bl GetUnit
    cmp r0, #0
    beq .L0808EF80
    ldr r1, [r0]
    cmp r1, #0
    beq .L0808EF80
    ldr r0, [r0, #4]
    ldr r1, [r1, #0x28]
    ldr r0, [r0, #0x28]
    orrs r1, r0
    movs r0, #0x80
    lsls r0, r0, #2
    ands r1, r0
    cmp r1, #0
    bne .L0808EF30
.L0808EF80:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0808EF5E
.L0808EF86:
    movs r0, #0
.L0808EF88:
    pop {r4}
    pop {r1}
    bx r1
    .align 2, 0
.L0808EF90: .4byte gPlaySt
    func_end func_0808EEF8

    thumb_func_start func_0808EF94
func_0808EF94: @ 0x0808EF94
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r7, r0, #0
    ldr r2, [r7, #0x5c]
    movs r3, #0x8f
    lsls r3, r3, #6
    movs r0, #0x70
    movs r1, #4
    bl func_0808F808
    movs r6, #0x8d
    lsls r6, r6, #7
    movs r5, #0x80
    movs r4, #2
.L0808EFB0:
    str r6, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x14
    ldr r3, .L0808EFF4 @ =0x08B905F8
    bl PutSpriteExt
    adds r6, #4
    adds r5, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L0808EFB0
    adds r2, r7, #0
    adds r2, #0x64
    ldrh r0, [r2]
    cmp r0, #1
    bne .L0808EFEC
    ldr r0, .L0808EFF8 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #8
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0808EFEC
    movs r0, #0
    strh r0, [r2]
    adds r0, r7, #0
    movs r1, #0x64
    bl Proc_Goto
.L0808EFEC:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808EFF4: .4byte 0x08B905F8
.L0808EFF8: .4byte gpKeySt
    func_end func_0808EF94

    thumb_func_start func_0808EFFC
func_0808EFFC: @ 0x0808EFFC
    push {r4, lr}
    movs r4, #1
.L0808F000:
    adds r0, r4, #0
    bl GetUnit
    cmp r0, #0
    beq .L0808F024
    ldr r1, [r0]
    cmp r1, #0
    beq .L0808F024
    ldrb r1, [r1, #4]
    cmp r1, #0x23
    bne .L0808F024
    ldr r0, [r0, #0xc]
    movs r1, #4
    ands r0, r1
    cmp r0, #0
    bne .L0808F02A
    movs r0, #1
    b .L0808F02C
.L0808F024:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0808F000
.L0808F02A:
    movs r0, #0
.L0808F02C:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0808EFFC

    thumb_func_start func_0808F034
func_0808F034: @ 0x0808F034
    push {r4, lr}
    ldr r4, .L0808F098 @ =gPlaySt
    movs r0, #0x80
    ldrb r1, [r4, #0x14]
    ands r0, r1
    cmp r0, #0
    bne .L0808F09C
    bl CheckInLinkArena
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0808F09C
    movs r0, #0xe
    ldrsb r0, [r4, r0]
    bl GetChapterInfo
    ldrb r0, [r0, #0xd]
    cmp r0, #0
    beq .L0808F09C
    movs r0, #0xe
    ldrsb r0, [r4, r0]
    bl GetChapterInfo
    movs r1, #0
    ldrb r4, [r4, #0x1b]
    cmp r4, #3
    bne .L0808F06C
    movs r1, #1
.L0808F06C:
    adds r0, #0x86
    adds r0, r0, r1
    ldrb r0, [r0]
    cmp r0, #0xff
    beq .L0808F09C
    movs r0, #0x28
    bl GetUnitFromCharId
    cmp r0, #0
    beq .L0808F09C
    ldrb r1, [r0, #8]
    cmp r1, #0x14
    bne .L0808F09C
    ldr r0, [r0, #4]
    ldrb r0, [r0, #4]
    cmp r0, #0x44
    bne .L0808F09C
    movs r0, #0x90
    bl ClearFlag
    movs r0, #1
    b .L0808F09E
    .align 2, 0
.L0808F098: .4byte gPlaySt
.L0808F09C:
    movs r0, #0
.L0808F09E:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0808F034

    thumb_func_start AtUnkMenu_Reinitialize
AtUnkMenu_Reinitialize: @ 0x0808F0A4
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #8
    adds r6, r0, #0
    movs r5, #0
    str r5, [r6, #0x58]
    ldr r4, .L0808F0C8 @ =gPlaySt
    movs r0, #0xe
    ldrsb r0, [r4, r0]
    cmp r0, #0x11
    beq .L0808F0E0
    cmp r0, #0x11
    bgt .L0808F0CC
    cmp r0, #9
    beq .L0808F0D2
    b .L0808F12C
    .align 2, 0
.L0808F0C8: .4byte gPlaySt
.L0808F0CC:
    cmp r0, #0x14
    beq .L0808F118
    b .L0808F12C
.L0808F0D2:
    bl func_0808EFFC
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0808F12C
    movs r0, #8
    b .L0808F12A
.L0808F0E0:
    movs r0, #0x6a
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0808F106
    ldr r1, [r6, #0x58]
    movs r0, #4
    orrs r1, r0
    str r1, [r6, #0x58]
    movs r0, #0x40
    ldrb r4, [r4, #0x14]
    ands r0, r4
    cmp r0, #0
    bne .L0808F12C
    movs r0, #1
    orrs r1, r0
    str r1, [r6, #0x58]
    b .L0808F12C
.L0808F106:
    movs r0, #0x40
    ldrb r4, [r4, #0x14]
    ands r0, r4
    cmp r0, #0
    bne .L0808F12C
    ldr r0, [r6, #0x58]
    movs r1, #2
    orrs r0, r1
    b .L0808F12A
.L0808F118:
    movs r0, #0x6a
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0808F128
    str r5, [r6, #0x58]
    b .L0808F12C
.L0808F128:
    movs r0, #4
.L0808F12A:
    str r0, [r6, #0x58]
.L0808F12C:
    bl func_0808F034
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0808F13A
    movs r0, #0x10
    str r0, [r6, #0x58]
.L0808F13A:
    ldr r0, [r6, #0x58]
    cmp r0, #0
    bne .L0808F14A
    adds r0, r6, #0
    movs r1, #0xc8
    bl Proc_Goto
    b .L0808F35C
.L0808F14A:
    movs r0, #0
    bl InitBgs
    bl InitFaces
    bl ResetText
    bl UnpackUiWindowFrameGraphics
    bl ApplySystemObjectsGraphics
    ldr r3, .L0808F2F4 @ =gDispIo
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r3, #0xc]
    ands r0, r2
    strb r0, [r3, #0xc]
    adds r0, r1, #0
    ldrb r2, [r3, #0x10]
    ands r0, r2
    movs r2, #2
    orrs r0, r2
    strb r0, [r3, #0x10]
    ldrb r0, [r3, #0x14]
    ands r1, r0
    movs r0, #1
    orrs r1, r0
    strb r1, [r3, #0x14]
    movs r0, #3
    ldrb r1, [r3, #0x18]
    orrs r0, r1
    strb r0, [r3, #0x18]
    ldr r4, .L0808F2F8 @ =gPlaySt
    movs r0, #0xe
    ldrsb r0, [r4, r0]
    bl GetChapterInfo
    movs r1, #0
    ldrb r4, [r4, #0x1b]
    cmp r4, #3
    bne .L0808F1A0
    movs r1, #1
.L0808F1A0:
    adds r0, #0x84
    adds r0, r0, r1
    ldrb r0, [r0]
    str r0, [r6, #0x5c]
    movs r0, #0
    str r0, [sp]
    movs r0, #1
    movs r1, #4
    movs r2, #0xa
    movs r3, #0xc
    bl DrawUiFrame2
    ldr r0, .L0808F2FC @ =0x0000113D
    bl DecodeMsg
    ldr r5, .L0808F300 @ =0x02023DA6
    movs r4, #8
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    adds r1, r5, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    ldr r0, .L0808F304 @ =0x0000113E
    bl DecodeMsg
    adds r1, r5, #0
    adds r1, #0x80
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    ldr r0, .L0808F308 @ =0x00001146
    bl DecodeMsg
    movs r2, #0x80
    lsls r2, r2, #1
    adds r1, r5, r2
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    ldr r0, .L0808F30C @ =0x00001141
    bl DecodeMsg
    movs r2, #0xc0
    lsls r2, r2, #1
    adds r1, r5, r2
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    movs r0, #0x8a
    lsls r0, r0, #5
    bl DecodeMsg
    movs r2, #0x80
    lsls r2, r2, #2
    adds r1, r5, r2
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    ldr r0, .L0808F310 @ =0x08404BBC
    movs r1, #0xf0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L0808F314 @ =0x08404BDC
    ldr r1, .L0808F318 @ =0x06005800
    bl Decompress
    ldr r0, .L0808F31C @ =0x02023578
    ldr r1, .L0808F320 @ =0x084050D8
    ldr r2, .L0808F324 @ =0x0000F2C0
    bl TmApplyCompressedTsa
    adds r7, r6, #0
    adds r7, #0x4c
    movs r0, #0x64
    adds r0, r0, r6
    mov r8, r0
    ldr r5, .L0808F328 @ =0x020106B4
    movs r4, #4
.L0808F266:
    adds r0, r5, #0
    movs r1, #0xe
    bl InitText
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L0808F266
    ldr r0, .L0808F32C @ =0x08405EC4
    ldr r1, .L0808F330 @ =0x06011000
    bl Decompress
    ldr r0, .L0808F334 @ =0x0840624C
    movs r1, #0xf0
    lsls r1, r1, #2
    movs r2, #0x40
    bl ApplyPaletteExt
    movs r0, #2
    bl EnableBgSync
    movs r0, #0
    movs r1, #8
    bl StartPrepMuralBackground
    ldr r0, .L0808F338 @ =0x084062AC
    movs r2, #0x83
    lsls r2, r2, #3
    ldr r3, .L0808F33C @ =0x0000EC80
    movs r4, #0
    str r4, [sp]
    movs r1, #0xd
    str r1, [sp, #4]
    movs r1, #0x78
    bl StartSpriteAnimProc
    strh r4, [r7]
    movs r0, #0x80
    lsls r0, r0, #2
    movs r1, #3
    movs r2, #1
    bl InitTalk
    adds r0, r6, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    movs r0, #0xf0
    lsls r0, r0, #7
    movs r1, #2
    bl DrawAtMenuUpfx
    movs r0, #0xa0
    lsls r0, r0, #7
    movs r1, #4
    bl Prep_DrawChapterGoal
    ldr r0, .L0808F2F8 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #1
    bne .L0808F344
    ldr r0, .L0808F340 @ =0x000003E3
    adds r1, r6, #0
    bl StartPrepMenuDescHandler
    b .L0808F34E
    .align 2, 0
.L0808F2F4: .4byte gDispIo
.L0808F2F8: .4byte gPlaySt
.L0808F2FC: .4byte 0x0000113D
.L0808F300: .4byte 0x02023DA6
.L0808F304: .4byte 0x0000113E
.L0808F308: .4byte 0x00001146
.L0808F30C: .4byte 0x00001141
.L0808F310: .4byte 0x08404BBC
.L0808F314: .4byte 0x08404BDC
.L0808F318: .4byte 0x06005800
.L0808F31C: .4byte 0x02023578
.L0808F320: .4byte 0x084050D8
.L0808F324: .4byte 0x0000F2C0
.L0808F328: .4byte 0x020106B4
.L0808F32C: .4byte 0x08405EC4
.L0808F330: .4byte 0x06011000
.L0808F334: .4byte 0x0840624C
.L0808F338: .4byte 0x084062AC
.L0808F33C: .4byte 0x0000EC80
.L0808F340: .4byte 0x000003E3
.L0808F344:
    movs r0, #0xf9
    lsls r0, r0, #2
    adds r1, r6, #0
    bl StartPrepMenuDescHandler
.L0808F34E:
    movs r0, #0
    mov r1, r8
    strh r0, [r1]
    ldr r0, .L0808F368 @ =func_0808EF94
    adds r1, r6, #0
    bl StartParallelWorker
.L0808F35C:
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0808F368: .4byte func_0808EF94
    func_end AtUnkMenu_Reinitialize

    thumb_func_start func_0808F36C
func_0808F36C: @ 0x0808F36C
    ldr r3, .L0808F3AC @ =gDispIo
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
    movs r2, #0
    movs r0, #0xe
    strb r0, [r1]
    adds r1, #1
    movs r0, #8
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x46
    strb r2, [r0]
    ldr r0, .L0808F3B0 @ =0x0000FFE0
    ldrh r2, [r3, #0x3c]
    ands r0, r2
    ldr r1, .L0808F3B4 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0x80
    lsls r2, r2, #4
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    bx lr
    .align 2, 0
.L0808F3AC: .4byte gDispIo
.L0808F3B0: .4byte 0x0000FFE0
.L0808F3B4: .4byte 0x0000E0FF
    func_end func_0808F36C

    thumb_func_start func_0808F3B8
func_0808F3B8: @ 0x0808F3B8
    adds r2, r0, #0
    ldr r0, [r2, #0x58]
    movs r1, #0x10
    ands r0, r1
    cmp r0, #0
    bne .L0808F3CC
    adds r1, r2, #0
    adds r1, #0x64
    movs r0, #1
    strh r0, [r1]
.L0808F3CC:
    bx lr
    func_end func_0808F3B8

    thumb_func_start func_0808F3D0
func_0808F3D0: @ 0x0808F3D0
    push {r4, lr}
    sub sp, #0x10
    adds r2, r0, #0
    ldr r0, [r2, #0x58]
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    bne .L0808F3EA
    adds r0, r2, #0
    movs r1, #1
    bl Proc_Goto
    b .L0808F428
.L0808F3EA:
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x14
    movs r1, #0x28
    movs r2, #6
    bl ShowSysHandCursor
    movs r4, #0
    str r4, [sp]
    movs r0, #0x20
    movs r1, #0xd4
    movs r2, #0x50
    movs r3, #0x82
    bl func_08008F18
    movs r3, #1
    rsbs r3, r3, #0
    ldr r0, .L0808F430 @ =0x00000FCE
    str r0, [sp]
    ldr r0, .L0808F434 @ =0x06011800
    str r0, [sp, #4]
    str r3, [sp, #8]
    str r4, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x12
    adds r2, r3, #0
    bl func_08087BFC
    ldr r0, .L0808F438 @ =0x0002000A
    bl SetCgFlags
.L0808F428:
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0808F430: .4byte 0x00000FCE
.L0808F434: .4byte 0x06011800
.L0808F438: .4byte 0x0002000A
    func_end func_0808F3D0

    thumb_func_start func_0808F43C
func_0808F43C: @ 0x0808F43C
    push {r4, lr}
    sub sp, #0x10
    adds r2, r0, #0
    ldr r0, [r2, #0x58]
    movs r1, #4
    ands r0, r1
    cmp r0, #0
    bne .L0808F456
    adds r0, r2, #0
    movs r1, #2
    bl Proc_Goto
    b .L0808F494
.L0808F456:
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x14
    movs r1, #0x38
    movs r2, #6
    bl ShowSysHandCursor
    movs r4, #0
    str r4, [sp]
    movs r0, #0x4a
    movs r1, #0xd4
    movs r2, #0x50
    movs r3, #0x82
    bl func_08008F18
    movs r3, #1
    rsbs r3, r3, #0
    ldr r0, .L0808F49C @ =0x00000FC6
    str r0, [sp]
    ldr r0, .L0808F4A0 @ =0x06011800
    str r0, [sp, #4]
    str r3, [sp, #8]
    str r4, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x12
    adds r2, r3, #0
    bl func_08087BFC
    ldr r0, .L0808F4A4 @ =0x0002000A
    bl SetCgFlags
.L0808F494:
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0808F49C: .4byte 0x00000FC6
.L0808F4A0: .4byte 0x06011800
.L0808F4A4: .4byte 0x0002000A
    func_end func_0808F43C

    thumb_func_start func_0808F4A8
func_0808F4A8: @ 0x0808F4A8
    push {r4, r5, lr}
    sub sp, #0x10
    adds r2, r0, #0
    movs r5, #0
    ldr r1, [r2, #0x58]
    movs r0, #3
    ands r0, r1
    cmp r0, #0
    bne .L0808F4C4
    adds r0, r2, #0
    movs r1, #3
    bl Proc_Goto
    b .L0808F514
.L0808F4C4:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L0808F4CE
    ldr r5, .L0808F51C @ =0x00000FC7
.L0808F4CE:
    movs r0, #2
    ands r1, r0
    cmp r1, #0
    beq .L0808F4D8
    ldr r5, .L0808F520 @ =0x00000FC8
.L0808F4D8:
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x14
    movs r1, #0x48
    movs r2, #6
    bl ShowSysHandCursor
    movs r4, #0
    str r4, [sp]
    movs r0, #0x4b
    movs r1, #0xd4
    movs r2, #0x50
    movs r3, #0x82
    bl func_08008F18
    movs r3, #1
    rsbs r3, r3, #0
    str r5, [sp]
    ldr r0, .L0808F524 @ =0x06011800
    str r0, [sp, #4]
    str r3, [sp, #8]
    str r4, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x12
    adds r2, r3, #0
    bl func_08087BFC
    ldr r0, .L0808F528 @ =0x0002000A
    bl SetCgFlags
.L0808F514:
    add sp, #0x10
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0808F51C: .4byte 0x00000FC7
.L0808F520: .4byte 0x00000FC8
.L0808F524: .4byte 0x06011800
.L0808F528: .4byte 0x0002000A
    func_end func_0808F4A8

    thumb_func_start func_0808F52C
func_0808F52C: @ 0x0808F52C
    push {r4, lr}
    sub sp, #0x10
    adds r2, r0, #0
    ldr r0, [r2, #0x58]
    movs r1, #0x10
    ands r0, r1
    cmp r0, #0
    bne .L0808F546
    adds r0, r2, #0
    movs r1, #0xa
    bl Proc_Goto
    b .L0808F584
.L0808F546:
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x14
    movs r1, #0x28
    movs r2, #6
    bl ShowSysHandCursor
    movs r4, #0
    str r4, [sp]
    movs r0, #0x4a
    movs r1, #0xd4
    movs r2, #0x50
    movs r3, #0x82
    bl func_08008F18
    movs r3, #1
    rsbs r3, r3, #0
    ldr r0, .L0808F58C @ =0x00000FCD
    str r0, [sp]
    ldr r0, .L0808F590 @ =0x06011800
    str r0, [sp, #4]
    str r3, [sp, #8]
    str r4, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x12
    adds r2, r3, #0
    bl func_08087BFC
    ldr r0, .L0808F594 @ =0x0002000A
    bl SetCgFlags
.L0808F584:
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0808F58C: .4byte 0x00000FCD
.L0808F590: .4byte 0x06011800
.L0808F594: .4byte 0x0002000A
    func_end func_0808F52C

    thumb_func_start func_0808F598
func_0808F598: @ 0x0808F598
    adds r0, #0x64
    movs r1, #0
    strh r1, [r0]
    bx lr
    func_end func_0808F598

    thumb_func_start func_0808F5A0
func_0808F5A0: @ 0x0808F5A0
    push {lr}
    bl func_08087D44
    bl ClearTalk
    bl EndEachSpriteAnimProc
    bl EndPrepMuralBackground
    ldr r3, .L0808F610 @ =gDispIo
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r3, #0xc]
    ands r0, r2
    strb r0, [r3, #0xc]
    adds r0, r1, #0
    ldrb r2, [r3, #0x10]
    ands r0, r2
    movs r2, #1
    orrs r0, r2
    strb r0, [r3, #0x10]
    ldrb r0, [r3, #0x14]
    ands r1, r0
    movs r0, #2
    orrs r1, r0
    strb r1, [r3, #0x14]
    movs r0, #3
    ldrb r1, [r3, #0x18]
    orrs r0, r1
    strb r0, [r3, #0x18]
    adds r1, r3, #0
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r1, r3, #0
    adds r1, #0x46
    movs r0, #0x10
    strb r0, [r1]
    ldr r0, .L0808F614 @ =0x0000FFE0
    ldrh r1, [r3, #0x3c]
    ands r0, r1
    movs r1, #0x1f
    orrs r0, r1
    strh r0, [r3, #0x3c]
    pop {r0}
    bx r0
    .align 2, 0
.L0808F610: .4byte gDispIo
.L0808F614: .4byte 0x0000FFE0
    func_end func_0808F5A0

    thumb_func_start ConvoyPromotion_Init
ConvoyPromotion_Init: @ 0x0808F618
    push {r4, r5, lr}
    adds r4, r0, #0
    movs r0, #0x28
    bl GetUnitFromCharId
    adds r5, r0, #0
    cmp r5, #0
    bne .L0808F630
    adds r0, r4, #0
    bl Proc_End
    b .L0808F678
.L0808F630:
    bl GetGameLock
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    adds r1, r4, #0
    adds r1, #0x4c
    movs r4, #0
    strh r0, [r1]
    ldr r2, .L0808F680 @ =gDispIo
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
    subs r1, #0x80
    adds r0, r5, #0
    movs r2, #0
    bl func_0802CBAC
    ldr r1, .L0808F684 @ =0x0203A3D8
    movs r0, #0x88
    lsls r0, r0, #1
    strh r0, [r1]
    ldr r0, .L0808F688 @ =0x0203A3F0
    adds r0, #0x4a
    strh r4, [r0]
    ldr r0, .L0808F68C @ =0x0203A470
    adds r0, #0x4a
    strh r4, [r0]
    bl BeginBattleAnimations
.L0808F678:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0808F680: .4byte gDispIo
.L0808F684: .4byte 0x0203A3D8
.L0808F688: .4byte 0x0203A3F0
.L0808F68C: .4byte 0x0203A470
    func_end ConvoyPromotion_Init

    thumb_func_start func_0808F690
func_0808F690: @ 0x0808F690
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r0, #0x4c
    movs r1, #0
    ldrsh r4, [r0, r1]
    bl GetGameLock
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r4, r0
    bne .L0808F6AC
    adds r0, r5, #0
    bl Proc_Break
.L0808F6AC:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0808F690

    thumb_func_start NullExpForChar100AndResetScreen
NullExpForChar100AndResetScreen: @ 0x0808F6B4
    push {lr}
    sub sp, #4
    movs r0, #0x28
    bl GetUnitFromCharId
    adds r1, r0, #0
    cmp r1, #0
    beq .L0808F6C8
    movs r0, #0xff
    strb r0, [r1, #9]
.L0808F6C8:
    ldr r2, .L0808F718 @ =gDispIo
    adds r1, r2, #0
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r3, [r1]
    orrs r0, r3
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x44
    movs r3, #0
    strb r3, [r0]
    adds r0, #1
    strb r3, [r0]
    adds r1, #0xa
    movs r0, #0x10
    strb r0, [r1]
    subs r0, #0x12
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
    movs r2, #0x80
    lsls r2, r2, #1
    str r3, [sp]
    movs r0, #0x49
    adds r1, r2, #0
    movs r3, #0x20
    bl CallSomeSoundMaybe
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L0808F718: .4byte gDispIo
    func_end NullExpForChar100AndResetScreen

    thumb_func_start PrepPromoteDebugMaybe
PrepPromoteDebugMaybe: @ 0x0808F71C
    push {r4, lr}
    adds r4, r0, #0
    bl func_08087D44
    bl ClearTalk
    bl EndEachSpriteAnimProc
    bl EndPrepMuralBackground
    ldr r3, .L0808F79C @ =gDispIo
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r3, #0xc]
    ands r0, r2
    strb r0, [r3, #0xc]
    adds r0, r1, #0
    ldrb r2, [r3, #0x10]
    ands r0, r2
    movs r2, #1
    orrs r0, r2
    strb r0, [r3, #0x10]
    ldrb r0, [r3, #0x14]
    ands r1, r0
    movs r0, #2
    orrs r1, r0
    strb r1, [r3, #0x14]
    movs r0, #3
    ldrb r1, [r3, #0x18]
    orrs r0, r1
    strb r0, [r3, #0x18]
    adds r1, r3, #0
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r1, r3, #0
    adds r1, #0x46
    movs r0, #0x10
    strb r0, [r1]
    ldr r0, .L0808F7A0 @ =0x0000FFE0
    ldrh r1, [r3, #0x3c]
    ands r0, r1
    movs r1, #0x1f
    orrs r0, r1
    strh r0, [r3, #0x3c]
    adds r0, r4, #0
    bl EndAllProcChildren
    ldr r0, .L0808F7A4 @ =0x08CC3DEC
    adds r1, r4, #0
    bl Proc_StartBlocking
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0808F79C: .4byte gDispIo
.L0808F7A0: .4byte 0x0000FFE0
.L0808F7A4: .4byte 0x08CC3DEC
    func_end PrepPromoteDebugMaybe

    thumb_func_start func_0808F7A8
func_0808F7A8: @ 0x0808F7A8
    push {lr}
    sub sp, #4
    movs r1, #0x80
    lsls r1, r1, #1
    movs r0, #0
    str r0, [sp]
    movs r2, #0
    movs r3, #0x20
    bl CallSomeSoundMaybe
    add sp, #4
    pop {r0}
    bx r0
    func_end func_0808F7A8

    thumb_func_start func_0808F7C4
func_0808F7C4: @ 0x0808F7C4
    push {lr}
    ldr r0, .L0808F7D4 @ =0x08CC3E2C
    movs r1, #3
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L0808F7D4: .4byte 0x08CC3E2C
    func_end func_0808F7C4

    thumb_func_start func_0808F7D8
func_0808F7D8: @ 0x0808F7D8
    push {lr}
    ldr r0, .L0808F7EC @ =0x08CC3E2C
    bl Proc_Find
    cmp r0, #0
    beq .L0808F7E6
    movs r0, #1
.L0808F7E6:
    pop {r1}
    bx r1
    .align 2, 0
.L0808F7EC: .4byte 0x08CC3E2C
    func_end func_0808F7D8

    thumb_func_start func_0808F7F0
func_0808F7F0: @ 0x0808F7F0
    push {lr}
    ldr r0, .L0808F804 @ =0x08CC3BDC
    bl Proc_Find
    cmp r0, #0
    beq .L0808F7FE
    movs r0, #1
.L0808F7FE:
    pop {r1}
    bx r1
    .align 2, 0
.L0808F804: .4byte 0x08CC3BDC
    func_end func_0808F7F0
