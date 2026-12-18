    .include "asm_prelude.inc"

    thumb_func_start func_0807C8B4
func_0807C8B4: @ 0x0807C8B4
    push {r4, r5, lr}
    sub sp, #8
    adds r5, r0, #0
    ldr r4, .L0807C8F4 @ =0x06013000
    adds r0, r4, #0
    movs r1, #0xe
    bl func_08083254
    movs r1, #4
    rsbs r1, r1, #0
    ldr r2, .L0807C8F8 @ =0x00000FCC
    movs r0, #0xe
    str r0, [sp]
    str r5, [sp, #4]
    movs r0, #0
    adds r3, r4, #0
    bl StartBoxDialogueExt
    bl GetBoxTalkFlags
    movs r2, #0xd8
    lsls r2, r2, #1
    adds r1, r2, #0
    orrs r0, r1
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl SetDialogueBoxConfig
    add sp, #8
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807C8F4: .4byte 0x06013000
.L0807C8F8: .4byte 0x00000FCC
    func_end func_0807C8B4

    thumb_func_start func_0807C8FC
func_0807C8FC: @ 0x0807C8FC
    push {r4, lr}
    ldr r2, .L0807C95C @ =gDispIo
    adds r1, r2, #0
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r3, [r1]
    orrs r0, r3
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r1, r2, #0
    adds r1, #0x46
    movs r0, #0x10
    strb r0, [r1]
    bl GetTalkChoiceResult
    cmp r0, #1
    bne .L0807C966
    movs r4, #1
.L0807C92A:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L0807C960
    ldr r1, [r2]
    cmp r1, #0
    beq .L0807C960
    ldr r0, [r2, #4]
    ldr r1, [r1, #0x28]
    ldr r0, [r0, #0x28]
    orrs r1, r0
    movs r0, #0x80
    lsls r0, r0, #2
    ands r1, r0
    cmp r1, #0
    beq .L0807C960
    ldr r0, [r2, #0xc]
    movs r1, #0xb
    rsbs r1, r1, #0
    ands r0, r1
    str r0, [r2, #0xc]
    b .L0807C966
    .align 2, 0
.L0807C95C: .4byte gDispIo
.L0807C960:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0807C92A
.L0807C966:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807C8FC

    thumb_func_start func_0807C96C
func_0807C96C: @ 0x0807C96C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L0807C984 @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0x11
    beq .L0807C988
    cmp r0, #0x14
    beq .L0807C996
    b .L0807C9A2
    .align 2, 0
.L0807C984: .4byte gPlaySt
.L0807C988:
    movs r0, #0x6a
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0807C9AA
    b .L0807C9A2
.L0807C996:
    movs r0, #0x6a
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807C9AA
.L0807C9A2:
    adds r0, r4, #0
    movs r1, #0
    bl Proc_Goto
.L0807C9AA:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807C96C

    thumb_func_start func_0807C9B0
func_0807C9B0: @ 0x0807C9B0
    push {lr}
    ldr r2, .L0807C9FC @ =gDispIo
    adds r1, r2, #0
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r3, [r1]
    orrs r0, r3
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r1, r2, #0
    adds r1, #0x46
    movs r0, #0x10
    strb r0, [r1]
    ldr r0, .L0807CA00 @ =0x0000FFE0
    ldrh r1, [r2, #0x3c]
    ands r0, r1
    movs r1, #0x1f
    orrs r0, r1
    strh r0, [r2, #0x3c]
    movs r0, #0x1c
    bl DisplayBackground
    bl ArchiveCurrentPalettes
    movs r3, #0xf0
    lsls r3, r3, #4
    movs r0, #0xc0
    movs r1, #0xc0
    movs r2, #0xc0
    bl WriteFadedPaletteFromArchive
    pop {r0}
    bx r0
    .align 2, 0
.L0807C9FC: .4byte gDispIo
.L0807CA00: .4byte 0x0000FFE0
    func_end func_0807C9B0

    thumb_func_start func_0807CA04
func_0807CA04: @ 0x0807CA04
    push {r4, lr}
    movs r0, #0x80
    movs r1, #2
    movs r2, #1
    bl InitTalk
    ldr r4, .L0807CA38 @ =gPlaySt
    ldrb r0, [r4, #0x1b]
    cmp r0, #2
    bne .L0807CA22
    ldr r2, .L0807CA3C @ =0x00000FC9
    movs r0, #1
    movs r1, #1
    bl StartTalkMsg
.L0807CA22:
    ldrb r4, [r4, #0x1b]
    cmp r4, #3
    bne .L0807CA32
    ldr r2, .L0807CA40 @ =0x00000FCA
    movs r0, #1
    movs r1, #1
    bl StartTalkMsg
.L0807CA32:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0807CA38: .4byte gPlaySt
.L0807CA3C: .4byte 0x00000FC9
.L0807CA40: .4byte 0x00000FCA
    func_end func_0807CA04

    thumb_func_start func_0807CA44
func_0807CA44: @ 0x0807CA44
    push {r4, r5, lr}
    sub sp, #8
    adds r5, r0, #0
    bl ClearTalk
    movs r0, #0
    bl InitBgs
    ldr r2, .L0807CAB4 @ =gDispIo
    adds r1, r2, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r3, [r1]
    ands r0, r3
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r1, r2, #0
    adds r1, #0x46
    movs r0, #0x10
    strb r0, [r1]
    bl ApplySystemObjectsGraphics
    ldr r4, .L0807CAB8 @ =0x06013000
    adds r0, r4, #0
    movs r1, #0xe
    bl func_08083254
    ldr r2, .L0807CABC @ =0x00000FCB
    movs r0, #0xe
    str r0, [sp]
    str r5, [sp, #4]
    movs r0, #0
    movs r1, #0
    adds r3, r4, #0
    bl StartBoxDialogueExt
    bl GetBoxTalkFlags
    movs r2, #0x88
    lsls r2, r2, #1
    adds r1, r2, #0
    orrs r0, r1
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    bl SetDialogueBoxConfig
    add sp, #8
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807CAB4: .4byte gDispIo
.L0807CAB8: .4byte 0x06013000
.L0807CABC: .4byte 0x00000FCB
    func_end func_0807CA44

    thumb_func_start func_0807CAC0
func_0807CAC0: @ 0x0807CAC0
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #0
    bl InitBgs
    ldr r2, .L0807CB1C @ =gDispIo
    adds r1, r2, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r3, [r1]
    ands r0, r3
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r1, r2, #0
    adds r1, #0x46
    movs r0, #0x10
    strb r0, [r1]
    bl ApplySystemObjectsGraphics
    ldr r1, .L0807CB20 @ =gPlaySt
    movs r0, #0x80
    ldrb r1, [r1, #0x14]
    ands r0, r1
    cmp r0, #0
    bne .L0807CB16
    movs r0, #0x90
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807CB16
    ldr r0, .L0807CB24 @ =0x08CA7994
    adds r1, r4, #0
    bl Proc_StartBlocking
    movs r0, #0x90
    bl ClearFlag
.L0807CB16:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0807CB1C: .4byte gDispIo
.L0807CB20: .4byte gPlaySt
.L0807CB24: .4byte 0x08CA7994
    func_end func_0807CAC0

    thumb_func_start func_0807CB28
func_0807CB28: @ 0x0807CB28
    push {lr}
    adds r3, r0, #0
    movs r0, #0x80
    lsls r0, r0, #1
    movs r1, #0x90
    movs r2, #0xa
    bl StartBgmVolumeChange
    pop {r0}
    bx r0
    func_end func_0807CB28

    thumb_func_start func_0807CB3C
func_0807CB3C: @ 0x0807CB3C
    push {r4, r5, r6, lr}
    sub sp, #8
    adds r6, r0, #0
    movs r0, #0x28
    bl GetUnitFromCharId
    adds r5, r0, #0
    bl UnpackUiWindowFrameGraphics
    bl ResetText
    movs r0, #0
    str r0, [sp]
    movs r0, #7
    movs r1, #8
    movs r2, #0x11
    movs r3, #4
    bl DrawUiFrame2
    ldr r0, .L0807CBD0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0807CB74
    ldr r0, .L0807CBD4 @ =0x0000037B
    bl m4aSongNumStart
.L0807CB74:
    ldr r0, .L0807CBD8 @ =0x000012CE
    bl DecodeMsg
    ldr r4, .L0807CBDC @ =0x02022EA2
    adds r1, r4, #0
    adds r1, #0xe
    movs r2, #0x10
    str r2, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    adds r0, r4, #0
    adds r0, #0x28
    movs r2, #8
    ldrsb r2, [r5, r2]
    movs r1, #2
    bl PutNumber
    ldr r0, .L0807CBE0 @ =0x000012CF
    bl DecodeMsg
    adds r4, #0x2a
    movs r1, #8
    str r1, [sp]
    str r0, [sp, #4]
    movs r0, #0
    adds r1, r4, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    adds r1, r6, #0
    adds r1, #0x4c
    movs r0, #0x78
    strh r0, [r1]
    movs r0, #3
    bl EnableBgSync
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0807CBD0: .4byte gPlaySt
.L0807CBD4: .4byte 0x0000037B
.L0807CBD8: .4byte 0x000012CE
.L0807CBDC: .4byte 0x02022EA2
.L0807CBE0: .4byte 0x000012CF
    func_end func_0807CB3C

    thumb_func_start func_0807CBE4
func_0807CBE4: @ 0x0807CBE4
    push {lr}
    adds r2, r0, #0
    adds r1, r2, #0
    adds r1, #0x4c
    ldrh r0, [r1]
    subs r0, #1
    strh r0, [r1]
    lsls r0, r0, #0x10
    cmp r0, #0
    beq .L0807CC06
    ldr r0, .L0807CC10 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #3
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0807CC0C
.L0807CC06:
    adds r0, r2, #0
    bl Proc_Break
.L0807CC0C:
    pop {r0}
    bx r0
    .align 2, 0
.L0807CC10: .4byte gpKeySt
    func_end func_0807CBE4

    thumb_func_start func_0807CC14
func_0807CC14: @ 0x0807CC14
    push {lr}
    ldr r0, .L0807CC30 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L0807CC34 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    movs r0, #3
    bl EnableBgSync
    pop {r0}
    bx r0
    .align 2, 0
.L0807CC30: .4byte gBg1Tm
.L0807CC34: .4byte gBg0Tm
    func_end func_0807CC14

    thumb_func_start func_0807CC38
func_0807CC38: @ 0x0807CC38
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #1
    bl func_0808EEF8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807CC50
    ldr r0, .L0807CC58 @ =0x08CA78DC
    adds r1, r4, #0
    bl Proc_StartBlocking
.L0807CC50:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0807CC58: .4byte 0x08CA78DC
    func_end func_0807CC38

    thumb_func_start func_0807CC5C
func_0807CC5C: @ 0x0807CC5C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    movs r1, #0
    str r1, [r0, #0x2c]
    bl InitScanlineEffect
    ldr r2, .L0807CD38 @ =0x030028AC
    mov ip, r2
    ldr r0, .L0807CD3C @ =0x0000FFE0
    ldrh r1, [r2]
    ands r0, r1
    movs r1, #0x1f
    orrs r0, r1
    strh r0, [r2]
    subs r2, #0x3c
    mov r0, ip
    subs r0, #0xf
    movs r1, #0
    strb r1, [r0]
    adds r0, #4
    strb r1, [r0]
    mov r1, ip
    subs r1, #0x10
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0xa0
    strb r0, [r1]
    movs r0, #0x20
    mov r8, r0
    mov r0, r8
    ldrb r1, [r2, #1]
    orrs r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r2, #1]
    movs r2, #8
    rsbs r2, r2, #0
    add r2, ip
    mov sb, r2
    mov r1, r8
    ldrb r0, [r2]
    orrs r1, r0
    mov r7, ip
    subs r7, #6
    movs r2, #0x21
    rsbs r2, r2, #0
    mov sl, r2
    mov r0, sl
    ldrb r2, [r7]
    ands r0, r2
    movs r6, #1
    orrs r1, r6
    movs r5, #2
    orrs r1, r5
    movs r4, #4
    orrs r1, r4
    movs r3, #8
    orrs r1, r3
    movs r2, #0x10
    orrs r1, r2
    orrs r0, r6
    orrs r0, r5
    orrs r0, r4
    orrs r0, r3
    orrs r0, r2
    mov r2, r8
    orrs r1, r2
    mov r2, sb
    strb r1, [r2]
    mov r1, sl
    ands r0, r1
    strb r0, [r7]
    movs r0, #0x3f
    mov r2, ip
    ldrb r2, [r2]
    ands r0, r2
    movs r1, #0x80
    orrs r0, r1
    mov r1, ip
    strb r0, [r1]
    movs r2, #0
    strb r2, [r1, #8]
    strb r2, [r1, #9]
    strb r2, [r1, #0xa]
    ldr r0, .L0807CD40 @ =func_080777E4
    bl SetOnHBlankA
    ldr r0, .L0807CD44 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0807CD2A
    ldr r0, .L0807CD48 @ =0x00000269
    bl m4aSongNumStart
.L0807CD2A:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0807CD38: .4byte 0x030028AC
.L0807CD3C: .4byte 0x0000FFE0
.L0807CD40: .4byte func_080777E4
.L0807CD44: .4byte gPlaySt
.L0807CD48: .4byte 0x00000269
    func_end func_0807CC5C

    thumb_func_start func_0807CD4C
func_0807CD4C: @ 0x0807CD4C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r7, r0, #0
    movs r5, #0x40
    movs r0, #0xf0
    ldr r4, [r7, #0x2c]
    adds r4, #1
    str r4, [r7, #0x2c]
    muls r0, r4, r0
    muls r0, r4, r0
    movs r6, #0x80
    lsls r6, r6, #5
    adds r1, r6, #0
    bl __divsi3
    mov r8, r0
    subs r5, r5, r4
    lsls r0, r5, #4
    muls r0, r5, r0
    adds r1, r6, #0
    bl __divsi3
    movs r4, #0x10
    subs r4, r4, r0
    movs r0, #0x78
    movs r1, #0x68
    mov r2, r8
    bl func_0807764C
    ldr r3, .L0807CDC0 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x80
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r4, [r0]
    ldr r0, [r7, #0x2c]
    cmp r0, #0x40
    blt .L0807CDB6
    adds r0, r7, #0
    bl Proc_Break
.L0807CDB6:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0807CDC0: .4byte gDispIo
    func_end func_0807CD4C

    thumb_func_start func_0807CDC4
func_0807CDC4: @ 0x0807CDC4
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #1
    bl ApplyMapChange
    movs r0, #1
    bl AddMapChangeTrap
    bl RefreshTerrainMap
    bl UpdateRoofedUnits
    bl RenderMap
    movs r0, #0
    str r0, [r4, #0x2c]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807CDC4

    thumb_func_start func_0807CDEC
func_0807CDEC: @ 0x0807CDEC
    push {r4, r5, r6, r7, lr}
    adds r7, r0, #0
    movs r1, #0x80
    movs r5, #0xf0
    ldr r4, [r7, #0x2c]
    adds r4, #1
    str r4, [r7, #0x2c]
    subs r1, r1, r4
    adds r0, r1, #0
    muls r0, r5, r0
    muls r0, r1, r0
    movs r6, #0x80
    lsls r6, r6, #7
    adds r1, r6, #0
    bl __divsi3
    adds r5, r0, #0
    lsls r0, r4, #4
    muls r0, r4, r0
    adds r1, r6, #0
    bl __divsi3
    movs r4, #0x10
    subs r4, r4, r0
    movs r0, #0x78
    movs r1, #0x30
    adds r2, r5, #0
    bl func_0807764C
    ldr r3, .L0807CE5C @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x80
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r4, [r0]
    ldr r0, [r7, #0x2c]
    cmp r0, #0x80
    blt .L0807CE54
    adds r0, r7, #0
    bl Proc_Break
.L0807CE54:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0807CE5C: .4byte gDispIo
    func_end func_0807CDEC

    thumb_func_start func_0807CE60
func_0807CE60: @ 0x0807CE60
    push {lr}
    movs r0, #0
    bl SetOnHBlankA
    ldr r3, .L0807CEB0 @ =gDispIo
    adds r1, r3, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    adds r1, #8
    movs r0, #0
    strb r0, [r1]
    adds r1, #1
    strb r0, [r1]
    adds r1, #1
    strb r0, [r1]
    subs r0, #0x21
    ldrb r1, [r3, #1]
    ands r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r3, #1]
    adds r2, r3, #0
    adds r2, #0x34
    movs r0, #0x20
    ldrb r1, [r2]
    orrs r1, r0
    strb r1, [r2]
    adds r1, r3, #0
    adds r1, #0x36
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    pop {r0}
    bx r0
    .align 2, 0
.L0807CEB0: .4byte gDispIo
    func_end func_0807CE60

    thumb_func_start func_0807CEB4
func_0807CEB4: @ 0x0807CEB4
    push {lr}
    adds r1, r0, #0
    ldr r0, .L0807CEC4 @ =0x08CA79C4
    bl Proc_StartBlocking
    pop {r0}
    bx r0
    .align 2, 0
.L0807CEC4: .4byte 0x08CA79C4
    func_end func_0807CEB4

    thumb_func_start func_0807CEC8
func_0807CEC8: @ 0x0807CEC8
    push {lr}
    movs r0, #0xf
    movs r1, #0x15
    movs r2, #1
    bl func_0809EE50
    pop {r0}
    bx r0
    func_end func_0807CEC8

    thumb_func_start func_0807CED8
func_0807CED8: @ 0x0807CED8
    push {lr}
    movs r0, #0xf
    movs r1, #0x15
    movs r2, #2
    bl func_0809EE50
    pop {r0}
    bx r0
    func_end func_0807CED8

    thumb_func_start func_0807CEE8
func_0807CEE8: @ 0x0807CEE8
    push {lr}
    movs r0, #0xf
    movs r1, #0x15
    movs r2, #3
    bl func_0809EE50
    pop {r0}
    bx r0
    func_end func_0807CEE8

    thumb_func_start func_0807CEF8
func_0807CEF8: @ 0x0807CEF8
    bx lr
    func_end func_0807CEF8

    thumb_func_start func_0807CEFC
func_0807CEFC: @ 0x0807CEFC
    ldr r1, .L0807CF0C @ =gBmSt
    adds r1, #0x3d
    movs r0, #2
    ldrb r1, [r1]
    ands r0, r1
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bx lr
    .align 2, 0
.L0807CF0C: .4byte gBmSt
    func_end func_0807CEFC

    thumb_func_start func_0807CF10
func_0807CF10: @ 0x0807CF10
    push {lr}
    movs r0, #0x18
    bl GetUnitFromCharId
    movs r1, #0x6b
    bl GetUnitItemSlot
    adds r1, r0, #0
    mvns r1, r1
    rsbs r0, r1, #0
    orrs r0, r1
    lsrs r0, r0, #0x1f
    pop {r1}
    bx r1
    func_end func_0807CF10

    thumb_func_start func_0807CF2C
func_0807CF2C: @ 0x0807CF2C
    push {r4, lr}
    ldr r4, .L0807CF5C @ =gActionSt
    ldrb r0, [r4, #0x11]
    cmp r0, #0x17
    bne .L0807CF60
    ldrb r0, [r4, #0xc]
    bl GetUnit
    ldrb r4, [r4, #0x12]
    lsls r1, r4, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r0, [r0]
    bl GetItemIndex
    adds r4, r0, #0
    movs r0, #0x6b
    bl GetItemIndex
    cmp r4, r0
    bne .L0807CF60
    movs r0, #1
    b .L0807CF62
    .align 2, 0
.L0807CF5C: .4byte gActionSt
.L0807CF60:
    movs r0, #0
.L0807CF62:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0807CF2C

    thumb_func_start func_0807CF68
func_0807CF68: @ 0x0807CF68
    push {lr}
    bl RefreshEntityMaps
    bl RenderMap
    bl RefreshUnitSprites
    pop {r0}
    bx r0
    func_end func_0807CF68

    thumb_func_start func_0807CF7C
func_0807CF7C: @ 0x0807CF7C
    push {lr}
    movs r0, #8
    bl GetUnitFromCharId
    adds r1, r0, #0
    movs r0, #0xc0
    ldrb r2, [r1, #0xb]
    ands r0, r2
    cmp r0, #0
    bne .L0807CFA0
    ldr r0, .L0807CF9C @ =0x00000407
    ldrh r1, [r1, #0x10]
    cmp r1, r0
    bne .L0807CFA0
    movs r0, #1
    b .L0807CFA2
    .align 2, 0
.L0807CF9C: .4byte 0x00000407
.L0807CFA0:
    movs r0, #0
.L0807CFA2:
    pop {r1}
    bx r1
    func_end func_0807CF7C

    thumb_func_start func_0807CFA8
func_0807CFA8: @ 0x0807CFA8
    push {lr}
    bl func_0807A03C
    movs r1, #0
    cmp r0, #1
    bgt .L0807CFB6
    movs r1, #1
.L0807CFB6:
    adds r0, r1, #0
    pop {r1}
    bx r1
    func_end func_0807CFA8

    thumb_func_start func_0807CFBC
func_0807CFBC: @ 0x0807CFBC
    push {lr}
    movs r0, #0x17
    bl SetFlag
    pop {r0}
    bx r0
    func_end func_0807CFBC

    thumb_func_start func_0807CFC8
func_0807CFC8: @ 0x0807CFC8
    push {lr}
    movs r0, #8
    bl GetUnitFromCharId
    movs r2, #0
    movs r1, #0xc0
    ldrb r0, [r0, #0xb]
    ands r1, r0
    cmp r1, #0
    bne .L0807CFDE
    movs r2, #1
.L0807CFDE:
    adds r0, r2, #0
    pop {r1}
    bx r1
    func_end func_0807CFC8

    thumb_func_start func_0807CFE4
func_0807CFE4: @ 0x0807CFE4
    push {lr}
    ldr r0, .L0807CFF0 @ =0x00002710
    bl SetGold
    pop {r0}
    bx r0
    .align 2, 0
.L0807CFF0: .4byte 0x00002710
    func_end func_0807CFE4

    thumb_func_start func_0807CFF4
func_0807CFF4: @ 0x0807CFF4
    push {lr}
    movs r0, #8
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D006
    movs r0, #0
    b .L0807D018
.L0807D006:
    ldr r0, .L0807D01C @ =gBmMapTerrain
    ldr r0, [r0]
    ldr r0, [r0, #0x38]
    movs r1, #0x25
    ldrb r0, [r0, #6]
    eors r1, r0
    rsbs r0, r1, #0
    orrs r0, r1
    lsrs r0, r0, #0x1f
.L0807D018:
    pop {r1}
    bx r1
    .align 2, 0
.L0807D01C: .4byte gBmMapTerrain
    func_end func_0807CFF4

    thumb_func_start func_0807D020
func_0807D020: @ 0x0807D020
    push {r4, r5, lr}
    movs r5, #0
    movs r0, #0x85
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D042
    movs r0, #0x84
    bl CheckFlag
    lsls r0, r0, #0x18
    movs r5, #0x74
    cmp r0, #0
    beq .L0807D050
    movs r5, #0x73
    b .L0807D054
.L0807D042:
    movs r0, #0x84
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D050
    movs r5, #0x75
.L0807D050:
    cmp r5, #0
    beq .L0807D06C
.L0807D054:
    movs r0, #0x2d
    bl GetUnitFromCharId
    adds r4, r0, #0
    adds r0, r5, #0
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    b .L0807D08C
.L0807D06C:
    bl func_080A0430
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0807D08C
    movs r0, #0x2d
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x74
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
.L0807D08C:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0807D020

    thumb_func_start func_0807D094
func_0807D094: @ 0x0807D094
    ldr r0, .L0807D0B0 @ =gActiveUnit
    ldr r0, [r0]
    ldr r0, [r0]
    ldrb r0, [r0, #4]
    cmp r0, #0x2f
    beq .L0807D0B4
    cmp r0, #0x30
    beq .L0807D0B4
    cmp r0, #0x31
    beq .L0807D0B4
    cmp r0, #0x2e
    beq .L0807D0B4
    movs r0, #0
    b .L0807D0B6
    .align 2, 0
.L0807D0B0: .4byte gActiveUnit
.L0807D0B4:
    movs r0, #1
.L0807D0B6:
    bx lr
    func_end func_0807D094

    thumb_func_start func_0807D0B8
func_0807D0B8: @ 0x0807D0B8
    push {r4, lr}
    movs r0, #0x10
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x3e
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    movs r0, #0x10
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x6b
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    movs r0, #0x75
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x16
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    movs r0, #0x75
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x6b
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    movs r0, #0x76
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x16
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    movs r0, #0x76
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x6b
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    movs r0, #0x77
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x1c
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    movs r0, #0x77
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x6b
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807D0B8

    thumb_func_start func_0807D170
func_0807D170: @ 0x0807D170
    push {lr}
    movs r0, #0x10
    bl GetUnitFromCharId
    movs r2, #0
    movs r1, #0xc0
    ldrb r0, [r0, #0xb]
    ands r1, r0
    cmp r1, #0
    bne .L0807D186
    movs r2, #1
.L0807D186:
    adds r0, r2, #0
    pop {r1}
    bx r1
    func_end func_0807D170

    thumb_func_start func_0807D18C
func_0807D18C: @ 0x0807D18C
    push {r4, lr}
    movs r0, #0xe
    bl CheckFlag
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    rsbs r1, r0, #0
    orrs r1, r0
    lsrs r4, r1, #0x1f
    movs r0, #0xf
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D1AC
    adds r4, #1
.L0807D1AC:
    movs r0, #0x10
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D1BE
    adds r0, r4, #1
    lsls r0, r0, #0x18
    lsrs r4, r0, #0x18
.L0807D1BE:
    adds r0, r4, #0
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0807D18C

    thumb_func_start func_0807D1C8
func_0807D1C8: @ 0x0807D1C8
    push {lr}
    bl func_0807D18C
    movs r1, #0
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0807D1D8
    movs r1, #1
.L0807D1D8:
    adds r0, r1, #0
    pop {r1}
    bx r1
    func_end func_0807D1C8

    thumb_func_start func_0807D1E0
func_0807D1E0: @ 0x0807D1E0
    push {lr}
    bl func_0807D18C
    movs r1, #0
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #1
    bhi .L0807D1F2
    movs r1, #1
.L0807D1F2:
    adds r0, r1, #0
    pop {r1}
    bx r1
    func_end func_0807D1E0

    thumb_func_start func_0807D1F8
func_0807D1F8: @ 0x0807D1F8
    push {lr}
    bl func_0807D18C
    movs r1, #0
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #2
    bhi .L0807D20A
    movs r1, #1
.L0807D20A:
    adds r0, r1, #0
    pop {r1}
    bx r1
    func_end func_0807D1F8

    thumb_func_start func_0807D210
func_0807D210: @ 0x0807D210
    push {lr}
    ldr r0, .L0807D234 @ =gBmMapUnit
    ldr r0, [r0]
    ldr r0, [r0, #0x20]
    ldrb r0, [r0, #3]
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L0807D238
    movs r0, #0xc0
    ldrb r1, [r1, #0xb]
    ands r0, r1
    cmp r0, #0
    bne .L0807D238
    movs r0, #1
    b .L0807D23A
    .align 2, 0
.L0807D234: .4byte gBmMapUnit
.L0807D238:
    movs r0, #0
.L0807D23A:
    pop {r1}
    bx r1
    func_end func_0807D210

    thumb_func_start func_0807D240
func_0807D240: @ 0x0807D240
    push {lr}
    movs r0, #0x26
    bl GetUnitFromCharId
    cmp r0, #0
    beq .L0807D266
    ldrb r0, [r0, #8]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #6
    ble .L0807D266
    movs r0, #0xa
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D266
    movs r0, #1
    b .L0807D268
.L0807D266:
    movs r0, #0
.L0807D268:
    pop {r1}
    bx r1
    func_end func_0807D240

    thumb_func_start func_0807D26C
func_0807D26C: @ 0x0807D26C
    ldr r2, .L0807D298 @ =gDispIo
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r3, [r2, #0xc]
    ands r0, r3
    strb r0, [r2, #0xc]
    adds r0, r1, #0
    ldrb r3, [r2, #0x10]
    ands r0, r3
    movs r3, #1
    orrs r0, r3
    strb r0, [r2, #0x10]
    ldrb r0, [r2, #0x14]
    ands r1, r0
    orrs r1, r3
    strb r1, [r2, #0x14]
    movs r0, #3
    ldrb r1, [r2, #0x18]
    orrs r0, r1
    strb r0, [r2, #0x18]
    bx lr
    .align 2, 0
.L0807D298: .4byte gDispIo
    func_end func_0807D26C

    thumb_func_start func_0807D29C
func_0807D29C: @ 0x0807D29C
    push {lr}
    movs r0, #1
    bl GetUnitFromCharId
    movs r1, #6
    movs r2, #2
    bl SetUnitStatusExt
    pop {r0}
    bx r0
    func_end func_0807D29C

    thumb_func_start func_0807D2B0
func_0807D2B0: @ 0x0807D2B0
    push {lr}
    ldr r0, .L0807D2DC @ =gPlaySt
    ldrb r0, [r0, #0xf]
    cmp r0, #0
    bne .L0807D2D8
    ldr r0, .L0807D2E0 @ =gActiveUnit
    ldr r0, [r0]
    ldr r0, [r0, #4]
    ldrb r0, [r0, #4]
    cmp r0, #0x3c
    beq .L0807D2E4
    cmp r0, #0x3d
    beq .L0807D2E4
    bl RandNextB
    movs r1, #0xb
    bl DivRem
    cmp r0, #0
    beq .L0807D2E4
.L0807D2D8:
    movs r0, #0
    b .L0807D2E6
    .align 2, 0
.L0807D2DC: .4byte gPlaySt
.L0807D2E0: .4byte gActiveUnit
.L0807D2E4:
    movs r0, #1
.L0807D2E6:
    pop {r1}
    bx r1
    func_end func_0807D2B0

    thumb_func_start func_0807D2EC
func_0807D2EC: @ 0x0807D2EC
    push {r4, r5, lr}
    movs r5, #0
    movs r4, #1
.L0807D2F2:
    adds r0, r4, #0
    bl GetUnit
    cmp r0, #0
    beq .L0807D30E
    ldr r0, [r0]
    cmp r0, #0
    beq .L0807D30E
    ldrb r0, [r0, #4]
    bl func_080A01DC
    adds r0, r5, r0
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
.L0807D30E:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0807D2F2
    ldr r0, .L0807D320 @ =0x03004ADC
    strh r5, [r0]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807D320: .4byte 0x03004ADC
    func_end func_0807D2EC

    thumb_func_start func_0807D324
func_0807D324: @ 0x0807D324
    push {r4, r5, lr}
    movs r5, #0
    movs r4, #1
.L0807D32A:
    adds r0, r4, #0
    bl GetUnit
    cmp r0, #0
    beq .L0807D342
    ldr r0, [r0]
    cmp r0, #0
    beq .L0807D342
    ldrb r0, [r0, #4]
    bl func_080A01DC
    adds r5, r5, r0
.L0807D342:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0807D32A
    ldr r0, .L0807D358 @ =0x03004ADC
    ldrh r0, [r0]
    subs r5, r5, r0
    ldr r0, .L0807D35C @ =0x000002BB
    cmp r5, r0
    bgt .L0807D360
    movs r0, #0
    b .L0807D362
    .align 2, 0
.L0807D358: .4byte 0x03004ADC
.L0807D35C: .4byte 0x000002BB
.L0807D360:
    movs r0, #1
.L0807D362:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0807D324

    thumb_func_start func_0807D368
func_0807D368: @ 0x0807D368
    push {r4, r5, lr}
    movs r5, #0
    movs r4, #1
.L0807D36E:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L0807D3A4
    ldr r3, [r2]
    cmp r3, #0
    beq .L0807D3A4
    ldr r0, [r2, #0xc]
    movs r1, #4
    ands r0, r1
    cmp r0, #0
    bne .L0807D3A4
    ldrb r1, [r3, #4]
    subs r0, r1, #1
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #1
    bls .L0807D39A
    cmp r1, #0x2d
    bne .L0807D3A4
.L0807D39A:
    movs r0, #8
    ldrsb r0, [r2, r0]
    adds r0, r5, r0
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
.L0807D3A4:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0807D36E
    cmp r5, #0x31
    bhi .L0807D3B2
    movs r0, #0
    b .L0807D3B4
.L0807D3B2:
    movs r0, #1
.L0807D3B4:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0807D368

    thumb_func_start func_0807D3BC
func_0807D3BC: @ 0x0807D3BC
    push {lr}
    sub sp, #4
    movs r1, #3
    str r1, [sp]
    movs r1, #0x10
    movs r2, #1
    movs r3, #2
    bl func_0801EE84
    add sp, #4
    pop {r0}
    bx r0
    func_end func_0807D3BC

    thumb_func_start func_0807D3D4
func_0807D3D4: @ 0x0807D3D4
    push {lr}
    movs r0, #0x25
    bl GetUnitFromCharId
    ldrb r1, [r0, #0x11]
    ldrb r0, [r0, #0x10]
    subs r0, #0x10
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #2
    bhi .L0807D3F2
    cmp r1, #2
    bhi .L0807D3F2
    movs r0, #1
    b .L0807D3F4
.L0807D3F2:
    movs r0, #0
.L0807D3F4:
    pop {r1}
    bx r1
    func_end func_0807D3D4

    thumb_func_start func_0807D3F8
func_0807D3F8: @ 0x0807D3F8
    push {lr}
    bl GetGold
    movs r2, #0
    ldr r1, .L0807D410 @ =0x00004E1F
    cmp r0, r1
    ble .L0807D408
    movs r2, #1
.L0807D408:
    adds r0, r2, #0
    pop {r1}
    bx r1
    .align 2, 0
.L0807D410: .4byte 0x00004E1F
    func_end func_0807D3F8

    thumb_func_start func_0807D414
func_0807D414: @ 0x0807D414
    push {lr}
    ldr r0, .L0807D420 @ =0x00004E20
    bl func_08079C48
    pop {r0}
    bx r0
    .align 2, 0
.L0807D420: .4byte 0x00004E20
    func_end func_0807D414

    thumb_func_start func_0807D424
func_0807D424: @ 0x0807D424
    push {lr}
    movs r0, #7
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D442
    movs r0, #0xd
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0807D442
    movs r0, #1
    b .L0807D444
.L0807D442:
    movs r0, #0
.L0807D444:
    pop {r1}
    bx r1
    func_end func_0807D424

    thumb_func_start func_0807D448
func_0807D448: @ 0x0807D448
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #4
    mov r8, r0
    movs r2, #0
    movs r6, #0
    movs r4, #1
.L0807D458:
    adds r0, r4, #0
    str r2, [sp]
    bl GetUnit
    adds r5, r0, #0
    adds r7, r4, #1
    ldr r2, [sp]
    cmp r5, #0
    beq .L0807D4A8
    ldr r0, [r5]
    cmp r0, #0
    beq .L0807D4A8
    ldr r0, [r5, #0xc]
    movs r1, #4
    ands r0, r1
    cmp r0, #0
    bne .L0807D4A8
    lsls r0, r2, #1
    mov r2, r8
    adds r1, r0, r2
    ldrh r0, [r1]
    cmp r0, #0
    beq .L0807D4A6
    adds r4, r1, #0
.L0807D488:
    ldr r0, [r5]
    ldrh r1, [r4]
    ldrb r0, [r0, #4]
    ldrb r2, [r4]
    cmp r0, r2
    bne .L0807D49E
    lsls r0, r1, #0x18
    lsrs r0, r0, #0x18
    bl func_080A01DC
    adds r6, r6, r0
.L0807D49E:
    adds r4, #2
    ldrh r0, [r4]
    cmp r0, #0
    bne .L0807D488
.L0807D4A6:
    movs r2, #0
.L0807D4A8:
    adds r4, r7, #0
    cmp r4, #0x3f
    ble .L0807D458
    lsls r0, r6, #0x10
    lsrs r0, r0, #0x10
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0807D448

    thumb_func_start func_0807D4C0
func_0807D4C0: @ 0x0807D4C0
    push {r4, lr}
    ldr r0, .L0807D4DC @ =0x08CB8984
    bl func_0807D448
    adds r4, r0, #0
    ldr r0, .L0807D4E0 @ =0x08CB898E
    bl func_0807D448
    lsls r4, r4, #0x10
    lsls r0, r0, #0x10
    cmp r4, r0
    bhi .L0807D4E4
    movs r0, #0
    b .L0807D4E6
    .align 2, 0
.L0807D4DC: .4byte 0x08CB8984
.L0807D4E0: .4byte 0x08CB898E
.L0807D4E4:
    movs r0, #1
.L0807D4E6:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0807D4C0

    thumb_func_start func_0807D4EC
func_0807D4EC: @ 0x0807D4EC
    push {r4, lr}
    movs r0, #9
    bl CheckFlag
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    rsbs r1, r0, #0
    orrs r1, r0
    lsrs r4, r1, #0x1f
    movs r0, #0xa
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D50C
    adds r4, #1
.L0807D50C:
    movs r0, #0xb
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D51A
    adds r4, #1
.L0807D51A:
    movs r0, #0
    cmp r4, #1
    bgt .L0807D522
    movs r0, #1
.L0807D522:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0807D4EC

    thumb_func_start func_0807D528
func_0807D528: @ 0x0807D528
    push {r4, lr}
    movs r0, #9
    bl CheckFlag
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    rsbs r1, r0, #0
    orrs r1, r0
    lsrs r4, r1, #0x1f
    movs r0, #0xa
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D548
    adds r4, #1
.L0807D548:
    movs r0, #0xb
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D556
    adds r4, #1
.L0807D556:
    movs r0, #0xc
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D564
    adds r4, #1
.L0807D564:
    movs r0, #0xd
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D572
    adds r4, #1
.L0807D572:
    movs r0, #0xe
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D580
    adds r4, #1
.L0807D580:
    movs r0, #0xf
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D58E
    adds r4, #1
.L0807D58E:
    movs r0, #0x10
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D59C
    adds r4, #1
.L0807D59C:
    movs r0, #0x11
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D5AA
    adds r4, #1
.L0807D5AA:
    cmp r4, #3
    ble .L0807D5B2
    movs r0, #0
    b .L0807D5B4
.L0807D5B2:
    movs r0, #1
.L0807D5B4:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0807D528

    thumb_func_start func_0807D5BC
func_0807D5BC: @ 0x0807D5BC
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807D600
    movs r0, #0x5b
    bl GetUnitFromCharId
    movs r1, #0x10
    ldrsb r1, [r0, r1]
    lsls r1, r1, #4
    ldr r3, .L0807D608 @ =gBmSt
    movs r5, #0xc
    ldrsh r2, [r3, r5]
    subs r2, #8
    subs r1, r1, r2
    movs r2, #0x11
    ldrsb r2, [r0, r2]
    lsls r2, r2, #4
    movs r5, #0xe
    ldrsh r0, [r3, r5]
    subs r0, #8
    subs r2, r2, r0
    adds r0, r4, #0
    bl func_08020D6C
    adds r1, r4, #0
    adds r1, #0x4d
    movs r0, #1
    strb r0, [r1]
.L0807D600:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807D608: .4byte gBmSt
    func_end func_0807D5BC

    thumb_func_start func_0807D60C
func_0807D60C: @ 0x0807D60C
    push {r4, lr}
    adds r4, r0, #0
    bl GetGameTime
    movs r2, #1
    ands r0, r2
    cmp r0, #0
    bne .L0807D63E
    adds r1, r4, #0
    adds r1, #0x4c
    ldrh r0, [r1]
    adds r0, #1
    strh r0, [r1]
    ldr r1, .L0807D634 @ =gBmSt
    ands r0, r2
    cmp r0, #0
    beq .L0807D638
    ldrh r0, [r4, #0x2c]
    subs r0, #1
    b .L0807D63C
    .align 2, 0
.L0807D634: .4byte gBmSt
.L0807D638:
    ldrh r0, [r4, #0x2c]
    adds r0, #1
.L0807D63C:
    strh r0, [r1, #0xc]
.L0807D63E:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807D60C

    thumb_func_start func_0807D644
func_0807D644: @ 0x0807D644
    push {lr}
    adds r0, #0x5e
    movs r1, #4
    ldrh r0, [r0]
    ands r1, r0
    cmp r1, #0
    bne .L0807D674
    ldr r0, .L0807D678 @ =0x08CBB47C
    movs r1, #0
    bl Proc_Start
    ldr r1, .L0807D67C @ =gBmSt
    movs r2, #0xc
    ldrsh r1, [r1, r2]
    str r1, [r0, #0x2c]
    ldr r0, .L0807D680 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0807D674
    ldr r0, .L0807D684 @ =0x0000026A
    bl m4aSongNumStart
.L0807D674:
    pop {r0}
    bx r0
    .align 2, 0
.L0807D678: .4byte 0x08CBB47C
.L0807D67C: .4byte gBmSt
.L0807D680: .4byte gPlaySt
.L0807D684: .4byte 0x0000026A
    func_end func_0807D644

    thumb_func_start func_0807D688
func_0807D688: @ 0x0807D688
    push {lr}
    ldr r0, .L0807D6AC @ =0x08CBB47C
    bl Proc_EndEach
    ldr r2, .L0807D6B0 @ =gBmSt
    ldrh r0, [r2, #0xc]
    adds r0, #0xf
    movs r3, #0x10
    rsbs r3, r3, #0
    adds r1, r3, #0
    ands r0, r1
    strh r0, [r2, #0xc]
    movs r0, #4
    bl Sound_FadeOutSE
    pop {r0}
    bx r0
    .align 2, 0
.L0807D6AC: .4byte 0x08CBB47C
.L0807D6B0: .4byte gBmSt
    func_end func_0807D688

    thumb_func_start func_0807D6B4
func_0807D6B4: @ 0x0807D6B4
    push {r4, lr}
    adds r4, r0, #0
    bl ColorFadeTick_thm
    bl EnablePalSync
    adds r1, r4, #0
    adds r1, #0x4c
    ldrh r0, [r1]
    subs r0, #1
    strh r0, [r1]
    lsls r0, r0, #0x10
    cmp r0, #0
    bge .L0807D6D6
    adds r0, r4, #0
    bl Proc_Break
.L0807D6D6:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807D6B4

    thumb_func_start func_0807D6DC
func_0807D6DC: @ 0x0807D6DC
    bx lr
    func_end func_0807D6DC

    thumb_func_start func_0807D6E0
func_0807D6E0: @ 0x0807D6E0
    push {lr}
    adds r2, r0, #0
    adds r2, #0x4c
    movs r1, #0xf
    strh r1, [r2]
    bl func_0807D6B4
    pop {r0}
    bx r0
    func_end func_0807D6E0

    thumb_func_start func_0807D6F4
func_0807D6F4: @ 0x0807D6F4
    push {lr}
    ldr r2, .L0807D70C @ =gFadeComponentStep
    movs r1, #0xff
    strb r1, [r2, #0x1b]
    adds r2, r0, #0
    adds r2, #0x4c
    movs r1, #0xf
    strh r1, [r2]
    bl func_0807D6B4
    pop {r0}
    bx r0
    .align 2, 0
.L0807D70C: .4byte gFadeComponentStep
    func_end func_0807D6F4

    thumb_func_start func_0807D710
func_0807D710: @ 0x0807D710
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807D75E
    movs r0, #0x85
    bl GetUnitFromCharId
    adds r4, r0, #0
    ldrb r0, [r4, #0xb]
    adds r0, #0x40
    strb r0, [r4, #0xb]
    bl RefreshUnitSprites
    ldrb r0, [r4, #0xb]
    subs r0, #0x40
    strb r0, [r4, #0xb]
    ldr r0, .L0807D764 @ =0x02022C00
    adds r1, r0, #0
    subs r1, #0x40
    movs r2, #8
    bl CpuFastSet
    movs r0, #1
    bl ColorFadeSetupFromColorToWhite
    bl ColorFadeInit
    ldr r1, .L0807D768 @ =gFadeComponentStep
    movs r0, #1
    strb r0, [r1, #0x1b]
    ldr r0, .L0807D76C @ =0x08CBB48C
    adds r1, r5, #0
    bl Proc_Start
.L0807D75E:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807D764: .4byte 0x02022C00
.L0807D768: .4byte gFadeComponentStep
.L0807D76C: .4byte 0x08CBB48C
    func_end func_0807D710

    thumb_func_start func_0807D770
func_0807D770: @ 0x0807D770
    push {lr}
    adds r0, #0x5e
    movs r1, #4
    ldrh r0, [r0]
    ands r1, r0
    cmp r1, #0
    bne .L0807D784
    ldr r0, .L0807D788 @ =0x08CBB48C
    bl Proc_BreakEach
.L0807D784:
    pop {r0}
    bx r0
    .align 2, 0
.L0807D788: .4byte 0x08CBB48C
    func_end func_0807D770

    thumb_func_start func_0807D78C
func_0807D78C: @ 0x0807D78C
    push {r4, lr}
    adds r0, #0x5e
    movs r1, #4
    ldrh r0, [r0]
    ands r1, r0
    cmp r1, #0
    bne .L0807D7AE
    movs r0, #0x84
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x56
    bl GetClassData
    str r0, [r4, #4]
    bl RefreshUnitSprites
.L0807D7AE:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807D78C

    thumb_func_start func_0807D7B4
func_0807D7B4: @ 0x0807D7B4
    push {r4, lr}
    adds r0, #0x5e
    movs r1, #4
    ldrh r0, [r0]
    ands r1, r0
    cmp r1, #0
    bne .L0807D7D8
    movs r0, #0x84
    bl GetUnitFromCharId
    adds r4, r0, #0
    bl HideUnitSprite
    adds r0, r4, #0
    bl StartMu
    bl StartMuDeathFade
.L0807D7D8:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807D7B4

    thumb_func_start func_0807D7E0
func_0807D7E0: @ 0x0807D7E0
    push {lr}
    movs r0, #0x70
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807D7FC
    ldr r0, .L0807D7F8 @ =0x08CDB3C8
    bl LoadUnit
    b .L0807D802
    .align 2, 0
.L0807D7F8: .4byte 0x08CDB3C8
.L0807D7FC:
    ldr r0, .L0807D808 @ =0x08CDB3E8
    bl LoadUnit
.L0807D802:
    pop {r0}
    bx r0
    .align 2, 0
.L0807D808: .4byte 0x08CDB3E8
    func_end func_0807D7E0

    thumb_func_start func_0807D80C
func_0807D80C: @ 0x0807D80C
    push {r4, lr}
    ldr r0, .L0807D830 @ =0x0203A3F0
    ldr r0, [r0]
    ldrb r4, [r0, #4]
    bl GetPlayerLeaderUnitId
    cmp r4, r0
    beq .L0807D838
    ldr r0, .L0807D834 @ =0x0203A470
    ldr r0, [r0]
    ldrb r4, [r0, #4]
    bl GetPlayerLeaderUnitId
    cmp r4, r0
    beq .L0807D838
    movs r0, #0
    b .L0807D83A
    .align 2, 0
.L0807D830: .4byte 0x0203A3F0
.L0807D834: .4byte 0x0203A470
.L0807D838:
    movs r0, #1
.L0807D83A:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0807D80C

    thumb_func_start func_0807D840
func_0807D840: @ 0x0807D840
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807D884
    movs r0, #0x44
    bl GetUnitFromCharId
    movs r1, #0x10
    ldrsb r1, [r0, r1]
    lsls r1, r1, #4
    ldr r3, .L0807D88C @ =gBmSt
    movs r5, #0xc
    ldrsh r2, [r3, r5]
    subs r2, #8
    subs r1, r1, r2
    movs r2, #0x11
    ldrsb r2, [r0, r2]
    lsls r2, r2, #4
    movs r5, #0xe
    ldrsh r0, [r3, r5]
    subs r0, #8
    subs r2, r2, r0
    adds r0, r4, #0
    bl func_08020D6C
    adds r1, r4, #0
    adds r1, #0x4d
    movs r0, #1
    strb r0, [r1]
.L0807D884:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807D88C: .4byte gBmSt
    func_end func_0807D840

    thumb_func_start func_0807D890
func_0807D890: @ 0x0807D890
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r6, r0, #0
    adds r1, r6, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807D8C6
    ldr r0, .L0807D8D0 @ =gBmSt
    movs r1, #0xc
    ldrsh r5, [r0, r1]
    movs r1, #0x7f
    subs r1, r1, r5
    movs r2, #0xe
    ldrsh r4, [r0, r2]
    movs r2, #0x18
    subs r2, r2, r4
    movs r3, #0x87
    subs r3, r3, r5
    movs r0, #0x30
    subs r0, r0, r4
    str r0, [sp]
    adds r0, r6, #0
    bl func_080210E4
.L0807D8C6:
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0807D8D0: .4byte gBmSt
    func_end func_0807D890

    thumb_func_start func_0807D8D4
func_0807D8D4: @ 0x0807D8D4
    push {lr}
    adds r0, #0x5e
    movs r1, #4
    ldrh r0, [r0]
    ands r1, r0
    cmp r1, #0
    bne .L0807D8E6
    bl func_0802114C
.L0807D8E6:
    pop {r0}
    bx r0
    func_end func_0807D8D4

    thumb_func_start func_0807D8EC
func_0807D8EC: @ 0x0807D8EC
    push {lr}
    adds r2, r0, #0
    adds r1, r2, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807D904
    adds r0, r2, #0
    bl StartSwingSwordfx
.L0807D904:
    pop {r0}
    bx r0
    func_end func_0807D8EC

    thumb_func_start func_0807D908
func_0807D908: @ 0x0807D908
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807D93E
    movs r0, #0xda
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r1, #0x10
    ldrsb r1, [r4, r1]
    movs r2, #0x11
    ldrsb r2, [r4, r2]
    adds r0, r5, #0
    bl NinianStartTransformToHuman
    adds r0, r4, #0
    bl ClearUnit
    bl RefreshUnitSprites
    bl RefreshEntityMaps
.L0807D93E:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0807D908

    thumb_func_start func_0807D944
func_0807D944: @ 0x0807D944
    push {lr}
    movs r0, #0xda
    bl GetUnitFromCharId
    bl HideUnitSprite
    pop {r0}
    bx r0
    func_end func_0807D944

    thumb_func_start func_0807D954
func_0807D954: @ 0x0807D954
    push {r4, r5, r6, lr}
    sub sp, #8
    adds r0, #0x5e
    movs r1, #4
    ldrh r0, [r0]
    ands r1, r0
    lsls r1, r1, #0x10
    lsrs r6, r1, #0x10
    cmp r6, #0
    bne .L0807D9AA
    movs r0, #0xda
    bl GetUnitFromCharId
    movs r4, #0x10
    ldrsb r4, [r0, r4]
    lsls r4, r4, #4
    ldr r2, .L0807D9B4 @ =gBmSt
    movs r3, #0xc
    ldrsh r1, [r2, r3]
    subs r4, r4, r1
    adds r4, #8
    movs r5, #0x11
    ldrsb r5, [r0, r5]
    lsls r5, r5, #4
    movs r1, #0xe
    ldrsh r0, [r2, r1]
    subs r5, r5, r0
    ldr r0, .L0807D9B8 @ =0x081BE108
    ldr r1, .L0807D9BC @ =0x06013000
    bl Decompress
    ldr r0, .L0807D9C0 @ =0x081BE4D8
    ldr r3, .L0807D9C4 @ =0x0000C180
    str r6, [sp]
    str r6, [sp, #4]
    adds r1, r4, #0
    adds r2, r5, #0
    bl StartSpriteAnimProc
    ldr r0, .L0807D9C8 @ =func_0807D944
    movs r1, #1
    bl CallDelayed
.L0807D9AA:
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0807D9B4: .4byte gBmSt
.L0807D9B8: .4byte 0x081BE108
.L0807D9BC: .4byte 0x06013000
.L0807D9C0: .4byte 0x081BE4D8
.L0807D9C4: .4byte 0x0000C180
.L0807D9C8: .4byte func_0807D944
    func_end func_0807D954

    thumb_func_start func_0807D9CC
func_0807D9CC: @ 0x0807D9CC
    push {lr}
    movs r0, #0xda
    bl GetUnitFromCharId
    cmp r0, #0
    beq .L0807D9E0
    bl ShowUnitSprite
    bl EndEachSpriteAnimProc
.L0807D9E0:
    pop {r0}
    bx r0
    func_end func_0807D9CC

    thumb_func_start func_0807D9E4
func_0807D9E4: @ 0x0807D9E4
    push {r4, lr}
    movs r0, #9
    bl GetUnitFromCharId
    adds r4, r0, #0
    bl func_08079D20
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807DA0C
    ldr r0, [r4, #4]
    ldrb r0, [r0, #4]
    cmp r0, #0x13
    bne .L0807DA0C
    movs r0, #8
    ldrsb r0, [r4, r0]
    cmp r0, #4
    ble .L0807DA0C
    movs r0, #1
    b .L0807DA0E
.L0807DA0C:
    movs r0, #0
.L0807DA0E:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_0807D9E4

    thumb_func_start func_0807DA14
func_0807DA14: @ 0x0807DA14
    push {r4, r5, r6, lr}
    movs r0, #9
    bl GetUnitFromCharId
    adds r6, r0, #0
    movs r5, #0
    ldrh r4, [r6, #0x1e]
    cmp r4, #0
    beq .L0807DA5E
.L0807DA26:
    adds r0, r4, #0
    bl GetItemAttributes
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L0807DA46
    adds r0, r6, #0
    adds r1, r4, #0
    bl CanUnitUseWeaponNow
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807DA46
    movs r0, #1
    b .L0807DA60
.L0807DA46:
    adds r0, r5, #1
    lsls r0, r0, #0x18
    lsrs r5, r0, #0x18
    cmp r5, #4
    bhi .L0807DA5E
    lsls r1, r5, #1
    adds r0, r6, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r4, [r0]
    cmp r4, #0
    bne .L0807DA26
.L0807DA5E:
    movs r0, #0
.L0807DA60:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_0807DA14

    thumb_func_start func_0807DA68
func_0807DA68: @ 0x0807DA68
    push {lr}
    movs r0, #0x37
    bl GetUnitFromCharId
    adds r1, r0, #0
    movs r0, #0x10
    ldrsb r0, [r1, r0]
    cmp r0, #1
    bgt .L0807DA86
    movs r0, #0x11
    ldrsb r0, [r1, r0]
    cmp r0, #1
    bgt .L0807DA86
    movs r0, #1
    b .L0807DA88
.L0807DA86:
    movs r0, #0
.L0807DA88:
    pop {r1}
    bx r1
    func_end func_0807DA68

    thumb_func_start func_0807DA8C
func_0807DA8C: @ 0x0807DA8C
    push {lr}
    movs r0, #9
    bl GetUnitFromCharId
    bl GetUnitCurrentHp
    movs r1, #0
    cmp r0, #0
    bne .L0807DAA0
    movs r1, #1
.L0807DAA0:
    adds r0, r1, #0
    pop {r1}
    bx r1
    func_end func_0807DA8C

    thumb_func_start func_0807DAA8
func_0807DAA8: @ 0x0807DAA8
    push {lr}
    movs r0, #0x37
    bl GetUnitFromCharId
    bl GetUnitCurrentHp
    movs r1, #0
    cmp r0, #0
    bne .L0807DABC
    movs r1, #1
.L0807DABC:
    adds r0, r1, #0
    pop {r1}
    bx r1
    func_end func_0807DAA8

    thumb_func_start func_0807DAC4
func_0807DAC4: @ 0x0807DAC4
    push {r4, r5, r6, lr}
    sub sp, #8
    movs r6, #9
    movs r5, #1
.L0807DACC:
    adds r0, r5, #0
    bl GetUnit
    adds r4, r0, #0
    cmp r4, #0
    beq .L0807DB64
    ldr r0, [r4]
    cmp r0, #0
    beq .L0807DB64
    ldrb r0, [r0, #4]
    cmp r0, r6
    bne .L0807DB64
    lsls r0, r6, #0x18
    lsrs r0, r0, #0x18
    movs r1, #0
    movs r2, #6
    bl func_0809FEE8
    adds r0, r4, #0
    bl UnitKill
    adds r0, r4, #0
    movs r1, #0
    bl SetUnitHp
    ldr r0, .L0807DB5C @ =0x0203A3F0
    ldrb r1, [r0, #0xb]
    ldrb r2, [r4, #0xb]
    cmp r1, r2
    bne .L0807DB10
    adds r1, r4, #0
    movs r2, #0x48
    bl memcpy
.L0807DB10:
    ldr r0, .L0807DB60 @ =0x0203A470
    ldrb r1, [r0, #0xb]
    ldrb r2, [r4, #0xb]
    cmp r1, r2
    bne .L0807DB22
    adds r1, r4, #0
    movs r2, #0x48
    bl memcpy
.L0807DB22:
    ldr r0, [r4, #0xc]
    movs r1, #0x20
    ands r0, r1
    cmp r0, #0
    beq .L0807DB3A
    ldrb r0, [r4, #0x1b]
    bl GetUnit
    movs r1, #0
    movs r2, #0
    bl UnitDrop
.L0807DB3A:
    ldr r0, [r4, #0xc]
    movs r1, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L0807DB6A
    adds r0, r4, #0
    mov r1, sp
    add r2, sp, #4
    bl UnitGetDeathDropLocation
    ldr r1, [sp]
    ldr r2, [sp, #4]
    adds r0, r4, #0
    bl UnitDrop
    b .L0807DB6A
    .align 2, 0
.L0807DB5C: .4byte 0x0203A3F0
.L0807DB60: .4byte 0x0203A470
.L0807DB64:
    adds r5, #1
    cmp r5, #0x3f
    ble .L0807DACC
.L0807DB6A:
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_0807DAC4

    thumb_func_start func_0807DB74
func_0807DB74: @ 0x0807DB74
    push {lr}
    bl func_0807A304
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807DB98
    movs r1, #0
    ldr r0, .L0807DB94 @ =gBmMapTerrain
    ldr r0, [r0]
    ldr r0, [r0, #8]
    ldrb r0, [r0, #5]
    cmp r0, #0x25
    bne .L0807DB90
    movs r1, #1
.L0807DB90:
    adds r0, r1, #0
    b .L0807DB9A
    .align 2, 0
.L0807DB94: .4byte gBmMapTerrain
.L0807DB98:
    movs r0, #0
.L0807DB9A:
    pop {r1}
    bx r1
    func_end func_0807DB74

    thumb_func_start func_0807DBA0
func_0807DBA0: @ 0x0807DBA0
    push {r4, r5, lr}
    sub sp, #0x14
    ldr r1, .L0807DBD8 @ =0x083FC924
    mov r0, sp
    movs r2, #0x14
    bl memcpy
    movs r3, #0
    ldr r0, .L0807DBDC @ =gBmMapUnit
    ldr r4, [r0]
    mov r2, sp
    movs r5, #0xc0
.L0807DBB8:
    movs r0, #1
    ldrsb r0, [r2, r0]
    lsls r0, r0, #2
    adds r0, r0, r4
    movs r1, #0
    ldrsb r1, [r2, r1]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0807DBE0
    ands r0, r5
    cmp r0, #0
    bne .L0807DBE0
    movs r0, #1
    b .L0807DBEA
    .align 2, 0
.L0807DBD8: .4byte 0x083FC924
.L0807DBDC: .4byte gBmMapUnit
.L0807DBE0:
    adds r2, #2
    adds r3, #1
    cmp r3, #8
    ble .L0807DBB8
    movs r0, #0
.L0807DBEA:
    add sp, #0x14
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_0807DBA0

    thumb_func_start func_0807DBF4
func_0807DBF4: @ 0x0807DBF4
    push {r4, lr}
    movs r0, #0x27
    bl GetUnitFromCharId
    adds r4, r0, #0
    movs r0, #0x8c
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r4, #0
    bl UnitAddItem
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807DBF4

    thumb_func_start func_0807DC14
func_0807DC14: @ 0x0807DC14
    push {lr}
    adds r0, #0x60
    movs r1, #0
    strb r1, [r0]
    strb r1, [r0, #1]
    strb r1, [r0, #2]
    strh r1, [r0, #4]
    movs r0, #0x80
    movs r1, #2
    movs r2, #1
    bl InitTalk
    pop {r0}
    bx r0
    func_end func_0807DC14

    thumb_func_start func_0807DC30
func_0807DC30: @ 0x0807DC30
    adds r3, r0, #0
    ldr r1, .L0807DC48 @ =0x08CBF3AC
    ldr r0, [r1]
    cmp r0, #0
    beq .L0807DC56
    adds r2, r1, #0
.L0807DC3C:
    ldr r0, [r2]
    cmp r3, r0
    bne .L0807DC4C
    ldr r0, [r1, #4]
    b .L0807DC58
    .align 2, 0
.L0807DC48: .4byte 0x08CBF3AC
.L0807DC4C:
    adds r1, #8
    adds r2, #8
    ldr r0, [r1]
    cmp r0, #0
    bne .L0807DC3C
.L0807DC56:
    movs r0, #0
.L0807DC58:
    bx lr
    func_end func_0807DC30

    thumb_func_start func_0807DC5C
func_0807DC5C: @ 0x0807DC5C
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    adds r5, r6, #0
    adds r5, #0x60
    adds r1, r6, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L0807DC7A
    bl EndTalk
    movs r0, #0
    b .L0807DD8E
.L0807DC7A:
    bl IsTalkActive
    lsls r0, r0, #0x18
    asrs r4, r0, #0x18
    cmp r4, #0
    beq .L0807DC88
    b .L0807DD8C
.L0807DC88:
    ldrb r0, [r5]
    cmp r0, #1
    beq .L0807DCF0
    cmp r0, #1
    bgt .L0807DC98
    cmp r0, #0
    beq .L0807DCA2
    b .L0807DD8C
.L0807DC98:
    cmp r0, #2
    beq .L0807DD18
    cmp r0, #3
    beq .L0807DD56
    b .L0807DD8C
.L0807DCA2:
    movs r6, #1
    ldrb r0, [r5, #1]
    cmp r0, #0
    beq .L0807DCE4
    adds r6, r0, #0
    b .L0807DCE4
.L0807DCAE:
    adds r0, r6, #0
    bl GetUnit
    adds r4, r0, #0
    cmp r4, #0
    beq .L0807DCE2
    ldr r2, [r4]
    cmp r2, #0
    beq .L0807DCE2
    ldr r0, [r4, #0xc]
    ldr r1, .L0807DCEC @ =0x0001000C
    ands r0, r1
    cmp r0, #0
    bne .L0807DCE2
    ldrb r0, [r2, #4]
    strb r0, [r5, #2]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #1
    beq .L0807DCE2
    cmp r0, #2
    beq .L0807DCE2
    cmp r0, #0x2d
    beq .L0807DCE2
    cmp r0, #0x26
    bne .L0807DD48
.L0807DCE2:
    adds r6, #1
.L0807DCE4:
    cmp r6, #0x3f
    ble .L0807DCAE
    movs r0, #0
    b .L0807DD8E
    .align 2, 0
.L0807DCEC: .4byte 0x0001000C
.L0807DCF0:
    ldrb r0, [r5, #2]
    bl GetUnitFromCharId
    adds r4, r0, #0
    cmp r4, #0
    beq .L0807DD38
    movs r1, #0x10
    ldrsb r1, [r4, r1]
    movs r2, #0x11
    ldrsb r2, [r4, r2]
    adds r0, r6, #0
    bl EnsureCameraOntoPosition
    movs r0, #0x10
    ldrsb r0, [r4, r0]
    movs r1, #0x11
    ldrsb r1, [r4, r1]
    bl SetMapCursorPosition
    b .L0807DD38
.L0807DD18:
    ldr r4, .L0807DD40 @ =0x08B907C0
    adds r0, r4, #0
    bl Proc_Find
    cmp r0, #0
    beq .L0807DD38
    bl ClearTalkBubble
    ldr r1, .L0807DD44 @ =StartFaceFadeOut
    adds r0, r4, #0
    bl Proc_ForEach
    adds r0, r6, #0
    movs r1, #8
    bl StartTemporaryLock
.L0807DD38:
    ldrb r0, [r5]
    adds r0, #1
    strb r0, [r5]
    b .L0807DD8C
    .align 2, 0
.L0807DD40: .4byte 0x08B907C0
.L0807DD44: .4byte StartFaceFadeOut
.L0807DD48:
    ldrb r0, [r5, #2]
    bl func_0807DC30
    strh r0, [r5, #4]
    adds r0, r6, #1
    strb r0, [r5, #1]
    b .L0807DD38
.L0807DD56:
    ldrh r0, [r5, #4]
    cmp r0, #0
    beq .L0807DD8A
    bl func_08007F64
    bl func_080097FC
    bl func_08009798
    bl ClearTalk
    ldrh r0, [r5, #4]
    bl DecodeMsg
    adds r2, r0, #0
    movs r0, #0xa
    movs r1, #0xe
    movs r3, #0
    bl StartTalkExt
    movs r0, #1
    bl func_080080F4
    movs r0, #1
    bl func_08008E28
.L0807DD8A:
    strb r4, [r5]
.L0807DD8C:
    movs r0, #1
.L0807DD8E:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_0807DC5C

    thumb_func_start func_0807DD94
func_0807DD94: @ 0x0807DD94
    push {lr}
    sub sp, #4
    movs r0, #0
    str r0, [sp]
    movs r1, #0xc0
    lsls r1, r1, #0x13
    ldr r2, .L0807DDC4 @ =0x01000008
    mov r0, sp
    bl CpuFastSet
    ldr r0, .L0807DDC8 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L0807DDCC @ =gBg1Tm
    movs r1, #0
    bl TmFill
    movs r0, #3
    bl EnableBgSync
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L0807DDC4: .4byte 0x01000008
.L0807DDC8: .4byte gBg0Tm
.L0807DDCC: .4byte gBg1Tm
    func_end func_0807DD94

    thumb_func_start func_0807DDD0
func_0807DDD0: @ 0x0807DDD0
    push {lr}
    bl func_0800F0C8
    bl func_0800F164
    bl RefreshEntityMaps
    bl RefreshUnitSprites
    bl RenderMap
    pop {r0}
    bx r0
    func_end func_0807DDD0

    thumb_func_start func_0807DDEC
func_0807DDEC: @ 0x0807DDEC
    push {lr}
    ldr r0, .L0807DE10 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #3
    bne .L0807DE14
    bl func_0807A1F8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807DE14
    movs r0, #7
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0807DE14
    movs r0, #1
    b .L0807DE16
    .align 2, 0
.L0807DE10: .4byte gPlaySt
.L0807DE14:
    movs r0, #0
.L0807DE16:
    pop {r1}
    bx r1
    func_end func_0807DDEC

    thumb_func_start func_0807DE1C
func_0807DE1C: @ 0x0807DE1C
    push {r4, r5, r6, r7, lr}
    sub sp, #0x2c
    add r0, sp, #0x10
    ldr r1, .L0807DEA0 @ =0x083FC938
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
    movs r7, #0
    movs r6, #1
    add r5, sp, #0x10
.L0807DE36:
    adds r0, r6, #0
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L0807DE8C
    ldr r0, [r1]
    cmp r0, #0
    beq .L0807DE8C
    ldrb r4, [r0, #4]
    cmp r4, #1
    beq .L0807DE8C
    cmp r4, #2
    beq .L0807DE8C
    cmp r4, #0x2d
    beq .L0807DE8C
    cmp r4, #0x26
    beq .L0807DE8C
    cmp r4, #0x27
    beq .L0807DE8C
    ldr r1, [r1, #0xc]
    ldr r0, .L0807DEA4 @ =0x0001000C
    ands r1, r0
    cmp r1, #0
    bne .L0807DE8C
    movs r2, #0
    ldrsb r2, [r5, r2]
    movs r3, #1
    ldrsb r3, [r5, r3]
    str r2, [sp]
    movs r0, #1
    ldrsb r0, [r5, r0]
    str r0, [sp, #4]
    str r1, [sp, #8]
    str r1, [sp, #0xc]
    adds r0, r4, #0
    movs r1, #0
    bl EventLoadUnit
    adds r5, #4
    adds r7, #1
    cmp r7, #6
    bgt .L0807DE92
.L0807DE8C:
    adds r6, #1
    cmp r6, #0x3f
    ble .L0807DE36
.L0807DE92:
    bl RefreshUnitSprites
    add sp, #0x2c
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0807DEA0: .4byte 0x083FC938
.L0807DEA4: .4byte 0x0001000C
    func_end func_0807DE1C

    thumb_func_start func_0807DEA8
func_0807DEA8: @ 0x0807DEA8
    push {r4, r5, r6, r7, lr}
    sub sp, #0x28
    adds r6, r0, #0
    add r2, sp, #0x1c
    adds r1, r2, #0
    ldr r0, .L0807DECC @ =0x083FC954
    ldm r0!, {r3, r4, r5}
    stm r1!, {r3, r4, r5}
    ldr r0, .L0807DED0 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #3
    bne .L0807DED4
    movs r0, #2
    str r0, [sp, #0x10]
    movs r0, #0x2d
    str r0, [sp, #0x14]
    movs r0, #1
    b .L0807DEDE
    .align 2, 0
.L0807DECC: .4byte 0x083FC954
.L0807DED0: .4byte gPlaySt
.L0807DED4:
    movs r0, #1
    str r0, [sp, #0x10]
    movs r0, #0x2d
    str r0, [sp, #0x14]
    movs r0, #2
.L0807DEDE:
    str r0, [sp, #0x18]
    adds r1, r6, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807DF1C
    adds r4, r2, #0
    add r7, sp, #0x10
    movs r5, #2
.L0807DEF4:
    ldm r7!, {r0}
    movs r2, #0
    ldrsb r2, [r4, r2]
    movs r3, #1
    ldrsb r3, [r4, r3]
    movs r1, #2
    ldrsb r1, [r4, r1]
    str r1, [sp]
    movs r1, #3
    ldrsb r1, [r4, r1]
    str r1, [sp, #4]
    movs r1, #0
    str r1, [sp, #8]
    str r6, [sp, #0xc]
    bl EventLoadUnit
    adds r4, #4
    subs r5, #1
    cmp r5, #0
    bge .L0807DEF4
.L0807DF1C:
    add sp, #0x28
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0807DEA8

    thumb_func_start func_0807DF24
func_0807DF24: @ 0x0807DF24
    push {r4, r5, lr}
    sub sp, #0x1c
    adds r5, r0, #0
    add r0, sp, #0x10
    ldr r1, .L0807DFD4 @ =0x083FC960
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    adds r1, r5, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    cmp r4, #0
    bne .L0807DFCC
    add r0, sp, #0x10
    movs r2, #0
    ldrsb r2, [r0, r2]
    movs r3, #1
    ldrsb r3, [r0, r3]
    ldrb r0, [r0, #2]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    str r0, [sp]
    add r0, sp, #0x10
    ldrb r0, [r0, #3]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    str r0, [sp, #4]
    str r4, [sp, #8]
    str r5, [sp, #0xc]
    movs r0, #0x27
    movs r1, #0
    bl EventLoadUnit
    add r0, sp, #0x10
    movs r2, #4
    ldrsb r2, [r0, r2]
    movs r3, #5
    ldrsb r3, [r0, r3]
    ldrb r0, [r0, #6]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    str r0, [sp]
    add r0, sp, #0x10
    ldrb r0, [r0, #7]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    str r0, [sp, #4]
    str r4, [sp, #8]
    str r5, [sp, #0xc]
    movs r0, #0x26
    movs r1, #0
    bl EventLoadUnit
    ldr r1, .L0807DFD8 @ =gPlaySt
    adds r1, #0x2b
    movs r4, #1
    adds r0, r4, #0
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L0807DFCC
    add r0, sp, #0x10
    movs r2, #8
    ldrsb r2, [r0, r2]
    movs r3, #9
    ldrsb r3, [r0, r3]
    ldrb r0, [r0, #0xa]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    str r0, [sp]
    add r0, sp, #0x10
    ldrb r0, [r0, #0xb]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    str r0, [sp, #4]
    str r4, [sp, #8]
    str r5, [sp, #0xc]
    movs r0, #0xcd
    movs r1, #0x51
    bl EventLoadUnit
.L0807DFCC:
    add sp, #0x1c
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807DFD4: .4byte 0x083FC960
.L0807DFD8: .4byte gPlaySt
    func_end func_0807DF24

    thumb_func_start func_0807DFDC
func_0807DFDC: @ 0x0807DFDC
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x20
    adds r7, r0, #0
    movs r0, #0
    mov r8, r0
    add r1, sp, #0x10
    ldr r0, .L0807E07C @ =0x083FC96C
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldr r0, [r0]
    str r0, [r1]
    adds r1, r7, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807E070
    movs r6, #1
    add r5, sp, #0x10
.L0807E008:
    adds r0, r6, #0
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L0807E066
    ldr r0, [r1]
    cmp r0, #0
    beq .L0807E066
    ldrb r4, [r0, #4]
    cmp r4, #1
    beq .L0807E066
    cmp r4, #2
    beq .L0807E066
    cmp r4, #0x2d
    beq .L0807E066
    cmp r4, #0x26
    beq .L0807E066
    cmp r4, #0x27
    beq .L0807E066
    ldr r1, [r1, #0xc]
    ldr r0, .L0807E080 @ =0x0001000C
    ands r1, r0
    cmp r1, #0
    bne .L0807E066
    movs r2, #0
    ldrsb r2, [r5, r2]
    movs r3, #1
    ldrsb r3, [r5, r3]
    movs r0, #2
    ldrsb r0, [r5, r0]
    str r0, [sp]
    movs r0, #3
    ldrsb r0, [r5, r0]
    str r0, [sp, #4]
    str r1, [sp, #8]
    str r7, [sp, #0xc]
    adds r0, r4, #0
    movs r1, #0
    bl EventLoadUnit
    adds r5, #4
    movs r0, #1
    add r8, r0
    mov r2, r8
    cmp r2, #3
    bgt .L0807E06C
.L0807E066:
    adds r6, #1
    cmp r6, #0x3f
    ble .L0807E008
.L0807E06C:
    bl RefreshUnitSprites
.L0807E070:
    add sp, #0x20
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0807E07C: .4byte 0x083FC96C
.L0807E080: .4byte 0x0001000C
    func_end func_0807DFDC

    thumb_func_start func_0807E084
func_0807E084: @ 0x0807E084
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x1c
    mov r8, r0
    movs r7, #0
    add r0, sp, #0x10
    ldr r1, .L0807E120 @ =0x083FC97C
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    mov r1, r8
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807E114
    movs r6, #1
    mov r5, sp
.L0807E0AA:
    adds r0, r6, #0
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L0807E10A
    ldr r0, [r1]
    cmp r0, #0
    beq .L0807E10A
    ldrb r4, [r0, #4]
    cmp r4, #1
    beq .L0807E10A
    cmp r4, #2
    beq .L0807E10A
    cmp r4, #0x2d
    beq .L0807E10A
    cmp r4, #0x26
    beq .L0807E10A
    cmp r4, #0x27
    beq .L0807E10A
    ldr r1, [r1, #0xc]
    ldr r0, .L0807E124 @ =0x0001000C
    ands r1, r0
    cmp r1, #0
    bne .L0807E10A
    cmp r7, #3
    ble .L0807E102
    movs r2, #0
    ldrsb r2, [r5, r2]
    movs r3, #1
    ldrsb r3, [r5, r3]
    movs r0, #2
    ldrsb r0, [r5, r0]
    str r0, [sp]
    movs r0, #3
    ldrsb r0, [r5, r0]
    str r0, [sp, #4]
    str r1, [sp, #8]
    mov r0, r8
    str r0, [sp, #0xc]
    adds r0, r4, #0
    movs r1, #0
    bl EventLoadUnit
.L0807E102:
    adds r5, #4
    adds r7, #1
    cmp r7, #6
    bgt .L0807E110
.L0807E10A:
    adds r6, #1
    cmp r6, #0x3f
    ble .L0807E0AA
.L0807E110:
    bl RefreshUnitSprites
.L0807E114:
    add sp, #0x1c
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0807E120: .4byte 0x083FC97C
.L0807E124: .4byte 0x0001000C
    func_end func_0807E084

    thumb_func_start func_0807E128
func_0807E128: @ 0x0807E128
    push {r4, r5, r6, r7, lr}
    sub sp, #0x28
    adds r6, r0, #0
    add r2, sp, #0x1c
    adds r1, r2, #0
    ldr r0, .L0807E15C @ =0x083FC988
    ldm r0!, {r3, r4, r5}
    stm r1!, {r3, r4, r5}
    adds r1, r6, #0
    adds r1, #0x5e
    movs r0, #4
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L0807E1A2
    ldr r0, .L0807E160 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #3
    bne .L0807E164
    movs r0, #2
    str r0, [sp, #0x10]
    movs r0, #0x2d
    str r0, [sp, #0x14]
    movs r0, #1
    b .L0807E16E
    .align 2, 0
.L0807E15C: .4byte 0x083FC988
.L0807E160: .4byte gPlaySt
.L0807E164:
    movs r0, #1
    str r0, [sp, #0x10]
    movs r0, #0x2d
    str r0, [sp, #0x14]
    movs r0, #2
.L0807E16E:
    str r0, [sp, #0x18]
    adds r4, r2, #0
    add r7, sp, #0x10
    movs r5, #2
.L0807E176:
    ldm r7!, {r0}
    movs r2, #0
    ldrsb r2, [r4, r2]
    movs r3, #1
    ldrsb r3, [r4, r3]
    movs r1, #2
    ldrsb r1, [r4, r1]
    str r1, [sp]
    movs r1, #3
    ldrsb r1, [r4, r1]
    str r1, [sp, #4]
    movs r1, #0
    str r1, [sp, #8]
    str r6, [sp, #0xc]
    bl EventLoadUnit
    adds r4, #4
    subs r5, #1
    cmp r5, #0
    bge .L0807E176
    bl RefreshUnitSprites
.L0807E1A2:
    add sp, #0x28
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0807E128

    thumb_func_start func_0807E1AC
func_0807E1AC: @ 0x0807E1AC
    push {lr}
    movs r0, #0x27
    bl GetUnitFromCharId
    movs r1, #0
    bl func_08032DD4
    pop {r0}
    bx r0
    func_end func_0807E1AC

    thumb_func_start func_0807E1C0
func_0807E1C0: @ 0x0807E1C0
    push {r4, r5, lr}
    ldr r5, .L0807E240 @ =0x08CE08F8
    ldr r0, .L0807E244 @ =gBmMapOther
    ldr r0, [r0]
    movs r1, #0
    bl BmMapFill
    movs r0, #0x27
    bl GetUnitFromCharId
    adds r1, r0, #0
    ldr r0, .L0807E248 @ =0x08CE0978
    bl FakeLoadUnit
    movs r0, #1
    bl GetUnitFromCharId
    adds r1, r0, #0
    ldr r0, .L0807E24C @ =0x08CE0998
    bl FakeLoadUnit
    movs r0, #1
    bl GetUnitFromCharId
    adds r1, r0, #0
    ldr r0, .L0807E250 @ =0x08CE0898
    bl FakeLoadUnit
    movs r0, #2
    bl GetUnitFromCharId
    adds r1, r0, #0
    ldr r0, .L0807E254 @ =0x08CE08B8
    bl FakeLoadUnit
    movs r0, #0x2d
    bl GetUnitFromCharId
    adds r1, r0, #0
    ldr r0, .L0807E258 @ =0x08CE08D8
    bl FakeLoadUnit
    movs r4, #1
.L0807E216:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    bne .L0807E224
    b .L0807E32E
.L0807E224:
    ldr r0, [r2]
    cmp r0, #0
    bne .L0807E22C
    b .L0807E32E
.L0807E22C:
    ldrb r0, [r0, #4]
    subs r0, #1
    cmp r0, #0x2c
    bhi .L0807E314
    lsls r0, r0, #2
    ldr r1, .L0807E25C @ =.L0807E260
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L0807E240: .4byte 0x08CE08F8
.L0807E244: .4byte gBmMapOther
.L0807E248: .4byte 0x08CE0978
.L0807E24C: .4byte 0x08CE0998
.L0807E250: .4byte 0x08CE0898
.L0807E254: .4byte 0x08CE08B8
.L0807E258: .4byte 0x08CE08D8
.L0807E25C: .4byte .L0807E260
.L0807E260: @ jump table
    .4byte .L0807E32E @ case 0
    .4byte .L0807E32E @ case 1
    .4byte .L0807E314 @ case 2
    .4byte .L0807E314 @ case 3
    .4byte .L0807E314 @ case 4
    .4byte .L0807E314 @ case 5
    .4byte .L0807E314 @ case 6
    .4byte .L0807E314 @ case 7
    .4byte .L0807E314 @ case 8
    .4byte .L0807E314 @ case 9
    .4byte .L0807E314 @ case 10
    .4byte .L0807E314 @ case 11
    .4byte .L0807E314 @ case 12
    .4byte .L0807E314 @ case 13
    .4byte .L0807E314 @ case 14
    .4byte .L0807E314 @ case 15
    .4byte .L0807E314 @ case 16
    .4byte .L0807E314 @ case 17
    .4byte .L0807E314 @ case 18
    .4byte .L0807E314 @ case 19
    .4byte .L0807E314 @ case 20
    .4byte .L0807E314 @ case 21
    .4byte .L0807E314 @ case 22
    .4byte .L0807E314 @ case 23
    .4byte .L0807E314 @ case 24
    .4byte .L0807E314 @ case 25
    .4byte .L0807E314 @ case 26
    .4byte .L0807E314 @ case 27
    .4byte .L0807E314 @ case 28
    .4byte .L0807E314 @ case 29
    .4byte .L0807E314 @ case 30
    .4byte .L0807E314 @ case 31
    .4byte .L0807E314 @ case 32
    .4byte .L0807E314 @ case 33
    .4byte .L0807E314 @ case 34
    .4byte .L0807E314 @ case 35
    .4byte .L0807E314 @ case 36
    .4byte .L0807E32E @ case 37
    .4byte .L0807E32E @ case 38
    .4byte .L0807E314 @ case 39
    .4byte .L0807E314 @ case 40
    .4byte .L0807E314 @ case 41
    .4byte .L0807E314 @ case 42
    .4byte .L0807E314 @ case 43
    .4byte .L0807E32E @ case 44
.L0807E314:
    ldr r0, [r2, #0xc]
    ldr r1, .L0807E344 @ =0x0001000C
    ands r0, r1
    cmp r0, #0
    bne .L0807E32E
    adds r0, r5, #0
    adds r1, r2, #0
    bl FakeLoadUnit
    adds r5, #0x10
    ldrb r0, [r5]
    cmp r0, #0
    beq .L0807E336
.L0807E32E:
    adds r4, #1
    cmp r4, #0x3f
    bgt .L0807E336
    b .L0807E216
.L0807E336:
    bl RefreshEntityMaps
    bl RefreshUnitSprites
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807E344: .4byte 0x0001000C
    func_end func_0807E1C0

    thumb_func_start func_0807E348
func_0807E348: @ 0x0807E348
    push {r4, r5, lr}
    ldr r5, .L0807E3A4 @ =0x08CE09B8
    ldr r0, .L0807E3A8 @ =gBmMapOther
    ldr r0, [r0]
    movs r1, #0
    bl BmMapFill
    movs r4, #1
.L0807E358:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L0807E38E
    ldr r0, [r2]
    cmp r0, #0
    beq .L0807E38E
    ldrb r0, [r0, #4]
    cmp r0, #0x26
    beq .L0807E38E
    cmp r0, #0x27
    beq .L0807E38E
    ldr r0, [r2, #0xc]
    ldr r1, .L0807E3AC @ =0x0001000C
    ands r0, r1
    cmp r0, #0
    bne .L0807E38E
    adds r0, r5, #0
    adds r1, r2, #0
    bl FakeLoadUnit
    adds r5, #0x10
    ldrb r0, [r5]
    cmp r0, #0
    beq .L0807E394
.L0807E38E:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0807E358
.L0807E394:
    bl RefreshEntityMaps
    bl RefreshUnitSprites
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0807E3A4: .4byte 0x08CE09B8
.L0807E3A8: .4byte gBmMapOther
.L0807E3AC: .4byte 0x0001000C
    func_end func_0807E348

    thumb_func_start func_0807E3B0
func_0807E3B0: @ 0x0807E3B0
    push {r4, lr}
    adds r4, r0, #0
    adds r0, r1, #0
    bl GetUnitFromCharId
    adds r2, r0, #0
    ldr r1, [r2, #0xc]
    movs r0, #0xc
    ands r0, r1
    cmp r0, #0
    bne .L0807E3D0
    adds r0, r4, #0
    movs r1, #0
    bl func_08011DAC
    b .L0807E3D6
.L0807E3D0:
    movs r0, #9
    orrs r1, r0
    str r1, [r2, #0xc]
.L0807E3D6:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0807E3B0

    thumb_func_start func_0807E3DC
func_0807E3DC: @ 0x0807E3DC
    push {lr}
    ldr r0, .L0807E3F4 @ =0x08CE0B18
    movs r1, #0x27
    bl func_0807E3B0
    ldr r0, .L0807E3F8 @ =0x08CE0B38
    movs r1, #0x26
    bl func_0807E3B0
    pop {r0}
    bx r0
    .align 2, 0
.L0807E3F4: .4byte 0x08CE0B18
.L0807E3F8: .4byte 0x08CE0B38
    func_end func_0807E3DC

    thumb_func_start func_0807E3FC
func_0807E3FC: @ 0x0807E3FC
    push {lr}
    sub sp, #0x10
    movs r0, #0xe
    str r0, [sp]
    movs r0, #0x12
    str r0, [sp, #4]
    movs r0, #0
    str r0, [sp, #8]
    str r0, [sp, #0xc]
    movs r0, #0x26
    movs r1, #0
    movs r2, #0xe
    movs r3, #0x12
    bl EventLoadUnit
    add sp, #0x10
    pop {r0}
    bx r0
    func_end func_0807E3FC

    thumb_func_start ForceDisplayDragonSprite
ForceDisplayDragonSprite: @ 0x0807E420
    push {lr}
    movs r0, #0x25
    bl GetUnitFromCharId
    adds r2, r0, #0
    cmp r2, #0
    beq .L0807E436
    ldr r0, [r2, #0xc]
    ldr r1, .L0807E43C @ =0xFFFEFFFF
    ands r0, r1
    str r0, [r2, #0xc]
.L0807E436:
    pop {r0}
    bx r0
    .align 2, 0
.L0807E43C: .4byte 0xFFFEFFFF
    func_end ForceDisplayDragonSprite
