    .include "asm_prelude.inc"

    thumb_func_start func_08098F88
func_08098F88: @ 0x08098F88
    push {lr}
    sub sp, #0x10
    ldr r0, [r0, #0x2c]
    str r0, [sp]
    ldr r0, .L08098FB8 @ =0x06011000
    str r0, [sp, #4]
    movs r0, #1
    rsbs r0, r0, #0
    str r0, [sp, #8]
    movs r0, #0
    str r0, [sp, #0xc]
    movs r0, #0xa
    movs r1, #7
    movs r2, #0x11
    movs r3, #4
    bl func_08087BFC
    movs r0, #0x7c
    bl SetCgFlags
    add sp, #0x10
    pop {r0}
    bx r0
    .align 2, 0
.L08098FB8: .4byte 0x06011000
    func_end func_08098F88

    thumb_func_start func_08098FBC
func_08098FBC: @ 0x08098FBC
    bx lr
    func_end func_08098FBC

    thumb_func_start func_08098FC0
func_08098FC0: @ 0x08098FC0
    bx lr
    func_end func_08098FC0

    thumb_func_start func_08098FC4
func_08098FC4: @ 0x08098FC4
    push {r4, r5, lr}
    adds r5, r0, #0
    adds r3, r5, #0
    adds r3, #0x29
    ldrb r4, [r3]
    ldr r2, .L08099054 @ =gpKeySt
    ldr r1, [r2]
    movs r0, #0x20
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L08098FE8
    movs r0, #1
    ands r0, r4
    cmp r0, #0
    beq .L08098FE8
    subs r0, r4, #1
    strb r0, [r3]
.L08098FE8:
    ldr r1, [r2]
    movs r0, #0x10
    ldrh r1, [r1, #6]
    ands r0, r1
    adds r3, r5, #0
    adds r3, #0x29
    cmp r0, #0
    beq .L08099006
    ldrb r1, [r3]
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    bne .L08099006
    adds r0, r1, #1
    strb r0, [r3]
.L08099006:
    ldr r1, [r2]
    movs r0, #0x80
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L0809901E
    ldrb r1, [r3]
    lsrs r0, r1, #1
    cmp r0, #0
    bne .L0809901E
    adds r0, r1, #2
    strb r0, [r3]
.L0809901E:
    ldr r1, [r2]
    movs r0, #0x40
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L08099036
    ldrb r1, [r3]
    lsrs r0, r1, #1
    cmp r0, #0
    beq .L08099036
    subs r0, r1, #2
    strb r0, [r3]
.L08099036:
    ldrb r3, [r3]
    cmp r4, r3
    beq .L08099060
    ldr r0, .L08099058 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809904E
    ldr r0, .L0809905C @ =0x00000385
    bl m4aSongNumStart
.L0809904E:
    movs r0, #1
    b .L08099062
    .align 2, 0
.L08099054: .4byte gpKeySt
.L08099058: .4byte gPlaySt
.L0809905C: .4byte 0x00000385
.L08099060:
    movs r0, #0
.L08099062:
    pop {r4, r5}
    pop {r1}
    bx r1
    func_end func_08098FC4

    thumb_func_start func_08099068
func_08099068: @ 0x08099068
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    ldr r0, .L0809909C @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r6, #1
    adds r0, r6, #0
    ands r0, r1
    cmp r0, #0
    beq .L080990FC
    adds r0, r4, #0
    adds r0, #0x29
    ldrb r1, [r0]
    adds r0, #7
    adds r0, r0, r1
    ldrb r0, [r0]
    cmp r0, #1
    bne .L080990E0
    cmp r1, #1
    beq .L080990BC
    cmp r1, #1
    bgt .L080990A0
    cmp r1, #0
    beq .L080990AA
    b .L080990E0
    .align 2, 0
.L0809909C: .4byte gpKeySt
.L080990A0:
    cmp r1, #2
    beq .L080990B0
    cmp r1, #3
    beq .L080990B6
    b .L080990E0
.L080990AA:
    adds r0, r4, #0
    movs r1, #2
    b .L080990C0
.L080990B0:
    adds r0, r4, #0
    movs r1, #3
    b .L080990C0
.L080990B6:
    adds r0, r4, #0
    movs r1, #4
    b .L080990C0
.L080990BC:
    adds r0, r4, #0
    movs r1, #5
.L080990C0:
    bl Proc_Goto
    ldr r0, .L080990D8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08099168
    ldr r0, .L080990DC @ =0x0000038A
    bl m4aSongNumStart
    b .L08099168
    .align 2, 0
.L080990D8: .4byte gPlaySt
.L080990DC: .4byte 0x0000038A
.L080990E0:
    ldr r0, .L080990F8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08099168
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L08099168
    .align 2, 0
.L080990F8: .4byte gPlaySt
.L080990FC:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L08099128
    adds r0, r4, #0
    movs r1, #6
    bl Proc_Goto
    ldr r0, .L08099120 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08099168
    ldr r0, .L08099124 @ =0x0000038B
    bl m4aSongNumStart
    b .L08099168
    .align 2, 0
.L08099120: .4byte gPlaySt
.L08099124: .4byte 0x0000038B
.L08099128:
    adds r0, r4, #0
    bl func_08098FC4
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08099168
    adds r5, r4, #0
    adds r5, #0x29
    ldrb r1, [r5]
    adds r2, r6, #0
    ands r2, r1
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #4
    adds r0, #0x1c
    lsrs r1, r1, #1
    lsls r1, r1, #4
    adds r1, #0x50
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #8
    bl ShowSysHandCursor
    ldr r1, .L08099170 @ =0x08CC50C0
    ldrb r5, [r5]
    lsls r0, r5, #2
    adds r0, r0, r1
    ldr r0, [r0]
    str r0, [r4, #0x2c]
    adds r0, r4, #0
    bl func_08098F88
.L08099168:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08099170: .4byte 0x08CC50C0
    func_end func_08099068

    thumb_func_start func_08099174
func_08099174: @ 0x08099174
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
    func_end func_08099174

    thumb_func_start func_08099198
func_08099198: @ 0x08099198
    push {lr}
    adds r1, r0, #0
    adds r1, #0x29
    ldrb r1, [r1]
    cmp r1, #1
    beq .L080991D0
    cmp r1, #1
    bgt .L080991AE
    cmp r1, #0
    beq .L080991B8
    b .L080991D6
.L080991AE:
    cmp r1, #2
    beq .L080991C0
    cmp r1, #3
    beq .L080991C8
    b .L080991D6
.L080991B8:
    movs r1, #2
    bl Proc_Goto
    b .L080991D6
.L080991C0:
    movs r1, #3
    bl Proc_Goto
    b .L080991D6
.L080991C8:
    movs r1, #4
    bl Proc_Goto
    b .L080991D6
.L080991D0:
    movs r1, #5
    bl Proc_Goto
.L080991D6:
    pop {r0}
    bx r0
    func_end func_08099198

    thumb_func_start func_080991DC
func_080991DC: @ 0x080991DC
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080991F4 @ =0x08CC4FE0
    bl Proc_StartBlocking
    adds r1, r0, #0
    adds r0, #0x29
    strb r4, [r0]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080991F4: .4byte 0x08CC4FE0
    func_end func_080991DC

    thumb_func_start func_080991F8
func_080991F8: @ 0x080991F8
    push {lr}
    adds r1, r0, #0
    cmp r1, #1
    beq .L08099224
    cmp r1, #1
    bgt .L0809920A
    cmp r1, #0
    beq .L08099230
    b .L08099238
.L0809920A:
    cmp r1, #2
    beq .L08099214
    cmp r1, #3
    beq .L0809921A
    b .L08099238
.L08099214:
    bl func_080992F4
    b .L0809921E
.L0809921A:
    bl func_08099330
.L0809921E:
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    b .L0809923A
.L08099224:
    ldr r0, .L08099234 @ =gPlaySt
    adds r0, #0x2b
    ldrb r0, [r0]
    ands r1, r0
    cmp r1, #0
    beq .L08099238
.L08099230:
    movs r0, #1
    b .L0809923A
    .align 2, 0
.L08099234: .4byte gPlaySt
.L08099238:
    movs r0, #0
.L0809923A:
    pop {r1}
    bx r1
    func_end func_080991F8

    thumb_func_start func_08099240
func_08099240: @ 0x08099240
    push {r4, lr}
    ldr r4, .L08099264 @ =gPlaySt
    movs r0, #0xe
    ldrsb r0, [r4, r0]
    bl GetChapterInfo
    movs r1, #0
    ldrb r4, [r4, #0x1b]
    cmp r4, #3
    bne .L08099256
    movs r1, #2
.L08099256:
    adds r0, #0x7c
    adds r0, r0, r1
    ldrh r0, [r0]
    pop {r4}
    pop {r1}
    bx r1
    .align 2, 0
.L08099264: .4byte gPlaySt
    func_end func_08099240

    thumb_func_start func_08099268
func_08099268: @ 0x08099268
    push {lr}
    ldr r0, .L08099280 @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl GetChapterInfo
    adds r0, #0x7a
    ldrh r0, [r0]
    pop {r1}
    bx r1
    .align 2, 0
.L08099280: .4byte gPlaySt
    func_end func_08099268

    thumb_func_start func_08099284
func_08099284: @ 0x08099284
    push {lr}
    ldr r0, .L0809929C @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl GetChapterInfo
    adds r0, #0x80
    ldrh r0, [r0]
    pop {r1}
    bx r1
    .align 2, 0
.L0809929C: .4byte gPlaySt
    func_end func_08099284

    thumb_func_start func_080992A0
func_080992A0: @ 0x080992A0
    push {lr}
    ldr r0, .L080992B8 @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl GetChapterInfo
    adds r0, #0x83
    ldrb r0, [r0]
    pop {r1}
    bx r1
    .align 2, 0
.L080992B8: .4byte gPlaySt
    func_end func_080992A0

    thumb_func_start func_080992BC
func_080992BC: @ 0x080992BC
    push {lr}
    ldr r0, .L080992D4 @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    bl GetChapterInfo
    adds r0, #0x82
    ldrb r0, [r0]
    pop {r1}
    bx r1
    .align 2, 0
.L080992D4: .4byte gPlaySt
    func_end func_080992BC

    thumb_func_start func_080992D8
func_080992D8: @ 0x080992D8
    push {lr}
    bl func_08099240
    cmp r0, #0
    beq .L080992EE
    bl func_08099268
    cmp r0, #0
    bne .L080992EE
    movs r0, #1
    b .L080992F0
.L080992EE:
    movs r0, #0
.L080992F0:
    pop {r1}
    bx r1
    func_end func_080992D8

    thumb_func_start func_080992F4
func_080992F4: @ 0x080992F4
    push {lr}
    ldr r1, .L08099310 @ =gPlaySt
    movs r0, #0x40
    ldrb r1, [r1, #0x14]
    ands r0, r1
    cmp r0, #0
    bne .L0809930A
    bl func_08099240
    cmp r0, #0
    bne .L08099314
.L0809930A:
    movs r0, #0
    b .L08099316
    .align 2, 0
.L08099310: .4byte gPlaySt
.L08099314:
    movs r0, #1
.L08099316:
    pop {r1}
    bx r1
    func_end func_080992F4

    thumb_func_start func_0809931C
func_0809931C: @ 0x0809931C
    push {lr}
    bl func_080992BC
    cmp r0, #0x41
    beq .L0809932A
    movs r0, #0
    b .L0809932C
.L0809932A:
    movs r0, #1
.L0809932C:
    pop {r1}
    bx r1
    func_end func_0809931C

    thumb_func_start func_08099330
func_08099330: @ 0x08099330
    push {lr}
    bl func_0809931C
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    pop {r1}
    bx r1
    func_end func_08099330

    thumb_func_start func_08099340
func_08099340: @ 0x08099340
    ldr r0, .L08099350 @ =gPlaySt
    ldrb r0, [r0, #0xe]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0x12
    bgt .L08099354
    movs r0, #0
    b .L08099356
    .align 2, 0
.L08099350: .4byte gPlaySt
.L08099354:
    movs r0, #1
.L08099356:
    bx lr
    func_end func_08099340
