    .include "asm_prelude.inc"

    thumb_func_start func_080A3474
func_080A3474: @ 0x080A3474
    push {r4, r5, lr}
    sub sp, #0x48
    adds r4, r0, #0
    bl IsSaveValid
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080A3488
    movs r0, #0
    b .L080A350E
.L080A3488:
    adds r0, r4, #0
    mov r1, sp
    bl ReadGameSavePlaySt
    mov r1, sp
    adds r1, #0x2b
    movs r0, #1
    ldrb r2, [r1]
    ands r0, r2
    adds r4, r1, #0
    cmp r0, #0
    bne .L080A34B8
    ldr r1, .L080A34B4 @ =gPlaySt
    adds r1, #0x2b
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r3, [r1]
    ands r0, r3
    strb r0, [r1]
    movs r0, #1
    b .L080A350E
    .align 2, 0
.L080A34B4: .4byte gPlaySt
.L080A34B8:
    ldr r2, .L080A34D8 @ =gPlaySt
    adds r1, r2, #0
    adds r1, #0x2b
    movs r0, #1
    ldrb r5, [r1]
    orrs r0, r5
    strb r0, [r1]
    add r0, sp, #0x20
    ldrb r1, [r0]
    cmp r1, #0
    bne .L080A34DC
    adds r0, r2, #0
    adds r0, #0x20
    strb r1, [r0]
    b .L080A34E0
    .align 2, 0
.L080A34D8: .4byte gPlaySt
.L080A34DC:
    bl SetTacticianName
.L080A34E0:
    ldr r2, .L080A3518 @ =gPlaySt
    add r0, sp, #0x2c
    ldrb r0, [r0]
    lsls r1, r0, #0x1f
    adds r3, r2, #0
    adds r3, #0x2c
    lsrs r1, r1, #0x1f
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r5, [r3]
    ands r0, r5
    orrs r0, r1
    strb r0, [r3]
    ldrb r4, [r4]
    lsrs r1, r4, #4
    adds r2, #0x2b
    lsls r1, r1, #4
    movs r0, #0xf
    ldrb r3, [r2]
    ands r0, r3
    orrs r0, r1
    strb r0, [r2]
    movs r0, #2
.L080A350E:
    add sp, #0x48
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L080A3518: .4byte gPlaySt
    func_end func_080A3474

    thumb_func_start func_080A351C
func_080A351C: @ 0x080A351C
    push {r4, r5, r6, lr}
    adds r2, r0, #0
    movs r6, #8
    adds r0, #0x42
    ldrh r0, [r0]
    cmp r0, #0x40
    beq .L080A35C6
    adds r0, r2, #0
    adds r0, #0x40
    adds r5, r0, #0
    ldrb r0, [r5]
    cmp r0, #8
    bne .L080A3554
    ldr r0, .L080A3550 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0xf9
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080A35B0
    bl CloseHelpBox
    movs r0, #7
    strb r0, [r5]
    b .L080A35B0
    .align 2, 0
.L080A3550: .4byte gpKeySt
.L080A3554:
    ldr r0, .L080A3588 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x80
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080A35B0
    adds r4, r2, #0
    adds r4, #0x2c
    ldrb r0, [r4]
    bl func_080A3474
    cmp r0, #0
    bne .L080A3590
    ldr r0, .L080A358C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A35B0
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L080A35B0
    .align 2, 0
.L080A3588: .4byte gpKeySt
.L080A358C: .4byte gPlaySt
.L080A3590:
    cmp r0, #0
    blt .L080A35B0
    cmp r0, #2
    bgt .L080A35B0
    ldr r0, .L080A35CC @ =0x06013800
    movs r1, #9
    bl LoadHelpBoxGfx
    ldrb r4, [r4]
    lsls r1, r4, #5
    adds r1, #0x2c
    ldr r2, .L080A35D0 @ =0x0000FFFF
    movs r0, #0x48
    bl StartItemHelpBox
    strb r6, [r5]
.L080A35B0:
    adds r1, r5, #0
    ldrb r0, [r1]
    cmp r0, #0
    beq .L080A35C6
    cmp r0, r6
    bge .L080A35C0
    subs r0, #1
    strb r0, [r1]
.L080A35C0:
    ldrb r0, [r5]
    cmp r0, #0
    bne .L080A35D4
.L080A35C6:
    movs r0, #0
    b .L080A35D6
    .align 2, 0
.L080A35CC: .4byte 0x06013800
.L080A35D0: .4byte 0x0000FFFF
.L080A35D4:
    movs r0, #1
.L080A35D6:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_080A351C

    thumb_func_start func_080A35DC
func_080A35DC: @ 0x080A35DC
    push {r4, r5, r6, r7, lr}
    adds r7, r0, #0
    movs r0, #0xac
    lsls r0, r0, #4
    bl PutChapterTitleBG
    movs r4, #0
    ldr r6, .L080A360C @ =0x0001FFFF
    movs r5, #0xb4
    lsls r5, r5, #9
.L080A35F0:
    adds r0, r7, #0
    adds r0, #0x37
    adds r1, r0, r4
    ldrb r0, [r1]
    cmp r0, #0xff
    beq .L080A3610
    adds r0, r5, #0
    ands r0, r6
    lsrs r0, r0, #5
    ldrb r1, [r1]
    bl PutChapterTitleGfx
    b .L080A361E
    .align 2, 0
.L080A360C: .4byte 0x0001FFFF
.L080A3610:
    adds r0, r5, #0
    ands r0, r6
    lsrs r0, r0, #5
    movs r1, #1
    rsbs r1, r1, #0
    bl PutChapterTitleGfx
.L080A361E:
    movs r0, #0x80
    lsls r0, r0, #4
    adds r5, r5, r0
    adds r4, #1
    cmp r4, #2
    ble .L080A35F0
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080A35DC

    thumb_func_start func_080A3630
