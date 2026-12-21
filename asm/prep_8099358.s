    .include "asm_prelude.inc"

    thumb_func_start func_08099358
func_08099358: @ 0x08099358
    push {r4, lr}
    ldr r4, .L080993FC @ =gDispIo
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r1, [r4]
    ands r0, r1
    strb r0, [r4]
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
    ldrb r2, [r4, #0xc]
    ands r0, r2
    movs r2, #1
    orrs r0, r2
    strb r0, [r4, #0xc]
    movs r2, #3
    ldrb r0, [r4, #0x10]
    orrs r0, r2
    strb r0, [r4, #0x10]
    ldrb r0, [r4, #0x14]
    ands r1, r0
    movs r0, #2
    orrs r1, r0
    strb r1, [r4, #0x14]
    ldrb r1, [r4, #0x18]
    orrs r2, r1
    strb r2, [r4, #0x18]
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
    movs r2, #4
    bl SetBgOffset
    movs r0, #4
    bl ApplyIconPalettes
    bl PrepRestartMuralBackground
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080993FC: .4byte gDispIo
    func_end func_08099358

    thumb_func_start func_08099400
func_08099400: @ 0x08099400
    adds r0, #0x4c
    movs r1, #0
    strh r1, [r0]
    bx lr
    func_end func_08099400

    thumb_func_start func_08099408
func_08099408: @ 0x08099408
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r4, r5, #0
    adds r4, #0x4c
    ldrh r0, [r4]
    adds r0, #1
    strh r0, [r4]
    movs r0, #3
    ldrh r1, [r4]
    ands r0, r1
    cmp r0, #0
    bne .L0809944E
    movs r0, #0
    ldrsh r4, [r4, r0]
    cmp r4, #0
    bge .L0809942A
    adds r4, #3
.L0809942A:
    asrs r4, r4, #2
    lsls r0, r4, #5
    ldr r1, .L08099454 @ =0x0840E978
    adds r0, r0, r1
    ldr r1, [r5, #0x58]
    lsls r1, r1, #5
    ldr r2, .L08099458 @ =0x02022A60
    adds r1, r1, r2
    movs r2, #8
    bl CpuFastSet
    bl EnablePalSync
    cmp r4, #5
    bne .L0809944E
    adds r0, r5, #0
    bl Proc_Break
.L0809944E:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08099454: .4byte 0x0840E978
.L08099458: .4byte 0x02022A60
    func_end func_08099408

    thumb_func_start func_0809945C
func_0809945C: @ 0x0809945C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08099470 @ =0x08CC5114
    bl Proc_Start
    str r4, [r0, #0x58]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08099470: .4byte 0x08CC5114
    func_end func_0809945C

    thumb_func_start func_08099474
func_08099474: @ 0x08099474
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    mov sb, r0
    ldr r1, [r0, #0x2c]
    asrs r0, r1, #3
    cmp r0, #5
    bgt .L0809949C
    adds r0, r1, #2
    mov r1, sb
    str r0, [r1, #0x2c]
    asrs r0, r0, #3
    cmp r0, #6
    bne .L0809949C
    movs r0, #0xf
    bl func_0809945C
.L0809949C:
    mov r6, sb
    adds r6, #0x34
    movs r2, #9
    str r2, [sp, #8]
    movs r3, #4
    mov r8, r3
.L080994A8:
    ldrb r0, [r6]
    cmp r0, #0xff
    beq .L080994FE
    movs r5, #0
    ldrb r7, [r6]
    cmp r5, r7
    bgt .L080994FE
    mov r1, sb
    ldr r0, [r1, #0x2c]
    asrs r0, r0, #3
    cmp r5, r0
    bge .L080994FE
    movs r4, #0x50
    ldr r2, .L0809959C @ =0x08CC5100
    mov sl, r2
.L080994C6:
    lsls r1, r5, #9
    adds r1, r4, r1
    mov r3, sl
    adds r3, #4
    mov sl, r3
    subs r3, #4
    ldr r3, [r3]
    mov ip, r3
    ldr r0, .L080995A0 @ =0x0000F380
    str r0, [sp]
    movs r0, #4
    ldr r7, [sp, #8]
    movs r3, #0x80
    lsls r3, r3, #1
    adds r2, r7, r3
    mov r3, ip
    bl PutSpriteExt
    adds r4, #0xf
    adds r5, #1
    ldrb r7, [r6]
    cmp r5, r7
    bgt .L080994FE
    mov r1, sb
    ldr r0, [r1, #0x2c]
    asrs r0, r0, #3
    cmp r5, r0
    blt .L080994C6
.L080994FE:
    adds r6, #1
    ldr r2, [sp, #8]
    adds r2, #0x10
    str r2, [sp, #8]
    movs r3, #1
    rsbs r3, r3, #0
    add r8, r3
    mov r7, r8
    cmp r7, #0
    bge .L080994A8
    movs r0, #0
    mov r8, r0
    movs r7, #0x80
    lsls r7, r7, #1
    ldr r1, .L080995A4 @ =0x080C5A48
    mov sl, r1
.L0809951E:
    mov r2, r8
    adds r2, #1
    lsls r1, r2, #3
    mov r3, sb
    ldr r0, [r3, #0x2c]
    subs r0, r0, r1
    lsls r4, r0, #5
    str r2, [sp, #4]
    cmp r4, r7
    ble .L08099536
    movs r4, #0x80
    lsls r4, r4, #1
.L08099536:
    cmp r4, #0x20
    ble .L080995AC
    ldr r1, .L080995A8 @ =0x080C5AC8
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    adds r1, r4, #0
    bl Div
    adds r6, r0, #0
    lsls r6, r6, #0x10
    asrs r6, r6, #0x10
    mov r3, sl
    movs r1, #0
    ldrsh r0, [r3, r1]
    rsbs r0, r0, #0
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    adds r5, r0, #0
    lsls r5, r5, #0x10
    asrs r5, r5, #0x10
    mov r2, sl
    movs r3, #0
    ldrsh r0, [r2, r3]
    lsls r0, r0, #4
    adds r1, r4, #0
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    ldr r1, .L080995A8 @ =0x080C5AC8
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    str r0, [sp]
    mov r0, r8
    adds r1, r6, #0
    adds r2, r5, #0
    adds r3, r4, #0
    bl SetObjAffine
    b .L0809960A
    .align 2, 0
.L0809959C: .4byte 0x08CC5100
.L080995A0: .4byte 0x0000F380
.L080995A4: .4byte gSinLut
.L080995A8: .4byte 0x080C5AC8
.L080995AC:
    ldr r3, .L08099624 @ =0x080C5AC8
    movs r1, #0
    ldrsh r0, [r3, r1]
    lsls r0, r0, #4
    movs r1, #0x20
    bl Div
    adds r6, r0, #0
    lsls r6, r6, #0x10
    asrs r6, r6, #0x10
    mov r2, sl
    movs r3, #0
    ldrsh r0, [r2, r3]
    rsbs r0, r0, #0
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    adds r5, r0, #0
    lsls r5, r5, #0x10
    asrs r5, r5, #0x10
    mov r1, sl
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    movs r1, #0x20
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    ldr r3, .L08099624 @ =0x080C5AC8
    movs r1, #0
    ldrsh r0, [r3, r1]
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    str r0, [sp]
    mov r0, r8
    adds r1, r6, #0
    adds r2, r5, #0
    adds r3, r4, #0
    bl SetObjAffine
.L0809960A:
    ldr r2, [sp, #4]
    mov r8, r2
    cmp r2, #4
    ble .L0809951E
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08099624: .4byte 0x080C5AC8
    func_end func_08099474

    thumb_func_start func_08099628
func_08099628: @ 0x08099628
    push {r4, r5, r6, r7, lr}
    sub sp, #8
    ldr r4, .L08099678 @ =0x020129A8
    movs r0, #0
    bl SetTextFontGlyphs
    movs r0, #0
    bl SetTextFont
    movs r6, #0
    movs r5, #0x80
    ldr r7, .L0809967C @ =0x08CC50C0
.L08099640:
    adds r0, r4, #0
    bl ClearText
    ldm r7!, {r0}
    bl DecodeMsg
    adds r3, r4, #0
    adds r4, #8
    ldr r1, .L08099680 @ =0x02023C68
    adds r1, r5, r1
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    adds r0, r3, #0
    movs r3, #0
    bl PutDrawText
    adds r5, #0x80
    adds r6, #1
    cmp r6, #4
    ble .L08099640
    movs r0, #4
    bl EnableBgSync
    add sp, #8
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08099678: .4byte 0x020129A8
.L0809967C: .4byte 0x08CC50C0
.L08099680: .4byte 0x02023C68
    func_end func_08099628

    thumb_func_start func_08099684
func_08099684: @ 0x08099684
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    adds r7, r0, #0
    bl func_080B62F4
    adds r5, r7, #0
    adds r5, #0x34
    movs r6, #0
    strb r0, [r5]
    bl func_080B63EC
    movs r1, #0x35
    adds r1, r1, r7
    mov sl, r1
    strb r0, [r1]
    bl func_080B6550
    movs r2, #0x36
    adds r2, r2, r7
    mov sb, r2
    strb r0, [r2]
    bl func_080B6424
    movs r3, #0x37
    adds r3, r3, r7
    mov r8, r3
    strb r0, [r3]
    bl func_080B651C
    adds r4, r7, #0
    adds r4, #0x38
    strb r0, [r4]
    ldrb r0, [r5]
    mov r5, sl
    ldrb r1, [r5]
    mov r3, sb
    ldrb r2, [r3]
    mov r5, r8
    ldrb r3, [r5]
    ldrb r4, [r4]
    str r4, [sp]
    bl func_080B65F0
    adds r1, r7, #0
    adds r1, #0x39
    strb r0, [r1]
    str r6, [r7, #0x2c]
    ldr r0, .L08099718 @ =0x0840E830
    ldr r1, .L0809971C @ =0x06017000
    bl Decompress
    ldr r0, .L08099720 @ =0x0840E978
    movs r1, #0xf8
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L08099724 @ =func_08099474
    adds r1, r7, #0
    bl StartParallelWorker
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08099718: .4byte 0x0840E830
.L0809971C: .4byte 0x06017000
.L08099720: .4byte 0x0840E978
.L08099724: .4byte func_08099474
    func_end func_08099684

    thumb_func_start func_08099728
func_08099728: @ 0x08099728
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r4, r0, #0
    bl func_08099358
    movs r0, #0xa0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    ldr r0, .L08099824 @ =gBg1Tm
    ldr r1, .L08099828 @ =0x0840EA38
    movs r2, #0xa5
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    movs r0, #7
    bl EnableBgSync
    adds r0, r4, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    ldr r0, .L0809982C @ =gDispIo
    mov ip, r0
    movs r0, #0x21
    rsbs r0, r0, #0
    mov r1, ip
    ldrb r1, [r1, #1]
    ands r0, r1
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
    mov r6, ip
    adds r6, #0x34
    movs r0, #1
    ldrb r1, [r6]
    orrs r1, r0
    movs r5, #2
    orrs r1, r5
    movs r2, #4
    orrs r1, r2
    movs r4, #8
    orrs r1, r4
    movs r3, #0x10
    orrs r1, r3
    mov r7, ip
    adds r7, #0x36
    ldrb r2, [r7]
    orrs r0, r2
    orrs r0, r5
    movs r2, #5
    rsbs r2, r2, #0
    ands r0, r2
    orrs r0, r4
    orrs r0, r3
    movs r2, #0x20
    orrs r1, r2
    strb r1, [r6]
    orrs r0, r2
    strb r0, [r7]
    mov r1, ip
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x44
    movs r1, #8
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    ldr r5, .L08099830 @ =0x020129A8
    movs r4, #5
.L080997EC:
    adds r0, r5, #0
    movs r1, #8
    bl InitText
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L080997EC
    ldr r0, .L08099834 @ =0x02012A90
    movs r1, #8
    bl InitText
    bl func_08099628
    ldr r0, .L08099838 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #3
    bne .L0809983C
    movs r3, #0x81
    lsls r3, r3, #1
    movs r0, #0
    str r0, [sp]
    movs r0, #0x29
    movs r1, #0xd8
    movs r2, #0x58
    bl func_08008F18
    b .L0809984E
    .align 2, 0
.L08099824: .4byte gBg1Tm
.L08099828: .4byte 0x0840EA38
.L0809982C: .4byte gDispIo
.L08099830: .4byte 0x020129A8
.L08099834: .4byte 0x02012A90
.L08099838: .4byte gPlaySt
.L0809983C:
    movs r3, #0x81
    lsls r3, r3, #1
    movs r0, #0
    str r0, [sp]
    movs r0, #0x32
    movs r1, #0xd8
    movs r2, #0x58
    bl func_08008F18
.L0809984E:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08099728

    thumb_func_start func_08099858
func_08099858: @ 0x08099858
    adds r2, r0, #0
    ldr r3, .L08099878 @ =gPlaySt
    adds r1, r3, #0
    adds r1, #0x2b
    movs r0, #1
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L0809988C
    ldrb r3, [r3, #0x1b]
    cmp r3, #3
    bne .L08099880
    adds r1, r2, #0
    adds r1, #0x39
    ldr r0, .L0809987C @ =0x00000F97
    b .L080998A6
    .align 2, 0
.L08099878: .4byte gPlaySt
.L0809987C: .4byte 0x00000F97
.L08099880:
    adds r1, r2, #0
    adds r1, #0x39
    ldr r0, .L08099888 @ =0x00000F8B
    b .L080998A6
    .align 2, 0
.L08099888: .4byte 0x00000F8B
.L0809988C:
    ldrb r3, [r3, #0x1b]
    cmp r3, #3
    bne .L080998A0
    adds r1, r2, #0
    adds r1, #0x39
    ldr r0, .L0809989C @ =0x00000F9D
    b .L080998A6
    .align 2, 0
.L0809989C: .4byte 0x00000F9D
.L080998A0:
    adds r1, r2, #0
    adds r1, #0x39
    ldr r0, .L080998B0 @ =0x00000F91
.L080998A6:
    ldrb r1, [r1]
    subs r0, r0, r1
    str r0, [r2, #0x30]
    bx lr
    .align 2, 0
.L080998B0: .4byte 0x00000F91
    func_end func_08099858

    thumb_func_start func_080998B4
func_080998B4: @ 0x080998B4
    push {r4, lr}
    adds r4, r0, #0
    bl func_08087D44
    adds r0, r4, #0
    bl EndAllProcChildren
    bl EndMuralBackground_
    movs r0, #0
    bl EndFaceById
    movs r0, #0
    bl SetOnHBlankA
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080998B4

    thumb_func_start func_080998D8
func_080998D8: @ 0x080998D8
    push {r4, lr}
    adds r4, r0, #0
    bl func_08088A90
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080998EE
    adds r0, r4, #0
    bl Proc_Break
    b .L08099916
.L080998EE:
    ldr r0, .L0809991C @ =gpKeySt
    ldr r1, [r0]
    movs r0, #8
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08099916
    adds r0, r4, #0
    movs r1, #0
    bl Proc_Goto
    ldr r0, .L08099920 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08099916
    ldr r0, .L08099924 @ =0x0000038B
    bl m4aSongNumStart
.L08099916:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809991C: .4byte gpKeySt
.L08099920: .4byte gPlaySt
.L08099924: .4byte 0x0000038B
    func_end func_080998D8

    thumb_func_start func_08099928
func_08099928: @ 0x08099928
    push {r4, lr}
    sub sp, #0x10
    adds r4, r0, #0
    movs r0, #0x28
    movs r1, #0
    movs r2, #1
    bl InitTalk
    ldr r0, [r4, #0x30]
    str r0, [sp]
    ldr r0, .L08099964 @ =0x06011000
    str r0, [sp, #4]
    movs r0, #0xa
    str r0, [sp, #8]
    movs r0, #0
    str r0, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x13
    movs r2, #0x12
    movs r3, #4
    bl func_08087BFC
    movs r0, #0x4e
    bl SetCgFlags
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08099964: .4byte 0x06011000
    func_end func_08099928

    thumb_func_start func_08099968
func_08099968: @ 0x08099968
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    adds r7, r0, #0
    adds r0, #0x3b
    ldrb r0, [r0]
    cmp r0, #0
    beq .L08099A2A
    movs r0, #0
    mov r8, r0
    movs r1, #0x34
    adds r1, r1, r7
    mov sb, r1
    adds r2, r7, #0
    adds r2, #0x3e
    str r2, [sp, #4]
.L0809998E:
    mov r3, sb
    add r3, r8
    ldrb r0, [r3]
    movs r4, #1
    add r4, r8
    mov sl, r4
    cmp r0, #0xff
    beq .L080999F0
    adds r0, r7, #0
    adds r0, #0x52
    movs r1, #0
    ldrsh r0, [r0, r1]
    adds r2, r0, #0
    adds r2, #0x34
    ldr r0, .L08099A3C @ =0x000001FF
    ands r2, r0
    adds r0, r7, #0
    adds r0, #0x54
    movs r4, #0
    ldrsh r1, [r0, r4]
    mov r4, r8
    lsls r0, r4, #4
    adds r0, #0x19
    adds r6, r1, r0
    movs r0, #0xff
    ands r6, r0
    movs r5, #0
    ldrb r3, [r3]
    cmp r5, r3
    bgt .L080999F0
    adds r4, r2, #0
.L080999CC:
    lsls r0, r5, #2
    ldr r1, .L08099A40 @ =0x08CC5100
    adds r0, r0, r1
    ldr r3, [r0]
    ldr r0, .L08099A44 @ =0x0000F380
    str r0, [sp]
    movs r0, #0xd
    adds r1, r4, #0
    adds r2, r6, #0
    bl PutSpriteExt
    adds r4, #0xa
    adds r5, #1
    mov r0, sb
    add r0, r8
    ldrb r0, [r0]
    cmp r5, r0
    ble .L080999CC
.L080999F0:
    mov r8, sl
    mov r0, r8
    cmp r0, #4
    ble .L0809998E
    ldr r1, [sp, #4]
    ldrb r0, [r1]
    cmp r0, #0
    beq .L08099A2A
    adds r0, r7, #0
    adds r0, #0x52
    movs r2, #0
    ldrsh r1, [r0, r2]
    adds r1, #0xc0
    ldr r0, .L08099A3C @ =0x000001FF
    ands r1, r0
    adds r0, r7, #0
    adds r0, #0x54
    movs r3, #0
    ldrsh r2, [r0, r3]
    adds r2, #0x1c
    movs r0, #0xff
    ands r2, r0
    ldr r0, .L08099A40 @ =0x08CC5100
    ldr r3, [r0]
    ldr r0, .L08099A44 @ =0x0000F380
    str r0, [sp]
    movs r0, #0xd
    bl PutSpriteExt
.L08099A2A:
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08099A3C: .4byte 0x000001FF
.L08099A40: .4byte 0x08CC5100
.L08099A44: .4byte 0x0000F380
    func_end func_08099968

    thumb_func_start func_08099A48
func_08099A48: @ 0x08099A48
    push {r4, r5, r6, lr}
    sub sp, #0x10
    adds r4, r0, #0
    movs r2, #0
    mov r1, sp
    ldr r0, .L08099A6C @ =0x0840F410
    ldm r0!, {r3, r5, r6}
    stm r1!, {r3, r5, r6}
    ldr r0, [r0]
    str r0, [r1]
    adds r0, r4, #0
    adds r0, #0x3d
    ldrb r0, [r0]
    cmp r0, #0
    beq .L08099A70
    movs r2, #1
    b .L08099A90
    .align 2, 0
.L08099A6C: .4byte 0x0840F410
.L08099A70:
    adds r0, r4, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    cmp r0, #1
    beq .L08099A90
    cmp r0, #1
    bgt .L08099A84
    cmp r0, #0
    beq .L08099A8A
    b .L08099A90
.L08099A84:
    cmp r0, #2
    beq .L08099A8E
    b .L08099A90
.L08099A8A:
    movs r2, #3
    b .L08099A90
.L08099A8E:
    movs r2, #2
.L08099A90:
    lsls r0, r2, #2
    add r0, sp
    ldr r0, [r0]
    movs r1, #0xa0
    movs r2, #0x20
    bl ApplyPaletteExt
    adds r0, r4, #0
    adds r0, #0x3b
    ldrb r0, [r0]
    cmp r0, #0
    bne .L08099AB8
    movs r0, #0x20
    bl ArchivePalette
    movs r0, #0xc0
    movs r1, #0xc0
    movs r2, #0xc0
    bl func_08013690
.L08099AB8:
    add sp, #0x10
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_08099A48

    thumb_func_start func_08099AC0
func_08099AC0: @ 0x08099AC0
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r0, #0x3c
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #0x14
    strh r1, [r0]
    adds r0, #2
    strh r1, [r0]
    adds r0, #8
    strh r1, [r0]
    adds r0, #2
    strh r1, [r0]
    movs r2, #0
    ldr r6, .L08099B54 @ =0x0840E830
    adds r3, r4, #0
    adds r3, #0x34
    movs r5, #0xff
.L08099AEC:
    adds r1, r3, r2
    ldrb r0, [r1]
    orrs r0, r5
    strb r0, [r1]
    adds r2, #1
    cmp r2, #4
    ble .L08099AEC
    movs r0, #0
    str r0, [r4, #0x2c]
    ldr r1, .L08099B58 @ =0x06017000
    adds r0, r6, #0
    bl Decompress
    ldr r0, .L08099B5C @ =0x0840E978
    movs r1, #0xf8
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r2, .L08099B60 @ =gPlaySt
    adds r2, #0x40
    movs r0, #0x61
    rsbs r0, r0, #0
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x20
    orrs r0, r1
    strb r0, [r2]
    ldr r0, .L08099B64 @ =func_08099968
    adds r1, r4, #0
    bl StartParallelWorker
    adds r0, r4, #0
    bl StartGreenText
    ldr r2, .L08099B68 @ =gDispIo
    adds r3, r2, #0
    adds r3, #0x3c
    movs r1, #0x21
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r4, [r3]
    ands r0, r4
    strb r0, [r3]
    adds r2, #0x3d
    ldrb r0, [r2]
    ands r1, r0
    strb r1, [r2]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08099B54: .4byte 0x0840E830
.L08099B58: .4byte 0x06017000
.L08099B5C: .4byte 0x0840E978
.L08099B60: .4byte gPlaySt
.L08099B64: .4byte func_08099968
.L08099B68: .4byte gDispIo
    func_end func_08099AC0

    thumb_func_start func_08099B6C
func_08099B6C: @ 0x08099B6C
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    adds r7, r2, #0
    adds r6, r3, #0
    ldr r2, [sp, #0x14]
    cmp r2, #0
    ble .L08099B98
    lsls r0, r1, #5
    adds r0, r4, r0
    ldr r1, .L08099BA0 @ =gBg2Tm
    adds r5, r2, #0
    lsls r0, r0, #1
    adds r4, r0, r1
.L08099B86:
    adds r0, r4, #0
    adds r1, r7, #0
    adds r2, r6, #0
    bl PutSpecialChar
    adds r4, #2
    subs r5, #1
    cmp r5, #0
    bne .L08099B86
.L08099B98:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08099BA0: .4byte gBg2Tm
    func_end func_08099B6C

    thumb_func_start func_08099BA4
func_08099BA4: @ 0x08099BA4
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    adds r7, r0, #0
    bl ResetText
    ldr r4, .L08099D44 @ =gBg2Tm
    adds r0, r4, #0
    movs r1, #0
    bl TmFill
    movs r0, #0
    bl SetTextFontGlyphs
    movs r0, #0
    bl SetTextFont
    adds r0, r7, #0
    adds r0, #0x3b
    ldrb r0, [r0]
    cmp r0, #0
    bne .L08099BD8
    b .L08099E10
.L08099BD8:
    ldr r1, .L08099D48 @ =0x08CC51C4
    adds r0, r7, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r0, [r0]
    bl DecodeMsg
    adds r1, r4, #0
    adds r1, #0x42
    movs r2, #0xc
    str r2, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    movs r0, #0x40
    adds r0, r0, r7
    mov sb, r0
    adds r1, r7, #0
    adds r1, #0x41
    str r1, [sp, #0x14]
    adds r2, r7, #0
    adds r2, #0x42
    str r2, [sp, #0x18]
    adds r3, r7, #0
    adds r3, #0x39
    str r3, [sp, #0xc]
    movs r6, #0x3d
    adds r6, r6, r7
    mov sl, r6
    adds r0, r7, #0
    adds r0, #0x4e
    str r0, [sp, #8]
    subs r1, #3
    str r1, [sp, #0x10]
    movs r4, #0x80
    lsls r4, r4, #1
    ldr r2, .L08099D4C @ =0x08CC50C0
    mov r8, r2
    movs r6, #4
.L08099C30:
    mov r3, r8
    adds r3, #4
    mov r8, r3
    subs r3, #4
    ldm r3!, {r0}
    bl DecodeMsg
    ldr r5, .L08099D50 @ =0x02023C64
    adds r1, r4, r5
    movs r2, #5
    str r2, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    adds r4, #0x80
    subs r6, #1
    cmp r6, #0
    bge .L08099C30
    movs r6, #5
    ldr r0, .L08099D54 @ =0x000012C4
    bl DecodeMsg
    movs r2, #0xef
    lsls r2, r2, #1
    adds r1, r5, r2
    movs r4, #4
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    movs r3, #0xf9
    lsls r3, r3, #1
    adds r0, r5, r3
    ldr r2, [r7, #0x58]
    movs r1, #2
    bl PutNumber
    movs r1, #0xfa
    lsls r1, r1, #1
    adds r0, r5, r1
    movs r1, #3
    movs r2, #0x1e
    bl PutSpecialChar
    ldr r0, .L08099D58 @ =0x000012C5
    bl DecodeMsg
    ldr r2, .L08099D5C @ =0x0000025E
    adds r1, r5, r2
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    ldr r3, .L08099D60 @ =0x0000026A
    adds r0, r5, r3
    movs r1, #0
    movs r2, #0x20
    bl PutSpecialChar
    movs r1, #0x9c
    lsls r1, r1, #2
    adds r0, r5, r1
    movs r1, #0
    movs r2, #0x20
    bl PutSpecialChar
    movs r2, #0x9a
    lsls r2, r2, #2
    adds r0, r5, r2
    mov r3, sb
    ldrb r2, [r3]
    movs r1, #2
    bl PutNumber
    ldr r1, .L08099D64 @ =0x0000026E
    adds r0, r5, r1
    ldr r3, [sp, #0x14]
    ldrb r2, [r3]
    movs r1, #2
    bl PutNumber2Digit
    movs r1, #0x9d
    lsls r1, r1, #2
    adds r0, r5, r1
    ldr r3, [sp, #0x18]
    ldrb r2, [r3]
    movs r1, #2
    bl PutNumber2Digit
    ldr r0, .L08099D68 @ =0x000012C6
    bl DecodeMsg
    adds r1, r5, #0
    adds r1, #0x50
    str r6, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    adds r0, r5, #0
    adds r0, #0x58
    ldr r2, .L08099D6C @ =0x08CC51AC
    ldr r6, [sp, #0xc]
    ldrb r6, [r6]
    lsls r1, r6, #2
    adds r1, r1, r2
    ldr r2, [r1]
    movs r1, #4
    bl PutSpecialChar
    mov r1, sl
    ldrb r0, [r1]
    cmp r0, #0
    bne .L08099D74
    ldr r0, .L08099D70 @ =0x000012BA
    bl DecodeMsg
    adds r1, r5, #0
    adds r1, #0x5e
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    b .L08099D8C
    .align 2, 0
.L08099D44: .4byte gBg2Tm
.L08099D48: .4byte 0x08CC51C4
.L08099D4C: .4byte 0x08CC50C0
.L08099D50: .4byte 0x02023C64
.L08099D54: .4byte 0x000012C4
.L08099D58: .4byte 0x000012C5
.L08099D5C: .4byte 0x0000025E
.L08099D60: .4byte 0x0000026A
.L08099D64: .4byte 0x0000026E
.L08099D68: .4byte 0x000012C6
.L08099D6C: .4byte 0x08CC51AC
.L08099D70: .4byte 0x000012BA
.L08099D74:
    ldr r0, .L08099DE4 @ =0x000012BB
    bl DecodeMsg
    adds r1, r5, #0
    adds r1, #0x5e
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #3
    movs r3, #4
    bl PutDrawText
.L08099D8C:
    ldr r4, .L08099DE8 @ =0x02023CD0
    ldr r3, [sp, #8]
    ldrb r2, [r3]
    adds r0, r4, #0
    movs r1, #2
    bl PutNumber
    ldr r0, .L08099DEC @ =0x000012C8
    bl DecodeMsg
    adds r1, r4, #2
    movs r5, #5
    str r5, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    ldr r6, [sp, #0x10]
    ldrb r0, [r6]
    cmp r0, #0
    beq .L08099DF0
    adds r1, r4, #0
    adds r1, #0xb0
    movs r0, #6
    str r0, [sp]
    adds r0, r7, #0
    adds r0, #0x43
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    adds r0, r4, #0
    adds r0, #0xc8
    adds r1, r7, #0
    adds r1, #0x3a
    ldrb r2, [r1]
    movs r1, #2
    bl PutNumber
    b .L08099F86
    .align 2, 0
.L08099DE4: .4byte 0x000012BB
.L08099DE8: .4byte 0x02023CD0
.L08099DEC: .4byte 0x000012C8
.L08099DF0:
    str r5, [sp]
    movs r0, #0x11
    movs r1, #4
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
    movs r0, #3
    str r0, [sp]
    movs r0, #0x1a
    movs r1, #4
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
    b .L08099F86
.L08099E10:
    ldr r1, .L08099F20 @ =0x08CC51C4
    adds r0, r7, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r0, [r0]
    bl DecodeMsg
    adds r1, r4, #0
    adds r1, #0x42
    movs r2, #0xc
    str r2, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    movs r6, #0
    adds r7, #0x3d
    mov sl, r7
    movs r5, #0x80
    lsls r5, r5, #1
    movs r4, #4
.L08099E42:
    ldr r1, .L08099F24 @ =0x08CC50C0
    lsls r0, r6, #2
    adds r0, r0, r1
    ldr r0, [r0]
    bl DecodeMsg
    ldr r7, .L08099F28 @ =0x02023C64
    adds r1, r5, r7
    movs r2, #5
    mov sb, r2
    str r2, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #1
    movs r3, #0
    bl PutDrawText
    movs r3, #3
    mov r8, r3
    str r3, [sp]
    movs r0, #8
    adds r1, r4, #0
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
    adds r5, #0x80
    adds r4, #2
    adds r6, #1
    cmp r6, #4
    ble .L08099E42
    ldr r0, .L08099F2C @ =0x000012C4
    bl DecodeMsg
    movs r6, #0xef
    lsls r6, r6, #1
    adds r1, r7, r6
    movs r4, #4
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #1
    movs r3, #0
    bl PutDrawText
    mov r0, r8
    str r0, [sp]
    movs r0, #0x16
    movs r1, #7
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
    ldr r0, .L08099F30 @ =0x000012C5
    bl DecodeMsg
    ldr r2, .L08099F34 @ =0x0000025E
    adds r1, r7, r2
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #1
    movs r3, #0
    bl PutDrawText
    mov r3, r8
    str r3, [sp]
    movs r0, #0x16
    movs r1, #9
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
    ldr r0, .L08099F38 @ =0x000012C6
    bl DecodeMsg
    adds r1, r7, #0
    adds r1, #0x50
    mov r6, sb
    str r6, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #1
    movs r3, #0
    bl PutDrawText
    movs r0, #1
    str r0, [sp]
    movs r0, #0xe
    movs r1, #1
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
    mov r1, sl
    ldrb r0, [r1]
    cmp r0, #0
    bne .L08099F40
    ldr r0, .L08099F3C @ =0x000012BA
    bl DecodeMsg
    adds r1, r7, #0
    adds r1, #0x5e
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #1
    movs r3, #0
    bl PutDrawText
    b .L08099F58
    .align 2, 0
.L08099F20: .4byte 0x08CC51C4
.L08099F24: .4byte 0x08CC50C0
.L08099F28: .4byte 0x02023C64
.L08099F2C: .4byte 0x000012C4
.L08099F30: .4byte 0x000012C5
.L08099F34: .4byte 0x0000025E
.L08099F38: .4byte 0x000012C6
.L08099F3C: .4byte 0x000012BA
.L08099F40:
    ldr r0, .L08099F9C @ =0x000012BB
    bl DecodeMsg
    adds r1, r7, #0
    adds r1, #0x5e
    str r4, [sp]
    str r0, [sp, #4]
    movs r0, #0
    movs r2, #1
    movs r3, #4
    bl PutDrawText
.L08099F58:
    movs r4, #5
    str r4, [sp]
    movs r0, #0x17
    movs r1, #1
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
    str r4, [sp]
    movs r0, #0x11
    movs r1, #4
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
    movs r0, #3
    str r0, [sp]
    movs r0, #0x1a
    movs r1, #4
    movs r2, #1
    movs r3, #0x14
    bl func_08099B6C
.L08099F86:
    movs r0, #4
    bl EnableBgSync
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08099F9C: .4byte 0x000012BB
    func_end func_08099BA4

    thumb_func_start func_08099FA0
func_08099FA0: @ 0x08099FA0
    push {r4, lr}
    adds r4, r0, #0
    bl func_08099358
    adds r0, r4, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    adds r0, r4, #0
    bl StartUiSpinningArrows
    movs r1, #0xa0
    lsls r1, r1, #2
    movs r0, #0
    movs r2, #2
    bl LoadUiSpinningArrowGfx
    movs r0, #3
    bl SetUiSpinningArrowConfig
    movs r0, #0
    movs r1, #0x40
    movs r2, #0xe8
    movs r3, #0x40
    bl SetUiSpinningArrowPositions
    ldr r3, .L0809A020 @ =gDispIo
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
    adds r1, #6
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    movs r0, #0xa0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A020: .4byte gDispIo
    func_end func_08099FA0

    thumb_func_start func_0809A024
func_0809A024: @ 0x0809A024
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #0x2c
    adds r6, r0, #0
    add r0, sp, #0x28
    movs r1, #0
    strh r1, [r0]
    ldr r2, .L0809A140 @ =0x0100000C
    add r1, sp, #0x10
    bl CpuSet
    adds r0, r6, #0
    adds r0, #0x3c
    ldrb r1, [r0]
    adds r0, #1
    ldrb r2, [r0]
    add r0, sp, #0x10
    bl func_0809F224
    add r0, sp, #0x10
    ldrb r2, [r0]
    lsls r0, r2, #0x1f
    lsrs r0, r0, #0x1f
    adds r1, r6, #0
    adds r1, #0x3b
    strb r0, [r1]
    cmp r0, #0
    bne .L0809A062
    b .L0809A1B4
.L0809A062:
    lsls r0, r2, #0x19
    lsrs r0, r0, #0x1d
    adds r3, r6, #0
    adds r3, #0x34
    strb r0, [r3]
    add r0, sp, #0x10
    ldrh r0, [r0]
    lsls r0, r0, #0x16
    lsrs r0, r0, #0x1d
    movs r1, #0x35
    adds r1, r1, r6
    mov r8, r1
    strb r0, [r1]
    add r0, sp, #0x10
    ldrb r1, [r0, #1]
    lsls r0, r1, #0x1b
    lsrs r0, r0, #0x1d
    movs r2, #0x36
    adds r2, r2, r6
    mov ip, r2
    strb r0, [r2]
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x1d
    adds r7, r6, #0
    adds r7, #0x37
    strb r1, [r7]
    add r0, sp, #0x10
    ldrb r1, [r0, #2]
    lsls r0, r1, #0x1d
    lsrs r0, r0, #0x1d
    adds r4, r6, #0
    adds r4, #0x38
    strb r0, [r4]
    lsls r1, r1, #0x19
    lsrs r1, r1, #0x1f
    movs r0, #0x3e
    adds r0, r0, r6
    mov sb, r0
    strb r1, [r0]
    ldr r0, [sp, #0x14]
    lsrs r0, r0, #7
    adds r1, r6, #0
    adds r1, #0x40
    strb r0, [r1]
    add r0, sp, #0x10
    ldrb r0, [r0, #6]
    lsls r0, r0, #0x19
    lsrs r0, r0, #0x1a
    adds r1, #1
    strb r0, [r1]
    add r0, sp, #0x10
    ldrh r0, [r0, #6]
    lsls r0, r0, #0x13
    lsrs r0, r0, #0x1a
    adds r1, #1
    strb r0, [r1]
    add r0, sp, #0x10
    ldrb r0, [r0, #7]
    lsrs r2, r0, #5
    ldr r0, [sp, #0x18]
    ldr r1, .L0809A144 @ =0x001FFFFF
    ands r0, r1
    lsls r0, r0, #3
    orrs r0, r2
    str r0, [r6, #0x58]
    add r0, sp, #0x10
    ldrb r0, [r0, #0x17]
    adds r5, r6, #0
    adds r5, #0x3f
    strb r0, [r5]
    ldrb r0, [r3]
    mov r2, r8
    ldrb r1, [r2]
    mov r3, ip
    ldrb r2, [r3]
    ldrb r3, [r7]
    ldrb r4, [r4]
    str r4, [sp]
    bl func_080B65F0
    adds r1, r6, #0
    adds r1, #0x39
    strb r0, [r1]
    add r0, sp, #0x10
    ldrh r0, [r0, #0xa]
    lsls r0, r0, #0x15
    lsrs r0, r0, #0x1a
    adds r2, r6, #0
    adds r2, #0x4e
    strb r0, [r2]
    add r0, sp, #0x10
    ldrh r0, [r0, #2]
    lsrs r0, r0, #7
    subs r2, #0x14
    strb r0, [r2]
    mov r2, sb
    ldrb r0, [r2]
    adds r7, r1, #0
    cmp r0, #0
    beq .L0809A148
    adds r4, r6, #0
    adds r4, #0x43
    add r1, sp, #0x1c
    adds r0, r4, #0
    bl strcpy
    adds r0, r4, #0
    bl SetTacticianName
    b .L0809A152
    .align 2, 0
.L0809A140: .4byte 0x0100000C
.L0809A144: .4byte 0x001FFFFF
.L0809A148:
    ldr r0, .L0809A190 @ =0x0000055B
    bl DecodeMsg
    bl SetTacticianName
.L0809A152:
    ldrb r0, [r5]
    cmp r0, #0
    beq .L0809A174
    ldrb r1, [r7]
    bl func_0809A83C
    cmp r0, #0
    bne .L0809A164
    strb r0, [r5]
.L0809A164:
    ldrb r0, [r5]
    adds r4, r6, #0
    adds r4, #0x3b
    ldr r3, .L0809A194 @ =gBg1Tm
    mov r8, r3
    ldr r7, .L0809A198 @ =0x0840EAF0
    cmp r0, #0
    bne .L0809A1D2
.L0809A174:
    adds r0, r6, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    cmp r0, #0
    bne .L0809A19C
    movs r0, #0x2d
    strb r0, [r5]
    adds r4, r6, #0
    adds r4, #0x3b
    ldr r0, .L0809A194 @ =gBg1Tm
    mov r8, r0
    ldr r7, .L0809A198 @ =0x0840EAF0
    b .L0809A1D2
    .align 2, 0
.L0809A190: .4byte 0x0000055B
.L0809A194: .4byte gBg1Tm
.L0809A198: .4byte 0x0840EAF0
.L0809A19C:
    movs r0, #0x28
    strb r0, [r5]
    adds r4, r6, #0
    adds r4, #0x3b
    ldr r1, .L0809A1AC @ =gBg1Tm
    mov r8, r1
    ldr r7, .L0809A1B0 @ =0x0840EAF0
    b .L0809A1D2
    .align 2, 0
.L0809A1AC: .4byte gBg1Tm
.L0809A1B0: .4byte 0x0840EAF0
.L0809A1B4:
    movs r2, #0
    adds r4, r1, #0
    ldr r3, .L0809A26C @ =gBg1Tm
    mov r8, r3
    ldr r7, .L0809A270 @ =0x0840EAF0
    adds r3, r6, #0
    adds r3, #0x34
    movs r5, #0xff
.L0809A1C4:
    adds r1, r3, r2
    ldrb r0, [r1]
    orrs r0, r5
    strb r0, [r1]
    adds r2, #1
    cmp r2, #4
    ble .L0809A1C4
.L0809A1D2:
    movs r2, #0xa5
    lsls r2, r2, #7
    mov r0, r8
    adds r1, r7, #0
    bl TmApplyCompressedTsa
    adds r0, r6, #0
    bl func_08099BA4
    adds r0, r6, #0
    bl func_08099A48
    movs r0, #7
    bl EnableBgSync
    movs r0, #0
    bl EndFaceById
    bl func_08087D44
    ldrb r0, [r4]
    cmp r0, #0
    beq .L0809A25E
    adds r4, r6, #0
    adds r4, #0x3f
    ldrb r0, [r4]
    cmp r0, #0
    beq .L0809A25E
    ldr r2, .L0809A274 @ =0x08BDCE4C
    ldrb r1, [r4]
    subs r1, #1
    movs r0, #0x34
    muls r0, r1, r0
    adds r0, r0, r2
    ldrh r0, [r0, #6]
    movs r3, #0x81
    lsls r3, r3, #1
    movs r5, #0
    str r5, [sp]
    movs r1, #0xd8
    movs r2, #0x58
    bl func_08008F18
    ldrb r0, [r4]
    adds r1, r6, #0
    adds r1, #0x39
    ldrb r1, [r1]
    bl func_0809A83C
    adds r4, r0, #0
    movs r0, #0x28
    movs r1, #0
    movs r2, #1
    bl InitTalk
    str r4, [sp]
    ldr r0, .L0809A278 @ =0x06011000
    str r0, [sp, #4]
    movs r0, #0xa
    str r0, [sp, #8]
    str r5, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x13
    movs r2, #0x12
    movs r3, #4
    bl func_08087BFC
    ldr r0, .L0809A27C @ =0x000809FE
    bl SetCgFlags
.L0809A25E:
    add sp, #0x2c
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A26C: .4byte gBg1Tm
.L0809A270: .4byte 0x0840EAF0
.L0809A274: .4byte 0x08BDCE4C
.L0809A278: .4byte 0x06011000
.L0809A27C: .4byte 0x000809FE
    func_end func_0809A024

    thumb_func_start func_0809A280
func_0809A280: @ 0x0809A280
    push {r4, r5, lr}
    sub sp, #4
    adds r4, r0, #0
    adds r0, #0x4f
    movs r5, #0
    strb r5, [r0]
    adds r0, #1
    strb r5, [r0]
    ldr r1, .L0809A2CC @ =gpKeySt
    ldr r2, [r1]
    movs r0, #2
    ldrh r3, [r2, #8]
    ands r0, r3
    adds r3, r1, #0
    cmp r0, #0
    beq .L0809A2D8
    ldr r0, .L0809A2D0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809A2B2
    ldr r0, .L0809A2D4 @ =0x0000038B
    bl m4aSongNumStart
.L0809A2B2:
    movs r1, #0x80
    lsls r1, r1, #1
    str r5, [sp]
    movs r0, #0x5a
    movs r2, #0xc0
    movs r3, #0x18
    bl CallSomeSoundMaybe
    adds r0, r4, #0
    movs r1, #0
    bl Proc_Goto
    b .L0809A370
    .align 2, 0
.L0809A2CC: .4byte gpKeySt
.L0809A2D0: .4byte gPlaySt
.L0809A2D4: .4byte 0x0000038B
.L0809A2D8:
    movs r0, #4
    ldrh r2, [r2, #4]
    ands r0, r2
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    cmp r0, #0
    beq .L0809A324
    adds r0, r4, #0
    adds r0, #0x5e
    ldrh r1, [r0]
    adds r1, #1
    strh r1, [r0]
    subs r0, #0x23
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0809A32A
    lsls r0, r1, #0x10
    lsrs r0, r0, #0x10
    cmp r0, #0xb4
    bls .L0809A32A
    ldr r0, .L0809A31C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809A312
    ldr r0, .L0809A320 @ =0x0000038A
    bl m4aSongNumStart
.L0809A312:
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
    b .L0809A370
    .align 2, 0
.L0809A31C: .4byte gPlaySt
.L0809A320: .4byte 0x0000038A
.L0809A324:
    adds r1, r4, #0
    adds r1, #0x5e
    strh r0, [r1]
.L0809A32A:
    ldr r1, [r3]
    movs r0, #0x88
    lsls r0, r0, #2
    ldrh r1, [r1, #8]
    ands r0, r1
    adds r2, r4, #0
    adds r2, #0x4f
    cmp r0, #0
    beq .L0809A340
    movs r0, #0xff
    strb r0, [r2]
.L0809A340:
    ldr r1, [r3]
    movs r0, #0x88
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0809A352
    movs r0, #1
    strb r0, [r2]
.L0809A352:
    movs r0, #0
    ldrsb r0, [r2, r0]
    cmp r0, #0
    bne .L0809A368
    adds r0, r4, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L0809A370
.L0809A368:
    adds r0, r4, #0
    movs r1, #2
    bl Proc_Goto
.L0809A370:
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0809A280

    thumb_func_start func_0809A378
func_0809A378: @ 0x0809A378
    push {r4, r5, r6, r7, lr}
    sub sp, #0x10
    adds r6, r0, #0
    adds r6, #0x5c
    ldrh r0, [r6]
    bl func_0809A8C8
    adds r7, r0, #0
    cmp r7, #0
    bne .L0809A396
    strh r7, [r6]
    movs r0, #0
    bl func_0809A8C8
    adds r7, r0, #0
.L0809A396:
    ldrh r0, [r6]
    bl func_0809A870
    adds r5, r0, #0
    ldrh r0, [r6]
    adds r0, #1
    movs r4, #0
    strh r0, [r6]
    movs r0, #0
    bl EndFaceById
    ldr r2, .L0809A3F8 @ =0x08BDCE4C
    subs r1, r7, #1
    movs r0, #0x34
    muls r0, r1, r0
    adds r0, r0, r2
    ldrh r0, [r0, #6]
    movs r3, #0x81
    lsls r3, r3, #1
    str r4, [sp]
    movs r1, #0xd8
    movs r2, #0x58
    bl func_08008F18
    movs r0, #0x28
    movs r1, #0
    movs r2, #1
    bl InitTalk
    str r5, [sp]
    ldr r0, .L0809A3FC @ =0x06011000
    str r0, [sp, #4]
    movs r0, #0xa
    str r0, [sp, #8]
    str r4, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x13
    movs r2, #0x12
    movs r3, #4
    bl func_08087BFC
    ldr r0, .L0809A400 @ =0x0002000A
    bl SetCgFlags
    add sp, #0x10
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A3F8: .4byte 0x08BDCE4C
.L0809A3FC: .4byte 0x06011000
.L0809A400: .4byte 0x0002000A
    func_end func_0809A378

    thumb_func_start func_0809A404
func_0809A404: @ 0x0809A404
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    ldr r4, .L0809A4F4 @ =gDispIo
    movs r2, #4
    rsbs r2, r2, #0
    adds r1, r2, #0
    ldrb r3, [r4, #0xc]
    ands r1, r3
    movs r3, #1
    mov r8, r3
    mov r3, r8
    orrs r1, r3
    strb r1, [r4, #0xc]
    movs r1, #3
    ldrb r3, [r4, #0x10]
    orrs r1, r3
    strb r1, [r4, #0x10]
    adds r1, r2, #0
    ldrb r3, [r4, #0x14]
    ands r1, r3
    movs r6, #2
    orrs r1, r6
    strb r1, [r4, #0x14]
    ldrb r1, [r4, #0x18]
    ands r2, r1
    strb r2, [r4, #0x18]
    movs r5, #0
    str r5, [r0, #0x2c]
    adds r2, r4, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r3, [r2]
    ands r0, r3
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r4, #0
    adds r0, #0x44
    strb r5, [r0]
    adds r1, r4, #0
    adds r1, #0x45
    movs r7, #0x10
    movs r0, #0x10
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x46
    strb r5, [r0]
    ldr r0, .L0809A4F8 @ =0x0000FFE0
    ldrh r1, [r4, #0x3c]
    ands r0, r1
    movs r1, #8
    orrs r0, r1
    ldr r1, .L0809A4FC @ =0x0000E0FF
    ands r0, r1
    movs r2, #0xb8
    lsls r2, r2, #5
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r4, #0x3c]
    ldr r0, .L0809A500 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809A48E
    movs r0, #0xc8
    bl m4aSongNumStart
.L0809A48E:
    movs r0, #0x20
    ldrb r3, [r4, #1]
    orrs r0, r3
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r4, #1]
    adds r2, r4, #0
    adds r2, #0x34
    mov r0, r8
    ldrb r1, [r2]
    orrs r0, r1
    orrs r0, r6
    movs r1, #4
    orrs r0, r1
    movs r3, #8
    orrs r0, r3
    orrs r0, r7
    strb r0, [r2]
    adds r2, #2
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #3
    rsbs r1, r1, #0
    ands r0, r1
    subs r1, #2
    ands r0, r1
    orrs r0, r3
    orrs r0, r7
    strb r0, [r2]
    adds r0, r4, #0
    adds r0, #0x2d
    strb r5, [r0]
    adds r0, #4
    strb r5, [r0]
    adds r1, r4, #0
    adds r1, #0x2c
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0xa0
    strb r0, [r1]
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A4F4: .4byte gDispIo
.L0809A4F8: .4byte 0x0000FFE0
.L0809A4FC: .4byte 0x0000E0FF
.L0809A500: .4byte gPlaySt
    func_end func_0809A404

    thumb_func_start func_0809A504
func_0809A504: @ 0x0809A504
    push {r4, lr}
    movs r1, #0
    movs r4, #0xf0
    cmp r0, #0
    ble .L0809A510
    adds r1, r0, #0
.L0809A510:
    cmp r0, #0
    bge .L0809A51A
    movs r2, #0x80
    lsls r2, r2, #1
    adds r4, r0, r2
.L0809A51A:
    cmp r4, #0xf0
    bgt .L0809A528
    adds r0, r4, #0
    cmp r0, #0
    bge .L0809A52A
    movs r0, #0
    b .L0809A52A
.L0809A528:
    movs r0, #0xf0
.L0809A52A:
    adds r4, r0, #0
    cmp r1, #0xf0
    bgt .L0809A538
    cmp r1, #0
    bge .L0809A53A
    movs r1, #0
    b .L0809A53A
.L0809A538:
    movs r1, #0xf0
.L0809A53A:
    ldr r2, .L0809A55C @ =gDispIo
    adds r3, r2, #0
    adds r3, #0x2d
    movs r0, #0
    strb r1, [r3]
    adds r1, r2, #0
    adds r1, #0x31
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x2c
    strb r4, [r0]
    subs r1, #1
    movs r0, #0xa0
    strb r0, [r1]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A55C: .4byte gDispIo
    func_end func_0809A504

    thumb_func_start func_0809A560
func_0809A560: @ 0x0809A560
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    movs r4, #0xa
    subs r4, r4, r0
    lsls r0, r4, #3
    muls r0, r4, r0
    movs r1, #0x64
    bl __divsi3
    movs r5, #8
    subs r5, r5, r0
    lsls r0, r4, #4
    muls r0, r4, r0
    movs r1, #0x64
    bl __divsi3
    movs r3, #0x10
    subs r3, r3, r0
    adds r0, r6, #0
    adds r0, #0x4f
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r1, r5, #0
    muls r1, r0, r1
    mov r8, r1
    adds r0, r6, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r7, r5, #0
    muls r7, r0, r7
    ldr r4, .L0809A64C @ =gDispIo
    adds r2, r4, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r4, #0
    adds r0, #0x44
    movs r1, #0
    strb r3, [r0]
    movs r0, #0x10
    subs r0, r0, r3
    adds r2, #9
    strb r0, [r2]
    adds r0, r4, #0
    adds r0, #0x46
    strb r1, [r0]
    mov r0, r8
    lsls r5, r0, #0x10
    lsrs r5, r5, #0x10
    lsls r4, r7, #0x10
    lsrs r4, r4, #0x10
    movs r0, #0
    adds r1, r5, #0
    adds r2, r4, #0
    bl SetBgOffset
    movs r0, #1
    adds r1, r5, #0
    adds r2, r4, #0
    bl SetBgOffset
    adds r2, r7, #4
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    adds r1, r5, #0
    bl SetBgOffset
    mov r1, r8
    rsbs r0, r1, #0
    adds r1, r6, #0
    adds r1, #0x52
    strh r0, [r1]
    rsbs r1, r7, #0
    adds r2, r6, #0
    adds r2, #0x54
    strh r1, [r2]
    bl func_0809A504
    adds r0, r6, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0809A634
    movs r1, #0xd8
    mov r0, r8
    subs r1, r1, r0
    movs r2, #0x58
    subs r2, r2, r7
    movs r0, #0
    bl func_08007CF0
.L0809A634:
    ldr r0, [r6, #0x2c]
    cmp r0, #0xa
    bne .L0809A640
    adds r0, r6, #0
    bl Proc_Break
.L0809A640:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A64C: .4byte gDispIo
    func_end func_0809A560

    thumb_func_start func_0809A650
func_0809A650: @ 0x0809A650
    push {r4, r5, lr}
    adds r4, r0, #0
    movs r5, #0
    str r5, [r4, #0x2c]
    adds r0, #0x4f
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    ble .L0809A688
    movs r0, #1
    bl SetUiSpinningArrowFastMaybe
    adds r2, r4, #0
    adds r2, #0x3c
    ldrb r0, [r2]
    cmp r0, #2
    bne .L0809A684
    adds r1, r4, #0
    adds r1, #0x3d
    movs r0, #1
    ldrb r3, [r1]
    subs r0, r0, r3
    strb r0, [r1]
    strb r5, [r2]
    b .L0809A688
.L0809A684:
    adds r0, #1
    strb r0, [r2]
.L0809A688:
    adds r0, r4, #0
    adds r0, #0x4f
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L0809A6BA
    movs r0, #0
    bl SetUiSpinningArrowFastMaybe
    adds r2, r4, #0
    adds r2, #0x3c
    ldrb r0, [r2]
    cmp r0, #0
    bne .L0809A6B6
    adds r0, r4, #0
    adds r0, #0x3d
    movs r1, #1
    ldrb r3, [r0]
    subs r1, r1, r3
    strb r1, [r0]
    movs r0, #2
    b .L0809A6B8
.L0809A6B6:
    subs r0, #1
.L0809A6B8:
    strb r0, [r2]
.L0809A6BA:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0809A650

    thumb_func_start func_0809A6C0
func_0809A6C0: @ 0x0809A6C0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r7, r0, #0
    ldr r0, [r7, #0x2c]
    adds r0, #1
    str r0, [r7, #0x2c]
    movs r5, #0xa
    subs r5, r5, r0
    lsls r0, r5, #3
    muls r0, r5, r0
    movs r1, #0x64
    bl __divsi3
    movs r4, #8
    subs r4, r4, r0
    lsls r0, r5, #4
    muls r0, r5, r0
    movs r1, #0x64
    bl __divsi3
    movs r2, #0x10
    subs r2, r2, r0
    lsls r4, r4, #3
    subs r4, #0x40
    adds r0, r7, #0
    adds r0, #0x4f
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r1, r4, #0
    muls r1, r0, r1
    mov sb, r1
    adds r0, r7, #0
    adds r0, #0x50
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r3, r4, #0
    muls r3, r0, r3
    mov r8, r3
    ldr r6, .L0809A814 @ =gDispIo
    movs r0, #0x3c
    adds r0, r0, r6
    mov sl, r0
    movs r0, #0x3f
    mov r1, sl
    ldrb r1, [r1]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    mov r3, sl
    strb r0, [r3]
    movs r0, #0x10
    subs r0, r0, r2
    movs r1, #0
    ldr r3, .L0809A818 @ =0x030028B4
    strb r0, [r3]
    ldr r0, .L0809A81C @ =0x030028B5
    strb r2, [r0]
    ldr r2, .L0809A820 @ =0x030028B6
    strb r1, [r2]
    mov r3, sb
    lsls r5, r3, #0x10
    lsrs r5, r5, #0x10
    mov r0, r8
    lsls r4, r0, #0x10
    lsrs r4, r4, #0x10
    movs r0, #0
    adds r1, r5, #0
    adds r2, r4, #0
    bl SetBgOffset
    movs r0, #1
    adds r1, r5, #0
    adds r2, r4, #0
    bl SetBgOffset
    mov r2, r8
    adds r2, #4
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    adds r1, r5, #0
    bl SetBgOffset
    mov r1, sb
    rsbs r0, r1, #0
    adds r1, r7, #0
    adds r1, #0x52
    movs r4, #0
    strh r0, [r1]
    mov r2, r8
    rsbs r1, r2, #0
    adds r2, r7, #0
    adds r2, #0x54
    strh r1, [r2]
    bl func_0809A504
    adds r0, r7, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0809A7A6
    movs r1, #0xd8
    mov r3, sb
    subs r1, r1, r3
    movs r2, #0x58
    mov r0, r8
    subs r2, r2, r0
    movs r0, #0
    bl func_08007CF0
.L0809A7A6:
    ldr r0, [r7, #0x2c]
    cmp r0, #0xa
    bne .L0809A806
    adds r0, r7, #0
    bl Proc_Break
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r6, #0xc]
    ands r0, r2
    movs r2, #1
    orrs r0, r2
    strb r0, [r6, #0xc]
    movs r2, #3
    ldrb r0, [r6, #0x10]
    orrs r0, r2
    strb r0, [r6, #0x10]
    ldrb r3, [r6, #0x14]
    ands r1, r3
    movs r0, #2
    orrs r1, r0
    strb r1, [r6, #0x14]
    ldrb r0, [r6, #0x18]
    orrs r2, r0
    strb r2, [r6, #0x18]
    movs r0, #0x3f
    mov r1, sl
    ldrb r1, [r1]
    ands r0, r1
    mov r2, sl
    strb r0, [r2]
    ldr r3, .L0809A818 @ =0x030028B4
    strb r4, [r3]
    ldr r0, .L0809A81C @ =0x030028B5
    strb r4, [r0]
    ldr r1, .L0809A820 @ =0x030028B6
    strb r4, [r1]
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r2, [r6, #1]
    ands r0, r2
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r6, #1]
.L0809A806:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A814: .4byte gDispIo
.L0809A818: .4byte 0x030028B4
.L0809A81C: .4byte 0x030028B5
.L0809A820: .4byte 0x030028B6
    func_end func_0809A6C0

    thumb_func_start func_0809A824
func_0809A824: @ 0x0809A824
    push {lr}
    adds r2, r0, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    adds r1, r2, #0
    adds r1, #0x3d
    ldrb r1, [r1]
    bl func_0809E3D8
    pop {r0}
    bx r0
    func_end func_0809A824

    thumb_func_start func_0809A83C
func_0809A83C: @ 0x0809A83C
    adds r3, r0, #0
    ldr r2, .L0809A844 @ =0x08CC52D8
    b .L0809A864
    .align 2, 0
.L0809A844: .4byte 0x08CC52D8
.L0809A848:
    ldr r0, [r2]
    cmp r3, r0
    bne .L0809A862
    cmp r1, #3
    ble .L0809A856
    ldr r0, [r2, #4]
    b .L0809A86C
.L0809A856:
    cmp r1, #1
    ble .L0809A85E
    ldr r0, [r2, #8]
    b .L0809A86C
.L0809A85E:
    ldr r0, [r2, #0xc]
    b .L0809A86C
.L0809A862:
    adds r2, #0x10
.L0809A864:
    ldr r0, [r2]
    cmp r0, #0
    bne .L0809A848
    movs r0, #0
.L0809A86C:
    bx lr
    func_end func_0809A83C

    thumb_func_start func_0809A870
func_0809A870: @ 0x0809A870
    push {r4, r5, lr}
    adds r5, r0, #0
    movs r1, #3
    bl __modsi3
    cmp r0, #0
    bne .L0809A894
    ldr r4, .L0809A890 @ =0x08CC52D8
    adds r0, r5, #0
    movs r1, #3
    bl __divsi3
    lsls r0, r0, #4
    adds r4, #4
    b .L0809A8BA
    .align 2, 0
.L0809A890: .4byte 0x08CC52D8
.L0809A894:
    cmp r0, #1
    beq .L0809A8AC
    ldr r4, .L0809A8A8 @ =0x08CC52D8
    adds r0, r5, #0
    movs r1, #3
    bl __divsi3
    lsls r0, r0, #4
    adds r4, #0xc
    b .L0809A8BA
    .align 2, 0
.L0809A8A8: .4byte 0x08CC52D8
.L0809A8AC:
    ldr r4, .L0809A8C4 @ =0x08CC52D8
    adds r0, r5, #0
    movs r1, #3
    bl __divsi3
    lsls r0, r0, #4
    adds r4, #8
.L0809A8BA:
    adds r0, r0, r4
    ldr r0, [r0]
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L0809A8C4: .4byte 0x08CC52D8
    func_end func_0809A870

    thumb_func_start func_0809A8C8
func_0809A8C8: @ 0x0809A8C8
    push {r4, lr}
    ldr r4, .L0809A8E0 @ =0x08CC52D8
    movs r1, #3
    bl __divsi3
    lsls r0, r0, #4
    adds r0, r0, r4
    ldr r0, [r0]
    pop {r4}
    pop {r1}
    bx r1
    .align 2, 0
.L0809A8E0: .4byte 0x08CC52D8
    func_end func_0809A8C8

    thumb_func_start func_0809A8E4
func_0809A8E4: @ 0x0809A8E4
    push {r4, r5, r6, lr}
    sub sp, #4
    ldr r2, [r0, #0x30]
    movs r3, #0x8f
    lsls r3, r3, #6
    movs r0, #0x90
    movs r1, #3
    bl func_0808F808
    movs r6, #0x9c
    lsls r6, r6, #5
    movs r5, #0x94
    movs r4, #2
.L0809A8FE:
    str r6, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x12
    ldr r3, .L0809A920 @ =0x08B905F8
    bl PutSpriteExt
    adds r6, #4
    adds r5, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L0809A8FE
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A920: .4byte 0x08B905F8
    func_end func_0809A8E4

    thumb_func_start func_0809A924
func_0809A924: @ 0x0809A924
    push {r4, r5, r6, lr}
    sub sp, #0x20
    adds r5, r0, #0
    adds r4, r1, #0
    ldr r0, .L0809A99C @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl GetChapterInfo
    adds r0, #0x8e
    ldrh r0, [r0]
    bl DecodeMsg
    adds r6, r0, #0
    ldr r0, .L0809A9A0 @ =0x06010000
    adds r5, r5, r0
    mov r0, sp
    adds r1, r5, #0
    movs r2, #1
    bl InitSpriteTextFont
    ldr r0, .L0809A9A4 @ =0x08194674
    adds r4, #0x10
    lsls r4, r4, #5
    adds r1, r4, #0
    movs r2, #0x20
    bl ApplyPaletteExt
    add r4, sp, #0x18
    adds r0, r4, #0
    bl InitSpriteText
    mov r0, sp
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    adds r0, r4, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    movs r0, #0x60
    adds r1, r6, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r0, r4, #0
    movs r2, #0
    adds r3, r6, #0
    bl Text_InsertDrawString
    movs r0, #0
    bl SetTextFont
    add sp, #0x20
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809A99C: .4byte gPlaySt
.L0809A9A0: .4byte 0x06010000
.L0809A9A4: .4byte 0x08194674
    func_end func_0809A924

    thumb_func_start func_0809A9A8
func_0809A9A8: @ 0x0809A9A8
    push {r4, r5, r6, lr}
    sub sp, #8
    adds r5, r0, #0
    bl func_080992BC
    adds r6, r0, #0
    ldr r4, .L0809AAD8 @ =gDispIo
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r1, [r4]
    ands r0, r1
    strb r0, [r4]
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
    ldrb r2, [r4, #0xc]
    ands r0, r2
    strb r0, [r4, #0xc]
    adds r0, r1, #0
    ldrb r2, [r4, #0x10]
    ands r0, r2
    movs r2, #2
    orrs r0, r2
    strb r0, [r4, #0x10]
    ldrb r0, [r4, #0x14]
    ands r1, r0
    strb r1, [r4, #0x14]
    movs r0, #3
    ldrb r1, [r4, #0x18]
    orrs r0, r1
    strb r0, [r4, #0x18]
    bl InitFaces
    bl ResetText
    bl InitIcons
    bl UnpackUiWindowFrameGraphics
    bl ApplySystemObjectsGraphics
    ldr r2, .L0809AADC @ =0x0000FFFC
    movs r0, #0
    movs r1, #4
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #2
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #4
    bl ApplyIconPalettes
    bl PrepRestartMuralBackground
    movs r0, #7
    bl EnableBgSync
    adds r0, r5, #0
    bl StartGreenText
    ldr r0, .L0809AAE0 @ =0x02012A90
    movs r1, #8
    bl InitText
    movs r1, #0xe0
    lsls r1, r1, #4
    movs r3, #0xc0
    lsls r3, r3, #4
    movs r0, #0
    str r0, [sp]
    str r5, [sp, #4]
    movs r0, #0xd
    movs r2, #0xf
    bl StartSysBrownBox
    movs r0, #0
    movs r1, #0x90
    movs r2, #0x10
    movs r3, #0
    bl EnableSysBrownBox
    movs r0, #0xe0
    lsls r0, r0, #7
    movs r1, #1
    bl func_0809A924
    ldr r4, .L0809AAE4 @ =gPlaySt
    movs r0, #0xe
    ldrsb r0, [r4, r0]
    bl GetChapterInfo
    movs r1, #0
    ldrb r2, [r4, #0x1b]
    cmp r2, #3
    bne .L0809AAA0
    movs r1, #1
.L0809AAA0:
    adds r0, #0x84
    adds r0, r0, r1
    ldrb r0, [r0]
    str r0, [r5, #0x30]
    movs r0, #0xf0
    lsls r0, r0, #7
    movs r1, #2
    bl DrawAtMenuUpfx
    ldr r0, .L0809AAE8 @ =func_0809A8E4
    adds r1, r5, #0
    bl StartParallelWorker
    movs r0, #0x80
    lsls r0, r0, #2
    movs r1, #3
    movs r2, #1
    bl InitTalk
    ldrb r0, [r4, #0xe]
    cmp r0, #0x2e
    bne .L0809AAEC
    adds r0, r5, #0
    movs r1, #3
    bl Proc_Goto
    b .L0809AB1C
    .align 2, 0
.L0809AAD8: .4byte gDispIo
.L0809AADC: .4byte 0x0000FFFC
.L0809AAE0: .4byte 0x02012A90
.L0809AAE4: .4byte gPlaySt
.L0809AAE8: .4byte func_0809A8E4
.L0809AAEC:
    cmp r6, #0x4b
    bne .L0809AAF8
    movs r0, #0x99
    bl SetFlag
    b .L0809AB1C
.L0809AAF8:
    movs r0, #0x99
    bl CheckFlag
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809AB1C
    movs r0, #0xe
    ldrsb r0, [r4, r0]
    cmp r0, #0x2a
    bgt .L0809AB1C
    movs r6, #0x4b
    movs r0, #0x99
    bl ClearFlag
    adds r0, r5, #0
    movs r1, #4
    bl Proc_Goto
.L0809AB1C:
    ldr r3, .L0809AB34 @ =0x00000202
    movs r0, #0
    str r0, [sp]
    adds r0, r6, #0
    movs r1, #0xd4
    movs r2, #0x52
    bl func_08008F18
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809AB34: .4byte 0x00000202
    func_end func_0809A9A8

    thumb_func_start func_0809AB38
func_0809AB38: @ 0x0809AB38
    push {r4, lr}
    sub sp, #0x10
    adds r4, r0, #0
    bl func_08099268
    str r0, [r4, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    str r0, [sp]
    ldr r0, .L0809AB74 @ =0x06011000
    str r0, [sp, #4]
    str r3, [sp, #8]
    movs r0, #0
    str r0, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x10
    adds r2, r3, #0
    bl func_08087BFC
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L0809AB78 @ =0x0004004E
    orrs r0, r1
    bl SetCgFlags
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809AB74: .4byte 0x06011000
.L0809AB78: .4byte 0x0004004E
    func_end func_0809AB38

    thumb_func_start func_0809AB7C
func_0809AB7C: @ 0x0809AB7C
    push {r4, lr}
    sub sp, #0x10
    adds r4, r0, #0
    bl func_08099240
    str r0, [r4, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    str r0, [sp]
    ldr r0, .L0809ABB8 @ =0x06011000
    str r0, [sp, #4]
    str r3, [sp, #8]
    str r4, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x10
    adds r2, r3, #0
    bl func_08087BFC
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L0809ABBC @ =0x0004000A
    orrs r0, r1
    bl SetCgFlags
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809ABB8: .4byte 0x06011000
.L0809ABBC: .4byte 0x0004000A
    func_end func_0809AB7C

    thumb_func_start func_0809ABC0
func_0809ABC0: @ 0x0809ABC0
    push {lr}
    sub sp, #0x10
    adds r2, r0, #0
    ldr r1, .L0809ABD8 @ =gPlaySt
    adds r1, #0x2b
    movs r0, #1
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L0809ABE0
    ldr r0, .L0809ABDC @ =0x00000FBD
    b .L0809ABE2
    .align 2, 0
.L0809ABD8: .4byte gPlaySt
.L0809ABDC: .4byte 0x00000FBD
.L0809ABE0:
    ldr r0, .L0809AC14 @ =0x00000FBE
.L0809ABE2:
    str r0, [r2, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    ldr r0, [r2, #0x2c]
    str r0, [sp]
    ldr r0, .L0809AC18 @ =0x06011000
    str r0, [sp, #4]
    str r3, [sp, #8]
    str r2, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x10
    adds r2, r3, #0
    bl func_08087BFC
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L0809AC1C @ =0x0004000A
    orrs r0, r1
    bl SetCgFlags
    add sp, #0x10
    pop {r0}
    bx r0
    .align 2, 0
.L0809AC14: .4byte 0x00000FBE
.L0809AC18: .4byte 0x06011000
.L0809AC1C: .4byte 0x0004000A
    func_end func_0809ABC0

    thumb_func_start func_0809AC20
func_0809AC20: @ 0x0809AC20
    push {lr}
    sub sp, #0x10
    adds r2, r0, #0
    ldr r1, .L0809AC38 @ =gPlaySt
    adds r1, #0x2b
    movs r0, #1
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L0809AC40
    ldr r0, .L0809AC3C @ =0x00000FBF
    b .L0809AC44
    .align 2, 0
.L0809AC38: .4byte gPlaySt
.L0809AC3C: .4byte 0x00000FBF
.L0809AC40:
    movs r0, #0xfc
    lsls r0, r0, #4
.L0809AC44:
    str r0, [r2, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    ldr r0, [r2, #0x2c]
    str r0, [sp]
    ldr r0, .L0809AC74 @ =0x06011000
    str r0, [sp, #4]
    str r3, [sp, #8]
    str r2, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x10
    adds r2, r3, #0
    bl func_08087BFC
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L0809AC78 @ =0x0006000A
    orrs r0, r1
    bl SetCgFlags
    add sp, #0x10
    pop {r0}
    bx r0
    .align 2, 0
.L0809AC74: .4byte 0x06011000
.L0809AC78: .4byte 0x0006000A
    func_end func_0809AC20

    thumb_func_start func_0809AC7C
func_0809AC7C: @ 0x0809AC7C
    push {lr}
    sub sp, #4
    ldr r3, .L0809AC98 @ =0x00000202
    movs r0, #0
    str r0, [sp]
    movs r0, #0x41
    movs r1, #0xd4
    movs r2, #0x52
    bl func_08008F18
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L0809AC98: .4byte 0x00000202
    func_end func_0809AC7C

    thumb_func_start func_0809AC9C
func_0809AC9C: @ 0x0809AC9C
    push {lr}
    sub sp, #0x10
    adds r2, r0, #0
    ldr r1, .L0809ACB4 @ =gPlaySt
    adds r1, #0x2b
    movs r0, #1
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L0809ACBC
    ldr r0, .L0809ACB8 @ =0x00000FC1
    b .L0809ACBE
    .align 2, 0
.L0809ACB4: .4byte gPlaySt
.L0809ACB8: .4byte 0x00000FC1
.L0809ACBC:
    ldr r0, .L0809ACF0 @ =0x00000FC2
.L0809ACBE:
    str r0, [r2, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    ldr r0, [r2, #0x2c]
    str r0, [sp]
    ldr r0, .L0809ACF4 @ =0x06011000
    str r0, [sp, #4]
    str r3, [sp, #8]
    str r2, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x10
    adds r2, r3, #0
    bl func_08087BFC
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L0809ACF8 @ =0x0004000A
    orrs r0, r1
    bl SetCgFlags
    add sp, #0x10
    pop {r0}
    bx r0
    .align 2, 0
.L0809ACF0: .4byte 0x00000FC2
.L0809ACF4: .4byte 0x06011000
.L0809ACF8: .4byte 0x0004000A
    func_end func_0809AC9C

    thumb_func_start func_0809ACFC
func_0809ACFC: @ 0x0809ACFC
    push {r4, lr}
    adds r4, r0, #0
    bl func_08087D44
    adds r0, r4, #0
    bl EndAllProcChildren
    bl EndMuralBackground_
    movs r0, #0
    bl EndFaceById
    movs r0, #0
    bl SetOnHBlankA
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809ACFC

    thumb_func_start func_0809AD20
func_0809AD20: @ 0x0809AD20
    push {r4, lr}
    sub sp, #0x10
    adds r4, r0, #0
    bl func_08099284
    str r0, [r4, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    str r0, [sp]
    ldr r0, .L0809AD5C @ =0x06011000
    str r0, [sp, #4]
    str r3, [sp, #8]
    movs r0, #0
    str r0, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x10
    adds r2, r3, #0
    bl func_08087BFC
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L0809AD60 @ =0x0004004E
    orrs r0, r1
    bl SetCgFlags
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809AD5C: .4byte 0x06011000
.L0809AD60: .4byte 0x0004004E
    func_end func_0809AD20

    thumb_func_start func_0809AD64
func_0809AD64: @ 0x0809AD64
    push {r4, r5, lr}
    adds r5, r0, #0
    bl GetTalkChoiceResult
    cmp r0, #1
    bne .L0809ADB2
    bl func_080992A0
    adds r4, r0, #0
    bl GetGold
    cmp r0, r4
    blt .L0809ADA8
    cmp r4, #0
    ble .L0809AD9A
    rsbs r0, r4, #0
    bl AddGold
    ldr r0, .L0809ADA4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809AD9A
    movs r0, #0xb9
    bl m4aSongNumStart
.L0809AD9A:
    adds r0, r5, #0
    movs r1, #0
    bl Proc_Goto
    b .L0809ADBA
    .align 2, 0
.L0809ADA4: .4byte gPlaySt
.L0809ADA8:
    adds r0, r5, #0
    movs r1, #2
    bl Proc_Goto
    b .L0809ADBA
.L0809ADB2:
    adds r0, r5, #0
    movs r1, #1
    bl Proc_Goto
.L0809ADBA:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0809AD64

    thumb_func_start func_0809ADC0
func_0809ADC0: @ 0x0809ADC0
    push {r4, lr}
    adds r4, r0, #0
    bl GetTalkChoiceResult
    cmp r0, #1
    bne .L0809ADD6
    adds r0, r4, #0
    movs r1, #0
    bl Proc_Goto
    b .L0809ADDE
.L0809ADD6:
    adds r0, r4, #0
    movs r1, #1
    bl Proc_Goto
.L0809ADDE:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809ADC0

    thumb_func_start func_0809ADE4
func_0809ADE4: @ 0x0809ADE4
    push {r4, lr}
    sub sp, #0x10
    adds r4, r0, #0
    bl func_0809931C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809ADFC
    ldr r0, .L0809ADF8 @ =0x00000F85
    b .L0809ADFE
    .align 2, 0
.L0809ADF8: .4byte 0x00000F85
.L0809ADFC:
    ldr r0, .L0809AE34 @ =0x00000F83
.L0809ADFE:
    str r0, [r4, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    ldr r0, [r4, #0x2c]
    str r0, [sp]
    ldr r0, .L0809AE38 @ =0x06011000
    str r0, [sp, #4]
    str r3, [sp, #8]
    movs r0, #0
    str r0, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x10
    adds r2, r3, #0
    bl func_08087BFC
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L0809AE3C @ =0x0004004E
    orrs r0, r1
    bl SetCgFlags
    add sp, #0x10
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809AE34: .4byte 0x00000F83
.L0809AE38: .4byte 0x06011000
.L0809AE3C: .4byte 0x0004004E
    func_end func_0809ADE4

    thumb_func_start func_0809AE40
func_0809AE40: @ 0x0809AE40
    push {lr}
    sub sp, #0x10
    ldr r1, .L0809AE78 @ =0x00000F84
    str r1, [r0, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    str r1, [sp]
    ldr r0, .L0809AE7C @ =0x06011000
    str r0, [sp, #4]
    str r3, [sp, #8]
    movs r0, #0
    str r0, [sp, #0xc]
    movs r0, #0x16
    movs r1, #0x10
    adds r2, r3, #0
    bl func_08087BFC
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L0809AE80 @ =0x0004004E
    orrs r0, r1
    bl SetCgFlags
    add sp, #0x10
    pop {r0}
    bx r0
    .align 2, 0
.L0809AE78: .4byte 0x00000F84
.L0809AE7C: .4byte 0x06011000
.L0809AE80: .4byte 0x0004004E
    func_end func_0809AE40

    thumb_func_start func_0809AE84
func_0809AE84: @ 0x0809AE84
    push {lr}
    sub sp, #4
    movs r2, #0x80
    lsls r2, r2, #1
    movs r0, #0
    str r0, [sp]
    movs r0, #0x5e
    adds r1, r2, #0
    movs r3, #0x20
    bl CallSomeSoundMaybe
    add sp, #4
    pop {r0}
    bx r0
    func_end func_0809AE84

    thumb_func_start func_0809AEA0
func_0809AEA0: @ 0x0809AEA0
    push {lr}
    sub sp, #4
    movs r2, #0x80
    lsls r2, r2, #1
    movs r0, #0
    str r0, [sp]
    movs r0, #0x49
    adds r1, r2, #0
    movs r3, #0x20
    bl CallSomeSoundMaybe
    add sp, #4
    pop {r0}
    bx r0
    func_end func_0809AEA0

    thumb_func_start func_0809AEBC
func_0809AEBC: @ 0x0809AEBC
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r3, .L0809AEF4 @ =0x020229A2
    ldr r5, .L0809AEF8 @ =gPlaySt
    adds r1, r4, #0
    adds r1, #0x2c
    movs r2, #0xe
.L0809AECA:
    ldrh r0, [r3]
    strh r0, [r1]
    adds r3, #2
    adds r1, #2
    subs r2, #1
    cmp r2, #0
    bge .L0809AECA
    adds r0, r5, #0
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809AEEA
    movs r0, #0xee
    bl m4aSongNumStart
.L0809AEEA:
    movs r0, #0
    strh r0, [r4, #0x2a]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809AEF4: .4byte 0x020229A2
.L0809AEF8: .4byte gPlaySt
    func_end func_0809AEBC

    thumb_func_start func_0809AEFC
func_0809AEFC: @ 0x0809AEFC
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r6, r0, #0
    ldr r0, .L0809AF90 @ =0x020229A2
    mov ip, r0
    ldrh r0, [r6, #0x2a]
    adds r0, #1
    strh r0, [r6, #0x2a]
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x11
    movs r5, #0
    movs r7, #0x1f
    movs r0, #0xf8
    lsls r0, r0, #2
    mov sb, r0
    movs r0, #0xf8
    lsls r0, r0, #7
    mov r8, r0
.L0809AF24:
    lsls r1, r5, #1
    adds r0, r6, #0
    adds r0, #0x2c
    adds r0, r0, r1
    ldrh r1, [r0]
    movs r0, #0x1f
    ands r0, r1
    adds r3, r0, r4
    mov r0, sb
    ands r0, r1
    lsrs r0, r0, #5
    adds r2, r0, r4
    mov r0, r8
    ands r0, r1
    lsrs r0, r0, #0xa
    adds r0, r0, r4
    cmp r3, #0x1f
    ble .L0809AF4A
    movs r3, #0x1f
.L0809AF4A:
    cmp r2, #0x1f
    ble .L0809AF50
    movs r2, #0x1f
.L0809AF50:
    cmp r0, #0x1f
    ble .L0809AF56
    movs r0, #0x1f
.L0809AF56:
    ands r3, r7
    ands r2, r7
    lsls r1, r2, #5
    adds r1, r3, r1
    ands r0, r7
    lsls r0, r0, #0xa
    adds r1, r1, r0
    mov r0, ip
    strh r1, [r0]
    movs r0, #2
    add ip, r0
    adds r5, #1
    cmp r5, #0xe
    ble .L0809AF24
    bl EnablePalSync
    ldrh r0, [r6, #0x2a]
    cmp r0, #0x10
    bne .L0809AF82
    adds r0, r6, #0
    bl Proc_Break
.L0809AF82:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809AF90: .4byte 0x020229A2
    func_end func_0809AEFC

    thumb_func_start func_0809AF94
func_0809AF94: @ 0x0809AF94
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r6, r0, #0
    ldr r0, .L0809B028 @ =0x020229A2
    mov ip, r0
    ldrh r0, [r6, #0x2a]
    subs r0, #1
    strh r0, [r6, #0x2a]
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x11
    movs r5, #0
    movs r7, #0x1f
    movs r0, #0xf8
    lsls r0, r0, #2
    mov sb, r0
    movs r0, #0xf8
    lsls r0, r0, #7
    mov r8, r0
.L0809AFBC:
    lsls r1, r5, #1
    adds r0, r6, #0
    adds r0, #0x2c
    adds r0, r0, r1
    ldrh r1, [r0]
    movs r0, #0x1f
    ands r0, r1
    adds r3, r0, r4
    mov r0, sb
    ands r0, r1
    lsrs r0, r0, #5
    adds r2, r0, r4
    mov r0, r8
    ands r0, r1
    lsrs r0, r0, #0xa
    adds r0, r0, r4
    cmp r3, #0x1f
    ble .L0809AFE2
    movs r3, #0x1f
.L0809AFE2:
    cmp r2, #0x1f
    ble .L0809AFE8
    movs r2, #0x1f
.L0809AFE8:
    cmp r0, #0x1f
    ble .L0809AFEE
    movs r0, #0x1f
.L0809AFEE:
    ands r3, r7
    ands r2, r7
    lsls r1, r2, #5
    adds r1, r3, r1
    ands r0, r7
    lsls r0, r0, #0xa
    adds r1, r1, r0
    mov r0, ip
    strh r1, [r0]
    movs r0, #2
    add ip, r0
    adds r5, #1
    cmp r5, #0xe
    ble .L0809AFBC
    bl EnablePalSync
    ldrh r0, [r6, #0x2a]
    cmp r0, #0
    bne .L0809B01A
    adds r0, r6, #0
    bl Proc_Break
.L0809B01A:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809B028: .4byte 0x020229A2
    func_end func_0809AF94

    thumb_func_start func_0809B02C
func_0809B02C: @ 0x0809B02C
    push {lr}
    adds r1, r0, #0
    ldr r0, .L0809B03C @ =0x08CC5760
    bl Proc_StartBlocking
    pop {r0}
    bx r0
    .align 2, 0
.L0809B03C: .4byte 0x08CC5760
    func_end func_0809B02C
