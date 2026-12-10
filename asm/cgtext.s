    .include "asm_prelude.inc"

    thumb_func_start SetCgFlags
SetCgFlags: @ 0x08087474
    ldr r3, .L08087484 @ =0x0203E738
    lsls r0, r0, #0xa
    ldr r1, [r3, #0x48]
    ldr r2, .L08087488 @ =0x000003FF
    ands r1, r2
    orrs r1, r0
    str r1, [r3, #0x48]
    bx lr
    .align 2, 0
.L08087484: .4byte 0x0203E738
.L08087488: .4byte 0x000003FF
    func_end SetCgFlags

    thumb_func_start func_0808748C
func_0808748C: @ 0x0808748C
    push {r4, lr}
    ldr r4, .L080874AC @ =0x0203E738
    ldr r3, [r4, #0x48]
    lsrs r2, r3, #0xa
    ldr r1, .L080874B0 @ =0x003FFFFF
    ands r1, r0
    orrs r2, r1
    lsls r2, r2, #0xa
    ldr r0, .L080874B4 @ =0x000003FF
    ands r0, r3
    orrs r0, r2
    str r0, [r4, #0x48]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080874AC: .4byte 0x0203E738
.L080874B0: .4byte 0x003FFFFF
.L080874B4: .4byte 0x000003FF
    func_end func_0808748C

    thumb_func_start func_080874B8
func_080874B8: @ 0x080874B8
    push {r4, lr}
    adds r4, r0, #0
    bl func_080874D8
    adds r1, r0, #0
    ldr r0, .L080874D4 @ =0x003FFFFF
    eors r0, r4
    ands r0, r1
    bl SetCgFlags
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080874D4: .4byte 0x003FFFFF
    func_end func_080874B8

    thumb_func_start func_080874D8
func_080874D8: @ 0x080874D8
    ldr r0, .L080874E0 @ =0x0203E738
    ldr r0, [r0, #0x48]
    lsrs r0, r0, #0xa
    bx lr
    .align 2, 0
.L080874E0: .4byte 0x0203E738
    func_end func_080874D8

    thumb_func_start func_080874E4
func_080874E4: @ 0x080874E4
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    lsls r1, r1, #0x10
    lsrs r1, r1, #0x10
    movs r2, #0x20
    orrs r1, r2
    ldr r2, .L08087500 @ =0x0203E738
    lsls r1, r1, #8
    adds r1, #0x40
    adds r0, r0, r1
    adds r2, #0x4c
    strh r0, [r2]
    bx lr
    .align 2, 0
.L08087500: .4byte 0x0203E738
    func_end func_080874E4

    thumb_func_start func_08087504
func_08087504: @ 0x08087504
    ldr r0, .L0808750C @ =0x0203E738
    adds r0, #0x4c
    ldrh r0, [r0]
    bx lr
    .align 2, 0
.L0808750C: .4byte 0x0203E738
    func_end func_08087504

    thumb_func_start func_08087510
func_08087510: @ 0x08087510
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    lsls r1, r1, #0x10
    ldr r2, .L08087524 @ =0x0203E738
    lsrs r1, r1, #8
    adds r0, r0, r1
    adds r2, #0x4e
    strh r0, [r2]
    bx lr
    .align 2, 0
.L08087524: .4byte 0x0203E738
    func_end func_08087510

    thumb_func_start func_08087528
func_08087528: @ 0x08087528
    ldr r0, .L08087530 @ =0x0203E738
    adds r0, #0x4e
    ldrh r0, [r0]
    bx lr
    .align 2, 0
.L08087530: .4byte 0x0203E738
    func_end func_08087528

    thumb_func_start func_08087534
func_08087534: @ 0x08087534
    push {r4, r5, lr}
    ldr r0, .L08087594 @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    cmp r4, #0xa0
    bls .L08087546
    movs r4, #0
.L08087546:
    ldr r0, .L08087598 @ =0x0203E738
    adds r5, r0, #0
    adds r5, #0x48
    ldrb r1, [r5]
    lsls r0, r1, #0x1b
    lsrs r0, r0, #0x18
    subs r0, #0x20
    cmp r4, r0
    bne .L08087568
    bl func_08087504
    ldr r1, .L0808759C @ =0x04000050
    strh r0, [r1]
    bl func_08087528
    ldr r1, .L080875A0 @ =0x04000052
    strh r0, [r1]
.L08087568:
    cmp r4, #0
    beq .L0808757A
    ldrh r5, [r5]
    lsls r0, r5, #0x16
    lsrs r0, r0, #0x1b
    lsls r0, r0, #3
    adds r0, #4
    cmp r4, r0
    bne .L0808758E
.L0808757A:
    ldr r2, .L0808759C @ =0x04000050
    ldr r1, .L080875A4 @ =0x030028AC
    ldrh r0, [r1]
    strh r0, [r2]
    adds r2, #2
    ldrb r3, [r1, #9]
    lsls r0, r3, #8
    ldrb r1, [r1, #8]
    orrs r0, r1
    strh r0, [r2]
.L0808758E:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08087594: .4byte 0x04000006
.L08087598: .4byte 0x0203E738
.L0808759C: .4byte 0x04000050
.L080875A0: .4byte 0x04000052
.L080875A4: .4byte 0x030028AC
    func_end func_08087534

    thumb_func_start func_080875A8
func_080875A8: @ 0x080875A8
    push {r4, r5, r6, lr}
    sub sp, #0x40
    adds r2, r0, #0
    add r3, sp, #0x18
    ldr r1, [r2, #0x2c]
    adds r6, r3, #0
    ldrb r0, [r1]
    cmp r0, #0x80
    bne .L08087676
    ldrb r0, [r1, #1]
    cmp r0, #0x23
    bne .L08087676
    adds r0, r1, #2
    str r0, [r2, #0x2c]
    add r5, sp, #0x38
    adds r4, r2, #0
    adds r4, #0x61
    ldrb r1, [r1, #2]
    cmp r1, #1
    beq .L080875E2
.L080875D0:
    ldr r0, [r2, #0x2c]
    ldrb r1, [r0]
    strb r1, [r3]
    adds r1, r0, #1
    str r1, [r2, #0x2c]
    adds r3, #1
    ldrb r0, [r0, #1]
    cmp r0, #1
    bne .L080875D0
.L080875E2:
    ldr r0, [r2, #0x2c]
    adds r0, #1
    str r0, [r2, #0x2c]
    movs r0, #0
    strb r0, [r3]
    movs r0, #0x80
    lsls r0, r0, #9
    bl func_0808748C
    ldr r1, .L08087630 @ =0x06017800
    mov r0, sp
    movs r2, #0x12
    bl InitSpriteTextFont
    mov r0, sp
    bl SetTextFont
    adds r0, r5, #0
    bl InitSpriteText
    adds r0, r5, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    movs r0, #0
    bl SetTextFontGlyphs
    adds r0, r6, #0
    bl GetStringTextLen
    adds r1, r0, #0
    cmp r1, #0x30
    ble .L08087634
    subs r0, #0x29
    cmp r0, #0
    bge .L0808762C
    adds r0, #7
.L0808762C:
    asrs r0, r0, #3
    b .L08087636
    .align 2, 0
.L08087630: .4byte 0x06017800
.L08087634:
    movs r0, #0
.L08087636:
    strb r0, [r4]
    ldrb r0, [r4]
    adds r0, #6
    lsls r0, r0, #3
    adds r1, r6, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r0, r5, #0
    movs r2, #0
    adds r3, r6, #0
    bl Text_InsertDrawString
    movs r0, #0
    bl SetTextFont
    ldr r0, .L08087680 @ =0x08194674
    movs r1, #0x90
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L08087684 @ =0x0819D20C
    movs r1, #0x88
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L08087688 @ =0x0819D174
    ldr r1, .L0808768C @ =0x06017A00
    bl Decompress
.L08087676:
    add sp, #0x40
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08087680: .4byte 0x08194674
.L08087684: .4byte 0x0819D20C
.L08087688: .4byte 0x0819D174
.L0808768C: .4byte 0x06017A00
    func_end func_080875A8

    thumb_func_start func_08087690
func_08087690: @ 0x08087690
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x14
    adds r6, r0, #0
    movs r0, #0
    str r0, [sp, #4]
    str r0, [sp, #8]
    adds r1, r6, #0
    adds r1, #0x55
    strb r0, [r1]
    adds r1, #1
    strb r0, [r1]
    bl func_080874D8
    lsrs r0, r0, #0xb
    movs r1, #7
    ands r0, r1
    cmp r0, #0
    beq .L080876CA
    bl func_080874D8
    lsrs r0, r0, #0xb
    movs r1, #7
    ands r0, r1
    subs r0, #1
    b .L080876CE
.L080876CA:
    bl GetTextPrintDelay
.L080876CE:
    adds r1, r6, #0
    adds r1, #0x52
    strb r0, [r1]
    adds r0, r6, #0
    adds r0, #0x60
    movs r2, #0
    strb r2, [r0]
    movs r0, #0
    ldrsb r0, [r1, r0]
    movs r1, #0x7f
    cmp r0, #0
    beq .L080876E8
    movs r1, #1
.L080876E8:
    adds r0, r6, #0
    adds r0, #0x53
    strb r1, [r0]
    adds r0, #1
    strb r2, [r0]
    adds r0, #0xa
    strb r2, [r0]
    adds r0, r6, #0
    bl func_080875A8
    adds r0, r6, #0
    adds r0, #0x5b
    movs r1, #0
    ldrsb r1, [r0, r1]
    adds r7, r0, #0
    movs r0, #0x5c
    adds r0, r0, r6
    mov sb, r0
    cmp r1, #0
    blt .L0808771A
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bge .L0808774C
.L0808771A:
    movs r0, #1
    bl SetTextFontGlyphs
    ldr r0, [r6, #0x2c]
    add r2, sp, #8
    add r1, sp, #4
    bl func_08087EFC
    movs r0, #0
    bl SetTextFontGlyphs
    ldr r1, [sp, #4]
    adds r0, r1, #7
    cmp r0, #0
    bge .L0808773A
    adds r0, #7
.L0808773A:
    asrs r0, r0, #3
    strb r0, [r7]
    ldr r0, [sp, #8]
    cmp r0, #0
    bge .L08087746
    adds r0, #7
.L08087746:
    asrs r0, r0, #3
    mov r1, sb
    strb r0, [r1]
.L0808774C:
    bl func_080874D8
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L0808775A
    b .L080878AC
.L0808775A:
    movs r2, #0x58
    adds r2, r2, r6
    mov r8, r2
    mov r3, sb
    movs r0, #0
    ldrsb r0, [r3, r0]
    ldrb r5, [r2]
    subs r0, r5, r0
    subs r0, #1
    str r0, [sp, #0x10]
    bl func_080874D8
    movs r1, #2
    ands r1, r0
    cmp r1, #0
    beq .L080877F8
    adds r5, r6, #0
    adds r5, #0x57
    movs r0, #0
    ldrsb r0, [r7, r0]
    ldrb r1, [r5]
    subs r0, r1, r0
    subs r0, #2
    str r0, [sp, #0xc]
    bl func_080874D8
    movs r2, #0xc0
    lsls r2, r2, #8
    mov sl, r2
    ands r0, r2
    lsrs r0, r0, #0xe
    movs r3, #0
    ldrsb r3, [r7, r3]
    ldrb r7, [r5]
    subs r1, r7, r3
    subs r1, #2
    mov r2, sb
    movs r4, #0
    ldrsb r4, [r2, r4]
    mov r7, r8
    ldrb r2, [r7]
    subs r2, r2, r4
    mov ip, r2
    subs r2, #1
    adds r3, #2
    adds r4, #2
    str r4, [sp]
    bl func_08009C18
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #3
    ands r1, r0
    cmp r1, #0
    bne .L0808786A
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #0xb
    ands r1, r0
    movs r4, #3
    cmp r1, #0
    beq .L080877DC
    movs r4, #5
.L080877DC:
    bl func_080874D8
    mov r3, sl
    ands r0, r3
    lsrs r0, r0, #0xe
    ldrb r1, [r5]
    subs r1, #1
    mov r5, r8
    ldrb r2, [r5]
    subs r2, #2
    adds r3, r4, #0
    bl func_08009A90
    b .L0808786A
.L080877F8:
    adds r5, r6, #0
    adds r5, #0x57
    ldrb r0, [r5]
    adds r0, #1
    str r0, [sp, #0xc]
    bl func_080874D8
    movs r1, #0xc0
    lsls r1, r1, #8
    mov sl, r1
    ands r0, r1
    lsrs r0, r0, #0xe
    ldrb r1, [r5]
    adds r1, #1
    mov r2, sb
    movs r4, #0
    ldrsb r4, [r2, r4]
    mov r3, r8
    ldrb r2, [r3]
    subs r2, r2, r4
    mov ip, r2
    subs r2, #1
    movs r3, #0
    ldrsb r3, [r7, r3]
    adds r3, #2
    adds r4, #2
    str r4, [sp]
    bl func_08009C18
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #3
    ands r1, r0
    cmp r1, #0
    bne .L0808786A
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #0xb
    ands r1, r0
    movs r4, #2
    cmp r1, #0
    beq .L08087852
    movs r4, #5
.L08087852:
    bl func_080874D8
    mov r3, sl
    ands r0, r3
    lsrs r0, r0, #0xe
    ldrb r1, [r5]
    mov r5, r8
    ldrb r2, [r5]
    subs r2, #2
    adds r3, r4, #0
    bl func_08009A90
.L0808786A:
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #9
    ands r1, r0
    cmp r1, #0
    beq .L080878A6
    bl func_080874D8
    adds r1, r0, #0
    movs r0, #0xc0
    lsls r0, r0, #8
    ands r0, r1
    lsrs r0, r0, #0xe
    bl GetBgTilemap
    ldr r7, [sp, #0x10]
    lsls r1, r7, #6
    adds r0, r0, r1
    ldr r2, [sp, #0xc]
    lsls r1, r2, #1
    adds r0, r0, r1
    adds r1, r6, #0
    adds r1, #0x61
    ldrb r1, [r1]
    adds r1, #6
    movs r2, #0
    movs r3, #0
    bl TmFillRect_thm
.L080878A6:
    movs r0, #0xf
    bl EnableBgSync
.L080878AC:
    adds r0, r6, #0
    bl func_08087EAC
    ldr r0, .L08087920 @ =func_08088098
    adds r1, r6, #0
    bl StartParallelWorker
    ldr r0, [r6, #0x30]
    bl SetTextFont
    movs r0, #1
    bl SetTextFontGlyphs
    mov r3, sb
    movs r0, #0
    ldrsb r0, [r3, r0]
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    movs r5, #0
    cmp r0, #0
    blt .L080878FE
.L080878D6:
    lsls r0, r5, #2
    adds r4, r6, #0
    adds r4, #0x34
    adds r4, r4, r0
    ldr r0, [r4]
    bl InitSpriteText
    ldr r0, [r4]
    movs r1, #0xb
    bl Text_SetColor
    adds r5, #1
    mov r7, sb
    movs r0, #0
    ldrsb r0, [r7, r0]
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    cmp r5, r0
    ble .L080878D6
.L080878FE:
    adds r0, r6, #0
    bl func_08087D90
    movs r0, #0
    bl SetTextFont
    bl func_080874D8
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L08087924
    adds r0, r6, #0
    movs r1, #3
    bl Proc_Goto
    b .L08087A04
    .align 2, 0
.L08087920: .4byte func_08088098
.L08087924:
    bl func_080874D8
    movs r1, #0x80
    ands r1, r0
    cmp r1, #0
    beq .L08087942
    movs r0, #0x10
    movs r1, #1
    bl func_08087510
    adds r0, r6, #0
    movs r1, #3
    bl Proc_Goto
    b .L0808794A
.L08087942:
    movs r0, #0
    movs r1, #0x10
    bl func_08087510
.L0808794A:
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #9
    ands r1, r0
    cmp r1, #0
    beq .L08087978
    ldr r4, .L08087974 @ =0x0203E738
    adds r3, r6, #0
    adds r3, #0x58
    ldrb r1, [r3]
    subs r1, #5
    adds r2, r4, #0
    adds r2, #0x48
    movs r0, #0x1f
    ands r1, r0
    movs r0, #0x20
    rsbs r0, r0, #0
    ldrb r5, [r2]
    ands r0, r5
    b .L08087992
    .align 2, 0
.L08087974: .4byte 0x0203E738
.L08087978:
    ldr r4, .L08087A2C @ =0x0203E738
    adds r3, r6, #0
    adds r3, #0x58
    ldrb r1, [r3]
    subs r1, #1
    adds r2, r4, #0
    adds r2, #0x48
    movs r0, #0x1f
    ands r1, r0
    movs r0, #0x20
    rsbs r0, r0, #0
    ldrb r7, [r2]
    ands r0, r7
.L08087992:
    orrs r0, r1
    strb r0, [r2]
    mov r0, sb
    movs r1, #0
    ldrsb r1, [r0, r1]
    ldrb r3, [r3]
    adds r1, r3, r1
    adds r1, #1
    adds r2, r4, #0
    adds r2, #0x48
    movs r3, #0x1f
    mov r8, r3
    mov r5, r8
    ands r1, r5
    lsls r1, r1, #5
    ldr r0, .L08087A30 @ =0xFFFFFC1F
    ldrh r7, [r2]
    ands r0, r7
    orrs r0, r1
    strh r0, [r2]
    bl func_080874D8
    movs r6, #0xc0
    lsls r6, r6, #8
    ands r0, r6
    lsrs r0, r0, #0xe
    movs r4, #1
    adds r5, r4, #0
    lsls r5, r0
    lsls r5, r5, #0x10
    lsrs r5, r5, #0x10
    bl func_080874D8
    ands r0, r6
    lsrs r0, r0, #0xe
    lsls r4, r0
    mov r0, r8
    eors r4, r0
    lsls r4, r4, #0x10
    lsrs r4, r4, #0x10
    adds r0, r5, #0
    adds r1, r4, #0
    bl func_080874E4
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #0xc
    ands r1, r0
    cmp r1, #0
    bne .L08087A04
    movs r0, #0
    bl SetOnHBlankB
    ldr r0, .L08087A34 @ =func_08087534
    bl SetOnHBlankB
.L08087A04:
    bl func_080874D8
    adds r1, r0, #0
    movs r0, #0xc0
    lsls r0, r0, #8
    ands r0, r1
    lsrs r0, r0, #0xe
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    add sp, #0x14
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08087A2C: .4byte 0x0203E738
.L08087A30: .4byte 0xFFFFFC1F
.L08087A34: .4byte func_08087534
    func_end func_08087690

    thumb_func_start func_08087A38
func_08087A38: @ 0x08087A38
    adds r0, #0x56
    movs r1, #0
    strb r1, [r0]
    bx lr
    func_end func_08087A38

    thumb_func_start func_08087A40
func_08087A40: @ 0x08087A40
    push {r4, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x56
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
    ldrb r2, [r1]
    cmp r2, #0x10
    beq .L08087A5E
    movs r0, #0x10
    subs r0, r0, r2
    lsls r0, r0, #0x10
    lsrs r1, r0, #0x10
    b .L08087A60
.L08087A5E:
    movs r1, #1
.L08087A60:
    adds r0, r2, #0
    bl func_08087510
    adds r0, r4, #0
    adds r0, #0x56
    ldrb r0, [r0]
    cmp r0, #0x10
    bne .L08087A76
    adds r0, r4, #0
    bl Proc_Break
.L08087A76:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08087A40

    thumb_func_start func_08087A7C
func_08087A7C: @ 0x08087A7C
    push {r4, lr}
    adds r4, r0, #0
    bl func_08087D90
    movs r0, #0
    bl GetFaceDispById
    movs r1, #0x11
    rsbs r1, r1, #0
    ands r1, r0
    movs r0, #0
    bl SetFaceDispById
    bl func_08088A7C
    bl func_080874D8
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L08087AB0
    adds r0, r4, #0
    movs r1, #5
    bl Proc_Goto
    b .L08087AB8
.L08087AB0:
    adds r1, r4, #0
    adds r1, #0x56
    movs r0, #0x10
    strb r0, [r1]
.L08087AB8:
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #0xa
    ands r1, r0
    cmp r1, #0
    beq .L08087AD0
    ldr r0, .L08087AD8 @ =0x08B907C0
    bl Proc_Find
    bl StartFaceFadeOut
.L08087AD0:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08087AD8: .4byte 0x08B907C0
    func_end func_08087A7C

    thumb_func_start func_08087ADC
func_08087ADC: @ 0x08087ADC
    push {r4, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x56
    ldrb r0, [r1]
    subs r0, #1
    strb r0, [r1]
    ldrb r2, [r1]
    cmp r2, #0x10
    beq .L08087AFA
    movs r0, #0x10
    subs r0, r0, r2
    lsls r0, r0, #0x10
    lsrs r1, r0, #0x10
    b .L08087AFC
.L08087AFA:
    movs r1, #1
.L08087AFC:
    adds r0, r2, #0
    bl func_08087510
    adds r0, r4, #0
    adds r0, #0x56
    ldrb r0, [r0]
    cmp r0, #0
    bne .L08087B1A
    movs r0, #0x80
    lsls r0, r0, #9
    bl func_080874B8
    adds r0, r4, #0
    bl Proc_Break
.L08087B1A:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08087ADC

    thumb_func_start func_08087B20
func_08087B20: @ 0x08087B20
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08087B54 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0xa
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08087B4E
    bl func_080874D8
    movs r1, #0x40
    ands r1, r0
    cmp r1, #0
    bne .L08087B4E
    bl func_0800F08C
    bl func_08088A7C
    adds r0, r4, #0
    movs r1, #0
    bl Proc_Goto
.L08087B4E:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08087B54: .4byte gpKeySt
    func_end func_08087B20

    thumb_func_start func_08087B58
func_08087B58: @ 0x08087B58
    push {r4, lr}
    adds r4, r0, #0
    bl func_080874D8
    adds r1, r0, #0
    movs r0, #0xc0
    lsls r0, r0, #8
    ands r0, r1
    lsrs r0, r0, #0xe
    bl GetBgTilemap
    adds r1, r4, #0
    adds r1, #0x58
    ldrb r1, [r1]
    subs r1, #1
    lsls r1, r1, #6
    adds r0, r0, r1
    adds r4, #0x5c
    movs r2, #0
    ldrsb r2, [r4, r2]
    adds r2, #1
    movs r1, #0x1f
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #0xf
    bl EnableBgSync
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08087B58

    thumb_func_start func_08087B98
func_08087B98: @ 0x08087B98
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #0
    bl GetFaceDispById
    movs r1, #0x11
    rsbs r1, r1, #0
    ands r1, r0
    movs r0, #0
    bl SetFaceDispById
    adds r0, r4, #0
    bl func_08087B58
    movs r0, #0
    bl SetOnHBlankB
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08087B98

    thumb_func_start func_08087BC0
func_08087BC0: @ 0x08087BC0
    push {r4, r5, lr}
    adds r5, r0, #0
    bl func_08087D90
    adds r0, r5, #0
    adds r0, #0x54
    movs r4, #0
    strb r4, [r0]
    movs r0, #1
    bl SetTextFontGlyphs
    adds r1, r5, #0
    adds r1, #0x59
    strb r4, [r1]
    adds r2, r5, #0
    adds r2, #0x5a
    strb r4, [r2]
    ldr r0, [r5, #0x2c]
    bl func_08087E2C
    movs r0, #0
    bl SetTextFontGlyphs
    adds r0, r5, #0
    bl func_08088A58
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08087BC0

    thumb_func_start func_08087BFC
func_08087BFC: @ 0x08087BFC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    mov sl, r0
    str r1, [sp]
    str r2, [sp, #4]
    str r3, [sp, #8]
    ldr r7, [sp, #0x30]
    ldr r5, [sp, #0x34]
    ldr r6, .L08087C50 @ =0x08CC306C
    adds r0, r6, #0
    bl Proc_Find
    adds r4, r0, #0
    cmp r4, #0
    beq .L08087C5E
    ldr r0, [sp, #0x2c]
    bl DecodeMsg
    str r0, [r4, #0x2c]
    bl .L08088074
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08087C3A
    bl MsgExpand
    str r0, [r4, #0x2c]
.L08087C3A:
    adds r0, r4, #0
    adds r0, #0x56
    ldrb r0, [r0]
    cmp r0, #0x10
    bne .L08087C54
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
    b .L08087D28
    .align 2, 0
.L08087C50: .4byte 0x08CC306C
.L08087C54:
    adds r0, r4, #0
    movs r1, #2
    bl Proc_Goto
    b .L08087D28
.L08087C5E:
    ldr r0, [sp, #0x38]
    cmp r0, #0
    beq .L08087C6E
    adds r0, r6, #0
    ldr r1, [sp, #0x38]
    bl Proc_StartBlocking
    b .L08087C76
.L08087C6E:
    adds r0, r6, #0
    movs r1, #3
    bl Proc_Start
.L08087C76:
    adds r4, r0, #0
    movs r0, #0x80
    lsls r0, r0, #7
    bl SetCgFlags
    bl ClearAllTalkFlags
    ldr r0, .L08087D38 @ =0x0203E738
    str r0, [r4, #0x30]
    adds r3, r4, #0
    adds r3, #0x57
    adds r6, r4, #0
    adds r6, #0x58
    movs r1, #0x5b
    adds r1, r1, r4
    mov ip, r1
    movs r1, #0x5c
    adds r1, r1, r4
    mov r8, r1
    movs r1, #0x50
    adds r1, r1, r4
    mov sb, r1
    adds r2, r4, #0
    adds r2, #0x34
    adds r0, #0x40
    adds r1, r4, #0
    adds r1, #0x48
.L08087CAC:
    str r0, [r1]
    subs r0, #8
    subs r1, #4
    cmp r1, r2
    bge .L08087CAC
    mov r0, sl
    strb r0, [r3]
    mov r1, sp
    ldrb r1, [r1]
    strb r1, [r6]
    mov r0, sp
    ldrb r1, [r0, #4]
    mov r0, ip
    strb r1, [r0]
    mov r0, sp
    ldrb r1, [r0, #8]
    mov r0, r8
    strb r1, [r0]
    str r7, [r4, #0x4c]
    cmp r5, #0
    bge .L08087CD8
    movs r5, #5
.L08087CD8:
    movs r6, #0xf
    adds r0, r6, #0
    ands r0, r5
    adds r5, r0, #0
    adds r5, #0x10
    cmp r7, #0
    bne .L08087CE8
    ldr r7, .L08087D3C @ =0x06013000
.L08087CE8:
    ldr r0, [r4, #0x30]
    adds r1, r7, #0
    adds r2, r5, #0
    bl InitSpriteTextFont
    movs r0, #0
    bl SetTextFont
    ldr r0, .L08087D40 @ =0x081946D4
    lsls r1, r5, #5
    movs r2, #0x20
    bl ApplyPaletteExt
    lsls r0, r7, #0x11
    lsrs r0, r0, #0x16
    ands r5, r6
    lsls r1, r5, #0xc
    adds r0, r0, r1
    mov r1, sb
    strh r0, [r1]
    ldr r0, [sp, #0x2c]
    bl DecodeMsg
    str r0, [r4, #0x2c]
    bl .L08088074
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08087D28
    bl MsgExpand
    str r0, [r4, #0x2c]
.L08087D28:
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08087D38: .4byte 0x0203E738
.L08087D3C: .4byte 0x06013000
.L08087D40: .4byte 0x081946D4
    func_end func_08087BFC

    thumb_func_start func_08087D44
func_08087D44: @ 0x08087D44
    push {lr}
    ldr r0, .L08087D54 @ =0x08CC306C
    bl Proc_Find
    bl Proc_End
    pop {r0}
    bx r0
    .align 2, 0
.L08087D54: .4byte 0x08CC306C
    func_end func_08087D44

    thumb_func_start func_08087D58
func_08087D58: @ 0x08087D58
    push {lr}
    ldr r0, .L08087D68 @ =0x08CC306C
    bl Proc_Find
    cmp r0, #0
    bne .L08087D6C
    movs r0, #0
    b .L08087D6E
    .align 2, 0
.L08087D68: .4byte 0x08CC306C
.L08087D6C:
    movs r0, #1
.L08087D6E:
    pop {r1}
    bx r1
    func_end func_08087D58

    thumb_func_start func_08087D74
func_08087D74: @ 0x08087D74
    push {lr}
    ldr r0, .L08087D8C @ =0x08CC306C
    bl Proc_Find
    cmp r0, #0
    beq .L08087D86
    movs r1, #0
    bl Proc_Goto
.L08087D86:
    pop {r0}
    bx r0
    .align 2, 0
.L08087D8C: .4byte 0x08CC306C
    func_end func_08087D74

    thumb_func_start func_08087D90
func_08087D90: @ 0x08087D90
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r0, [r5, #0x30]
    bl SetTextFont
    adds r0, r5, #0
    adds r0, #0x5c
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    movs r4, #0
    cmp r0, #0
    blt .L08087DD4
.L08087DAE:
    lsls r1, r4, #2
    adds r0, r5, #0
    adds r0, #0x34
    adds r0, r0, r1
    ldr r0, [r0]
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    adds r4, #1
    adds r0, r5, #0
    adds r0, #0x5c
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    cmp r4, r0
    ble .L08087DAE
.L08087DD4:
    movs r0, #0
    bl SetTextFont
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08087D90

    thumb_func_start func_08087DE0
func_08087DE0: @ 0x08087DE0
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r0, [r5, #0x30]
    bl SetTextFont
    adds r0, r5, #0
    adds r0, #0x5c
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    movs r4, #0
    cmp r0, #0
    blt .L08087E24
.L08087DFE:
    lsls r1, r4, #2
    adds r0, r5, #0
    adds r0, #0x34
    adds r0, r0, r1
    ldr r0, [r0]
    movs r1, #0
    bl Text_SetCursor
    adds r4, #1
    adds r0, r5, #0
    adds r0, #0x5c
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    cmp r4, r0
    ble .L08087DFE
.L08087E24:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08087DE0

    thumb_func_start func_08087E2C
func_08087E2C: @ 0x08087E2C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #4
    adds r4, r0, #0
    mov r8, r1
    adds r7, r2, #0
    movs r6, #0
    ldrb r5, [r7]
    movs r0, #1
    bl SetTextFontGlyphs
.L08087E44:
    ldrb r0, [r4]
    cmp r0, #7
    bgt .L08087E66
    cmp r0, #4
    bge .L08087E78
    cmp r0, #1
    beq .L08087E7C
    cmp r0, #1
    bgt .L08087E5C
    cmp r0, #0
    beq .L08087E98
    b .L08087E88
.L08087E5C:
    cmp r0, #2
    beq .L08087E78
    cmp r0, #3
    beq .L08087E98
    b .L08087E88
.L08087E66:
    cmp r0, #0x19
    ble .L08087E70
    cmp r0, #0x80
    beq .L08087E84
    b .L08087E88
.L08087E70:
    cmp r0, #0x18
    bge .L08087E98
    cmp r0, #0x16
    blt .L08087E88
.L08087E78:
    adds r4, #1
    b .L08087E44
.L08087E7C:
    adds r4, #1
    adds r5, #0x10
    movs r6, #0
    b .L08087E44
.L08087E84:
    adds r4, #2
    b .L08087E44
.L08087E88:
    adds r0, r4, #0
    mov r1, sp
    bl GetCharTextLen
    adds r4, r0, #0
    ldr r0, [sp]
    adds r6, r6, r0
    b .L08087E44
.L08087E98:
    mov r0, r8
    strb r6, [r0]
    strb r5, [r7]
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08087E2C

    thumb_func_start func_08087EAC
func_08087EAC: @ 0x08087EAC
    push {r4, lr}
    adds r4, r0, #0
    bl func_080874D8
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    bne .L08087EF4
    bl func_080874D8
    movs r1, #2
    ands r1, r0
    cmp r1, #0
    beq .L08087EDA
    adds r1, r4, #0
    adds r1, #0x57
    adds r0, r4, #0
    adds r0, #0x5b
    ldrb r2, [r1]
    ldrb r0, [r0]
    subs r0, r2, r0
    subs r0, #1
    b .L08087EE2
.L08087EDA:
    adds r1, r4, #0
    adds r1, #0x57
    ldrb r0, [r1]
    adds r0, #2
.L08087EE2:
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x58
    adds r1, r4, #0
    adds r1, #0x5c
    ldrb r2, [r0]
    ldrb r1, [r1]
    subs r1, r2, r1
    strb r1, [r0]
.L08087EF4:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08087EAC

    thumb_func_start func_08087EFC
func_08087EFC: @ 0x08087EFC
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #4
    adds r4, r0, #0
    mov r8, r1
    adds r7, r2, #0
    movs r5, #0
    movs r6, #0x10
    str r5, [r1]
    str r5, [r7]
    movs r0, #1
    bl SetTextFontGlyphs
.L08087F18:
    ldrb r2, [r4]
    cmp r2, #0x19
    bhi .L08087FA4
    lsls r0, r2, #2
    ldr r1, .L08087F28 @ =.L08087F2C
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L08087F28: .4byte .L08087F2C
.L08087F2C: @ jump table
    .4byte .L08087F96 @ case 0
    .4byte .L08087F96 @ case 1
    .4byte .L08087F96 @ case 2
    .4byte .L08087F94 @ case 3
    .4byte .L08087FA4 @ case 4
    .4byte .L08087FA4 @ case 5
    .4byte .L08087FA4 @ case 6
    .4byte .L08087FA4 @ case 7
    .4byte .L08087FA4 @ case 8
    .4byte .L08087FA4 @ case 9
    .4byte .L08087FA4 @ case 10
    .4byte .L08087FA4 @ case 11
    .4byte .L08087FA4 @ case 12
    .4byte .L08087FA4 @ case 13
    .4byte .L08087FA4 @ case 14
    .4byte .L08087FA4 @ case 15
    .4byte .L08087FA4 @ case 16
    .4byte .L08087FA4 @ case 17
    .4byte .L08087FA4 @ case 18
    .4byte .L08087FA4 @ case 19
    .4byte .L08087FA4 @ case 20
    .4byte .L08087FA4 @ case 21
    .4byte .L08087FA4 @ case 22
    .4byte .L08087FA4 @ case 23
    .4byte .L08087F96 @ case 24
    .4byte .L08087F96 @ case 25
.L08087F94:
    adds r5, #8
.L08087F96:
    mov r1, r8
    ldr r0, [r1]
    cmp r0, r5
    bge .L08087FA0
    str r5, [r1]
.L08087FA0:
    movs r5, #0
    ldrb r2, [r4]
.L08087FA4:
    cmp r2, #0x19
    bhi .L08088030
    lsls r0, r2, #2
    ldr r1, .L08087FB4 @ =.L08087FB8
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L08087FB4: .4byte .L08087FB8
.L08087FB8: @ jump table
    .4byte .L08088024 @ case 0
    .4byte .L08088020 @ case 1
    .4byte .L08088024 @ case 2
    .4byte .L08088030 @ case 3
    .4byte .L08088030 @ case 4
    .4byte .L08088030 @ case 5
    .4byte .L08088030 @ case 6
    .4byte .L08088030 @ case 7
    .4byte .L08088030 @ case 8
    .4byte .L08088030 @ case 9
    .4byte .L08088030 @ case 10
    .4byte .L08088030 @ case 11
    .4byte .L08088030 @ case 12
    .4byte .L08088030 @ case 13
    .4byte .L08088030 @ case 14
    .4byte .L08088030 @ case 15
    .4byte .L08088030 @ case 16
    .4byte .L08088030 @ case 17
    .4byte .L08088030 @ case 18
    .4byte .L08088030 @ case 19
    .4byte .L08088030 @ case 20
    .4byte .L08088030 @ case 21
    .4byte .L08088030 @ case 22
    .4byte .L08088030 @ case 23
    .4byte .L08088020 @ case 24
    .4byte .L08088020 @ case 25
.L08088020:
    adds r6, #0x10
    b .L08088030
.L08088024:
    ldr r0, [r7]
    cmp r0, r6
    bge .L0808802C
    str r6, [r7]
.L0808802C:
    movs r6, #0
    ldrb r2, [r4]
.L08088030:
    adds r0, r2, #0
    cmp r0, #7
    bgt .L08088040
    cmp r0, #1
    bge .L0808804E
    cmp r0, #0
    beq .L08088066
    b .L08088056
.L08088040:
    cmp r2, #0x16
    blt .L08088056
    cmp r2, #0x19
    ble .L0808804E
    cmp r2, #0x80
    beq .L08088052
    b .L08088056
.L0808804E:
    adds r4, #1
    b .L08087F18
.L08088052:
    adds r4, #2
    b .L08087F18
.L08088056:
    adds r0, r4, #0
    mov r1, sp
    bl GetCharTextLen
    adds r4, r0, #0
    ldr r0, [sp]
    adds r5, r5, r0
    b .L08087F18
.L08088066:
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08088074:
    ldrb r1, [r0]
    cmp r1, #0
    beq .L08088080
    cmp r1, #0x80
    beq .L08088084
    b .L08088090
.L08088080:
    movs r0, #0
    b .L08088094
.L08088084:
    adds r0, #1
    ldrb r1, [r0]
    cmp r1, #0x20
    bne .L08088090
    movs r0, #1
    b .L08088094
.L08088090:
    adds r0, #1
    b .L08088074
.L08088094:
    bx lr
    func_end func_08087EFC

    thumb_func_start func_08088098
func_08088098: @ 0x08088098
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    adds r6, r0, #0
    adds r0, #0x57
    ldrb r0, [r0]
    lsls r0, r0, #3
    mov r8, r0
    adds r0, r6, #0
    adds r0, #0x58
    ldrb r0, [r0]
    lsls r0, r0, #3
    mov sb, r0
    movs r0, #0
    str r0, [sp, #4]
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #1
    ands r1, r0
    rsbs r1, r1, #0
    asrs r1, r1, #0x1f
    movs r0, #0x80
    lsls r0, r0, #3
    ands r1, r0
    str r1, [sp, #8]
    bl func_080874D8
    adds r1, r0, #0
    movs r2, #0xc0
    lsls r2, r2, #8
    ands r1, r2
    movs r0, #0x80
    lsls r0, r0, #7
    cmp r1, r0
    beq .L08088118
    cmp r1, r0
    bhi .L080880F0
    cmp r1, #0
    beq .L080880FE
    b .L0808815A
.L080880F0:
    movs r0, #0x80
    lsls r0, r0, #8
    cmp r1, r0
    beq .L08088130
    cmp r1, r2
    beq .L08088148
    b .L0808815A
.L080880FE:
    ldr r0, .L08088114 @ =gDispIo
    mov r1, r8
    ldrh r2, [r0, #0x1c]
    subs r1, r1, r2
    mov r8, r1
    mov r3, sb
    ldrh r0, [r0, #0x1e]
    subs r3, r3, r0
    mov sb, r3
    b .L0808815A
    .align 2, 0
.L08088114: .4byte gDispIo
.L08088118:
    ldr r0, .L0808812C @ =gDispIo
    mov r4, r8
    ldrh r7, [r0, #0x20]
    subs r4, r4, r7
    mov r8, r4
    mov r1, sb
    ldrh r0, [r0, #0x22]
    subs r1, r1, r0
    mov sb, r1
    b .L0808815A
    .align 2, 0
.L0808812C: .4byte gDispIo
.L08088130:
    ldr r0, .L08088144 @ =gDispIo
    mov r2, r8
    ldrh r3, [r0, #0x24]
    subs r2, r2, r3
    mov r8, r2
    mov r4, sb
    ldrh r0, [r0, #0x26]
    subs r4, r4, r0
    mov sb, r4
    b .L0808815A
    .align 2, 0
.L08088144: .4byte gDispIo
.L08088148:
    ldr r0, .L0808821C @ =gDispIo
    mov r7, r8
    ldrh r1, [r0, #0x28]
    subs r7, r7, r1
    mov r8, r7
    mov r2, sb
    ldrh r0, [r0, #0x2a]
    subs r2, r2, r0
    mov sb, r2
.L0808815A:
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #9
    ands r1, r0
    adds r3, r6, #0
    adds r3, #0x5c
    str r3, [sp, #0x14]
    adds r4, r6, #0
    adds r4, #0x50
    str r4, [sp, #0xc]
    adds r7, r6, #0
    adds r7, #0x5b
    str r7, [sp, #0x10]
    cmp r1, #0
    beq .L08088210
    mov r1, r8
    subs r1, #0x10
    ldr r0, .L08088220 @ =0x000001FF
    ands r1, r0
    mov r4, sb
    subs r4, #0x18
    movs r2, #0xff
    ands r2, r4
    ldr r3, .L08088224 @ =0x08CC3020
    ldr r0, .L08088228 @ =0x000013D0
    str r0, [sp]
    movs r0, #0
    bl PutSpriteExt
    movs r5, #0
    adds r0, r6, #0
    adds r0, #0x61
    adds r7, r4, #0
    adds r6, r0, #0
    mov r0, r8
    subs r0, #8
    str r0, [sp, #0x18]
    movs r1, #0x14
    rsbs r1, r1, #0
    add r1, sb
    mov sl, r1
    ldrb r2, [r6]
    cmp r5, r2
    bge .L080881D6
    mov r4, r8
    adds r4, #0x10
.L080881B8:
    ldr r1, .L08088220 @ =0x000001FF
    ands r1, r4
    ldr r0, .L08088228 @ =0x000013D0
    str r0, [sp]
    movs r0, #0
    movs r2, #0xff
    ands r2, r7
    ldr r3, .L0808822C @ =0x08CC3048
    bl PutSpriteExt
    adds r4, #8
    adds r5, #1
    ldrb r3, [r6]
    cmp r5, r3
    blt .L080881B8
.L080881D6:
    lsls r1, r5, #3
    adds r1, #0x10
    add r1, r8
    ldr r5, .L08088220 @ =0x000001FF
    ands r1, r5
    movs r4, #0xff
    ands r7, r4
    ldr r3, .L08088230 @ =0x08CC3034
    ldr r0, .L08088228 @ =0x000013D0
    str r0, [sp]
    movs r0, #0
    adds r2, r7, #0
    bl PutSpriteExt
    ldr r6, [sp, #0x18]
    ands r6, r5
    str r6, [sp, #0x18]
    mov r7, sl
    ands r7, r4
    mov sl, r7
    ldr r3, .L08088234 @ =0x08CC305C
    movs r0, #0x8f
    lsls r0, r0, #6
    str r0, [sp]
    movs r0, #0
    adds r1, r6, #0
    mov r2, sl
    bl PutSpriteExt
.L08088210:
    movs r5, #0
    ldr r1, [sp, #0x14]
    movs r0, #0
    ldrsb r0, [r1, r0]
    b .L0808828E
    .align 2, 0
.L0808821C: .4byte gDispIo
.L08088220: .4byte 0x000001FF
.L08088224: .4byte 0x08CC3020
.L08088228: .4byte 0x000013D0
.L0808822C: .4byte 0x08CC3048
.L08088230: .4byte 0x08CC3034
.L08088234: .4byte 0x08CC305C
.L08088238:
    movs r2, #0
    str r2, [sp, #4]
    adds r4, r5, #1
    b .L08088272
.L08088240:
    ldr r3, [sp, #4]
    lsls r1, r3, #5
    add r1, r8
    ldr r0, .L080882C4 @ =0x000001FF
    ands r1, r0
    lsls r2, r5, #4
    add r2, sb
    movs r0, #0xff
    ands r2, r0
    lsls r0, r3, #2
    ldr r6, [sp, #0xc]
    ldrh r6, [r6]
    adds r0, r6, r0
    lsls r3, r5, #6
    adds r0, r0, r3
    ldr r7, [sp, #8]
    adds r0, r0, r7
    str r0, [sp]
    movs r0, #2
    ldr r3, .L080882C8 @ =0x08B905F8
    bl PutSpriteExt
    ldr r0, [sp, #4]
    adds r0, #1
    str r0, [sp, #4]
.L08088272:
    ldr r1, [sp, #0x10]
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    bge .L0808827E
    adds r0, #3
.L0808827E:
    asrs r0, r0, #2
    ldr r2, [sp, #4]
    cmp r2, r0
    blt .L08088240
    adds r5, r4, #0
    ldr r3, [sp, #0x14]
    movs r0, #0
    ldrsb r0, [r3, r0]
.L0808828E:
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    cmp r5, r0
    blt .L08088238
    movs r0, #3
    ldr r4, [sp, #0x10]
    ldrb r4, [r4]
    ands r0, r4
    cmp r0, #0
    beq .L08088336
    ldr r6, [sp, #0x10]
    movs r1, #0
    ldrsb r1, [r6, r1]
    adds r0, r1, #0
    cmp r1, #0
    bge .L080882B2
    adds r0, r1, #3
.L080882B2:
    asrs r0, r0, #2
    lsls r6, r0, #2
    lsls r0, r0, #5
    add r8, r0
    movs r5, #0
    ldr r7, [sp, #0x14]
    movs r0, #0
    ldrsb r0, [r7, r0]
    b .L0808832C
    .align 2, 0
.L080882C4: .4byte 0x000001FF
.L080882C8: .4byte 0x08B905F8
.L080882CC:
    movs r0, #0
    str r0, [sp, #4]
    adds r4, r5, #1
    b .L08088306
.L080882D4:
    ldr r2, [sp, #4]
    lsls r1, r2, #3
    add r1, r8
    ldr r0, .L08088374 @ =0x000001FF
    ands r1, r0
    lsls r2, r5, #4
    add r2, sb
    movs r0, #0xff
    ands r2, r0
    ldr r3, [sp, #0xc]
    ldrh r3, [r3]
    adds r0, r3, r6
    ldr r7, [sp, #4]
    adds r0, r0, r7
    lsls r3, r5, #6
    adds r0, r0, r3
    ldr r3, [sp, #8]
    adds r0, r0, r3
    str r0, [sp]
    movs r0, #2
    ldr r3, .L08088378 @ =0x08B905D0
    bl PutSpriteExt
    adds r7, #1
    str r7, [sp, #4]
.L08088306:
    ldr r0, [sp, #0x10]
    movs r1, #0
    ldrsb r1, [r0, r1]
    adds r0, r1, #0
    cmp r1, #0
    bge .L08088314
    adds r0, r1, #3
.L08088314:
    asrs r0, r0, #2
    lsls r0, r0, #2
    subs r0, r1, r0
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    ldr r1, [sp, #4]
    cmp r1, r0
    blt .L080882D4
    adds r5, r4, #0
    ldr r2, [sp, #0x14]
    movs r0, #0
    ldrsb r0, [r2, r0]
.L0808832C:
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    cmp r5, r0
    blt .L080882CC
.L08088336:
    ldr r3, [sp, #4]
    lsls r1, r3, #5
    add r1, r8
    ldr r0, .L08088374 @ =0x000001FF
    ands r1, r0
    lsls r2, r5, #4
    add r2, sb
    movs r0, #0xff
    ands r2, r0
    ldr r3, .L0808837C @ =0x08B905F8
    ldr r4, [sp, #4]
    lsls r0, r4, #2
    ldr r6, [sp, #0xc]
    ldrh r6, [r6]
    adds r0, r6, r0
    lsls r4, r5, #6
    adds r0, r0, r4
    ldr r7, [sp, #8]
    adds r0, r0, r7
    str r0, [sp]
    movs r0, #2
    bl PutSpriteExt
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08088374: .4byte 0x000001FF
.L08088378: .4byte 0x08B905D0
.L0808837C: .4byte 0x08B905F8
    func_end func_08088098

    thumb_func_start func_08088380
func_08088380: @ 0x08088380
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    mov r8, r0
    ldr r6, [r0, #0x14]
    adds r0, r6, #0
    adds r0, #0x53
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    mov sl, r0
    ldr r0, .L080883C4 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0xf3
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080883C8
    bl func_080874D8
    movs r1, #0x20
    ands r1, r0
    cmp r1, #0
    bne .L080883C8
    adds r1, r6, #0
    adds r1, #0x60
    movs r0, #1
    strb r0, [r1]
    movs r0, #0x7f
    mov sl, r0
    b .L080883FA
    .align 2, 0
.L080883C4: .4byte gpKeySt
.L080883C8:
    adds r1, r6, #0
    adds r1, #0x55
    ldrb r2, [r1]
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    ble .L080883EE
    subs r0, r2, #1
    strb r0, [r1]
    b .L0808891E
.L080883DC:
    adds r1, r6, #0
    adds r1, #0x5f
    movs r0, #1
    strb r0, [r1]
    mov r0, r8
    movs r1, #1
    bl Proc_Goto
    b .L0808890C
.L080883EE:
    adds r0, r6, #0
    adds r0, #0x52
    ldrb r0, [r0]
    strb r0, [r1]
    adds r1, r6, #0
    adds r1, #0x60
.L080883FA:
    str r1, [sp, #0xc]
    ldr r0, [r6, #0x30]
    bl SetTextFont
    movs r0, #0
    bl GetFaceDispById
    movs r1, #0x10
    orrs r0, r1
    lsls r0, r0, #0x10
    lsrs r7, r0, #0x10
    movs r0, #0
    movs r1, #3
    bl SetFaceBlinkControlById
    movs r2, #0
    mov sb, r2
    cmp sb, sl
    blt .L08088422
    b .L0808890C
.L08088422:
    ldr r0, [r6, #0x2c]
    ldrb r1, [r0]
    adds r2, r0, #0
    cmp r1, #0x80
    bls .L0808842E
    b .L0808887A
.L0808842E:
    lsls r0, r1, #2
    ldr r1, .L08088438 @ =.L0808843C
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L08088438: .4byte .L0808843C
.L0808843C: @ jump table
    .4byte .L080886F0 @ case 0
    .4byte .L0808871E @ case 1
    .4byte .L08088796 @ case 2
    .4byte .L080887D8 @ case 3
    .4byte .L0808874A @ case 4
    .4byte .L08088756 @ case 5
    .4byte .L08088762 @ case 6
    .4byte .L0808876E @ case 7
    .4byte .L0808887A @ case 8
    .4byte .L0808887A @ case 9
    .4byte .L0808887A @ case 10
    .4byte .L0808887A @ case 11
    .4byte .L0808887A @ case 12
    .4byte .L0808887A @ case 13
    .4byte .L0808887A @ case 14
    .4byte .L0808887A @ case 15
    .4byte .L0808887A @ case 16
    .4byte .L0808887A @ case 17
    .4byte .L0808887A @ case 18
    .4byte .L0808887A @ case 19
    .4byte .L0808887A @ case 20
    .4byte .L0808887A @ case 21
    .4byte .L0808877A @ case 22
    .4byte .L08088788 @ case 23
    .4byte .L08088640 @ case 24
    .4byte .L080886A0 @ case 25
    .4byte .L0808887A @ case 26
    .4byte .L0808887A @ case 27
    .4byte .L0808887A @ case 28
    .4byte .L0808887A @ case 29
    .4byte .L0808887A @ case 30
    .4byte .L0808887A @ case 31
    .4byte .L0808887A @ case 32
    .4byte .L0808887A @ case 33
    .4byte .L0808887A @ case 34
    .4byte .L0808887A @ case 35
    .4byte .L0808887A @ case 36
    .4byte .L0808887A @ case 37
    .4byte .L0808887A @ case 38
    .4byte .L0808887A @ case 39
    .4byte .L0808887A @ case 40
    .4byte .L0808887A @ case 41
    .4byte .L0808887A @ case 42
    .4byte .L0808887A @ case 43
    .4byte .L0808887A @ case 44
    .4byte .L0808887A @ case 45
    .4byte .L0808887A @ case 46
    .4byte .L0808887A @ case 47
    .4byte .L0808887A @ case 48
    .4byte .L0808887A @ case 49
    .4byte .L0808887A @ case 50
    .4byte .L0808887A @ case 51
    .4byte .L0808887A @ case 52
    .4byte .L0808887A @ case 53
    .4byte .L0808887A @ case 54
    .4byte .L0808887A @ case 55
    .4byte .L0808887A @ case 56
    .4byte .L0808887A @ case 57
    .4byte .L0808887A @ case 58
    .4byte .L0808887A @ case 59
    .4byte .L0808887A @ case 60
    .4byte .L0808887A @ case 61
    .4byte .L0808887A @ case 62
    .4byte .L0808887A @ case 63
    .4byte .L0808887A @ case 64
    .4byte .L0808887A @ case 65
    .4byte .L0808887A @ case 66
    .4byte .L0808887A @ case 67
    .4byte .L0808887A @ case 68
    .4byte .L0808887A @ case 69
    .4byte .L0808887A @ case 70
    .4byte .L0808887A @ case 71
    .4byte .L0808887A @ case 72
    .4byte .L0808887A @ case 73
    .4byte .L0808887A @ case 74
    .4byte .L0808887A @ case 75
    .4byte .L0808887A @ case 76
    .4byte .L0808887A @ case 77
    .4byte .L0808887A @ case 78
    .4byte .L0808887A @ case 79
    .4byte .L0808887A @ case 80
    .4byte .L0808887A @ case 81
    .4byte .L0808887A @ case 82
    .4byte .L0808887A @ case 83
    .4byte .L0808887A @ case 84
    .4byte .L0808887A @ case 85
    .4byte .L0808887A @ case 86
    .4byte .L0808887A @ case 87
    .4byte .L0808887A @ case 88
    .4byte .L0808887A @ case 89
    .4byte .L0808887A @ case 90
    .4byte .L0808887A @ case 91
    .4byte .L0808887A @ case 92
    .4byte .L0808887A @ case 93
    .4byte .L0808887A @ case 94
    .4byte .L0808887A @ case 95
    .4byte .L0808887A @ case 96
    .4byte .L0808887A @ case 97
    .4byte .L0808887A @ case 98
    .4byte .L0808887A @ case 99
    .4byte .L0808887A @ case 100
    .4byte .L0808887A @ case 101
    .4byte .L0808887A @ case 102
    .4byte .L0808887A @ case 103
    .4byte .L0808887A @ case 104
    .4byte .L0808887A @ case 105
    .4byte .L0808887A @ case 106
    .4byte .L0808887A @ case 107
    .4byte .L0808887A @ case 108
    .4byte .L0808887A @ case 109
    .4byte .L0808887A @ case 110
    .4byte .L0808887A @ case 111
    .4byte .L0808887A @ case 112
    .4byte .L0808887A @ case 113
    .4byte .L0808887A @ case 114
    .4byte .L0808887A @ case 115
    .4byte .L0808887A @ case 116
    .4byte .L0808887A @ case 117
    .4byte .L0808887A @ case 118
    .4byte .L0808887A @ case 119
    .4byte .L0808887A @ case 120
    .4byte .L0808887A @ case 121
    .4byte .L0808887A @ case 122
    .4byte .L0808887A @ case 123
    .4byte .L0808887A @ case 124
    .4byte .L0808887A @ case 125
    .4byte .L0808887A @ case 126
    .4byte .L0808887A @ case 127
    .4byte .L0808885A @ case 128
.L08088640:
    adds r4, r6, #0
    adds r4, #0x54
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #2
    ands r1, r0
    ldr r5, .L08088698 @ =0x08CC310C
    cmp r1, #0
    beq .L0808865C
    ldr r5, .L0808869C @ =0x08CC3104
.L0808865C:
    movs r3, #0
    ldrsb r3, [r4, r3]
    lsls r1, r3, #2
    adds r0, r6, #0
    adds r0, #0x34
    adds r0, r0, r1
    ldr r1, [r0]
    adds r0, r6, #0
    adds r0, #0x57
    ldrb r0, [r0]
    lsls r2, r0, #3
    adds r0, r6, #0
    adds r0, #0x58
    lsls r3, r3, #1
    ldrb r0, [r0]
    adds r3, r0, r3
    lsls r3, r3, #3
    movs r0, #0xb
    str r0, [sp]
    movs r0, #1
.L08088684:
    str r0, [sp, #4]
    mov r0, r8
    str r0, [sp, #8]
    adds r0, r5, #0
    bl func_08088B88
.L08088690:
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    b .L080887CE
    .align 2, 0
.L08088698: .4byte 0x08CC310C
.L0808869C: .4byte 0x08CC3104
.L080886A0:
    adds r4, r6, #0
    adds r4, #0x54
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #2
    ands r1, r0
    ldr r5, .L080886E8 @ =0x08CC310C
    cmp r1, #0
    beq .L080886BC
    ldr r5, .L080886EC @ =0x08CC3104
.L080886BC:
    movs r3, #0
    ldrsb r3, [r4, r3]
    lsls r1, r3, #2
    adds r0, r6, #0
    adds r0, #0x34
    adds r0, r0, r1
    ldr r1, [r0]
    adds r0, r6, #0
    adds r0, #0x57
    ldrb r0, [r0]
    lsls r2, r0, #3
    adds r0, r6, #0
    adds r0, #0x58
    lsls r3, r3, #1
    ldrb r0, [r0]
    adds r3, r0, r3
    lsls r3, r3, #3
    movs r0, #0xb
    str r0, [sp]
    movs r0, #2
    b .L08088684
    .align 2, 0
.L080886E8: .4byte 0x08CC310C
.L080886EC: .4byte 0x08CC3104
.L080886F0:
    bl func_080874D8
    movs r1, #4
    ands r1, r0
    cmp r1, #0
    beq .L0808870C
    movs r0, #4
    bl func_080874B8
    adds r0, r6, #0
    movs r1, #4
    bl Proc_Goto
    b .L08088714
.L0808870C:
    adds r0, r6, #0
    movs r1, #0
    bl Proc_Goto
.L08088714:
    mov r0, r8
    movs r1, #0x63
    bl Proc_Goto
    b .L080887CE
.L0808871E:
    adds r0, r2, #1
    str r0, [r6, #0x2c]
    adds r3, r6, #0
    adds r3, #0x54
    movs r2, #0
    ldrsb r2, [r3, r2]
    adds r2, #1
    adds r0, r6, #0
    adds r0, #0x5c
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    cmp r2, r0
    blt .L08088742
    b .L080883DC
.L08088742:
    ldrb r0, [r3]
    adds r0, #1
    strb r0, [r3]
    b .L08088902
.L0808874A:
    adds r1, r6, #0
    adds r1, #0x55
    ldrb r0, [r1]
    adds r0, #8
    strb r0, [r1]
    b .L08088690
.L08088756:
    adds r1, r6, #0
    adds r1, #0x55
    ldrb r0, [r1]
    adds r0, #0x10
    strb r0, [r1]
    b .L08088690
.L08088762:
    adds r1, r6, #0
    adds r1, #0x55
    ldrb r0, [r1]
    adds r0, #0x20
    strb r0, [r1]
    b .L08088690
.L0808876E:
    adds r1, r6, #0
    adds r1, #0x55
    ldrb r0, [r1]
    adds r0, #0x40
    strb r0, [r1]
    b .L08088690
.L0808877A:
    adds r0, r2, #1
    str r0, [r6, #0x2c]
    ldr r0, .L08088784 @ =0x0000FFF7
    ands r7, r0
    b .L08088902
    .align 2, 0
.L08088784: .4byte 0x0000FFF7
.L08088788:
    adds r0, r2, #1
    str r0, [r6, #0x2c]
    movs r0, #8
    orrs r7, r0
    lsls r0, r7, #0x10
    lsrs r7, r0, #0x10
    b .L08088902
.L08088796:
    adds r0, r2, #1
    str r0, [r6, #0x2c]
    ldrb r2, [r2, #1]
    cmp r2, #1
    bne .L080887A4
    adds r0, #1
    str r0, [r6, #0x2c]
.L080887A4:
    bl func_080874D8
    movs r1, #8
    ands r1, r0
    cmp r1, #0
    beq .L080887BA
    mov r0, r8
    movs r1, #2
    bl Proc_Goto
    b .L080887CE
.L080887BA:
    adds r0, r6, #0
    adds r0, #0x54
    ldrb r1, [r0]
    adds r1, #1
    adds r0, #0xb
    strb r1, [r0]
    mov r0, r8
    movs r1, #1
    bl Proc_Goto
.L080887CE:
    ldr r0, .L080887D4 @ =0x0000FFEF
    ands r7, r0
    b .L0808890C
    .align 2, 0
.L080887D4: .4byte 0x0000FFEF
.L080887D8:
    ldr r0, .L08088820 @ =0x0000FFEF
    ands r7, r0
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    bl func_080874D8
    movs r1, #0x80
    lsls r1, r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L08088824
    adds r0, r6, #0
    adds r0, #0x57
    ldrb r0, [r0]
    lsls r1, r0, #3
    adds r5, r6, #0
    adds r5, #0x59
    ldrb r2, [r5]
    adds r1, r2, r1
    adds r1, #4
    adds r0, r6, #0
    adds r0, #0x58
    ldrb r0, [r0]
    lsls r2, r0, #3
    adds r4, r6, #0
    adds r4, #0x5a
    ldrb r0, [r4]
    adds r2, r0, r2
    adds r2, #8
    movs r3, #0x80
    lsls r3, r3, #3
    mov r0, r8
    bl func_080092E8
    b .L0808884E
    .align 2, 0
.L08088820: .4byte 0x0000FFEF
.L08088824:
    adds r0, r6, #0
    adds r0, #0x57
    ldrb r0, [r0]
    lsls r1, r0, #3
    adds r5, r6, #0
    adds r5, #0x59
    ldrb r2, [r5]
    adds r1, r2, r1
    adds r1, #4
    adds r0, r6, #0
    adds r0, #0x58
    ldrb r0, [r0]
    lsls r2, r0, #3
    adds r4, r6, #0
    adds r4, #0x5a
    ldrb r0, [r4]
    adds r2, r0, r2
    adds r2, #8
    mov r0, r8
    bl func_080092BC
.L0808884E:
    adds r1, r5, #0
    adds r2, r4, #0
    ldr r0, [r6, #0x2c]
    bl func_08087E2C
    b .L0808890C
.L0808885A:
    ldr r1, [r6, #0x2c]
    adds r0, r1, #1
    str r0, [r6, #0x2c]
    ldrb r1, [r1, #1]
    cmp r1, #0x21
    bne .L08088872
    adds r1, r6, #0
    adds r1, #0x5e
    movs r0, #1
    ldrb r2, [r1]
    subs r0, r0, r2
    strb r0, [r1]
.L08088872:
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    b .L08088902
.L0808887A:
    adds r0, r6, #0
    adds r0, #0x5e
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0808889E
    adds r5, r6, #0
    adds r5, #0x54
    movs r0, #0
    ldrsb r0, [r5, r0]
    lsls r0, r0, #2
    adds r4, r6, #0
    adds r4, #0x34
    adds r0, r4, r0
    ldr r0, [r0]
    movs r1, #0xc
    bl Text_SetColor
    b .L080888B6
.L0808889E:
    adds r5, r6, #0
    adds r5, #0x54
    movs r0, #0
    ldrsb r0, [r5, r0]
    lsls r0, r0, #2
    adds r4, r6, #0
    adds r4, #0x34
    adds r0, r4, r0
    ldr r0, [r0]
    movs r1, #0xb
    bl Text_SetColor
.L080888B6:
    movs r0, #0
    ldrsb r0, [r5, r0]
    lsls r0, r0, #2
    adds r0, r4, r0
    ldr r0, [r0]
    ldr r1, [r6, #0x2c]
    bl Text_DrawCharacter
    str r0, [r6, #0x2c]
    bl GetTextPrintDelay
    adds r4, r0, #0
    cmp r4, #1
    bne .L080888DC
    bl GetGameTime
    ands r0, r4
    cmp r0, #0
    beq .L08088902
.L080888DC:
    bl func_080874D8
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    bne .L08088902
    ldr r1, [sp, #0xc]
    ldrb r0, [r1]
    cmp r0, #0
    bne .L08088902
    ldr r0, .L08088930 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08088902
    ldr r0, .L08088934 @ =0x0000038E
    bl m4aSongNumStart
.L08088902:
    movs r2, #1
    add sb, r2
    cmp sb, sl
    bge .L0808890C
    b .L08088422
.L0808890C:
    movs r0, #0
    ldr r1, [sp, #0xc]
    strb r0, [r1]
    bl SetTextFont
    movs r0, #0
    adds r1, r7, #0
    bl SetFaceDispById
.L0808891E:
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08088930: .4byte gPlaySt
.L08088934: .4byte 0x0000038E
    func_end func_08088380

    thumb_func_start func_08088938
func_08088938: @ 0x08088938
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    mov r8, r1
    mov ip, r2
    adds r4, r0, #0
    movs r6, #0
    cmp r6, ip
    bge .L08088994
.L0808894E:
    adds r1, r4, #0
    movs r2, #0
    adds r0, r6, #1
    mov sb, r0
    cmp r2, r8
    bge .L08088988
    mov r7, ip
    subs r7, #1
    mov sl, r2
.L08088960:
    adds r5, r2, #1
    movs r3, #6
.L08088964:
    ldr r0, [r1, #4]
    stm r1!, {r0}
    subs r3, #1
    cmp r3, #0
    bge .L08088964
    cmp r6, r7
    bne .L08088976
    mov r0, sl
    b .L08088980
.L08088976:
    adds r0, r2, #0
    adds r0, #0x20
    lsls r0, r0, #5
    adds r0, r0, r4
    ldr r0, [r0]
.L08088980:
    stm r1!, {r0}
    adds r2, r5, #0
    cmp r2, r8
    blt .L08088960
.L08088988:
    movs r0, #0x80
    lsls r0, r0, #3
    adds r4, r4, r0
    mov r6, sb
    cmp r6, ip
    blt .L0808894E
.L08088994:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08088938

    thumb_func_start func_080889A4
func_080889A4: @ 0x080889A4
    adds r0, #0x4c
    movs r1, #0
    strh r1, [r0]
    bx lr
    func_end func_080889A4

    thumb_func_start func_080889AC
func_080889AC: @ 0x080889AC
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r7, r0, #0
    ldr r5, [r7, #0x14]
    adds r6, r5, #0
    adds r6, #0x54
    movs r2, #0
    ldrsb r2, [r6, r2]
    adds r2, #1
    lsls r2, r2, #1
    ldr r0, [r5, #0x4c]
    adds r1, r5, #0
    adds r1, #0x5b
    ldrb r1, [r1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    bl func_08088938
    adds r0, r7, #0
    adds r0, #0x4c
    ldrh r1, [r0]
    adds r1, #1
    movs r2, #0
    mov r8, r2
    strh r1, [r0]
    movs r2, #0
    ldrsh r1, [r0, r2]
    adds r4, r5, #0
    adds r4, #0x5f
    ldrb r2, [r4]
    lsls r0, r2, #4
    cmp r1, r0
    bne .L08088A26
    adds r0, r5, #0
    bl func_08087DE0
    ldrb r0, [r4]
    subs r0, #1
    ldrb r1, [r6]
    subs r0, r1, r0
    strb r0, [r6]
    adds r1, r5, #0
    adds r1, #0x59
    mov r2, r8
    strb r2, [r1]
    subs r4, #5
    strb r2, [r4]
    ldr r0, [r5, #0x2c]
    adds r2, r4, #0
    bl func_08087E2C
    movs r0, #0
    ldrsb r0, [r6, r0]
    lsls r0, r0, #4
    ldrb r1, [r4]
    adds r0, r1, r0
    strb r0, [r4]
    adds r0, r7, #0
    bl Proc_Break
.L08088A26:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080889AC

    thumb_func_start func_08088A30
func_08088A30: @ 0x08088A30
    push {r4, lr}
    ldr r4, [r0, #0x14]
    adds r0, r4, #0
    bl func_08087D90
    adds r1, r4, #0
    adds r1, #0x54
    movs r0, #0
    strb r0, [r1]
    adds r1, #5
    strb r0, [r1]
    adds r2, r4, #0
    adds r2, #0x5a
    strb r0, [r2]
    ldr r0, [r4, #0x2c]
    bl func_08087E2C
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08088A30

    thumb_func_start func_08088A58
func_08088A58: @ 0x08088A58
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, .L08088A78 @ =0x08CC3114
    adds r0, r4, #0
    bl Proc_Find
    bl Proc_End
    adds r0, r4, #0
    adds r1, r5, #0
    bl Proc_Start
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08088A78: .4byte 0x08CC3114
    func_end func_08088A58

    thumb_func_start func_08088A7C
func_08088A7C: @ 0x08088A7C
    push {lr}
    ldr r0, .L08088A8C @ =0x08CC3114
    bl Proc_Find
    bl Proc_End
    pop {r0}
    bx r0
    .align 2, 0
.L08088A8C: .4byte 0x08CC3114
    func_end func_08088A7C

    thumb_func_start func_08088A90
func_08088A90: @ 0x08088A90
    push {lr}
    bl func_080874D8
    movs r1, #4
    ands r1, r0
    cmp r1, #0
    bne .L08088AA2
    movs r0, #0
    b .L08088AA4
.L08088AA2:
    movs r0, #1
.L08088AA4:
    pop {r1}
    bx r1
    func_end func_08088A90

    thumb_func_start func_08088AA8
func_08088AA8: @ 0x08088AA8
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    ldr r1, .L08088AD4 @ =gpKeySt
    ldr r0, [r1]
    ldrh r2, [r0, #8]
    movs r0, #2
    ands r0, r2
    adds r5, r1, #0
    cmp r0, #0
    beq .L08088AE0
    ldr r0, .L08088AD8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08088ACE
    ldr r0, .L08088ADC @ =0x0000038B
    bl m4aSongNumStart
.L08088ACE:
    movs r0, #0
    b .L08088B00
    .align 2, 0
.L08088AD4: .4byte gpKeySt
.L08088AD8: .4byte gPlaySt
.L08088ADC: .4byte 0x0000038B
.L08088AE0:
    movs r6, #1
    adds r0, r6, #0
    ands r0, r2
    cmp r0, #0
    beq .L08088B14
    ldr r0, .L08088B0C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08088AFC
    ldr r0, .L08088B10 @ =0x0000038A
    bl m4aSongNumStart
.L08088AFC:
    movs r1, #0x2a
    ldrsh r0, [r4, r1]
.L08088B00:
    bl SetTalkChoiceResult
    adds r0, r4, #0
    bl Proc_Break
    b .L08088B7A
    .align 2, 0
.L08088B0C: .4byte gPlaySt
.L08088B10: .4byte 0x0000038A
.L08088B14:
    movs r0, #0x20
    ands r0, r2
    cmp r0, #0
    beq .L08088B36
    ldrh r2, [r4, #0x2a]
    cmp r2, #2
    bne .L08088B36
    ldr r0, .L08088B80 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08088B34
    ldr r0, .L08088B84 @ =0x00000387
    bl m4aSongNumStart
.L08088B34:
    strh r6, [r4, #0x2a]
.L08088B36:
    ldr r1, [r5]
    movs r0, #0x10
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08088B5E
    ldrh r0, [r4, #0x2a]
    cmp r0, #1
    bne .L08088B5E
    ldr r0, .L08088B80 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08088B5A
    ldr r0, .L08088B84 @ =0x00000387
    bl m4aSongNumStart
.L08088B5A:
    movs r0, #2
    strh r0, [r4, #0x2a]
.L08088B5E:
    movs r1, #0x2c
    ldrsh r0, [r4, r1]
    movs r1, #0x2a
    ldrsh r2, [r4, r1]
    subs r2, #1
    lsls r1, r2, #2
    adds r1, r1, r2
    lsls r1, r1, #3
    adds r0, r0, r1
    subs r0, #4
    movs r2, #0x2e
    ldrsh r1, [r4, r2]
    bl PutUiHand
.L08088B7A:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08088B80: .4byte gPlaySt
.L08088B84: .4byte 0x00000387
    func_end func_08088AA8

    thumb_func_start func_08088B88
func_08088B88: @ 0x08088B88
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r5, r0, #0
    mov r8, r1
    adds r4, r2, #0
    mov sb, r3
    ldr r6, [sp, #0x1c]
    ldr r7, [sp, #0x24]
    ldr r0, [r5]
    bl DecodeMsg
    adds r3, r0, #0
    mov r0, r8
    movs r1, #0x10
    adds r2, r6, #0
    bl Text_InsertDrawString
    ldr r0, [r5, #4]
    bl DecodeMsg
    adds r3, r0, #0
    mov r0, r8
    movs r1, #0x38
    adds r2, r6, #0
    bl Text_InsertDrawString
    ldr r0, .L08088BE4 @ =0x08CC3174
    adds r1, r7, #0
    bl Proc_StartBlocking
    mov r1, sp
    ldrh r1, [r1, #0x20]
    strh r1, [r0, #0x2a]
    adds r4, #0x10
    strh r4, [r0, #0x2c]
    mov r2, sb
    strh r2, [r0, #0x2e]
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08088BE4: .4byte 0x08CC3174
    func_end func_08088B88
