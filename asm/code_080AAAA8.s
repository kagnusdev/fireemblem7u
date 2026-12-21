    .include "asm_prelude.inc"

    thumb_func_start func_080AAAA8
func_080AAAA8: @ 0x080AAAA8
    push {r4, r5, r6, r7, lr}
    sub sp, #0x48
    adds r7, r0, #0
    adds r5, r1, #0
    mov r1, sp
    ldr r0, .L080AAB04 @ =0x08418E18
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldr r0, [r0]
    str r0, [r1]
    adds r0, r7, #0
    bl GetChapterInfo
    adds r1, r0, #0
    movs r2, #0
    ldr r0, .L080AAB08 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #3
    bne .L080AAAD8
    movs r2, #1
.L080AAAD8:
    adds r0, r1, #0
    adds r0, #0x84
    adds r0, r0, r2
    ldrb r0, [r0]
    lsrs r4, r0, #1
    cmp r7, #0x2f
    bgt .L080AAB14
    cmp r7, #0x2e
    blt .L080AAB14
    ldr r0, .L080AAB0C @ =0x00001186
    add r4, sp, #0x28
    adds r1, r4, #0
    bl DecodeMsgInBuffer
    adds r1, r5, #0
    bl AppendString
    adds r5, r0, #0
    ldr r0, .L080AAB10 @ =0x0000118B
    adds r1, r4, #0
    b .L080AABAA
    .align 2, 0
.L080AAB04: .4byte 0x08418E18
.L080AAB08: .4byte gPlaySt
.L080AAB0C: .4byte 0x00001186
.L080AAB10: .4byte 0x0000118B
.L080AAB14:
    ldr r0, .L080AABC0 @ =0x00001185
    add r6, sp, #0x28
    adds r1, r6, #0
    bl DecodeMsgInBuffer
    adds r1, r5, #0
    bl AppendString
    adds r5, r0, #0
    cmp r4, #9
    ble .L080AAB46
    adds r0, r4, #0
    movs r1, #0xa
    bl __divsi3
    lsls r0, r0, #2
    add r0, sp
    ldr r0, [r0]
    adds r1, r6, #0
    bl DecodeMsgInBuffer
    adds r1, r5, #0
    bl AppendString
    adds r5, r0, #0
.L080AAB46:
    adds r0, r4, #0
    movs r1, #0xa
    bl __modsi3
    lsls r0, r0, #2
    add r0, sp
    ldr r0, [r0]
    adds r1, r6, #0
    bl DecodeMsgInBuffer
    adds r1, r5, #0
    bl AppendString
    adds r5, r0, #0
    adds r0, r7, #0
    bl GetChapterInfo
    adds r1, r0, #0
    movs r2, #0
    ldr r0, .L080AABC4 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #3
    bne .L080AAB76
    movs r2, #1
.L080AAB76:
    adds r1, #0x84
    adds r1, r1, r2
    movs r0, #1
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L080AAB94
    ldr r0, .L080AABC8 @ =0x00001188
    adds r1, r6, #0
    bl DecodeMsgInBuffer
    adds r1, r5, #0
    bl AppendString
    adds r5, r0, #0
.L080AAB94:
    ldr r4, .L080AABCC @ =0x0000118B
    adds r0, r4, #0
    adds r1, r6, #0
    bl DecodeMsgInBuffer
    adds r1, r5, #0
    bl AppendString
    adds r5, r0, #0
    adds r0, r4, #0
    adds r1, r6, #0
.L080AABAA:
    bl DecodeMsgInBuffer
    adds r1, r5, #0
    bl AppendString
    adds r5, r0, #0
    add sp, #0x48
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .align 2, 0
.L080AABC0: .4byte 0x00001185
.L080AABC4: .4byte gPlaySt
.L080AABC8: .4byte 0x00001188
.L080AABCC: .4byte 0x0000118B
    func_end func_080AAAA8

    thumb_func_start func_080AABD0
func_080AABD0: @ 0x080AABD0
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r5, r0, #0
    adds r6, r1, #0
    ldr r0, [r5]
    mov r1, sp
    bl GetCharTextLen
    adds r4, r0, #0
    ldr r1, [r5]
    subs r4, r4, r1
    ldr r0, [r6]
    adds r2, r4, #0
    bl memcpy
    ldr r0, [r5]
    adds r0, r0, r4
    str r0, [r5]
    ldr r0, [r6]
    adds r0, r0, r4
    str r0, [r6]
    adds r0, r4, #0
    add sp, #4
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_080AABD0

    thumb_func_start func_080AAC04
func_080AAC04: @ 0x080AAC04
    push {lr}
    movs r0, #0
    bl SetOnHBlankA
    pop {r0}
    bx r0
    func_end func_080AAC04

    thumb_func_start func_080AAC10
func_080AAC10: @ 0x080AAC10
    push {lr}
    sub sp, #4
    adds r3, r0, #0
    movs r1, #0x80
    lsls r1, r1, #1
    movs r0, #0
    str r0, [sp]
    movs r2, #0
    bl CallSomeSoundMaybe
    add sp, #4
    pop {r0}
    bx r0
    func_end func_080AAC10

    thumb_func_start func_080AAC2C
func_080AAC2C: @ 0x080AAC2C
    push {lr}
    sub sp, #4
    movs r2, #0x80
    lsls r2, r2, #1
    movs r1, #0
    str r1, [sp]
    adds r1, r2, #0
    movs r3, #0x20
    bl CallSomeSoundMaybe
    add sp, #4
    pop {r0}
    bx r0
    func_end func_080AAC2C

    thumb_func_start func_080AAC48
func_080AAC48: @ 0x080AAC48
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080AAC70 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AAC60
    movs r0, #0xe4
    lsls r0, r0, #2
    bl m4aSongNumStart
