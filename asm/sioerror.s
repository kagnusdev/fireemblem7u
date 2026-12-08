    .include "asm_prelude.inc"

    thumb_func_start PutSioErrorMessage
PutSioErrorMessage: @ 0x08086668
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x7c
    add r5, sp, #0x18
    bl ResetText
    bl InitTalkTextFont
    add r7, sp, #8
    add r0, sp, #0x10
    mov r8, r0
    mov r4, sp
    movs r6, #2
.L08086684:
    adds r0, r4, #0
    movs r1, #0x16
    bl InitText
    adds r0, r4, #0
    movs r1, #0
    bl Text_SetColor
    adds r4, #8
    subs r6, #1
    cmp r6, #0
    bge .L08086684
    movs r1, #0
    str r1, [r5, #0x30]
    mov r0, sp
    str r0, [r5, #0x34]
    str r7, [r5, #0x38]
    mov r0, r8
    str r0, [r5, #0x3c]
    adds r0, r5, #0
    adds r0, #0x5c
    strh r1, [r0]
    ldr r0, .L080866F4 @ =0x0000074F
    bl DecodeMsg
    str r0, [r5, #0x2c]
    adds r0, r5, #0
    bl func_08082B6C
    ldr r4, .L080866F8 @ =0x02022DE8
    mov r0, sp
    adds r1, r4, #0
    bl PutText
    adds r1, r4, #0
    adds r1, #0xc0
    adds r0, r7, #0
    bl PutText
    movs r0, #0xa0
    lsls r0, r0, #1
    adds r4, r4, r0
    mov r0, r8
    adds r1, r4, #0
    bl PutText
    movs r0, #1
    bl EnableBgSync
    add sp, #0x7c
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080866F4: .4byte 0x0000074F
.L080866F8: .4byte 0x02022DE8
    func_end PutSioErrorMessage

    thumb_func_start OnMain_SioError
OnMain_SioError: @ 0x080866FC
    push {r4, r5, lr}
    sub sp, #8
    movs r0, #0
    bl InitBgs
    bl m4aSoundInit
    bl Proc_Init
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldr r5, .L080867AC @ =gDispIo
    movs r0, #1
    ldrb r1, [r5, #1]
    orrs r0, r1
    movs r1, #3
    rsbs r1, r1, #0
    ands r0, r1
    subs r1, #2
    ands r0, r1
    subs r1, #4
    ands r0, r1
    subs r1, #8
    ands r0, r1
    subs r1, #0x10
    ands r0, r1
    subs r1, #0x20
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r5, #1]
    adds r1, r5, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r2, [r1]
    ands r0, r2
    strb r0, [r1]
    adds r1, #8
    movs r4, #0
    movs r0, #0x10
    strb r0, [r1]
    adds r0, r5, #0
    adds r0, #0x45
    strb r4, [r0]
    adds r0, #1
    strb r4, [r0]
    movs r0, #0
    bl SetOnHBlankA
    strh r4, [r5, #0x38]
    bl SyncDispIo
    str r4, [sp]
    movs r1, #0xc0
    lsls r1, r1, #0x13
    ldr r5, .L080867B0 @ =0x01000008
    mov r0, sp
    adds r2, r5, #0
    bl CpuFastSet
    str r4, [sp, #4]
    add r0, sp, #4
    ldr r1, .L080867B4 @ =0x06008000
    adds r2, r5, #0
    bl CpuFastSet
    bl PutSioErrorMessage
    ldr r0, .L080867B8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0808679C
    movs r0, #0x7b
    bl m4aSongNumStart
.L0808679C:
    ldr r0, .L080867BC @ =OnMain_SioErrorWait
    bl SetMainFunc
    add sp, #8
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L080867AC: .4byte gDispIo
.L080867B0: .4byte 0x01000008
.L080867B4: .4byte 0x06008000
.L080867B8: .4byte gPlaySt
.L080867BC: .4byte OnMain_SioErrorWait
    func_end OnMain_SioError

    thumb_func_start StartSioErrorScreen
StartSioErrorScreen: @ 0x080867C0
    push {lr}
    ldr r1, .L080867E8 @ =0x04000004
    movs r0, #8
    strh r0, [r1]
    ldr r1, .L080867EC @ =0x04000208
    movs r0, #1
    strh r0, [r1]
    movs r1, #0x80
    lsls r1, r1, #0x13
    movs r0, #0
    strh r0, [r1]
    ldr r0, .L080867F0 @ =OnVBlank_SioError
    bl SetOnVBlank
    ldr r0, .L080867F4 @ =OnMain_SioError
    bl SetMainFunc
    pop {r0}
    bx r0
    .align 2, 0
.L080867E8: .4byte 0x04000004
.L080867EC: .4byte 0x04000208
.L080867F0: .4byte OnVBlank_SioError
.L080867F4: .4byte OnMain_SioError
    func_end StartSioErrorScreen