func_080A3630: @ 0x080A3630
    push {lr}
    ldr r0, .L080A36A4 @ =0x08CE3C0C
    bl InitBgs
    bl ResetText
    ldr r2, .L080A36A8 @ =gDispIo
    movs r0, #2
    rsbs r0, r0, #0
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
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r3, [r2]
    ands r0, r3
    movs r1, #1
    orrs r0, r1
    strb r0, [r2]
    movs r0, #0x3f
    ldrb r1, [r2, #0x15]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x21
    rsbs r1, r1, #0
    ands r0, r1
    strb r0, [r2, #0x15]
    movs r0, #3
    ldrb r3, [r2, #0xc]
    orrs r0, r3
    strb r0, [r2, #0xc]
    adds r1, #0x1d
    adds r0, r1, #0
    ldrb r3, [r2, #0x10]
    ands r0, r3
    strb r0, [r2, #0x10]
    adds r0, r1, #0
    ldrb r3, [r2, #0x14]
    ands r0, r3
    movs r3, #2
    orrs r0, r3
    strb r0, [r2, #0x14]
    ldrb r0, [r2, #0x18]
    ands r1, r0
    orrs r1, r3
    strb r1, [r2, #0x18]
    pop {r0}
    bx r0
    .align 2, 0
.L080A36A4: .4byte 0x08CE3C0C
.L080A36A8: .4byte gDispIo
    func_end func_080A3630

    thumb_func_start func_080A36AC
func_080A36AC: @ 0x080A36AC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    mov r8, r0
    bl ResetTextFont
    bl ApplySystemObjectsGraphics
    ldr r0, .L080A3888 @ =0x0840F9A0
    movs r1, #0
    movs r2, #0x60
    bl ApplyPaletteExt
    ldr r4, .L080A388C @ =0x08418E44
    movs r0, #0
    bl GetBgChrOffset
    adds r1, r0, #0
    movs r0, #0xc0
    lsls r0, r0, #0x13
    adds r1, r1, r0
    adds r0, r4, #0
    bl Decompress
    ldr r0, .L080A3890 @ =gBg0Tm
    ldr r1, .L080A3894 @ =0x0840FA00
    movs r2, #0
    bl TmApplyTsa_thm
    ldr r0, .L080A3898 @ =0x084138F0
    movs r1, #0x88
    lsls r1, r1, #2
    movs r5, #0x80
    lsls r5, r5, #1
    adds r2, r5, #0
    bl ApplyPaletteExt
    ldr r0, .L080A389C @ =0x084139F0
    movs r1, #0xa8
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080A38A0 @ =0x08413A10
    ldr r1, .L080A38A4 @ =0x02000004
    movs r2, #2
    bl func_080A5130
    movs r0, #0xf
    bl EnableBgSync
    mov r0, r8
    adds r0, #0x29
    movs r4, #0
    strb r4, [r0]
    ldr r2, .L080A38A8 @ =gDispIo
    adds r3, r2, #0
    adds r3, #0x34
    movs r0, #0x20
    ldrb r1, [r3]
    orrs r1, r0
    strb r1, [r3]
    adds r2, #0x35
    ldrb r1, [r2]
    orrs r0, r1
    strb r0, [r2]
    ldr r0, .L080A38AC @ =0x084120A0
    ldr r1, .L080A38B0 @ =0x06010800
    bl Decompress
    mov r0, r8
    adds r0, #0x36
    strb r4, [r0]
    mov r1, r8
    adds r1, #0x2d
    movs r0, #0xff
    strb r0, [r1]
    mov r0, r8
    adds r0, #0x3d
    strb r4, [r0]
    bl func_080A5FD0
    movs r7, #0
    ldr r2, .L080A38B4 @ =0x080C5A48
    mov sl, r2
    mov sb, r5
.L080A375E:
    ldr r1, .L080A38B8 @ =0x080C5AC8
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    mov r1, sb
    bl Div
    adds r6, r0, #0
    lsls r6, r6, #0x10
    asrs r6, r6, #0x10
    mov r1, sl
    movs r2, #0
    ldrsh r0, [r1, r2]
    rsbs r0, r0, #0
    lsls r0, r0, #4
    mov r1, sb
    bl Div
    adds r5, r0, #0
    lsls r5, r5, #0x10
    asrs r5, r5, #0x10
    mov r1, sl
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    mov r1, sb
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    ldr r1, .L080A38B8 @ =0x080C5AC8
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    mov r1, sb
    bl Div
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    str r0, [sp]
    adds r0, r7, #0
    adds r1, r6, #0
    adds r2, r5, #0
    adds r3, r4, #0
    bl SetObjAffine
    adds r7, #1
    cmp r7, #3
    ble .L080A375E
    mov r1, r8
    adds r1, #0x44
    movs r2, #0
    movs r0, #0x80
    lsls r0, r0, #1
    strh r0, [r1]
    subs r1, #5
    movs r0, #0xff
    strb r0, [r1]
    mov r0, r8
    adds r0, #0x3e
    strb r2, [r0]
    adds r0, #2
    strb r2, [r0]
    ldr r1, .L080A38BC @ =0x02000000
    movs r0, #0x64
    strb r0, [r1]
    ldr r1, .L080A38C0 @ =0x02000001
    movs r0, #0xa
    strb r0, [r1]
    ldr r0, .L080A38C4 @ =SaveMenuOnHBlank
    bl SetOnHBlankA
    ldr r4, .L080A38C8 @ =0x0840FEB4
    movs r0, #2
    bl GetBgChrOffset
    adds r1, r0, #0
    movs r0, #0xc0
    lsls r0, r0, #0x13
    adds r1, r1, r0
    adds r0, r4, #0
    bl Decompress
    ldr r0, .L080A38CC @ =gBg3Tm
    ldr r1, .L080A38D0 @ =0x08411F34
    movs r2, #0
    movs r3, #5
    bl func_08001F3C
    movs r0, #8
    bl EnableBgSync
    movs r7, #0
    mov r4, r8
    adds r4, #0x2c
.L080A381E:
    lsls r0, r7, #0x18
    lsrs r0, r0, #0x18
    mov r1, r8
    bl func_080A6398
    adds r7, #1
    cmp r7, #3
    ble .L080A381E
    ldrb r0, [r4]
    bl func_080A649C
    bl func_080A5EF0
    movs r0, #2
    bl EnableBgSync
    ldr r2, .L080A38A8 @ =gDispIo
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
    ldr r1, .L080A38D4 @ =gPal
    movs r0, #0
    strh r0, [r1]
    bl EnablePalSync
    mov r0, r8
    bl func_080A35DC
    mov r0, r8
    bl func_080A5C48
    mov r2, r8
    str r0, [r2, #0x58]
    mov r0, r8
    bl StartSpinRotation
    mov r1, r8
    str r0, [r1, #0x5c]
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A3888: .4byte 0x0840F9A0
.L080A388C: .4byte 0x08418E44
.L080A3890: .4byte gBg0Tm
.L080A3894: .4byte 0x0840FA00
.L080A3898: .4byte 0x084138F0
.L080A389C: .4byte 0x084139F0
.L080A38A0: .4byte 0x08413A10
.L080A38A4: .4byte 0x02000004
.L080A38A8: .4byte gDispIo
.L080A38AC: .4byte 0x084120A0
.L080A38B0: .4byte 0x06010800
.L080A38B4: .4byte gSinLut
.L080A38B8: .4byte 0x080C5AC8
.L080A38BC: .4byte 0x02000000
.L080A38C0: .4byte 0x02000001
.L080A38C4: .4byte SaveMenuOnHBlank
.L080A38C8: .4byte 0x0840FEB4
.L080A38CC: .4byte gBg3Tm
.L080A38D0: .4byte 0x08411F34
.L080A38D4: .4byte gPal
    func_end func_080A36AC

    thumb_func_start func_080A38D8
func_080A38D8: @ 0x080A38D8
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    ldr r0, .L080A3908 @ =0x084130A4
    ldr r1, .L080A390C @ =0x06013800
    bl Decompress
    adds r0, r5, #0
    bl func_080A602C
    adds r6, r5, #0
    adds r6, #0x42
    ldrh r0, [r6]
    cmp r0, #0x20
    bne .L080A3910
    movs r0, #0x20
    adds r1, r5, #0
    bl func_080A6634
    adds r1, r5, #0
    adds r1, #0x2b
    strb r0, [r1]
    adds r4, r5, #0
    adds r4, #0x2e
    b .L080A393E
    .align 2, 0
.L080A3908: .4byte 0x084130A4
.L080A390C: .4byte 0x06013800
.L080A3910:
    adds r4, r5, #0
    adds r4, #0x2e
    movs r1, #0
    movs r0, #2
    strb r0, [r4]
    adds r0, r5, #0
    adds r0, #0x2c
    strb r1, [r0]
    adds r2, r5, #0
    adds r2, #0x2b
    strb r1, [r2]
    adds r0, #8
    strb r1, [r0]
    adds r0, #0x12
    strh r1, [r0]
    subs r0, #0x16
    ldrb r0, [r0]
    ldrb r1, [r2]
    bl SaveMenuIndexToValidBitfile
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    strh r0, [r6]
.L080A393E:
    ldrb r0, [r4]
    cmp r0, #2
    bne .L080A394C
    adds r1, r5, #0
    adds r1, #0x2f
    movs r0, #0
    strb r0, [r1]
.L080A394C:
    ldrb r4, [r4]
    cmp r4, #5
    bne .L080A395A
    adds r1, r5, #0
    adds r1, #0x2f
    movs r0, #0xdc
    strb r0, [r1]
.L080A395A:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080A38D8

    thumb_func_start func_080A3960
func_080A3960: @ 0x080A3960
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r4, #0
    movs r0, #5
    strb r0, [r1]
    bl ReadLastGameSaveId
    adds r1, r5, #0
    adds r1, #0x2c
    strb r0, [r1]
    adds r0, r5, #0
    adds r0, #0x2b
    strb r4, [r0]
    adds r0, #9
    strb r4, [r0]
    adds r0, #0x12
    movs r2, #0
    strh r4, [r0]
    subs r0, #0x16
    movs r1, #0x40
    strb r1, [r0]
    adds r0, #0x12
    strh r1, [r0]
    subs r0, #0x11
    strb r2, [r0]
    adds r1, r5, #0
    adds r1, #0x2f
    movs r0, #0xdc
    strb r0, [r1]
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A3960

    thumb_func_start func_080A39A4
func_080A39A4: @ 0x080A39A4
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r4, #0
    movs r0, #5
    strb r0, [r1]
    bl ReadLastGameSaveId
    adds r1, r5, #0
    adds r1, #0x2c
    strb r0, [r1]
    adds r0, r5, #0
    adds r0, #0x2b
    strb r4, [r0]
    adds r0, #9
    strb r4, [r0]
    adds r0, #0x12
    movs r2, #0
    strh r4, [r0]
    subs r0, #0x16
    movs r1, #0x80
    strb r1, [r0]
    adds r0, #0x12
    strh r1, [r0]
    subs r0, #0x11
    strb r2, [r0]
    adds r1, r5, #0
    adds r1, #0x2f
    movs r0, #0xdc
    strb r0, [r1]
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A39A4

    thumb_func_start func_080A39E8
func_080A39E8: @ 0x080A39E8
    push {lr}
    adds r1, r0, #0
    adds r1, #0x2e
    ldrb r1, [r1]
    bl Proc_Goto
    pop {r0}
    bx r0
    func_end func_080A39E8

    thumb_func_start func_080A39F8
func_080A39F8: @ 0x080A39F8
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #2
    strb r0, [r1]
    ldr r0, .L080A3A28 @ =gpKeySt
    ldr r3, [r0]
    ldrh r1, [r3, #6]
    movs r2, #0x40
    adds r0, r2, #0
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    cmp r4, #0
    beq .L080A3A40
    adds r1, r5, #0
    adds r1, #0x2b
    ldrb r0, [r1]
    cmp r0, #0
    beq .L080A3A2C
    subs r0, #1
    b .L080A3A5E
    .align 2, 0
.L080A3A28: .4byte gpKeySt
.L080A3A2C:
    adds r0, r2, #0
    ldrh r3, [r3, #8]
    ands r0, r3
    cmp r0, #0
    beq .L080A3A9A
    adds r0, r5, #0
    adds r0, #0x31
    ldrb r0, [r0]
    subs r0, #1
    b .L080A3A5E
.L080A3A40:
    movs r6, #0x80
    adds r0, r6, #0
    ands r0, r1
    cmp r0, #0
    beq .L080A3A9A
    adds r1, r5, #0
    adds r1, #0x2b
    ldrb r2, [r1]
    adds r0, r5, #0
    adds r0, #0x31
    ldrb r0, [r0]
    subs r0, #1
    cmp r2, r0
    bge .L080A3A7C
    adds r0, r2, #1
.L080A3A5E:
    strb r0, [r1]
    ldr r0, .L080A3A74 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3A9A
    ldr r0, .L080A3A78 @ =0x00000386
    bl m4aSongNumStart
    b .L080A3A9A
    .align 2, 0
.L080A3A74: .4byte gPlaySt
.L080A3A78: .4byte 0x00000386
.L080A3A7C:
    adds r0, r6, #0
    ldrh r3, [r3, #8]
    ands r0, r3
    cmp r0, #0
    beq .L080A3A9A
    strb r4, [r1]
    ldr r0, .L080A3AF4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3A9A
    ldr r0, .L080A3AF8 @ =0x00000386
    bl m4aSongNumStart
.L080A3A9A:
    ldr r0, .L080A3AFC @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    bne .L080A3AAA
    b .L080A3C3C
.L080A3AAA:
    adds r0, r5, #0
    adds r0, #0x30
    ldrb r0, [r0]
    adds r1, r5, #0
    adds r1, #0x2b
    ldrb r1, [r1]
    bl SaveMenuIndexToValidBitfile
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    adds r4, r5, #0
    adds r4, #0x42
    strh r0, [r4]
    ldr r0, .L080A3AF4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3AD6
    ldr r0, .L080A3B00 @ =0x0000038A
    bl m4aSongNumStart
.L080A3AD6:
    adds r1, r5, #0
    adds r1, #0x29
    movs r0, #0
    strb r0, [r1]
    ldrh r0, [r4]
    subs r0, #1
    cmp r0, #0x1f
    bls .L080A3AE8
    b .L080A3C68
.L080A3AE8:
    lsls r0, r0, #2
    ldr r1, .L080A3B04 @ =.L080A3B08
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L080A3AF4: .4byte gPlaySt
.L080A3AF8: .4byte 0x00000386
.L080A3AFC: .4byte gpKeySt
.L080A3B00: .4byte 0x0000038A
.L080A3B04: .4byte .L080A3B08
.L080A3B08: @ jump table
    .4byte .L080A3B88 @ case 0
    .4byte .L080A3B94 @ case 1
    .4byte .L080A3C68 @ case 2
    .4byte .L080A3BAC @ case 3
    .4byte .L080A3C68 @ case 4
    .4byte .L080A3C68 @ case 5
    .4byte .L080A3C68 @ case 6
    .4byte .L080A3BC4 @ case 7
    .4byte .L080A3C68 @ case 8
    .4byte .L080A3C68 @ case 9
    .4byte .L080A3C68 @ case 10
    .4byte .L080A3C68 @ case 11
    .4byte .L080A3C68 @ case 12
    .4byte .L080A3C68 @ case 13
    .4byte .L080A3C68 @ case 14
    .4byte .L080A3BDC @ case 15
    .4byte .L080A3C68 @ case 16
    .4byte .L080A3C68 @ case 17
    .4byte .L080A3C68 @ case 18
    .4byte .L080A3C68 @ case 19
    .4byte .L080A3C68 @ case 20
    .4byte .L080A3C68 @ case 21
    .4byte .L080A3C68 @ case 22
    .4byte .L080A3C68 @ case 23
    .4byte .L080A3C68 @ case 24
    .4byte .L080A3C68 @ case 25
    .4byte .L080A3C68 @ case 26
    .4byte .L080A3C68 @ case 27
    .4byte .L080A3C68 @ case 28
    .4byte .L080A3C68 @ case 29
    .4byte .L080A3C68 @ case 30
    .4byte .L080A3C1E @ case 31
.L080A3B88:
    adds r0, r5, #0
    adds r0, #0x3f
    ldrb r1, [r0]
    subs r0, #0x13
    strb r1, [r0]
    b .L080A3BFC
.L080A3B94:
    bl ReadLastGameSaveId
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r1, #1
    movs r2, #1
    bl func_080A6114
    adds r1, r5, #0
    adds r1, #0x2c
    strb r0, [r1]
    b .L080A3BFC
.L080A3BAC:
    bl ReadLastGameSaveId
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r1, #1
    movs r2, #1
    bl func_080A6114
    adds r1, r5, #0
    adds r1, #0x2c
    strb r0, [r1]
    b .L080A3BFC
.L080A3BC4:
    bl ReadLastGameSaveId
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r1, #1
    movs r2, #1
    bl func_080A6114
    adds r1, r5, #0
    adds r1, #0x2c
    strb r0, [r1]
    b .L080A3BFC
.L080A3BDC:
    adds r4, r5, #0
    adds r4, #0x2c
    ldrb r0, [r4]
    movs r1, #0
    movs r2, #1
    bl func_080A6114
    strb r0, [r4]
    bl func_0809E9FC
    cmp r0, #0
    bne .L080A3C06
    movs r0, #0
    movs r1, #0
    bl func_080A4E34
.L080A3BFC:
    adds r0, r5, #0
    movs r1, #3
    bl Proc_Goto
    b .L080A3C68
.L080A3C06:
    adds r0, r5, #0
    movs r1, #1
    bl Proc_Goto
    movs r1, #0x80
    lsls r1, r1, #1
    movs r0, #0xc0
    movs r2, #0x10
    movs r3, #0
    bl StartBgmVolumeChange
    b .L080A3C68
.L080A3C1E:
    adds r1, r5, #0
    adds r1, #0x34
    adds r0, r5, #0
    adds r0, #0x33
    ldrb r2, [r1]
    ldrb r0, [r0]
    cmp r2, r0
    blo .L080A3C32
    movs r0, #0
    strb r0, [r1]
.L080A3C32:
    adds r0, r5, #0
    movs r1, #8
    bl Proc_Goto
    b .L080A3C68
.L080A3C3C:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080A3C68
    ldr r0, .L080A3C70 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3C56
    ldr r0, .L080A3C74 @ =0x0000038B
    bl m4aSongNumStart
.L080A3C56:
    adds r0, r5, #0
    movs r1, #0x12
    bl Proc_Goto
    adds r1, r5, #0
    adds r1, #0x42
    movs r0, #0x80
    lsls r0, r0, #1
    strh r0, [r1]
.L080A3C68:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A3C70: .4byte gPlaySt
.L080A3C74: .4byte 0x0000038B
    func_end func_080A39F8

    thumb_func_start func_080A3C78
func_080A3C78: @ 0x080A3C78
    push {r4, lr}
    adds r3, r0, #0
    movs r2, #1
    adds r1, r3, #0
    adds r1, #0x3d
    ldrb r4, [r1]
    rsbs r0, r4, #0
    orrs r0, r4
    lsrs r1, r0, #0x1f
    adds r0, r3, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    cmp r0, #1
    bne .L080A3C96
    movs r2, #2
.L080A3C96:
    cmp r0, #2
    bne .L080A3C9C
    movs r2, #3
.L080A3C9C:
    adds r0, r3, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    bl SaveNewGame
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080A3C78

    thumb_func_start func_080A3CAC
func_080A3CAC: @ 0x080A3CAC
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r4, #0
    adds r5, #0x36
    ldrb r1, [r5]
    cmp r1, #0
    bne .L080A3D5C
    ldr r0, .L080A3CE4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3CCC
    ldr r0, .L080A3CE8 @ =0x0000038A
    bl m4aSongNumStart
.L080A3CCC:
    adds r0, r4, #0
    adds r0, #0x42
    ldrh r0, [r0]
    cmp r0, #8
    beq .L080A3D32
    cmp r0, #8
    bgt .L080A3CEC
    cmp r0, #2
    beq .L080A3D44
    cmp r0, #4
    beq .L080A3D00
    b .L080A3D54
    .align 2, 0
.L080A3CE4: .4byte gPlaySt
.L080A3CE8: .4byte 0x0000038A
.L080A3CEC:
    cmp r0, #0x20
    beq .L080A3D44
    cmp r0, #0x20
    bgt .L080A3CFA
    cmp r0, #0x10
    beq .L080A3D44
    b .L080A3D54
.L080A3CFA:
    cmp r0, #0x40
    beq .L080A3D36
    b .L080A3D54
.L080A3D00:
    adds r1, r4, #0
    adds r1, #0x2d
    ldrb r0, [r1]
    cmp r0, #0xff
    bne .L080A3D1C
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    strb r0, [r1]
    adds r0, r4, #0
    movs r1, #1
    bl func_080A6184
    b .L080A3E88
.L080A3D1C:
    ldrb r0, [r1]
    adds r1, r4, #0
    adds r1, #0x2c
    ldrb r1, [r1]
    bl func_080A065C
    adds r0, r4, #0
    movs r1, #6
    bl Proc_Goto
    b .L080A3E88
.L080A3D32:
    movs r0, #2
    b .L080A3D38
.L080A3D36:
    movs r0, #1
.L080A3D38:
    strb r0, [r5]
    adds r0, r4, #0
    movs r1, #1
    bl func_080A5F98
    b .L080A3D54
.L080A3D44:
    adds r1, r4, #0
    adds r1, #0x36
    movs r0, #2
    strb r0, [r1]
    adds r0, r4, #0
    movs r1, #1
    bl func_080A5F98
.L080A3D54:
    adds r0, r4, #0
    bl SaveMenu_StartHelpBox
    b .L080A3E88
.L080A3D5C:
    adds r5, r4, #0
    adds r5, #0x42
    ldrh r0, [r5]
    cmp r0, #0x10
    beq .L080A3DC8
    cmp r0, #0x10
    bgt .L080A3D74
    cmp r0, #2
    beq .L080A3D9A
    cmp r0, #8
    beq .L080A3DD4
    b .L080A3E7A
.L080A3D74:
    cmp r0, #0x20
    beq .L080A3D7E
    cmp r0, #0x40
    beq .L080A3E24
    b .L080A3E7A
.L080A3D7E:
    cmp r1, #1
    bne .L080A3E08
    adds r1, r4, #0
    adds r1, #0x44
    movs r0, #0xf0
    strh r0, [r1]
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    bl func_080A08EC
    adds r0, r4, #0
    movs r1, #0xe
    b .L080A3DE6
.L080A3D9A:
    cmp r1, #1
    bne .L080A3E08
    adds r1, r4, #0
    adds r1, #0x44
    movs r0, #0xf0
    strh r0, [r1]
    ldr r0, .L080A3DC0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3DB8
    ldr r0, .L080A3DC4 @ =0x0000038A
    bl m4aSongNumStart
.L080A3DB8:
    adds r0, r4, #0
    bl SaveMenu_HandleExtraMiscOption
    b .L080A3E7A
    .align 2, 0
.L080A3DC0: .4byte gPlaySt
.L080A3DC4: .4byte 0x0000038A
.L080A3DC8:
    cmp r1, #1
    bne .L080A3E08
    adds r0, r4, #0
    bl func_080A3C78
    b .L080A3E32
.L080A3DD4:
    cmp r1, #1
    bne .L080A3E08
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    bl func_080A061C
    adds r0, r4, #0
    movs r1, #6
.L080A3DE6:
    bl Proc_Goto
    ldr r0, .L080A3E00 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3E7A
    ldr r0, .L080A3E04 @ =0x0000038A
    bl m4aSongNumStart
    b .L080A3E7A
    .align 2, 0
.L080A3E00: .4byte gPlaySt
.L080A3E04: .4byte 0x0000038A
.L080A3E08:
    ldr r0, .L080A3E1C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3E7A
    ldr r0, .L080A3E20 @ =0x0000038B
    bl m4aSongNumStart
    b .L080A3E7A
    .align 2, 0
.L080A3E1C: .4byte gPlaySt
.L080A3E20: .4byte 0x0000038B
.L080A3E24:
    cmp r1, #1
    bne .L080A3E54
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    bl WriteGameSave
.L080A3E32:
    adds r0, r4, #0
    movs r1, #6
    bl Proc_Goto
    ldr r0, .L080A3E50 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3E7A
    movs r0, #0xe0
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L080A3E7A
    .align 2, 0
.L080A3E50: .4byte gPlaySt
.L080A3E54:
    adds r0, r4, #0
    movs r1, #0x11
    bl Proc_Goto
    movs r1, #0x80
    lsls r1, r1, #1
    adds r0, r1, #0
    ldrh r1, [r5]
    orrs r0, r1
    strh r0, [r5]
    ldr r0, .L080A3E90 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3E7A
    ldr r0, .L080A3E94 @ =0x0000038B
    bl m4aSongNumStart
.L080A3E7A:
    adds r0, r4, #0
    movs r1, #0
    bl func_080A5F98
    adds r0, r4, #0
    bl SaveMenu_StartHelpBox
.L080A3E88:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A3E90: .4byte gPlaySt
.L080A3E94: .4byte 0x0000038B
    func_end func_080A3CAC

    thumb_func_start func_080A3E98
func_080A3E98: @ 0x080A3E98
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #5
    strb r0, [r1]
    adds r0, r5, #0
    bl func_080A351C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A3EB2
    b .L080A40E4
.L080A3EB2:
    adds r0, r5, #0
    adds r0, #0x36
    ldrb r1, [r0]
    adds r4, r0, #0
    cmp r1, #0
    bne .L080A3F0C
    ldr r0, .L080A3ED4 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x40
    ands r0, r1
    cmp r0, #0
    beq .L080A3ED8
    movs r1, #1
    rsbs r1, r1, #0
    adds r0, r5, #0
    b .L080A3EE4
    .align 2, 0
.L080A3ED4: .4byte gpKeySt
.L080A3ED8:
    movs r0, #0x80
    ands r0, r1
    cmp r0, #0
    beq .L080A3F70
    adds r0, r5, #0
    movs r1, #1
.L080A3EE4:
    bl func_080A6184
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A3F70
    ldr r0, .L080A3F04 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3F70
    ldr r0, .L080A3F08 @ =0x00000386
    bl m4aSongNumStart
    b .L080A3F70
    .align 2, 0
.L080A3F04: .4byte gPlaySt
.L080A3F08: .4byte 0x00000386
.L080A3F0C:
    ldr r0, .L080A3F3C @ =gpKeySt
    ldr r0, [r0]
    ldrh r2, [r0, #8]
    movs r0, #0x20
    ands r0, r2
    cmp r0, #0
    beq .L080A3F48
    cmp r1, #1
    beq .L080A3F70
    movs r0, #1
    strb r0, [r4]
    ldr r0, .L080A3F40 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3F34
    ldr r0, .L080A3F44 @ =0x00000387
    bl m4aSongNumStart
.L080A3F34:
    adds r0, r5, #0
    bl SaveMenu_StartHelpBox
    b .L080A3F70
    .align 2, 0
.L080A3F3C: .4byte gpKeySt
.L080A3F40: .4byte gPlaySt
.L080A3F44: .4byte 0x00000387
.L080A3F48:
    movs r0, #0x10
    ands r0, r2
    cmp r0, #0
    beq .L080A3F70
    cmp r1, #2
    beq .L080A3F70
    movs r0, #2
    strb r0, [r4]
    ldr r0, .L080A3FA4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3F6A
    ldr r0, .L080A3FA8 @ =0x00000387
    bl m4aSongNumStart
.L080A3F6A:
    adds r0, r5, #0
    bl SaveMenu_StartHelpBox
.L080A3F70:
    ldr r0, .L080A3FAC @ =gpKeySt
    ldr r0, [r0]
    ldrh r2, [r0, #8]
    movs r1, #1
    ands r1, r2
    cmp r1, #0
    beq .L080A4060
    adds r1, r5, #0
    adds r1, #0x29
    movs r0, #0
    strb r0, [r1]
    adds r0, r5, #0
    adds r0, #0x42
    ldrh r0, [r0]
    cmp r0, #8
    beq .L080A4028
    cmp r0, #8
    bgt .L080A3FB6
    cmp r0, #2
    beq .L080A3FCA
    cmp r0, #2
    bgt .L080A3FB0
    cmp r0, #1
    beq .L080A3FE8
    b .L080A40E4
    .align 2, 0
.L080A3FA4: .4byte gPlaySt
.L080A3FA8: .4byte 0x00000387
.L080A3FAC: .4byte gpKeySt
.L080A3FB0:
    cmp r0, #4
    beq .L080A4028
    b .L080A40E4
.L080A3FB6:
    cmp r0, #0x40
    beq .L080A4028
    cmp r0, #0x40
    bgt .L080A3FC4
    cmp r0, #0x10
    beq .L080A400C
    b .L080A40E4
.L080A3FC4:
    cmp r0, #0x80
    beq .L080A3FD6
    b .L080A40E4
.L080A3FCA:
    adds r0, r5, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0xff
    bne .L080A4028
    b .L080A3FE8
.L080A3FD6:
    adds r0, r5, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0xff
    beq .L080A3FE8
    adds r1, r5, #0
    adds r1, #0x44
    movs r0, #0xf0
    strh r0, [r1]
.L080A3FE8:
    ldr r0, .L080A4004 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A3FFA
    ldr r0, .L080A4008 @ =0x0000038A
    bl m4aSongNumStart
.L080A3FFA:
    adds r0, r5, #0
    bl SaveMenu_HandleExtraMiscOption
    b .L080A40E4
    .align 2, 0
.L080A4004: .4byte gPlaySt
.L080A4008: .4byte 0x0000038A
.L080A400C:
    adds r0, r5, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0xff
    beq .L080A4038
    ldr r0, .L080A4030 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A4028
    ldr r0, .L080A4034 @ =0x0000038A
    bl m4aSongNumStart
.L080A4028:
    adds r0, r5, #0
    bl func_080A3CAC
    b .L080A40E4
    .align 2, 0
.L080A4030: .4byte gPlaySt
.L080A4034: .4byte 0x0000038A
.L080A4038:
    adds r0, r5, #0
    bl func_080A3C78
    adds r0, r5, #0
    movs r1, #6
    bl Proc_Goto
    ldr r0, .L080A405C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A40E4
    movs r0, #0xe0
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L080A40E4
    .align 2, 0
.L080A405C: .4byte gPlaySt
.L080A4060:
    movs r0, #2
    ands r0, r2
    cmp r0, #0
    beq .L080A40E4
    adds r0, r5, #0
    adds r0, #0x29
    strb r1, [r0]
    ldr r0, .L080A4098 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A4080
    ldr r0, .L080A409C @ =0x0000038B
    bl m4aSongNumStart
.L080A4080:
    ldrb r0, [r4]
    cmp r0, #0
    beq .L080A40A0
    adds r0, r5, #0
    movs r1, #0
    bl func_080A5F98
    adds r0, r5, #0
    bl SaveMenu_StartHelpBox
    b .L080A40E4
    .align 2, 0
.L080A4098: .4byte gPlaySt
.L080A409C: .4byte 0x0000038B
.L080A40A0:
    adds r2, r5, #0
    adds r2, #0x2d
    ldrb r1, [r2]
    adds r0, r1, #0
    cmp r0, #0xff
    beq .L080A40B8
    adds r0, r5, #0
    adds r0, #0x2c
    strb r1, [r0]
    movs r0, #0xff
    strb r0, [r2]
    b .L080A40E4
.L080A40B8:
    adds r4, r5, #0
    adds r4, #0x42
    movs r0, #0xc0
    ldrh r1, [r4]
    ands r0, r1
    cmp r0, #0
    beq .L080A40DC
    adds r0, r5, #0
    movs r1, #0x11
    bl Proc_Goto
    movs r1, #0x80
    lsls r1, r1, #1
    adds r0, r1, #0
    ldrh r1, [r4]
    orrs r0, r1
    strh r0, [r4]
    b .L080A40E4
.L080A40DC:
    adds r0, r5, #0
    movs r1, #4
    bl Proc_Goto
.L080A40E4:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A3E98

    thumb_func_start func_080A40EC
func_080A40EC: @ 0x080A40EC
    push {lr}
    bl func_080A3CAC
    pop {r0}
    bx r0
    func_end func_080A40EC

    thumb_func_start func_080A40F8
func_080A40F8: @ 0x080A40F8
    adds r3, r0, #0
    adds r3, #0x2e
    movs r2, #0
    movs r1, #6
    strb r1, [r3]
    adds r0, #0x29
    strb r2, [r0]
    bx lr
    func_end func_080A40F8

    thumb_func_start func_080A4108
func_080A4108: @ 0x080A4108
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    adds r7, r0, #0
    adds r3, r7, #0
    adds r3, #0x29
    ldrb r0, [r3]
    cmp r0, #8
    bne .L080A4180
    adds r4, r7, #0
    adds r4, #0x2c
    ldrb r0, [r4]
    adds r1, r7, #0
    bl func_080A6398
    movs r0, #4
    adds r1, r7, #0
    bl func_080A6398
    ldrb r1, [r4]
    adds r0, r7, #0
    adds r0, #0x37
    adds r2, r0, r1
    ldrb r0, [r2]
    cmp r0, #0xff
    beq .L080A415C
    lsls r0, r1, #0xb
    movs r1, #0xb4
    lsls r1, r1, #9
    adds r0, r0, r1
    ldr r1, .L080A4158 @ =0x0001FFFF
    ands r0, r1
    lsrs r0, r0, #5
    ldrb r1, [r2]
    bl PutChapterTitleGfx
    b .L080A4172
    .align 2, 0
.L080A4158: .4byte 0x0001FFFF
.L080A415C:
    lsls r0, r1, #0xb
    movs r2, #0xb4
    lsls r2, r2, #9
    adds r0, r0, r2
    ldr r1, .L080A417C @ =0x0001FFFF
    ands r0, r1
    lsrs r0, r0, #5
    movs r1, #1
    rsbs r1, r1, #0
    bl PutChapterTitleGfx
.L080A4172:
    ldrb r0, [r4]
    bl func_080A649C
    b .L080A4248
    .align 2, 0
.L080A417C: .4byte 0x0001FFFF
.L080A4180:
    cmp r0, #0x20
    bne .L080A41F6
    adds r0, r7, #0
    bl func_080A602C
    adds r0, r7, #0
    adds r0, #0x42
    ldrh r0, [r0]
    cmp r0, #0x10
    bne .L080A41AA
    adds r0, r7, #0
    movs r1, #0x12
    bl Proc_Goto
    movs r0, #0xc0
    movs r1, #0
    movs r2, #0x10
    movs r3, #0
    bl StartBgmVolumeChange
    b .L080A4248
.L080A41AA:
    cmp r0, #0x40
    bne .L080A41B8
    adds r0, r7, #0
    movs r1, #0x11
    bl Proc_Goto
    b .L080A4248
.L080A41B8:
    adds r0, r7, #0
    bl func_080A6220
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080A4248
    adds r2, r7, #0
    adds r2, #0x2d
    ldrb r1, [r2]
    adds r0, r1, #0
    cmp r0, #0xff
    beq .L080A41DC
    adds r0, r7, #0
    adds r0, #0x2c
    strb r1, [r0]
    movs r0, #0xff
    strb r0, [r2]
    b .L080A41EC
.L080A41DC:
    adds r4, r7, #0
    adds r4, #0x2c
    ldrb r0, [r4]
    movs r1, #1
    movs r2, #1
    bl func_080A6114
    strb r0, [r4]
.L080A41EC:
    adds r0, r7, #0
    movs r1, #5
    bl Proc_Goto
    b .L080A4248
.L080A41F6:
    cmp r0, #0x30
    bne .L080A4248
    adds r0, r7, #0
    adds r0, #0x2c
    movs r1, #0
    strb r1, [r0]
    adds r2, r7, #0
    adds r2, #0x2d
    movs r0, #0xff
    strb r0, [r2]
    strb r1, [r3]
    adds r0, r7, #0
    adds r0, #0x2b
    strb r1, [r0]
    adds r0, #5
    ldrb r0, [r0]
    bl SaveMenuIndexToValidBitfile
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    adds r1, r7, #0
    adds r1, #0x42
    strh r0, [r1]
    ldr r0, .L080A4240 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A4236
    ldr r0, .L080A4244 @ =0x0000038B
    bl m4aSongNumStart
.L080A4236:
    adds r0, r7, #0
    movs r1, #4
    bl Proc_Goto
    b .L080A43CC
    .align 2, 0
.L080A4240: .4byte gPlaySt
.L080A4244: .4byte 0x0000038B
.L080A4248:
    adds r0, r7, #0
    adds r0, #0x29
    ldrb r1, [r0]
    mov sl, r0
    cmp r1, #0x10
    bne .L080A42C0
    ldr r4, .L080A42BC @ =0x080C5A48
    movs r3, #0x80
    adds r3, r3, r4
    mov sb, r3
    movs r1, #0
    ldrsh r0, [r3, r1]
    lsls r0, r0, #4
    movs r2, #0x80
    lsls r2, r2, #1
    mov r8, r2
    mov r1, r8
    bl Div
    adds r6, r0, #0
    lsls r6, r6, #0x10
    asrs r6, r6, #0x10
    movs r3, #0
    ldrsh r0, [r4, r3]
    rsbs r0, r0, #0
    lsls r0, r0, #4
    mov r1, r8
    bl Div
    adds r5, r0, #0
    lsls r5, r5, #0x10
    asrs r5, r5, #0x10
    movs r1, #0
    ldrsh r0, [r4, r1]
    lsls r0, r0, #4
    mov r1, r8
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    mov r2, sb
    movs r3, #0
    ldrsh r0, [r2, r3]
    lsls r0, r0, #4
    mov r1, r8
    bl Div
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    adds r1, r7, #0
    adds r1, #0x2c
    ldrb r1, [r1]
    str r0, [sp]
    adds r0, r1, #0
    adds r1, r6, #0
    b .L080A4338
    .align 2, 0
.L080A42BC: .4byte gSinLut
.L080A42C0:
    cmp r1, #7
    bhi .L080A4348
    ldr r4, .L080A4344 @ =0x080C5A48
    movs r0, #0x80
    adds r0, r0, r4
    mov sb, r0
    movs r1, #0
    ldrsh r0, [r0, r1]
    lsls r0, r0, #4
    movs r6, #0x80
    lsls r6, r6, #1
    adds r1, r6, #0
    bl Div
    mov r8, r0
    mov r2, r8
    lsls r2, r2, #0x10
    asrs r2, r2, #0x10
    mov r8, r2
    movs r3, #0
    ldrsh r0, [r4, r3]
    rsbs r0, r0, #0
    lsls r0, r0, #4
    mov r2, sl
    ldrb r2, [r2]
    lsls r1, r2, #5
    subs r1, r6, r1
    bl Div
    adds r5, r0, #0
    lsls r5, r5, #0x10
    asrs r5, r5, #0x10
    movs r3, #0
    ldrsh r0, [r4, r3]
    lsls r0, r0, #4
    adds r1, r6, #0
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    mov r1, sb
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    mov r3, sl
    ldrb r3, [r3]
    lsls r1, r3, #5
    subs r6, r6, r1
    adds r1, r6, #0
    bl Div
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    adds r1, r7, #0
    adds r1, #0x2c
    ldrb r1, [r1]
    str r0, [sp]
    adds r0, r1, #0
    mov r1, r8
.L080A4338:
    adds r2, r5, #0
    adds r3, r4, #0
    bl SetObjAffine
    b .L080A43C4
    .align 2, 0
.L080A4344: .4byte gSinLut
.L080A4348:
    cmp r1, #0xf
    bhi .L080A43C4
    ldr r4, .L080A43DC @ =0x080C5A48
    movs r0, #0x80
    adds r0, r0, r4
    mov sb, r0
    movs r1, #0
    ldrsh r0, [r0, r1]
    lsls r0, r0, #4
    movs r2, #0x80
    lsls r2, r2, #1
    mov r8, r2
    mov r1, r8
    bl Div
    adds r6, r0, #0
    lsls r6, r6, #0x10
    asrs r6, r6, #0x10
    movs r3, #0
    ldrsh r0, [r4, r3]
    rsbs r0, r0, #0
    lsls r0, r0, #4
    mov r2, sl
    ldrb r2, [r2]
    lsls r1, r2, #5
    subs r1, #0xe0
    bl Div
    adds r5, r0, #0
    lsls r5, r5, #0x10
    asrs r5, r5, #0x10
    movs r3, #0
    ldrsh r0, [r4, r3]
    lsls r0, r0, #4
    mov r1, r8
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    mov r1, sb
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    mov r3, sl
    ldrb r3, [r3]
    lsls r1, r3, #5
    subs r1, #0xe0
    bl Div
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    adds r1, r7, #0
    adds r1, #0x2c
    ldrb r1, [r1]
    str r0, [sp]
    adds r0, r1, #0
    adds r1, r6, #0
    adds r2, r5, #0
    adds r3, r4, #0
    bl SetObjAffine
.L080A43C4:
    mov r1, sl
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
.L080A43CC:
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A43DC: .4byte gSinLut
    func_end func_080A4108

    thumb_func_start func_080A43E0
func_080A43E0: @ 0x080A43E0
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #3
    strb r0, [r1]
    adds r4, r5, #0
    adds r4, #0x29
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    movs r0, #0xe
    ldrb r1, [r4]
    subs r0, r0, r1
    movs r1, #0xdc
    muls r1, r0, r1
    muls r0, r1, r0
    movs r1, #0xc4
    bl __divsi3
    movs r2, #0x24
    rsbs r2, r2, #0
    adds r1, r2, #0
    subs r1, r1, r0
    adds r0, r5, #0
    adds r0, #0x2f
    strb r1, [r0]
    ldrb r4, [r4]
    cmp r4, #0xe
    bne .L080A4422
    adds r0, r5, #0
    bl Proc_Break
.L080A4422:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A43E0

    thumb_func_start func_080A4428
func_080A4428: @ 0x080A4428
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #4
    strb r0, [r1]
    adds r4, r5, #0
    adds r4, #0x29
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    movs r0, #0xe
    ldrb r1, [r4]
    subs r0, r0, r1
    movs r1, #0xdc
    muls r1, r0, r1
    muls r0, r1, r0
    movs r1, #0xc4
    bl __divsi3
    adds r1, r5, #0
    adds r1, #0x2f
    strb r0, [r1]
    ldrb r4, [r4]
    cmp r4, #0xe
    bne .L080A446A
    ldr r0, .L080A4470 @ =0x084130A4
    ldr r1, .L080A4474 @ =0x06013800
    bl Decompress
    adds r0, r5, #0
    bl Proc_Break
.L080A446A:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4470: .4byte 0x084130A4
.L080A4474: .4byte 0x06013800
    func_end func_080A4428

    thumb_func_start func_080A4478
func_080A4478: @ 0x080A4478
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #8
    strb r0, [r1]
    adds r4, r5, #0
    adds r4, #0x29
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    movs r0, #0xe
    ldrb r1, [r4]
    subs r0, r0, r1
    movs r1, #0xdc
    muls r1, r0, r1
    muls r0, r1, r0
    movs r1, #0xc4
    bl __divsi3
    movs r1, #0xdc
    subs r1, r1, r0
    adds r0, r5, #0
    adds r0, #0x46
    strh r1, [r0]
    ldrb r4, [r4]
    cmp r4, #0xe
    bne .L080A44B8
    adds r0, r5, #0
    movs r1, #0xa
    bl Proc_Goto
.L080A44B8:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A4478

    thumb_func_start func_080A44C0
func_080A44C0: @ 0x080A44C0
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #8
    strb r0, [r1]
    adds r4, r5, #0
    adds r4, #0x29
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    movs r0, #0xe
    ldrb r1, [r4]
    subs r0, r0, r1
    movs r1, #0xdc
    muls r1, r0, r1
    muls r0, r1, r0
    movs r1, #0xc4
    bl __divsi3
    adds r1, r5, #0
    adds r1, #0x46
    strh r0, [r1]
    ldrb r4, [r4]
    cmp r4, #0xe
    bne .L080A44FC
    adds r0, r5, #0
    movs r1, #2
    bl Proc_Goto
.L080A44FC:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A44C0

    thumb_func_start func_080A4504
func_080A4504: @ 0x080A4504
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #0xc
    strb r0, [r1]
    adds r4, r5, #0
    adds r4, #0x29
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    movs r0, #0xe
    ldrb r1, [r4]
    subs r0, r0, r1
    movs r1, #0xdc
    muls r1, r0, r1
    muls r0, r1, r0
    movs r1, #0xc4
    bl __divsi3
    movs r2, #0xdc
    lsls r2, r2, #1
    adds r1, r2, #0
    subs r1, r1, r0
    adds r0, r5, #0
    adds r0, #0x46
    strh r1, [r0]
    adds r1, #0x24
    subs r0, #0x17
    strb r1, [r0]
    ldrb r4, [r4]
    cmp r4, #0xe
    bne .L080A454E
    adds r0, r5, #0
    movs r1, #0xb
    bl Proc_Goto
.L080A454E:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A4504

    thumb_func_start func_080A4554
func_080A4554: @ 0x080A4554
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #0xd
    strb r0, [r1]
    adds r4, r5, #0
    adds r4, #0x29
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    movs r0, #0xe
    ldrb r1, [r4]
    subs r0, r0, r1
    movs r1, #0xdc
    muls r1, r0, r1
    muls r0, r1, r0
    movs r1, #0xc4
    bl __divsi3
    adds r0, #0xdc
    adds r1, r5, #0
    adds r1, #0x46
    strh r0, [r1]
    adds r0, #0x24
    subs r1, #0x17
    strb r0, [r1]
    ldrb r4, [r4]
    cmp r4, #0xe
    bne .L080A4598
    adds r0, r5, #0
    movs r1, #0xa
    bl Proc_Goto
.L080A4598:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A4554

    thumb_func_start func_080A45A0
func_080A45A0: @ 0x080A45A0
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r4, r0, #0
    adds r2, r4, #0
    adds r2, #0x34
    ldrb r7, [r2]
    adds r1, r4, #0
    adds r1, #0x2e
    movs r0, #0xa
    strb r0, [r1]
    ldr r0, .L080A45E4 @ =gpKeySt
    ldr r3, [r0]
    ldrh r1, [r3, #6]
    movs r6, #0x40
    adds r0, r6, #0
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    cmp r5, #0
    beq .L080A45E8
    ldrb r0, [r2]
    cmp r0, #0
    bne .L080A45DE
    adds r0, r6, #0
    ldrh r3, [r3, #8]
    ands r0, r3
    cmp r0, #0
    beq .L080A4612
    adds r0, r4, #0
    adds r0, #0x33
    ldrb r0, [r0]
.L080A45DE:
    subs r0, #1
    strb r0, [r2]
    b .L080A4612
    .align 2, 0
.L080A45E4: .4byte gpKeySt
.L080A45E8:
    movs r6, #0x80
    adds r0, r6, #0
    ands r0, r1
    cmp r0, #0
    beq .L080A4612
    ldrb r1, [r2]
    adds r0, r4, #0
    adds r0, #0x33
    ldrb r0, [r0]
    subs r0, #1
    cmp r1, r0
    bge .L080A4606
    adds r0, r1, #1
    strb r0, [r2]
    b .L080A4612
.L080A4606:
    adds r0, r6, #0
    ldrh r3, [r3, #8]
    ands r0, r3
    cmp r0, #0
    beq .L080A4612
    strb r5, [r2]
.L080A4612:
    adds r0, r4, #0
    adds r0, #0x34
    adds r5, r0, #0
    ldrb r0, [r5]
    cmp r7, r0
    beq .L080A4630
    ldr r0, .L080A4680 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A4630
    ldr r0, .L080A4684 @ =0x00000386
    bl m4aSongNumStart
.L080A4630:
    ldr r0, .L080A4688 @ =gpKeySt
    ldr r0, [r0]
    ldrh r2, [r0, #8]
    movs r1, #1
    ands r1, r2
    cmp r1, #0
    beq .L080A4712
    adds r0, r4, #0
    adds r0, #0x32
    ldrb r0, [r0]
    ldrb r1, [r5]
    bl SaveMenuIndexToValidBitfile
    adds r5, r4, #0
    adds r5, #0x35
    movs r6, #0
    strb r0, [r5]
    ldr r0, .L080A4680 @ =gPlaySt
    adds r7, r0, #0
    adds r7, #0x41
    ldrb r1, [r7]
    lsls r0, r1, #0x1e
    cmp r0, #0
    blt .L080A4666
    ldr r0, .L080A468C @ =0x0000038A
    bl m4aSongNumStart
.L080A4666:
    adds r0, r4, #0
    adds r0, #0x29
    strb r6, [r0]
    ldrb r0, [r5]
    cmp r0, #8
    beq .L080A46DE
    cmp r0, #8
    bgt .L080A4690
    cmp r0, #2
    beq .L080A46D4
    cmp r0, #4
    beq .L080A46E8
    b .L080A4702
    .align 2, 0
.L080A4680: .4byte gPlaySt
.L080A4684: .4byte 0x00000386
.L080A4688: .4byte gpKeySt
.L080A468C: .4byte 0x0000038A
.L080A4690:
    cmp r0, #0x20
    beq .L080A4698
    cmp r0, #0x40
    bne .L080A4702
.L080A4698:
    bl ReadLastGameSaveId
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r1, #1
    movs r2, #1
    bl func_080A6114
    adds r1, r4, #0
    adds r1, #0x2c
    strb r0, [r1]
    adds r0, r4, #0
    movs r1, #0
    bl func_080A474C
    ldrb r7, [r7]
    lsls r0, r7, #0x1e
    cmp r0, #0
    blt .L080A46C4
    ldr r0, .L080A46D0 @ =0x0000038A
    bl m4aSongNumStart
.L080A46C4:
    adds r0, r4, #0
    movs r1, #0xc
    bl Proc_Goto
    b .L080A473A
    .align 2, 0
.L080A46D0: .4byte 0x0000038A
.L080A46D4:
    str r6, [sp]
    movs r0, #0
    movs r1, #0xc0
    movs r2, #0
    b .L080A46F2
.L080A46DE:
    movs r2, #0x80
    lsls r2, r2, #1
    str r6, [sp]
    movs r0, #0x29
    b .L080A46F0
.L080A46E8:
    movs r2, #0x80
    lsls r2, r2, #1
    str r6, [sp]
    movs r0, #0x30
.L080A46F0:
    movs r1, #0xc0
.L080A46F2:
    movs r3, #0x18
    bl CallSomeSoundMaybe
    adds r0, r4, #0
    movs r1, #0xe
    bl Proc_Goto
    b .L080A473A
.L080A4702:
    adds r0, r4, #0
    bl SaveMenu_HandleExtraMiscOption
    adds r0, r4, #0
    movs r1, #0x12
    bl Proc_Goto
    b .L080A473A
.L080A4712:
    movs r0, #2
    ands r0, r2
    cmp r0, #0
    beq .L080A473A
    adds r0, r4, #0
    adds r0, #0x29
    strb r1, [r0]
    adds r0, r4, #0
    movs r1, #9
    bl Proc_Goto
    ldr r0, .L080A4744 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A473A
    ldr r0, .L080A4748 @ =0x0000038B
    bl m4aSongNumStart
.L080A473A:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4744: .4byte gPlaySt
.L080A4748: .4byte 0x0000038B
    func_end func_080A45A0

    thumb_func_start func_080A474C
func_080A474C: @ 0x080A474C
    push {r4, lr}
    adds r3, r0, #0
    adds r2, r3, #0
    adds r2, #0x2c
    ldrb r4, [r2]
    cmp r4, #2
    bls .L080A475E
    movs r0, #0
    strb r0, [r2]
.L080A475E:
    cmp r1, #0
    bne .L080A4766
.L080A4762:
    movs r0, #1
    b .L080A47AE
.L080A4766:
    cmp r1, #0
    ble .L080A4778
    ldrb r0, [r2]
    cmp r0, #1
    bhi .L080A4774
    adds r0, #1
    b .L080A4784
.L080A4774:
    movs r0, #0
    b .L080A4784
.L080A4778:
    ldrb r0, [r2]
    cmp r0, #0
    bne .L080A4782
    movs r0, #2
    b .L080A4784
.L080A4782:
    subs r0, #1
.L080A4784:
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    cmp r4, r0
    beq .L080A47AC
    ldr r0, .L080A47A4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A4762
    ldr r0, .L080A47A8 @ =0x00000386
    bl m4aSongNumStart
    b .L080A4762
    .align 2, 0
.L080A47A4: .4byte gPlaySt
.L080A47A8: .4byte 0x00000386
.L080A47AC:
    movs r0, #0
.L080A47AE:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080A474C

    thumb_func_start func_080A47B4
func_080A47B4: @ 0x080A47B4
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080A47E4 @ =0x06013800
    movs r1, #9
    bl LoadHelpBoxGfx
    ldr r0, [r4, #0x2c]
    ldr r1, [r4, #0x30]
    ldr r2, [r4, #0x58]
    bl StartHelpBoxExt_Unk
    ldr r0, .L080A47E8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A47DE
    movs r0, #0xe4
    lsls r0, r0, #2
    bl m4aSongNumStart
.L080A47DE:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A47E4: .4byte 0x06013800
.L080A47E8: .4byte gPlaySt
    func_end func_080A47B4

    thumb_func_start func_080A47EC
func_080A47EC: @ 0x080A47EC
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080A4820 @ =gpKeySt
    ldr r1, [r0]
    ldr r0, .L080A4824 @ =0x00000103
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080A481A
    ldr r0, .L080A4828 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A4810
    ldr r0, .L080A482C @ =0x00000391
    bl m4aSongNumStart
.L080A4810:
    bl CloseHelpBox
    adds r0, r4, #0
    bl Proc_Break
.L080A481A:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4820: .4byte gpKeySt
.L080A4824: .4byte 0x00000103
.L080A4828: .4byte gPlaySt
.L080A482C: .4byte 0x00000391
    func_end func_080A47EC

    thumb_func_start func_080A4830
func_080A4830: @ 0x080A4830
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r6, r1, #0
    adds r4, r2, #0
    adds r1, r3, #0
    ldr r0, .L080A484C @ =0x08CE3C24
    bl Proc_StartBlocking
    str r4, [r0, #0x58]
    str r5, [r0, #0x2c]
    str r6, [r0, #0x30]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080A484C: .4byte 0x08CE3C24
    func_end func_080A4830

    thumb_func_start func_080A4850
func_080A4850: @ 0x080A4850
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x2e
    movs r0, #5
    strb r0, [r1]
    adds r3, r4, #0
    adds r3, #0x36
    ldrb r1, [r3]
    cmp r1, #0
    bne .L080A4896
    ldr r0, .L080A4880 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x40
    ands r0, r1
    cmp r0, #0
    beq .L080A4884
    movs r1, #1
    rsbs r1, r1, #0
    adds r0, r4, #0
    bl func_080A474C
    b .L080A48EE
    .align 2, 0
.L080A4880: .4byte gpKeySt
.L080A4884:
    movs r0, #0x80
    ands r0, r1
    cmp r0, #0
    beq .L080A48EE
    adds r0, r4, #0
    movs r1, #1
    bl func_080A474C
    b .L080A48EE
.L080A4896:
    ldr r0, .L080A48C0 @ =gpKeySt
    ldr r0, [r0]
    ldrh r2, [r0, #8]
    movs r0, #0x20
    ands r0, r2
    cmp r0, #0
    beq .L080A48CC
    cmp r1, #1
    beq .L080A48EE
    movs r0, #1
    strb r0, [r3]
    ldr r0, .L080A48C4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A48EE
    ldr r0, .L080A48C8 @ =0x00000387
    bl m4aSongNumStart
    b .L080A48EE
    .align 2, 0
.L080A48C0: .4byte gpKeySt
.L080A48C4: .4byte gPlaySt
.L080A48C8: .4byte 0x00000387
.L080A48CC:
    movs r0, #0x10
    ands r0, r2
    cmp r0, #0
    beq .L080A48EE
    cmp r1, #2
    beq .L080A48EE
    movs r0, #2
    strb r0, [r3]
    ldr r0, .L080A4930 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A48EE
    ldr r0, .L080A4934 @ =0x00000387
    bl m4aSongNumStart
.L080A48EE:
    ldr r0, .L080A4938 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r3, #1
    adds r0, r3, #0
    ands r0, r1
    cmp r0, #0
    beq .L080A49AC
    adds r0, r4, #0
    adds r0, #0x35
    ldrb r0, [r0]
    cmp r0, #0x20
    beq .L080A4946
    cmp r0, #0x40
    bne .L080A49FE
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r2, [r0]
    adds r1, r4, #0
    adds r1, #0x3a
    adds r1, r1, r2
    adds r0, r3, #0
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L080A493C
    adds r0, r4, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0xff
    beq .L080A4966
    b .L080A4990
    .align 2, 0
.L080A4930: .4byte gPlaySt
.L080A4934: .4byte 0x00000387
.L080A4938: .4byte gpKeySt
.L080A493C:
    movs r2, #0xed
    lsls r2, r2, #3
    movs r0, #0x40
    movs r1, #0x30
    b .L080A499E
.L080A4946:
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r2, [r0]
    adds r1, r4, #0
    adds r1, #0x3a
    adds r1, r1, r2
    movs r0, #2
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L080A4998
    adds r0, r4, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0xff
    bne .L080A4990
.L080A4966:
    adds r0, r2, #0
    bl func_080A08EC
    adds r0, r4, #0
    movs r1, #0xe
    bl Proc_Goto
    ldr r0, .L080A4988 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A49FE
    ldr r0, .L080A498C @ =0x0000038A
    bl m4aSongNumStart
    b .L080A49FE
    .align 2, 0
.L080A4988: .4byte gPlaySt
.L080A498C: .4byte 0x0000038A
.L080A4990:
    adds r0, r4, #0
    bl func_080A3CAC
    b .L080A49FE
.L080A4998:
    ldr r2, .L080A49A8 @ =0x00000767
    movs r0, #0x2e
    movs r1, #0x38
.L080A499E:
    adds r3, r4, #0
    bl func_080A4830
    b .L080A49FE
    .align 2, 0
.L080A49A8: .4byte 0x00000767
.L080A49AC:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080A49FE
    ldr r0, .L080A49E0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080A49C6
    ldr r0, .L080A49E4 @ =0x0000038B
    bl m4aSongNumStart
.L080A49C6:
    adds r0, r4, #0
    adds r0, #0x36
    ldrb r5, [r0]
    cmp r5, #0
    beq .L080A49E8
    adds r0, r4, #0
    movs r1, #0
    bl func_080A5F98
    adds r0, r4, #0
    bl SaveMenu_StartHelpBox
    b .L080A49FE
    .align 2, 0
.L080A49E0: .4byte gPlaySt
.L080A49E4: .4byte 0x0000038B
.L080A49E8:
    ldr r0, .L080A4A04 @ =0x084130A4
    ldr r1, .L080A4A08 @ =0x06013800
    bl Decompress
    adds r0, r4, #0
    adds r0, #0x29
    strb r5, [r0]
    adds r0, r4, #0
    movs r1, #0xd
    bl Proc_Goto
.L080A49FE:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4A04: .4byte 0x084130A4
.L080A4A08: .4byte 0x06013800
    func_end func_080A4850

    thumb_func_start func_080A4A0C
func_080A4A0C: @ 0x080A4A0C
    push {r4, lr}
    adds r4, r0, #0
    movs r1, #1
    movs r2, #2
    bl func_080A6334
    adds r0, r4, #0
    bl Proc_Break
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080A4A0C

    thumb_func_start func_080A4A24
func_080A4A24: @ 0x080A4A24
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x60]
    cmp r0, #0
    beq .L080A4A32
    bl EndSpriteAnimProc
.L080A4A32:
    ldr r0, [r4, #0x58]
    bl Proc_End
    ldr r0, [r4, #0x5c]
    bl Proc_End
    movs r0, #0
    bl SetOnHBlankA
    adds r5, r4, #0
    adds r5, #0x42
    ldrh r2, [r5]
    cmp r2, #0x20
    bne .L080A4A60
    adds r0, r4, #0
    adds r0, #0x35
    ldrb r0, [r0]
    cmp r0, #1
    bne .L080A4AD6
    movs r0, #6
    bl SetNextGameAction
    b .L080A4AD6
.L080A4A60:
    movs r0, #0x40
    ands r0, r2
    cmp r0, #0
    bne .L080A4AD6
    movs r1, #0x80
    lsls r1, r1, #1
    adds r0, r1, #0
    ands r0, r2
    cmp r0, #0
    beq .L080A4A98
    movs r0, #0xc0
    movs r2, #0x10
    movs r3, #0
    bl StartBgmVolumeChange
    movs r0, #0x80
    ldrh r5, [r5]
    ands r0, r5
    cmp r0, #0
    beq .L080A4A90
    movs r0, #0xb
    bl SetNextGameAction
    b .L080A4AD6
.L080A4A90:
    movs r0, #5
    bl SetNextGameAction
    b .L080A4AD6
.L080A4A98:
    movs r0, #1
    ands r0, r2
    cmp r0, #0
    beq .L080A4AAE
    movs r0, #3
    bl ReadSuspendSave
    movs r0, #4
    bl SetNextGameAction
    b .L080A4AD6
.L080A4AAE:
    movs r0, #0x82
    ands r0, r2
    cmp r0, #0
    beq .L080A4AC8
    adds r4, #0x2c
    ldrb r0, [r4]
    bl func_080A08EC
    ldrb r0, [r4]
    adds r0, #1
    bl SetNextGameAction
    b .L080A4AD6
.L080A4AC8:
    movs r0, #0x10
    ands r0, r2
    cmp r0, #0
    beq .L080A4AD6
    movs r0, #0
    bl SetNextGameAction
.L080A4AD6:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080A4A24

    thumb_func_start func_080A4ADC
func_080A4ADC: @ 0x080A4ADC
    push {r4, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x42
    movs r0, #0x20
    strh r0, [r1]
    ldr r0, [r4, #0x58]
    bl Proc_End
    ldr r0, [r4, #0x5c]
    bl Proc_End
    movs r0, #0
    bl SetOnHBlankA
    ldr r0, [r4, #0x60]
    cmp r0, #0
    beq .L080A4B04
    bl EndSpriteAnimProc
.L080A4B04:
    adds r0, r4, #0
    adds r0, #0x35
    ldrb r0, [r0]
    cmp r0, #4
    beq .L080A4B30
    cmp r0, #4
    bgt .L080A4B18
    cmp r0, #2
    beq .L080A4B28
    b .L080A4B40
.L080A4B18:
    cmp r0, #8
    beq .L080A4B38
    cmp r0, #0x20
    bne .L080A4B40
    adds r0, r4, #0
    bl func_080ADAF8
    b .L080A4B40
.L080A4B28:
    adds r0, r4, #0
    bl func_080AC2AC
    b .L080A4B40
.L080A4B30:
    adds r0, r4, #0
    bl func_0809BE68
    b .L080A4B40
.L080A4B38:
    ldr r0, .L080A4B48 @ =0x08CC51D0
    adds r1, r4, #0
    bl Proc_StartBlocking
.L080A4B40:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4B48: .4byte 0x08CC51D0
    func_end func_080A4ADC

    thumb_func_start func_080A4B4C
func_080A4B4C: @ 0x080A4B4C
    push {lr}
    adds r1, r0, #0
    adds r1, #0x35
    ldrb r1, [r1]
    cmp r1, #4
    beq .L080A4B72
    cmp r1, #4
    bgt .L080A4B62
    cmp r1, #2
    beq .L080A4B72
    b .L080A4B78
.L080A4B62:
    cmp r1, #8
    beq .L080A4B72
    cmp r1, #0x20
    bne .L080A4B78
    movs r1, #0xb
    bl Proc_Goto
    b .L080A4B78
.L080A4B72:
    movs r1, #0xa
    bl Proc_Goto
.L080A4B78:
    pop {r0}
    bx r0
    func_end func_080A4B4C

    thumb_func_start func_080A4B7C
func_080A4B7C: @ 0x080A4B7C
    adds r0, #0x29
    movs r1, #0
    strb r1, [r0]
    ldr r2, .L080A4BD4 @ =gDispIo
    movs r0, #0x20
    ldrb r1, [r2, #1]
    orrs r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r2, #1]
    adds r3, r2, #0
    adds r3, #0x34
    movs r0, #1
    ldrb r1, [r3]
    orrs r0, r1
    movs r1, #2
    orrs r0, r1
    movs r1, #4
    orrs r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r3]
    adds r2, #0x36
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r2]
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
    strb r0, [r2]
    bx lr
    .align 2, 0
.L080A4BD4: .4byte gDispIo
    func_end func_080A4B7C

    thumb_func_start func_080A4BD8
func_080A4BD8: @ 0x080A4BD8
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r0, #0x29
    ldrb r4, [r0]
    adds r4, #1
    strb r4, [r0]
    movs r1, #0x10
    subs r1, r1, r4
    lsls r0, r1, #2
    adds r0, r0, r1
    lsls r0, r0, #4
    muls r0, r1, r0
    cmp r0, #0
    bge .L080A4BF6
    adds r0, #0xff
.L080A4BF6:
    asrs r0, r0, #8
    movs r2, #0x50
    subs r2, r2, r0
    ldr r3, .L080A4C30 @ =gDispIo
    adds r1, r3, #0
    adds r1, #0x2d
    movs r0, #0
    strb r0, [r1]
    movs r0, #0x50
    subs r0, r0, r2
    adds r1, #4
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r2, #0x50
    adds r0, r3, #0
    adds r0, #0x30
    strb r2, [r0]
    lsls r0, r4, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x10
    bne .L080A4C2A
    adds r0, r5, #0
    bl Proc_Break
.L080A4C2A:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4C30: .4byte gDispIo
    func_end func_080A4BD8

    thumb_func_start func_080A4C34
func_080A4C34: @ 0x080A4C34
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r0, #0x29
    ldrb r4, [r0]
    adds r4, #1
    strb r4, [r0]
    movs r1, #0x10
    subs r1, r1, r4
    lsls r0, r1, #2
    adds r0, r0, r1
    lsls r0, r0, #4
    muls r0, r1, r0
    cmp r0, #0
    bge .L080A4C52
    adds r0, #0xff
.L080A4C52:
    asrs r0, r0, #8
    movs r2, #0x50
    subs r2, r2, r0
    ldr r3, .L080A4C90 @ =gDispIo
    adds r1, r3, #0
    adds r1, #0x2d
    movs r0, #0
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x31
    strb r2, [r0]
    subs r1, #1
    movs r0, #0xf0
    strb r0, [r1]
    movs r1, #0x60
    rsbs r1, r1, #0
    adds r0, r1, #0
    subs r0, r0, r2
    adds r1, r3, #0
    adds r1, #0x30
    strb r0, [r1]
    lsls r0, r4, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x10
    bne .L080A4C8A
    adds r0, r5, #0
    bl Proc_Break
.L080A4C8A:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4C90: .4byte gDispIo
    func_end func_080A4C34

    thumb_func_start func_080A4C94
func_080A4C94: @ 0x080A4C94
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldr r0, .L080A4D2C @ =gBg1Tm
    movs r1, #0
    bl TmFill
    bl ResetTextFont
    bl ApplySystemObjectsGraphics
    ldr r0, .L080A4D30 @ =0x084130A4
    ldr r1, .L080A4D34 @ =0x06013800
    bl Decompress
    ldr r0, .L080A4D38 @ =0x084138F0
    movs r1, #0x88
    lsls r1, r1, #2
    movs r2, #0x80
    lsls r2, r2, #1
    bl ApplyPaletteExt
    ldr r0, .L080A4D3C @ =0x084120A0
    ldr r1, .L080A4D40 @ =0x06010800
    bl Decompress
    ldr r0, .L080A4D44 @ =gBg0Tm
    ldr r1, .L080A4D48 @ =0x0840FA00
    movs r2, #0
    bl TmApplyTsa_thm
    ldr r1, .L080A4D4C @ =0x02000000
    movs r0, #0x64
    strb r0, [r1]
    ldr r1, .L080A4D50 @ =0x02000001
    movs r0, #0xa
    strb r0, [r1]
    bl func_080A5EF0
    adds r0, r4, #0
    bl func_080A35DC
    adds r0, r4, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    bl func_080A649C
    movs r0, #0xc
    bl Proc_UnblockEachMarked
    movs r0, #0xd
    bl Proc_UnblockEachMarked
    movs r0, #3
    bl EnableBgSync
    adds r0, r4, #0
    adds r0, #0x2a
    ldrb r0, [r0]
    cmp r0, #3
    beq .L080A4D24
    adds r1, r4, #0
    adds r1, #0x2e
    movs r0, #5
    strb r0, [r1]
    adds r1, #1
    movs r0, #0xdc
    strb r0, [r1]
.L080A4D24:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4D2C: .4byte gBg1Tm
.L080A4D30: .4byte 0x084130A4
.L080A4D34: .4byte 0x06013800
.L080A4D38: .4byte 0x084138F0
.L080A4D3C: .4byte 0x084120A0
.L080A4D40: .4byte 0x06010800
.L080A4D44: .4byte gBg0Tm
.L080A4D48: .4byte 0x0840FA00
.L080A4D4C: .4byte 0x02000000
.L080A4D50: .4byte 0x02000001
    func_end func_080A4C94

    thumb_func_start func_080A4D54
func_080A4D54: @ 0x080A4D54
    push {lr}
    adds r1, r0, #0
    adds r1, #0x2a
    ldrb r1, [r1]
    cmp r1, #3
    bne .L080A4D68
    movs r1, #2
    bl Proc_Goto
    b .L080A4D6E
.L080A4D68:
    movs r1, #5
    bl Proc_Goto
.L080A4D6E:
    pop {r0}
    bx r0
    func_end func_080A4D54

    thumb_func_start func_080A4D74
func_080A4D74: @ 0x080A4D74
    push {lr}
    adds r2, r0, #0
    adds r1, r2, #0
    adds r1, #0x42
    movs r0, #0x10
    ldrh r1, [r1]
    ands r0, r1
    cmp r0, #0
    bne .L080A4D8E
    movs r0, #0xc0
    movs r1, #8
    bl StartHelpPromptSprite
.L080A4D8E:
    pop {r0}
    bx r0
    func_end func_080A4D74

    thumb_func_start func_080A4D94
func_080A4D94: @ 0x080A4D94
    push {lr}
    adds r1, r0, #0
    adds r1, #0x35
    ldrb r1, [r1]
    cmp r1, #0x20
    bne .L080A4DA4
    bl func_080A511C
.L080A4DA4:
    pop {r0}
    bx r0
    func_end func_080A4D94

    thumb_func_start func_080A4DA8
func_080A4DA8: @ 0x080A4DA8
    push {lr}
    bl EndHelpPromptSprite
    pop {r0}
    bx r0
    func_end func_080A4DA8

    thumb_func_start StartMainMenu
StartMainMenu: @ 0x080A4DB4
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080A4DE4 @ =0x08CE3C54
    bl Proc_StartBlocking
    adds r3, r0, #0
    adds r3, #0x42
    movs r2, #0
    movs r1, #0x80
    lsls r1, r1, #1
    strh r1, [r3]
    adds r0, #0x35
    strb r2, [r0]
    ldr r2, .L080A4DE8 @ =gPlaySt
    adds r2, #0x40
    movs r0, #0x61
    rsbs r0, r0, #0
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    pop {r0}
    bx r0
    .align 2, 0
.L080A4DE4: .4byte 0x08CE3C54
.L080A4DE8: .4byte gPlaySt
    func_end StartMainMenu

    thumb_func_start func_080A4DEC
func_080A4DEC: @ 0x080A4DEC
    push {lr}
    adds r2, r0, #0
    ldr r1, .L080A4E08 @ =gBmSt
    movs r0, #0x10
    ldrb r1, [r1, #4]
    ands r0, r1
    cmp r0, #0
    bne .L080A4E04
    adds r0, r2, #0
    movs r1, #0x14
    bl Proc_Goto
.L080A4E04:
    pop {r0}
    bx r0
    .align 2, 0
.L080A4E08: .4byte gBmSt
    func_end func_080A4DEC

    thumb_func_start func_080A4E0C
func_080A4E0C: @ 0x080A4E0C
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080A4E1C @ =0x08CE3F24
    bl Proc_StartBlocking
    pop {r0}
    bx r0
    .align 2, 0
.L080A4E1C: .4byte 0x08CE3F24
    func_end func_080A4E0C

    thumb_func_start func_080A4E20
func_080A4E20: @ 0x080A4E20
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080A4E30 @ =0x08CE4034
    bl Proc_StartBlocking
    pop {r0}
    bx r0
    .align 2, 0
.L080A4E30: .4byte 0x08CE4034
    func_end func_080A4E20

    thumb_func_start func_080A4E34
func_080A4E34: @ 0x080A4E34
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    ldr r0, .L080A4E54 @ =0x08CE3C54
    bl Proc_Find
    cmp r0, #0
    beq .L080A4E4E
    adds r1, r0, #0
    adds r1, #0x2a
    strb r4, [r1]
    adds r0, #0x3d
    strb r5, [r0]
.L080A4E4E:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080A4E54: .4byte 0x08CE3C54
    func_end func_080A4E34
