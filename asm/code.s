    .include "asm_prelude.inc"

    thumb_func_start func_080BA3CC
func_080BA3CC: @ 0x080BA3CC
    ldr r0, .L080BA3EC @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r2, r0, #0x10
    cmp r2, #0x9f
    bls .L080BA3DC
    movs r2, #0
.L080BA3DC:
    ldr r0, .L080BA3F0 @ =0x04000012
    movs r1, #1
    ands r1, r2
    lsrs r2, r2, #1
    adds r1, r1, r2
    rsbs r1, r1, #0
    strh r1, [r0]
    bx lr
    .align 2, 0
.L080BA3EC: .4byte 0x04000006
.L080BA3F0: .4byte 0x04000012
    func_end func_080BA3CC

    thumb_func_start func_080BA3F4
func_080BA3F4: @ 0x080BA3F4
    push {lr}
    sub sp, #0x14
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r3, #0
    str r3, [sp]
    str r3, [sp, #4]
    mov r1, sp
    strh r3, [r1, #8]
    strh r3, [r1, #0xa]
    movs r2, #0x80
    lsls r2, r2, #1
    strh r2, [r1, #0xc]
    strh r2, [r1, #0xe]
    strh r3, [r1, #0x10]
    ldr r1, .L080BA428 @ =0x030028C8
    cmp r0, #2
    bne .L080BA41A
    subs r1, #0x10
.L080BA41A:
    mov r0, sp
    movs r2, #1
    bl BgAffineSet
    add sp, #0x14
    pop {r0}
    bx r0
    .align 2, 0
.L080BA428: .4byte 0x030028C8
    func_end func_080BA3F4

    thumb_func_start func_080BA42C
func_080BA42C: @ 0x080BA42C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #8
    adds r7, r0, #0
    lsls r1, r1, #0x18
    movs r6, #0
    cmp r1, #0
    bne .L080BA442
    movs r6, #0x80
    lsls r6, r6, #1
.L080BA442:
    ldr r0, .L080BA4AC @ =0x0866FCE0
    movs r1, #0x80
    lsls r1, r1, #2
    movs r2, #0xa0
    bl ApplyPaletteExt
    ldr r0, .L080BA4B0 @ =0x0866FD80
    ldr r1, .L080BA4B4 @ =0x06010000
    bl Decompress
    ldr r5, .L080BA4B8 @ =0x08672570
    adds r6, #0x78
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0
    str r0, [sp]
    movs r4, #0xa
    str r4, [sp, #4]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r2, #0x48
    bl StartSpriteAnimProc
    str r0, [r7, #0x30]
    movs r0, #0x80
    lsls r0, r0, #3
    mov r8, r0
    movs r0, #1
    str r0, [sp]
    str r4, [sp, #4]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r2, #0x4c
    mov r3, r8
    bl StartSpriteAnimProc
    str r0, [r7, #0x34]
    movs r0, #6
    str r0, [sp]
    str r4, [sp, #4]
    adds r0, r5, #0
    adds r1, r6, #0
    movs r2, #0x90
    mov r3, r8
    bl StartSpriteAnimProc
    str r0, [r7, #0x44]
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BA4AC: .4byte 0x0866FCE0
.L080BA4B0: .4byte 0x0866FD80
.L080BA4B4: .4byte 0x06010000
.L080BA4B8: .4byte 0x08672570
    func_end func_080BA42C

    thumb_func_start func_080BA4BC
func_080BA4BC: @ 0x080BA4BC
    push {lr}
    ldr r0, .L080BA520 @ =0x0866AF6C
    movs r1, #0xf0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BA524 @ =0x0866AF8C
    ldr r1, .L080BA528 @ =0x06008000
    bl Decompress
    ldr r0, .L080BA52C @ =gBg3Tm
    ldr r1, .L080BA530 @ =0x0866EDC0
    movs r2, #0xf0
    lsls r2, r2, #8
    bl TmApplyTsa_thm
    ldr r0, .L080BA534 @ =0x0866F274
    movs r1, #0xe0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BA538 @ =0x0866F294
    ldr r1, .L080BA53C @ =0x0600CC00
    bl Decompress
    ldr r0, .L080BA540 @ =0x02023CA0
    ldr r1, .L080BA544 @ =0x0866FB1C
    ldr r2, .L080BA548 @ =0x0000E260
    bl TmApplyCompressedTsa
    ldr r0, .L080BA54C @ =0x0866AB28
    movs r1, #0xd0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BA550 @ =0x0866AB48
    ldr r1, .L080BA554 @ =0x0600DE00
    bl Decompress
    ldr r0, .L080BA558 @ =gBg1Tm
    ldr r1, .L080BA55C @ =0x0866ADEC
    ldr r2, .L080BA560 @ =0x0000D2F0
    bl TmApplyCompressedTsa
    pop {r0}
    bx r0
    .align 2, 0
.L080BA520: .4byte 0x0866AF6C
.L080BA524: .4byte 0x0866AF8C
.L080BA528: .4byte 0x06008000
.L080BA52C: .4byte gBg3Tm
.L080BA530: .4byte 0x0866EDC0
.L080BA534: .4byte 0x0866F274
.L080BA538: .4byte 0x0866F294
.L080BA53C: .4byte 0x0600CC00
.L080BA540: .4byte 0x02023CA0
.L080BA544: .4byte 0x0866FB1C
.L080BA548: .4byte 0x0000E260
.L080BA54C: .4byte 0x0866AB28
.L080BA550: .4byte 0x0866AB48
.L080BA554: .4byte 0x0600DE00
.L080BA558: .4byte gBg1Tm
.L080BA55C: .4byte 0x0866ADEC
.L080BA560: .4byte 0x0000D2F0
    func_end func_080BA4BC

    thumb_func_start func_080BA564
func_080BA564: @ 0x080BA564
    push {r4, r5, r6, r7, lr}
    sub sp, #0x18
    adds r6, r0, #0
    ldr r1, .L080BA698 @ =0x086772EC
    mov r0, sp
    movs r2, #0x18
    bl memcpy
    adds r0, r6, #0
    adds r0, #0x50
    movs r7, #0
    strb r7, [r0]
    ldr r5, .L080BA69C @ =gDispIo
    movs r4, #0x21
    rsbs r4, r4, #0
    adds r0, r4, #0
    ldrb r1, [r5, #1]
    ands r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r5, #1]
    mov r0, sp
    bl InitBgs
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r2, [r5]
    ands r0, r2
    strb r0, [r5]
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r3, [r5, #1]
    ands r0, r3
    movs r1, #3
    rsbs r1, r1, #0
    ands r0, r1
    subs r1, #2
    ands r0, r1
    subs r1, #4
    ands r0, r1
    subs r1, #8
    ands r0, r1
    strb r0, [r5, #1]
    movs r3, #3
    ldrb r0, [r5, #0xc]
    orrs r0, r3
    strb r0, [r5, #0xc]
    adds r1, #0xd
    adds r0, r1, #0
    ldrb r2, [r5, #0x10]
    ands r0, r2
    movs r2, #1
    orrs r0, r2
    strb r0, [r5, #0x10]
    ldrb r0, [r5, #0x14]
    ands r1, r0
    movs r0, #2
    orrs r1, r0
    strb r1, [r5, #0x14]
    ldrb r1, [r5, #0x18]
    orrs r3, r1
    strb r3, [r5, #0x18]
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldr r2, .L080BA6A0 @ =0x0000FFCC
    movs r0, #1
    movs r1, #0
    bl SetBgOffset
    movs r0, #2
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #3
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldr r0, .L080BA6A4 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080BA6A8 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080BA6AC @ =gBg2Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080BA6B0 @ =gBg3Tm
    movs r1, #0
    bl TmFill
    movs r0, #2
    bl func_080BA3F4
    adds r2, r5, #0
    adds r2, #0x3c
    adds r1, r4, #0
    ldrb r3, [r2]
    ands r1, r3
    adds r0, r5, #0
    adds r0, #0x3d
    ldrb r3, [r0]
    ands r4, r3
    strb r4, [r0]
    movs r0, #0x3f
    ands r1, r0
    strb r1, [r2]
    adds r1, r5, #0
    adds r1, #0x44
    movs r0, #0x10
    strb r0, [r1]
    adds r0, r5, #0
    adds r0, #0x45
    strb r7, [r0]
    adds r0, #1
    strb r7, [r0]
    movs r0, #0xf
    bl EnableBgSync
    adds r0, r6, #0
    adds r0, #0x51
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080BA67C
    adds r0, r6, #0
    movs r1, #0
    bl Proc_Goto
.L080BA67C:
    str r7, [r6, #0x54]
    adds r1, r6, #0
    adds r1, #0x30
    movs r2, #0
    adds r0, r6, #0
    adds r0, #0x44
.L080BA688:
    str r2, [r0]
    subs r0, #4
    cmp r0, r1
    bge .L080BA688
    add sp, #0x18
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BA698: .4byte 0x086772EC
.L080BA69C: .4byte gDispIo
.L080BA6A0: .4byte 0x0000FFCC
.L080BA6A4: .4byte gBg0Tm
.L080BA6A8: .4byte gBg1Tm
.L080BA6AC: .4byte gBg2Tm
.L080BA6B0: .4byte gBg3Tm
    func_end func_080BA564

    thumb_func_start func_080BA6B4
func_080BA6B4: @ 0x080BA6B4
    push {r4, lr}
    adds r4, r0, #0
    movs r1, #1
    bl func_080BA42C
    adds r0, r4, #0
    bl func_080BA4BC
    movs r0, #0xe
    bl EnableBgSync
    adds r0, r4, #0
    bl func_080BABB8
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BA6B4

    thumb_func_start func_080BA6D8
func_080BA6D8: @ 0x080BA6D8
    push {r4, r5, lr}
    sub sp, #0x14
    adds r4, r0, #0
    ldr r0, .L080BA754 @ =func_080BA3CC
    bl SetOnHBlankA
    adds r0, r4, #0
    movs r1, #0
    bl func_080BA42C
    adds r0, r4, #0
    bl func_080BA4BC
    ldr r0, .L080BA758 @ =0x08CEFA40
    movs r5, #0
    str r5, [sp]
    movs r1, #0xa0
    lsls r1, r1, #6
    str r1, [sp, #4]
    movs r1, #0xa
    str r1, [sp, #8]
    str r5, [sp, #0xc]
    str r4, [sp, #0x10]
    movs r1, #0
    movs r2, #0
    movs r3, #0
    bl StartBmBgfx
    ldr r2, .L080BA75C @ =gDispIo
    movs r0, #1
    ldrb r1, [r2, #1]
    orrs r0, r1
    movs r1, #3
    rsbs r1, r1, #0
    ands r0, r1
    subs r1, #2
    ands r0, r1
    subs r1, #4
    ands r0, r1
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r2, #1]
    movs r0, #0xe
    bl EnableBgSync
    ldr r0, .L080BA760 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080BA744
    movs r0, #0x63
    bl m4aSongNumStart
.L080BA744:
    adds r0, r4, #0
    adds r0, #0x50
    strb r5, [r0]
    add sp, #0x14
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BA754: .4byte func_080BA3CC
.L080BA758: .4byte 0x08CEFA40
.L080BA75C: .4byte gDispIo
.L080BA760: .4byte gPlaySt
    func_end func_080BA6D8

    thumb_func_start func_080BA764
func_080BA764: @ 0x080BA764
    push {r4, r5, r6, r7, lr}
    sub sp, #0x10
    adds r5, r0, #0
    adds r6, r5, #0
    adds r6, #0x50
    ldrb r0, [r6]
    cmp r0, #8
    bne .L080BA78A
    ldr r0, [r5, #0x34]
    movs r1, #0x4c
    str r1, [sp]
    movs r1, #0x10
    str r1, [sp, #4]
    str r5, [sp, #8]
    movs r1, #0x78
    movs r2, #0x3c
    movs r3, #0x78
    bl func_080BAFE8
.L080BA78A:
    ldrb r0, [r6]
    subs r0, #0x30
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x20
    bhi .L080BA84A
    ldrb r0, [r6]
    adds r1, r0, #0
    subs r1, #0x30
    lsrs r2, r1, #0x1f
    adds r1, r1, r2
    asrs r7, r1, #1
    cmp r0, #0x30
    bne .L080BA810
    ldr r3, .L080BA888 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r4, r3, #0
    adds r4, #0x45
    movs r2, #0x10
    movs r0, #0x10
    strb r0, [r4]
    adds r0, r3, #0
    adds r0, #0x46
    strb r1, [r0]
    ldr r0, .L080BA88C @ =0x0000FFE0
    ldrh r4, [r3, #0x3c]
    ands r0, r4
    movs r1, #4
    orrs r0, r1
    ldr r1, .L080BA890 @ =0x0000E0FF
    ands r0, r1
    movs r4, #0xf8
    lsls r4, r4, #5
    adds r1, r4, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    movs r0, #1
    ldrb r1, [r3, #1]
    orrs r0, r1
    movs r1, #3
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #4
    orrs r0, r1
    movs r1, #9
    rsbs r1, r1, #0
    ands r0, r1
    orrs r0, r2
    strb r0, [r3, #1]
    ldr r1, .L080BA894 @ =0x0866F274
    str r5, [sp]
    movs r0, #0
    movs r2, #0xe
    movs r3, #0x20
    bl func_080BD0D4
.L080BA810:
    ldr r3, .L080BA888 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r4, [r2]
    ands r0, r4
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r7, [r0]
    movs r0, #0x10
    subs r0, r0, r7
    adds r2, #9
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x46
    strb r1, [r0]
    ldrb r2, [r6]
    subs r2, #0x30
    asrs r2, r2, #1
    subs r2, #0x10
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    bl SetBgOffset
.L080BA84A:
    adds r4, r5, #0
    adds r4, #0x50
    ldrb r0, [r4]
    cmp r0, #0x28
    bne .L080BA86C
    ldr r0, [r5, #0x30]
    movs r1, #0x48
    str r1, [sp]
    movs r1, #0x10
    str r1, [sp, #4]
    movs r1, #0
    str r1, [sp, #8]
    str r5, [sp, #0xc]
    movs r2, #0
    movs r3, #0x78
    bl func_080BB028
.L080BA86C:
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x64
    bne .L080BA880
    adds r0, r5, #0
    bl Proc_Break
.L080BA880:
    add sp, #0x10
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BA888: .4byte gDispIo
.L080BA88C: .4byte 0x0000FFE0
.L080BA890: .4byte 0x0000E0FF
.L080BA894: .4byte 0x0866F274
    func_end func_080BA764

    thumb_func_start func_080BA898
func_080BA898: @ 0x080BA898
    adds r0, #0x50
    movs r3, #0
    strb r3, [r0]
    ldr r0, .L080BA90C @ =gDispIo
    mov ip, r0
    mov r2, ip
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    mov r0, ip
    adds r0, #0x44
    strb r3, [r0]
    mov r1, ip
    adds r1, #0x45
    movs r2, #0x10
    movs r0, #0x10
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x46
    strb r3, [r0]
    ldr r0, .L080BA910 @ =0x0000FFE0
    mov r3, ip
    ldrh r3, [r3, #0x3c]
    ands r0, r3
    movs r1, #8
    orrs r0, r1
    ldr r1, .L080BA914 @ =0x0000E0FF
    ands r0, r1
    movs r3, #0xf8
    lsls r3, r3, #5
    adds r1, r3, #0
    orrs r0, r1
    mov r1, ip
    strh r0, [r1, #0x3c]
    movs r0, #1
    ldrb r3, [r1, #1]
    orrs r0, r3
    movs r1, #3
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #4
    orrs r0, r1
    movs r1, #8
    orrs r0, r1
    orrs r0, r2
    mov r1, ip
    strb r0, [r1, #1]
    adds r1, #0x3d
    movs r0, #0x20
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    bx lr
    .align 2, 0
.L080BA90C: .4byte gDispIo
.L080BA910: .4byte 0x0000FFE0
.L080BA914: .4byte 0x0000E0FF
    func_end func_080BA898

    thumb_func_start func_080BA918
func_080BA918: @ 0x080BA918
    push {r4, lr}
    sub sp, #0xc
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x50
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x20
    bhi .L080BA97A
    cmp r0, #0x20
    bne .L080BA94C
    ldr r0, [r4, #0x44]
    movs r1, #0x90
    str r1, [sp]
    movs r1, #0x10
    str r1, [sp, #4]
    str r4, [sp, #8]
    movs r1, #0x78
    movs r2, #0x90
    movs r3, #0x78
    bl func_080BAFE8
    b .L080BA97A
.L080BA94C:
    ldrb r1, [r1]
    lsrs r3, r1, #1
    ldr r0, .L080BA994 @ =gDispIo
    mov ip, r0
    mov r2, ip
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    mov r0, ip
    adds r0, #0x44
    strb r3, [r0]
    movs r0, #0x10
    subs r0, r0, r3
    mov r1, ip
    adds r1, #0x45
    strb r0, [r1]
    adds r1, #1
    movs r0, #0
    strb r0, [r1]
.L080BA97A:
    adds r0, r4, #0
    adds r0, #0x50
    ldrb r0, [r0]
    cmp r0, #0x3c
    bne .L080BA98A
    adds r0, r4, #0
    bl Proc_Break
.L080BA98A:
    add sp, #0xc
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BA994: .4byte gDispIo
    func_end func_080BA918

    thumb_func_start func_080BA998
func_080BA998: @ 0x080BA998
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #0
    bl SetOnHBlankA
    adds r0, r4, #0
    bl func_080BABB8
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BA998

    thumb_func_start func_080BA9B0
func_080BA9B0: @ 0x080BA9B0
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x54]
    adds r0, #1
    str r0, [r4, #0x54]
    adds r2, r4, #0
    adds r2, #0x50
    ldrb r0, [r2]
    adds r0, #1
    movs r1, #0xff
    ands r0, r1
    movs r1, #0x3f
    ands r0, r1
    strb r0, [r2]
    lsrs r0, r0, #2
    lsls r0, r0, #1
    ldr r1, .L080BAA0C @ =0x085E9B2C
    adds r0, r0, r1
    movs r1, #0x8c
    lsls r1, r1, #2
    movs r2, #2
    bl ApplyPaletteExt
    ldr r0, .L080BAA10 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #9
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080BAA1C
    ldr r0, .L080BAA14 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080BA9FE
    ldr r0, .L080BAA18 @ =0x0000038D
    bl m4aSongNumStart
.L080BA9FE:
    movs r0, #0
    bl SetNextGameAction
    adds r0, r4, #0
    bl Proc_Break
    b .L080BAA32
    .align 2, 0
.L080BAA0C: .4byte 0x085E9B2C
.L080BAA10: .4byte gpKeySt
.L080BAA14: .4byte gPlaySt
.L080BAA18: .4byte 0x0000038D
.L080BAA1C:
    ldr r1, [r4, #0x54]
    movs r0, #0xf0
    lsls r0, r0, #1
    cmp r1, r0
    bne .L080BAA32
    movs r0, #1
    bl SetNextGameAction
    adds r0, r4, #0
    bl Proc_Break
.L080BAA32:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BA9B0

    thumb_func_start func_080BAA38
func_080BAA38: @ 0x080BAA38
    push {r4, r5, lr}
    adds r4, r0, #0
    bl EndAllProcChildren
    adds r4, #0x30
    movs r5, #5
.L080BAA44:
    ldr r0, [r4]
    cmp r0, #0
    beq .L080BAA4E
    bl EndSpriteAnimProc
.L080BAA4E:
    adds r4, #4
    subs r5, #1
    cmp r5, #0
    bge .L080BAA44
    bl EndEachSpriteAnimProc
    movs r0, #0
    bl SetOnHBlankA
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080BAA38

    thumb_func_start func_080BAA68
func_080BAA68: @ 0x080BAA68
    push {r4, lr}
    adds r4, r0, #0
    bl func_08002CCC
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080BAA80
    adds r0, r4, #0
    movs r1, #0x14
    bl StartTemporaryLock
    b .L080BAA88
.L080BAA80:
    adds r0, r4, #0
    movs r1, #0x3c
    bl StartTemporaryLock
.L080BAA88:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BAA68

    thumb_func_start func_080BAA90
func_080BAA90: @ 0x080BAA90
    push {r4, lr}
    sub sp, #0xc
    adds r4, r0, #0
    bl func_08002C8C
    ldr r0, .L080BAAD0 @ =0x08672570
    movs r1, #0xbc
    lsls r1, r1, #1
    movs r3, #0x80
    lsls r3, r3, #3
    movs r2, #4
    str r2, [sp]
    movs r2, #0xa
    str r2, [sp, #4]
    movs r2, #0x80
    bl StartSpriteAnimProc
    str r0, [r4, #0x3c]
    movs r1, #0x80
    str r1, [sp]
    movs r1, #0x10
    str r1, [sp, #4]
    str r4, [sp, #8]
    movs r1, #0x78
    movs r2, #0x80
    movs r3, #0x78
    bl func_080BAFE8
    add sp, #0xc
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BAAD0: .4byte 0x08672570
    func_end func_080BAA90

    thumb_func_start StartTitleScreen_WithMusic
StartTitleScreen_WithMusic: @ 0x080BAAD4
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080BAAF0 @ =0x08CEEF6C
    bl Proc_StartBlocking
    adds r0, #0x51
    movs r1, #0
    strb r1, [r0]
    movs r0, #0x5a
    movs r2, #0
    bl StartBgmExt
    pop {r0}
    bx r0
    .align 2, 0
.L080BAAF0: .4byte 0x08CEEF6C
    func_end StartTitleScreen_WithMusic

    thumb_func_start StartTitleScreen_FlagFalse
StartTitleScreen_FlagFalse: @ 0x080BAAF4
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080BAB08 @ =0x08CEEF6C
    bl Proc_StartBlocking
    adds r0, #0x51
    movs r1, #0
    strb r1, [r0]
    pop {r0}
    bx r0
    .align 2, 0
.L080BAB08: .4byte 0x08CEEF6C
    func_end StartTitleScreen_FlagFalse

    thumb_func_start StartTitleScreen_FlagTrue
StartTitleScreen_FlagTrue: @ 0x080BAB0C
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080BAB20 @ =0x08CEEF6C
    bl Proc_StartBlocking
    adds r0, #0x51
    movs r1, #1
    strb r1, [r0]
    pop {r0}
    bx r0
    .align 2, 0
.L080BAB20: .4byte 0x08CEEF6C
    func_end StartTitleScreen_FlagTrue

    thumb_func_start func_080BAB24
func_080BAB24: @ 0x080BAB24
    ldr r0, .L080BAB3C @ =0x04000006
    ldrh r0, [r0]
    adds r3, r0, #0
    cmp r3, #0x9f
    bls .L080BAB48
    ldr r0, .L080BAB40 @ =0x0203E668
    ldr r1, .L080BAB44 @ =0x0203E660
    ldr r1, [r1]
    str r1, [r0]
    movs r3, #0
    b .L080BAB4E
    .align 2, 0
.L080BAB3C: .4byte 0x04000006
.L080BAB40: .4byte 0x0203E668
.L080BAB44: .4byte 0x0203E660
.L080BAB48:
    adds r0, r3, #1
    lsls r0, r0, #0x10
    lsrs r3, r0, #0x10
.L080BAB4E:
    movs r0, #1
    ands r0, r3
    cmp r0, #0
    beq .L080BAB78
    ldr r2, .L080BAB70 @ =0x04000010
    ldr r0, .L080BAB74 @ =0x0203E668
    ldr r0, [r0]
    lsls r1, r3, #1
    adds r1, r1, r0
    movs r3, #0xa0
    lsls r3, r3, #1
    adds r0, r1, r3
    ldrh r0, [r0]
    strh r0, [r2]
    adds r2, #2
    ldrh r0, [r1]
    b .L080BABA2
    .align 2, 0
.L080BAB70: .4byte 0x04000010
.L080BAB74: .4byte 0x0203E668
.L080BAB78:
    cmp r3, #0x28
    bne .L080BAB8C
    ldr r1, .L080BABA8 @ =0x04000050
    ldr r0, .L080BABAC @ =0x02000000
    ldrh r0, [r0]
    strh r0, [r1]
    adds r1, #2
    ldr r0, .L080BABB0 @ =0x02000002
    ldrh r0, [r0]
    strh r0, [r1]
.L080BAB8C:
    cmp r3, #0x64
    bne .L080BABA4
    ldr r2, .L080BABA8 @ =0x04000050
    ldr r1, .L080BABB4 @ =0x030028AC
    ldrh r0, [r1]
    strh r0, [r2]
    adds r2, #2
    ldrb r3, [r1, #9]
    lsls r0, r3, #8
    ldrb r1, [r1, #8]
    orrs r0, r1
.L080BABA2:
    strh r0, [r2]
.L080BABA4:
    bx lr
    .align 2, 0
.L080BABA8: .4byte 0x04000050
.L080BABAC: .4byte 0x02000000
.L080BABB0: .4byte 0x02000002
.L080BABB4: .4byte 0x030028AC
    func_end func_080BAB24

    thumb_func_start func_080BABB8
func_080BABB8: @ 0x080BABB8
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    str r0, [sp, #8]
    ldr r7, .L080BAD38 @ =gDispIo
    movs r0, #1
    ldrb r1, [r7, #1]
    orrs r0, r1
    movs r2, #2
    orrs r0, r2
    movs r1, #4
    mov sb, r1
    mov r2, sb
    orrs r0, r2
    movs r1, #8
    mov sl, r1
    mov r2, sl
    orrs r0, r2
    movs r1, #0x10
    mov r8, r1
    mov r2, r8
    orrs r0, r2
    strb r0, [r7, #1]
    ldr r0, .L080BAD3C @ =0x08672570
    ldr r2, .L080BAD40 @ =0x0000084C
    movs r1, #7
    str r1, [sp]
    movs r1, #0xa
    str r1, [sp, #4]
    movs r1, #0x78
    movs r3, #0
    bl StartSpriteAnimProc
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r7, #1]
    ands r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x80
    orrs r0, r1
    strb r0, [r7, #1]
    adds r6, r7, #0
    adds r6, #0x34
    movs r1, #2
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r6]
    ands r0, r2
    movs r5, #3
    rsbs r5, r5, #0
    ands r0, r5
    movs r4, #5
    rsbs r4, r4, #0
    ands r0, r4
    movs r3, #9
    rsbs r3, r3, #0
    ands r0, r3
    movs r2, #0x11
    rsbs r2, r2, #0
    ands r0, r2
    strb r0, [r6]
    adds r6, #3
    movs r0, #1
    ldrb r2, [r6]
    orrs r0, r2
    ands r0, r5
    ands r0, r4
    ands r0, r3
    mov r2, r8
    orrs r0, r2
    adds r3, r7, #0
    adds r3, #0x36
    ldrb r2, [r3]
    ands r1, r2
    movs r2, #2
    orrs r1, r2
    mov r2, sb
    orrs r1, r2
    mov r2, sl
    orrs r1, r2
    mov r2, r8
    orrs r1, r2
    movs r2, #0x20
    orrs r0, r2
    strb r0, [r6]
    orrs r1, r2
    strb r1, [r3]
    adds r2, r7, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r7, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r2, #9
    movs r0, #0x10
    strb r0, [r2]
    adds r0, r7, #0
    adds r0, #0x46
    strb r1, [r0]
    ldr r0, .L080BAD44 @ =0x0000FFE0
    ldrh r2, [r7, #0x3c]
    ands r0, r2
    movs r1, #3
    orrs r0, r1
    ldr r1, .L080BAD48 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0xf8
    lsls r2, r2, #5
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r7, #0x3c]
    ldr r1, .L080BAD4C @ =0x02000000
    ldr r2, .L080BAD50 @ =0x00003F43
    adds r0, r2, #0
    strh r0, [r1]
    ldr r1, .L080BAD54 @ =0x02000002
    movs r2, #0x80
    lsls r2, r2, #5
    adds r0, r2, #0
    strh r0, [r1]
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r7, #0xc]
    ands r0, r2
    strb r0, [r7, #0xc]
    adds r0, r1, #0
    ldrb r2, [r7, #0x10]
    ands r0, r2
    movs r2, #1
    orrs r0, r2
    strb r0, [r7, #0x10]
    ldrb r0, [r7, #0x14]
    ands r1, r0
    movs r2, #2
    orrs r1, r2
    strb r1, [r7, #0x14]
    movs r0, #3
    ldrb r1, [r7, #0x18]
    orrs r0, r1
    strb r0, [r7, #0x18]
    ldr r2, .L080BAD58 @ =0x0000FFCC
    movs r0, #1
    movs r1, #0
    bl SetBgOffset
    ldr r0, .L080BAD5C @ =0x08676E04
    movs r1, #0xc0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BAD60 @ =0x08676E24
    ldr r1, .L080BAD64 @ =0x06005000
    bl Decompress
    ldr r0, .L080BAD68 @ =gBg0Tm
    ldr r1, .L080BAD6C @ =0x086771DC
    ldr r2, .L080BAD70 @ =0x0000C280
    bl TmApplyCompressedTsa
    movs r0, #1
    bl EnableBgSync
    bl InitScanlineEffect
    ldr r0, .L080BAD74 @ =func_080BAB24
    bl SetOnHBlankA
    ldr r0, .L080BAD78 @ =0x08CEF034
    ldr r1, [sp, #8]
    bl Proc_Start
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BAD38: .4byte gDispIo
.L080BAD3C: .4byte 0x08672570
.L080BAD40: .4byte 0x0000084C
.L080BAD44: .4byte 0x0000FFE0
.L080BAD48: .4byte 0x0000E0FF
.L080BAD4C: .4byte 0x02000000
.L080BAD50: .4byte 0x00003F43
.L080BAD54: .4byte 0x02000002
.L080BAD58: .4byte 0x0000FFCC
.L080BAD5C: .4byte 0x08676E04
.L080BAD60: .4byte 0x08676E24
.L080BAD64: .4byte 0x06005000
.L080BAD68: .4byte gBg0Tm
.L080BAD6C: .4byte 0x086771DC
.L080BAD70: .4byte 0x0000C280
.L080BAD74: .4byte func_080BAB24
.L080BAD78: .4byte 0x08CEF034
    func_end func_080BABB8

    thumb_func_start func_080BAD7C
func_080BAD7C: @ 0x080BAD7C
    adds r1, r0, #0
    adds r1, #0x64
    movs r2, #0
    strh r2, [r1]
    adds r0, #0x66
    strh r2, [r0]
    ldr r1, .L080BAD9C @ =0x02000004
    movs r0, #3
    str r0, [r1]
    str r0, [r1, #4]
    str r0, [r1, #8]
    movs r0, #4
    str r0, [r1, #0xc]
    str r2, [r1, #0x10]
    bx lr
    .align 2, 0
.L080BAD9C: .4byte 0x02000004
    func_end func_080BAD7C

    thumb_func_start func_080BADA0
func_080BADA0: @ 0x080BADA0
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r5, r0, #0
    adds r4, r5, #0
    adds r4, #0x66
    ldrh r1, [r4]
    lsls r0, r1, #0x10
    asrs r0, r0, #0x11
    cmp r0, #0x10
    bgt .L080BADF0
    adds r0, r1, #1
    strh r0, [r4]
    lsls r2, r0, #0x10
    asrs r0, r2, #0x10
    cmp r0, #0x10
    bgt .L080BADDC
    asrs r1, r2, #0x13
    rsbs r1, r1, #0
    lsls r1, r1, #0x10
    lsrs r1, r1, #0x10
    asrs r0, r2, #0x12
    movs r3, #0x34
    rsbs r3, r3, #0
    adds r2, r3, #0
    subs r2, r2, r0
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #1
    bl SetBgOffset
.L080BADDC:
    ldr r3, .L080BAE48 @ =0x02000002
    ldrh r4, [r4]
    lsls r1, r4, #0x10
    asrs r2, r1, #0x11
    asrs r1, r1, #0x12
    movs r0, #0x10
    subs r0, r0, r1
    lsls r0, r0, #8
    adds r2, r2, r0
    strh r2, [r3]
.L080BADF0:
    movs r0, #1
    movs r1, #0
    bl GetScanlineBuf
    adds r5, #0x64
    movs r6, #0
    ldrsh r1, [r5, r6]
    ldr r4, .L080BAE4C @ =0x02000004
    movs r7, #4
    ldrsh r2, [r4, r7]
    movs r6, #0
    ldrsh r3, [r4, r6]
    movs r6, #0
    str r6, [sp]
    bl func_08076FC4
    movs r0, #1
    movs r1, #0xa0
    bl GetScanlineBuf
    movs r7, #0
    ldrsh r1, [r5, r7]
    movs r3, #0xc
    ldrsh r2, [r4, r3]
    movs r7, #8
    ldrsh r3, [r4, r7]
    str r6, [sp]
    bl func_08076FC4
    bl SwapScanlineBufs
    ldrh r2, [r4, #0x10]
    movs r0, #0
    movs r1, #0
    bl SetBgOffset
    ldrh r0, [r5]
    adds r0, #1
    strh r0, [r5]
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BAE48: .4byte 0x02000002
.L080BAE4C: .4byte 0x02000004
    func_end func_080BADA0

    thumb_func_start func_080BAE50
func_080BAE50: @ 0x080BAE50
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r0, #0x4c
    ldrb r0, [r0]
    cmp r0, #0
    beq .L080BAEAC
    ldr r3, .L080BAEB8 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    movs r5, #0x45
    movs r0, #0x10
    strb r0, [r5, r3]
    adds r0, r3, #0
    adds r0, #0x46
    strb r1, [r0]
    ldr r0, .L080BAEBC @ =0x0000FFE0
    ldrh r1, [r3, #0x3c]
    ands r0, r1
    ldr r1, .L080BAEC0 @ =0x0000E0FF
    ands r0, r1
    movs r5, #0xf8
    lsls r5, r5, #5
    adds r1, r5, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r2]
    ands r0, r1
    strb r0, [r2]
    adds r1, r3, #0
    adds r1, #0x3d
    movs r0, #0x20
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
.L080BAEAC:
    movs r0, #0
    str r0, [r4, #0x30]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BAEB8: .4byte gDispIo
.L080BAEBC: .4byte 0x0000FFE0
.L080BAEC0: .4byte 0x0000E0FF
    func_end func_080BAE50

    thumb_func_start func_080BAEC4
func_080BAEC4: @ 0x080BAEC4
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r5, r0, #0
    ldr r0, [r5, #0x30]
    adds r0, #1
    str r0, [r5, #0x30]
    ldr r1, [r5, #0x48]
    cmp r1, #0
    beq .L080BAEE0
    adds r0, r5, #0
    bl _call_via_r1
.L080BAEE0:
    ldr r6, [r5, #0x30]
    ldr r7, [r5, #0x34]
    cmp r6, r7
    blt .L080BAEFE
    adds r0, r5, #0
    bl Proc_Break
    ldr r0, [r5, #0x2c]
    ldr r1, [r5, #0x40]
    ldr r2, [r5, #0x44]
    movs r3, #1
    rsbs r3, r3, #0
    bl SetSpriteAnimProcParameters
    b .L080BAFDA
.L080BAEFE:
    subs r4, r7, r6
    ldr r0, [r5, #0x38]
    muls r0, r4, r0
    ldr r1, [r5, #0x40]
    muls r1, r6, r1
    adds r0, r0, r1
    adds r1, r7, #0
    bl __divsi3
    mov sb, r0
    ldr r0, .L080BAF54 @ =0x000001FF
    mov r1, sb
    ands r1, r0
    mov sb, r1
    ldr r0, [r5, #0x3c]
    muls r0, r4, r0
    ldr r1, [r5, #0x44]
    muls r1, r6, r1
    adds r0, r0, r1
    adds r1, r7, #0
    bl __divsi3
    mov r8, r0
    movs r0, #0xff
    mov r1, r8
    ands r1, r0
    mov r8, r1
    lsls r0, r6, #4
    adds r1, r7, #0
    bl __divsi3
    adds r4, r0, #0
    adds r0, r5, #0
    adds r0, #0x4c
    ldrb r0, [r0]
    cmp r0, #1
    beq .L080BAF5E
    cmp r0, #1
    bgt .L080BAF58
    cmp r0, #0
    beq .L080BAFCC
    b .L080BAFDA
    .align 2, 0
.L080BAF54: .4byte 0x000001FF
.L080BAF58:
    cmp r0, #2
    beq .L080BAF8C
    b .L080BAFDA
.L080BAF5E:
    ldr r3, .L080BAF88 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r4, [r0]
    movs r0, #0x10
    subs r0, r0, r4
    adds r2, #9
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x46
    strb r1, [r0]
    b .L080BAFB4
    .align 2, 0
.L080BAF88: .4byte gDispIo
.L080BAF8C:
    ldr r3, .L080BAFC8 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    movs r0, #0x10
    subs r0, r0, r4
    adds r1, r3, #0
    adds r1, #0x44
    movs r2, #0
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x45
    strb r4, [r0]
    adds r0, #1
    strb r2, [r0]
.L080BAFB4:
    ldr r0, [r5, #0x2c]
    movs r2, #0x80
    lsls r2, r2, #3
    add r2, r8
    movs r3, #1
    rsbs r3, r3, #0
    mov r1, sb
    bl SetSpriteAnimProcParameters
    b .L080BAFDA
    .align 2, 0
.L080BAFC8: .4byte gDispIo
.L080BAFCC:
    ldr r0, [r5, #0x2c]
    movs r3, #1
    rsbs r3, r3, #0
    mov r1, sb
    mov r2, r8
    bl SetSpriteAnimProcParameters
.L080BAFDA:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080BAEC4

    thumb_func_start func_080BAFE8
func_080BAFE8: @ 0x080BAFE8
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r6, r2, #0
    mov r8, r3
    ldr r7, [sp, #0x18]
    ldr r1, [sp, #0x20]
    ldr r0, .L080BB024 @ =0x08CEF054
    bl Proc_Start
    str r4, [r0, #0x2c]
    str r5, [r0, #0x38]
    str r6, [r0, #0x3c]
    mov r1, r8
    str r1, [r0, #0x40]
    str r7, [r0, #0x44]
    ldr r1, [sp, #0x1c]
    str r1, [r0, #0x34]
    movs r1, #0
    str r1, [r0, #0x48]
    adds r0, #0x4c
    movs r1, #1
    strb r1, [r0]
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB024: .4byte 0x08CEF054
    func_end func_080BAFE8

    thumb_func_start func_080BB028
func_080BB028: @ 0x080BB028
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r5, r0, #0
    adds r6, r1, #0
    mov r8, r2
    mov sb, r3
    ldr r7, [sp, #0x1c]
    ldr r4, [sp, #0x24]
    ldr r1, [sp, #0x28]
    ldr r0, .L080BB06C @ =0x08CEF054
    bl Proc_Start
    str r5, [r0, #0x2c]
    str r6, [r0, #0x38]
    mov r1, r8
    str r1, [r0, #0x3c]
    mov r1, sb
    str r1, [r0, #0x40]
    str r7, [r0, #0x44]
    str r4, [r0, #0x48]
    ldr r1, [sp, #0x20]
    str r1, [r0, #0x34]
    adds r0, #0x4c
    movs r1, #0
    strb r1, [r0]
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB06C: .4byte 0x08CEF054
    func_end func_080BB028

    thumb_func_start func_080BB070
func_080BB070: @ 0x080BB070
    ldr r0, .L080BB07C @ =0x0200750C
    movs r1, #0xf8
    str r1, [r0]
    movs r1, #4
    str r1, [r0, #4]
    bx lr
    .align 2, 0
.L080BB07C: .4byte 0x0200750C
    func_end func_080BB070

    thumb_func_start func_080BB080
func_080BB080: @ 0x080BB080
    push {r4, r5, lr}
    sub sp, #4
    movs r5, #0
    str r5, [sp]
    ldr r4, .L080BB0C0 @ =0x02007034
    ldr r2, .L080BB0C4 @ =0x010000A0
    mov r0, sp
    adds r1, r4, #0
    bl CpuFastSet
    ldr r0, .L080BB0C8 @ =0x020072B4
    str r4, [r0]
    movs r1, #0xa0
    lsls r1, r1, #1
    adds r4, r4, r1
    str r4, [r0, #4]
    ldr r0, .L080BB0CC @ =0x02007018
    str r5, [r0]
    movs r2, #0xc0
    lsls r2, r2, #2
    str r2, [r0, #4]
    adds r1, #0xc0
    str r1, [r0, #8]
    str r1, [r0, #0xc]
    str r2, [r0, #0x10]
    str r5, [r0, #0x18]
    str r5, [r0, #0x14]
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB0C0: .4byte 0x02007034
.L080BB0C4: .4byte 0x010000A0
.L080BB0C8: .4byte 0x020072B4
.L080BB0CC: .4byte 0x02007018
    func_end func_080BB080

    thumb_func_start func_080BB0D0
func_080BB0D0: @ 0x080BB0D0
    ldr r0, .L080BB0DC @ =0x020072B4
    ldr r2, [r0]
    ldr r1, [r0, #4]
    str r1, [r0]
    str r2, [r0, #4]
    bx lr
    .align 2, 0
.L080BB0DC: .4byte 0x020072B4
    func_end func_080BB0D0

    thumb_func_start func_080BB0E0
func_080BB0E0: @ 0x080BB0E0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x28
    ldr r1, .L080BB19C @ =0x02007018
    ldr r0, [r1, #4]
    str r0, [sp]
    asrs r0, r0, #0x1f
    str r0, [sp, #4]
    ldr r0, [r1]
    str r0, [sp, #8]
    asrs r0, r0, #0x1f
    str r0, [sp, #0xc]
    ldr r0, [r1, #0xc]
    str r0, [sp, #0x10]
    asrs r0, r0, #0x1f
    str r0, [sp, #0x14]
    ldr r0, [r1, #0x10]
    str r0, [sp, #0x18]
    asrs r0, r0, #0x1f
    str r0, [sp, #0x1c]
    ldr r0, [r1, #0x18]
    cmp r0, #0
    bne .L080BB1AC
    movs r0, #1
    mov sb, r0
    ldr r1, .L080BB1A0 @ =0x080C5A48
    mov sl, r1
    ldr r2, .L080BB1A4 @ =0x00000FFF
    mov r8, r2
.L080BB120:
    mov r0, sb
    asrs r1, r0, #0x1f
    ldr r2, [sp]
    ldr r3, [sp, #4]
    bl __muldi3
    ldr r2, [sp, #8]
    ldr r3, [sp, #0xc]
    adds r0, r0, r2
    adcs r1, r3
    lsls r3, r1, #0x18
    lsrs r2, r0, #8
    adds r6, r3, #0
    orrs r6, r2
    asrs r7, r1, #8
    ldr r3, .L080BB1A8 @ =0x020072B4
    ldr r5, [r3]
    add r5, sb
    movs r4, #0xff
    ands r4, r6
    lsls r0, r4, #1
    add r0, sl
    movs r1, #0
    ldrsh r0, [r0, r1]
    add r0, r8
    asrs r1, r0, #0x1f
    ldr r2, [sp, #0x10]
    ldr r3, [sp, #0x14]
    bl __muldi3
    lsls r3, r1, #0xc
    lsrs r2, r0, #0x14
    adds r0, r3, #0
    orrs r0, r2
    strb r0, [r5]
    ldr r2, .L080BB1A8 @ =0x020072B4
    ldr r5, [r2]
    add r5, sb
    adds r5, #0xa0
    adds r4, #0x40
    lsls r4, r4, #1
    add r4, sl
    movs r3, #0
    ldrsh r0, [r4, r3]
    add r0, r8
    asrs r1, r0, #0x1f
    ldr r2, [sp, #0x18]
    ldr r3, [sp, #0x1c]
    bl __muldi3
    lsls r3, r1, #0xc
    lsrs r2, r0, #0x14
    adds r0, r3, #0
    orrs r0, r2
    strb r0, [r5]
    movs r0, #2
    add sb, r0
    mov r1, sb
    cmp r1, #0x9f
    ble .L080BB120
    b .L080BB27E
    .align 2, 0
.L080BB19C: .4byte 0x02007018
.L080BB1A0: .4byte gSinLut
.L080BB1A4: .4byte 0x00000FFF
.L080BB1A8: .4byte 0x020072B4
.L080BB1AC:
    adds r2, r0, #0
    muls r2, r0, r2
    mov sl, r2
    movs r3, #9
    mov sb, r3
.L080BB1B6:
    ldr r1, .L080BB29C @ =0x02007018
    ldr r0, [r1, #0x14]
    mov r2, sb
    subs r0, r0, r2
    adds r3, r0, #0
    muls r3, r0, r3
    adds r0, r3, #0
    mov r1, sl
    subs r0, r1, r0
    lsls r0, r0, #8
    bl __divsi3
    mov r8, r0
    cmp r0, #0
    ble .L080BB274
    mov r0, sb
    asrs r1, r0, #0x1f
    ldr r2, [sp]
    ldr r3, [sp, #4]
    bl __muldi3
    ldr r2, [sp, #8]
    ldr r3, [sp, #0xc]
    adds r0, r0, r2
    adcs r1, r3
    lsls r3, r1, #0x18
    lsrs r2, r0, #8
    adds r6, r3, #0
    orrs r6, r2
    asrs r7, r1, #8
    movs r1, #0xff
    ands r1, r6
    adds r0, r1, #0
    adds r0, #0x40
    lsls r0, r0, #1
    ldr r3, .L080BB2A0 @ =0x080C5A48
    adds r0, r0, r3
    movs r2, #0
    ldrsh r0, [r0, r2]
    ldr r3, .L080BB2A4 @ =0x00000FFF
    adds r0, r0, r3
    adds r6, r0, #0
    asrs r7, r0, #0x1f
    lsls r1, r1, #1
    ldr r0, .L080BB2A0 @ =0x080C5A48
    adds r1, r1, r0
    movs r2, #0
    ldrsh r0, [r1, r2]
    adds r0, r0, r3
    str r0, [sp, #0x20]
    asrs r0, r0, #0x1f
    str r0, [sp, #0x24]
    adds r1, r7, #0
    adds r0, r6, #0
    ldr r2, [sp, #0x10]
    ldr r3, [sp, #0x14]
    bl __muldi3
    mov r4, r8
    asrs r5, r4, #0x1f
    adds r3, r5, #0
    adds r2, r4, #0
    bl __muldi3
    lsls r3, r1, #4
    lsrs r2, r0, #0x1c
    adds r6, r3, #0
    orrs r6, r2
    asrs r7, r1, #0x1c
    ldr r0, [sp, #0x20]
    ldr r1, [sp, #0x24]
    ldr r2, [sp, #0x18]
    ldr r3, [sp, #0x1c]
    bl __muldi3
    adds r3, r5, #0
    adds r2, r4, #0
    bl __muldi3
    lsls r3, r1, #4
    lsrs r2, r0, #0x1c
    orrs r3, r2
    str r3, [sp, #0x20]
    asrs r0, r1, #0x1c
    str r0, [sp, #0x24]
    ldr r1, .L080BB2A8 @ =0x020072B4
    ldr r0, [r1]
    add r0, sb
    strb r6, [r0]
    ldr r0, [r1]
    add r0, sb
    adds r0, #0xa0
    add r3, sp, #0x20
    ldrb r3, [r3]
    strb r3, [r0]
.L080BB274:
    movs r0, #2
    add sb, r0
    mov r1, sb
    cmp r1, #0x7f
    ble .L080BB1B6
.L080BB27E:
    bl func_080BB0D0
    ldr r0, .L080BB29C @ =0x02007018
    ldr r1, [r0]
    ldr r2, [r0, #8]
    adds r1, r1, r2
    str r1, [r0]
    add sp, #0x28
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB29C: .4byte 0x02007018
.L080BB2A0: .4byte gSinLut
.L080BB2A4: .4byte 0x00000FFF
.L080BB2A8: .4byte 0x020072B4
    func_end func_080BB0E0

    thumb_func_start func_080BB2AC
func_080BB2AC: @ 0x080BB2AC
    push {r4, lr}
    sub sp, #4
    ldr r0, .L080BB2FC @ =0x00100010
    str r0, [sp]
    ldr r4, .L080BB300 @ =0x02007300
    ldr r2, .L080BB304 @ =0x01000080
    mov r0, sp
    adds r1, r4, #0
    bl CpuFastSet
    ldr r0, .L080BB308 @ =0x02007500
    str r4, [r0]
    movs r1, #0x80
    lsls r1, r1, #1
    adds r4, r4, r1
    str r4, [r0, #4]
    ldr r0, .L080BB30C @ =0x02007508
    movs r4, #0
    str r4, [r0]
    bl func_080BB080
    ldr r0, .L080BB310 @ =0x0200751C
    movs r1, #0xa0
    str r1, [r0]
    ldr r0, .L080BB314 @ =0x02007520
    str r1, [r0]
    ldr r1, .L080BB318 @ =0x02007018
    str r4, [r1, #0x18]
    movs r0, #0x50
    str r0, [r1, #0x14]
    movs r0, #0x80
    lsls r0, r0, #5
    str r0, [r1, #4]
    movs r0, #0x80
    lsls r0, r0, #3
    str r0, [r1, #8]
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB2FC: .4byte 0x00100010
.L080BB300: .4byte 0x02007300
.L080BB304: .4byte 0x01000080
.L080BB308: .4byte 0x02007500
.L080BB30C: .4byte 0x02007508
.L080BB310: .4byte 0x0200751C
.L080BB314: .4byte 0x02007520
.L080BB318: .4byte 0x02007018
    func_end func_080BB2AC

    thumb_func_start func_080BB31C
func_080BB31C: @ 0x080BB31C
    ldr r0, .L080BB328 @ =0x02007500
    ldr r2, [r0]
    ldr r1, [r0, #4]
    str r1, [r0]
    str r2, [r0, #4]
    bx lr
    .align 2, 0
.L080BB328: .4byte 0x02007500
    func_end func_080BB31C

    thumb_func_start func_080BB32C
func_080BB32C: @ 0x080BB32C
    push {lr}
    ldr r0, .L080BB34C @ =0x02007508
    ldr r0, [r0]
    lsls r0, r0, #3
    asrs r0, r0, #6
    movs r1, #0x80
    lsls r1, r1, #5
    adds r0, r0, r1
    ldr r1, .L080BB350 @ =0x02007500
    ldr r1, [r1]
    strh r0, [r1]
    bl func_080BB31C
    pop {r0}
    bx r0
    .align 2, 0
.L080BB34C: .4byte 0x02007508
.L080BB350: .4byte 0x02007500
    func_end func_080BB32C

    thumb_func_start func_080BB354
func_080BB354: @ 0x080BB354
    push {r4, r5, r6, lr}
    ldr r0, .L080BB4A4 @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r4, r0, #0x10
    cmp r4, #0x9f
    bls .L080BB366
    movs r4, #0
.L080BB366:
    movs r1, #1
    adds r0, r4, #0
    ands r0, r1
    ldr r6, .L080BB4A8 @ =0x03001620
    cmp r0, #0
    beq .L080BB3EC
    ldr r0, [r6]
    ands r0, r1
    cmp r0, #0
    beq .L080BB38E
    ldr r2, .L080BB4AC @ =0x04000010
    ldr r0, .L080BB4B0 @ =0x020072B4
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r1, [r0]
    strh r1, [r2]
    ldr r1, .L080BB4B4 @ =0x04000012
    adds r0, #0xa0
    ldrb r0, [r0]
    strh r0, [r1]
.L080BB38E:
    ldr r5, [r6]
    movs r0, #2
    ands r0, r5
    adds r3, r5, #0
    cmp r0, #0
    beq .L080BB3AE
    ldr r2, .L080BB4B8 @ =0x04000014
    ldr r0, .L080BB4B0 @ =0x020072B4
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r1, [r0]
    strh r1, [r2]
    ldr r1, .L080BB4BC @ =0x04000016
    adds r0, #0xa0
    ldrb r0, [r0]
    strh r0, [r1]
.L080BB3AE:
    movs r0, #4
    ands r3, r0
    cmp r3, #0
    beq .L080BB3D0
    ldr r2, .L080BB4C0 @ =0x04000018
    ldr r0, .L080BB4B0 @ =0x020072B4
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r1, [r0]
    strh r1, [r2]
    adds r2, #2
    adds r0, #0xa0
    ldr r1, .L080BB4C4 @ =gDispIo
    ldrb r0, [r0]
    ldrh r1, [r1, #0x26]
    adds r0, r0, r1
    strh r0, [r2]
.L080BB3D0:
    movs r0, #8
    ands r5, r0
    cmp r5, #0
    beq .L080BB3EC
    ldr r2, .L080BB4C8 @ =0x0400001C
    ldr r0, .L080BB4B0 @ =0x020072B4
    ldr r0, [r0, #4]
    adds r0, r0, r4
    ldrb r1, [r0]
    strh r1, [r2]
    ldr r1, .L080BB4CC @ =0x0400001E
    adds r0, #0xa0
    ldrb r0, [r0]
    strh r0, [r1]
.L080BB3EC:
    ldr r0, [r6]
    movs r1, #0xc0
    lsls r1, r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080BB462
    cmp r4, #0x83
    bne .L080BB410
    ldr r1, .L080BB4D0 @ =0x04000050
    movs r2, #0xf4
    lsls r2, r2, #4
    adds r0, r2, #0
    strh r0, [r1]
    adds r1, #2
    movs r3, #0x80
    lsls r3, r3, #5
    adds r0, r3, #0
    strh r0, [r1]
.L080BB410:
    cmp r4, #0x83
    bls .L080BB444
    cmp r4, #0x93
    bhi .L080BB430
    adds r1, r4, #0
    subs r1, #0x84
    ldr r0, .L080BB4D4 @ =0x020072BC
    ldr r0, [r0]
    muls r1, r0, r1
    asrs r1, r1, #4
    ldr r2, .L080BB4D8 @ =0x04000052
    movs r0, #0x10
    subs r0, r0, r1
    lsls r0, r0, #8
    adds r1, r1, r0
    strh r1, [r2]
.L080BB430:
    cmp r4, #0x94
    bne .L080BB444
    ldr r2, .L080BB4D8 @ =0x04000052
    ldr r0, .L080BB4D4 @ =0x020072BC
    ldr r1, [r0]
    movs r0, #0x10
    subs r0, r0, r1
    lsls r0, r0, #8
    adds r1, r1, r0
    strh r1, [r2]
.L080BB444:
    cmp r4, #0
    bne .L080BB462
    ldr r2, .L080BB4D0 @ =0x04000050
    ldr r1, .L080BB4DC @ =0x030028AC
    ldrh r0, [r1]
    strh r0, [r2]
    adds r2, #2
    ldrb r3, [r1, #9]
    lsls r0, r3, #8
    ldrb r3, [r1, #8]
    orrs r0, r3
    strh r0, [r2]
    adds r2, #2
    ldrb r0, [r1, #0xa]
    strh r0, [r2]
.L080BB462:
    ldr r0, [r6]
    movs r1, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L080BB47A
    ldr r0, .L080BB4BC @ =0x04000016
    movs r1, #1
    ands r1, r4
    lsrs r2, r4, #1
    adds r1, r1, r2
    rsbs r1, r1, #0
    strh r1, [r0]
.L080BB47A:
    ldr r0, [r6]
    movs r1, #0x60
    ands r0, r1
    cmp r0, #0
    beq .L080BB49E
    cmp r4, #0x9f
    bne .L080BB490
    ldr r1, .L080BB4D0 @ =0x04000050
    ldr r2, .L080BB4E0 @ =0x00000441
    adds r0, r2, #0
    strh r0, [r1]
.L080BB490:
    cmp r4, #1
    bne .L080BB49E
    ldr r1, .L080BB4D8 @ =0x04000052
    ldr r0, .L080BB4E4 @ =0x02007500
    ldr r0, [r0, #4]
    ldrh r0, [r0]
    strh r0, [r1]
.L080BB49E:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB4A4: .4byte 0x04000006
.L080BB4A8: .4byte 0x03001620
.L080BB4AC: .4byte 0x04000010
.L080BB4B0: .4byte 0x020072B4
.L080BB4B4: .4byte 0x04000012
.L080BB4B8: .4byte 0x04000014
.L080BB4BC: .4byte 0x04000016
.L080BB4C0: .4byte 0x04000018
.L080BB4C4: .4byte gDispIo
.L080BB4C8: .4byte 0x0400001C
.L080BB4CC: .4byte 0x0400001E
.L080BB4D0: .4byte 0x04000050
.L080BB4D4: .4byte 0x020072BC
.L080BB4D8: .4byte 0x04000052
.L080BB4DC: .4byte 0x030028AC
.L080BB4E0: .4byte 0x00000441
.L080BB4E4: .4byte 0x02007500
    func_end func_080BB354

    thumb_func_start func_080BB4E8
func_080BB4E8: @ 0x080BB4E8
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r0, .L080BB518 @ =0x03001620
    movs r4, #0
    str r4, [r0]
    ldr r0, .L080BB51C @ =0x020072BC
    str r4, [r0]
    bl func_080BB2AC
    bl func_080BB080
    bl func_080BB070
    movs r0, #0
    bl SetOnHBlankA
    ldr r0, .L080BB520 @ =func_080BB354
    bl SetOnHBlankA
    adds r5, #0x4c
    strh r4, [r5]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB518: .4byte 0x03001620
.L080BB51C: .4byte 0x020072BC
.L080BB520: .4byte func_080BB354
    func_end func_080BB4E8

    thumb_func_start func_080BB524
func_080BB524: @ 0x080BB524
    push {lr}
    movs r0, #0
    bl SetOnHBlankA
    pop {r0}
    bx r0
    func_end func_080BB524

    thumb_func_start func_080BB530
func_080BB530: @ 0x080BB530
    push {r4, r5, lr}
    sub sp, #0x28
    adds r4, r0, #0
    ldr r0, .L080BB550 @ =0x03001620
    ldr r1, [r0]
    movs r0, #0xe0
    lsls r0, r0, #4
    ands r1, r0
    cmp r1, #0
    beq .L080BB554
    adds r0, r4, #0
    adds r0, #0x4c
    ldrh r1, [r0]
    adds r1, #1
    b .L080BB558
    .align 2, 0
.L080BB550: .4byte 0x03001620
.L080BB554:
    adds r0, r4, #0
    adds r0, #0x4c
.L080BB558:
    strh r1, [r0]
    adds r5, r0, #0
    ldr r0, .L080BB5A0 @ =0x03001620
    ldr r1, [r0]
    movs r0, #0x80
    lsls r0, r0, #3
    ands r0, r1
    cmp r0, #0
    beq .L080BB5AC
    ldrh r1, [r5]
    movs r0, #0xf
    ands r0, r1
    cmp r0, #0
    bne .L080BB5E8
    ldr r3, .L080BB5A4 @ =0x08CEF084
    lsls r1, r1, #0x10
    asrs r1, r1, #0x14
    adds r0, r1, #0
    movs r2, #0xf
    ands r0, r2
    lsls r0, r0, #2
    adds r0, r0, r3
    ldr r0, [r0]
    ldr r3, .L080BB5A8 @ =0x08CEF0C4
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #2
    adds r1, r1, r3
    ldr r2, [r1]
    str r4, [sp]
    movs r1, #0x70
    movs r3, #0x20
    bl func_080BD424
    b .L080BB5E8
    .align 2, 0
.L080BB5A0: .4byte 0x03001620
.L080BB5A4: .4byte 0x08CEF084
.L080BB5A8: .4byte 0x08CEF0C4
.L080BB5AC:
    movs r0, #0x80
    lsls r0, r0, #2
    ands r1, r0
    cmp r1, #0
    beq .L080BB5E8
    ldrh r1, [r5]
    movs r0, #0x1f
    ands r0, r1
    cmp r0, #0
    bne .L080BB5E8
    ldr r3, .L080BB66C @ =0x08CEF084
    lsls r1, r1, #0x10
    asrs r0, r1, #0x15
    movs r2, #0xf
    ands r0, r2
    lsls r0, r0, #2
    adds r0, r0, r3
    ldr r0, [r0]
    ldr r3, .L080BB670 @ =0x08CEF0C4
    asrs r1, r1, #0x14
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #2
    adds r1, r1, r3
    ldr r2, [r1]
    str r4, [sp]
    movs r1, #0x70
    movs r3, #0x20
    bl func_080BD424
.L080BB5E8:
    ldr r0, .L080BB674 @ =0x03001620
    ldr r0, [r0]
    movs r1, #0x80
    lsls r1, r1, #4
    ands r0, r1
    cmp r0, #0
    beq .L080BB63A
    add r0, sp, #8
    ldr r1, .L080BB678 @ =0x08677304
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldm r1!, {r2, r3}
    stm r0!, {r2, r3}
    ldrh r2, [r5]
    movs r0, #0xf
    ands r0, r2
    cmp r0, #0
    bne .L080BB63A
    ldr r0, .L080BB67C @ =0x086740B4
    lsls r2, r2, #0x10
    asrs r2, r2, #0x14
    movs r3, #7
    adds r1, r2, #0
    ands r1, r3
    lsls r1, r1, #2
    add r1, sp
    adds r1, #8
    ldr r1, [r1]
    movs r3, #0xe6
    lsls r3, r3, #6
    movs r4, #1
    ands r2, r4
    adds r2, #1
    str r2, [sp]
    movs r2, #0xa
    str r2, [sp, #4]
    movs r2, #0x50
    bl StartSpriteAnimProc
.L080BB63A:
    ldr r4, .L080BB674 @ =0x03001620
    ldr r0, [r4]
    movs r1, #0xf
    ands r0, r1
    cmp r0, #0
    beq .L080BB64A
    bl func_080BB0E0
.L080BB64A:
    ldr r1, [r4]
    movs r0, #0xc0
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080BB698
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080BB684
    ldr r1, .L080BB680 @ =0x020072BC
    ldr r0, [r1]
    cmp r0, #0
    ble .L080BB698
    subs r0, #1
    b .L080BB696
    .align 2, 0
.L080BB66C: .4byte 0x08CEF084
.L080BB670: .4byte 0x08CEF0C4
.L080BB674: .4byte 0x03001620
.L080BB678: .4byte 0x08677304
.L080BB67C: .4byte 0x086740B4
.L080BB680: .4byte 0x020072BC
.L080BB684:
    movs r0, #0x80
    ands r1, r0
    cmp r1, #0
    beq .L080BB698
    ldr r1, .L080BB6C0 @ =0x020072BC
    ldr r0, [r1]
    cmp r0, #0xf
    bgt .L080BB698
    adds r0, #1
.L080BB696:
    str r0, [r1]
.L080BB698:
    ldr r3, .L080BB6C4 @ =0x03001620
    ldr r1, [r3]
    movs r0, #0x60
    ands r0, r1
    cmp r0, #0
    beq .L080BB724
    movs r0, #0x40
    ands r0, r1
    cmp r0, #0
    beq .L080BB6EC
    ldr r2, .L080BB6C8 @ =0x02007508
    ldr r0, [r2]
    cmp r0, #0
    bne .L080BB6CC
    movs r0, #0x65
    rsbs r0, r0, #0
    ands r1, r0
    str r1, [r3]
    b .L080BB706
    .align 2, 0
.L080BB6C0: .4byte 0x020072BC
.L080BB6C4: .4byte 0x03001620
.L080BB6C8: .4byte 0x02007508
.L080BB6CC:
    cmp r0, #0
    ble .L080BB706
    subs r0, #1
    str r0, [r2]
    cmp r0, #0
    bne .L080BB706
    ldr r0, .L080BB6E8 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    movs r0, #1
    bl EnableBgSync
    b .L080BB706
    .align 2, 0
.L080BB6E8: .4byte gBg0Tm
.L080BB6EC:
    movs r0, #0x20
    ands r0, r1
    cmp r0, #0
    beq .L080BB706
    movs r0, #4
    orrs r1, r0
    str r1, [r3]
    ldr r1, .L080BB754 @ =0x02007508
    ldr r0, [r1]
    cmp r0, #0x3f
    bgt .L080BB706
    adds r0, #1
    str r0, [r1]
.L080BB706:
    ldr r2, .L080BB758 @ =0x02007018
    ldr r0, .L080BB75C @ =0x0200751C
    ldr r1, .L080BB754 @ =0x02007508
    ldr r0, [r0]
    ldr r1, [r1]
    muls r0, r1, r0
    asrs r0, r0, #6
    str r0, [r2, #0xc]
    ldr r0, .L080BB760 @ =0x02007520
    ldr r0, [r0]
    muls r0, r1, r0
    asrs r0, r0, #6
    str r0, [r2, #0x10]
    bl func_080BB32C
.L080BB724:
    ldr r2, .L080BB764 @ =0x0200750C
    ldr r4, .L080BB768 @ =0x080C5A48
    ldrb r1, [r2]
    adds r0, r1, #0
    adds r0, #0x40
    lsls r0, r0, #1
    adds r0, r0, r4
    movs r3, #0
    ldrsh r0, [r0, r3]
    ldr r3, [r2, #4]
    muls r0, r3, r0
    asrs r0, r0, #4
    str r0, [r2, #8]
    lsls r1, r1, #1
    adds r1, r1, r4
    movs r4, #0
    ldrsh r0, [r1, r4]
    muls r0, r3, r0
    asrs r0, r0, #4
    str r0, [r2, #0xc]
    add sp, #0x28
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB754: .4byte 0x02007508
.L080BB758: .4byte 0x02007018
.L080BB75C: .4byte 0x0200751C
.L080BB760: .4byte 0x02007520
.L080BB764: .4byte 0x0200750C
.L080BB768: .4byte gSinLut
    func_end func_080BB530

    thumb_func_start func_080BB76C
func_080BB76C: @ 0x080BB76C
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r6, r0, #0
    ldr r0, .L080BB7D0 @ =0x03001620
    ldr r0, [r0]
    movs r1, #0xc0
    lsls r1, r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080BB79A
    movs r4, #0
    movs r5, #0xbc
    lsls r5, r5, #5
.L080BB786:
    lsls r1, r4, #6
    str r5, [sp]
    movs r0, #4
    ldr r2, .L080BB7D4 @ =0x00000484
    ldr r3, .L080BB7D8 @ =0x08B90600
    bl PutSpriteExt
    adds r4, #1
    cmp r4, #3
    ble .L080BB786
.L080BB79A:
    adds r0, r6, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080BB7E0
    ldr r4, .L080BB7DC @ =0x08CEF490
    movs r0, #0x90
    lsls r0, r0, #5
    str r0, [sp]
    movs r0, #4
    movs r1, #8
    movs r2, #0x80
    adds r3, r4, #0
    bl PutSpriteExt
    movs r0, #0x92
    lsls r0, r0, #5
    str r0, [sp]
    movs r0, #4
    movs r1, #8
    movs r2, #0x90
    adds r3, r4, #0
    bl PutSpriteExt
    b .L080BB7F2
    .align 2, 0
.L080BB7D0: .4byte 0x03001620
.L080BB7D4: .4byte 0x00000484
.L080BB7D8: .4byte 0x08B90600
.L080BB7DC: .4byte 0x08CEF490
.L080BB7E0:
    ldr r3, .L080BB7FC @ =0x08CEF490
    movs r0, #0x90
    lsls r0, r0, #5
    str r0, [sp]
    movs r0, #4
    movs r1, #8
    movs r2, #0x90
    bl PutSpriteExt
.L080BB7F2:
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB7FC: .4byte 0x08CEF490
    func_end func_080BB76C

    thumb_func_start func_080BB800
func_080BB800: @ 0x080BB800
    push {r4, lr}
    adds r4, r0, #0
    bl func_08002C74
    adds r4, #0x44
    movs r0, #1
    strb r0, [r4]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BB800

    thumb_func_start func_080BB814
func_080BB814: @ 0x080BB814
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    bx lr
    func_end func_080BB814

    thumb_func_start func_080BB81C
func_080BB81C: @ 0x080BB81C
    push {r4, r5, r6, lr}
    sub sp, #0x24
    adds r6, r0, #0
    ldr r1, .L080BB8DC @ =0x08677324
    mov r0, sp
    movs r2, #0x18
    bl memcpy
    mov r0, sp
    bl InitBgs
    movs r0, #1
    bl FadeBgmOut
    movs r4, #0
    str r4, [sp, #0x18]
    add r0, sp, #0x18
    movs r1, #0xc0
    lsls r1, r1, #0x13
    ldr r5, .L080BB8E0 @ =0x01000008
    adds r2, r5, #0
    bl CpuFastSet
    str r4, [sp, #0x1c]
    add r0, sp, #0x1c
    ldr r1, .L080BB8E4 @ =0x06008000
    adds r2, r5, #0
    bl CpuFastSet
    str r4, [sp, #0x20]
    add r0, sp, #0x20
    ldr r1, .L080BB8E8 @ =0x06010000
    adds r2, r5, #0
    bl CpuFastSet
    ldr r5, .L080BB8EC @ =gPal
    movs r4, #0x1f
.L080BB866:
    ldr r0, .L080BB8F0 @ =0x086005C4
    adds r1, r5, #0
    movs r2, #8
    bl CpuFastSet
    adds r5, #0x20
    subs r4, #1
    cmp r4, #0
    bge .L080BB866
    bl EnablePalSync
    ldr r4, .L080BB8F4 @ =gDispIo
    adds r3, r4, #0
    adds r3, #0x3c
    movs r1, #0x3f
    ldrb r0, [r3]
    ands r1, r0
    adds r2, r4, #0
    adds r2, #0x44
    movs r0, #0
    strb r0, [r2]
    adds r2, #1
    strb r0, [r2]
    adds r2, #1
    strb r0, [r2]
    movs r0, #0x20
    orrs r1, r0
    strb r1, [r3]
    adds r1, r4, #0
    adds r1, #0x3d
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r4, #1]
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
    strb r0, [r4, #1]
    movs r0, #2
    bl func_080BA3F4
    bl func_08002CA4
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080BB8F8
    adds r0, r6, #0
    bl func_080BB800
    b .L080BB8FE
    .align 2, 0
.L080BB8DC: .4byte 0x08677324
.L080BB8E0: .4byte 0x01000008
.L080BB8E4: .4byte 0x06008000
.L080BB8E8: .4byte 0x06010000
.L080BB8EC: .4byte gPal
.L080BB8F0: .4byte 0x086005C4
.L080BB8F4: .4byte gDispIo
.L080BB8F8:
    adds r0, r6, #0
    bl func_080BB814
.L080BB8FE:
    adds r0, r6, #0
    bl func_080BC5B8
    ldr r4, .L080BB95C @ =0x085EE004
    ldr r1, .L080BB960 @ =0x06017000
    adds r0, r4, #0
    bl Decompress
    ldr r1, .L080BB964 @ =0x06017400
    adds r0, r4, #0
    bl Decompress
    ldr r1, .L080BB968 @ =0x06017800
    adds r0, r4, #0
    bl Decompress
    ldr r1, .L080BB96C @ =0x06017C00
    adds r0, r4, #0
    bl Decompress
    ldr r0, .L080BB970 @ =0x08616FC4
    ldr r1, .L080BB974 @ =0x08CEF078
    ldr r1, [r1]
    bl Decompress
    ldr r0, .L080BB978 @ =0x086758E0
    ldr r1, .L080BB97C @ =0x08CEF07C
    ldr r1, [r1]
    bl Decompress
    ldr r0, .L080BB980 @ =0x0867453C
    ldr r1, .L080BB984 @ =0x08CEF080
    ldr r1, [r1]
    bl Decompress
    ldr r0, .L080BB988 @ =0x08CEF0E4
    adds r1, r6, #0
    bl Proc_Start
    movs r0, #3
    bl SetNextGameAction
    add sp, #0x24
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BB95C: .4byte 0x085EE004
.L080BB960: .4byte 0x06017000
.L080BB964: .4byte 0x06017400
.L080BB968: .4byte 0x06017800
.L080BB96C: .4byte 0x06017C00
.L080BB970: .4byte 0x08616FC4
.L080BB974: .4byte 0x08CEF078
.L080BB978: .4byte 0x086758E0
.L080BB97C: .4byte 0x08CEF07C
.L080BB980: .4byte 0x0867453C
.L080BB984: .4byte 0x08CEF080
.L080BB988: .4byte 0x08CEF0E4
    func_end func_080BB81C

    thumb_func_start func_080BB98C
func_080BB98C: @ 0x080BB98C
    push {r4, r5, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r1, .L080BBA14 @ =gDispIo
    movs r2, #4
    rsbs r2, r2, #0
    adds r0, r2, #0
    ldrb r3, [r1, #0xc]
    ands r0, r3
    movs r3, #2
    orrs r0, r3
    strb r0, [r1, #0xc]
    adds r0, r2, #0
    ldrb r5, [r1, #0x10]
    ands r0, r5
    orrs r0, r3
    strb r0, [r1, #0x10]
    movs r0, #3
    ldrb r3, [r1, #0x14]
    orrs r0, r3
    strb r0, [r1, #0x14]
    ldrb r5, [r1, #0x18]
    ands r2, r5
    strb r2, [r1, #0x18]
    ldr r0, .L080BBA18 @ =0x085ECDF4
    movs r1, #0xa0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BBA1C @ =0x085ECE14
    ldr r1, .L080BBA20 @ =0x0600C000
    bl Decompress
    ldr r0, .L080BBA24 @ =gBg3Tm
    ldr r1, .L080BBA28 @ =0x085ED0DC
    movs r2, #0xa2
    lsls r2, r2, #8
    bl TmApplyCompressedTsa
    movs r0, #8
    bl EnableBgSync
    movs r0, #0
    str r0, [r4, #0x2c]
    ldr r0, .L080BBA2C @ =0x08CEFA38
    movs r2, #1
    rsbs r2, r2, #0
    str r4, [sp]
    movs r1, #2
    movs r3, #0
    bl func_080BD764
    str r0, [r4, #0x40]
    ldr r0, .L080BBA30 @ =0x08673D38
    movs r1, #0x98
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BBA34 @ =0x08673D58
    ldr r1, .L080BBA38 @ =0x06013000
    bl Decompress
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBA14: .4byte gDispIo
.L080BBA18: .4byte 0x085ECDF4
.L080BBA1C: .4byte 0x085ECE14
.L080BBA20: .4byte 0x0600C000
.L080BBA24: .4byte gBg3Tm
.L080BBA28: .4byte 0x085ED0DC
.L080BBA2C: .4byte 0x08CEFA38
.L080BBA30: .4byte 0x08673D38
.L080BBA34: .4byte 0x08673D58
.L080BBA38: .4byte 0x06013000
    func_end func_080BB98C

    thumb_func_start func_080BBA3C
func_080BBA3C: @ 0x080BBA3C
    push {r4, lr}
    adds r4, r0, #0
    ldr r2, [r4, #0x2c]
    adds r2, #1
    str r2, [r4, #0x2c]
    ldr r0, .L080BBAB4 @ =gDispIo
    mov ip, r0
    mov r3, ip
    adds r3, #0x3c
    movs r0, #0x3f
    ldrb r1, [r3]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r3]
    asrs r2, r2, #1
    movs r0, #0x10
    subs r0, r0, r2
    mov r1, ip
    adds r1, #0x44
    movs r3, #0
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x45
    strb r2, [r0]
    adds r0, #1
    strb r3, [r0]
    ldr r0, .L080BBAB8 @ =0x0000FFE0
    mov r3, ip
    ldrh r3, [r3, #0x3c]
    ands r0, r3
    movs r1, #8
    orrs r0, r1
    ldr r1, .L080BBABC @ =0x0000E0FF
    ands r0, r1
    movs r3, #0x80
    lsls r3, r3, #1
    adds r1, r3, #0
    orrs r0, r1
    mov r1, ip
    strh r0, [r1, #0x3c]
    cmp r2, #0x10
    bne .L080BBAAC
    ldr r0, .L080BBAC0 @ =gBg3Tm
    movs r1, #0
    bl TmFill
    movs r0, #8
    bl EnableBgSync
    adds r0, r4, #0
    bl Proc_Break
    adds r0, r4, #0
    bl func_080BD548
.L080BBAAC:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBAB4: .4byte gDispIo
.L080BBAB8: .4byte 0x0000FFE0
.L080BBABC: .4byte 0x0000E0FF
.L080BBAC0: .4byte gBg3Tm
    func_end func_080BBA3C

    thumb_func_start func_080BBAC4
func_080BBAC4: @ 0x080BBAC4
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080BBB14 @ =0x08600544
    movs r1, #0xe0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BBB18 @ =0x085FF1D4
    ldr r1, .L080BBB1C @ =0x06008000
    bl Decompress
    ldr r0, .L080BBB20 @ =gBg0Tm
    ldr r1, .L080BBB24 @ =0x0860029C
    movs r2, #0xe0
    lsls r2, r2, #8
    bl TmApplyCompressedTsa
    ldr r2, .L080BBB28 @ =gDispIo
    movs r0, #0x3f
    ldrb r1, [r2, #0xd]
    ands r0, r1
    movs r1, #0x20
    orrs r0, r1
    strb r0, [r2, #0xd]
    movs r0, #1
    bl EnableBgSync
    bl func_080BB080
    ldr r2, .L080BBB2C @ =0x03001620
    ldr r0, [r2]
    movs r1, #1
    orrs r0, r1
    str r0, [r2]
    movs r0, #0
    str r0, [r4, #0x2c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBB14: .4byte 0x08600544
.L080BBB18: .4byte 0x085FF1D4
.L080BBB1C: .4byte 0x06008000
.L080BBB20: .4byte gBg0Tm
.L080BBB24: .4byte 0x0860029C
.L080BBB28: .4byte gDispIo
.L080BBB2C: .4byte 0x03001620
    func_end func_080BBAC4

    thumb_func_start func_080BBB30
func_080BBB30: @ 0x080BBB30
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r2, [r4, #0x2c]
    adds r2, #1
    str r2, [r4, #0x2c]
    ldr r0, .L080BBB98 @ =gDispIo
    mov ip, r0
    mov r3, ip
    adds r3, #0x3c
    movs r0, #0x3f
    ldrb r1, [r3]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r3]
    asrs r2, r2, #2
    mov r0, ip
    adds r0, #0x44
    movs r3, #0
    strb r2, [r0]
    movs r0, #0x10
    subs r0, r0, r2
    mov r1, ip
    adds r1, #0x45
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x46
    strb r3, [r0]
    ldr r0, .L080BBB9C @ =0x0000FFE0
    mov r5, ip
    ldrh r5, [r5, #0x3c]
    ands r0, r5
    movs r1, #1
    orrs r0, r1
    ldr r1, .L080BBBA0 @ =0x0000E0FF
    ands r0, r1
    movs r5, #0xf8
    lsls r5, r5, #5
    adds r1, r5, #0
    orrs r0, r1
    mov r1, ip
    strh r0, [r1, #0x3c]
    cmp r2, #0x10
    bne .L080BBB90
    str r3, [r4, #0x2c]
    adds r0, r4, #0
    bl Proc_Break
.L080BBB90:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBB98: .4byte gDispIo
.L080BBB9C: .4byte 0x0000FFE0
.L080BBBA0: .4byte 0x0000E0FF
    func_end func_080BBB30

    thumb_func_start func_080BBBA4
func_080BBBA4: @ 0x080BBBA4
    push {lr}
    ldr r0, .L080BBBB4 @ =0x086005A4
    movs r1, #0
    movs r2, #0x20
    bl ApplyPaletteExt
    pop {r0}
    bx r0
    .align 2, 0
.L080BBBB4: .4byte 0x086005A4
    func_end func_080BBBA4

    thumb_func_start func_080BBBB8
func_080BBBB8: @ 0x080BBBB8
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    movs r0, #0x5c
    movs r1, #0x1e
    movs r2, #0
    bl StartBgmExt
    ldr r6, .L080BBC4C @ =gDispIo
    movs r0, #4
    rsbs r0, r0, #0
    ldrb r1, [r6, #0xc]
    ands r0, r1
    movs r1, #2
    orrs r0, r1
    strb r0, [r6, #0xc]
    movs r0, #3
    ldrb r1, [r6, #0x10]
    orrs r1, r0
    strb r1, [r6, #0x10]
    ldrb r1, [r6, #0x14]
    orrs r1, r0
    strb r1, [r6, #0x14]
    ldrb r2, [r6, #0x18]
    orrs r0, r2
    strb r0, [r6, #0x18]
    ldr r0, .L080BBC50 @ =0x085E9D2C
    movs r1, #0x88
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    movs r0, #4
    bl EnableBgSync
    movs r4, #0
    str r4, [r5, #0x2c]
    adds r0, r5, #0
    adds r0, #0x3c
    strb r4, [r0]
    bl func_080BCAFC
    bl EndAllParallelWorkers
    ldr r0, .L080BBC54 @ =func_080BB76C
    adds r1, r5, #0
    bl StartParallelWorker
    adds r0, r5, #0
    bl func_080BCE20
    adds r1, r6, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    adds r0, r6, #0
    adds r0, #0x44
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    ldr r2, .L080BBC58 @ =0x03001620
    ldr r0, [r2]
    movs r1, #0x80
    orrs r0, r1
    str r0, [r2]
    str r4, [r5, #0x30]
    str r4, [r5, #0x38]
    str r4, [r5, #0x34]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBC4C: .4byte gDispIo
.L080BBC50: .4byte 0x085E9D2C
.L080BBC54: .4byte func_080BB76C
.L080BBC58: .4byte 0x03001620
    func_end func_080BBBB8

    thumb_func_start func_080BBC5C
func_080BBC5C: @ 0x080BBC5C
    push {lr}
    sub sp, #8
    ldr r0, .L080BBC7C @ =0x086740B4
    movs r3, #0xe6
    lsls r3, r3, #6
    movs r1, #0
    str r1, [sp]
    movs r1, #0xa
    str r1, [sp, #4]
    movs r1, #0x78
    movs r2, #0x50
    bl StartSpriteAnimProc
    add sp, #8
    pop {r0}
    bx r0
    .align 2, 0
.L080BBC7C: .4byte 0x086740B4
    func_end func_080BBC5C

    thumb_func_start func_080BBC80
func_080BBC80: @ 0x080BBC80
    push {r4, lr}
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldr r4, .L080BBD08 @ =gBg0Tm
    adds r0, r4, #0
    movs r1, #0
    bl TmFill
    ldr r0, .L080BBD0C @ =0x0867451C
    movs r1, #0xd0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BBD10 @ =0x08CEF080
    ldr r0, [r0]
    ldr r1, .L080BBD14 @ =0x06008000
    movs r2, #0x80
    lsls r2, r2, #4
    bl CpuFastSet
    ldr r1, .L080BBD18 @ =0x086756A0
    movs r2, #0xd0
    lsls r2, r2, #8
    adds r0, r4, #0
    bl TmApplyCompressedTsa
    movs r0, #1
    bl EnableBgSync
    ldr r3, .L080BBD1C @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r2, #9
    movs r0, #0x10
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x46
    strb r1, [r0]
    ldr r0, .L080BBD20 @ =0x0000FFE0
    ldrh r2, [r3, #0x3c]
    ands r0, r2
    movs r1, #1
    orrs r0, r1
    ldr r1, .L080BBD24 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0xf8
    lsls r2, r2, #5
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBD08: .4byte gBg0Tm
.L080BBD0C: .4byte 0x0867451C
.L080BBD10: .4byte 0x08CEF080
.L080BBD14: .4byte 0x06008000
.L080BBD18: .4byte 0x086756A0
.L080BBD1C: .4byte gDispIo
.L080BBD20: .4byte 0x0000FFE0
.L080BBD24: .4byte 0x0000E0FF
    func_end func_080BBC80

    thumb_func_start func_080BBD28
func_080BBD28: @ 0x080BBD28
    push {r4, lr}
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldr r4, .L080BBDB0 @ =gBg0Tm
    adds r0, r4, #0
    movs r1, #0
    bl TmFill
    ldr r0, .L080BBDB4 @ =0x086758C0
    movs r1, #0xd0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BBDB8 @ =0x08CEF07C
    ldr r0, [r0]
    ldr r1, .L080BBDBC @ =0x06008000
    movs r2, #0x80
    lsls r2, r2, #4
    bl CpuFastSet
    ldr r1, .L080BBDC0 @ =0x08676BB8
    movs r2, #0xd0
    lsls r2, r2, #8
    adds r0, r4, #0
    bl TmApplyCompressedTsa
    movs r0, #1
    bl EnableBgSync
    ldr r3, .L080BBDC4 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    adds r2, #9
    movs r0, #0x10
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x46
    strb r1, [r0]
    ldr r0, .L080BBDC8 @ =0x0000FFE0
    ldrh r2, [r3, #0x3c]
    ands r0, r2
    movs r1, #1
    orrs r0, r1
    ldr r1, .L080BBDCC @ =0x0000E0FF
    ands r0, r1
    movs r2, #0xf8
    lsls r2, r2, #5
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBDB0: .4byte gBg0Tm
.L080BBDB4: .4byte 0x086758C0
.L080BBDB8: .4byte 0x08CEF07C
.L080BBDBC: .4byte 0x06008000
.L080BBDC0: .4byte 0x08676BB8
.L080BBDC4: .4byte gDispIo
.L080BBDC8: .4byte 0x0000FFE0
.L080BBDCC: .4byte 0x0000E0FF
    func_end func_080BBD28

    thumb_func_start func_080BBDD0
func_080BBDD0: @ 0x080BBDD0
    push {r4, lr}
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    bl func_080BB2AC
    ldr r4, .L080BBE28 @ =gBg0Tm
    adds r0, r4, #0
    movs r1, #0
    bl TmFill
    ldr r0, .L080BBE2C @ =0x08616D74
    movs r1, #0xd0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BBE30 @ =0x08CEF078
    ldr r0, [r0]
    ldr r1, .L080BBE34 @ =0x06008000
    movs r2, #0x80
    lsls r2, r2, #3
    bl CpuFastSet
    adds r4, #0x80
    ldr r1, .L080BBE38 @ =0x08616D94
    movs r2, #0xd0
    lsls r2, r2, #8
    adds r0, r4, #0
    bl TmApplyCompressedTsa
    ldr r2, .L080BBE3C @ =0x03001620
    ldr r0, [r2]
    movs r1, #0x20
    orrs r0, r1
    str r0, [r2]
    movs r0, #1
    bl EnableBgSync
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBE28: .4byte gBg0Tm
.L080BBE2C: .4byte 0x08616D74
.L080BBE30: .4byte 0x08CEF078
.L080BBE34: .4byte 0x06008000
.L080BBE38: .4byte 0x08616D94
.L080BBE3C: .4byte 0x03001620
    func_end func_080BBDD0

    thumb_func_start func_080BBE40
func_080BBE40: @ 0x080BBE40
    ldr r0, .L080BBE4C @ =0x03001620
    ldr r1, [r0]
    movs r2, #0x40
    orrs r1, r2
    str r1, [r0]
    bx lr
    .align 2, 0
.L080BBE4C: .4byte 0x03001620
    func_end func_080BBE40

    thumb_func_start func_080BBE50
func_080BBE50: @ 0x080BBE50
    push {lr}
    sub sp, #0xc
    movs r3, #1
    rsbs r3, r3, #0
    ldr r1, .L080BBE74 @ =0x086005E4
    ldr r2, .L080BBE78 @ =0x0000FFFF
    str r2, [sp]
    movs r2, #8
    str r2, [sp, #4]
    str r0, [sp, #8]
    adds r0, r3, #0
    movs r2, #0
    movs r3, #0x10
    bl func_080BD1DC
    add sp, #0xc
    pop {r0}
    bx r0
    .align 2, 0
.L080BBE74: .4byte 0x086005E4
.L080BBE78: .4byte 0x0000FFFF
    func_end func_080BBE50

    thumb_func_start func_080BBE7C
func_080BBE7C: @ 0x080BBE7C
    push {r4, lr}
    sub sp, #0xc
    adds r4, r0, #0
    bl func_080BBC5C
    movs r0, #1
    rsbs r0, r0, #0
    ldr r1, .L080BBEA8 @ =0x08600604
    ldr r2, .L080BBEAC @ =0x0000FFFF
    str r2, [sp]
    movs r2, #8
    str r2, [sp, #4]
    str r4, [sp, #8]
    movs r2, #0
    movs r3, #0x10
    bl func_080BD1DC
    add sp, #0xc
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BBEA8: .4byte 0x08600604
.L080BBEAC: .4byte 0x0000FFFF
    func_end func_080BBE7C

    thumb_func_start func_080BBEB0
func_080BBEB0: @ 0x080BBEB0
    push {r4, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r1, [r4, #0x38]
    ldr r2, [r4, #0x30]
    cmp r1, r2
    ble .L080BBED4
    ldr r0, [r4, #0x34]
    adds r0, r2, r0
    str r0, [r4, #0x30]
    cmp r0, r1
    ble .L080BBECA
    str r1, [r4, #0x30]
.L080BBECA:
    ldr r0, [r4, #0x40]
    ldr r1, [r4, #0x30]
    rsbs r1, r1, #0
    bl func_080BD688
.L080BBED4:
    ldr r1, [r4, #0x38]
    ldr r2, [r4, #0x30]
    cmp r1, r2
    bge .L080BBEF2
    ldr r0, [r4, #0x34]
    subs r0, r2, r0
    str r0, [r4, #0x30]
    cmp r0, r1
    bge .L080BBEE8
    str r1, [r4, #0x30]
.L080BBEE8:
    ldr r0, [r4, #0x40]
    ldr r1, [r4, #0x30]
    rsbs r1, r1, #0
    bl func_080BD688
.L080BBEF2:
    ldr r1, [r4, #0x2c]
    ldr r0, .L080BBF20 @ =0x000008A2
    cmp r1, r0
    bne .L080BBEFC
    b .L080BC006
.L080BBEFC:
    cmp r1, r0
    bgt .L080BBF50
    movs r0, #0xaf
    lsls r0, r0, #3
    cmp r1, r0
    beq .L080BBFD8
    cmp r1, r0
    bgt .L080BBF30
    subs r0, #0xb4
    cmp r1, r0
    beq .L080BBFBC
    cmp r1, r0
    bgt .L080BBF24
    movs r0, #0x96
    lsls r0, r0, #1
    cmp r1, r0
    beq .L080BBFB0
    b .L080BC094
    .align 2, 0
.L080BBF20: .4byte 0x000008A2
.L080BBF24:
    ldr r0, .L080BBF2C @ =0x0000053C
    cmp r1, r0
    beq .L080BBFC8
    b .L080BC094
    .align 2, 0
.L080BBF2C: .4byte 0x0000053C
.L080BBF30:
    movs r0, #0xdc
    lsls r0, r0, #3
    cmp r1, r0
    beq .L080BBFFC
    cmp r1, r0
    bgt .L080BBF44
    subs r0, #0xb4
    cmp r1, r0
    beq .L080BBFE4
    b .L080BC094
.L080BBF44:
    ldr r0, .L080BBF4C @ =0x0000080C
    cmp r1, r0
    beq .L080BC006
    b .L080BC094
    .align 2, 0
.L080BBF4C: .4byte 0x0000080C
.L080BBF50:
    ldr r0, .L080BBF74 @ =0x00000B68
    cmp r1, r0
    bne .L080BBF58
    b .L080BC044
.L080BBF58:
    cmp r1, r0
    bgt .L080BBF84
    movs r0, #0xa0
    lsls r0, r0, #4
    cmp r1, r0
    bne .L080BBF66
    b .L080BC07C
.L080BBF66:
    cmp r1, r0
    bgt .L080BBF78
    subs r0, #0xc8
    cmp r1, r0
    beq .L080BC00E
    b .L080BC094
    .align 2, 0
.L080BBF74: .4byte 0x00000B68
.L080BBF78:
    ldr r0, .L080BBF80 @ =0x00000B2C
    cmp r1, r0
    beq .L080BC02C
    b .L080BC094
    .align 2, 0
.L080BBF80: .4byte 0x00000B2C
.L080BBF84:
    ldr r0, .L080BBF98 @ =0x00000C58
    cmp r1, r0
    bne .L080BBF8C
    b .L080BC07C
.L080BBF8C:
    cmp r1, r0
    bgt .L080BBF9C
    subs r0, #0x64
    cmp r1, r0
    beq .L080BC064
    b .L080BC094
    .align 2, 0
.L080BBF98: .4byte 0x00000C58
.L080BBF9C:
    ldr r0, .L080BBFAC @ =0x00000E74
    cmp r1, r0
    beq .L080BC086
    movs r0, #0xfa
    lsls r0, r0, #4
    cmp r1, r0
    beq .L080BC08E
    b .L080BC094
    .align 2, 0
.L080BBFAC: .4byte 0x00000E74
.L080BBFB0:
    movs r0, #0xfa
    lsls r0, r0, #2
    adds r1, r4, #0
    bl func_080BCA6C
    b .L080BC094
.L080BBFBC:
    ldr r0, .L080BBFD0 @ =0x03001620
    ldr r1, [r0]
    movs r2, #0x80
    lsls r2, r2, #2
    orrs r1, r2
    str r1, [r0]
.L080BBFC8:
    movs r0, #1
    rsbs r0, r0, #0
    ldr r1, .L080BBFD4 @ =0x08600584
    b .L080BC06A
    .align 2, 0
.L080BBFD0: .4byte 0x03001620
.L080BBFD4: .4byte 0x08600584
.L080BBFD8:
    movs r0, #0x20
    str r0, [r4, #0x34]
    movs r0, #0x80
    lsls r0, r0, #2
    str r0, [r4, #0x38]
    b .L080BC094
.L080BBFE4:
    ldr r0, .L080BBFF8 @ =0x03001620
    ldr r1, [r0]
    movs r2, #0x80
    lsls r2, r2, #3
    orrs r1, r2
    str r1, [r0]
    bl func_080BBDD0
    b .L080BC094
    .align 2, 0
.L080BBFF8: .4byte 0x03001620
.L080BBFFC:
    movs r0, #0x20
    str r0, [r4, #0x34]
    movs r0, #0
    str r0, [r4, #0x38]
    b .L080BC094
.L080BC006:
    adds r0, r4, #0
    bl func_080BBE50
    b .L080BC094
.L080BC00E:
    adds r0, r4, #0
    bl func_080BBE7C
    ldr r0, .L080BC024 @ =0x03001620
    ldr r1, [r0]
    ldr r2, .L080BC028 @ =0xFFFFF9FF
    ands r1, r2
    str r1, [r0]
    bl func_080BBE40
    b .L080BC094
    .align 2, 0
.L080BC024: .4byte 0x03001620
.L080BC028: .4byte 0xFFFFF9FF
.L080BC02C:
    adds r0, r4, #0
    bl func_080BBE50
    ldr r0, .L080BC040 @ =0x03001620
    ldr r1, [r0]
    movs r2, #0x80
    lsls r2, r2, #4
    orrs r1, r2
    str r1, [r0]
    b .L080BC094
    .align 2, 0
.L080BC040: .4byte 0x03001620
.L080BC044:
    movs r0, #0x10
    str r0, [r4, #0x34]
    movs r0, #0xc0
    lsls r0, r0, #1
    str r0, [r4, #0x38]
    ldr r2, .L080BC05C @ =0x03001620
    ldr r0, [r2]
    ldr r1, .L080BC060 @ =0xFFFFF7FF
    ands r0, r1
    str r0, [r2]
    b .L080BC094
    .align 2, 0
.L080BC05C: .4byte 0x03001620
.L080BC060: .4byte 0xFFFFF7FF
.L080BC064:
    movs r0, #1
    rsbs r0, r0, #0
    ldr r1, .L080BC078 @ =0x08600564
.L080BC06A:
    str r4, [sp]
    movs r2, #0
    movs r3, #1
    bl func_080BD0D4
    b .L080BC094
    .align 2, 0
.L080BC078: .4byte 0x08600564
.L080BC07C:
    movs r0, #0x10
    str r0, [r4, #0x34]
    adds r0, #0xf0
    str r0, [r4, #0x38]
    b .L080BC094
.L080BC086:
    adds r0, r4, #0
    bl func_080BCAE8
    b .L080BC094
.L080BC08E:
    adds r0, r4, #0
    bl Proc_Break
.L080BC094:
    ldr r0, [r4, #0x2c]
    adds r0, #1
    str r0, [r4, #0x2c]
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BBEB0

    thumb_func_start func_080BC0A4
func_080BC0A4: @ 0x080BC0A4
    push {lr}
    movs r1, #0
    str r1, [r0, #0x2c]
    ldr r2, .L080BC0C0 @ =0x03001620
    ldr r0, [r2]
    movs r1, #0x80
    lsls r1, r1, #1
    orrs r0, r1
    str r0, [r2]
    bl ArchiveCurrentPalettes
    pop {r0}
    bx r0
    .align 2, 0
.L080BC0C0: .4byte 0x03001620
    func_end func_080BC0A4

    thumb_func_start func_080BC0C4
func_080BC0C4: @ 0x080BC0C4
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r0, [r5, #0x2c]
    lsls r4, r0, #3
    movs r1, #0x80
    lsls r1, r1, #1
    adds r4, r4, r1
    adds r0, #1
    str r0, [r5, #0x2c]
    adds r0, r4, #0
    adds r1, r4, #0
    adds r2, r4, #0
    movs r3, #1
    bl WriteFadedPaletteFromArchive
    movs r0, #0x80
    lsls r0, r0, #2
    cmp r4, r0
    bne .L080BC0F0
    adds r0, r5, #0
    bl Proc_Break
.L080BC0F0:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080BC0C4

    thumb_func_start func_080BC0F8
func_080BC0F8: @ 0x080BC0F8
    push {lr}
    movs r0, #2
    bl EnableBgSync
    pop {r0}
    bx r0
    func_end func_080BC0F8

    thumb_func_start func_080BC104
func_080BC104: @ 0x080BC104
    push {lr}
    sub sp, #4
    movs r0, #0
    bl SetOnHBlankA
    bl func_080BC5CC
    bl EndFadeInOut
    movs r0, #0
    str r0, [sp]
    ldr r1, .L080BC158 @ =gPal
    ldr r2, .L080BC15C @ =0x01000008
    mov r0, sp
    bl CpuFastSet
    bl EnablePalSync
    ldr r2, .L080BC160 @ =gDispIo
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
    movs r0, #2
    bl func_080BA3F4
    bl EndEachSpriteAnimProc
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L080BC158: .4byte gPal
.L080BC15C: .4byte 0x01000008
.L080BC160: .4byte gDispIo
    func_end func_080BC104

    thumb_func_start func_080BC164
func_080BC164: @ 0x080BC164
    push {r4, r5, r6, r7, lr}
    sub sp, #8
    adds r5, r0, #0
    ldr r7, .L080BC1F8 @ =gDispIo
    adds r1, r7, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    adds r0, r7, #0
    adds r0, #0x44
    movs r4, #0
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    ldr r2, .L080BC1FC @ =0x03001620
    ldr r0, [r2]
    ldr r1, .L080BC200 @ =0xFFFFFE1E
    ands r0, r1
    str r0, [r2]
    str r4, [sp]
    ldr r1, .L080BC204 @ =0x06017000
    ldr r6, .L080BC208 @ =0x01000400
    mov r0, sp
    adds r2, r6, #0
    bl CpuFastSet
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r7, #1]
    ands r0, r1
    movs r1, #3
    rsbs r1, r1, #0
    ands r0, r1
    subs r1, #2
    ands r0, r1
    subs r1, #4
    ands r0, r1
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r7, #1]
    ldr r0, .L080BC20C @ =0x085E9D2C
    movs r1, #0x88
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BC210 @ =0x085EC9A4
    movs r1, #0
    bl func_080BCB1C
    ldr r0, .L080BC214 @ =0x085ECBC0
    movs r1, #0x80
    lsls r1, r1, #4
    bl func_080BCB1C
    str r4, [r5, #0x2c]
    str r4, [sp, #4]
    add r0, sp, #4
    ldr r1, .L080BC218 @ =0x06014000
    adds r2, r6, #0
    bl CpuFastSet
    adds r5, #0x3c
    movs r0, #1
    strb r0, [r5]
    add sp, #8
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC1F8: .4byte gDispIo
.L080BC1FC: .4byte 0x03001620
.L080BC200: .4byte 0xFFFFFE1E
.L080BC204: .4byte 0x06017000
.L080BC208: .4byte 0x01000400
.L080BC20C: .4byte 0x085E9D2C
.L080BC210: .4byte 0x085EC9A4
.L080BC214: .4byte 0x085ECBC0
.L080BC218: .4byte 0x06014000
    func_end func_080BC164

    thumb_func_start func_080BC21C
func_080BC21C: @ 0x080BC21C
    push {r4, r5, lr}
    sub sp, #4
    adds r5, r0, #0
    ldr r4, [r5, #0x2c]
    adds r0, r4, #0
    movs r1, #0x70
    bl __modsi3
    movs r1, #8
    bl __divsi3
    cmp r4, #0x70
    bge .L080BC246
    lsls r3, r0, #6
    str r4, [sp]
    movs r0, #2
    movs r1, #2
    movs r2, #8
    bl func_080BCB34
    b .L080BC25E
.L080BC246:
    lsls r3, r0, #6
    movs r0, #0x80
    lsls r0, r0, #4
    adds r3, r3, r0
    adds r0, r4, #0
    subs r0, #0x70
    str r0, [sp]
    movs r0, #2
    movs r1, #2
    movs r2, #8
    bl func_080BCB34
.L080BC25E:
    movs r0, #0x70
    lsls r0, r0, #1
    ldr r1, [r5, #0x2c]
    cmp r1, r0
    bne .L080BC274
    movs r0, #0
    str r0, [r5, #0x2c]
    adds r0, r5, #0
    bl Proc_Break
    b .L080BC278
.L080BC274:
    adds r0, r1, #1
    str r0, [r5, #0x2c]
.L080BC278:
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080BC21C

    thumb_func_start func_080BC280
func_080BC280: @ 0x080BC280
    push {r4, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r0, [r4, #0x2c]
    cmp r0, #0
    bne .L080BC296
    movs r0, #0x5f
    movs r1, #0
    movs r2, #0
    bl StartBgmExt
.L080BC296:
    ldr r0, [r4, #0x2c]
    cmp r0, #0x1f
    bgt .L080BC2C4
    str r0, [sp]
    movs r0, #0x20
    movs r1, #2
    movs r2, #2
    movs r3, #0
    bl func_080BCBFC
    movs r3, #0x80
    lsls r3, r3, #4
    ldr r0, [r4, #0x2c]
    str r0, [sp]
    movs r0, #0x20
    movs r1, #2
    movs r2, #2
    bl func_080BCBFC
    ldr r0, [r4, #0x2c]
    adds r0, #1
    str r0, [r4, #0x2c]
    b .L080BC2CA
.L080BC2C4:
    adds r0, r4, #0
    bl Proc_Break
.L080BC2CA:
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BC280

    thumb_func_start func_080BC2D4
func_080BC2D4: @ 0x080BC2D4
    bx lr
    func_end func_080BC2D4

    thumb_func_start func_080BC2D8
func_080BC2D8: @ 0x080BC2D8
    push {lr}
    sub sp, #4
    adds r2, r0, #0
    adds r0, #0x39
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080BC300
    ldr r0, [r2, #0x54]
    cmp r0, #1
    bne .L080BC300
    ldr r0, .L080BC308 @ =0x08659C9C
    adds r1, r0, #0
    adds r1, #0x20
    str r2, [sp]
    movs r2, #0xa
    movs r3, #0x10
    bl func_080BD0D4
.L080BC300:
    movs r0, #0
    add sp, #4
    pop {r1}
    bx r1
    .align 2, 0
.L080BC308: .4byte 0x08659C9C
    func_end func_080BC2D8

    thumb_func_start func_080BC30C
func_080BC30C: @ 0x080BC30C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x14
    mov r8, r0
    ldr r7, .L080BC434 @ =gDispIo
    movs r0, #2
    rsbs r0, r0, #0
    ldrb r1, [r7, #1]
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
    strb r0, [r7, #1]
    ldr r0, .L080BC438 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r6, .L080BC43C @ =gBg1Tm
    adds r0, r6, #0
    movs r1, #0
    bl TmFill
    ldr r0, .L080BC440 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080BC444 @ =gBg3Tm
    movs r1, #0
    bl TmFill
    bl EndAllParallelWorkers
    movs r2, #4
    rsbs r2, r2, #0
    adds r0, r2, #0
    ldrb r1, [r7, #0xc]
    ands r0, r1
    strb r0, [r7, #0xc]
    adds r0, r2, #0
    ldrb r1, [r7, #0x10]
    ands r0, r1
    movs r1, #1
    orrs r0, r1
    strb r0, [r7, #0x10]
    movs r0, #3
    ldrb r1, [r7, #0x14]
    orrs r0, r1
    strb r0, [r7, #0x14]
    ldrb r0, [r7, #0x18]
    ands r2, r0
    movs r0, #2
    orrs r2, r0
    strb r2, [r7, #0x18]
    ldr r0, .L080BC448 @ =0x08CF0004
    movs r5, #0
    str r5, [sp]
    movs r1, #0x80
    lsls r1, r1, #7
    str r1, [sp, #4]
    movs r1, #0xa
    str r1, [sp, #8]
    ldr r1, .L080BC44C @ =func_080BC2D8
    str r1, [sp, #0xc]
    mov r1, r8
    str r1, [sp, #0x10]
    movs r1, #0
    movs r2, #0
    movs r3, #0
    bl StartBmBgfx
    ldr r1, .L080BC450 @ =0x03001620
    ldr r0, [r1]
    movs r4, #0x10
    orrs r0, r4
    str r0, [r1]
    ldr r0, .L080BC454 @ =0x086727E0
    movs r1, #0xe0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BC458 @ =0x08672800
    movs r1, #0xc0
    lsls r1, r1, #0x13
    bl Decompress
    ldr r1, .L080BC45C @ =0x08673AD8
    movs r2, #0xe0
    lsls r2, r2, #8
    adds r0, r6, #0
    bl TmApplyCompressedTsa
    ldr r0, .L080BC460 @ =0x085ED1C4
    movs r1, #0xc0
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BC464 @ =0x085ED1E4
    ldr r1, .L080BC468 @ =0x06010000
    bl Decompress
    adds r2, r7, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r0, r7, #0
    adds r0, #0x44
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    adds r0, #1
    strb r5, [r0]
    ldr r0, .L080BC46C @ =0x0000FFE0
    ldrh r2, [r7, #0x3c]
    ands r0, r2
    movs r1, #1
    orrs r0, r1
    ldr r1, .L080BC470 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0x80
    lsls r2, r2, #2
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r7, #0x3c]
    mov r0, r8
    str r5, [r0, #0x2c]
    movs r0, #0xf
    bl EnableBgSync
    add sp, #0x14
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC434: .4byte gDispIo
.L080BC438: .4byte gBg0Tm
.L080BC43C: .4byte gBg1Tm
.L080BC440: .4byte gBg2Tm
.L080BC444: .4byte gBg3Tm
.L080BC448: .4byte 0x08CF0004
.L080BC44C: .4byte func_080BC2D8
.L080BC450: .4byte 0x03001620
.L080BC454: .4byte 0x086727E0
.L080BC458: .4byte 0x08672800
.L080BC45C: .4byte 0x08673AD8
.L080BC460: .4byte 0x085ED1C4
.L080BC464: .4byte 0x085ED1E4
.L080BC468: .4byte 0x06010000
.L080BC46C: .4byte 0x0000FFE0
.L080BC470: .4byte 0x0000E0FF
    func_end func_080BC30C

    thumb_func_start func_080BC474
func_080BC474: @ 0x080BC474
    ldr r2, .L080BC490 @ =gDispIo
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
.L080BC490: .4byte gDispIo
    func_end func_080BC474

    thumb_func_start func_080BC494
func_080BC494: @ 0x080BC494
    push {r4, r5, r6, lr}
    sub sp, #0x20
    adds r5, r0, #0
    mov r0, sp
    ldr r1, .L080BC560 @ =0x0867733C
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldm r1!, {r2, r3}
    stm r0!, {r2, r3}
    ldr r0, [r5, #0x2c]
    movs r1, #0xa
    bl __divsi3
    adds r6, r0, #0
    cmp r6, #0xf
    bgt .L080BC4E0
    ldr r4, .L080BC564 @ =gDispIo
    adds r2, r4, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r2, #8
    movs r3, #0
    movs r1, #0x10
    movs r0, #0x10
    strb r0, [r2]
    subs r1, r1, r6
    adds r0, r4, #0
    adds r0, #0x45
    strb r1, [r0]
    adds r0, #1
    strb r3, [r0]
.L080BC4E0:
    ldr r4, [r5, #0x2c]
    adds r0, r4, #0
    movs r1, #0x10
    bl __modsi3
    cmp r0, #0
    bne .L080BC50A
    adds r0, r4, #0
    movs r1, #0x10
    bl __divsi3
    adds r2, r0, #0
    cmp r2, #7
    bgt .L080BC50A
    lsls r0, r2, #2
    add r0, sp
    ldr r1, [r0]
    adds r0, r2, #0
    adds r2, r5, #0
    bl func_080BCFCC
.L080BC50A:
    ldr r0, [r5, #0x2c]
    cmp r0, #0xa0
    bne .L080BC550
    ldr r0, .L080BC568 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    movs r0, #2
    bl EnableBgSync
    ldr r2, .L080BC564 @ =gDispIo
    adds r1, r2, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r3, [r1]
    ands r0, r3
    strb r0, [r1]
    adds r0, r2, #0
    adds r0, #0x44
    movs r4, #0
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    movs r0, #0
    bl BmBgfxSetLoopEN
    adds r0, r5, #0
    bl Proc_Break
    ldr r0, .L080BC56C @ =gPal
    strh r4, [r0]
    bl EnablePalSync
.L080BC550:
    ldr r0, [r5, #0x2c]
    adds r0, #1
    str r0, [r5, #0x2c]
    add sp, #0x20
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC560: .4byte 0x0867733C
.L080BC564: .4byte gDispIo
.L080BC568: .4byte gBg1Tm
.L080BC56C: .4byte gPal
    func_end func_080BC494

    thumb_func_start func_080BC570
func_080BC570: @ 0x080BC570
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x14]
    adds r0, #0x44
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080BC5AC
    ldr r0, .L080BC5B4 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0xb
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080BC5AC
    movs r0, #2
    bl SetNextGameAction
    bl func_080BC994
    bl func_080BD55C
    adds r0, r4, #0
    bl Proc_Break
    ldr r0, [r4, #0x14]
    movs r1, #0x63
    bl Proc_Goto
.L080BC5AC:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC5B4: .4byte gpKeySt
    func_end func_080BC570

    thumb_func_start func_080BC5B8
func_080BC5B8: @ 0x080BC5B8
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080BC5C8 @ =0x08CEF264
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L080BC5C8: .4byte 0x08CEF264
    func_end func_080BC5B8

    thumb_func_start func_080BC5CC
func_080BC5CC: @ 0x080BC5CC
    push {lr}
    ldr r0, .L080BC5DC @ =0x08CEF264
    bl Proc_Find
    bl Proc_End
    pop {r0}
    bx r0
    .align 2, 0
.L080BC5DC: .4byte 0x08CEF264
    func_end func_080BC5CC

    thumb_func_start func_080BC5E0
func_080BC5E0: @ 0x080BC5E0
    adds r1, r0, #0
    movs r2, #0
    b .L080BC5EA
.L080BC5E6:
    adds r2, #1
    adds r1, #0xc
.L080BC5EA:
    ldr r0, [r1]
    cmp r0, #0
    bne .L080BC5E6
    adds r0, r2, #0
    bx lr
    func_end func_080BC5E0

    thumb_func_start func_080BC5F4
func_080BC5F4: @ 0x080BC5F4
    push {r4, r5, lr}
    sub sp, #4
    adds r5, r0, #0
    ldr r0, .L080BC68C @ =0x085EE02C
    movs r1, #0xf0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    movs r4, #0
    str r4, [sp]
    ldr r1, .L080BC690 @ =0x0600C000
    ldr r2, .L080BC694 @ =0x01001000
    mov r0, sp
    bl CpuFastSet
    ldr r3, .L080BC698 @ =gDispIo
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r3, #0xc]
    ands r0, r2
    strb r0, [r3, #0xc]
    movs r0, #3
    ldrb r2, [r3, #0x10]
    orrs r2, r0
    strb r2, [r3, #0x10]
    ldrb r2, [r3, #0x14]
    orrs r0, r2
    strb r0, [r3, #0x14]
    ldrb r0, [r3, #0x18]
    ands r1, r0
    movs r0, #2
    orrs r1, r0
    strb r1, [r3, #0x18]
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
    movs r0, #0x10
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x45
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    ldr r0, .L080BC69C @ =0x0000FFE0
    ldrh r2, [r3, #0x3c]
    ands r0, r2
    movs r1, #1
    orrs r0, r1
    ldr r1, .L080BC6A0 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0x80
    lsls r2, r2, #4
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    ldr r0, .L080BC6A4 @ =0x08CEF594
    str r0, [r5, #0x3c]
    str r4, [r5, #0x2c]
    movs r1, #1
    str r1, [r5, #0x30]
    bl func_080BC5E0
    str r0, [r5, #0x34]
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC68C: .4byte 0x085EE02C
.L080BC690: .4byte 0x0600C000
.L080BC694: .4byte 0x01001000
.L080BC698: .4byte gDispIo
.L080BC69C: .4byte 0x0000FFE0
.L080BC6A0: .4byte 0x0000E0FF
.L080BC6A4: .4byte 0x08CEF594
    func_end func_080BC5F4

    thumb_func_start func_080BC6A8
func_080BC6A8: @ 0x080BC6A8
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x2c]
    movs r1, #3
    bl __modsi3
    cmp r0, #1
    beq .L080BC6E0
    cmp r0, #1
    bgt .L080BC6C2
    cmp r0, #0
    beq .L080BC6C8
    b .L080BC71C
.L080BC6C2:
    cmp r0, #2
    beq .L080BC6F8
    b .L080BC71C
.L080BC6C8:
    ldr r0, [r4, #0x3c]
    ldr r0, [r0]
    ldr r1, [r4, #0x30]
    lsls r1, r1, #0xd
    ldr r2, .L080BC6DC @ =0x0600C000
    adds r1, r1, r2
    bl Decompress
    b .L080BC71C
    .align 2, 0
.L080BC6DC: .4byte 0x0600C000
.L080BC6E0:
    ldr r0, [r4, #0x3c]
    ldr r0, [r0, #4]
    ldr r1, [r4, #0x30]
    lsls r1, r1, #0xd
    ldr r3, .L080BC6F4 @ =0x0600D000
    adds r1, r1, r3
    bl Decompress
    b .L080BC71C
    .align 2, 0
.L080BC6F4: .4byte 0x0600D000
.L080BC6F8:
    ldr r0, .L080BC780 @ =gBg3Tm
    ldr r1, [r4, #0x3c]
    ldr r1, [r1, #8]
    ldr r2, [r4, #0x30]
    lsls r2, r2, #0x18
    movs r3, #0xf2
    lsls r3, r3, #0x18
    adds r2, r2, r3
    lsrs r2, r2, #0x10
    bl TmApplyCompressedTsa
    ldr r1, [r4, #0x30]
    movs r0, #1
    subs r0, r0, r1
    str r0, [r4, #0x30]
    movs r0, #8
    bl EnableBgSync
.L080BC71C:
    ldr r0, [r4, #0x2c]
    adds r5, r0, #1
    str r5, [r4, #0x2c]
    lsls r0, r5, #4
    ldr r6, [r4, #0x34]
    lsls r1, r6, #1
    adds r1, r1, r6
    bl __divsi3
    adds r7, r0, #0
    ldr r3, .L080BC784 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    movs r0, #0x10
    subs r0, r0, r7
    lsls r2, r0, #1
    cmp r2, #0x10
    ble .L080BC74E
    movs r2, #0x10
.L080BC74E:
    adds r0, r3, #0
    adds r0, #0x44
    movs r1, #0
    strb r2, [r0]
    adds r0, #1
    strb r7, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, r5, #0
    movs r1, #3
    bl __modsi3
    cmp r0, #0
    bne .L080BC788
    adds r0, r5, #0
    movs r1, #3
    bl __divsi3
    ldr r1, [r4, #0x3c]
    adds r1, #0xc
    str r1, [r4, #0x3c]
    cmp r0, r6
    bne .L080BC788
    movs r0, #1
    b .L080BC78A
    .align 2, 0
.L080BC780: .4byte gBg3Tm
.L080BC784: .4byte gDispIo
.L080BC788:
    movs r0, #0
.L080BC78A:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_080BC6A8

    thumb_func_start func_080BC790
func_080BC790: @ 0x080BC790
    push {r4, lr}
    adds r4, r0, #0
    ldr r2, .L080BC7D8 @ =0x02007018
    ldr r0, [r2, #8]
    ldr r1, .L080BC7DC @ =0x000005FF
    cmp r0, r1
    bgt .L080BC7A6
    movs r3, #0x80
    lsls r3, r3, #1
    adds r0, r0, r3
    str r0, [r2, #8]
.L080BC7A6:
    ldr r0, [r2, #0xc]
    cmp r0, r1
    bgt .L080BC7B0
    adds r0, #0x20
    str r0, [r2, #0xc]
.L080BC7B0:
    ldr r1, [r2, #0x10]
    ldr r0, .L080BC7E0 @ =0x000008FF
    cmp r1, r0
    bgt .L080BC7BE
    adds r0, r1, #0
    adds r0, #0x20
    str r0, [r2, #0x10]
.L080BC7BE:
    adds r0, r4, #0
    bl func_080BC6A8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080BC7D0
    adds r0, r4, #0
    bl Proc_Break
.L080BC7D0:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC7D8: .4byte 0x02007018
.L080BC7DC: .4byte 0x000005FF
.L080BC7E0: .4byte 0x000008FF
    func_end func_080BC790

    thumb_func_start func_080BC7E4
func_080BC7E4: @ 0x080BC7E4
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    movs r6, #0
    str r6, [r5, #0x2c]
    ldr r0, .L080BC8A4 @ =0x08CEF630
    str r0, [r5, #0x3c]
    bl func_080BC5E0
    str r0, [r5, #0x34]
    ldr r7, .L080BC8A8 @ =gDispIo
    movs r2, #4
    rsbs r2, r2, #0
    adds r0, r2, #0
    ldrb r1, [r7, #0xc]
    ands r0, r1
    movs r1, #2
    orrs r0, r1
    strb r0, [r7, #0xc]
    movs r0, #3
    ldrb r1, [r7, #0x10]
    orrs r1, r0
    strb r1, [r7, #0x10]
    ldrb r1, [r7, #0x14]
    orrs r0, r1
    strb r0, [r7, #0x14]
    ldrb r0, [r7, #0x18]
    ands r2, r0
    movs r0, #1
    orrs r2, r0
    strb r2, [r7, #0x18]
    ldr r0, .L080BC8AC @ =gBg0Tm
    movs r1, #0
    bl TmFill
    movs r0, #1
    bl EnableBgSync
    ldr r4, .L080BC8B0 @ =0x03001620
    ldr r0, [r4]
    movs r1, #2
    rsbs r1, r1, #0
    ands r0, r1
    str r0, [r4]
    adds r2, r7, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    adds r1, r7, #0
    adds r1, #0x44
    movs r0, #0x10
    strb r0, [r1]
    adds r0, r7, #0
    adds r0, #0x45
    strb r6, [r0]
    adds r0, #1
    strb r6, [r0]
    ldr r0, .L080BC8B4 @ =0x0000FFE0
    ldrh r2, [r7, #0x3c]
    ands r0, r2
    movs r1, #8
    orrs r0, r1
    ldr r1, .L080BC8B8 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0xf8
    lsls r2, r2, #5
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r7, #0x3c]
    ldr r0, [r5, #0x14]
    movs r1, #0
    bl Proc_Goto
    bl func_080BB080
    ldr r1, .L080BC8BC @ =0x02007018
    movs r0, #0xc0
    lsls r0, r0, #2
    str r0, [r1, #8]
    str r0, [r1, #4]
    movs r0, #0xc8
    lsls r0, r0, #1
    str r0, [r1, #0xc]
    movs r0, #0xc8
    lsls r0, r0, #2
    str r0, [r1, #0x10]
    ldr r0, [r4]
    movs r1, #4
    orrs r0, r1
    str r0, [r4]
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC8A4: .4byte 0x08CEF630
.L080BC8A8: .4byte gDispIo
.L080BC8AC: .4byte gBg0Tm
.L080BC8B0: .4byte 0x03001620
.L080BC8B4: .4byte 0x0000FFE0
.L080BC8B8: .4byte 0x0000E0FF
.L080BC8BC: .4byte 0x02007018
    func_end func_080BC7E4

    thumb_func_start func_080BC8C0
func_080BC8C0: @ 0x080BC8C0
    push {r4, lr}
    adds r4, r0, #0
    bl func_080BC6A8
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080BC8EE
    movs r0, #0
    str r0, [r4, #0x2c]
    adds r0, r4, #0
    bl Proc_Break
    ldr r0, .L080BC8F4 @ =gBg3Tm
    movs r1, #0
    bl TmFill
    movs r0, #8
    bl EnableBgSync
    ldr r0, [r4, #0x14]
    movs r1, #1
    bl Proc_Goto
.L080BC8EE:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC8F4: .4byte gBg3Tm
    func_end func_080BC8C0

    thumb_func_start func_080BC8F8
func_080BC8F8: @ 0x080BC8F8
    push {r4, r5, r6, lr}
    adds r1, r0, #0
    ldr r2, [r1, #0x2c]
    movs r0, #0xc8
    lsls r0, r0, #1
    cmp r2, r0
    bne .L080BC90E
    adds r0, r1, #0
    bl Proc_Break
    b .L080BC942
.L080BC90E:
    adds r0, r2, #1
    str r0, [r1, #0x2c]
    cmp r0, #0x8c
    ble .L080BC942
    subs r0, #0x8c
    movs r6, #0x80
    lsls r6, r6, #1
    cmp r0, r6
    bgt .L080BC942
    ldr r5, .L080BC948 @ =0x02007018
    subs r0, r6, r0
    lsls r4, r0, #1
    adds r4, r4, r0
    lsls r4, r4, #3
    adds r4, r4, r0
    lsls r0, r4, #5
    adds r1, r6, #0
    bl __divsi3
    str r0, [r5, #0x10]
    lsls r4, r4, #4
    adds r0, r4, #0
    adds r1, r6, #0
    bl __divsi3
    str r0, [r5, #0xc]
.L080BC942:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC948: .4byte 0x02007018
    func_end func_080BC8F8

    thumb_func_start func_080BC94C
func_080BC94C: @ 0x080BC94C
    ldr r0, .L080BC95C @ =0x03001620
    ldr r1, [r0]
    movs r2, #5
    rsbs r2, r2, #0
    ands r1, r2
    str r1, [r0]
    bx lr
    .align 2, 0
.L080BC95C: .4byte 0x03001620
    func_end func_080BC94C

    thumb_func_start func_080BC960
func_080BC960: @ 0x080BC960
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #8
    bl func_08003F8C
    ldr r0, .L080BC98C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080BC97C
    movs r0, #0x62
    bl m4aSongNumStart
.L080BC97C:
    ldr r0, .L080BC990 @ =0x08CEF284
    adds r1, r4, #0
    bl Proc_Start
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BC98C: .4byte gPlaySt
.L080BC990: .4byte 0x08CEF284
    func_end func_080BC960

    thumb_func_start func_080BC994
func_080BC994: @ 0x080BC994
    push {lr}
    ldr r0, .L080BC9A4 @ =0x08CEF284
    bl Proc_Find
    bl Proc_End
    pop {r0}
    bx r0
    .align 2, 0
.L080BC9A4: .4byte 0x08CEF284
    func_end func_080BC994

    thumb_func_start func_080BC9A8
func_080BC9A8: @ 0x080BC9A8
    push {lr}
    movs r1, #0
    str r1, [r0, #0x2c]
    bl func_080BBD28
    pop {r0}
    bx r0
    func_end func_080BC9A8

    thumb_func_start func_080BC9B8
func_080BC9B8: @ 0x080BC9B8
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r5, [r4, #0x2c]
    adds r3, r5, #1
    str r3, [r4, #0x2c]
    cmp r3, #0x40
    bgt .L080BC9FA
    ldr r0, .L080BCA64 @ =gDispIo
    mov ip, r0
    adds r0, #0x3c
    movs r1, #0x3f
    ldrb r2, [r0]
    ands r1, r2
    movs r2, #0x40
    orrs r1, r2
    strb r1, [r0]
    adds r1, r3, #0
    cmp r1, #0
    bge .L080BC9E2
    adds r1, r5, #0
    adds r1, #8
.L080BC9E2:
    asrs r1, r1, #3
    mov r0, ip
    adds r0, #0x44
    movs r2, #0
    strb r1, [r0]
    mov r1, ip
    adds r1, #0x45
    movs r0, #0x10
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x46
    strb r2, [r0]
.L080BC9FA:
    ldr r1, [r4, #0x2c]
    lsls r1, r1, #0xf
    lsrs r1, r1, #0x10
    movs r0, #0
    movs r2, #0
    bl SetBgOffset
    ldr r1, [r4, #0x2c]
    ldr r0, [r4, #0x30]
    cmp r1, r0
    ble .L080BCA5E
    subs r0, r1, r0
    cmp r0, #0
    bge .L080BCA18
    adds r0, #7
.L080BCA18:
    asrs r0, r0, #3
    movs r3, #8
    subs r3, r3, r0
    ldr r0, .L080BCA64 @ =gDispIo
    mov ip, r0
    mov r2, ip
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    mov r0, ip
    adds r0, #0x44
    movs r1, #0
    strb r3, [r0]
    adds r2, #9
    movs r0, #0x10
    strb r0, [r2]
    mov r0, ip
    adds r0, #0x46
    strb r1, [r0]
    cmp r3, #0
    bne .L080BCA5E
    adds r0, r4, #0
    bl Proc_Break
    ldr r0, .L080BCA68 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    movs r0, #1
    bl EnableBgSync
.L080BCA5E:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BCA64: .4byte gDispIo
.L080BCA68: .4byte gBg0Tm
    func_end func_080BC9B8

    thumb_func_start func_080BCA6C
func_080BCA6C: @ 0x080BCA6C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080BCA80 @ =0x08CEF2D4
    bl Proc_Start
    str r4, [r0, #0x30]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BCA80: .4byte 0x08CEF2D4
    func_end func_080BCA6C

    thumb_func_start func_080BCA84
func_080BCA84: @ 0x080BCA84
    push {lr}
    movs r1, #0
    str r1, [r0, #0x2c]
    bl func_080BBC80
    pop {r0}
    bx r0
    func_end func_080BCA84

    thumb_func_start func_080BCA94
func_080BCA94: @ 0x080BCA94
    push {r4, lr}
    ldr r4, [r0, #0x2c]
    adds r3, r4, #1
    str r3, [r0, #0x2c]
    cmp r3, #0x80
    bgt .L080BCADC
    ldr r0, .L080BCAD8 @ =gDispIo
    mov ip, r0
    adds r0, #0x3c
    movs r1, #0x3f
    ldrb r2, [r0]
    ands r1, r2
    movs r2, #0x40
    orrs r1, r2
    strb r1, [r0]
    adds r1, r3, #0
    cmp r1, #0
    bge .L080BCABC
    adds r1, r4, #0
    adds r1, #8
.L080BCABC:
    asrs r1, r1, #3
    mov r0, ip
    adds r0, #0x44
    movs r2, #0
    strb r1, [r0]
    mov r1, ip
    adds r1, #0x45
    movs r0, #0x10
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x46
    strb r2, [r0]
    b .L080BCAE0
    .align 2, 0
.L080BCAD8: .4byte gDispIo
.L080BCADC:
    bl Proc_Break
.L080BCAE0:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BCA94

    thumb_func_start func_080BCAE8
func_080BCAE8: @ 0x080BCAE8
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080BCAF8 @ =0x08CEF2F4
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L080BCAF8: .4byte 0x08CEF2F4
    func_end func_080BCAE8

    thumb_func_start func_080BCAFC
func_080BCAFC: @ 0x080BCAFC
    push {lr}
    sub sp, #4
    movs r0, #0
    str r0, [sp]
    ldr r1, .L080BCB14 @ =0x06014000
    ldr r2, .L080BCB18 @ =0x01000200
    mov r0, sp
    bl CpuFastSet
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L080BCB14: .4byte 0x06014000
.L080BCB18: .4byte 0x01000200
    func_end func_080BCAFC

    thumb_func_start func_080BCB1C
func_080BCB1C: @ 0x080BCB1C
    push {lr}
    adds r2, r1, #0
    ldr r1, .L080BCB30 @ =0x08CEF074
    ldr r1, [r1]
    adds r1, r1, r2
    bl Decompress
    pop {r0}
    bx r0
    .align 2, 0
.L080BCB30: .4byte 0x08CEF074
    func_end func_080BCB1C

    thumb_func_start func_080BCB34
func_080BCB34: @ 0x080BCB34
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    str r0, [sp]
    str r1, [sp, #4]
    mov sl, r2
    mov ip, r3
    ldr r4, [sp, #0x3c]
    mov r0, sl
    muls r0, r4, r0
    adds r4, r0, #0
    movs r1, #0
    b .L080BCBD8
.L080BCB54:
    movs r3, #0
    ldr r1, [sp, #8]
    adds r1, #1
    str r1, [sp, #0xc]
    ldr r0, [sp]
    cmp r3, r0
    bge .L080BCBD6
    ldr r1, .L080BCBF0 @ =0x08CEF314
    str r1, [sp, #0x14]
    ldr r0, .L080BCBF4 @ =0x08CEF074
    str r0, [sp, #0x18]
.L080BCB6A:
    adds r1, r3, #1
    str r1, [sp, #0x10]
    mov r0, sl
    cmp r0, #0
    ble .L080BCBCE
    movs r1, #0x3f
    mov r8, r1
    lsls r7, r3, #5
    ldr r0, [sp, #8]
    lsls r6, r0, #0xa
    ldr r1, [sp, #0x18]
    mov sb, r1
    mov r5, sl
.L080BCB84:
    mov r0, r8
    ands r4, r0
    mov r1, sb
    ldr r2, [r1]
    add r2, ip
    adds r2, r2, r7
    adds r2, r2, r6
    mov r0, ip
    adds r3, r7, r0
    adds r3, r3, r6
    ldr r1, .L080BCBF8 @ =0x06014000
    adds r3, r3, r1
    adds r0, r4, #0
    mov r1, r8
    ands r0, r1
    lsls r0, r0, #1
    ldr r1, .L080BCBF0 @ =0x08CEF314
    adds r0, r0, r1
    ldrh r1, [r0]
    lsrs r0, r1, #3
    lsls r0, r0, #2
    adds r2, r2, r0
    adds r3, r3, r0
    movs r0, #7
    ands r0, r1
    lsls r0, r0, #2
    movs r1, #0xf
    lsls r1, r0
    ldr r2, [r2]
    ands r2, r1
    ldr r0, [r3]
    orrs r0, r2
    str r0, [r3]
    adds r4, #1
    subs r5, #1
    cmp r5, #0
    bne .L080BCB84
.L080BCBCE:
    ldr r3, [sp, #0x10]
    ldr r0, [sp]
    cmp r3, r0
    blt .L080BCB6A
.L080BCBD6:
    ldr r1, [sp, #0xc]
.L080BCBD8:
    str r1, [sp, #8]
    ldr r0, [sp, #4]
    cmp r1, r0
    blt .L080BCB54
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BCBF0: .4byte 0x08CEF314
.L080BCBF4: .4byte 0x08CEF074
.L080BCBF8: .4byte 0x06014000
    func_end func_080BCB34

    thumb_func_start func_080BCBFC
func_080BCBFC: @ 0x080BCBFC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    str r0, [sp]
    str r1, [sp, #4]
    mov sl, r2
    mov ip, r3
    ldr r4, [sp, #0x3c]
    mov r0, sl
    muls r0, r4, r0
    adds r4, r0, #0
    movs r1, #0
    b .L080BCCA0
.L080BCC1C:
    movs r3, #0
    ldr r1, [sp, #8]
    adds r1, #1
    str r1, [sp, #0xc]
    ldr r0, [sp]
    cmp r3, r0
    bge .L080BCC9E
    ldr r1, .L080BCCB8 @ =0x08CEF314
    str r1, [sp, #0x14]
    ldr r0, .L080BCCBC @ =0x08CEF074
    str r0, [sp, #0x18]
.L080BCC32:
    adds r1, r3, #1
    str r1, [sp, #0x10]
    mov r0, sl
    cmp r0, #0
    ble .L080BCC96
    movs r1, #0x3f
    mov r8, r1
    lsls r7, r3, #5
    ldr r0, [sp, #8]
    lsls r6, r0, #0xa
    ldr r1, [sp, #0x18]
    mov sb, r1
    mov r5, sl
.L080BCC4C:
    mov r0, r8
    ands r4, r0
    mov r1, sb
    ldr r2, [r1]
    add r2, ip
    adds r2, r2, r7
    adds r2, r2, r6
    mov r0, ip
    adds r3, r7, r0
    adds r3, r3, r6
    ldr r1, .L080BCCC0 @ =0x06014000
    adds r3, r3, r1
    adds r0, r4, #0
    mov r1, r8
    ands r0, r1
    lsls r0, r0, #1
    ldr r1, .L080BCCB8 @ =0x08CEF314
    adds r0, r0, r1
    ldrh r1, [r0]
    lsrs r0, r1, #3
    lsls r0, r0, #2
    adds r2, r2, r0
    adds r3, r3, r0
    movs r0, #7
    ands r0, r1
    lsls r0, r0, #2
    movs r1, #0xf
    lsls r1, r0
    ldr r2, [r2]
    bics r2, r1
    ldr r0, [r3]
    ands r0, r2
    str r0, [r3]
    adds r4, #1
    subs r5, #1
    cmp r5, #0
    bne .L080BCC4C
.L080BCC96:
    ldr r3, [sp, #0x10]
    ldr r0, [sp]
    cmp r3, r0
    blt .L080BCC32
.L080BCC9E:
    ldr r1, [sp, #0xc]
.L080BCCA0:
    str r1, [sp, #8]
    ldr r0, [sp, #4]
    cmp r1, r0
    blt .L080BCC1C
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BCCB8: .4byte 0x08CEF314
.L080BCCBC: .4byte 0x08CEF074
.L080BCCC0: .4byte 0x06014000
    func_end func_080BCBFC

    thumb_func_start func_080BCCC4
func_080BCCC4: @ 0x080BCCC4
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r0, .L080BCCE8 @ =0x085E9D2C
    movs r1, #0x88
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BCCEC @ =0x08CEF4BC
    str r0, [r5, #0x2c]
    movs r4, #0
    str r4, [r5, #0x38]
    bl func_080BCAFC
    str r4, [r5, #0x3c]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BCCE8: .4byte 0x085E9D2C
.L080BCCEC: .4byte 0x08CEF4BC
    func_end func_080BCCC4

    thumb_func_start func_080BCCF0
func_080BCCF0: @ 0x080BCCF0
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    adds r5, r0, #0
    movs r0, #8
    mov sb, r0
    ldr r0, [r5, #0x3c]
    cmp r0, #0
    bne .L080BCD2C
    ldr r0, [r5, #0x2c]
    bl func_080BD570
    str r0, [r5, #0x30]
    cmp r0, #0
    bne .L080BCD2C
    ldr r0, [r5, #0x2c]
    ldr r0, [r0, #8]
    cmp r0, #0
    bne .L080BCD24
    adds r0, r5, #0
    movs r1, #0x63
    bl Proc_Goto
    b .L080BCDA4
.L080BCD24:
    adds r0, r5, #0
    bl Proc_Break
    b .L080BCDA4
.L080BCD2C:
    movs r0, #0x80
    lsls r0, r0, #3
    mov r1, sb
    bl __divsi3
    adds r7, r0, #0
    subs r7, #0x10
    ldr r0, [r5, #0x30]
    muls r0, r7, r0
    ldr r6, [r5, #0x3c]
    cmp r6, r0
    bge .L080BCD9E
    adds r0, r6, #0
    adds r1, r7, #0
    bl __modsi3
    adds r4, r0, #0
    movs r0, #0x40
    mov r1, sb
    bl __divsi3
    adds r1, r0, #0
    adds r0, r4, #0
    bl __divsi3
    mov r8, r0
    cmp r4, #0
    bne .L080BCD80
    adds r0, r6, #0
    adds r1, r7, #0
    bl __divsi3
    ldr r1, [r5, #0x2c]
    lsls r2, r0, #2
    adds r1, r1, r2
    ldr r2, [r1]
    lsls r0, r0, #0xb
    ldr r1, [r5, #0x38]
    adds r1, r1, r0
    adds r0, r2, #0
    bl func_080BCB1C
.L080BCD80:
    mov r1, r8
    lsls r0, r1, #6
    ldr r3, [r5, #0x38]
    adds r3, r3, r0
    ldr r0, [r5, #0x3c]
    str r0, [sp]
    movs r0, #2
    movs r1, #2
    mov r2, sb
    bl func_080BCB34
    ldr r0, [r5, #0x3c]
    adds r0, #1
    str r0, [r5, #0x3c]
    b .L080BCDA4
.L080BCD9E:
    adds r0, r5, #0
    bl Proc_Break
.L080BCDA4:
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080BCCF0

    thumb_func_start func_080BCDB4
func_080BCDB4: @ 0x080BCDB4
    push {lr}
    adds r2, r0, #0
    ldr r1, [r2, #0x3c]
    adds r1, #1
    str r1, [r2, #0x3c]
    ldr r0, [r2, #0x2c]
    ldr r0, [r0, #8]
    subs r0, #0x20
    cmp r1, r0
    blt .L080BCDD2
    movs r0, #0
    str r0, [r2, #0x3c]
    adds r0, r2, #0
    bl Proc_Break
.L080BCDD2:
    pop {r0}
    bx r0
    func_end func_080BCDB4

    thumb_func_start func_080BCDD8
func_080BCDD8: @ 0x080BCDD8
    push {r4, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r0, [r4, #0x3c]
    cmp r0, #0x1f
    bgt .L080BCDFC
    ldr r1, [r4, #0x30]
    lsls r1, r1, #1
    ldr r3, [r4, #0x38]
    str r0, [sp]
    movs r0, #0x1e
    movs r2, #2
    bl func_080BCBFC
    ldr r0, [r4, #0x3c]
    adds r0, #1
    str r0, [r4, #0x3c]
    b .L080BCE0C
.L080BCDFC:
    movs r0, #0
    str r0, [r4, #0x3c]
    ldr r0, [r4, #0x2c]
    adds r0, #0xc
    str r0, [r4, #0x2c]
    adds r0, r4, #0
    bl Proc_Break
.L080BCE0C:
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080BCDD8

    thumb_func_start func_080BCE14
func_080BCE14: @ 0x080BCE14
    push {lr}
    bl func_080BCAFC
    pop {r0}
    bx r0
    func_end func_080BCE14

    thumb_func_start func_080BCE20
func_080BCE20: @ 0x080BCE20
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080BCE30 @ =0x08CEF394
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L080BCE30: .4byte 0x08CEF394
    func_end func_080BCE20

    thumb_func_start func_080BCE34
func_080BCE34: @ 0x080BCE34
    movs r1, #0
    strh r1, [r0, #0x2e]
    ldrh r1, [r0, #0x2c]
    lsrs r2, r1, #2
    lsls r2, r2, #0xd
    movs r3, #3
    ands r1, r3
    lsls r1, r1, #8
    adds r2, r2, r1
    strh r2, [r0, #0x30]
    movs r2, #0xff
    lsls r2, r2, #8
    adds r0, #0x32
    movs r1, #3
.L080BCE50:
    strh r2, [r0]
    strh r2, [r0, #8]
    adds r0, #2
    subs r1, #1
    cmp r1, #0
    bge .L080BCE50
    bx lr
    func_end func_080BCE34

    thumb_func_start func_080BCE60
func_080BCE60: @ 0x080BCE60
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    str r0, [sp, #4]
    movs r0, #0x40
    movs r4, #0x80
    ldr r1, [sp, #4]
    ldrh r1, [r1, #0x2e]
    subs r0, r0, r1
    lsls r1, r0, #7
    muls r0, r1, r0
    movs r1, #0x80
    lsls r1, r1, #5
    bl __divsi3
    subs r4, r4, r0
    lsls r0, r4, #9
    movs r1, #0x80
    bl __divsi3
    movs r1, #0x80
    lsls r1, r1, #2
    subs r7, r1, r0
    ldr r0, [sp, #4]
    ldrh r0, [r0, #0x2a]
    adds r2, r0, r4
    movs r4, #0xff
    adds r0, r2, #0
    ands r0, r4
    movs r1, #0x80
    lsls r1, r1, #1
    subs r1, r1, r0
    mov sl, r1
    movs r0, #0xb4
    muls r0, r7, r0
    cmp r0, #0
    bge .L080BCEB4
    ldr r1, .L080BCED0 @ =0x000001FF
    adds r0, r0, r1
.L080BCEB4:
    asrs r3, r0, #9
    movs r0, #0x64
    muls r0, r7, r0
    cmp r0, #0
    bge .L080BCEC2
    ldr r1, .L080BCED0 @ =0x000001FF
    adds r0, r0, r1
.L080BCEC2:
    asrs r6, r0, #9
    cmp r7, #7
    bgt .L080BCED4
    ldr r0, [sp, #4]
    bl Proc_Break
    b .L080BCFB0
    .align 2, 0
.L080BCED0: .4byte 0x000001FF
.L080BCED4:
    ldr r5, .L080BCFC0 @ =0x080C5A48
    adds r1, r2, #0
    subs r1, #0x40
    ands r1, r4
    lsls r0, r1, #1
    adds r0, r0, r5
    movs r2, #0
    ldrsh r0, [r0, r2]
    adds r2, r0, #0
    muls r2, r3, r2
    asrs r2, r2, #0xc
    mov r8, r2
    movs r0, #0x38
    add r8, r0
    ldr r0, .L080BCFC4 @ =0x000001FF
    mov r2, r8
    ands r2, r0
    mov r8, r2
    adds r1, #0x40
    lsls r1, r1, #1
    adds r1, r1, r5
    movs r2, #0
    ldrsh r0, [r1, r2]
    muls r0, r6, r0
    asrs r0, r0, #0xc
    movs r1, #0x10
    mov sb, r1
    mov r2, sb
    subs r2, r2, r0
    ands r2, r4
    mov sb, r2
    mov r0, sl
    ands r4, r0
    adds r6, r4, #0
    adds r6, #0x40
    lsls r6, r6, #1
    adds r6, r6, r5
    movs r1, #0
    ldrsh r0, [r6, r1]
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    mov sl, r0
    mov r2, sl
    lsls r2, r2, #0x10
    asrs r2, r2, #0x10
    mov sl, r2
    lsls r4, r4, #1
    adds r4, r4, r5
    movs r1, #0
    ldrsh r0, [r4, r1]
    rsbs r0, r0, #0
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    adds r5, r0, #0
    lsls r5, r5, #0x10
    asrs r5, r5, #0x10
    movs r2, #0
    ldrsh r0, [r4, r2]
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    movs r1, #0
    ldrsh r0, [r6, r1]
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    ldr r2, [sp, #4]
    ldrh r1, [r2, #0x2c]
    str r0, [sp]
    adds r0, r1, #0
    mov r1, sl
    adds r2, r5, #0
    adds r3, r4, #0
    bl SetObjAffine
    ldr r1, [sp, #4]
    ldrh r1, [r1, #0x2c]
    lsls r0, r1, #9
    add r8, r0
    movs r0, #0xc0
    lsls r0, r0, #2
    add sb, r0
    ldr r3, .L080BCFC8 @ =0x08B905C8
    ldr r2, [sp, #4]
    ldrh r2, [r2, #0x30]
    lsrs r0, r2, #5
    movs r1, #0x80
    lsls r1, r1, #8
    adds r0, r0, r1
    str r0, [sp]
    movs r0, #4
    mov r1, r8
    mov r2, sb
    bl PutSpriteExt
    ldr r1, [sp, #4]
    ldrh r0, [r1, #0x2e]
    adds r0, #1
    strh r0, [r1, #0x2e]
.L080BCFB0:
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BCFC0: .4byte gSinLut
.L080BCFC4: .4byte 0x000001FF
.L080BCFC8: .4byte 0x08B905C8
    func_end func_080BCE60

    thumb_func_start func_080BCFCC
func_080BCFCC: @ 0x080BCFCC
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r1, r2, #0
    ldr r0, .L080BCFE4 @ =0x08CEF3EC
    bl Proc_Start
    strh r4, [r0, #0x2c]
    strh r5, [r0, #0x2a]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BCFE4: .4byte 0x08CEF3EC
    func_end func_080BCFCC

    thumb_func_start func_080BCFE8
func_080BCFE8: @ 0x080BCFE8
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    mov r8, r0
    mov ip, r1
    adds r5, r3, #0
    lsls r2, r2, #5
    ldr r0, .L080BD088 @ =gPal
    adds r7, r2, r0
    movs r0, #0x80
    lsls r0, r0, #1
    subs r6, r0, r5
    movs r0, #0xf8
    lsls r0, r0, #7
    mov sl, r0
    movs r0, #0xf
    mov sb, r0
.L080BD00E:
    mov r0, r8
    ldrh r4, [r0]
    movs r0, #0x1f
    ands r0, r4
    adds r2, r0, #0
    muls r2, r5, r2
    mov r0, ip
    ldrh r3, [r0]
    movs r0, #0x1f
    ands r0, r3
    muls r0, r6, r0
    adds r2, r2, r0
    asrs r2, r2, #8
    movs r0, #0x1f
    ands r2, r0
    movs r0, #0xf8
    lsls r0, r0, #2
    ands r0, r4
    adds r1, r0, #0
    muls r1, r5, r1
    movs r0, #0xf8
    lsls r0, r0, #2
    ands r0, r3
    muls r0, r6, r0
    adds r1, r1, r0
    asrs r1, r1, #8
    movs r0, #0xf8
    lsls r0, r0, #2
    ands r1, r0
    adds r2, r2, r1
    mov r0, sl
    ands r0, r4
    adds r1, r0, #0
    muls r1, r5, r1
    mov r0, sl
    ands r0, r3
    muls r0, r6, r0
    adds r1, r1, r0
    asrs r1, r1, #8
    mov r0, sl
    ands r1, r0
    adds r2, r2, r1
    strh r2, [r7]
    adds r7, #2
    movs r0, #2
    add r8, r0
    add ip, r0
    subs r0, #3
    add sb, r0
    mov r0, sb
    cmp r0, #0
    bge .L080BD00E
    bl EnablePalSync
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD088: .4byte gPal
    func_end func_080BCFE8

    thumb_func_start func_080BD08C
func_080BD08C: @ 0x080BD08C
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x30]
    ldr r1, [r4, #0x2c]
    adds r0, r0, r1
    str r0, [r4, #0x30]
    movs r5, #0x80
    lsls r5, r5, #1
    cmp r0, r5
    ble .L080BD0A2
    str r5, [r4, #0x30]
.L080BD0A2:
    ldr r0, [r4, #0x30]
    cmp r0, #0
    bge .L080BD0AC
    movs r0, #0
    str r0, [r4, #0x30]
.L080BD0AC:
    ldr r0, .L080BD0D0 @ =0x020072E0
    adds r1, r0, #0
    subs r1, #0x20
    ldr r2, [r4, #0x34]
    ldr r3, [r4, #0x30]
    bl func_080BCFE8
    ldr r0, [r4, #0x30]
    cmp r0, r5
    beq .L080BD0C4
    cmp r0, #0
    bne .L080BD0CA
.L080BD0C4:
    adds r0, r4, #0
    bl Proc_Break
.L080BD0CA:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD0D0: .4byte 0x020072E0
    func_end func_080BD08C

    thumb_func_start func_080BD0D4
func_080BD0D4: @ 0x080BD0D4
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #4
    adds r4, r0, #0
    adds r7, r1, #0
    adds r6, r2, #0
    mov r8, r3
    ldr r1, [sp, #0x1c]
    ldr r0, .L080BD108 @ =0x08CEF40C
    bl Proc_Start
    adds r5, r0, #0
    movs r0, #1
    rsbs r0, r0, #0
    cmp r4, r0
    bne .L080BD114
    lsls r0, r6, #5
    ldr r1, .L080BD10C @ =gPal
    adds r0, r0, r1
    ldr r1, .L080BD110 @ =0x020072C0
    movs r2, #8
    bl CpuFastSet
    b .L080BD13A
    .align 2, 0
.L080BD108: .4byte 0x08CEF40C
.L080BD10C: .4byte gPal
.L080BD110: .4byte 0x020072C0
.L080BD114:
    cmp r4, #0
    bne .L080BD130
    str r4, [sp]
    ldr r1, .L080BD128 @ =0x020072C0
    ldr r2, .L080BD12C @ =0x01000008
    mov r0, sp
    bl CpuFastSet
    b .L080BD13A
    .align 2, 0
.L080BD128: .4byte 0x020072C0
.L080BD12C: .4byte 0x01000008
.L080BD130:
    ldr r1, .L080BD160 @ =0x020072C0
    adds r0, r4, #0
    movs r2, #8
    bl CpuFastSet
.L080BD13A:
    ldr r1, .L080BD164 @ =0x020072E0
    adds r0, r7, #0
    movs r2, #8
    bl CpuFastSet
    movs r0, #0
    str r0, [r5, #0x30]
    str r6, [r5, #0x34]
    mov r0, r8
    str r0, [r5, #0x2c]
    bl EnablePalSync
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD160: .4byte 0x020072C0
.L080BD164: .4byte 0x020072E0
    func_end func_080BD0D4

    thumb_func_start func_080BD168
func_080BD168: @ 0x080BD168
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x2c]
    lsls r0, r0, #2
    ldr r1, [r4, #0x30]
    adds r1, r1, r0
    str r1, [r4, #0x30]
    movs r5, #0x80
    lsls r5, r5, #1
    cmp r1, r5
    ble .L080BD180
    str r5, [r4, #0x30]
.L080BD180:
    ldr r0, .L080BD1A0 @ =0x020072E0
    adds r1, r0, #0
    subs r1, #0x20
    ldr r2, [r4, #0x34]
    ldr r3, [r4, #0x30]
    bl func_080BCFE8
    ldr r0, [r4, #0x30]
    cmp r0, r5
    bne .L080BD19A
    adds r0, r4, #0
    bl Proc_Break
.L080BD19A:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD1A0: .4byte 0x020072E0
    func_end func_080BD168

    thumb_func_start func_080BD1A4
func_080BD1A4: @ 0x080BD1A4
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x30]
    ldr r1, [r4, #0x2c]
    subs r0, r0, r1
    str r0, [r4, #0x30]
    cmp r0, #0
    bge .L080BD1B8
    movs r0, #0
    str r0, [r4, #0x30]
.L080BD1B8:
    ldr r0, .L080BD1D8 @ =0x020072E0
    adds r1, r0, #0
    subs r1, #0x20
    ldr r2, [r4, #0x34]
    ldr r3, [r4, #0x30]
    bl func_080BCFE8
    ldr r0, [r4, #0x30]
    cmp r0, #0
    bne .L080BD1D2
    adds r0, r4, #0
    bl Proc_Break
.L080BD1D2:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD1D8: .4byte 0x020072E0
    func_end func_080BD1A4

    thumb_func_start func_080BD1DC
func_080BD1DC: @ 0x080BD1DC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    adds r6, r0, #0
    adds r7, r1, #0
    adds r5, r2, #0
    mov r8, r3
    ldr r0, [sp, #0x2c]
    ldr r4, [sp, #0x30]
    ldr r1, [sp, #0x34]
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    str r0, [sp]
    ldr r0, .L080BD228 @ =0x08CEF424
    bl Proc_Start
    movs r1, #0
    str r1, [r0, #0x30]
    str r5, [r0, #0x34]
    str r4, [r0, #0x2c]
    bl EnablePalSync
    movs r0, #1
    rsbs r0, r0, #0
    cmp r6, r0
    bne .L080BD234
    lsls r0, r5, #5
    ldr r1, .L080BD22C @ =gPal
    adds r0, r0, r1
    ldr r1, .L080BD230 @ =0x020072C0
    movs r2, #8
    bl CpuFastSet
    b .L080BD23E
    .align 2, 0
.L080BD228: .4byte 0x08CEF424
.L080BD22C: .4byte gPal
.L080BD230: .4byte 0x020072C0
.L080BD234:
    ldr r1, .L080BD2C0 @ =0x020072C0
    adds r0, r6, #0
    movs r2, #8
    bl CpuFastSet
.L080BD23E:
    movs r0, #1
    rsbs r0, r0, #0
    cmp r7, r0
    bne .L080BD2DA
    movs r0, #0
    mov ip, r0
    ldr r0, .L080BD2C0 @ =0x020072C0
    movs r1, #0x1f
    mov sl, r1
    mov r6, sl
    mov r5, r8
    ands r6, r5
    lsls r1, r6, #0xa
    str r1, [sp, #4]
    adds r7, r0, #0
    movs r5, #0x20
    adds r5, r5, r7
    mov sb, r5
.L080BD262:
    ldr r0, [sp]
    mov r1, ip
    asrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080BD2C4
    ldrh r2, [r7]
    movs r5, #0x1f
    mov r8, r5
    mov r3, sl
    ands r3, r2
    movs r4, #0xf8
    lsls r4, r4, #2
    adds r0, r4, #0
    ands r0, r2
    lsls r1, r6, #5
    adds r0, r0, r1
    str r0, [sp, #8]
    movs r1, #0xf8
    lsls r1, r1, #7
    adds r0, r1, #0
    ands r0, r2
    ldr r5, [sp, #4]
    adds r2, r0, r5
    adds r3, r3, r6
    cmp r3, #0x1f
    ble .L080BD29C
    movs r3, #0x1f
.L080BD29C:
    mov r0, r8
    ands r3, r0
    ldr r0, [sp, #8]
    cmp r0, r4
    ble .L080BD2A8
    adds r0, r4, #0
.L080BD2A8:
    ands r0, r4
    adds r3, r3, r0
    adds r0, r2, #0
    cmp r0, r1
    ble .L080BD2B4
    adds r0, r1, #0
.L080BD2B4:
    ands r0, r1
    adds r0, r3, r0
    mov r1, sb
    strh r0, [r1]
    b .L080BD2C8
    .align 2, 0
.L080BD2C0: .4byte 0x020072C0
.L080BD2C4:
    ldrh r0, [r7]
    strh r0, [r7, #0x20]
.L080BD2C8:
    adds r7, #2
    movs r5, #2
    add sb, r5
    movs r0, #1
    add ip, r0
    mov r1, ip
    cmp r1, #0xf
    ble .L080BD262
    b .L080BD2F8
.L080BD2DA:
    ldr r4, .L080BD308 @ =0x020072E0
    adds r0, r7, #0
    adds r1, r4, #0
    movs r2, #8
    bl CpuFastSet
    lsls r1, r5, #5
    ldr r0, .L080BD30C @ =gPal
    adds r1, r1, r0
    adds r0, r4, #0
    movs r2, #8
    bl CpuFastSet
    bl EnablePalSync
.L080BD2F8:
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD308: .4byte 0x020072E0
.L080BD30C: .4byte gPal
    func_end func_080BD1DC

    thumb_func_start func_080BD310
func_080BD310: @ 0x080BD310
    push {r4, r5, r6, lr}
    mov r6, r8
    push {r6}
    sub sp, #8
    adds r4, r0, #0
    ldr r6, .L080BD360 @ =0x086740B4
    movs r0, #0x36
    ldrsh r1, [r4, r0]
    movs r0, #0x3e
    ldrsh r2, [r4, r0]
    movs r0, #0xe6
    lsls r0, r0, #6
    mov r8, r0
    movs r0, #5
    str r0, [sp]
    movs r5, #0xa
    str r5, [sp, #4]
    adds r0, r6, #0
    mov r3, r8
    bl StartSpriteAnimProc
    str r0, [r4, #0x2c]
    movs r0, #0x3a
    ldrsh r1, [r4, r0]
    ldr r2, [r4, #0x40]
    asrs r2, r2, #0x10
    movs r0, #6
    str r0, [sp]
    str r5, [sp, #4]
    adds r0, r6, #0
    mov r3, r8
    bl StartSpriteAnimProc
    str r0, [r4, #0x30]
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD360: .4byte 0x086740B4
    func_end func_080BD310

    thumb_func_start func_080BD364
func_080BD364: @ 0x080BD364
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r6, r0, #0
    movs r0, #0
    mov sb, r0
    ldr r1, .L080BD3E0 @ =0x0200750C
    mov sl, r1
.L080BD378:
    mov r3, sb
    lsls r5, r3, #2
    adds r0, r6, #0
    adds r0, #0x2c
    adds r0, r0, r5
    mov r8, r0
    ldr r7, [r0]
    cmp r7, #0
    beq .L080BD3F6
    adds r2, r6, #0
    adds r2, #0x44
    adds r2, r2, r5
    ldr r0, [r2]
    mov r3, sl
    ldr r1, [r3, #8]
    adds r0, r0, r1
    str r0, [r2]
    adds r4, r6, #0
    adds r4, #0x4c
    adds r4, r4, r5
    ldr r0, [r4]
    ldr r1, [r3, #0xc]
    adds r0, r0, r1
    str r0, [r4]
    adds r3, r6, #0
    adds r3, #0x34
    adds r3, r3, r5
    ldr r0, [r3]
    ldr r1, [r2]
    adds r0, r0, r1
    str r0, [r3]
    adds r1, r6, #0
    adds r1, #0x3c
    adds r1, r1, r5
    ldr r2, [r1]
    ldr r0, [r4]
    adds r2, r2, r0
    str r2, [r1]
    movs r0, #2
    ldrsh r1, [r3, r0]
    asrs r2, r2, #0x10
    cmp r1, #0xf0
    bhi .L080BD3D2
    cmp r2, #0
    bge .L080BD3E4
.L080BD3D2:
    adds r0, r7, #0
    bl EndSpriteAnimProc
    movs r0, #0
    mov r1, r8
    str r0, [r1]
    b .L080BD3F6
    .align 2, 0
.L080BD3E0: .4byte 0x0200750C
.L080BD3E4:
    ldr r0, .L080BD420 @ =0x000001FF
    ands r1, r0
    movs r0, #0xff
    ands r2, r0
    adds r0, r7, #0
    movs r3, #0xe6
    lsls r3, r3, #6
    bl SetSpriteAnimProcParameters
.L080BD3F6:
    movs r3, #1
    add sb, r3
    mov r0, sb
    cmp r0, #1
    ble .L080BD378
    ldr r0, [r6, #0x2c]
    cmp r0, #0
    bne .L080BD412
    ldr r0, [r6, #0x30]
    cmp r0, #0
    bne .L080BD412
    adds r0, r6, #0
    bl Proc_Break
.L080BD412:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD420: .4byte 0x000001FF
    func_end func_080BD364

    thumb_func_start func_080BD424
func_080BD424: @ 0x080BD424
    push {r4, r5, r6, lr}
    mov r6, sb
    mov r5, r8
    push {r5, r6}
    adds r4, r0, #0
    adds r6, r1, #0
    adds r5, r2, #0
    mov sb, r3
    ldr r1, [sp, #0x18]
    ldr r0, .L080BD4BC @ =0x08CEF444
    bl Proc_Start
    lsls r1, r4, #0x10
    str r1, [r0, #0x34]
    lsls r6, r6, #0x10
    str r6, [r0, #0x3c]
    adds r4, #0x80
    movs r1, #0xff
    mov r8, r1
    ands r4, r1
    lsls r4, r4, #0x10
    str r4, [r0, #0x38]
    adds r6, #0x20
    str r6, [r0, #0x40]
    ldr r3, .L080BD4C0 @ =0x080C5A48
    adds r2, r5, #0
    ands r2, r1
    adds r1, r2, #0
    adds r1, #0x40
    lsls r1, r1, #1
    adds r1, r1, r3
    movs r4, #0
    ldrsh r1, [r1, r4]
    mov r4, sb
    muls r4, r1, r4
    adds r1, r4, #0
    str r1, [r0, #0x44]
    lsls r2, r2, #1
    adds r2, r2, r3
    movs r4, #0
    ldrsh r1, [r2, r4]
    mov r2, sb
    muls r2, r1, r2
    adds r1, r2, #0
    str r1, [r0, #0x4c]
    adds r5, #4
    mov r4, r8
    ands r5, r4
    adds r1, r5, #0
    adds r1, #0x40
    lsls r1, r1, #1
    adds r1, r1, r3
    movs r2, #0
    ldrsh r1, [r1, r2]
    mov r4, sb
    muls r4, r1, r4
    adds r1, r4, #0
    str r1, [r0, #0x48]
    lsls r5, r5, #1
    adds r5, r5, r3
    movs r2, #0
    ldrsh r1, [r5, r2]
    mov r4, sb
    muls r4, r1, r4
    adds r1, r4, #0
    str r1, [r0, #0x50]
    movs r1, #0
    str r1, [r0, #0x2c]
    str r1, [r0, #0x30]
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD4BC: .4byte 0x08CEF444
.L080BD4C0: .4byte gSinLut
    func_end func_080BD424

    thumb_func_start func_080BD4C4
func_080BD4C4: @ 0x080BD4C4
    push {lr}
    movs r1, #0x74
    str r1, [r0, #0x2c]
    movs r1, #0
    str r1, [r0, #0x30]
    str r1, [r0, #0x38]
    ldr r0, .L080BD4E8 @ =0x085E9AD4
    movs r1, #0xa0
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080BD4EC @ =0x085E9AF4
    ldr r1, .L080BD4F0 @ =0x06010000
    bl Decompress
    pop {r0}
    bx r0
    .align 2, 0
.L080BD4E8: .4byte 0x085E9AD4
.L080BD4EC: .4byte 0x085E9AF4
.L080BD4F0: .4byte 0x06010000
    func_end func_080BD4C4

    thumb_func_start func_080BD4F4
func_080BD4F4: @ 0x080BD4F4
    push {r4, r5, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r0, [r4, #0x38]
    adds r0, #1
    str r0, [r4, #0x38]
    ldr r1, [r4, #0x30]
    adds r5, r1, r0
    str r5, [r4, #0x30]
    cmp r5, #0x4f
    ble .L080BD51A
    adds r0, r4, #0
    bl Proc_Break
    ldr r0, [r4, #0x14]
    movs r1, #2
    bl Proc_Goto
    b .L080BD534
.L080BD51A:
    ldr r1, [r4, #0x2c]
    ldr r3, .L080BD544 @ =0x08B905B0
    ldr r0, [r4, #0x34]
    movs r2, #1
    ands r0, r2
    movs r2, #0x88
    lsls r2, r2, #7
    adds r0, r0, r2
    str r0, [sp]
    movs r0, #4
    adds r2, r5, #0
    bl PutSpriteExt
.L080BD534:
    ldr r0, [r4, #0x34]
    adds r0, #1
    str r0, [r4, #0x34]
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD544: .4byte 0x08B905B0
    func_end func_080BD4F4

    thumb_func_start func_080BD548
func_080BD548: @ 0x080BD548
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080BD558 @ =0x08CEF464
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L080BD558: .4byte 0x08CEF464
    func_end func_080BD548

    thumb_func_start func_080BD55C
func_080BD55C: @ 0x080BD55C
    push {lr}
    ldr r0, .L080BD56C @ =0x08CEF464
    bl Proc_Find
    bl Proc_End
    pop {r0}
    bx r0
    .align 2, 0
.L080BD56C: .4byte 0x08CEF464
    func_end func_080BD55C

    thumb_func_start func_080BD570
func_080BD570: @ 0x080BD570
    movs r2, #0
    adds r1, r0, #0
.L080BD574:
    ldr r0, [r1]
    cmp r0, #0
    beq .L080BD582
    adds r1, #4
    adds r2, #1
    cmp r2, #1
    ble .L080BD574
.L080BD582:
    adds r0, r2, #0
    bx lr
    func_end func_080BD570

    thumb_func_start func_080BD588
func_080BD588: @ 0x080BD588
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r6, r0, #0
    mov sb, r1
    mov r8, r2
    ldr r1, [r1, #4]
    lsls r0, r2, #3
    adds r0, r0, r1
    ldr r1, [r0]
    mov sl, r1
    ldr r7, [r0, #4]
    cmp r2, #0
    blt .L080BD678
    cmp r1, #0
    beq .L080BD5DA
    adds r0, r6, #0
    bl GetBgChrOffset
    adds r4, r0, #0
    mov r2, sb
    ldr r2, [r2]
    ldr r1, [r2, #0x14]
    mov r0, r8
    bl __modsi3
    lsls r0, r0, #0xa
    movs r3, #0xc0
    lsls r3, r3, #0x13
    adds r0, r0, r3
    adds r4, r4, r0
    mov r1, sb
    ldr r1, [r1]
    ldr r0, [r1, #0x10]
    adds r4, r4, r0
    mov r0, sl
    adds r1, r4, #0
    bl Decompress
.L080BD5DA:
    cmp r7, #0
    beq .L080BD638
    ldrb r2, [r7]
    mov sl, r2
    ldrh r3, [r7]
    lsrs r4, r3, #8
    adds r7, #2
    adds r0, r6, #0
    bl GetBgTilemap
    movs r1, #0x1f
    mov r2, r8
    ands r1, r2
    lsls r1, r1, #6
    adds r6, r0, r1
    mov r3, sb
    ldr r5, [r3]
    ldr r1, [r5, #0x14]
    mov r0, r8
    bl __modsi3
    subs r4, r4, r0
    mov r3, sl
    adds r3, #1
    adds r0, r4, #0
    muls r0, r3, r0
    lsls r0, r0, #1
    adds r7, r7, r0
    movs r2, #0
    cmp r2, sl
    bgt .L080BD678
    ldr r0, [r5, #4]
    lsls r4, r0, #0xc
    ldr r0, [r5, #0x10]
    lsls r0, r0, #0xf
    lsrs r1, r0, #0x14
    adds r2, r3, #0
.L080BD624:
    ldrh r3, [r7]
    adds r0, r3, r4
    adds r0, r0, r1
    strh r0, [r6]
    adds r6, #2
    adds r7, #2
    subs r2, #1
    cmp r2, #0
    bne .L080BD624
    b .L080BD678
.L080BD638:
    mov r1, sb
    ldr r0, [r1]
    ldr r1, [r0, #0x14]
    mov r0, r8
    bl __modsi3
    adds r4, r0, #0
    lsls r4, r4, #5
    adds r0, r6, #0
    bl GetBgTilemap
    movs r1, #0x1f
    mov r2, r8
    ands r1, r2
    lsls r1, r1, #6
    adds r6, r0, r1
    mov r3, sb
    ldr r0, [r3]
    ldr r1, [r0, #4]
    ldr r0, [r0, #0x10]
    lsls r0, r0, #0xf
    lsrs r0, r0, #0x14
    lsls r1, r1, #0xc
    adds r4, r4, r1
    adds r0, r4, r0
    movs r2, #0x1f
.L080BD66C:
    strh r0, [r6]
    adds r6, #2
    adds r0, #1
    subs r2, #1
    cmp r2, #0
    bge .L080BD66C
.L080BD678:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080BD588

    thumb_func_start func_080BD688
func_080BD688: @ 0x080BD688
    str r1, [r0, #0x3c]
    bx lr
    func_end func_080BD688

    thumb_func_start func_080BD68C
func_080BD68C: @ 0x080BD68C
    movs r1, #0
    str r1, [r0, #0x3c]
    str r1, [r0, #0x34]
    str r1, [r0, #0x30]
    str r1, [r0, #0x2c]
    bx lr
    func_end func_080BD68C

    thumb_func_start func_080BD698
func_080BD698: @ 0x080BD698
    push {r4, r5, r6, r7, lr}
    sub sp, #0x10
    adds r4, r0, #0
    ldr r2, [r4, #0x38]
    asrs r6, r2, #0xa
    mov r1, sp
    ldr r0, .L080BD760 @ =0x0867735C
    ldm r0!, {r3, r5, r7}
    stm r1!, {r3, r5, r7}
    ldr r0, [r0]
    str r0, [r1]
    ldr r0, [r4, #0x2c]
    cmp r0, #0
    beq .L080BD756
    ldr r0, [r4, #0x3c]
    adds r0, r2, r0
    str r0, [r4, #0x38]
    cmp r0, #0
    bge .L080BD6C8
    movs r0, #0
    str r0, [r4, #0x38]
    adds r0, r4, #0
    bl Proc_Break
.L080BD6C8:
    ldr r1, [r4, #0x38]
    asrs r1, r1, #0xa
    ldr r0, [r4, #0x34]
    subs r0, #0x14
    lsls r0, r0, #3
    cmp r1, r0
    ble .L080BD6DC
    adds r0, r4, #0
    bl Proc_Break
.L080BD6DC:
    ldr r0, [r4, #0x38]
    asrs r5, r0, #0xa
    cmp r6, r5
    beq .L080BD756
    cmp r6, r5
    ble .L080BD70A
    adds r2, r6, #0
    cmp r6, #0
    bge .L080BD6F0
    adds r2, r6, #7
.L080BD6F0:
    asrs r2, r2, #3
    adds r0, r5, #0
    cmp r5, #0
    bge .L080BD6FA
    adds r0, r5, #7
.L080BD6FA:
    asrs r0, r0, #3
    cmp r2, r0
    beq .L080BD70A
    ldr r0, [r4, #0x30]
    ldr r1, [r4, #0x2c]
    subs r2, #1
    bl func_080BD588
.L080BD70A:
    cmp r6, r5
    bge .L080BD73E
    adds r3, r6, #7
    adds r0, r3, #0
    cmp r3, #0
    bge .L080BD71A
    adds r0, r6, #0
    adds r0, #0xe
.L080BD71A:
    asrs r1, r0, #3
    adds r0, r5, #7
    cmp r0, #0
    bge .L080BD724
    adds r0, #7
.L080BD724:
    asrs r0, r0, #3
    cmp r1, r0
    beq .L080BD73E
    ldr r0, [r4, #0x30]
    ldr r1, [r4, #0x2c]
    adds r2, r6, #0
    cmp r2, #0
    bge .L080BD736
    adds r2, r3, #0
.L080BD736:
    asrs r2, r2, #3
    adds r2, #0x14
    bl func_080BD588
.L080BD73E:
    ldr r0, [r4, #0x30]
    lsls r0, r0, #2
    add r0, sp
    ldr r0, [r0]
    bl EnableBgSync
    ldrh r0, [r4, #0x30]
    lsls r2, r5, #0x10
    lsrs r2, r2, #0x10
    movs r1, #0
    bl SetBgOffset
.L080BD756:
    add sp, #0x10
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080BD760: .4byte 0x0867735C
    func_end func_080BD698

    thumb_func_start func_080BD764
func_080BD764: @ 0x080BD764
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #0x10
    adds r6, r0, #0
    mov r8, r1
    mov sb, r2
    adds r4, r3, #0
    ldr r1, [sp, #0x2c]
    mov r2, sp
    ldr r0, .L080BD848 @ =0x0867735C
    ldm r0!, {r3, r5, r7}
    stm r2!, {r3, r5, r7}
    ldr r0, [r0]
    str r0, [r2]
    ldr r0, .L080BD84C @ =0x08CEF750
    bl Proc_Start
    adds r5, r0, #0
    movs r0, #0
    str r0, [r5, #0x34]
    ldr r2, [r6, #4]
    ldr r0, [r2]
    movs r1, #1
    rsbs r1, r1, #0
    cmp r0, r1
    beq .L080BD7AE
    adds r3, r1, #0
    movs r1, #0
.L080BD7A0:
    adds r1, #1
    lsls r0, r1, #3
    adds r0, r0, r2
    ldr r0, [r0]
    cmp r0, r3
    bne .L080BD7A0
    str r1, [r5, #0x34]
.L080BD7AE:
    movs r0, #1
    rsbs r0, r0, #0
    cmp sb, r0
    bne .L080BD7BC
    ldr r0, [r5, #0x34]
    subs r0, #0x14
    mov sb, r0
.L080BD7BC:
    mov r0, sb
    lsls r2, r0, #0xd
    str r2, [r5, #0x38]
    str r6, [r5, #0x2c]
    mov r1, r8
    str r1, [r5, #0x30]
    str r4, [r5, #0x3c]
    lsls r0, r1, #0x10
    lsrs r0, r0, #0x10
    lsls r2, r2, #6
    lsrs r2, r2, #0x10
    movs r1, #0
    bl SetBgOffset
    ldr r0, [r6]
    ldr r4, [r0, #0xc]
    cmp r4, #0
    beq .L080BD7FA
    mov r0, r8
    bl GetBgChrOffset
    adds r1, r0, #0
    ldr r0, [r6]
    ldr r0, [r0, #0x10]
    movs r2, #0xc0
    lsls r2, r2, #0x13
    adds r0, r0, r2
    adds r1, r1, r0
    adds r0, r4, #0
    bl Decompress
.L080BD7FA:
    ldr r1, [r6]
    ldr r0, [r1]
    cmp r0, #0
    beq .L080BD812
    ldr r2, [r1, #8]
    cmp r2, #0
    beq .L080BD812
    ldr r1, [r1, #4]
    lsls r1, r1, #5
    lsls r2, r2, #5
    bl ApplyPaletteExt
.L080BD812:
    movs r4, #1
    rsbs r4, r4, #0
    mov r3, r8
    lsls r7, r3, #2
.L080BD81A:
    mov r0, sb
    adds r2, r0, r4
    mov r0, r8
    adds r1, r6, #0
    bl func_080BD588
    adds r4, #1
    cmp r4, #0x13
    ble .L080BD81A
    mov r1, sp
    adds r0, r1, r7
    ldr r0, [r0]
    bl EnableBgSync
    adds r0, r5, #0
    add sp, #0x10
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .align 2, 0
.L080BD848: .4byte 0x0867735C
.L080BD84C: .4byte 0x08CEF750
    func_end func_080BD764