.L080AAC60:
    ldr r0, [r4, #0x2c]
    ldr r1, [r4, #0x30]
    ldr r2, [r4, #0x58]
    bl StartHelpBox_Unk
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080AAC70: .4byte gPlaySt
    func_end func_080AAC48

    thumb_func_start func_080AAC74
func_080AAC74: @ 0x080AAC74
    push {lr}
    adds r2, r0, #0
    ldr r0, .L080AACA8 @ =gpKeySt
    ldr r1, [r0]
    ldr r0, .L080AACAC @ =0x0000030B
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080AACA2
    adds r0, r2, #0
    bl Proc_Break
    ldr r0, .L080AACB0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AAC9E
    ldr r0, .L080AACB4 @ =0x00000391
    bl m4aSongNumStart
.L080AAC9E:
    bl CloseHelpBox
.L080AACA2:
    pop {r0}
    bx r0
    .align 2, 0
.L080AACA8: .4byte gpKeySt
.L080AACAC: .4byte 0x0000030B
.L080AACB0: .4byte gPlaySt
.L080AACB4: .4byte 0x00000391
    func_end func_080AAC74

    thumb_func_start func_080AACB8
func_080AACB8: @ 0x080AACB8
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r6, r2, #0
    adds r1, r3, #0
    ldr r0, .L080AACD4 @ =0x08CE4CF8
    bl Proc_StartBlocking
    str r4, [r0, #0x2c]
    str r5, [r0, #0x30]
    str r6, [r0, #0x58]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080AACD4: .4byte 0x08CE4CF8
    func_end func_080AACB8

    thumb_func_start TmApplyCompressedTsa
TmApplyCompressedTsa: @ 0x080AACD8
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    adds r0, r1, #0
    lsls r4, r2, #0x10
    lsrs r4, r4, #0x10
    ldr r5, .L080AACFC @ =gBuf
    adds r1, r5, #0
    bl Decompress
    adds r0, r6, #0
    adds r1, r5, #0
    adds r2, r4, #0
    bl TmApplyTsa_thm
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080AACFC: .4byte gBuf
    func_end TmApplyCompressedTsa

    thumb_func_start CountDigits
CountDigits: @ 0x080AAD00
    push {r4, lr}
    movs r4, #0
.L080AAD04:
    adds r4, #1
    movs r1, #0xa
    bl __divsi3
    cmp r0, #0
    bne .L080AAD04
    adds r0, r4, #0
    pop {r4}
    pop {r1}
    bx r1
    func_end CountDigits

    thumb_func_start func_080AAD18
func_080AAD18: @ 0x080AAD18
    push {r4, r5, r6, r7, lr}
    adds r6, r0, #0
    adds r5, r1, #0
    ldr r4, [sp, #0x14]
    ldr r0, [sp, #0x18]
    subs r7, r2, r6
    subs r2, r0, r5
    adds r1, r7, #0
    muls r1, r2, r1
    subs r3, r3, r5
    subs r4, r4, r6
    adds r0, r3, #0
    muls r0, r4, r0
    subs r1, r1, r0
    cmp r1, #0
    blt .L080AAD60
    ldr r0, [sp, #0x20]
    subs r5, r0, r5
    adds r1, r4, #0
    muls r1, r5, r1
    ldr r0, [sp, #0x1c]
    subs r4, r0, r6
    adds r0, r2, #0
    muls r0, r4, r0
    subs r1, r1, r0
    cmp r1, #0
    blt .L080AAD60
    adds r0, r4, #0
    muls r0, r3, r0
    adds r1, r5, #0
    muls r1, r7, r1
    subs r0, r0, r1
    cmp r0, #0
    blt .L080AAD60
    movs r0, #1
    b .L080AAD62
.L080AAD60:
    movs r0, #0
.L080AAD62:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_080AAD18

    thumb_func_start func_080AAD68
func_080AAD68: @ 0x080AAD68
    adds r0, #0x34
    ldrb r0, [r0]
    cmp r0, #0x64
    beq .L080AAD74
    movs r0, #0
    b .L080AAD76
.L080AAD74:
    movs r0, #1
.L080AAD76:
    bx lr
    func_end func_080AAD68

    thumb_func_start func_080AAD78
func_080AAD78: @ 0x080AAD78
    movs r0, #0
    bx lr
    func_end func_080AAD78

    thumb_func_start func_080AAD7C
func_080AAD7C: @ 0x080AAD7C
    movs r2, #0
    ldr r1, .L080AAD8C @ =0x08CE4D28
.L080AAD80:
    ldr r0, [r1]
    cmp r0, #0
    blt .L080AAD90
    adds r1, #0x10
    adds r2, #1
    b .L080AAD80
    .align 2, 0
.L080AAD8C: .4byte 0x08CE4D28
.L080AAD90:
    adds r0, r2, #0
    bx lr
    func_end func_080AAD7C

    thumb_func_start func_080AAD94
func_080AAD94: @ 0x080AAD94
    push {r4, r5, lr}
    movs r3, #0
    movs r4, #0
    ldr r0, .L080AADB0 @ =0x08CE4D28
    adds r5, r0, #0
    adds r5, #8
    adds r2, r0, #0
.L080AADA2:
    lsls r1, r3, #4
    ldr r0, [r2]
    cmp r0, #0
    bge .L080AADB4
    adds r0, r4, #0
    b .L080AADC4
    .align 2, 0
.L080AADB0: .4byte 0x08CE4D28
.L080AADB4:
    adds r0, r1, r5
    ldr r0, [r0]
    cmp r0, #0
    beq .L080AADBE
    adds r4, #1
.L080AADBE:
    adds r2, #0x10
    adds r3, #1
    b .L080AADA2
.L080AADC4:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_080AAD94

    thumb_func_start func_080AADCC
func_080AADCC: @ 0x080AADCC
    asrs r3, r1, #5
    lsls r3, r3, #2
    adds r3, r3, r0
    movs r2, #0x1f
    ands r2, r1
    ldr r0, [r3, #0x40]
    lsrs r0, r2
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    bne .L080AADE6
    movs r0, #0
    b .L080AADE8
.L080AADE6:
    movs r0, #1
.L080AADE8:
    bx lr
    func_end func_080AADCC

    thumb_func_start func_080AADEC
func_080AADEC: @ 0x080AADEC
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    movs r2, #0
    movs r4, #0
    ldr r3, .L080AAE08 @ =0x08CE4D28
    adds r5, r3, #0
.L080AADF8:
    lsls r1, r2, #4
    adds r0, r1, r5
    ldr r0, [r0]
    cmp r0, #0
    bge .L080AAE0C
    adds r0, r4, #0
    b .L080AAE3A
    .align 2, 0
.L080AAE08: .4byte 0x08CE4D28
.L080AAE0C:
    adds r0, r3, #0
    adds r0, #8
    adds r0, r1, r0
    ldr r0, [r0]
    cmp r0, #0
    beq .L080AAE32
    asrs r1, r2, #5
    lsls r1, r1, #2
    adds r1, r1, r6
    movs r0, #0x1f
    ands r0, r2
    ldr r1, [r1, #0x40]
    lsrs r1, r0
    movs r0, #1
    ands r1, r0
    adds r0, r2, #1
    cmp r1, #0
    beq .L080AAE36
    b .L080AAE34
.L080AAE32:
    adds r0, r2, #1
.L080AAE34:
    adds r4, r0, #0
.L080AAE36:
    adds r2, r0, #0
    b .L080AADF8
.L080AAE3A:
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_080AADEC

    thumb_func_start func_080AAE40
func_080AAE40: @ 0x080AAE40
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x2c
    adds r7, r0, #0
    bl func_080AAD7C
    movs r1, #0x36
    adds r1, r1, r7
    mov r8, r1
    movs r1, #0
    mov r2, r8
    strb r0, [r2]
    add r0, sp, #0x24
    movs r4, #0
    strh r1, [r0]
    adds r1, r7, #0
    adds r1, #0x40
    ldr r2, .L080AAF94 @ =0x01000008
    bl CpuSet
    adds r5, r7, #0
    adds r5, #0x33
    strb r4, [r5]
    mov r0, sp
    bl func_0809F68C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AAF76
    movs r6, #0
    ldr r1, .L080AAF98 @ =0x08CE4D28
    ldr r0, [r1]
    mov sb, r8
    mov r8, r5
    movs r3, #0x34
    adds r3, r3, r7
    mov sl, r3
    cmp r0, #0
    blt .L080AAEE8
    movs r4, #0
    movs r0, #8
    adds r0, r0, r1
    mov ip, r0
.L080AAE9C:
    mov r2, ip
    ldr r0, [r2]
    cmp r0, #0
    bne .L080AAED6
    adds r0, r4, r1
    ldr r1, [r0]
    asrs r0, r1, #5
    lsls r0, r0, #2
    add r0, sp
    movs r3, #0x1f
    ands r1, r3
    ldr r0, [r0]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AAED6
    asrs r2, r6, #5
    lsls r2, r2, #2
    adds r2, r2, r7
    adds r0, r6, #0
    ands r0, r3
    lsls r1, r0
    ldr r0, [r2, #0x40]
    orrs r0, r1
    str r0, [r2, #0x40]
    ldrb r0, [r5]
    adds r0, #1
    strb r0, [r5]
.L080AAED6:
    adds r4, #0x10
    movs r3, #0x10
    add ip, r3
    adds r6, #1
    ldr r1, .L080AAF98 @ =0x08CE4D28
    adds r0, r4, r1
    ldr r0, [r0]
    cmp r0, #0
    bge .L080AAE9C
.L080AAEE8:
    bl func_080AAD94
    adds r1, r0, #0
    movs r0, #0x64
    mov r2, r8
    ldrb r2, [r2]
    muls r0, r2, r0
    mov r3, sb
    ldrb r3, [r3]
    subs r1, r3, r1
    bl __divsi3
    mov r1, sl
    strb r0, [r1]
    movs r6, #0
    ldr r1, .L080AAF98 @ =0x08CE4D28
    ldr r0, [r1]
    cmp r0, #0
    blt .L080AAF76
    movs r5, #0
.L080AAF10:
    adds r0, r1, #0
    adds r0, #8
    adds r0, r5, r0
    ldr r2, [r0]
    cmp r2, #0
    beq .L080AAF68
    adds r0, r5, r1
    ldr r1, [r0]
    asrs r0, r1, #5
    lsls r0, r0, #2
    add r0, sp
    movs r3, #0x1f
    ands r1, r3
    ldr r0, [r0]
    lsrs r0, r1
    movs r4, #1
    ands r0, r4
    cmp r0, #0
    bne .L080AAF46
    adds r0, r7, #0
    str r3, [sp, #0x28]
    bl _call_via_r2
    lsls r0, r0, #0x18
    ldr r3, [sp, #0x28]
    cmp r0, #0
    beq .L080AAF68
.L080AAF46:
    asrs r2, r6, #5
    lsls r2, r2, #2
    adds r2, r2, r7
    adds r0, r6, #0
    ands r0, r3
    adds r1, r4, #0
    lsls r1, r0
    ldr r0, [r2, #0x40]
    orrs r0, r1
    str r0, [r2, #0x40]
    mov r2, r8
    ldrb r0, [r2]
    adds r0, #1
    strb r0, [r2]
    adds r0, r7, #0
    adds r0, #0x2e
    strb r4, [r0]
.L080AAF68:
    adds r5, #0x10
    adds r6, #1
    ldr r1, .L080AAF98 @ =0x08CE4D28
    adds r0, r5, r1
    ldr r0, [r0]
    cmp r0, #0
    bge .L080AAF10
.L080AAF76:
    adds r0, r7, #0
    bl func_080AADEC
    adds r1, r7, #0
    adds r1, #0x36
    strb r0, [r1]
    add sp, #0x2c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AAF94: .4byte 0x01000008
.L080AAF98: .4byte 0x08CE4D28
    func_end func_080AAE40

    thumb_func_start func_080AAF9C
func_080AAF9C: @ 0x080AAF9C
    bx lr
    func_end func_080AAF9C

    thumb_func_start func_080AAFA0
func_080AAFA0: @ 0x080AAFA0
    push {r4, lr}
    sub sp, #4
    ldr r4, [r0, #0x14]
    movs r1, #0x80
    lsls r1, r1, #1
    str r0, [sp]
    movs r0, #0
    movs r2, #0
    movs r3, #0x78
    bl CallSomeSoundMaybe
    adds r4, #0x3f
    movs r0, #1
    strb r0, [r4]
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080AAFA0

    thumb_func_start func_080AAFC4
func_080AAFC4: @ 0x080AAFC4
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, [r5, #0x14]
    adds r1, r4, #0
    adds r1, #0x31
    ldr r0, .L080AB008 @ =0x08CE548C
    ldr r0, [r0]
    ldrb r1, [r1]
    adds r0, r1, r0
    movs r1, #0
    ldrsb r1, [r0, r1]
    adds r0, r4, #0
    movs r2, #0
    bl func_080ABAB4
    adds r0, r4, #0
    adds r0, #0x32
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl func_080AC384
    ldr r0, [r5, #0x14]
    bl func_080AB4EC
    ldr r1, [r5, #0x14]
    bl func_080AC87C
    adds r4, #0x3f
    movs r0, #0
    strb r0, [r4]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080AB008: .4byte 0x08CE548C
    func_end func_080AAFC4

    thumb_func_start func_080AB00C
func_080AB00C: @ 0x080AB00C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080AB044 @ =0x08CE5490
    adds r1, r4, #0
    bl Proc_Start
    adds r4, #0x31
    ldrb r0, [r4]
    adds r0, #1
    strb r0, [r4]
    ldrb r2, [r4]
    ldr r0, .L080AB048 @ =0x08CE548C
    ldr r0, [r0]
    adds r0, r0, r2
    movs r1, #0
    ldrsb r1, [r0, r1]
    movs r0, #1
    rsbs r0, r0, #0
    cmp r1, r0
    beq .L080AB038
    cmp r2, #0x80
    bne .L080AB03C
.L080AB038:
    movs r0, #0
    strb r0, [r4]
.L080AB03C:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080AB044: .4byte 0x08CE5490
.L080AB048: .4byte 0x08CE548C
    func_end func_080AB00C

    thumb_func_start func_080AB04C
func_080AB04C: @ 0x080AB04C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    mov sb, r0
    movs r6, #0
    ldr r2, .L080AB194 @ =0x08CE548C
    movs r0, #1
    rsbs r0, r0, #0
    adds r1, r0, #0
.L080AB064:
    ldr r0, [r2]
    adds r0, r0, r6
    strb r1, [r0]
    adds r6, #1
    cmp r6, #0x7f
    ble .L080AB064
    bl GetGameTime
    adds r3, r0, #0
    movs r0, #0x7f
    ands r3, r0
    adds r2, r3, #0
    movs r6, #0
    mov r7, sb
    adds r7, #0x31
    mov r1, sb
    adds r1, #0x35
    str r1, [sp, #4]
    mov r5, sb
    adds r5, #0x30
    str r5, [sp]
.L080AB08E:
    asrs r0, r2, #5
    lsls r0, r0, #2
    add r0, sb
    movs r1, #0x1f
    ands r1, r2
    ldr r0, [r0, #0x40]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AB0AE
    ldr r0, .L080AB194 @ =0x08CE548C
    ldr r0, [r0]
    adds r0, r0, r6
    strb r2, [r0]
    adds r6, #1
.L080AB0AE:
    adds r1, r2, #1
    adds r0, r1, #0
    cmp r1, #0
    bge .L080AB0BA
    adds r0, r2, #0
    adds r0, #0x80
.L080AB0BA:
    asrs r2, r0, #7
    lsls r0, r2, #7
    subs r2, r1, r0
    cmp r2, r3
    bne .L080AB08E
    mov r8, r6
    bl GetGameTime
    adds r4, r0, #0
    adds r4, #0x7b
    ldr r0, .L080AB194 @ =0x08CE548C
    mov sl, r0
    movs r6, #0xff
.L080AB0D4:
    movs r1, #0xd
    adds r2, r4, #0
    muls r2, r1, r2
    adds r1, r2, #1
    adds r0, r1, #0
    cmp r1, #0
    bge .L080AB0E8
    movs r3, #0x80
    lsls r3, r3, #8
    adds r0, r2, r3
.L080AB0E8:
    asrs r4, r0, #0xf
    lsls r0, r4, #0xf
    subs r4, r1, r0
    asrs r0, r4, #8
    mov r1, r8
    bl __modsi3
    adds r5, r0, #0
    movs r0, #0xd
    adds r2, r4, #0
    muls r2, r0, r2
    adds r1, r2, #1
    adds r0, r1, #0
    cmp r1, #0
    bge .L080AB10C
    movs r3, #0x80
    lsls r3, r3, #8
    adds r0, r2, r3
.L080AB10C:
    asrs r4, r0, #0xf
    lsls r0, r4, #0xf
    subs r4, r1, r0
    asrs r0, r4, #8
    mov r1, r8
    bl __modsi3
    adds r2, r0, #0
    cmp r5, r2
    beq .L080AB150
    mov r1, sl
    ldr r0, [r1]
    adds r1, r0, r5
    adds r0, r0, r2
    ldrb r3, [r1]
    ldrb r0, [r0]
    adds r0, r3, r0
    strb r0, [r1]
    mov r1, sl
    ldr r0, [r1]
    adds r1, r0, r2
    adds r0, r0, r5
    ldrb r0, [r0]
    ldrb r3, [r1]
    subs r0, r0, r3
    strb r0, [r1]
    mov r1, sl
    ldr r0, [r1]
    adds r1, r0, r5
    adds r0, r0, r2
    ldrb r2, [r1]
    ldrb r0, [r0]
    subs r0, r2, r0
    strb r0, [r1]
.L080AB150:
    subs r6, #1
    cmp r6, #0
    bge .L080AB0D4
    movs r0, #0
    strb r0, [r7]
    ldr r3, [sp, #4]
    ldrb r2, [r3]
    lsrs r0, r2, #5
    lsls r0, r0, #2
    add r0, sb
    movs r1, #0x1f
    ands r1, r2
    ldr r0, [r0, #0x40]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AB1AA
    ldr r0, .L080AB194 @ =0x08CE548C
    ldr r1, [r0]
    movs r0, #0
    ldrsb r0, [r1, r0]
    adds r5, r2, #0
    cmp r0, r5
    beq .L080AB1AA
    adds r3, r7, #0
    movs r4, #0
    ldr r2, [sp, #4]
.L080AB188:
    ldrb r0, [r3]
    cmp r0, #0x80
    bne .L080AB198
    strb r4, [r7]
    b .L080AB1AA
    .align 2, 0
.L080AB194: .4byte 0x08CE548C
.L080AB198:
    adds r0, #1
    strb r0, [r7]
    adds r0, r0, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    ldrb r5, [r2]
    cmp r0, r5
    bne .L080AB188
.L080AB1AA:
    movs r0, #1
    ldr r1, [sp]
    strb r0, [r1]
    mov r0, sb
    bl func_080AB00C
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080AB04C

    thumb_func_start func_080AB1C8
func_080AB1C8: @ 0x080AB1C8
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x32
    ldrb r2, [r0]
    adds r2, #1
    movs r0, #0x7f
    ands r2, r0
.L080AB1D6:
    lsrs r0, r2, #5
    lsls r0, r0, #2
    adds r0, r0, r4
    movs r1, #0x1f
    ands r1, r2
    ldr r0, [r0, #0x40]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AB212
    adds r0, r4, #0
    adds r1, r2, #0
    movs r2, #0x20
    bl func_080ABAB4
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AB20E
    adds r0, r4, #0
    adds r0, #0x32
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl func_080AC384
    movs r0, #1
    b .L080AB220
.L080AB20E:
    movs r0, #0
    b .L080AB220
.L080AB212:
    adds r1, r2, #1
    lsls r1, r1, #0x18
    movs r0, #0xfe
    lsls r0, r0, #0x17
    ands r0, r1
    lsrs r2, r0, #0x18
    b .L080AB1D6
.L080AB220:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080AB1C8

    thumb_func_start func_080AB228
func_080AB228: @ 0x080AB228
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x32
    ldrb r2, [r0]
    subs r2, #1
    movs r0, #0x7f
    ands r2, r0
.L080AB236:
    lsrs r0, r2, #5
    lsls r0, r0, #2
    adds r0, r0, r4
    movs r1, #0x1f
    ands r1, r2
    ldr r0, [r0, #0x40]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AB272
    adds r0, r4, #0
    adds r1, r2, #0
    movs r2, #0x20
    bl func_080ABAB4
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AB26E
    adds r0, r4, #0
    adds r0, #0x32
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl func_080AC384
    movs r0, #1
    b .L080AB280
.L080AB26E:
    movs r0, #0
    b .L080AB280
.L080AB272:
    subs r1, r2, #1
    lsls r1, r1, #0x18
    movs r0, #0xfe
    lsls r0, r0, #0x17
    ands r0, r1
    lsrs r2, r0, #0x18
    b .L080AB236
.L080AB280:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080AB228

    thumb_func_start func_080AB288
func_080AB288: @ 0x080AB288
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    ldr r6, .L080AB2BC @ =0x0201EA9C
    lsls r1, r4, #1
    adds r0, r1, r4
    lsls r0, r0, #4
    adds r0, r0, r4
    adds r2, r0, r6
    movs r3, #0x2f
.L080AB29C:
    ldrb r0, [r2, #1]
    strb r0, [r2]
    adds r2, #1
    subs r3, #1
    cmp r3, #0
    bge .L080AB29C
    adds r0, r1, r4
    lsls r0, r0, #4
    adds r0, r0, r4
    adds r1, r6, #0
    adds r1, #0x30
    adds r0, r0, r1
    strb r5, [r0]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080AB2BC: .4byte 0x0201EA9C
    func_end func_080AB288

    thumb_func_start func_080AB2C0
func_080AB2C0: @ 0x080AB2C0
    push {r4, r5, lr}
    movs r1, #0
    ldr r5, .L080AB2F8 @ =0x08413C9C
    ldr r3, .L080AB2FC @ =0x0201EA9C
    movs r2, #0
    adds r4, r3, #0
    adds r4, #0x31
.L080AB2CE:
    adds r0, r1, r3
    strb r2, [r0]
    adds r0, r1, r4
    strb r2, [r0]
    adds r1, #1
    cmp r1, #0x30
    ble .L080AB2CE
    ldr r1, .L080AB300 @ =0x06010800
    adds r0, r5, #0
    bl Decompress
    ldr r0, .L080AB304 @ =0x08413D0C
    movs r1, #0xe8
    lsls r1, r1, #2
    movs r2, #0x60
    bl ApplyPaletteExt
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080AB2F8: .4byte 0x08413C9C
.L080AB2FC: .4byte 0x0201EA9C
.L080AB300: .4byte 0x06010800
.L080AB304: .4byte 0x08413D0C
    func_end func_080AB2C0

    thumb_func_start func_080AB308
func_080AB308: @ 0x080AB308
    movs r1, #0
    str r1, [r0, #0x2c]
    bx lr
    func_end func_080AB308

    thumb_func_start func_080AB310
func_080AB310: @ 0x080AB310
    bx lr
    func_end func_080AB310

    thumb_func_start func_080AB314
func_080AB314: @ 0x080AB314
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    adds r4, r0, #0
    movs r7, #0
    movs r5, #0
    movs r0, #0xff
    mov r8, r0
    mov ip, r0
    movs r6, #0
    ldr r1, .L080AB414 @ =0x08CE5488
    mov sb, r1
    movs r2, #0xd4
    lsls r2, r2, #2
    mov sl, r2
.L080AB338:
    mov r0, sb
    ldr r2, [r0]
    lsls r3, r6, #1
    adds r2, r3, r2
    str r2, [sp]
    ldr r2, .L080AB418 @ =0x08CE54B0
    ldr r1, [r2]
    ldr r0, [r4, #0x2c]
    movs r2, #0xc6
    lsls r2, r2, #3
    adds r0, r0, r2
    add r1, sl
    adds r1, r1, r0
    ldrb r0, [r1]
    subs r0, #0x80
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x19
    ldr r1, [sp]
    strb r0, [r1]
    mov r0, sb
    ldr r2, [r0]
    adds r2, r3, r2
    ldr r1, .L080AB418 @ =0x08CE54B0
    ldr r0, [r1]
    add r0, sl
    ldr r1, [r4, #0x2c]
    adds r0, r0, r1
    ldrb r1, [r0]
    subs r1, #0x80
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x19
    movs r0, #0xf0
    subs r0, r0, r1
    strb r0, [r2, #1]
    mov r2, sb
    ldr r0, [r2]
    adds r3, r3, r0
    ldrb r0, [r3]
    cmp r0, r5
    bhs .L080AB38A
    adds r0, r5, #0
.L080AB38A:
    adds r5, r0, #0
    ldrb r0, [r3]
    cmp r0, ip
    bls .L080AB394
    mov r0, ip
.L080AB394:
    mov ip, r0
    ldrb r3, [r3, #1]
    adds r0, r3, #0
    cmp r3, r7
    bhs .L080AB3A0
    adds r3, r7, #0
.L080AB3A0:
    adds r7, r3, #0
    adds r1, r0, #0
    lsls r0, r1, #0x18
    lsrs r0, r0, #0x18
    cmp r0, r8
    bls .L080AB3AE
    mov r1, r8
.L080AB3AE:
    lsls r0, r1, #0x18
    lsrs r0, r0, #0x18
    mov r8, r0
    ldr r0, [r4, #0x2c]
    adds r1, r0, #1
    str r1, [r4, #0x2c]
    ldr r0, .L080AB41C @ =0x0000062F
    cmp r1, r0
    ble .L080AB3C8
    movs r2, #0xc6
    lsls r2, r2, #3
    subs r0, r1, r2
    str r0, [r4, #0x2c]
.L080AB3C8:
    adds r6, #1
    cmp r6, #0xdf
    ble .L080AB338
    mov r1, ip
    subs r0, r5, r1
    cmp r0, #0x3f
    ble .L080AB3D8
    movs r0, #0x3f
.L080AB3D8:
    lsls r0, r0, #0x18
    lsrs r5, r0, #0x18
    mov r2, r8
    subs r0, r7, r2
    cmp r0, #0x3f
    ble .L080AB3E6
    movs r0, #0x3f
.L080AB3E6:
    lsls r0, r0, #0x18
    lsrs r7, r0, #0x18
    lsls r0, r5, #1
    adds r0, r0, r5
    asrs r1, r0, #2
    movs r0, #0
    bl func_080AB288
    lsls r0, r7, #1
    adds r0, r0, r7
    asrs r1, r0, #2
    movs r0, #1
    bl func_080AB288
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AB414: .4byte 0x08CE5488
.L080AB418: .4byte 0x08CE54B0
.L080AB41C: .4byte 0x0000062F
    func_end func_080AB314

    thumb_func_start func_080AB420
func_080AB420: @ 0x080AB420
    asrs r3, r1, #5
    lsls r3, r3, #2
    adds r3, r3, r0
    movs r2, #0x1f
    ands r2, r1
    ldr r0, [r3, #0x50]
    lsrs r0, r2
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    bne .L080AB43A
    movs r0, #0
    b .L080AB43C
.L080AB43A:
    movs r0, #1
.L080AB43C:
    bx lr
    func_end func_080AB420

    thumb_func_start func_080AB440
func_080AB440: @ 0x080AB440
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x18
    adds r7, r0, #0
    add r0, sp, #0x14
    movs r1, #0
    strh r1, [r0]
    adds r1, r7, #0
    adds r1, #0x50
    ldr r2, .L080AB4BC @ =0x01000008
    bl CpuSet
    mov r0, sp
    bl func_0809F7B0
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AB4D6
    movs r4, #0
    movs r0, #1
    mov ip, r0
    ldr r1, .L080AB4C0 @ =0x08CE538C
    mov r8, r1
.L080AB470:
    asrs r1, r4, #5
    lsls r1, r1, #2
    add r1, sp
    movs r0, #0x1f
    ands r0, r4
    ldr r1, [r1]
    lsrs r1, r0
    mov r0, ip
    ands r1, r0
    cmp r4, #0xa
    bgt .L080AB488
    movs r1, #1
.L080AB488:
    adds r6, r4, #1
    cmp r1, #0
    beq .L080AB4D0
    movs r3, #0
    mov r1, r8
    ldr r0, [r1]
    ldr r1, .L080AB4C0 @ =0x08CE538C
    cmp r0, #0
    blt .L080AB4D0
    movs r5, #0x1f
    adds r2, r1, #0
    mov r1, r8
.L080AB4A0:
    ldr r0, [r1]
    cmp r0, r4
    bne .L080AB4C4
    asrs r2, r3, #5
    lsls r2, r2, #2
    adds r2, r2, r7
    ands r3, r5
    mov r1, ip
    lsls r1, r3
    ldr r0, [r2, #0x50]
    orrs r0, r1
    str r0, [r2, #0x50]
    b .L080AB4D0
    .align 2, 0
.L080AB4BC: .4byte 0x01000008
.L080AB4C0: .4byte 0x08CE538C
.L080AB4C4:
    adds r2, #4
    adds r1, #4
    adds r3, #1
    ldr r0, [r2]
    cmp r0, #0
    bge .L080AB4A0
.L080AB4D0:
    adds r4, r6, #0
    cmp r4, #0x7f
    ble .L080AB470
.L080AB4D6:
    adds r1, r7, #0
    adds r1, #0x39
    movs r0, #0xff
    strb r0, [r1]
    add sp, #0x18
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080AB440

    thumb_func_start func_080AB4EC
func_080AB4EC: @ 0x080AB4EC
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r4, r5, #0
    adds r4, #0x39
    ldrb r1, [r4]
    adds r3, r1, #1
    adds r0, r3, #0
    asrs r2, r0, #7
    lsls r0, r2, #7
    subs r2, r3, r0
    adds r3, r4, #0
    ldr r4, .L080AB534 @ =0x08CE538C
.L080AB504:
    asrs r0, r2, #5
    lsls r0, r0, #2
    adds r0, r0, r5
    movs r1, #0x1f
    ands r1, r2
    ldr r0, [r0, #0x50]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AB520
    ldrb r0, [r3]
    cmp r0, r2
    bne .L080AB538
.L080AB520:
    adds r2, #1
    adds r0, r2, #0
    cmp r2, #0
    bge .L080AB52A
    adds r0, #0x7f
.L080AB52A:
    asrs r0, r0, #7
    lsls r0, r0, #7
    subs r2, r2, r0
    b .L080AB504
    .align 2, 0
.L080AB534: .4byte 0x08CE538C
.L080AB538:
    strb r2, [r3]
    lsls r0, r2, #2
    adds r0, r0, r4
    ldr r0, [r0]
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_080AB4EC

    thumb_func_start func_080AB548
func_080AB548: @ 0x080AB548
    push {r4, r5, lr}
    adds r4, r0, #0
    bl GetGameTime
    movs r1, #0xd
    muls r0, r1, r0
    adds r2, r0, #1
    movs r0, #0x7f
    ands r2, r0
    ldr r5, .L080AB598 @ =0x08CE538C
.L080AB55C:
    asrs r0, r2, #5
    lsls r0, r0, #2
    adds r0, r0, r4
    movs r1, #0x1f
    ands r1, r2
    ldr r0, [r0, #0x50]
    lsrs r0, r1
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AB57C
    adds r1, r4, #0
    adds r1, #0x39
    ldrb r0, [r1]
    cmp r0, r2
    bne .L080AB59C
.L080AB57C:
    movs r0, #0xd
    adds r1, r2, #0
    muls r1, r0, r1
    adds r3, r1, #1
    adds r0, r3, #0
    cmp r3, #0
    bge .L080AB58E
    adds r0, r1, #0
    adds r0, #0x80
.L080AB58E:
    asrs r2, r0, #7
    lsls r0, r2, #7
    subs r2, r3, r0
    b .L080AB55C
    .align 2, 0
.L080AB598: .4byte 0x08CE538C
.L080AB59C:
    strb r2, [r1]
    lsls r0, r2, #2
    adds r0, r0, r5
    ldr r0, [r0]
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_080AB548

    thumb_func_start func_080AB5AC
func_080AB5AC: @ 0x080AB5AC
    push {lr}
    ldrh r2, [r0, #0x2a]
    rsbs r1, r2, #0
    orrs r1, r2
    lsrs r3, r1, #0x1f
    lsrs r1, r2, #4
    adds r1, #5
    adds r0, #0x36
    ldrb r2, [r0]
    subs r0, r2, #1
    cmp r0, #0
    bge .L080AB5C6
    adds r0, r2, #2
.L080AB5C6:
    asrs r0, r0, #2
    cmp r1, r0
    bgt .L080AB5D0
    movs r0, #2
    orrs r3, r0
.L080AB5D0:
    adds r0, r3, #0
    bl SetUiSpinningArrowConfig
    pop {r0}
    bx r0
    func_end func_080AB5AC

    thumb_func_start func_080AB5DC
func_080AB5DC: @ 0x080AB5DC
    push {lr}
    adds r2, r0, #0
    adds r0, #0x35
    ldrb r1, [r0]
    movs r0, #3
    ands r0, r1
    lsls r0, r0, #5
    adds r0, #0x60
    lsrs r1, r1, #2
    lsls r1, r1, #4
    ldrh r2, [r2, #0x2a]
    subs r2, #0x40
    subs r1, r1, r2
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #2
    bl ShowSysHandCursor
    pop {r0}
    bx r0
    func_end func_080AB5DC

    thumb_func_start func_080AB604
func_080AB604: @ 0x080AB604
    push {r4, lr}
    adds r2, r0, #0
    adds r0, #0x35
    ldrb r0, [r0]
    lsrs r0, r0, #2
    lsls r0, r0, #4
    ldrh r1, [r2, #0x2a]
    subs r0, r0, r1
    cmp r0, #0
    bge .L080AB61A
    adds r0, #0xf
.L080AB61A:
    asrs r4, r0, #4
    cmp r1, #0
    beq .L080AB62A
    cmp r4, #0
    bgt .L080AB62A
    movs r0, #1
    rsbs r0, r0, #0
    b .L080AB64E
.L080AB62A:
    ldrh r1, [r2, #0x2a]
    lsrs r0, r1, #4
    adds r3, r0, #5
    adds r0, r2, #0
    adds r0, #0x36
    ldrb r1, [r0]
    subs r0, r1, #1
    cmp r0, #0
    bge .L080AB63E
    adds r0, r1, #2
.L080AB63E:
    asrs r0, r0, #2
    cmp r3, r0
    bgt .L080AB64C
    cmp r4, #3
    ble .L080AB64C
    movs r0, #1
    b .L080AB64E
.L080AB64C:
    movs r0, #0
.L080AB64E:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080AB604

    thumb_func_start func_080AB654
func_080AB654: @ 0x080AB654
    push {r4, r5, r6, r7, lr}
    adds r6, r0, #0
    ldrh r1, [r6, #0x2a]
    lsrs r0, r1, #4
    subs r0, #1
    lsls r7, r0, #2
    ldr r0, .L080AB670 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    adds r4, r7, #0
    adds r0, r4, #0
    b .L080AB734
    .align 2, 0
.L080AB670: .4byte gBg2Tm
.L080AB674:
    adds r0, r6, #0
    adds r1, r4, #0
    bl func_080AADCC
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AB686
    movs r5, #0
    b .L080AB6CC
.L080AB686:
    ldr r0, .L080AB6C4 @ =0x08CE4D28
    lsls r1, r4, #4
    adds r0, #8
    adds r1, r1, r0
    ldr r0, [r1]
    cmp r0, #0
    beq .L080AB6CC
    adds r2, r4, #0
    cmp r4, #0
    bge .L080AB69C
    adds r2, r4, #3
.L080AB69C:
    asrs r2, r2, #2
    lsls r0, r2, #1
    adds r0, #8
    movs r1, #0x1f
    ands r0, r1
    lsls r0, r0, #5
    adds r0, #0xc
    lsls r2, r2, #2
    subs r2, r4, r2
    lsls r2, r2, #2
    adds r0, r0, r2
    lsls r0, r0, #1
    ldr r1, .L080AB6C8 @ =gBg2Tm
    adds r0, r0, r1
    movs r1, #1
    movs r2, #0x14
    movs r3, #0x14
    bl PutTwoSpecialChar
    b .L080AB730
    .align 2, 0
.L080AB6C4: .4byte 0x08CE4D28
.L080AB6C8: .4byte gBg2Tm
.L080AB6CC:
    cmp r4, #0x62
    ble .L080AB704
    adds r2, r4, #0
    cmp r4, #0
    bge .L080AB6D8
    adds r2, r4, #3
.L080AB6D8:
    asrs r2, r2, #2
    lsls r0, r2, #1
    adds r0, #8
    movs r1, #0x1f
    ands r0, r1
    lsls r0, r0, #5
    adds r0, #0xd
    lsls r2, r2, #2
    subs r2, r4, r2
    lsls r2, r2, #2
    adds r0, r0, r2
    lsls r0, r0, #1
    ldr r1, .L080AB700 @ =gBg2Tm
    adds r0, r0, r1
    adds r2, r4, #1
    adds r1, r5, #0
    bl PutNumber
    b .L080AB730
    .align 2, 0
.L080AB700: .4byte gBg2Tm
.L080AB704:
    adds r2, r4, #0
    cmp r4, #0
    bge .L080AB70C
    adds r2, r4, #3
.L080AB70C:
    asrs r2, r2, #2
    lsls r0, r2, #1
    adds r0, #8
    movs r1, #0x1f
    ands r0, r1
    lsls r0, r0, #5
    adds r0, #0xd
    lsls r2, r2, #2
    subs r2, r4, r2
    lsls r2, r2, #2
    adds r0, r0, r2
    lsls r0, r0, #1
    ldr r1, .L080AB758 @ =gBg2Tm
    adds r0, r0, r1
    adds r2, r4, #1
    adds r1, r5, #0
    bl PutNumber2Digit
.L080AB730:
    adds r4, #1
    adds r0, r7, #0
.L080AB734:
    adds r0, #0x1c
    cmp r4, r0
    bge .L080AB74A
    movs r5, #1
    cmp r4, #0
    blt .L080AB730
    adds r0, r6, #0
    adds r0, #0x36
    ldrb r0, [r0]
    cmp r4, r0
    blt .L080AB674
.L080AB74A:
    movs r0, #4
    bl EnableBgSync
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AB758: .4byte gBg2Tm
    func_end func_080AB654

    thumb_func_start func_080AB75C
func_080AB75C: @ 0x080AB75C
    push {r4, lr}
    adds r4, r0, #0
    adds r0, r4, #6
    adds r1, #0x34
    movs r3, #2
    ldrb r2, [r1]
    cmp r2, #0x64
    bne .L080AB76E
    movs r3, #4
.L080AB76E:
    ldrb r2, [r1]
    adds r1, r3, #0
    bl PutNumber
    ldr r0, .L080AB788 @ =0x0201EA90
    adds r1, r4, #0
    adds r1, #8
    bl PutText
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080AB788: .4byte 0x0201EA90
    func_end func_080AB75C

    thumb_func_start func_080AB78C
func_080AB78C: @ 0x080AB78C
    adds r1, r0, #0
    ldrh r0, [r1, #0x2c]
    cmp r0, #0
    beq .L080AB798
    adds r0, #1
    strh r0, [r1, #0x2c]
.L080AB798:
    bx lr
    func_end func_080AB78C

    thumb_func_start func_080AB79C
func_080AB79C: @ 0x080AB79C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    adds r4, r0, #0
    movs r0, #0
    bl InitBgs
    bl ResetTextFont
    bl ResetText
    bl ApplySystemObjectsGraphics
    bl UnpackUiWindowFrameGraphics
    bl InitSystemTextFont
    ldr r7, .L080ABA64 @ =gDispIo
    movs r6, #1
    ldrb r2, [r7, #1]
    orrs r2, r6
    movs r0, #2
    orrs r2, r0
    movs r1, #4
    orrs r2, r1
    movs r3, #8
    orrs r2, r3
    movs r0, #0x10
    orrs r2, r0
    subs r1, #8
    adds r0, r1, #0
    ldrb r3, [r7, #0xc]
    ands r0, r3
    strb r0, [r7, #0xc]
    adds r0, r1, #0
    ldrb r3, [r7, #0x10]
    ands r0, r3
    movs r3, #2
    orrs r0, r3
    strb r0, [r7, #0x10]
    ldrb r0, [r7, #0x14]
    ands r1, r0
    orrs r1, r6
    strb r1, [r7, #0x14]
    movs r0, #3
    ldrb r1, [r7, #0x18]
    orrs r0, r1
    strb r0, [r7, #0x18]
    movs r0, #0x21
    rsbs r0, r0, #0
    ands r2, r0
    subs r3, #0x43
    ands r2, r3
    movs r0, #0x7f
    ands r2, r0
    strb r2, [r7, #1]
    movs r0, #0
    bl SetBlankChr
    ldr r0, .L080ABA68 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r1, .L080ABA6C @ =gBg1Tm
    mov sl, r1
    mov r0, sl
    movs r1, #0
    bl TmFill
    ldr r0, .L080ABA70 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080ABA74 @ =gBg3Tm
    movs r1, #0
    bl TmFill
    movs r0, #0xf
    bl EnableBgSync
    adds r0, r4, #0
    adds r0, #0x35
    movs r5, #0
    strb r5, [r0]
    adds r0, #2
    strb r5, [r0]
    movs r2, #0
    mov sb, r2
    strh r5, [r4, #0x2a]
    adds r0, #4
    mov r3, sb
    strb r3, [r0]
    adds r0, #1
    strb r3, [r0]
    adds r0, #1
    strb r3, [r0]
    adds r0, #1
    strb r3, [r0]
    subs r0, #0xf
    strb r3, [r0]
    adds r0, #1
    strb r3, [r0]
    adds r1, r4, #0
    adds r1, #0x32
    movs r0, #0xff
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x2e
    strb r3, [r0]
    strh r5, [r4, #0x2c]
    adds r0, #0x11
    strb r3, [r0]
    adds r0, r4, #0
    bl func_080AAE40
    adds r0, r4, #0
    bl func_080AB440
    bl func_080AC2C0
    adds r0, r4, #0
    bl func_080ABB38
    adds r0, r4, #0
    bl ResetSysHandCursor
    movs r0, #0xa0
    lsls r0, r0, #2
    movs r1, #2
    bl DisplaySysHandCursorTextShadow
    adds r0, r4, #0
    bl StartUiSpinningArrows
    movs r1, #0xd0
    lsls r1, r1, #3
    movs r0, #1
    movs r2, #3
    bl LoadUiSpinningArrowGfx
    movs r0, #0x90
    movs r1, #0x38
    movs r2, #0x90
    movs r3, #0x90
    bl SetUiSpinningArrowPositions
    adds r0, r4, #0
    bl func_080AB5AC
    adds r0, r4, #0
    bl func_080AB5DC
    adds r0, r4, #0
    bl func_080AB654
    ldr r0, .L080ABA78 @ =0x08413D6C
    ldr r1, .L080ABA7C @ =0x06004000
    bl Decompress
    ldr r0, .L080ABA80 @ =0x083FCBAC
    movs r1, #0x80
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080ABA84 @ =0x083FCBCC
    movs r1, #0xa0
    movs r2, #0x20
    bl ApplyPaletteExt
    str r5, [sp]
    movs r0, #2
    movs r1, #1
    movs r2, #0x1a
    movs r3, #6
    bl DrawUiFrame2
    str r5, [sp]
    movs r0, #0xb
    movs r1, #7
    movs r2, #0x11
    movs r3, #0xc
    bl DrawUiFrame2
    str r5, [sp]
    movs r0, #2
    movs r1, #0xb
    movs r2, #9
    movs r3, #8
    bl DrawUiFrame2
    movs r0, #0xb1
    lsls r0, r0, #2
    add r0, sl
    ldr r1, .L080ABA88 @ =0x08414884
    movs r2, #0x80
    lsls r2, r2, #5
    mov r8, r2
    bl TmApplyTsa_thm
    str r5, [sp]
    movs r0, #2
    movs r1, #7
    movs r2, #9
    movs r3, #4
    bl DrawUiFrame2
    movs r3, #0xb6
    lsls r3, r3, #1
    add sl, r3
    ldr r1, .L080ABA8C @ =0x08414918
    mov r0, sl
    mov r2, r8
    bl TmApplyTsa_thm
    ldr r1, .L080ABA68 @ =gBg0Tm
    movs r2, #0xb6
    lsls r2, r2, #1
    adds r0, r1, r2
    adds r1, r4, #0
    bl func_080AB75C
    ldr r2, .L080ABA90 @ =0x0000FFFE
    movs r0, #0
    movs r1, #0
    bl SetBgOffset
    ldr r1, .L080ABA94 @ =0x0000FFFC
    movs r0, #2
    movs r2, #0
    bl SetBgOffset
    movs r0, #0x20
    ldrb r3, [r7, #1]
    orrs r0, r3
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r2, #0x7f
    ands r0, r2
    strb r0, [r7, #1]
    adds r1, r7, #0
    adds r1, #0x34
    ldrb r0, [r1]
    orrs r0, r6
    movs r3, #2
    orrs r0, r3
    movs r2, #4
    orrs r0, r2
    movs r3, #8
    orrs r0, r3
    movs r2, #0x10
    orrs r0, r2
    strb r0, [r1]
    subs r1, #7
    movs r0, #4
    strb r0, [r1]
    adds r1, #4
    movs r5, #0x40
    movs r0, #0x40
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x90
    strb r0, [r1]
    adds r1, #6
    ldrb r3, [r1]
    orrs r6, r3
    movs r0, #2
    orrs r6, r0
    subs r0, #7
    ands r6, r0
    movs r2, #8
    orrs r6, r2
    movs r3, #0x10
    orrs r6, r3
    strb r6, [r1]
    adds r0, r4, #0
    bl func_080AB548
    movs r1, #0x80
    lsls r1, r1, #8
    str r0, [sp]
    ldr r0, .L080ABA74 @ =gBg3Tm
    movs r2, #8
    movs r3, #8
    bl PutCgBackground
    ldr r0, .L080ABA98 @ =0x08413F00
    ldr r1, .L080ABA9C @ =0x06012000
    bl Decompress
    ldr r0, .L080ABAA0 @ =0x08414844
    movs r1, #0xa0
    lsls r1, r1, #2
    movs r2, #0x40
    bl ApplyPaletteExt
    adds r0, r4, #0
    bl func_080AC78C
    adds r1, r7, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    orrs r0, r5
    strb r0, [r1]
    adds r1, #8
    movs r0, #0xf
    strb r0, [r1]
    adds r1, #1
    movs r0, #3
    strb r0, [r1]
    adds r0, r7, #0
    adds r0, #0x46
    mov r3, sb
    strb r3, [r0]
    ldr r0, .L080ABAA4 @ =0x0000FFE0
    ldrh r1, [r7, #0x3c]
    ands r0, r1
    movs r1, #2
    orrs r0, r1
    ldr r1, .L080ABAA8 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0x80
    lsls r2, r2, #4
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r7, #0x3c]
    adds r0, r4, #0
    bl StartGreenText
    bl func_080AB2C0
    ldr r0, .L080ABAAC @ =func_080AB78C
    adds r1, r4, #0
    bl StartParallelWorker
    ldr r0, .L080ABAB0 @ =0x08CE54B4
    adds r1, r4, #0
    bl Proc_Start
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080ABA64: .4byte gDispIo
.L080ABA68: .4byte gBg0Tm
.L080ABA6C: .4byte gBg1Tm
.L080ABA70: .4byte gBg2Tm
.L080ABA74: .4byte gBg3Tm
.L080ABA78: .4byte 0x08413D6C
.L080ABA7C: .4byte 0x06004000
.L080ABA80: .4byte 0x083FCBAC
.L080ABA84: .4byte 0x083FCBCC
.L080ABA88: .4byte 0x08414884
.L080ABA8C: .4byte 0x08414918
.L080ABA90: .4byte 0x0000FFFE
.L080ABA94: .4byte 0x0000FFFC
.L080ABA98: .4byte 0x08413F00
.L080ABA9C: .4byte 0x06012000
.L080ABAA0: .4byte 0x08414844
.L080ABAA4: .4byte 0x0000FFE0
.L080ABAA8: .4byte 0x0000E0FF
.L080ABAAC: .4byte func_080AB78C
.L080ABAB0: .4byte 0x08CE54B4
    func_end func_080AB79C

    thumb_func_start func_080ABAB4
func_080ABAB4: @ 0x080ABAB4
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r4, r0, #0
    adds r5, r1, #0
    adds r6, r2, #0
    bl MusicProc4Exists
    lsls r0, r0, #0x18
    asrs r3, r0, #0x18
    cmp r3, #0
    bne .L080ABAF4
    adds r0, r4, #0
    adds r0, #0x32
    strb r5, [r0]
    movs r0, #1
    strh r0, [r4, #0x2c]
    ldr r1, .L080ABAF0 @ =0x08CE4D28
    lsls r0, r5, #4
    adds r0, r0, r1
    ldr r0, [r0]
    movs r2, #0x80
    lsls r2, r2, #1
    str r3, [sp]
    adds r1, r2, #0
    adds r3, r6, #0
    bl CallSomeSoundMaybe
    movs r0, #1
    b .L080ABAF6
    .align 2, 0
.L080ABAF0: .4byte 0x08CE4D28
.L080ABAF4:
    movs r0, #0
.L080ABAF6:
    add sp, #4
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_080ABAB4

    thumb_func_start func_080ABB00
func_080ABB00: @ 0x080ABB00
    push {r4, r5, lr}
    sub sp, #4
    adds r5, r0, #0
    bl MusicProc4Exists
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L080ABB30
    movs r4, #0
    strh r0, [r5, #0x2c]
    movs r1, #0x80
    lsls r1, r1, #1
    str r0, [sp]
    movs r0, #0
    movs r2, #0
    movs r3, #0x18
    bl CallSomeSoundMaybe
    adds r0, r5, #0
    adds r0, #0x2f
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
.L080ABB30:
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080ABB00

    thumb_func_start func_080ABB38
func_080ABB38: @ 0x080ABB38
    push {r4, lr}
    adds r4, r0, #0
    adds r4, #0x35
    ldrb r1, [r4]
    bl func_080AADCC
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080ABB52
    ldrb r0, [r4]
    bl func_080AC384
    b .L080ABB5A
.L080ABB52:
    movs r0, #1
    rsbs r0, r0, #0
    bl func_080AC384
.L080ABB5A:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080ABB38

    thumb_func_start func_080ABB60
func_080ABB60: @ 0x080ABB60
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    movs r5, #0
    adds r0, #0x37
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L080ABC54
    ldr r0, .L080ABC3C @ =gpKeySt
    ldr r1, [r0]
    ldrh r2, [r1, #6]
    adds r3, r4, #0
    adds r3, #0x38
    movs r0, #4
    strb r0, [r3]
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r6, [r1, #4]
    ands r0, r6
    cmp r0, #0
    beq .L080ABB92
    ldrh r2, [r1, #4]
    movs r0, #8
    strb r0, [r3]
.L080ABB92:
    movs r0, #0x40
    ands r0, r2
    cmp r0, #0
    beq .L080ABB9E
    movs r5, #4
    rsbs r5, r5, #0
.L080ABB9E:
    movs r0, #0x80
    ands r0, r2
    cmp r0, #0
    beq .L080ABBA8
    movs r5, #4
.L080ABBA8:
    movs r0, #0x20
    ands r0, r2
    cmp r0, #0
    beq .L080ABBC2
    adds r1, r4, #0
    adds r1, #0x35
    movs r0, #3
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L080ABBC2
    movs r5, #1
    rsbs r5, r5, #0
.L080ABBC2:
    movs r0, #0x10
    ands r2, r0
    cmp r2, #0
    beq .L080ABBDA
    adds r1, r4, #0
    adds r1, #0x35
    movs r0, #3
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #2
    bhi .L080ABBDA
    movs r5, #1
.L080ABBDA:
    cmp r5, #0
    beq .L080ABC46
    adds r2, r4, #0
    adds r2, #0x35
    ldrb r1, [r2]
    adds r0, r1, r5
    cmp r0, #0
    bge .L080ABBEC
    b .L080ABD44
.L080ABBEC:
    adds r1, r4, #0
    adds r1, #0x36
    ldrb r1, [r1]
    cmp r0, r1
    blt .L080ABBF8
    b .L080ABD44
.L080ABBF8:
    strb r0, [r2]
    adds r0, r4, #0
    bl func_080ABB38
    adds r0, r4, #0
    bl func_080AB604
    adds r5, r4, #0
    adds r5, #0x37
    strb r0, [r5]
    lsls r0, r0, #0x18
    asrs r1, r0, #0x18
    cmp r1, #0
    beq .L080ABC40
    movs r0, #1
    rsbs r0, r0, #0
    cmp r1, r0
    bne .L080ABC24
    adds r0, r4, #0
    movs r1, #0xa
    bl Proc_Goto
.L080ABC24:
    ldrb r5, [r5]
    cmp r5, #1
    bne .L080ABC32
    adds r0, r4, #0
    movs r1, #0xb
    bl Proc_Goto
.L080ABC32:
    adds r0, r4, #0
    bl func_080AB654
    b .L080ABC46
    .align 2, 0
.L080ABC3C: .4byte gpKeySt
.L080ABC40:
    adds r0, r4, #0
    bl func_080AB5DC
.L080ABC46:
    adds r0, r4, #0
    adds r0, #0x37
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080ABC94
.L080ABC54:
    adds r5, r4, #0
    adds r5, #0x37
    movs r1, #0
    ldrsb r1, [r5, r1]
    adds r0, r4, #0
    adds r0, #0x38
    ldrb r0, [r0]
    adds r2, r0, #0
    muls r2, r1, r2
    ldrh r6, [r4, #0x2a]
    adds r2, r6, r2
    strh r2, [r4, #0x2a]
    ldr r1, .L080ABC90 @ =0x0000FFFC
    movs r0, #0xff
    ands r2, r0
    movs r0, #2
    bl SetBgOffset
    movs r0, #0xf
    ldrh r1, [r4, #0x2a]
    ands r0, r1
    cmp r0, #0
    bne .L080ABC86
    movs r0, #0
    strb r0, [r5]
.L080ABC86:
    adds r0, r4, #0
    bl func_080AB5AC
    b .L080ABD44
    .align 2, 0
.L080ABC90: .4byte 0x0000FFFC
.L080ABC94:
    ldr r0, .L080ABCB0 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080ABCB4
    adds r0, r4, #0
    movs r1, #1
    bl Proc_Goto
    b .L080ABD44
    .align 2, 0
.L080ABCB0: .4byte gpKeySt
.L080ABCB4:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080ABCC4
    adds r0, r4, #0
    bl func_080ABB00
    b .L080ABD44
.L080ABCC4:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080ABD18
    adds r5, r4, #0
    adds r5, #0x35
    ldrb r1, [r5]
    adds r0, r4, #0
    bl func_080AADCC
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080ABCFC
    ldrb r1, [r5]
    adds r0, r4, #0
    movs r2, #0x20
    bl func_080ABAB4
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080ABD44
    adds r0, r4, #0
    bl func_080AB4EC
    adds r1, r4, #0
    bl func_080AC87C
    b .L080ABD44
.L080ABCFC:
    ldr r0, .L080ABD14 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080ABD44
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L080ABD44
    .align 2, 0
.L080ABD14: .4byte gPlaySt
.L080ABD18:
    movs r0, #4
    ands r0, r1
    cmp r0, #0
    beq .L080ABD34
    bl MusicProc4Exists
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080ABD44
    adds r0, r4, #0
    movs r1, #2
    bl Proc_Goto
    b .L080ABD44
.L080ABD34:
    movs r0, #8
    ands r0, r1
    cmp r0, #0
    beq .L080ABD44
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
.L080ABD44:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080ABB60

    thumb_func_start func_080ABD4C
func_080ABD4C: @ 0x080ABD4C
    push {r4, lr}
    sub sp, #4
    adds r4, r0, #0
    bl MusicProc4Exists
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L080ABD72
    str r0, [sp]
    movs r0, #0x5a
    movs r1, #0
    movs r2, #0xc0
    movs r3, #0x18
    bl CallSomeSoundMaybe
    adds r0, r4, #0
    bl Proc_Break
.L080ABD72:
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080ABD4C

    thumb_func_start func_080ABD7C
func_080ABD7C: @ 0x080ABD7C
    push {lr}
    bl EndAllProcChildren
    ldr r0, .L080ABD8C @ =0x08CE54B4
    bl Proc_EndEach
    pop {r0}
    bx r0
    .align 2, 0
.L080ABD8C: .4byte 0x08CE54B4
    func_end func_080ABD7C

    thumb_func_start func_080ABD90
func_080ABD90: @ 0x080ABD90
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    adds r4, r0, #0
    adds r6, r4, #0
    adds r6, #0x3b
    ldrb r1, [r6]
    rsbs r0, r1, #0
    movs r1, #3
    bl __divsi3
    adds r5, r4, #0
    adds r5, #0x3c
    strb r0, [r5]
    ldrb r1, [r6]
    rsbs r0, r1, #0
    lsls r0, r0, #1
    movs r1, #3
    bl __divsi3
    adds r7, r4, #0
    adds r7, #0x3d
    strb r0, [r7]
    ldrb r0, [r6]
    adds r6, #3
    strb r0, [r6]
    ldr r0, .L080ABEE0 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080ABEE4 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080ABEE8 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    ldr r4, .L080ABEEC @ =0x08CE5480
    ldr r0, [r4]
    movs r1, #2
    mov sl, r1
    str r1, [sp]
    movs r1, #0
    ldrsb r1, [r5, r1]
    adds r1, #1
    str r1, [sp, #4]
    movs r1, #0x1a
    str r1, [sp, #8]
    movs r1, #6
    mov sb, r1
    str r1, [sp, #0xc]
    movs r1, #0
    movs r2, #0
    movs r3, #1
    bl func_080A8838
    ldr r0, [r4]
    movs r1, #0
    ldrsb r1, [r7, r1]
    adds r1, #2
    str r1, [sp]
    movs r1, #7
    mov r8, r1
    str r1, [sp, #4]
    movs r5, #9
    str r5, [sp, #8]
    movs r1, #4
    str r1, [sp, #0xc]
    movs r1, #0
    movs r2, #7
    movs r3, #1
    bl func_080A8838
    ldr r0, [r4]
    movs r1, #0
    ldrsb r1, [r7, r1]
    adds r1, #2
    str r1, [sp]
    movs r1, #0xb
    str r1, [sp, #4]
    str r5, [sp, #8]
    movs r1, #8
    str r1, [sp, #0xc]
    movs r1, #0
    movs r2, #0xb
    movs r3, #1
    bl func_080A8838
    ldr r0, [r4]
    movs r1, #0
    ldrsb r1, [r6, r1]
    adds r1, #0xb
    str r1, [sp]
    mov r1, r8
    str r1, [sp, #4]
    movs r1, #0x11
    str r1, [sp, #8]
    movs r1, #0xc
    str r1, [sp, #0xc]
    movs r1, #0xa
    movs r2, #7
    movs r3, #1
    bl func_080A8838
    ldr r0, [r4]
    movs r1, #0
    ldrsb r1, [r6, r1]
    adds r1, #0x16
    str r1, [sp]
    movs r5, #5
    str r5, [sp, #4]
    mov r1, sb
    str r1, [sp, #8]
    movs r1, #3
    str r1, [sp, #0xc]
    movs r1, #0xa
    movs r2, #0x13
    movs r3, #1
    bl func_080A8838
    ldr r4, .L080ABEF0 @ =0x08CE5484
    ldr r0, [r4]
    movs r1, #0
    ldrsb r1, [r6, r1]
    adds r1, #0xc
    str r1, [sp]
    movs r1, #0
    str r1, [sp, #4]
    movs r1, #0x10
    str r1, [sp, #8]
    movs r1, #0x20
    str r1, [sp, #0xc]
    movs r1, #0xc
    movs r2, #0
    movs r3, #2
    bl func_080A8838
    ldr r0, [r4]
    movs r1, #0
    ldrsb r1, [r6, r1]
    adds r1, #0x16
    str r1, [sp]
    str r5, [sp, #4]
    mov r1, sb
    str r1, [sp, #8]
    mov r1, sl
    str r1, [sp, #0xc]
    movs r1, #0
    movs r2, #0
    movs r3, #0
    bl func_080A8838
    movs r0, #7
    bl EnableBgSync
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080ABEE0: .4byte gBg0Tm
.L080ABEE4: .4byte gBg1Tm
.L080ABEE8: .4byte gBg2Tm
.L080ABEEC: .4byte 0x08CE5480
.L080ABEF0: .4byte 0x08CE5484
    func_end func_080ABD90

    thumb_func_start func_080ABEF4
func_080ABEF4: @ 0x080ABEF4
    push {r4, r5, r6, lr}
    mov r6, sb
    mov r5, r8
    push {r5, r6}
    sub sp, #0xc
    mov sb, r0
    adds r0, #0x3b
    movs r5, #0
    strb r5, [r0]
    ldr r6, .L080ABFAC @ =0x08CE5480
    ldr r0, [r6]
    movs r1, #6
    str r1, [sp]
    str r5, [sp, #4]
    str r5, [sp, #8]
    movs r1, #0
    movs r2, #0
    movs r3, #0x1a
    bl PutUiWindowFrame
    ldr r0, [r6]
    movs r1, #4
    str r1, [sp]
    str r5, [sp, #4]
    str r5, [sp, #8]
    movs r1, #0
    movs r2, #7
    movs r3, #9
    bl PutUiWindowFrame
    ldr r0, [r6]
    movs r1, #0xb0
    lsls r1, r1, #2
    adds r0, r0, r1
    ldr r1, .L080ABFB0 @ =0x08414884
    movs r2, #0x80
    lsls r2, r2, #5
    mov r8, r2
    bl TmApplyTsa_thm
    ldr r0, [r6]
    movs r1, #0xc
    str r1, [sp]
    str r5, [sp, #4]
    str r5, [sp, #8]
    movs r1, #0xa
    movs r2, #7
    movs r3, #0x11
    bl PutUiWindowFrame
    ldr r0, [r6]
    ldr r1, .L080ABFB4 @ =0x000004D4
    adds r0, r0, r1
    ldr r1, .L080ABFB8 @ =0x08414918
    mov r2, r8
    bl TmApplyTsa_thm
    ldr r0, .L080ABFBC @ =gBg2Tm
    ldr r4, .L080ABFC0 @ =0x08CE5484
    ldr r1, [r4]
    movs r2, #0x80
    lsls r2, r2, #2
    bl CpuFastSet
    ldr r0, [r4]
    mov r1, sb
    bl func_080AB75C
    ldr r0, [r6]
    movs r2, #0xc8
    lsls r2, r2, #3
    adds r0, r0, r2
    ldr r1, .L080ABFC4 @ =0x08413D90
    mov r2, r8
    bl TmApplyTsa_thm
    bl HideSysHandCursor
    movs r0, #0
    bl SetUiSpinningArrowConfig
    movs r0, #0x3a
    add sb, r0
    mov r1, sb
    strb r5, [r1]
    add sp, #0xc
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080ABFAC: .4byte 0x08CE5480
.L080ABFB0: .4byte 0x08414884
.L080ABFB4: .4byte 0x000004D4
.L080ABFB8: .4byte 0x08414918
.L080ABFBC: .4byte gBg2Tm
.L080ABFC0: .4byte 0x08CE5484
.L080ABFC4: .4byte 0x08413D90
    func_end func_080ABEF4

    thumb_func_start func_080ABFC8
func_080ABFC8: @ 0x080ABFC8
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x3a
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
    ldrb r1, [r1]
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    muls r0, r1, r0
    asrs r0, r0, #6
    adds r4, r5, #0
    adds r4, #0x3b
    strb r0, [r4]
    adds r0, r5, #0
    bl func_080ABD90
    ldrb r4, [r4]
    cmp r4, #0x18
    bne .L080ABFFA
    adds r0, r5, #0
    bl Proc_Break
.L080ABFFA:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080ABFC8

    thumb_func_start func_080AC000
func_080AC000: @ 0x080AC000
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080AC020 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #5
    ands r0, r1
    cmp r0, #0
    beq .L080AC024
    adds r0, r4, #0
    bl func_080AB4EC
    adds r1, r4, #0
    bl func_080AC87C
    b .L080AC068
    .align 2, 0
.L080AC020: .4byte gpKeySt
.L080AC024:
    movs r0, #0x20
    ands r0, r1
    cmp r0, #0
    beq .L080AC034
    adds r0, r4, #0
    bl func_080AB1C8
    b .L080AC068
.L080AC034:
    movs r0, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L080AC044
    adds r0, r4, #0
    bl func_080AB228
    b .L080AC068
.L080AC044:
    ldr r0, .L080AC054 @ =0x00000302
    ands r0, r1
    cmp r0, #0
    beq .L080AC058
    adds r0, r4, #0
    bl Proc_Break
    b .L080AC068
    .align 2, 0
.L080AC054: .4byte 0x00000302
.L080AC058:
    movs r0, #8
    ands r0, r1
    cmp r0, #0
    beq .L080AC068
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
.L080AC068:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080AC000

    thumb_func_start func_080AC070
func_080AC070: @ 0x080AC070
    push {r4, lr}
    adds r4, r0, #0
    bl func_080ABB38
    adds r4, #0x3a
    movs r0, #0
    strb r0, [r4]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080AC070

    thumb_func_start func_080AC084
func_080AC084: @ 0x080AC084
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r2, r5, #0
    adds r2, #0x3a
    ldrb r0, [r2]
    adds r0, #1
    strb r0, [r2]
    movs r1, #8
    subs r1, r1, r0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    muls r0, r1, r0
    cmp r0, #0
    bge .L080AC0A4
    adds r0, #0x3f
.L080AC0A4:
    asrs r0, r0, #6
    adds r4, r5, #0
    adds r4, #0x3b
    strb r0, [r4]
    adds r0, r5, #0
    bl func_080ABD90
    ldrb r0, [r4]
    cmp r0, #0
    bne .L080AC0CA
    adds r0, r5, #0
    bl func_080AB5DC
    adds r0, r5, #0
    bl func_080AB5AC
    adds r0, r5, #0
    bl Proc_Break
.L080AC0CA:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080AC084

    thumb_func_start func_080AC0D0
func_080AC0D0: @ 0x080AC0D0
    push {lr}
    adds r2, r0, #0
    adds r2, #0x3a
    movs r1, #0
    strb r1, [r2]
    strh r1, [r0, #0x2c]
    bl func_080AB04C
    pop {r0}
    bx r0
    func_end func_080AC0D0

    thumb_func_start func_080AC0E4
func_080AC0E4: @ 0x080AC0E4
    push {r4, r5, r6, r7, lr}
    sub sp, #0x10
    adds r7, r0, #0
    adds r6, r7, #0
    adds r6, #0x3a
    ldrb r0, [r6]
    adds r0, #1
    strb r0, [r6]
    movs r1, #8
    subs r1, r1, r0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    muls r1, r0, r1
    cmp r1, #0
    bge .L080AC106
    adds r1, #0x3f
.L080AC106:
    asrs r1, r1, #6
    movs r0, #0x18
    subs r0, r0, r1
    adds r5, r7, #0
    adds r5, #0x3b
    strb r0, [r5]
    ldrb r0, [r5]
    movs r1, #3
    bl __udivsi3
    movs r1, #0x14
    subs r1, r1, r0
    adds r4, r7, #0
    adds r4, #0x3c
    strb r1, [r4]
    ldr r0, .L080AC16C @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080AC170 @ =0x08CE5480
    ldr r0, [r0]
    movs r1, #2
    str r1, [sp]
    movs r1, #0
    ldrsb r1, [r4, r1]
    adds r1, #1
    str r1, [sp, #4]
    movs r1, #0x1a
    str r1, [sp, #8]
    movs r1, #7
    str r1, [sp, #0xc]
    movs r1, #0
    movs r2, #0x19
    movs r3, #1
    bl func_080A8838
    movs r0, #2
    bl EnableBgSync
    ldrb r5, [r5]
    cmp r5, #0x18
    bne .L080AC164
    movs r0, #0
    strb r0, [r6]
    adds r0, r7, #0
    bl Proc_Break
.L080AC164:
    add sp, #0x10
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC16C: .4byte gBg1Tm
.L080AC170: .4byte 0x08CE5480
    func_end func_080AC0E4

    thumb_func_start func_080AC174
func_080AC174: @ 0x080AC174
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x3f
    ldrb r0, [r0]
    cmp r0, #0
    bne .L080AC216
    adds r0, r4, #0
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080AC1B4
    ldr r0, .L080AC1B0 @ =0x08CE4D28
    adds r1, r4, #0
    adds r1, #0x32
    ldrb r1, [r1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    lsls r1, r1, #4
    adds r0, #4
    adds r1, r1, r0
    ldr r0, [r1]
    ldrh r1, [r4, #0x2c]
    cmp r1, r0
    blt .L080AC1B4
    adds r0, r4, #0
    bl func_080AB00C
    b .L080AC216
    .align 2, 0
.L080AC1B0: .4byte 0x08CE4D28
.L080AC1B4:
    ldr r0, .L080AC1CC @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L080AC1D0
    adds r0, r4, #0
    bl func_080AB1C8
    b .L080AC216
    .align 2, 0
.L080AC1CC: .4byte gpKeySt
.L080AC1D0:
    movs r0, #0x20
    ands r0, r1
    cmp r0, #0
    beq .L080AC1E0
    adds r0, r4, #0
    bl func_080AB228
    b .L080AC216
.L080AC1E0:
    movs r0, #6
    ands r0, r1
    cmp r0, #0
    beq .L080AC1F0
    adds r0, r4, #0
    bl Proc_Break
    b .L080AC216
.L080AC1F0:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AC206
    adds r0, r4, #0
    bl func_080AB4EC
    adds r1, r4, #0
    bl func_080AC87C
    b .L080AC216
.L080AC206:
    movs r0, #8
    ands r0, r1
    cmp r0, #0
    beq .L080AC216
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
.L080AC216:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080AC174

    thumb_func_start func_080AC21C
func_080AC21C: @ 0x080AC21C
    push {r4, r5, r6, lr}
    sub sp, #0x10
    adds r6, r0, #0
    adds r2, r6, #0
    adds r2, #0x3a
    ldrb r0, [r2]
    adds r0, #1
    strb r0, [r2]
    movs r1, #8
    subs r1, r1, r0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    muls r0, r1, r0
    cmp r0, #0
    bge .L080AC23E
    adds r0, #0x3f
.L080AC23E:
    asrs r0, r0, #6
    adds r5, r6, #0
    adds r5, #0x3b
    strb r0, [r5]
    ldrb r0, [r5]
    movs r1, #3
    bl __udivsi3
    movs r1, #0x14
    subs r1, r1, r0
    adds r4, r6, #0
    adds r4, #0x3c
    strb r1, [r4]
    ldr r0, .L080AC2A4 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080AC2A8 @ =0x08CE5480
    ldr r0, [r0]
    movs r1, #2
    str r1, [sp]
    movs r1, #0
    ldrsb r1, [r4, r1]
    adds r1, #1
    str r1, [sp, #4]
    movs r1, #0x1a
    str r1, [sp, #8]
    movs r1, #7
    str r1, [sp, #0xc]
    movs r1, #0
    movs r2, #0x19
    movs r3, #1
    bl func_080A8838
    movs r0, #2
    bl EnableBgSync
    ldrb r1, [r5]
    cmp r1, #0
    bne .L080AC29A
    adds r0, r6, #0
    adds r0, #0x30
    strb r1, [r0]
    adds r0, r6, #0
    bl Proc_Break
.L080AC29A:
    add sp, #0x10
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC2A4: .4byte gBg1Tm
.L080AC2A8: .4byte 0x08CE5480
    func_end func_080AC21C

    thumb_func_start func_080AC2AC
func_080AC2AC: @ 0x080AC2AC
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080AC2BC @ =0x08CE54E4
    bl Proc_StartBlocking
    pop {r1}
    bx r1
    .align 2, 0
.L080AC2BC: .4byte 0x08CE54E4
    func_end func_080AC2AC

    thumb_func_start func_080AC2C0
func_080AC2C0: @ 0x080AC2C0
    push {r4, r5, r6, lr}
    ldr r6, .L080AC368 @ =0x06014000
    ldr r4, .L080AC36C @ =0x0201EA50
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #5
    bl InitSpriteTextFont
    ldr r0, .L080AC370 @ =0x08194674
    movs r5, #0xd0
    lsls r5, r5, #2
    adds r1, r5, #0
    movs r2, #0x40
    bl ApplyPaletteExt
    ldr r0, .L080AC374 @ =gPal
    adds r0, r0, r5
    movs r1, #0
    strh r1, [r0]
    bl EnablePalSync
    adds r0, r4, #0
    bl SetTextFont
    adds r0, r4, #0
    adds r0, #0x18
    bl InitSpriteText
    adds r0, r4, #0
    adds r0, #0x20
    bl InitSpriteText
    adds r4, #0x28
    movs r5, #2
.L080AC304:
    adds r0, r4, #0
    bl InitSpriteText
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bge .L080AC304
    movs r0, #0
    bl SetTextFont
    ldr r4, .L080AC36C @ =0x0201EA50
    ldr r0, .L080AC378 @ =0x0001FFFF
    ands r0, r6
    lsrs r0, r0, #5
    ldr r2, .L080AC37C @ =0x000003FF
    adds r1, r2, #0
    ands r0, r1
    movs r2, #0xa0
    lsls r2, r2, #8
    adds r1, r2, #0
    adds r0, r0, r1
    adds r1, r4, #0
    adds r1, #0x48
    strh r0, [r1]
    movs r0, #0
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    adds r4, #0x40
    adds r0, r4, #0
    movs r1, #2
    bl InitText
    adds r0, r4, #0
    bl ClearText
    adds r0, r4, #0
    movs r1, #1
    bl Text_SetCursor
    ldr r1, .L080AC380 @ =0x08418E40
    adds r0, r4, #0
    bl Text_DrawString
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC368: .4byte 0x06014000
.L080AC36C: .4byte 0x0201EA50
.L080AC370: .4byte 0x08194674
.L080AC374: .4byte gPal
.L080AC378: .4byte 0x0001FFFF
.L080AC37C: .4byte 0x000003FF
.L080AC380: .4byte 0x08418E40
    func_end func_080AC2C0

    thumb_func_start func_080AC384
func_080AC384: @ 0x080AC384
    push {r4, r5, lr}
    adds r1, r0, #0
    movs r0, #1
    rsbs r0, r0, #0
    cmp r1, r0
    bne .L080AC39C
    ldr r0, .L080AC398 @ =0x08CE5388
    ldr r0, [r0]
    b .L080AC3A6
    .align 2, 0
.L080AC398: .4byte 0x08CE5388
.L080AC39C:
    ldr r0, .L080AC3F0 @ =0x08CE4D28
    lsls r1, r1, #4
    adds r0, #0xc
    adds r1, r1, r0
    ldr r0, [r1]
.L080AC3A6:
    bl DecodeMsg
    adds r5, r0, #0
    ldr r4, .L080AC3F4 @ =0x0201EA50
    adds r0, r4, #0
    bl SetTextFont
    movs r0, #1
    bl SetTextFontGlyphs
    adds r4, #0x18
    adds r0, r4, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    movs r0, #0xa0
    adds r1, r5, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r0, r4, #0
    bl Text_SetCursor
    adds r0, r4, #0
    movs r1, #0
    bl Text_SetColor
    adds r0, r4, #0
    adds r1, r5, #0
    bl Text_DrawString
    movs r0, #0
    bl SetTextFont
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC3F0: .4byte 0x08CE4D28
.L080AC3F4: .4byte 0x0201EA50
    func_end func_080AC384

    thumb_func_start func_080AC3F8
func_080AC3F8: @ 0x080AC3F8
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    mov sl, r0
    lsls r1, r1, #0x10
    lsrs r7, r1, #0x10
    cmp r7, #0x20
    bls .L080AC4A8
    movs r0, #0xff
    mov r1, sl
    ands r1, r0
    mov sl, r1
    ldr r4, .L080AC4B8 @ =0x080C5A48
    movs r2, #0x80
    adds r2, r2, r4
    mov sb, r2
    movs r1, #0
    ldrsh r0, [r2, r1]
    lsls r0, r0, #4
    movs r2, #0x80
    lsls r2, r2, #1
    mov r8, r2
    mov r1, r8
    bl Div
    adds r6, r0, #0
    lsls r6, r6, #0x10
    asrs r6, r6, #0x10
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
    mov r1, r8
    bl Div
    adds r4, r0, #0
    lsls r4, r4, #0x10
    asrs r4, r4, #0x10
    mov r1, sb
    movs r2, #0
    ldrsh r0, [r1, r2]
    lsls r0, r0, #4
    adds r1, r7, #0
    bl Div
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    str r0, [sp]
    movs r0, #0
    adds r1, r6, #0
    adds r2, r5, #0
    adds r3, r4, #0
    bl SetObjAffine
    movs r4, #0
    ldr r6, .L080AC4BC @ =0x0201EA98
    movs r5, #0x28
.L080AC482:
    lsls r0, r4, #2
    ldrh r1, [r6]
    adds r0, r1, r0
    movs r2, #0x80
    lsls r2, r2, #5
    adds r0, r0, r2
    str r0, [sp]
    movs r0, #4
    adds r1, r5, #0
    movs r2, #0x80
    lsls r2, r2, #1
    add r2, sl
    ldr r3, .L080AC4C0 @ =0x08B905F8
    bl PutSpriteExt
    adds r5, #0x20
    adds r4, #1
    cmp r4, #4
    ble .L080AC482
.L080AC4A8:
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC4B8: .4byte gSinLut
.L080AC4BC: .4byte 0x0201EA98
.L080AC4C0: .4byte 0x08B905F8
    func_end func_080AC3F8

    thumb_func_start func_080AC4C4
func_080AC4C4: @ 0x080AC4C4
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    mov sb, r0
    mov r8, r1
    adds r4, r2, #0
    movs r6, #0
    movs r7, #0xd
    cmp r3, #0
    beq .L080AC532
    movs r0, #0xff
    ands r1, r0
    mov r8, r1
    cmp r4, #7
    ble .L080AC514
    mov r5, sb
.L080AC4E8:
    subs r4, #8
    ldr r1, .L080AC540 @ =0x000001FF
    ands r1, r5
    lsls r0, r7, #0xc
    ldr r2, .L080AC544 @ =0x00000847
    adds r0, r0, r2
    str r0, [sp]
    movs r0, #0
    mov r2, r8
    ldr r3, .L080AC548 @ =0x08B905B0
    bl PutSpriteExt
    adds r5, #8
    adds r6, #1
    cmp r6, #2
    ble .L080AC50A
    movs r7, #0xe
.L080AC50A:
    cmp r6, #4
    ble .L080AC510
    movs r7, #0xf
.L080AC510:
    cmp r4, #7
    bgt .L080AC4E8
.L080AC514:
    lsls r1, r6, #3
    add r1, sb
    ldr r0, .L080AC540 @ =0x000001FF
    ands r1, r0
    ldr r3, .L080AC548 @ =0x08B905B0
    lsls r0, r7, #0xc
    adds r0, r4, r0
    movs r2, #0x84
    lsls r2, r2, #4
    adds r0, r0, r2
    str r0, [sp]
    movs r0, #0
    mov r2, r8
    bl PutSpriteExt
.L080AC532:
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC540: .4byte 0x000001FF
.L080AC544: .4byte 0x00000847
.L080AC548: .4byte 0x08B905B0
    func_end func_080AC4C4

    thumb_func_start func_080AC54C
func_080AC54C: @ 0x080AC54C
    push {r4, r5, r6, r7, lr}
    ldr r7, [r0, #0x14]
    ldr r0, .L080AC584 @ =0x0201EA9C
    movs r6, #0x40
    adds r5, r0, #0
    adds r5, #0x30
    movs r4, #1
.L080AC55A:
    ldrb r3, [r5]
    adds r0, r7, #0
    adds r0, #0x3d
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    lsls r0, r0, #3
    adds r0, #0x18
    adds r1, r6, #0
    adds r2, r3, #0
    bl func_080AC4C4
    adds r6, #8
    adds r5, #0x31
    subs r4, #1
    cmp r4, #0
    bge .L080AC55A
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC584: .4byte 0x0201EA9C
    func_end func_080AC54C

    thumb_func_start func_080AC588
func_080AC588: @ 0x080AC588
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    adds r6, r0, #0
    adds r7, r1, #0
    adds r0, r2, #0
    movs r1, #0x3c
    bl __divsi3
    adds r5, r0, #0
    movs r1, #0x3c
    bl __divsi3
    adds r4, r0, #0
    adds r0, r5, #0
    movs r1, #0x3c
    bl __modsi3
    mov r8, r0
    ldr r3, .L080AC610 @ =0x08CE5654
    movs r5, #0x80
    lsls r5, r5, #7
    str r5, [sp]
    movs r0, #0
    adds r1, r6, #0
    adds r2, r7, #0
    bl PutSpriteExt
    adds r1, r6, #0
    adds r1, #0x28
    ldr r0, .L080AC614 @ =0x08CE56BC
    mov sb, r0
    lsls r4, r4, #2
    add r4, sb
    ldr r3, [r4]
    str r5, [sp]
    movs r0, #0
    adds r2, r7, #0
    bl PutSpriteExt
    adds r1, r6, #0
    adds r1, #0x30
    ldr r3, .L080AC618 @ =0x08CE5662
    str r5, [sp]
    movs r0, #0
    adds r2, r7, #0
    bl PutSpriteExt
    mov r0, r8
    cmp r0, #9
    ble .L080AC61C
    adds r4, r6, #0
    adds r4, #0x38
    movs r1, #0xa
    bl __divsi3
    lsls r0, r0, #2
    add r0, sb
    ldr r3, [r0]
    str r5, [sp]
    movs r0, #0
    adds r1, r4, #0
    adds r2, r7, #0
    bl PutSpriteExt
    b .L080AC62E
    .align 2, 0
.L080AC610: .4byte 0x08CE5654
.L080AC614: .4byte 0x08CE56BC
.L080AC618: .4byte 0x08CE5662
.L080AC61C:
    adds r1, r6, #0
    adds r1, #0x38
    mov r0, sb
    ldr r3, [r0]
    str r5, [sp]
    movs r0, #0
    adds r2, r7, #0
    bl PutSpriteExt
.L080AC62E:
    adds r5, r6, #0
    adds r5, #0x40
    ldr r4, .L080AC660 @ =0x08CE56BC
    mov r0, r8
    movs r1, #0xa
    bl __modsi3
    lsls r0, r0, #2
    adds r0, r0, r4
    ldr r3, [r0]
    movs r0, #0x80
    lsls r0, r0, #7
    str r0, [sp]
    movs r0, #0
    adds r1, r5, #0
    adds r2, r7, #0
    bl PutSpriteExt
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC660: .4byte 0x08CE56BC
    func_end func_080AC588

    thumb_func_start func_080AC664
func_080AC664: @ 0x080AC664
    movs r1, #0
    str r1, [r0, #0x2c]
    bx lr
    func_end func_080AC664

    thumb_func_start func_080AC66C
func_080AC66C: @ 0x080AC66C
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r7, r0, #0
    ldr r6, [r7, #0x14]
    adds r4, r6, #0
    adds r4, #0x3c
    movs r0, #0
    ldrsb r0, [r4, r0]
    lsls r0, r0, #3
    adds r0, #0x18
    movs r1, #0x80
    lsls r1, r1, #1
    bl func_080AC3F8
    adds r0, r6, #0
    adds r0, #0x30
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080AC712
    movs r0, #0
    ldrsb r0, [r4, r0]
    lsls r4, r0, #3
    adds r4, #0x30
    movs r5, #0xff
    ands r4, r5
    movs r2, #0xc
    subs r2, r2, r0
    lsls r2, r2, #3
    adds r2, #4
    ands r2, r5
    movs r0, #0x80
    lsls r0, r0, #3
    adds r2, r2, r0
    ldr r3, .L080AC76C @ =0x08CE560C
    movs r0, #0xa0
    lsls r0, r0, #7
    str r0, [sp]
    movs r0, #0
    movs r1, #4
    bl PutSpriteExt
    adds r2, r4, #1
    ands r2, r5
    ldr r3, .L080AC770 @ =0x08CE562C
    movs r5, #0x80
    lsls r5, r5, #7
    str r5, [sp]
    movs r0, #0
    movs r1, #0x88
    bl PutSpriteExt
    ldrh r1, [r6, #0x2c]
    lsls r0, r1, #5
    adds r0, r0, r1
    lsls r0, r0, #1
    ldr r2, .L080AC774 @ =0x08CE4D28
    adds r1, r6, #0
    adds r1, #0x32
    ldrb r1, [r1]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    lsls r1, r1, #4
    adds r2, #4
    adds r1, r1, r2
    ldr r1, [r1]
    adds r1, #0x78
    bl __divsi3
    adds r1, r0, #0
    adds r1, #0x88
    ldr r3, .L080AC778 @ =0x08CE564C
    str r5, [sp]
    movs r0, #0
    adds r2, r4, #0
    bl PutSpriteExt
    ldrh r2, [r6, #0x2c]
    movs r0, #0x3c
    adds r1, r4, #0
    bl func_080AC588
.L080AC712:
    adds r6, #0x3d
    movs r1, #0
    ldrsb r1, [r6, r1]
    lsls r1, r1, #3
    adds r1, #0x16
    ldr r5, .L080AC77C @ =0x000001FF
    ands r1, r5
    ldr r3, .L080AC780 @ =0x08CE55F4
    movs r4, #0x80
    lsls r4, r4, #7
    str r4, [sp]
    movs r0, #0xb
    movs r2, #0x58
    bl PutSprite
    movs r1, #0
    ldrsb r1, [r6, r1]
    lsls r1, r1, #3
    adds r1, #0x16
    ands r1, r5
    ldr r3, .L080AC784 @ =0x08CE55FC
    str r4, [sp]
    movs r0, #0xb
    movs r2, #0x68
    bl PutSprite
    movs r1, #0
    ldrsb r1, [r6, r1]
    lsls r1, r1, #3
    adds r1, #0x16
    ands r1, r5
    ldr r3, .L080AC788 @ =0x08CE5604
    str r4, [sp]
    movs r0, #0xb
    movs r2, #0x78
    bl PutSprite
    adds r0, r7, #0
    bl func_080AC54C
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC76C: .4byte 0x08CE560C
.L080AC770: .4byte 0x08CE562C
.L080AC774: .4byte 0x08CE4D28
.L080AC778: .4byte 0x08CE564C
.L080AC77C: .4byte 0x000001FF
.L080AC780: .4byte 0x08CE55F4
.L080AC784: .4byte 0x08CE55FC
.L080AC788: .4byte 0x08CE5604
    func_end func_080AC66C

    thumb_func_start func_080AC78C
func_080AC78C: @ 0x080AC78C
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080AC79C @ =0x08CE56E4
    bl Proc_Start
    pop {r1}
    bx r1
    .align 2, 0
.L080AC79C: .4byte 0x08CE56E4
    func_end func_080AC78C

    thumb_func_start func_080AC7A0
func_080AC7A0: @ 0x080AC7A0
    push {lr}
    adds r0, #0x4c
    movs r1, #0
    strh r1, [r0]
    bl ArchiveCurrentPalettes
    pop {r0}
    bx r0
    func_end func_080AC7A0

    thumb_func_start func_080AC7B0
func_080AC7B0: @ 0x080AC7B0
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r2, r5, #0
    adds r2, #0x4c
    ldrh r0, [r2]
    adds r1, r0, #1
    strh r1, [r2]
    lsls r0, r0, #0x10
    asrs r0, r0, #0xc
    movs r4, #0x80
    lsls r4, r4, #1
    subs r4, r4, r0
    movs r3, #0xff
    lsls r3, r3, #8
    adds r0, r4, #0
    adds r1, r4, #0
    adds r2, r4, #0
    bl WriteFadedPaletteFromArchive
    cmp r4, #0
    bne .L080AC7E0
    adds r0, r5, #0
    bl Proc_Break
.L080AC7E0:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080AC7B0

    thumb_func_start func_080AC7E8
func_080AC7E8: @ 0x080AC7E8
    push {r4, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r0, .L080AC828 @ =gBg3Tm
    movs r1, #0x80
    lsls r1, r1, #8
    ldr r2, [r4, #0x58]
    str r2, [sp]
    movs r2, #8
    movs r3, #8
    bl PutCgBackground
    bl ArchiveCurrentPalettes
    movs r3, #0xff
    lsls r3, r3, #8
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl WriteFadedPaletteFromArchive
    movs r0, #8
    bl EnableBgSync
    adds r4, #0x4c
    movs r0, #0
    strh r0, [r4]
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC828: .4byte gBg3Tm
    func_end func_080AC7E8

    thumb_func_start func_080AC82C
func_080AC82C: @ 0x080AC82C
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r1, r5, #0
    adds r1, #0x4c
    ldrh r4, [r1]
    adds r0, r4, #1
    strh r0, [r1]
    lsls r4, r4, #0x10
    asrs r4, r4, #0xc
    movs r3, #0xff
    lsls r3, r3, #8
    adds r0, r4, #0
    adds r1, r4, #0
    adds r2, r4, #0
    bl WriteFadedPaletteFromArchive
    movs r0, #0x80
    lsls r0, r0, #1
    cmp r4, r0
    bne .L080AC85A
    adds r0, r5, #0
    bl Proc_Break
.L080AC85A:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_080AC82C

    thumb_func_start func_080AC860
func_080AC860: @ 0x080AC860
    push {lr}
    ldr r0, .L080AC870 @ =0x08CE5704
    bl Proc_Find
    cmp r0, #0
    bne .L080AC874
    movs r0, #0
    b .L080AC876
    .align 2, 0
.L080AC870: .4byte 0x08CE5704
.L080AC874:
    movs r0, #1
.L080AC876:
    pop {r1}
    bx r1
    func_end func_080AC860

    thumb_func_start func_080AC87C
func_080AC87C: @ 0x080AC87C
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r4, r1, #0
    bl func_080AC860
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080AC896
    ldr r0, .L080AC89C @ =0x08CE5704
    adds r1, r4, #0
    bl Proc_Start
    str r5, [r0, #0x58]
.L080AC896:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC89C: .4byte 0x08CE5704
    func_end func_080AC87C

    thumb_func_start func_080AC8A0
func_080AC8A0: @ 0x080AC8A0
    push {r4, lr}
    ldr r0, .L080AC8D8 @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r2, r0, #0x10
    cmp r2, #0xa0
    bls .L080AC8B2
    movs r2, #0
.L080AC8B2:
    movs r0, #1
    ands r0, r2
    cmp r0, #0
    bne .L080AC8F6
    cmp r2, #0x63
    bhi .L080AC8E4
    ldr r1, .L080AC8DC @ =0x04000050
    movs r0, #0xc1
    strh r0, [r1]
    ldr r4, .L080AC8E0 @ =0x04000054
    movs r0, #0x64
    subs r0, r0, r2
    lsls r0, r0, #4
    movs r1, #0x64
    bl __divsi3
    strh r0, [r4]
    b .L080AC8F6
    .align 2, 0
.L080AC8D8: .4byte 0x04000006
.L080AC8DC: .4byte 0x04000050
.L080AC8E0: .4byte 0x04000054
.L080AC8E4:
    ldr r1, .L080AC8FC @ =0x04000050
    movs r2, #0xa2
    lsls r2, r2, #1
    adds r0, r2, #0
    strh r0, [r1]
    adds r1, #2
    ldr r2, .L080AC900 @ =0x0000100A
    adds r0, r2, #0
    strh r0, [r1]
.L080AC8F6:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080AC8FC: .4byte 0x04000050
.L080AC900: .4byte 0x0000100A
    func_end func_080AC8A0

    thumb_func_start func_080AC904
func_080AC904: @ 0x080AC904
    push {lr}
    movs r1, #4
    str r1, [r0, #0x58]
    ldr r0, .L080AC938 @ =0x08CE5734
    bl InitBgs
    ldr r2, .L080AC93C @ =gDispIo
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r1, [r2]
    ands r0, r1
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
    pop {r0}
    bx r0
    .align 2, 0
.L080AC938: .4byte 0x08CE5734
.L080AC93C: .4byte gDispIo
    func_end func_080AC904

    thumb_func_start func_080AC940
func_080AC940: @ 0x080AC940
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r0, .L080ACA00 @ =0x0840F9A0
    movs r1, #0
    movs r2, #0x60
    bl ApplyPaletteExt
    ldr r0, .L080ACA04 @ =0x08418E44
    ldr r1, .L080ACA08 @ =0x06001000
    bl Decompress
    ldr r0, .L080ACA0C @ =gBg0Tm
    ldr r1, .L080ACA10 @ =0x0840FA00
    movs r2, #0x80
    bl TmApplyTsa_thm
    movs r0, #1
    bl EnableBgSync
    ldr r0, .L080ACA14 @ =0x084138F0
    movs r1, #0x88
    lsls r1, r1, #2
    movs r2, #0x80
    lsls r2, r2, #1
    bl ApplyPaletteExt
    ldr r0, .L080ACA18 @ =0x084120A0
    ldr r1, .L080ACA1C @ =0x06010800
    bl Decompress
    ldr r0, .L080ACA20 @ =0x084130A4
    ldr r1, .L080ACA24 @ =0x06013800
    bl Decompress
    ldr r0, .L080ACA28 @ =func_080AC8A0
    bl SetOnHBlankA
    ldr r4, .L080ACA2C @ =0x0840FEB4
    movs r0, #2
    bl GetBgChrOffset
    adds r1, r0, #0
    movs r0, #0xc0
    lsls r0, r0, #0x13
    adds r1, r1, r0
    adds r0, r4, #0
    bl Decompress
    ldr r0, .L080ACA30 @ =gBg3Tm
    ldr r1, .L080ACA34 @ =0x08411F34
    movs r2, #0
    movs r3, #5
    bl func_08001F3C
    movs r0, #8
    bl EnableBgSync
    ldr r4, .L080ACA38 @ =gDispIo
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r4, #1]
    ands r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r4, #1]
    adds r0, r5, #0
    bl StartSpinRotation
    str r0, [r5, #0x54]
    movs r0, #3
    ldrb r2, [r4, #0xc]
    orrs r0, r2
    strb r0, [r4, #0xc]
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r4, #0x10]
    ands r0, r2
    strb r0, [r4, #0x10]
    adds r0, r1, #0
    ldrb r2, [r4, #0x14]
    ands r0, r2
    movs r2, #2
    orrs r0, r2
    strb r0, [r4, #0x14]
    ldrb r0, [r4, #0x18]
    ands r1, r0
    orrs r1, r2
    strb r1, [r4, #0x18]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080ACA00: .4byte 0x0840F9A0
.L080ACA04: .4byte 0x08418E44
.L080ACA08: .4byte 0x06001000
.L080ACA0C: .4byte gBg0Tm
.L080ACA10: .4byte 0x0840FA00
.L080ACA14: .4byte 0x084138F0
.L080ACA18: .4byte 0x084120A0
.L080ACA1C: .4byte 0x06010800
.L080ACA20: .4byte 0x084130A4
.L080ACA24: .4byte 0x06013800
.L080ACA28: .4byte func_080AC8A0
.L080ACA2C: .4byte 0x0840FEB4
.L080ACA30: .4byte gBg3Tm
.L080ACA34: .4byte 0x08411F34
.L080ACA38: .4byte gDispIo
    func_end func_080AC940

    thumb_func_start func_080ACA3C
func_080ACA3C: @ 0x080ACA3C
    push {lr}
    ldr r0, [r0, #0x54]
    bl Proc_End
    pop {r0}
    bx r0
    func_end func_080ACA3C

    thumb_func_start func_080ACA48
func_080ACA48: @ 0x080ACA48
    push {r4, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r0, [r4, #0x58]
    cmp r0, #0
    blt .L080ACA80
    ldr r3, .L080ACA88 @ =0x08CE4158
    movs r0, #0x80
    lsls r0, r0, #6
    str r0, [sp]
    movs r0, #4
    movs r1, #0x38
    movs r2, #8
    bl PutSpriteExt
    ldr r1, .L080ACA8C @ =0x08CE456C
    ldr r0, [r4, #0x58]
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r3, [r0]
    movs r0, #0xc0
    lsls r0, r0, #6
    str r0, [sp]
    movs r0, #4
    movs r1, #0x40
    movs r2, #0x10
    bl PutSpriteExt
.L080ACA80:
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080ACA88: .4byte 0x08CE4158
.L080ACA8C: .4byte 0x08CE456C
    func_end func_080ACA48

    thumb_func_start func_080ACA90
func_080ACA90: @ 0x080ACA90
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080ACAA0 @ =0x08CE574C
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L080ACAA0: .4byte 0x08CE574C
    func_end func_080ACA90

    thumb_func_start func_080ACAA4
func_080ACAA4: @ 0x080ACAA4
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080ACAB8 @ =0x08CE574C
    bl Proc_Find
    str r4, [r0, #0x58]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080ACAB8: .4byte 0x08CE574C
    func_end func_080ACAA4

    thumb_func_start func_080ACABC
func_080ACABC: @ 0x080ACABC
    push {lr}
    sub sp, #4
    ldr r0, .L080ACAF0 @ =0x08CE45B4
    ldr r3, [r0]
    movs r0, #0x80
    lsls r0, r0, #8
    str r0, [sp]
    movs r0, #4
    movs r1, #0xc
    movs r2, #8
    bl PutSpriteExt
    ldr r0, .L080ACAF4 @ =0x08CE45A8
    ldr r3, [r0]
    movs r0, #0x90
    lsls r0, r0, #8
    str r0, [sp]
    movs r0, #4
    movs r1, #0x18
    movs r2, #0x10
    bl PutSpriteExt
    add sp, #4
    pop {r0}
    bx r0
    .align 2, 0
.L080ACAF0: .4byte 0x08CE45B4
.L080ACAF4: .4byte 0x08CE45A8
    func_end func_080ACABC

    thumb_func_start func_080ACAF8
func_080ACAF8: @ 0x080ACAF8
    push {r4, r5, lr}
    ldr r5, .L080ACB60 @ =gPlaySt
    movs r2, #0x40
    adds r0, r2, #0
    ldrb r1, [r5, #0x14]
    ands r0, r1
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    rsbs r0, r0, #0
    asrs r4, r0, #0x1f
    movs r0, #4
    ands r4, r0
    ldrb r1, [r5, #0x1b]
    cmp r1, #1
    bne .L080ACB1A
    movs r0, #0x10
    orrs r4, r0
.L080ACB1A:
    cmp r1, #2
    bne .L080ACB22
    movs r0, #0x20
    orrs r4, r0
.L080ACB22:
    cmp r1, #3
    bne .L080ACB28
    orrs r4, r2
.L080ACB28:
    movs r0, #1
    orrs r0, r4
    movs r1, #0x18
    bl PutChapterTitlePalette
    adds r0, r4, #0
    movs r1, #0x19
    bl PutChapterTitlePalette
    bl EnablePalSync
    movs r0, #0xac
    lsls r0, r0, #4
    bl PutChapterTitleBG
    movs r4, #0xb4
    lsls r4, r4, #4
    adds r0, r5, #0
    bl GetChapterTitle
    adds r1, r0, #0
    adds r0, r4, #0
    bl PutChapterTitleGfx
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080ACB60: .4byte gPlaySt
    func_end func_080ACAF8

    thumb_func_start func_080ACB64
func_080ACB64: @ 0x080ACB64
    push {r4, r5, lr}
    ldr r0, .L080ACBB4 @ =0x04000006
    ldrh r0, [r0]
    adds r0, #1
    lsls r0, r0, #0x10
    lsrs r5, r0, #0x10
    cmp r5, #0xa0
    bls .L080ACB76
    movs r5, #0
.L080ACB76:
    movs r0, #1
    ands r0, r5
    cmp r0, #0
    bne .L080ACBAE
    cmp r5, #0x63
    bhi .L080ACB98
    ldr r1, .L080ACBB8 @ =0x04000050
    movs r0, #0xc8
    strh r0, [r1]
    ldr r4, .L080ACBBC @ =0x04000054
    movs r0, #0x64
    subs r0, r0, r5
    lsls r0, r0, #4
    movs r1, #0x64
    bl __divsi3
    strh r0, [r4]
.L080ACB98:
    cmp r5, #0
    bne .L080ACBA4
    ldr r0, .L080ACBC0 @ =0x04000012
    ldr r1, .L080ACBC4 @ =gDispIo
    ldrh r1, [r1, #0x1e]
    strh r1, [r0]
.L080ACBA4:
    cmp r5, #0x78
    bne .L080ACBAE
    ldr r1, .L080ACBC0 @ =0x04000012
    movs r0, #4
    strh r0, [r1]
.L080ACBAE:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080ACBB4: .4byte 0x04000006
.L080ACBB8: .4byte 0x04000050
.L080ACBBC: .4byte 0x04000054
.L080ACBC0: .4byte 0x04000012
.L080ACBC4: .4byte gDispIo
    func_end func_080ACB64

    thumb_func_start func_080ACBC8
func_080ACBC8: @ 0x080ACBC8
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #8
    movs r0, #0
    mov r8, r0
    mov r0, sp
    mov r1, r8
    strh r1, [r0]
    ldr r0, .L080ACC34 @ =0x08CE577C
    ldr r1, [r0]
    ldr r2, .L080ACC38 @ =0x01000040
    mov r0, sp
    bl CpuSet
    mov r0, sp
    adds r0, #2
    mov r2, r8
    strh r2, [r0]
    ldr r4, .L080ACC3C @ =0x08CE5774
    ldr r1, [r4]
    ldr r2, .L080ACC40 @ =0x01000142
    bl CpuSet
    ldr r0, [r4]
    bl func_0809F134
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080ACCCE
    ldr r0, [r4]
    ldr r1, .L080ACC44 @ =0x08CE5778
    ldr r1, [r1]
    movs r2, #0xa1
    bl CpuFastSet
    movs r3, #0
    movs r7, #0
.L080ACC14:
    ldr r0, .L080ACC3C @ =0x08CE5774
    ldr r1, [r0]
    adds r2, r1, r7
    movs r1, #3
    ldrb r4, [r2]
    ands r1, r4
    cmp r1, #0
    beq .L080ACCB6
    ldrb r1, [r2, #1]
    cmp r1, #1
    beq .L080ACC4E
    cmp r1, #1
    bgt .L080ACC48
    cmp r1, #0
    beq .L080ACC5A
    b .L080ACC98
    .align 2, 0
.L080ACC34: .4byte 0x08CE577C
.L080ACC38: .4byte 0x01000040
.L080ACC3C: .4byte 0x08CE5774
.L080ACC40: .4byte 0x01000142
.L080ACC44: .4byte 0x08CE5778
.L080ACC48:
    cmp r1, #2
    beq .L080ACC5A
    b .L080ACC98
.L080ACC4E:
    ldr r0, .L080ACC84 @ =gPlaySt
    adds r0, #0x2b
    ldrb r0, [r0]
    ands r1, r0
    cmp r1, #0
    beq .L080ACCB6
.L080ACC5A:
    ldr r5, .L080ACC88 @ =0x08CE577C
    ldr r0, [r5]
    mov r1, r8
    lsls r4, r1, #2
    adds r0, r4, r0
    movs r6, #0
    strb r3, [r0]
    str r3, [sp, #4]
    bl func_080A057C
    movs r2, #1
    adds r1, r2, #0
    ldr r3, [sp, #4]
    lsls r1, r3
    ands r1, r0
    cmp r1, #0
    beq .L080ACC8C
    ldr r0, [r5]
    adds r0, r4, r0
    strb r6, [r0, #1]
    b .L080ACC92
    .align 2, 0
.L080ACC84: .4byte gPlaySt
.L080ACC88: .4byte 0x08CE577C
.L080ACC8C:
    ldr r0, [r5]
    adds r0, r4, r0
    strb r2, [r0, #1]
.L080ACC92:
    movs r2, #1
    add r8, r2
    ldr r0, .L080ACCD8 @ =0x08CE5774
.L080ACC98:
    ldr r1, [r0]
    adds r1, r1, r7
    movs r0, #3
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #1
    bne .L080ACCB6
    ldr r0, .L080ACCDC @ =0x08CE5778
    ldr r1, [r0]
    adds r1, r1, r7
    movs r0, #0xfc
    ldrb r4, [r1]
    ands r0, r4
    adds r0, #2
    strb r0, [r1]
.L080ACCB6:
    adds r7, #0x14
    adds r3, #1
    cmp r3, #0x1f
    ble .L080ACC14
    ldr r0, .L080ACCE0 @ =0x08CE5780
    ldr r0, [r0]
    mov r1, r8
    str r1, [r0]
    ldr r0, .L080ACCDC @ =0x08CE5778
    ldr r0, [r0]
    bl SaveBonusContentData
.L080ACCCE:
    mov r2, r8
    cmp r2, #0
    beq .L080ACCE4
    movs r0, #1
    b .L080ACCE6
    .align 2, 0
.L080ACCD8: .4byte 0x08CE5774
.L080ACCDC: .4byte 0x08CE5778
.L080ACCE0: .4byte 0x08CE5780
.L080ACCE4:
    movs r0, #0
.L080ACCE6:
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_080ACBC8

    thumb_func_start func_080ACCF4
func_080ACCF4: @ 0x080ACCF4
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x10
    adds r5, r0, #0
    ldr r4, .L080ACD90 @ =0x08CE5784
    movs r1, #6
    bl __modsi3
    lsls r0, r0, #4
    ldr r1, [r4]
    adds r1, r1, r0
    mov r8, r1
    lsls r3, r5, #1
    movs r0, #0x1f
    ands r3, r0
    ldr r0, .L080ACD94 @ =0x08CE577C
    ldr r1, [r0]
    lsls r0, r5, #2
    adds r0, r0, r1
    ldrb r1, [r0, #1]
    str r1, [sp, #8]
    movs r2, #0
    ldrsb r2, [r0, r2]
    ldr r0, .L080ACD98 @ =0x08CE5774
    ldr r1, [r0]
    lsls r0, r2, #2
    adds r0, r0, r2
    lsls r6, r0, #2
    adds r1, r1, r6
    ldrb r7, [r1, #2]
    movs r1, #0
    str r1, [sp, #0xc]
    lsls r4, r3, #6
    ldr r0, .L080ACD9C @ =gBg2Tm
    mov sl, r0
    adds r1, r4, #0
    add r1, sl
    mov sb, r1
    mov r0, sb
    movs r1, #0x14
    movs r2, #1
    movs r3, #0
    bl TmFillRect_thm
    mov r0, r8
    bl ClearText
    cmp r5, #0x1f
    bgt .L080ACE22
    ldr r1, .L080ACD98 @ =0x08CE5774
    ldr r0, [r1]
    adds r0, r0, r6
    movs r2, #3
    ldrb r1, [r0]
    ands r2, r1
    cmp r2, #0
    beq .L080ACE22
    cmp r2, #1
    bne .L080ACD74
    movs r1, #4
    str r1, [sp, #0xc]
.L080ACD74:
    ldr r1, [sp, #8]
    cmp r1, #0
    bne .L080ACD7E
    movs r1, #1
    str r1, [sp, #0xc]
.L080ACD7E:
    ldrb r0, [r0, #1]
    cmp r0, #0
    blt .L080ACE1C
    cmp r0, #1
    ble .L080ACDA0
    cmp r0, #2
    beq .L080ACDEE
    b .L080ACE1C
    .align 2, 0
.L080ACD90: .4byte 0x08CE5784
.L080ACD94: .4byte 0x08CE577C
.L080ACD98: .4byte 0x08CE5774
.L080ACD9C: .4byte gBg2Tm
.L080ACDA0:
    adds r0, r7, #0
    bl GetItemName
    mov r1, sl
    adds r1, #4
    adds r1, r4, r1
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    mov r0, r8
    ldr r2, [sp, #0xc]
    movs r3, #0
    bl PutDrawText
    mov r0, sl
    adds r0, #0x16
    adds r5, r4, r0
    ldr r4, [sp, #0xc]
    cmp r4, #0
    bne .L080ACDCA
    movs r4, #2
.L080ACDCA:
    adds r0, r7, #0
    bl GetItemMaxUses
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r4, #0
    bl PutNumberOrBlank
    adds r0, r7, #0
    bl GetItemIconId
    adds r1, r0, #0
    movs r2, #0x80
    lsls r2, r2, #7
    mov r0, sb
    bl PutIcon
    b .L080ACE1C
.L080ACDEE:
    adds r0, r7, #0
    bl GetItemName
    mov r1, sl
    adds r1, #4
    adds r1, r4, r1
    movs r2, #0
    str r2, [sp]
    str r0, [sp, #4]
    mov r0, r8
    ldr r2, [sp, #0xc]
    movs r3, #0
    bl PutDrawText
    adds r0, r7, #0
    bl GetItemIconId
    adds r1, r0, #0
    movs r2, #0x80
    lsls r2, r2, #7
    mov r0, sb
    bl PutIcon
.L080ACE1C:
    movs r0, #4
    bl EnableBgSync
.L080ACE22:
    add sp, #0x10
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080ACCF4

    thumb_func_start func_080ACE34
func_080ACE34: @ 0x080ACE34
    push {r4, r5, lr}
    ldr r1, .L080ACE5C @ =0x08CE577C
    lsls r0, r0, #2
    ldr r4, [r1]
    adds r4, r4, r0
    movs r5, #0
    ldrsb r5, [r4, r5]
    bl func_080A057C
    adds r1, r0, #0
    movs r0, #1
    lsls r0, r5
    orrs r0, r1
    bl func_080A0588
    movs r0, #0
    strb r0, [r4, #1]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080ACE5C: .4byte 0x08CE577C
    func_end func_080ACE34

    thumb_func_start func_080ACE60
func_080ACE60: @ 0x080ACE60
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    movs r4, #0
    movs r7, #0
    ldr r0, .L080ACEC4 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #2
    bne .L080ACE76
    movs r7, #1
.L080ACE76:
    cmp r0, #3
    bne .L080ACE7C
    movs r7, #2
.L080ACE7C:
    bl ResetUnitSprites
    movs r5, #1
    adds r6, #0x2b
    mov r8, r6
    ldr r6, .L080ACEC8 @ =0x08CE5788
.L080ACE88:
    adds r0, r5, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L080ACEEA
    ldr r3, [r2]
    cmp r3, #0
    beq .L080ACEEA
    ldr r0, [r2, #0xc]
    ldr r1, .L080ACECC @ =0x00010004
    ands r0, r1
    cmp r0, #0
    bne .L080ACEEA
    cmp r7, #0
    beq .L080ACED0
    ldrb r0, [r3, #4]
    cmp r0, r7
    bne .L080ACED0
    ldr r0, [r6]
    lsls r1, r4, #3
    adds r1, r1, r0
    str r2, [r1, #4]
    adds r4, #1
    adds r0, r2, #0
    bl GetUnitSMSId
    bl UseUnitSprite
    b .L080ACEEA
    .align 2, 0
.L080ACEC4: .4byte gPlaySt
.L080ACEC8: .4byte 0x08CE5788
.L080ACECC: .4byte 0x00010004
.L080ACED0:
    ldrb r3, [r3, #4]
    cmp r3, #0x28
    bne .L080ACEEA
    ldr r0, [r6]
    lsls r1, r4, #3
    adds r1, r1, r0
    str r2, [r1, #4]
    adds r4, #1
    adds r0, r2, #0
    bl GetUnitSMSId
    bl UseUnitSprite
.L080ACEEA:
    adds r5, #1
    cmp r5, #0x3f
    ble .L080ACE88
    mov r0, r8
    strb r4, [r0]
    bl ApplyUnitSpritePalettes
    bl ForceSyncUnitSpriteSheet
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080ACE60

    thumb_func_start func_080ACF08
func_080ACF08: @ 0x080ACF08
    push {r4, lr}
    sub sp, #4
    movs r0, #0
    str r0, [sp]
    movs r0, #6
    movs r1, #6
    movs r2, #0x12
    movs r3, #0xc
    bl DrawUiFrame2
    movs r0, #1
    str r0, [sp]
    movs r0, #0x12
    movs r1, #0x11
    movs r2, #0xa
    movs r3, #3
    bl DrawUiFrame2
    ldr r4, .L080ACF58 @ =0x02023112
    bl GetGold
    adds r2, r0, #0
    adds r0, r4, #0
    movs r1, #2
    bl PutNumber
    adds r4, #2
    adds r0, r4, #0
    movs r1, #3
    movs r2, #0x1e
    bl PutSpecialChar
    movs r0, #3
    bl EnableBgSync
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080ACF58: .4byte 0x02023112
    func_end func_080ACF08

    thumb_func_start func_080ACF5C
func_080ACF5C: @ 0x080ACF5C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    adds r6, r0, #0
    movs r0, #0
    bl InitBgs
    ldr r0, .L080AD17C @ =0x0840F9A0
    movs r1, #0xc0
    lsls r1, r1, #1
    movs r2, #0x60
    bl ApplyPaletteExt
    ldr r0, .L080AD180 @ =0x08418E44
    ldr r1, .L080AD184 @ =0x06008000
    bl Decompress
    ldr r0, .L080AD188 @ =gBg3Tm
    ldr r1, .L080AD18C @ =0x0840FA00
    movs r2, #0xc0
    lsls r2, r2, #8
    bl TmApplyTsa_thm
    movs r0, #8
    bl EnableBgSync
    bl UnpackUiWindowFrameGraphics
    bl ResetText
    bl InitIcons
    movs r0, #4
    bl ApplyIconPalettes
    bl ApplySystemObjectsGraphics
    bl func_080ACAF8
    bl func_080ACF08
    ldr r0, .L080AD190 @ =gDispIo
    mov ip, r0
    movs r0, #0x21
    rsbs r0, r0, #0
    mov r1, ip
    ldrb r1, [r1, #1]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x7f
    ands r0, r1
    mov r2, ip
    strb r0, [r2, #1]
    mov r5, ip
    adds r5, #0x35
    movs r1, #1
    ldrb r0, [r5]
    orrs r0, r1
    movs r4, #2
    orrs r0, r4
    movs r2, #4
    orrs r0, r2
    movs r3, #8
    orrs r0, r3
    movs r2, #0x10
    orrs r0, r2
    strb r0, [r5]
    adds r5, #1
    ldrb r0, [r5]
    orrs r1, r0
    orrs r1, r4
    movs r0, #5
    rsbs r0, r0, #0
    ands r1, r0
    orrs r1, r3
    orrs r1, r2
    strb r1, [r5]
    mov r1, ip
    adds r1, #0x2f
    movs r0, #0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x38
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x88
    strb r0, [r1]
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    mov r2, ip
    ldrb r2, [r2, #0xc]
    ands r0, r2
    mov r3, ip
    strb r0, [r3, #0xc]
    adds r0, r1, #0
    ldrb r2, [r3, #0x10]
    ands r0, r2
    orrs r0, r4
    strb r0, [r3, #0x10]
    ldrb r3, [r3, #0x14]
    ands r1, r3
    mov r0, ip
    strb r1, [r0, #0x14]
    movs r0, #3
    mov r1, ip
    ldrb r1, [r1, #0x18]
    orrs r0, r1
    mov r2, ip
    strb r0, [r2, #0x18]
    bl func_080ACBC8
    movs r5, #0
    ldr r0, .L080AD194 @ =0x08CE5780
    ldr r0, [r0]
    ldr r0, [r0]
    cmp r5, r0
    bge .L080AD086
    ldr r7, .L080AD198 @ =0x08CE5784
.L080AD058:
    lsls r0, r5, #4
    ldr r4, [r7]
    adds r4, r4, r0
    adds r0, r4, #0
    movs r1, #7
    bl InitText
    adds r4, #8
    adds r0, r4, #0
    movs r1, #0xa
    bl InitText
    adds r0, r5, #0
    bl func_080ACCF4
    adds r5, #1
    cmp r5, #5
    bgt .L080AD086
    ldr r0, .L080AD194 @ =0x08CE5780
    ldr r0, [r0]
    ldr r0, [r0]
    cmp r5, r0
    blt .L080AD058
.L080AD086:
    adds r3, r6, #0
    adds r3, #0x29
    str r3, [sp]
    movs r0, #0x2e
    adds r0, r0, r6
    mov sl, r0
    movs r1, #0x2a
    adds r1, r1, r6
    mov r8, r1
    movs r2, #0x2b
    adds r2, r2, r6
    mov sb, r2
    ldr r7, .L080AD198 @ =0x08CE5784
    movs r4, #0x60
    movs r5, #1
.L080AD0A4:
    ldr r0, [r7]
    adds r0, r0, r4
    movs r1, #6
    bl InitText
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bge .L080AD0A4
    movs r5, #2
    ldr r0, .L080AD198 @ =0x08CE5784
    ldr r0, [r0]
    adds r0, #0x70
    movs r1, #0xf
    bl InitText
    ldr r0, .L080AD19C @ =func_080ACABC
    adds r1, r6, #0
    bl StartParallelWorker
    movs r0, #2
    bl EnableBgSync
    ldr r0, .L080AD1A0 @ =func_080ACB64
    bl SetOnHBlankA
    movs r0, #0
    ldr r3, [sp]
    strb r0, [r3]
    movs r1, #0
    strh r0, [r6, #0x2c]
    mov r2, sl
    strb r1, [r2]
    mov r3, r8
    strb r1, [r3]
    mov r1, sb
    strb r5, [r1]
    str r0, [r6, #0x34]
    ldr r1, .L080AD1A4 @ =0x0000FFC0
    ldrh r2, [r6, #0x2c]
    subs r2, #0x38
    movs r0, #0xff
    ands r2, r0
    movs r0, #2
    bl SetBgOffset
    adds r0, r6, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    ldr r2, [sp]
    ldrb r2, [r2]
    lsls r1, r2, #4
    movs r3, #0x2c
    ldrsh r0, [r6, r3]
    subs r0, #0x38
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x40
    movs r2, #0xd
    bl ShowSysHandCursor
    adds r0, r6, #0
    bl StartGreenText
    adds r0, r6, #0
    bl StartMenuScrollBar
    movs r0, #0xb0
    movs r1, #0x44
    bl PutMenuScrollBarAt
    movs r0, #0x80
    lsls r0, r0, #2
    movs r1, #2
    bl InitMenuScrollBarImg
    ldrh r1, [r6, #0x2c]
    ldr r0, .L080AD194 @ =0x08CE5780
    ldr r0, [r0]
    ldrh r2, [r0]
    movs r0, #7
    movs r3, #5
    bl UpdateMenuScrollBarConfig
    adds r0, r6, #0
    bl StartUiCursorHand
    adds r0, r6, #0
    bl func_080ACE60
    ldr r0, .L080AD1A8 @ =0x06013800
    movs r1, #5
    bl LoadHelpBoxGfx
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AD17C: .4byte 0x0840F9A0
.L080AD180: .4byte 0x08418E44
.L080AD184: .4byte 0x06008000
.L080AD188: .4byte gBg3Tm
.L080AD18C: .4byte 0x0840FA00
.L080AD190: .4byte gDispIo
.L080AD194: .4byte 0x08CE5780
.L080AD198: .4byte 0x08CE5784
.L080AD19C: .4byte func_080ACABC
.L080AD1A0: .4byte func_080ACB64
.L080AD1A4: .4byte 0x0000FFC0
.L080AD1A8: .4byte 0x06013800
    func_end func_080ACF5C

    thumb_func_start func_080AD1AC
func_080AD1AC: @ 0x080AD1AC
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r5, r0, #0
    adds r6, r5, #0
    adds r6, #0x29
    ldrb r4, [r6]
    movs r0, #0x2e
    adds r0, r0, r5
    mov r8, r0
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080AD1CC
    b .L080AD3B6
.L080AD1CC:
    ldr r0, .L080AD208 @ =gpKeySt
    ldr r2, [r0]
    ldrh r1, [r2, #8]
    movs r7, #1
    adds r0, r7, #0
    ands r0, r1
    cmp r0, #0
    beq .L080AD2C0
    ldr r0, .L080AD20C @ =0x08CE577C
    ldr r1, [r0]
    lsls r0, r4, #2
    adds r0, r0, r1
    movs r4, #0
    ldrsb r4, [r0, r4]
    bl func_080A057C
    adds r1, r7, #0
    lsls r1, r4
    ands r1, r0
    cmp r1, #0
    beq .L080AD214
    movs r1, #1
    rsbs r1, r1, #0
    ldr r2, .L080AD210 @ =0x00000763
    adds r0, r1, #0
    adds r3, r5, #0
    bl func_080AACB8
    b .L080AD402
    .align 2, 0
.L080AD208: .4byte gpKeySt
.L080AD20C: .4byte 0x08CE577C
.L080AD210: .4byte 0x00000763
.L080AD214:
    adds r0, r5, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    cmp r0, #0
    beq .L080AD2A4
    ldr r7, .L080AD23C @ =0x08CE5774
    ldr r1, [r7]
    lsls r0, r4, #2
    adds r0, r0, r4
    lsls r4, r0, #2
    adds r1, r1, r4
    ldrb r0, [r1, #1]
    cmp r0, #0
    bge .L080AD232
    b .L080AD402
.L080AD232:
    cmp r0, #1
    ble .L080AD240
    cmp r0, #2
    beq .L080AD268
    b .L080AD402
    .align 2, 0
.L080AD23C: .4byte 0x08CE5774
.L080AD240:
    adds r0, r5, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L080AD260 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L080AD256
    b .L080AD402
.L080AD256:
    ldr r0, .L080AD264 @ =0x0000038A
    bl m4aSongNumStart
    b .L080AD402
    .align 2, 0
.L080AD260: .4byte gPlaySt
.L080AD264: .4byte 0x0000038A
.L080AD268:
    ldrb r1, [r1, #2]
    cmp r1, #0x97
    bne .L080AD274
    ldr r0, .L080AD29C @ =0x00000BB8
    bl AddGold
.L080AD274:
    ldr r0, [r7]
    adds r0, r0, r4
    ldrb r0, [r0, #2]
    cmp r0, #0x98
    bne .L080AD284
    ldr r0, .L080AD2A0 @ =0x00001388
    bl AddGold
.L080AD284:
    ldrb r0, [r6]
    bl func_080ACE34
    ldrb r0, [r6]
    bl func_080ACCF4
    adds r0, r5, #0
    movs r1, #2
    bl Proc_Goto
    b .L080AD402
    .align 2, 0
.L080AD29C: .4byte 0x00000BB8
.L080AD2A0: .4byte 0x00001388
.L080AD2A4:
    ldr r0, .L080AD2BC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L080AD2B2
    b .L080AD402
.L080AD2B2:
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L080AD402
    .align 2, 0
.L080AD2BC: .4byte gPlaySt
.L080AD2C0:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080AD2EC
    adds r0, r5, #0
    bl Proc_Break
    ldr r0, .L080AD2E4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L080AD2DC
    b .L080AD402
.L080AD2DC:
    ldr r0, .L080AD2E8 @ =0x0000038B
    bl m4aSongNumStart
    b .L080AD402
    .align 2, 0
.L080AD2E4: .4byte gPlaySt
.L080AD2E8: .4byte 0x0000038B
.L080AD2EC:
    ldrh r1, [r2, #6]
    movs r0, #0x40
    ands r0, r1
    cmp r0, #0
    beq .L080AD2F8
    subs r4, #1
.L080AD2F8:
    movs r0, #0x80
    ands r0, r1
    cmp r0, #0
    beq .L080AD302
    adds r4, #1
.L080AD302:
    ldrb r0, [r6]
    cmp r0, r4
    beq .L080AD3A8
    cmp r4, #0
    blt .L080AD402
    ldr r0, .L080AD34C @ =0x08CE5780
    ldr r0, [r0]
    ldr r0, [r0]
    cmp r4, r0
    bge .L080AD402
    ldr r0, .L080AD350 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AD328
    ldr r0, .L080AD354 @ =0x00000386
    bl m4aSongNumStart
.L080AD328:
    strb r4, [r6]
    ldrb r2, [r6]
    lsls r1, r2, #4
    movs r3, #0x2c
    ldrsh r0, [r5, r3]
    cmp r1, r0
    bne .L080AD358
    cmp r2, #0
    beq .L080AD358
    movs r0, #0xff
    mov r4, r8
    strb r0, [r4]
    ldrb r0, [r6]
    subs r0, #1
    bl func_080ACCF4
    b .L080AD3A8
    .align 2, 0
.L080AD34C: .4byte 0x08CE5780
.L080AD350: .4byte gPlaySt
.L080AD354: .4byte 0x00000386
.L080AD358:
    adds r0, r5, #0
    adds r0, #0x29
    ldrb r3, [r0]
    lsls r1, r3, #4
    movs r4, #0x2c
    ldrsh r2, [r5, r4]
    subs r1, r1, r2
    adds r2, r0, #0
    cmp r1, #0x40
    bne .L080AD390
    ldr r0, .L080AD38C @ =0x08CE5780
    ldr r0, [r0]
    ldr r0, [r0]
    subs r0, #1
    cmp r3, r0
    bge .L080AD390
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #1
    strb r0, [r1]
    ldrb r0, [r2]
    adds r0, #1
    bl func_080ACCF4
    b .L080AD3A8
    .align 2, 0
.L080AD38C: .4byte 0x08CE5780
.L080AD390:
    ldrb r2, [r2]
    lsls r1, r2, #4
    movs r2, #0x2c
    ldrsh r0, [r5, r2]
    subs r0, #0x38
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x40
    movs r2, #0xd
    bl ShowSysHandCursor
.L080AD3A8:
    adds r0, r5, #0
    adds r0, #0x2e
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080AD402
.L080AD3B6:
    adds r1, r5, #0
    adds r1, #0x2e
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    bge .L080AD3C8
    ldrh r0, [r5, #0x2c]
    subs r0, #4
    strh r0, [r5, #0x2c]
.L080AD3C8:
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    ble .L080AD3D6
    ldrh r0, [r5, #0x2c]
    adds r0, #4
    strh r0, [r5, #0x2c]
.L080AD3D6:
    movs r0, #0xf
    ldrh r3, [r5, #0x2c]
    ands r0, r3
    cmp r0, #0
    bne .L080AD3E2
    strb r0, [r1]
.L080AD3E2:
    ldr r1, .L080AD40C @ =0x0000FFC0
    ldrh r2, [r5, #0x2c]
    subs r2, #0x38
    movs r0, #0xff
    ands r2, r0
    movs r0, #2
    bl SetBgOffset
    ldrh r1, [r5, #0x2c]
    ldr r0, .L080AD410 @ =0x08CE5780
    ldr r0, [r0]
    ldrh r2, [r0]
    movs r0, #7
    movs r3, #5
    bl UpdateMenuScrollBarConfig
.L080AD402:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AD40C: .4byte 0x0000FFC0
.L080AD410: .4byte 0x08CE5780
    func_end func_080AD1AC

    thumb_func_start func_080AD414
func_080AD414: @ 0x080AD414
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r6, r0, #0
    movs r5, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    cmp r5, r0
    bge .L080AD476
    movs r4, #0x30
.L080AD426:
    ldr r0, .L080AD450 @ =0x08CE5788
    ldr r1, [r0]
    lsls r0, r5, #3
    adds r0, r0, r1
    ldr r1, [r0, #4]
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L080AD454
    ldr r0, [r1, #4]
    ldrb r0, [r0, #4]
    str r0, [sp]
    movs r0, #0
    movs r1, #0x58
    adds r2, r4, #0
    movs r3, #0xc4
    lsls r3, r3, #8
    bl func_0802619C
    b .L080AD468
    .align 2, 0
.L080AD450: .4byte 0x08CE5788
.L080AD454:
    ldr r0, [r1, #4]
    ldrb r0, [r0, #4]
    str r0, [sp]
    movs r0, #0
    movs r1, #0x58
    adds r2, r4, #0
    movs r3, #0xf4
    lsls r3, r3, #8
    bl func_0802619C
.L080AD468:
    adds r4, #0x10
    adds r5, #1
    adds r0, r6, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    cmp r5, r0
    blt .L080AD426
.L080AD476:
    bl func_08025518
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080AD414

    thumb_func_start func_080AD484
func_080AD484: @ 0x080AD484
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x34]
    cmp r0, #0
    beq .L080AD496
    bl Proc_End
    movs r0, #0
    str r0, [r4, #0x34]
.L080AD496:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080AD484

    thumb_func_start func_080AD49C
func_080AD49C: @ 0x080AD49C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    str r0, [sp, #4]
    ldr r0, .L080AD5AC @ =0x08CE5784
    ldr r0, [r0]
    adds r6, r0, #0
    adds r6, #0x60
    ldr r0, [sp, #4]
    adds r0, #0x2b
    ldrb r5, [r0]
    lsls r4, r5, #1
    adds r3, r4, #2
    movs r0, #1
    str r0, [sp]
    movs r0, #0xa
    movs r1, #5
    movs r2, #0xb
    bl DrawUiFrame2
    ldr r3, .L080AD5B0 @ =gDispIo
    movs r0, #0x20
    ldrb r1, [r3, #1]
    orrs r0, r1
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r3, #1]
    adds r2, r3, #0
    adds r2, #0x34
    movs r0, #1
    ldrb r1, [r2]
    orrs r0, r1
    movs r1, #2
    orrs r0, r1
    movs r1, #5
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r2]
    adds r1, r3, #0
    adds r1, #0x2d
    movs r0, #0x50
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x28
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xa8
    strb r0, [r1]
    adds r4, #7
    lsls r4, r4, #3
    adds r0, r3, #0
    adds r0, #0x30
    strb r4, [r0]
    ldr r0, [sp, #4]
    adds r0, #0x29
    ldrb r0, [r0]
    lsls r2, r0, #4
    ldr r3, [sp, #4]
    movs r1, #0x2c
    ldrsh r0, [r3, r1]
    subs r0, #0x38
    subs r2, r2, r0
    movs r0, #0
    movs r1, #0x40
    movs r3, #1
    bl SetUiCursorHandConfig
    ldr r0, [sp, #4]
    adds r0, #0x2a
    ldrb r0, [r0]
    lsls r1, r0, #4
    adds r1, #0x30
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x58
    movs r2, #8
    bl ShowSysHandCursor
    cmp r5, #0
    beq .L080AD63A
    ldr r0, .L080AD5B4 @ =0x02022C7A
    movs r3, #0xc6
    lsls r3, r3, #1
    adds r3, r0, r3
    str r3, [sp, #8]
    movs r1, #0xc0
    lsls r1, r1, #1
    adds r1, r1, r0
    mov sl, r1
    movs r3, #0
    mov r8, r3
    mov sb, r5
.L080AD566:
    movs r7, #0
    ldr r1, .L080AD5B8 @ =0x08CE5788
    ldr r0, [r1]
    add r0, r8
    ldr r4, [r0, #4]
    adds r0, r6, #0
    bl ClearText
    adds r0, r6, #0
    movs r1, #0
    bl Text_SetCursor
    ldr r0, [r4]
    ldrb r0, [r0, #4]
    cmp r0, #0x28
    bne .L080AD5C0
    bl func_0802E770
    adds r5, r0, #0
    cmp r5, #0x64
    bne .L080AD592
    movs r7, #1
.L080AD592:
    adds r0, r6, #0
    movs r1, #0
    adds r2, r7, #0
    bl Text_SetParams
    ldr r0, .L080AD5BC @ =0x0000125A
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r6, #0
    bl Text_DrawString
    b .L080AD5E8
    .align 2, 0
.L080AD5AC: .4byte 0x08CE5784
.L080AD5B0: .4byte gDispIo
.L080AD5B4: .4byte 0x02022C7A
.L080AD5B8: .4byte 0x08CE5788
.L080AD5BC: .4byte 0x0000125A
.L080AD5C0:
    adds r0, r4, #0
    bl GetUnitItemCount
    adds r5, r0, #0
    cmp r5, #5
    bne .L080AD5CE
    movs r7, #1
.L080AD5CE:
    adds r0, r6, #0
    movs r1, #0
    adds r2, r7, #0
    bl Text_SetParams
    ldr r0, [r4]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r6, #0
    bl Text_DrawString
.L080AD5E8:
    cmp r7, #0
    bne .L080AD5FC
    ldr r3, .L080AD5F8 @ =0x08CE5788
    ldr r0, [r3]
    add r0, r8
    movs r1, #1
    b .L080AD604
    .align 2, 0
.L080AD5F8: .4byte 0x08CE5788
.L080AD5FC:
    ldr r1, .L080AD658 @ =0x08CE5788
    ldr r0, [r1]
    add r0, r8
    movs r1, #0
.L080AD604:
    strb r1, [r0]
    adds r0, r6, #0
    mov r1, sl
    bl PutText
    movs r1, #1
    cmp r7, #0
    bne .L080AD616
    movs r1, #2
.L080AD616:
    ldr r0, [sp, #8]
    adds r2, r5, #0
    bl PutNumber
    adds r6, #8
    ldr r3, [sp, #8]
    adds r3, #0x80
    str r3, [sp, #8]
    movs r0, #0x80
    add sl, r0
    movs r1, #8
    add r8, r1
    movs r3, #1
    rsbs r3, r3, #0
    add sb, r3
    mov r0, sb
    cmp r0, #0
    bne .L080AD566
.L080AD63A:
    ldr r0, .L080AD65C @ =func_080AD414
    ldr r1, [sp, #4]
    bl StartParallelWorker
    ldr r1, [sp, #4]
    str r0, [r1, #0x34]
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AD658: .4byte 0x08CE5788
.L080AD65C: .4byte func_080AD414
    func_end func_080AD49C

    thumb_func_start func_080AD660
func_080AD660: @ 0x080AD660
    push {r4, r5, r6, r7, lr}
    adds r2, r0, #0
    adds r2, #0x2a
    ldr r1, .L080AD6A0 @ =0x08CE5788
    ldr r1, [r1]
    ldrb r2, [r2]
    lsls r3, r2, #3
    adds r3, r3, r1
    ldr r7, [r3, #4]
    ldr r2, .L080AD6A4 @ =0x08CE577C
    adds r6, r0, #0
    adds r6, #0x29
    ldrb r4, [r6]
    lsls r1, r4, #2
    ldr r0, [r2]
    adds r0, r0, r1
    movs r2, #0
    ldrsb r2, [r0, r2]
    ldr r0, .L080AD6A8 @ =0x08CE5774
    ldr r1, [r0]
    lsls r0, r2, #2
    adds r0, r0, r2
    lsls r0, r0, #2
    adds r1, r1, r0
    ldrb r5, [r1, #2]
    movs r0, #0
    ldrsb r0, [r3, r0]
    cmp r0, #0
    bne .L080AD6AC
    movs r0, #0
    b .L080AD6DC
    .align 2, 0
.L080AD6A0: .4byte 0x08CE5788
.L080AD6A4: .4byte 0x08CE577C
.L080AD6A8: .4byte 0x08CE5774
.L080AD6AC:
    adds r0, r4, #0
    bl func_080ACE34
    ldrb r0, [r6]
    bl func_080ACCF4
    ldr r0, [r7]
    ldrb r0, [r0, #4]
    cmp r0, #0x28
    bne .L080AD6CC
    adds r0, r5, #0
    bl MakeNewItem
    bl func_0802E790
    b .L080AD6DA
.L080AD6CC:
    adds r0, r5, #0
    bl MakeNewItem
    adds r1, r0, #0
    adds r0, r7, #0
    bl UnitAddItem
.L080AD6DA:
    movs r0, #1
.L080AD6DC:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_080AD660

    thumb_func_start func_080AD6E4
func_080AD6E4: @ 0x080AD6E4
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r6, r5, #0
    adds r6, #0x2a
    ldrb r4, [r6]
    ldr r0, .L080AD714 @ =gpKeySt
    ldr r2, [r0]
    ldrh r1, [r2, #8]
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L080AD72C
    adds r0, r5, #0
    bl func_080AD660
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AD718
    adds r0, r5, #0
    movs r1, #2
    bl Proc_Goto
    b .L080AD7A6
    .align 2, 0
.L080AD714: .4byte gpKeySt
.L080AD718:
    movs r1, #1
    rsbs r1, r1, #0
    ldr r2, .L080AD728 @ =0x00000764
    adds r0, r1, #0
    adds r3, r5, #0
    bl func_080AACB8
    b .L080AD7A6
    .align 2, 0
.L080AD728: .4byte 0x00000764
.L080AD72C:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080AD758
    adds r0, r5, #0
    bl Proc_Break
    ldr r0, .L080AD750 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AD7A6
    ldr r0, .L080AD754 @ =0x0000038B
    bl m4aSongNumStart
    b .L080AD7A6
    .align 2, 0
.L080AD750: .4byte gPlaySt
.L080AD754: .4byte 0x0000038B
.L080AD758:
    ldrh r1, [r2, #6]
    movs r0, #0x40
    ands r0, r1
    cmp r0, #0
    beq .L080AD764
    subs r4, #1
.L080AD764:
    movs r0, #0x80
    ands r0, r1
    cmp r0, #0
    beq .L080AD76E
    adds r4, #1
.L080AD76E:
    ldrb r0, [r6]
    cmp r4, r0
    beq .L080AD7A6
    cmp r4, #0
    blt .L080AD7A6
    adds r0, r5, #0
    adds r0, #0x2b
    ldrb r0, [r0]
    cmp r4, r0
    bge .L080AD7A6
    ldr r0, .L080AD7AC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AD794
    ldr r0, .L080AD7B0 @ =0x00000386
    bl m4aSongNumStart
.L080AD794:
    strb r4, [r6]
    lsls r1, r4, #4
    adds r1, #0x30
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x58
    movs r2, #8
    bl ShowSysHandCursor
.L080AD7A6:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080AD7AC: .4byte gPlaySt
.L080AD7B0: .4byte 0x00000386
    func_end func_080AD6E4

    thumb_func_start func_080AD7B4
func_080AD7B4: @ 0x080AD7B4
    push {r4, lr}
    adds r4, r0, #0
    bl func_080AD484
    ldr r2, .L080AD814 @ =gDispIo
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r2, #1]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r2, #1]
    ldr r0, .L080AD818 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080AD81C @ =gBg0Tm
    movs r1, #0
    bl TmFill
    bl func_080ACF08
    movs r0, #3
    bl EnableBgSync
    movs r0, #0
    bl DisableUiCursorHand
    adds r0, r4, #0
    adds r0, #0x29
    ldrb r0, [r0]
    lsls r1, r0, #4
    movs r2, #0x2c
    ldrsh r0, [r4, r2]
    subs r0, #0x38
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x40
    movs r2, #0xd
    bl ShowSysHandCursor
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080AD814: .4byte gDispIo
.L080AD818: .4byte gBg1Tm
.L080AD81C: .4byte gBg0Tm
    func_end func_080AD7B4

    thumb_func_start func_080AD820
func_080AD820: @ 0x080AD820
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x34
    adds r4, r0, #0
    adds r6, r4, #0
    adds r6, #0x29
    ldr r0, .L080AD96C @ =0x08CE577C
    ldr r1, [r0]
    ldrb r2, [r6]
    lsls r0, r2, #2
    adds r0, r0, r1
    movs r2, #0
    ldrsb r2, [r0, r2]
    ldr r0, .L080AD970 @ =0x08CE5774
    ldr r1, [r0]
    lsls r0, r2, #2
    adds r0, r0, r2
    lsls r0, r0, #2
    str r0, [sp, #0x30]
    adds r1, r1, r0
    ldrb r1, [r1, #2]
    str r1, [sp, #0x2c]
    ldr r0, .L080AD974 @ =0x08CE5784
    ldr r0, [r0]
    adds r5, r0, #0
    adds r5, #0x70
    ldr r2, .L080AD978 @ =gDispIo
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r2, #1]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r2, #1]
    ldr r2, .L080AD97C @ =gBg0Tm
    mov sl, r2
    mov r0, sl
    movs r1, #0
    bl TmFill
    ldr r0, .L080AD980 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    bl func_080ACF08
    movs r0, #3
    bl EnableBgSync
    adds r0, r4, #0
    bl func_080AD484
    bl ReadLastGameSaveId
    bl WriteGameSave
    movs r0, #0
    str r0, [r4, #0x30]
    bl DisableUiCursorHand
    ldrb r6, [r6]
    lsls r1, r6, #4
    movs r2, #0x2c
    ldrsh r0, [r4, r2]
    subs r0, #0x38
    subs r1, r1, r0
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x40
    movs r2, #0xd
    bl ShowSysHandCursor
    adds r0, r5, #0
    bl ClearText
    adds r0, r5, #0
    movs r1, #0
    movs r2, #0
    bl Text_SetParams
    adds r0, r5, #0
    movs r1, #0
    bl Text_SetCursor
    ldr r0, .L080AD984 @ =0x000010B3
    add r1, sp, #0xc
    bl DecodeMsgInBuffer
    adds r7, r0, #0
    ldr r0, [sp, #0x2c]
    movs r1, #0
    bl GetItemNameWithArticle
    mov r8, r0
    adds r0, r7, #0
    bl GetStringTextLen
    adds r4, r0, #0
    mov r0, r8
    bl GetStringTextLen
    adds r0, r4, r0
    adds r4, r0, #7
    cmp r4, #0
    bge .L080AD8FE
    adds r4, #7
.L080AD8FE:
    asrs r4, r4, #3
    adds r0, r4, #4
    mov sb, r0
    lsrs r0, r0, #0x1f
    add r0, sb
    asrs r0, r0, #1
    movs r1, #0xf
    subs r6, r1, r0
    adds r0, r5, #0
    adds r1, r7, #0
    bl Text_DrawString
    adds r0, r5, #0
    movs r1, #2
    bl Text_SetColor
    adds r0, r5, #0
    mov r1, r8
    bl Text_DrawString
    lsls r1, r6, #1
    ldr r0, .L080AD988 @ =0x00000282
    add r0, sl
    adds r1, r1, r0
    adds r0, r5, #0
    bl PutText
    adds r4, #5
    adds r4, r6, r4
    lsls r4, r4, #1
    movs r0, #0x9e
    lsls r0, r0, #2
    add r0, sl
    adds r4, r4, r0
    ldr r0, [sp, #0x2c]
    bl GetItemIconId
    adds r1, r0, #0
    movs r2, #0x80
    lsls r2, r2, #7
    adds r0, r4, #0
    bl PutIcon
    ldr r1, .L080AD970 @ =0x08CE5774
    ldr r0, [r1]
    ldr r2, [sp, #0x30]
    adds r0, r0, r2
    ldrb r0, [r0, #1]
    cmp r0, #0
    blt .L080AD9BA
    cmp r0, #1
    ble .L080AD98C
    cmp r0, #2
    beq .L080AD9A8
    b .L080AD9BA
    .align 2, 0
.L080AD96C: .4byte 0x08CE577C
.L080AD970: .4byte 0x08CE5774
.L080AD974: .4byte 0x08CE5784
.L080AD978: .4byte gDispIo
.L080AD97C: .4byte gBg0Tm
.L080AD980: .4byte gBg1Tm
.L080AD984: .4byte 0x000010B3
.L080AD988: .4byte 0x00000282
.L080AD98C:
    ldr r0, .L080AD9A0 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AD9BA
    ldr r0, .L080AD9A4 @ =0x0000037A
    bl m4aSongNumStart
    b .L080AD9BA
    .align 2, 0
.L080AD9A0: .4byte gPlaySt
.L080AD9A4: .4byte 0x0000037A
.L080AD9A8:
    ldr r0, .L080ADA48 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AD9BA
    movs r0, #0xb9
    bl m4aSongNumStart
.L080AD9BA:
    ldr r0, .L080ADA4C @ =gBg1Tm
    movs r1, #3
    str r1, [sp]
    movs r1, #0
    str r1, [sp, #4]
    movs r1, #1
    str r1, [sp, #8]
    adds r1, r6, #0
    movs r2, #0xa
    mov r3, sb
    bl PutUiWindowFrame
    ldr r0, .L080ADA50 @ =gDispIo
    mov ip, r0
    movs r0, #0x20
    mov r1, ip
    ldrb r1, [r1, #1]
    orrs r0, r1
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x7f
    ands r0, r1
    mov r2, ip
    strb r0, [r2, #1]
    adds r2, #0x34
    movs r0, #1
    ldrb r1, [r2]
    orrs r0, r1
    movs r1, #2
    orrs r0, r1
    movs r1, #5
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x11
    rsbs r1, r1, #0
    ands r0, r1
    strb r0, [r2]
    lsls r0, r6, #3
    mov r1, ip
    adds r1, #0x2d
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x50
    strb r0, [r1]
    mov r2, sb
    adds r0, r6, r2
    lsls r0, r0, #3
    subs r1, #5
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x68
    strb r0, [r1]
    movs r0, #3
    bl EnableBgSync
    ldr r2, .L080ADA54 @ =0x0000FFFC
    movs r0, #0
    movs r1, #0
    bl SetBgOffset
    add sp, #0x34
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080ADA48: .4byte gPlaySt
.L080ADA4C: .4byte gBg1Tm
.L080ADA50: .4byte gDispIo
.L080ADA54: .4byte 0x0000FFFC
    func_end func_080AD820

    thumb_func_start func_080ADA58
func_080ADA58: @ 0x080ADA58
    push {lr}
    adds r2, r0, #0
    ldr r0, [r2, #0x30]
    adds r0, #1
    str r0, [r2, #0x30]
    cmp r0, #0x1e
    ble .L080ADA80
    ldr r0, .L080ADA7C @ =gpKeySt
    ldr r1, [r0]
    movs r0, #3
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080ADA80
    adds r0, r2, #0
    bl Proc_Break
    b .L080ADA8C
    .align 2, 0
.L080ADA7C: .4byte gpKeySt
.L080ADA80:
    ldr r0, [r2, #0x30]
    cmp r0, #0x78
    ble .L080ADA8C
    adds r0, r2, #0
    bl Proc_Break
.L080ADA8C:
    pop {r0}
    bx r0
    func_end func_080ADA58

    thumb_func_start func_080ADA90
func_080ADA90: @ 0x080ADA90
    push {lr}
    ldr r0, .L080ADAD0 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080ADAD4 @ =gBg1Tm
    movs r1, #0
    bl TmFill
    bl func_080ACF08
    movs r0, #3
    bl EnableBgSync
    ldr r2, .L080ADAD8 @ =gDispIo
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r2, #1]
    ands r0, r1
    movs r1, #0x40
    orrs r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r2, #1]
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    pop {r0}
    bx r0
    .align 2, 0
.L080ADAD0: .4byte gBg0Tm
.L080ADAD4: .4byte gBg1Tm
.L080ADAD8: .4byte gDispIo
    func_end func_080ADA90

    thumb_func_start func_080ADADC
func_080ADADC: @ 0x080ADADC
    push {r4, lr}
    adds r4, r0, #0
    bl EndGreenText
    adds r0, r4, #0
    bl EndAllProcChildren
    movs r0, #0
    bl SetOnHBlankA
    pop {r4}
    pop {r0}
    bx r0
    func_end func_080ADADC

    thumb_func_start func_080ADAF8
func_080ADAF8: @ 0x080ADAF8
    push {lr}
    adds r1, r0, #0
    ldr r0, .L080ADB08 @ =0x08CE578C
    bl Proc_StartBlocking
    pop {r0}
    bx r0
    .align 2, 0
.L080ADB08: .4byte 0x08CE578C
    func_end func_080ADAF8

    thumb_func_start GetOptionMenuLayoutId
GetOptionMenuLayoutId: @ 0x080ADB0C
    ldr r3, .L080ADB2C @ =0x020144F4
    ldr r0, .L080ADB30 @ =0x08CE583C
    ldr r0, [r0]
    movs r1, #0x32
    ldrsh r2, [r0, r1]
    ldr r1, .L080ADB34 @ =gPlaySt
    movs r0, #0x40
    ldrb r1, [r1, #0x14]
    ands r0, r1
    cmp r0, #0
    beq .L080ADB24
    adds r2, #3
.L080ADB24:
    strh r2, [r3]
    movs r1, #0
    ldrsh r0, [r3, r1]
    bx lr
    .align 2, 0
.L080ADB2C: .4byte 0x020144F4
.L080ADB30: .4byte 0x08CE583C
.L080ADB34: .4byte gPlaySt
    func_end GetOptionMenuLayoutId

    thumb_func_start func_080ADB38
func_080ADB38: @ 0x080ADB38
    ldr r0, .L080ADB44 @ =0x08CE583C
    ldr r0, [r0]
    ldrh r0, [r0, #0x2a]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    bx lr
    .align 2, 0
.L080ADB44: .4byte 0x08CE583C
    func_end func_080ADB38

    thumb_func_start func_080ADB48
func_080ADB48: @ 0x080ADB48
    push {lr}
    bl GetOptionMenuLayoutId
    ldr r1, .L080ADB74 @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r1, .L080ADB78 @ =0x08CE583C
    ldr r1, [r1]
    movs r2, #0x2a
    ldrsh r1, [r1, r2]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    bl func_080AE360
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    pop {r1}
    bx r1
    .align 2, 0
.L080ADB74: .4byte 0x08CE5868
.L080ADB78: .4byte 0x08CE583C
    func_end func_080ADB48

    thumb_func_start func_080ADB7C
func_080ADB7C: @ 0x080ADB7C
    push {lr}
    ldr r0, .L080ADB88 @ =0x08CE58BE
    bl InitBgs
    pop {r0}
    bx r0
    .align 2, 0
.L080ADB88: .4byte 0x08CE58BE
    func_end func_080ADB7C

    thumb_func_start func_080ADB8C
func_080ADB8C: @ 0x080ADB8C
    push {r4, r5, r6, r7, lr}
    adds r7, r0, #0
    adds r5, r1, #0
    adds r6, r2, #0
    ldr r4, .L080ADC0C @ =gBg3Tm
    cmp r5, #0
    bne .L080ADBA6
    movs r0, #3
    bl GetBgChrOffset
    movs r1, #0xc0
    lsls r1, r1, #0x13
    adds r5, r0, r1
.L080ADBA6:
    cmp r6, #0
    bge .L080ADBAC
    movs r6, #0xe
.L080ADBAC:
    ldr r0, .L080ADC10 @ =0x08418E44
    adds r1, r5, #0
    bl Decompress
    ldr r0, .L080ADC14 @ =0x0841E2D8
    lsls r1, r6, #5
    movs r2, #0x40
    bl ApplyPaletteExt
    movs r0, #3
    bl GetBgChrOffset
    subs r0, r5, r0
    lsls r0, r0, #0xf
    lsrs r0, r0, #0x14
    movs r1, #0xf
    ands r1, r6
    lsls r1, r1, #0xc
    adds r1, r0, r1
    movs r2, #0
    ldr r3, .L080ADC18 @ =0x0000027F
.L080ADBD6:
    adds r0, r2, r1
    strh r0, [r4]
    adds r4, #2
    adds r2, #1
    cmp r2, r3
    ble .L080ADBD6
    ldr r4, .L080ADC1C @ =0x02024520
    ldr r3, .L080ADC20 @ =0x08CC1C5C
    movs r5, #0x80
    lsls r5, r5, #5
    adds r1, r5, #0
    movs r2, #0xe0
    lsls r2, r2, #1
.L080ADBF0:
    ldrh r5, [r4]
    adds r0, r1, r5
    strh r0, [r4]
    adds r4, #2
    subs r2, #1
    cmp r2, #0
    bne .L080ADBF0
    adds r0, r3, #0
    adds r1, r7, #0
    bl Proc_Start
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080ADC0C: .4byte gBg3Tm
.L080ADC10: .4byte 0x08418E44
.L080ADC14: .4byte 0x0841E2D8
.L080ADC18: .4byte 0x0000027F
.L080ADC1C: .4byte 0x02024520
.L080ADC20: .4byte 0x08CC1C5C
    func_end func_080ADB8C

    thumb_func_start func_080ADC24
func_080ADC24: @ 0x080ADC24
    push {r4, r5, r6, lr}
    mov r6, r8
    push {r6}
    adds r5, r0, #0
    lsls r4, r5, #1
    adds r4, r4, r1
    movs r0, #0x1f
    mov r8, r0
    ands r4, r0
    lsls r4, r4, #5
    ldr r6, .L080ADCAC @ =0x08CE58D8
    bl GetOptionMenuLayoutId
    ldr r1, .L080ADCB0 @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r0, [r0]
    adds r0, r0, r5
    movs r1, #0x2c
    ldrb r0, [r0]
    muls r0, r1, r0
    adds r0, r0, r6
    adds r0, #0x24
    ldrb r1, [r0]
    adds r2, r1, #0
    mov r5, r8
    ands r2, r5
    lsls r0, r1, #1
    ldr r1, .L080ADCB4 @ =0x0000FFC0
    ands r0, r1
    movs r1, #0x80
    lsls r1, r1, #2
    adds r0, r0, r1
    adds r2, r2, r0
    movs r0, #0x80
    lsls r0, r0, #7
    adds r1, r2, r0
    ldr r3, .L080ADCB8 @ =gBg2Tm
    adds r0, r4, #2
    lsls r0, r0, #1
    adds r0, r0, r3
    strh r1, [r0]
    adds r0, r4, #3
    lsls r0, r0, #1
    adds r0, r0, r3
    ldr r5, .L080ADCBC @ =0x00004001
    adds r1, r2, r5
    strh r1, [r0]
    adds r0, r4, #0
    adds r0, #0x22
    lsls r0, r0, #1
    adds r0, r0, r3
    adds r5, #0x1f
    adds r1, r2, r5
    strh r1, [r0]
    adds r4, #0x23
    lsls r4, r4, #1
    adds r4, r4, r3
    ldr r0, .L080ADCC0 @ =0x00004021
    adds r2, r2, r0
    strh r2, [r4]
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080ADCAC: .4byte 0x08CE58D8
.L080ADCB0: .4byte 0x08CE5868
.L080ADCB4: .4byte 0x0000FFC0
.L080ADCB8: .4byte gBg2Tm
.L080ADCBC: .4byte 0x00004001
.L080ADCC0: .4byte 0x00004021
    func_end func_080ADC24

    thumb_func_start func_080ADCC4
func_080ADCC4: @ 0x080ADCC4
    push {r4, r5, r6, lr}
    sub sp, #8
    ldr r5, .L080ADD24 @ =0x08CE583C
    ldr r0, [r5]
    adds r0, #0xa8
    bl ClearText
    ldr r6, .L080ADD28 @ =0x08CE58D8
    bl func_080ADB48
    adds r4, r0, #0
    bl GetOptionMenuLayoutId
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x15
    ldr r1, .L080ADD2C @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r1, [r5]
    movs r2, #0x2a
    ldrsh r1, [r1, r2]
    ldr r0, [r0]
    adds r0, r0, r1
    movs r1, #0x2c
    ldrb r0, [r0]
    muls r0, r1, r0
    adds r4, r4, r0
    adds r4, r4, r6
    ldrh r0, [r4, #4]
    bl DecodeMsg
    adds r3, r0, #0
    ldr r0, [r5]
    adds r0, #0xa8
    ldr r1, .L080ADD30 @ =0x020230A8
    movs r2, #0x16
    str r2, [sp]
    str r3, [sp, #4]
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080ADD24: .4byte 0x08CE583C
.L080ADD28: .4byte 0x08CE58D8
.L080ADD2C: .4byte 0x08CE5868
.L080ADD30: .4byte 0x020230A8
    func_end func_080ADCC4

    thumb_func_start func_080ADD34
func_080ADD34: @ 0x080ADD34
    push {r4, r5, r6, lr}
    mov r6, sb
    mov r5, r8
    push {r5, r6}
    sub sp, #8
    mov sb, r0
    adds r4, r1, #0
    adds r5, r2, #0
    ldr r0, .L080ADDA4 @ =0x08CE583C
    mov r8, r0
    lsls r4, r4, #3
    adds r4, #0x38
    ldr r0, [r0]
    adds r0, r0, r4
    bl ClearText
    ldr r6, .L080ADDA8 @ =0x08CE58D8
    bl GetOptionMenuLayoutId
    ldr r1, .L080ADDAC @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r0, [r0]
    add r0, sb
    movs r1, #0x2c
    ldrb r0, [r0]
    muls r0, r1, r0
    adds r0, r0, r6
    ldrh r0, [r0]
    bl DecodeMsg
    adds r2, r0, #0
    mov r1, r8
    ldr r0, [r1]
    adds r0, r0, r4
    lsls r5, r5, #6
    ldr r1, .L080ADDB0 @ =0x02023C68
    adds r5, r5, r1
    movs r1, #9
    str r1, [sp]
    str r2, [sp, #4]
    adds r1, r5, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    add sp, #8
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080ADDA4: .4byte 0x08CE583C
.L080ADDA8: .4byte 0x08CE58D8
.L080ADDAC: .4byte 0x08CE5868
.L080ADDB0: .4byte 0x02023C68
    func_end func_080ADD34

    thumb_func_start func_080ADDB4
func_080ADDB4: @ 0x080ADDB4
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xc
    adds r4, r0, #0
    str r1, [sp]
    str r2, [sp, #4]
    bl GetOptionMenuLayoutId
    ldr r1, .L080ADE80 @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r0, [r0]
    adds r0, r0, r4
    ldrb r0, [r0]
    mov sb, r0
    ldr r1, .L080ADE84 @ =0x08CE58D8
    movs r0, #0x2c
    mov r2, sb
    muls r2, r0, r2
    adds r0, r2, #0
    adds r4, r0, r1
    ldrb r0, [r4, #8]
    lsrs r0, r0, #3
    str r0, [sp, #8]
    ldr r1, .L080ADE88 @ =0x08CE583C
    ldr r2, [sp]
    lsls r0, r2, #3
    adds r5, r0, #0
    adds r5, #0x70
    ldr r0, [r1]
    adds r0, r0, r5
    bl ClearText
    movs r0, #0
    mov r8, r0
    ldrh r0, [r4, #6]
    cmp r0, #0
    beq .L080ADE52
    mov sl, r5
.L080ADE0C:
    ldr r0, .L080ADE88 @ =0x08CE583C
    ldr r0, [r0]
    mov r1, sl
    adds r7, r0, r1
    ldrb r6, [r4, #8]
    subs r6, #0x78
    mov r2, sb
    lsls r0, r2, #0x18
    lsrs r0, r0, #0x18
    bl func_080AE360
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r5, #1
    cmp r8, r0
    bne .L080ADE2E
    movs r5, #2
.L080ADE2E:
    ldrh r0, [r4, #6]
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    adds r2, r5, #0
    bl Text_InsertDrawString
    adds r4, #8
    movs r0, #1
    add r8, r0
    mov r1, r8
    cmp r1, #3
    bgt .L080ADE52
    ldrh r0, [r4, #6]
    cmp r0, #0
    bne .L080ADE0C
.L080ADE52:
    ldr r0, .L080ADE88 @ =0x08CE583C
    ldr r2, [sp]
    lsls r1, r2, #3
    adds r1, #0x70
    ldr r0, [r0]
    adds r0, r0, r1
    ldr r2, [sp, #4]
    lsls r1, r2, #5
    ldr r2, [sp, #8]
    adds r1, r1, r2
    lsls r1, r1, #1
    ldr r2, .L080ADE8C @ =gBg2Tm
    adds r1, r1, r2
    bl PutText
    add sp, #0xc
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080ADE80: .4byte 0x08CE5868
.L080ADE84: .4byte 0x08CE58D8
.L080ADE88: .4byte 0x08CE583C
.L080ADE8C: .4byte gBg2Tm
    func_end func_080ADDB4

    thumb_func_start func_080ADE90
func_080ADE90: @ 0x080ADE90
    push {lr}
    movs r0, #1
    movs r1, #0x12
    bl ApplyIconPalette
    movs r0, #0x80
    movs r1, #3
    bl func_080B1F6C
    pop {r0}
    bx r0
    func_end func_080ADE90

    thumb_func_start func_080ADEA8
func_080ADEA8: @ 0x080ADEA8
    push {r4, r5, r6, r7, lr}
    bl GetOptionMenuLayoutId
    ldr r1, .L080ADF88 @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r6, .L080ADF8C @ =0x08CE583C
    ldr r1, [r6]
    movs r2, #0x2a
    ldrsh r1, [r1, r2]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r5, [r0]
    bl GetGameTime
    movs r1, #0xf
    ands r0, r1
    movs r1, #8
    ands r0, r1
    lsls r0, r0, #0x18
    lsrs r7, r0, #0x18
    ldr r2, .L080ADF90 @ =0x08CE5898
    movs r3, #0x83
    lsls r3, r3, #6
    movs r0, #0x22
    movs r1, #8
    bl PutOamHiRam
    ldr r0, [r6]
    movs r1, #0x2a
    ldrsh r4, [r0, r1]
    movs r2, #0x2c
    ldrsh r0, [r0, r2]
    subs r4, r4, r0
    lsls r4, r4, #4
    adds r4, #0x20
    movs r0, #0x10
    adds r1, r4, #0
    bl DisplayFrozenUiHand
    adds r0, r5, #0
    bl func_080AE360
    ldr r2, .L080ADF94 @ =0x08CE58D8
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x15
    movs r1, #0x2c
    muls r1, r5, r1
    adds r0, r0, r1
    adds r0, r0, r2
    ldrb r0, [r0, #8]
    subs r0, #2
    adds r1, r4, #0
    bl PutUiHand
    ldr r1, [r6]
    movs r2, #0x34
    ldrsh r0, [r1, r2]
    cmp r0, #6
    ble .L080ADF58
    movs r2, #0x2c
    ldrsh r0, [r1, r2]
    cmp r0, #0
    beq .L080ADF3A
    movs r2, #0xc2
    lsls r2, r2, #6
    movs r0, #0x64
    movs r1, #0x1d
    movs r3, #1
    bl func_080B1FB0
.L080ADF3A:
    ldr r0, [r6]
    movs r2, #0x2c
    ldrsh r1, [r0, r2]
    movs r2, #0x34
    ldrsh r0, [r0, r2]
    subs r0, #6
    cmp r1, r0
    bge .L080ADF58
    movs r2, #0xc2
    lsls r2, r2, #6
    movs r0, #0x64
    movs r1, #0x7d
    movs r3, #0
    bl func_080B1FB0
.L080ADF58:
    bl func_080ADB38
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L080ADF80
    bl func_080ADB48
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #3
    bne .L080ADF80
    ldr r2, .L080ADF98 @ =0x08B905B8
    ldr r3, .L080ADF9C @ =0x000020CC
    cmp r7, #0
    beq .L080ADF78
    adds r3, #2
.L080ADF78:
    movs r0, #0xc0
    movs r1, #0x20
    bl PutOamHiRam
.L080ADF80:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080ADF88: .4byte 0x08CE5868
.L080ADF8C: .4byte 0x08CE583C
.L080ADF90: .4byte 0x08CE5898
.L080ADF94: .4byte 0x08CE58D8
.L080ADF98: .4byte 0x08B905B8
.L080ADF9C: .4byte 0x000020CC
    func_end func_080ADEA8

    thumb_func_start func_080ADFA0
func_080ADFA0: @ 0x080ADFA0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    mov sl, r0
    movs r5, #0
    ldr r0, .L080AE1B0 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #1
    beq .L080ADFBE
    movs r5, #1
    cmp r0, #2
    beq .L080ADFBE
    movs r5, #2
.L080ADFBE:
    ldr r1, .L080AE1B4 @ =0x08CE583C
    ldr r0, [r1]
    movs r2, #0
    mov sb, r2
    movs r4, #0
    strh r5, [r0, #0x32]
    bl GetOptionMenuLayoutId
    ldr r2, .L080AE1B4 @ =0x08CE583C
    ldr r1, [r2]
    ldr r2, .L080AE1B8 @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r0, r0, r2
    ldrb r0, [r0]
    strh r0, [r1, #0x34]
    strh r4, [r1, #0x2a]
    strh r4, [r1, #0x2c]
    mov r0, sl
    strh r4, [r0, #0x2e]
    strh r4, [r0, #0x30]
    adds r0, #0x36
    mov r1, sb
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    bl UnpackUiWindowFrameGraphics
    ldr r7, .L080AE1BC @ =gDispIo
    movs r4, #1
    ldrb r0, [r7, #1]
    orrs r0, r4
    movs r2, #2
    mov r8, r2
    mov r1, r8
    orrs r0, r1
    movs r2, #4
    orrs r0, r2
    movs r6, #8
    orrs r0, r6
    movs r5, #0x10
    orrs r0, r5
    strb r0, [r7, #1]
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    mov r0, sl
    ldrh r2, [r0, #0x2e]
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    movs r0, #3
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #0x20
    ldrb r1, [r7, #1]
    orrs r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r7, #1]
    adds r0, r7, #0
    adds r0, #0x2d
    mov r2, sb
    strb r2, [r0]
    adds r1, r7, #0
    adds r1, #0x31
    movs r0, #0x20
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x80
    strb r0, [r1]
    adds r1, #4
    ldrb r0, [r1]
    orrs r0, r4
    mov r2, r8
    orrs r0, r2
    movs r2, #4
    orrs r0, r2
    orrs r0, r6
    orrs r0, r5
    strb r0, [r1]
    adds r1, #2
    ldrb r0, [r1]
    orrs r4, r0
    mov r2, r8
    orrs r4, r2
    movs r0, #5
    rsbs r0, r0, #0
    ands r4, r0
    orrs r4, r6
    orrs r4, r5
    strb r4, [r1]
    ldr r0, .L080AE1C0 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r5, .L080AE1C4 @ =gBg1Tm
    adds r0, r5, #0
    movs r1, #0
    bl TmFill
    ldr r0, .L080AE1C8 @ =gBg2Tm
    movs r1, #0
    bl TmFill
    ldr r0, .L080AE1CC @ =gBg3Tm
    movs r1, #0
    bl TmFill
    ldr r4, .L080AE1D0 @ =0x0841E338
    adds r0, r4, #0
    movs r1, #0x80
    movs r2, #0x20
    bl ApplyPaletteExt
    movs r1, #0x90
    lsls r1, r1, #2
    adds r0, r4, #0
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L080AE1D4 @ =0x0841DA40
    ldr r1, .L080AE1D8 @ =0x06011800
    bl Decompress
    ldr r0, .L080AE1DC @ =0x0841DCA4
    ldr r1, .L080AE1E0 @ =0x06004000
    bl Decompress
    ldr r4, .L080AE1E4 @ =0x0841DC90
    movs r0, #2
    bl GetBgChrOffset
    adds r1, r0, #0
    ldr r0, .L080AE1E8 @ =0x06005000
    adds r1, r1, r0
    adds r0, r4, #0
    bl Decompress
    ldr r1, .L080AE1EC @ =0x0841E180
    movs r4, #0x80
    lsls r4, r4, #5
    adds r0, r5, #0
    adds r2, r4, #0
    bl TmApplyTsa_thm
    ldr r1, .L080AE1F0 @ =0x00000404
    adds r5, r5, r1
    ldr r1, .L080AE1F4 @ =0x0841E204
    adds r0, r5, #0
    adds r2, r4, #0
    bl TmApplyTsa_thm
    bl ResetTextFont
    ldr r2, .L080AE1B4 @ =0x08CE583C
    ldr r0, [r2]
    adds r0, #0xa8
    movs r1, #0x16
    bl InitText
    bl func_080ADCC4
    ldr r1, .L080AE1B4 @ =0x08CE583C
    ldr r0, [r1]
    adds r0, #0x68
    movs r1, #9
    bl InitText
    ldr r2, .L080AE1B4 @ =0x08CE583C
    ldr r0, [r2]
    adds r0, #0xa0
    movs r1, #0xe
    bl InitText
    movs r5, #0
    ldr r0, .L080AE1B4 @ =0x08CE583C
    mov r8, r0
    movs r7, #0x70
    movs r6, #0x38
    movs r4, #4
.L080AE148:
    adds r0, r5, #0
    movs r1, #4
    bl func_080ADC24
    mov r1, r8
    ldr r0, [r1]
    adds r0, r0, r6
    movs r1, #9
    bl InitText
    mov r2, r8
    ldr r0, [r2]
    adds r0, r0, r7
    movs r1, #0xe
    bl InitText
    adds r0, r5, #0
    adds r1, r5, #0
    adds r2, r4, #0
    bl func_080ADD34
    adds r0, r5, #0
    adds r1, r5, #0
    adds r2, r4, #0
    bl func_080ADDB4
    adds r7, #8
    adds r6, #8
    adds r4, #2
    adds r5, #1
    cmp r5, #5
    ble .L080AE148
    movs r2, #1
    rsbs r2, r2, #0
    mov r0, sl
    movs r1, #0
    bl func_080ADB8C
    ldr r0, .L080AE1F8 @ =0x08CE5BB8
    mov r1, sl
    bl Proc_Start
    movs r0, #0xf
    bl EnableBgSync
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AE1B0: .4byte gPlaySt
.L080AE1B4: .4byte 0x08CE583C
.L080AE1B8: .4byte 0x08CE5868
.L080AE1BC: .4byte gDispIo
.L080AE1C0: .4byte gBg0Tm
.L080AE1C4: .4byte gBg1Tm
.L080AE1C8: .4byte gBg2Tm
.L080AE1CC: .4byte gBg3Tm
.L080AE1D0: .4byte 0x0841E338
.L080AE1D4: .4byte 0x0841DA40
.L080AE1D8: .4byte 0x06011800
.L080AE1DC: .4byte 0x0841DCA4
.L080AE1E0: .4byte 0x06004000
.L080AE1E4: .4byte 0x0841DC90
.L080AE1E8: .4byte 0x06005000
.L080AE1EC: .4byte 0x0841E180
.L080AE1F0: .4byte 0x00000404
.L080AE1F4: .4byte 0x0841E204
.L080AE1F8: .4byte 0x08CE5BB8
    func_end func_080ADFA0

    thumb_func_start func_080AE1FC
func_080AE1FC: @ 0x080AE1FC
    push {lr}
    bl func_080AE27C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AE210
    movs r0, #1
    rsbs r0, r0, #0
    bl UnpackUiWindowFrameGraphics2
.L080AE210:
    movs r0, #0
    pop {r1}
    bx r1
    func_end func_080AE1FC

    thumb_func_start func_080AE218
func_080AE218: @ 0x080AE218
    push {r4, lr}
    adds r4, r0, #0
    bl func_080AE27C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AE274
    bl GetOptionMenuLayoutId
    ldr r1, .L080AE254 @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r1, .L080AE258 @ =0x08CE583C
    ldr r1, [r1]
    movs r2, #0x2a
    ldrsh r1, [r1, r2]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    bl func_080AE360
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080AE25C
    movs r0, #1
    bl FadeBgmOut
    b .L080AE274
    .align 2, 0
.L080AE254: .4byte 0x08CE5868
.L080AE258: .4byte 0x08CE583C
.L080AE25C:
    adds r0, r4, #0
    adds r0, #0x37
    ldrb r0, [r0]
    cmp r0, #0
    beq .L080AE270
    movs r0, #0x49
    movs r1, #0
    bl StartBgm
    b .L080AE274
.L080AE270:
    bl StartMapSongBgm
.L080AE274:
    movs r0, #0
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080AE218

    thumb_func_start func_080AE27C
func_080AE27C: @ 0x080AE27C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    mov r8, r0
    movs r7, #0
    ldr r0, .L080AE2D8 @ =0x08CE583C
    ldr r0, [r0]
    movs r1, #0x2a
    ldrsh r5, [r0, r1]
    bl GetOptionMenuLayoutId
    ldr r1, .L080AE2DC @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r0, [r0]
    adds r0, r0, r5
    ldrb r4, [r0]
    adds r6, r4, #0
    bl func_080ADB48
    lsls r0, r0, #0x18
    lsrs r3, r0, #0x18
    ldr r0, .L080AE2E0 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #6]
    movs r0, #0x30
    ands r0, r1
    cmp r0, #0
    beq .L080AE342
    movs r0, #0x20
    ands r0, r1
    cmp r0, #0
    beq .L080AE2E4
    cmp r3, #0
    beq .L080AE30A
    subs r0, r3, #1
    lsls r0, r0, #0x18
    lsrs r3, r0, #0x18
    adds r0, r4, #0
    adds r1, r3, #0
    bl func_080AE4CC
    movs r7, #1
    b .L080AE30E
    .align 2, 0
.L080AE2D8: .4byte 0x08CE583C
.L080AE2DC: .4byte 0x08CE5868
.L080AE2E0: .4byte gpKeySt
.L080AE2E4:
    ldr r2, .L080AE350 @ =0x08CE58D8
    adds r4, r3, #1
    lsls r0, r4, #3
    movs r1, #0x2c
    muls r1, r6, r1
    adds r0, r0, r1
    adds r0, r0, r2
    ldrh r0, [r0, #6]
    cmp r0, #0
    beq .L080AE30A
    cmp r3, #2
    bhi .L080AE30A
    lsls r0, r4, #0x18
    lsrs r3, r0, #0x18
    adds r0, r6, #0
    adds r1, r3, #0
    bl func_080AE4CC
    movs r7, #1
.L080AE30A:
    cmp r7, #0
    beq .L080AE342
.L080AE30E:
    ldr r0, .L080AE354 @ =0x08CE5B98
    mov r1, r8
    bl Proc_Start
    adds r0, r5, #0
    movs r1, #7
    bl __modsi3
    adds r1, r0, #0
    lsls r2, r5, #1
    adds r2, #4
    adds r0, r5, #0
    bl func_080ADDB4
    movs r0, #5
    bl EnableBgSync
    ldr r0, .L080AE358 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AE342
    ldr r0, .L080AE35C @ =0x00000387
    bl m4aSongNumStart
.L080AE342:
    adds r0, r7, #0
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .align 2, 0
.L080AE350: .4byte 0x08CE58D8
.L080AE354: .4byte 0x08CE5B98
.L080AE358: .4byte gPlaySt
.L080AE35C: .4byte 0x00000387
    func_end func_080AE27C

    thumb_func_start func_080AE360
func_080AE360: @ 0x080AE360
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    movs r2, #0
    cmp r0, #0xf
    bls .L080AE36C
    b .L080AE4C2
.L080AE36C:
    lsls r0, r0, #2
    ldr r1, .L080AE378 @ =.L080AE37C
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L080AE378: .4byte .L080AE37C
.L080AE37C: @ jump table
    .4byte .L080AE3BC @ case 0
    .4byte .L080AE3F2 @ case 1
    .4byte .L080AE400 @ case 2
    .4byte .L080AE40C @ case 3
    .4byte .L080AE41C @ case 4
    .4byte .L080AE42C @ case 5
    .4byte .L080AE438 @ case 6
    .4byte .L080AE448 @ case 7
    .4byte .L080AE458 @ case 8
    .4byte .L080AE4C2 @ case 9
    .4byte .L080AE468 @ case 10
    .4byte .L080AE478 @ case 11
    .4byte .L080AE488 @ case 12
    .4byte .L080AE498 @ case 13
    .4byte .L080AE4A8 @ case 14
    .4byte .L080AE4B8 @ case 15
.L080AE3BC:
    ldr r0, .L080AE3D4 @ =gPlaySt
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x1d
    lsrs r0, r0, #0x1e
    cmp r0, #1
    beq .L080AE3EA
    cmp r0, #1
    bgt .L080AE3D8
    cmp r0, #0
    beq .L080AE3E2
    b .L080AE3F2
    .align 2, 0
.L080AE3D4: .4byte gPlaySt
.L080AE3D8:
    cmp r0, #2
    beq .L080AE3EE
    cmp r0, #3
    beq .L080AE3E6
    b .L080AE3F2
.L080AE3E2:
    movs r0, #0
    b .L080AE4C4
.L080AE3E6:
    movs r0, #1
    b .L080AE4C4
.L080AE3EA:
    movs r0, #2
    b .L080AE4C4
.L080AE3EE:
    movs r0, #3
    b .L080AE4C4
.L080AE3F2:
    ldr r0, .L080AE3FC @ =gPlaySt
    adds r0, #0x40
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    b .L080AE4C0
    .align 2, 0
.L080AE3FC: .4byte gPlaySt
.L080AE400:
    ldr r0, .L080AE408 @ =gPlaySt
    adds r0, #0x40
    b .L080AE45C
    .align 2, 0
.L080AE408: .4byte gPlaySt
.L080AE40C:
    ldr r0, .L080AE418 @ =gPlaySt
    adds r0, #0x40
    ldrb r0, [r0]
    lsls r0, r0, #0x1b
    b .L080AE4C0
    .align 2, 0
.L080AE418: .4byte gPlaySt
.L080AE41C:
    ldr r0, .L080AE428 @ =gPlaySt
    adds r0, #0x40
    ldrb r0, [r0]
    lsls r0, r0, #0x19
    lsrs r2, r0, #0x1e
    b .L080AE4C2
    .align 2, 0
.L080AE428: .4byte gPlaySt
.L080AE42C:
    ldr r0, .L080AE434 @ =gPlaySt
    adds r0, #0x40
    b .L080AE47C
    .align 2, 0
.L080AE434: .4byte gPlaySt
.L080AE438:
    ldr r0, .L080AE444 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    b .L080AE4C0
    .align 2, 0
.L080AE444: .4byte gPlaySt
.L080AE448:
    ldr r0, .L080AE454 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    b .L080AE4C0
    .align 2, 0
.L080AE454: .4byte gPlaySt
.L080AE458:
    ldr r0, .L080AE464 @ =gPlaySt
    adds r0, #0x41
.L080AE45C:
    ldrb r0, [r0]
    lsls r0, r0, #0x1c
    lsrs r2, r0, #0x1e
    b .L080AE4C2
    .align 2, 0
.L080AE464: .4byte gPlaySt
.L080AE468:
    ldr r0, .L080AE474 @ =gPlaySt
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x1b
    lsrs r2, r0, #0x1e
    b .L080AE4C2
    .align 2, 0
.L080AE474: .4byte gPlaySt
.L080AE478:
    ldr r0, .L080AE484 @ =gPlaySt
    adds r0, #0x41
.L080AE47C:
    ldrb r0, [r0]
    lsrs r2, r0, #7
    b .L080AE4C2
    .align 2, 0
.L080AE484: .4byte gPlaySt
.L080AE488:
    ldr r0, .L080AE494 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x19
    b .L080AE4C0
    .align 2, 0
.L080AE494: .4byte gPlaySt
.L080AE498:
    ldr r0, .L080AE4A4 @ =gPlaySt
    adds r0, #0x40
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    b .L080AE4C0
    .align 2, 0
.L080AE4A4: .4byte gPlaySt
.L080AE4A8:
    ldr r0, .L080AE4B4 @ =gPlaySt
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    b .L080AE4C0
    .align 2, 0
.L080AE4B4: .4byte gPlaySt
.L080AE4B8:
    ldr r0, .L080AE4C8 @ =gPlaySt
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x1a
.L080AE4C0:
    lsrs r2, r0, #0x1f
.L080AE4C2:
    adds r0, r2, #0
.L080AE4C4:
    bx lr
    .align 2, 0
.L080AE4C8: .4byte gPlaySt
    func_end func_080AE360

    thumb_func_start func_080AE4CC
func_080AE4CC: @ 0x080AE4CC
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    lsls r1, r1, #0x18
    lsrs r3, r1, #0x18
    cmp r0, #0xf
    bls .L080AE4DA
    b .L080AE6C8
.L080AE4DA:
    lsls r0, r0, #2
    ldr r1, .L080AE4E4 @ =.L080AE4E8
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L080AE4E4: .4byte .L080AE4E8
.L080AE4E8: @ jump table
    .4byte .L080AE528 @ case 0
    .4byte .L080AE590 @ case 1
    .4byte .L080AE5A8 @ case 2
    .4byte .L080AE5C0 @ case 3
    .4byte .L080AE5D8 @ case 4
    .4byte .L080AE5F0 @ case 5
    .4byte .L080AE5FC @ case 6
    .4byte .L080AE610 @ case 7
    .4byte .L080AE628 @ case 8
    .4byte .L080AE6C8 @ case 9
    .4byte .L080AE640 @ case 10
    .4byte .L080AE658 @ case 11
    .4byte .L080AE670 @ case 12
    .4byte .L080AE688 @ case 13
    .4byte .L080AE69C @ case 14
    .4byte .L080AE6B0 @ case 15
.L080AE528:
    cmp r3, #1
    beq .L080AE554
    cmp r3, #1
    bgt .L080AE536
    cmp r3, #0
    beq .L080AE540
    b .L080AE590
.L080AE536:
    cmp r3, #2
    beq .L080AE568
    cmp r3, #3
    beq .L080AE57C
    b .L080AE590
.L080AE540:
    ldr r1, .L080AE550 @ =gPlaySt
    adds r1, #0x42
    movs r0, #7
    rsbs r0, r0, #0
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    b .L080AE6C8
    .align 2, 0
.L080AE550: .4byte gPlaySt
.L080AE554:
    ldr r1, .L080AE564 @ =gPlaySt
    adds r1, #0x42
    movs r0, #6
    ldrb r3, [r1]
    orrs r0, r3
    strb r0, [r1]
    b .L080AE6C8
    .align 2, 0
.L080AE564: .4byte gPlaySt
.L080AE568:
    ldr r0, .L080AE578 @ =gPlaySt
    adds r0, #0x42
    movs r1, #7
    rsbs r1, r1, #0
    ldrb r2, [r0]
    ands r1, r2
    movs r2, #2
    b .L080AE664
    .align 2, 0
.L080AE578: .4byte gPlaySt
.L080AE57C:
    ldr r0, .L080AE58C @ =gPlaySt
    adds r0, #0x42
    movs r1, #7
    rsbs r1, r1, #0
    ldrb r3, [r0]
    ands r1, r3
    movs r2, #4
    b .L080AE664
    .align 2, 0
.L080AE58C: .4byte gPlaySt
.L080AE590:
    ldr r2, .L080AE5A4 @ =gPlaySt
    adds r2, #0x40
    movs r0, #1
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #1
    movs r0, #3
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE5A4: .4byte gPlaySt
.L080AE5A8:
    ldr r2, .L080AE5BC @ =gPlaySt
    adds r2, #0x40
    movs r0, #3
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #2
    movs r0, #0xd
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE5BC: .4byte gPlaySt
.L080AE5C0:
    ldr r2, .L080AE5D4 @ =gPlaySt
    adds r2, #0x40
    movs r0, #1
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #4
    movs r0, #0x11
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE5D4: .4byte gPlaySt
.L080AE5D8:
    ldr r2, .L080AE5EC @ =gPlaySt
    adds r2, #0x40
    movs r0, #3
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #5
    movs r0, #0x61
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE5EC: .4byte gPlaySt
.L080AE5F0:
    ldr r0, .L080AE5F8 @ =gPlaySt
    adds r0, #0x40
    b .L080AE65C
    .align 2, 0
.L080AE5F8: .4byte gPlaySt
.L080AE5FC:
    ldr r2, .L080AE60C @ =gPlaySt
    adds r2, #0x41
    movs r0, #1
    adds r1, r3, #0
    ands r1, r0
    movs r0, #2
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE60C: .4byte gPlaySt
.L080AE610:
    ldr r2, .L080AE624 @ =gPlaySt
    adds r2, #0x41
    movs r0, #1
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #1
    movs r0, #3
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE624: .4byte gPlaySt
.L080AE628:
    ldr r2, .L080AE63C @ =gPlaySt
    adds r2, #0x41
    movs r0, #3
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #2
    movs r0, #0xd
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE63C: .4byte gPlaySt
.L080AE640:
    ldr r2, .L080AE654 @ =gPlaySt
    adds r2, #0x42
    movs r0, #3
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #3
    movs r0, #0x19
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE654: .4byte gPlaySt
.L080AE658:
    ldr r0, .L080AE66C @ =gPlaySt
    adds r0, #0x41
.L080AE65C:
    lsls r2, r3, #7
    movs r1, #0x7f
    ldrb r3, [r0]
    ands r1, r3
.L080AE664:
    orrs r1, r2
    strb r1, [r0]
    b .L080AE6C8
    .align 2, 0
.L080AE66C: .4byte gPlaySt
.L080AE670:
    ldr r2, .L080AE684 @ =gPlaySt
    adds r2, #0x41
    movs r0, #1
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #6
    movs r0, #0x41
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE684: .4byte gPlaySt
.L080AE688:
    ldr r2, .L080AE698 @ =gPlaySt
    adds r2, #0x40
    movs r0, #1
    adds r1, r3, #0
    ands r1, r0
    movs r0, #2
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE698: .4byte gPlaySt
.L080AE69C:
    ldr r2, .L080AE6AC @ =gPlaySt
    adds r2, #0x42
    movs r0, #1
    adds r1, r3, #0
    ands r1, r0
    movs r0, #2
    rsbs r0, r0, #0
    b .L080AE6C0
    .align 2, 0
.L080AE6AC: .4byte gPlaySt
.L080AE6B0:
    ldr r2, .L080AE6CC @ =gPlaySt
    adds r2, #0x42
    movs r0, #1
    adds r1, r3, #0
    ands r1, r0
    lsls r1, r1, #5
    movs r0, #0x21
    rsbs r0, r0, #0
.L080AE6C0:
    ldrb r3, [r2]
    ands r0, r3
    orrs r0, r1
    strb r0, [r2]
.L080AE6C8:
    bx lr
    .align 2, 0
.L080AE6CC: .4byte gPlaySt
    func_end func_080AE4CC

    thumb_func_start func_080AE6D0
func_080AE6D0: @ 0x080AE6D0
    push {r4, r5, r6, r7, lr}
    adds r6, r1, #0
    adds r7, r2, #0
    lsls r0, r6, #1
    adds r5, r0, #4
    movs r0, #0x1f
    ands r5, r0
    lsls r0, r5, #5
    ldr r2, .L080AE74C @ =gBg2Tm
    movs r4, #0
    adds r1, r0, #0
    adds r1, #0x22
    adds r0, #2
    movs r3, #0x1a
    lsls r0, r0, #1
    adds r0, r0, r2
    lsls r1, r1, #1
    adds r1, r1, r2
.L080AE6F4:
    strh r4, [r0]
    strh r4, [r1]
    adds r1, #2
    adds r0, #2
    subs r3, #1
    cmp r3, #0
    bge .L080AE6F4
    adds r0, r6, #0
    movs r1, #7
    bl __modsi3
    adds r4, r0, #0
    adds r0, r6, #0
    movs r1, #4
    bl func_080ADC24
    adds r0, r6, #0
    adds r1, r4, #0
    adds r2, r5, #0
    bl func_080ADD34
    adds r0, r6, #0
    adds r1, r4, #0
    adds r2, r5, #0
    bl func_080ADDB4
    ldr r1, .L080AE750 @ =gBg0Tm
    movs r2, #0
    adds r0, r7, #0
    adds r0, #0x62
    movs r3, #0x1a
    lsls r0, r0, #1
    adds r0, r0, r1
.L080AE736:
    strh r2, [r0]
    adds r0, #2
    subs r3, #1
    cmp r3, #0
    bge .L080AE736
    movs r0, #5
    bl EnableBgSync
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AE74C: .4byte gBg2Tm
.L080AE750: .4byte gBg0Tm
    func_end func_080AE6D0

    thumb_func_start func_080AE754
func_080AE754: @ 0x080AE754
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r5, r0, #0
    movs r3, #0
    movs r1, #0x30
    ldrsh r0, [r5, r1]
    cmp r0, #6
    bls .L080AE768
    b .L080AE9AC
.L080AE768:
    lsls r0, r0, #2
    ldr r1, .L080AE774 @ =.L080AE778
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L080AE774: .4byte .L080AE778
.L080AE778: @ jump table
    .4byte .L080AE794 @ case 0
    .4byte .L080AE988 @ case 1
    .4byte .L080AE988 @ case 2
    .4byte .L080AE988 @ case 3
    .4byte .L080AE998 @ case 4
    .4byte .L080AE998 @ case 5
    .4byte .L080AE998 @ case 6
.L080AE794:
    ldr r0, .L080AE7B8 @ =gpKeySt
    ldr r2, [r0]
    ldrh r1, [r2, #8]
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L080AE7C4
    ldr r0, .L080AE7BC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AE81A
    ldr r0, .L080AE7C0 @ =0x0000038B
    bl m4aSongNumStart
    b .L080AE81A
    .align 2, 0
.L080AE7B8: .4byte gpKeySt
.L080AE7BC: .4byte gPlaySt
.L080AE7C0: .4byte 0x0000038B
.L080AE7C4:
    movs r4, #1
    adds r0, r4, #0
    ands r0, r1
    cmp r0, #0
    beq .L080AE834
    bl GetOptionMenuLayoutId
    ldr r1, .L080AE824 @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    adds r0, r0, r1
    ldr r1, .L080AE828 @ =0x08CE583C
    ldr r1, [r1]
    movs r2, #0x2a
    ldrsh r1, [r1, r2]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    cmp r0, #0
    beq .L080AE7F0
    b .L080AE9AC
.L080AE7F0:
    movs r0, #0
    bl func_080AE360
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #3
    beq .L080AE800
    b .L080AE9AC
.L080AE800:
    ldr r0, .L080AE82C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AE812
    ldr r0, .L080AE830 @ =0x0000038A
    bl m4aSongNumStart
.L080AE812:
    adds r1, r5, #0
    adds r1, #0x36
    movs r0, #1
    strb r0, [r1]
.L080AE81A:
    adds r0, r5, #0
    bl Proc_Break
    b .L080AE9AC
    .align 2, 0
.L080AE824: .4byte 0x08CE5868
.L080AE828: .4byte 0x08CE583C
.L080AE82C: .4byte gPlaySt
.L080AE830: .4byte 0x0000038A
.L080AE834:
    ldrh r1, [r2, #6]
    movs r0, #0xc0
    ands r0, r1
    cmp r0, #0
    beq .L080AE918
    movs r0, #0x40
    ands r0, r1
    cmp r0, #0
    beq .L080AE894
    ldr r0, .L080AE890 @ =0x08CE583C
    ldr r2, [r0]
    ldrh r1, [r2, #0x2a]
    movs r6, #0x2a
    ldrsh r0, [r2, r6]
    cmp r0, #0
    beq .L080AE8E2
    subs r0, r1, #1
    strh r0, [r2, #0x2a]
    movs r1, #0x2a
    ldrsh r0, [r2, r1]
    movs r3, #0x2c
    ldrsh r1, [r2, r3]
    subs r0, r0, r1
    cmp r0, #0
    bgt .L080AE88A
    ldrh r1, [r2, #0x2c]
    movs r6, #0x2c
    ldrsh r0, [r2, r6]
    cmp r0, #0
    beq .L080AE88A
    subs r0, r1, #1
    strh r0, [r2, #0x2c]
    movs r0, #0x2a
    ldrsh r1, [r2, r0]
    subs r1, #1
    adds r0, r5, #0
    movs r2, #0
    bl func_080AE6D0
    ldrh r0, [r5, #0x2e]
    subs r0, #4
    strh r0, [r5, #0x2e]
    strh r4, [r5, #0x30]
.L080AE88A:
    movs r3, #1
    b .L080AE8E6
    .align 2, 0
.L080AE890: .4byte 0x08CE583C
.L080AE894:
    ldr r0, .L080AE908 @ =0x08CE583C
    ldr r2, [r0]
    movs r4, #0x2a
    ldrsh r1, [r2, r4]
    movs r6, #0x34
    ldrsh r0, [r2, r6]
    subs r0, #1
    cmp r1, r0
    bge .L080AE8E2
    ldrh r0, [r2, #0x2a]
    adds r0, #1
    strh r0, [r2, #0x2a]
    movs r0, #0x2a
    ldrsh r1, [r2, r0]
    movs r3, #0x2c
    ldrsh r0, [r2, r3]
    subs r0, r1, r0
    cmp r0, #4
    ble .L080AE8E0
    movs r4, #0x34
    ldrsh r0, [r2, r4]
    subs r0, #1
    cmp r1, r0
    bge .L080AE8E0
    ldrh r0, [r2, #0x2c]
    adds r0, #1
    strh r0, [r2, #0x2c]
    adds r1, #1
    movs r2, #0xa0
    lsls r2, r2, #1
    adds r0, r5, #0
    bl func_080AE6D0
    ldrh r0, [r5, #0x2e]
    adds r0, #4
    strh r0, [r5, #0x2e]
    movs r0, #4
    strh r0, [r5, #0x30]
.L080AE8E0:
    movs r3, #1
.L080AE8E2:
    cmp r3, #0
    beq .L080AE918
.L080AE8E6:
    ldr r0, .L080AE90C @ =0x08CE5B98
    adds r1, r5, #0
    bl Proc_Start
    movs r0, #5
    bl EnableBgSync
    ldr r0, .L080AE910 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080AE9AC
    ldr r0, .L080AE914 @ =0x00000386
    bl m4aSongNumStart
    b .L080AE9AC
    .align 2, 0
.L080AE908: .4byte 0x08CE583C
.L080AE90C: .4byte 0x08CE5B98
.L080AE910: .4byte gPlaySt
.L080AE914: .4byte 0x00000386
.L080AE918:
    ldr r0, .L080AE978 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x30
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L080AE9AC
    ldr r4, .L080AE97C @ =0x08CE58D8
    bl GetOptionMenuLayoutId
    ldr r1, .L080AE980 @ =0x08CE5868
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    adds r1, #4
    mov r8, r1
    add r0, r8
    ldr r7, .L080AE984 @ =0x08CE583C
    ldr r1, [r7]
    movs r2, #0x2a
    ldrsh r1, [r1, r2]
    ldr r0, [r0]
    adds r0, r0, r1
    movs r6, #0x2c
    ldrb r0, [r0]
    muls r0, r6, r0
    adds r4, #0x28
    adds r0, r0, r4
    ldr r0, [r0]
    cmp r0, #0
    beq .L080AE9AC
    bl GetOptionMenuLayoutId
    lsls r0, r0, #0x10
    asrs r0, r0, #0xd
    add r0, r8
    ldr r1, [r7]
    movs r3, #0x2a
    ldrsh r1, [r1, r3]
    ldr r0, [r0]
    adds r0, r0, r1
    ldrb r0, [r0]
    muls r0, r6, r0
    adds r0, r0, r4
    ldr r1, [r0]
    adds r0, r5, #0
    bl _call_via_r1
    b .L080AE9AC
    .align 2, 0
.L080AE978: .4byte gpKeySt
.L080AE97C: .4byte 0x08CE58D8
.L080AE980: .4byte 0x08CE5868
.L080AE984: .4byte 0x08CE583C
.L080AE988:
    ldrh r0, [r5, #0x2e]
    subs r0, #4
    strh r0, [r5, #0x2e]
    ldrh r0, [r5, #0x30]
    cmp r0, #3
    bne .L080AE9A8
    movs r0, #0
    b .L080AE9AA
.L080AE998:
    ldrh r0, [r5, #0x2e]
    adds r0, #4
    strh r0, [r5, #0x2e]
    ldrh r0, [r5, #0x30]
    cmp r0, #6
    bne .L080AE9A8
    movs r0, #0
    b .L080AE9AA
.L080AE9A8:
    adds r0, #1
.L080AE9AA:
    strh r0, [r5, #0x30]
.L080AE9AC:
    ldrh r2, [r5, #0x2e]
    movs r0, #2
    movs r1, #0
    bl SetBgOffset
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080AE754

    thumb_func_start func_080AE9C0
func_080AE9C0: @ 0x080AE9C0
    push {r4, lr}
    adds r4, r0, #0
    bl EndMuralBackground
    ldr r0, .L080AE9E4 @ =0x08CE5BB8
    bl Proc_EndEach
    ldr r0, .L080AE9E8 @ =0x08CE5B98
    bl Proc_EndEach
    adds r0, r4, #0
    adds r0, #0x36
    ldrb r0, [r0]
    cmp r0, #0
    bne .L080AE9EC
    movs r0, #1
    b .L080AE9FC
    .align 2, 0
.L080AE9E4: .4byte 0x08CE5BB8
.L080AE9E8: .4byte 0x08CE5B98
.L080AE9EC:
    adds r0, r4, #0
    bl func_0808AB64
    adds r0, r4, #0
    movs r1, #0
    bl Proc_Goto
    movs r0, #0
.L080AE9FC:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080AE9C0

    thumb_func_start func_080AEA04
func_080AEA04: @ 0x080AEA04
    adds r0, #0x37
    movs r1, #1
    strb r1, [r0]
    bx lr
    func_end func_080AEA04

    thumb_func_start func_080AEA0C
func_080AEA0C: @ 0x080AEA0C
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r3, [r5, #0x5c]
    ldr r0, [r5, #0x60]
    adds r0, r3, r0
    cmp r3, r0
    bge .L080AEA38
    ldr r2, .L080AEA40 @ =0x020144F8
    ldr r1, .L080AEA44 @ =gPal
    lsls r0, r3, #1
    adds r4, r0, r1
    adds r2, r0, r2
.L080AEA24:
    ldrh r0, [r4]
    strh r0, [r2]
    adds r4, #2
    adds r2, #2
    adds r3, #1
    ldr r0, [r5, #0x5c]
    ldr r1, [r5, #0x60]
    adds r0, r0, r1
    cmp r3, r0
    blt .L080AEA24
.L080AEA38:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080AEA40: .4byte 0x020144F8
.L080AEA44: .4byte gPal
    func_end func_080AEA0C

    thumb_func_start func_080AEA48
func_080AEA48: @ 0x080AEA48
    bx lr
    func_end func_080AEA48

    thumb_func_start func_080AEA4C
func_080AEA4C: @ 0x080AEA4C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    mov r8, r0
    mov r1, r8
    adds r1, #0x4e
    movs r2, #0x80
    lsls r2, r2, #1
    adds r0, r2, #0
    ldrh r1, [r1]
    subs r0, r0, r1
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    mov sb, r0
    mov r0, r8
    ldr r7, [r0, #0x5c]
    ldr r0, [r0, #0x60]
    adds r0, r7, r0
    cmp r7, r0
    bge .L080AEB02
    movs r1, #0xf8
    lsls r1, r1, #7
    mov sl, r1
.L080AEA7E:
    lsls r2, r7, #1
    mov ip, r2
    ldr r0, .L080AEB30 @ =0x020144F8
    add r0, ip
    ldrh r6, [r0]
    mov r1, sl
    ands r1, r6
    mov r0, r8
    ldr r4, [r0, #0x58]
    adds r0, r4, #0
    mov r2, sl
    ands r0, r2
    subs r0, r1, r0
    mov r1, sb
    muls r1, r0, r1
    adds r0, r1, #0
    cmp r0, #0
    bge .L080AEAA4
    adds r0, #0xff
.L080AEAA4:
    asrs r0, r0, #8
    adds r2, r0, r4
    mov r0, sl
    ands r2, r0
    movs r5, #0xf8
    lsls r5, r5, #2
    adds r1, r5, #0
    ands r1, r6
    adds r0, r4, #0
    ands r0, r5
    subs r0, r1, r0
    mov r1, sb
    muls r1, r0, r1
    adds r0, r1, #0
    cmp r0, #0
    bge .L080AEAC6
    adds r0, #0xff
.L080AEAC6:
    asrs r0, r0, #8
    adds r3, r0, r4
    ands r3, r5
    movs r5, #0x1f
    adds r1, r5, #0
    ands r1, r6
    adds r0, r4, #0
    ands r0, r5
    subs r0, r1, r0
    mov r1, sb
    muls r1, r0, r1
    adds r0, r1, #0
    cmp r0, #0
    bge .L080AEAE4
    adds r0, #0xff
.L080AEAE4:
    asrs r0, r0, #8
    adds r0, r0, r4
    ands r0, r5
    ldr r1, .L080AEB34 @ =gPal
    add r1, ip
    orrs r2, r3
    orrs r2, r0
    strh r2, [r1]
    adds r7, #1
    mov r2, r8
    ldr r0, [r2, #0x5c]
    ldr r1, [r2, #0x60]
    adds r0, r0, r1
    cmp r7, r0
    blt .L080AEA7E
.L080AEB02:
    bl EnablePalSync
    mov r1, r8
    adds r1, #0x4e
    mov r0, r8
    adds r0, #0x64
    ldrh r2, [r1]
    ldrh r0, [r0]
    adds r0, r2, r0
    strh r0, [r1]
    mov r0, sb
    cmp r0, #0
    bne .L080AEB22
    mov r0, r8
    bl Proc_Break
.L080AEB22:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AEB30: .4byte 0x020144F8
.L080AEB34: .4byte gPal
    func_end func_080AEA4C

    thumb_func_start func_080AEB38
func_080AEB38: @ 0x080AEB38
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    mov r8, r0
    mov r1, r8
    adds r1, #0x4e
    movs r2, #0x80
    lsls r2, r2, #1
    adds r0, r2, #0
    ldrh r1, [r1]
    subs r0, r0, r1
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x10
    mov sb, r0
    cmp r0, #0
    beq .L080AEBF2
    mov r3, r8
    ldr r6, [r3, #0x5c]
    ldr r0, [r3, #0x60]
    adds r0, r6, r0
    cmp r6, r0
    bge .L080AEBF2
    movs r4, #0xf8
    lsls r4, r4, #7
    mov sl, r4
.L080AEB6E:
    mov r0, r8
    ldr r5, [r0, #0x58]
    adds r1, r5, #0
    mov r2, sl
    ands r1, r2
    lsls r3, r6, #1
    mov ip, r3
    ldr r2, .L080AEC54 @ =0x020144F8
    add r2, ip
    mov r0, sl
    ldrh r4, [r2]
    ands r0, r4
    subs r0, r1, r0
    mov r1, sb
    muls r1, r0, r1
    adds r0, r1, #0
    cmp r0, #0
    bge .L080AEB94
    adds r0, #0xff
.L080AEB94:
    asrs r0, r0, #8
    ldrh r4, [r2]
    adds r2, r0, r4
    mov r3, sl
    ands r2, r3
    movs r7, #0xf8
    lsls r7, r7, #2
    adds r1, r5, #0
    ands r1, r7
    adds r0, r4, #0
    ands r0, r7
    subs r0, r1, r0
    mov r1, sb
    muls r1, r0, r1
    adds r0, r1, #0
    cmp r0, #0
    bge .L080AEBB8
    adds r0, #0xff
.L080AEBB8:
    asrs r0, r0, #8
    adds r3, r0, r4
    ands r3, r7
    movs r1, #0x1f
    ands r5, r1
    adds r0, r4, #0
    ands r0, r1
    subs r0, r5, r0
    mov r5, sb
    muls r5, r0, r5
    adds r0, r5, #0
    cmp r0, #0
    bge .L080AEBD4
    adds r0, #0xff
.L080AEBD4:
    asrs r0, r0, #8
    adds r0, r0, r4
    ands r0, r1
    ldr r1, .L080AEC58 @ =gPal
    add r1, ip
    orrs r2, r3
    orrs r2, r0
    strh r2, [r1]
    adds r6, #1
    mov r1, r8
    ldr r0, [r1, #0x5c]
    ldr r1, [r1, #0x60]
    adds r0, r0, r1
    cmp r6, r0
    blt .L080AEB6E
.L080AEBF2:
    bl EnablePalSync
    mov r1, r8
    adds r1, #0x4e
    mov r0, r8
    adds r0, #0x64
    ldrh r2, [r1]
    ldrh r0, [r0]
    adds r0, r2, r0
    strh r0, [r1]
    mov r3, sb
    cmp r3, #0
    bne .L080AEC46
    mov r4, r8
    ldr r6, [r4, #0x5c]
    ldr r0, [r4, #0x60]
    adds r0, r6, r0
    cmp r6, r0
    bge .L080AEC40
    ldr r0, .L080AEC58 @ =gPal
    ldr r2, .L080AEC54 @ =0x020144F8
    lsls r1, r6, #1
    adds r3, r1, r0
    adds r2, r1, r2
.L080AEC22:
    ldrh r0, [r2]
    strh r0, [r3]
    ldrh r0, [r2]
    strh r0, [r3]
    ldrh r0, [r2]
    strh r0, [r3]
    adds r3, #2
    adds r2, #2
    adds r6, #1
    mov r5, r8
    ldr r0, [r5, #0x5c]
    ldr r1, [r5, #0x60]
    adds r0, r0, r1
    cmp r6, r0
    blt .L080AEC22
.L080AEC40:
    mov r0, r8
    bl Proc_Break
.L080AEC46:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080AEC54: .4byte 0x020144F8
.L080AEC58: .4byte gPal
    func_end func_080AEB38

    thumb_func_start func_080AEC5C
func_080AEC5C: @ 0x080AEC5C
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r6, r1, #0
    adds r4, r2, #0
    adds r1, r3, #0
    ldr r0, .L080AEC88 @ =0x08CE5DE4
    bl Proc_StartBlocking
    adds r1, r0, #0
    adds r0, #0x64
    movs r2, #0
    strh r5, [r0]
    str r4, [r1, #0x58]
    subs r0, #0x16
    strh r2, [r0]
    cmp r6, #1
    beq .L080AEC98
    cmp r6, #1
    bgt .L080AEC8C
    cmp r6, #0
    beq .L080AEC92
    b .L080AECA8
    .align 2, 0
.L080AEC88: .4byte 0x08CE5DE4
.L080AEC8C:
    cmp r6, #2
    beq .L080AECA0
    b .L080AECA8
.L080AEC92:
    movs r0, #0x80
    str r0, [r1, #0x5c]
    b .L080AECA6
.L080AEC98:
    str r2, [r1, #0x5c]
    movs r0, #0x80
    lsls r0, r0, #2
    b .L080AECA6
.L080AECA0:
    str r2, [r1, #0x5c]
    movs r0, #0x80
    lsls r0, r0, #3
.L080AECA6:
    str r0, [r1, #0x60]
.L080AECA8:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080AEC5C

    thumb_func_start func_080AECB0
func_080AECB0: @ 0x080AECB0
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r6, r1, #0
    adds r4, r2, #0
    adds r1, r3, #0
    ldr r0, .L080AECDC @ =0x08CE5E14
    bl Proc_StartBlocking
    adds r1, r0, #0
    adds r0, #0x64
    movs r2, #0
    strh r5, [r0]
    str r4, [r1, #0x58]
    subs r0, #0x16
    strh r2, [r0]
    cmp r6, #1
    beq .L080AECEC
    cmp r6, #1
    bgt .L080AECE0
    cmp r6, #0
    beq .L080AECE6
    b .L080AECFC
    .align 2, 0
.L080AECDC: .4byte 0x08CE5E14
.L080AECE0:
    cmp r6, #2
    beq .L080AECF4
    b .L080AECFC
.L080AECE6:
    movs r0, #0x80
    str r0, [r1, #0x5c]
    b .L080AECFA
.L080AECEC:
    str r2, [r1, #0x5c]
    movs r0, #0x80
    lsls r0, r0, #2
    b .L080AECFA
.L080AECF4:
    str r2, [r1, #0x5c]
    movs r0, #0x80
    lsls r0, r0, #3
.L080AECFA:
    str r0, [r1, #0x60]
.L080AECFC:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080AECB0
