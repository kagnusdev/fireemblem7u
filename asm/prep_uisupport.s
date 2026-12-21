    .include "asm_prelude.inc"

    thumb_func_start func_0809B040
func_0809B040: @ 0x0809B040
    ldr r0, .L0809B048 @ =0x02012BF8
    ldr r0, [r0]
    bx lr
    .align 2, 0
.L0809B048: .4byte 0x02012BF8
    func_end func_0809B040

    thumb_func_start func_0809B04C
func_0809B04C: @ 0x0809B04C
    adds r1, r0, #0
    ldr r0, .L0809B05C @ =0x02012BF8
    ldr r0, [r0]
    subs r0, #1
    cmp r1, r0
    bge .L0809B060
    adds r0, r1, #1
    b .L0809B062
    .align 2, 0
.L0809B05C: .4byte 0x02012BF8
.L0809B060:
    movs r0, #0
.L0809B062:
    bx lr
    func_end func_0809B04C

    thumb_func_start func_0809B064
func_0809B064: @ 0x0809B064
    cmp r0, #0
    bne .L0809B06C
    ldr r0, .L0809B070 @ =0x02012BF8
    ldr r0, [r0]
.L0809B06C:
    subs r0, #1
    bx lr
    .align 2, 0
.L0809B070: .4byte 0x02012BF8
    func_end func_0809B064

    thumb_func_start func_0809B074
func_0809B074: @ 0x0809B074
    ldr r2, .L0809B088 @ =0x08CC5798
    ldr r3, [r2]
    lsls r2, r0, #1
    adds r2, r2, r0
    lsls r2, r2, #3
    adds r2, r2, r3
    adds r2, #2
    adds r2, r2, r1
    ldrb r0, [r2]
    bx lr
    .align 2, 0
.L0809B088: .4byte 0x08CC5798
    func_end func_0809B074

    thumb_func_start func_0809B08C
func_0809B08C: @ 0x0809B08C
    ldr r2, .L0809B0A0 @ =0x08CC5798
    ldr r3, [r2]
    lsls r2, r0, #1
    adds r2, r2, r0
    lsls r2, r2, #3
    adds r2, r2, r3
    adds r2, #9
    adds r2, r2, r1
    ldrb r0, [r2]
    bx lr
    .align 2, 0
.L0809B0A0: .4byte 0x08CC5798
    func_end func_0809B08C

    thumb_func_start func_0809B0A4
func_0809B0A4: @ 0x0809B0A4
    ldr r2, .L0809B0BC @ =0x08CC5798
    ldr r3, [r2]
    lsls r2, r0, #1
    adds r2, r2, r0
    lsls r2, r2, #3
    adds r2, r2, r3
    adds r2, #0x10
    adds r2, r2, r1
    movs r0, #0
    ldrsb r0, [r2, r0]
    bx lr
    .align 2, 0
.L0809B0BC: .4byte 0x08CC5798
    func_end func_0809B0A4

    thumb_func_start func_0809B0C0
func_0809B0C0: @ 0x0809B0C0
    push {r4, r5, lr}
    adds r5, r1, #0
    ldr r4, .L0809B0E0 @ =0x08BDCE4C
    bl func_0809B0E4
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    adds r4, #0x2c
    adds r0, r0, r4
    ldr r0, [r0]
    adds r0, r0, r5
    ldrb r0, [r0]
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L0809B0E0: .4byte 0x08BDCE4C
    func_end func_0809B0C0

    thumb_func_start func_0809B0E4
func_0809B0E4: @ 0x0809B0E4
    ldr r1, .L0809B0F4 @ =0x08CC5798
    ldr r2, [r1]
    lsls r1, r0, #1
    adds r1, r1, r0
    lsls r1, r1, #3
    adds r1, r1, r2
    ldrb r0, [r1]
    bx lr
    .align 2, 0
.L0809B0F4: .4byte 0x08CC5798
    func_end func_0809B0E4

    thumb_func_start func_0809B0F8
func_0809B0F8: @ 0x0809B0F8
    ldr r1, .L0809B108 @ =0x08CC5798
    ldr r2, [r1]
    lsls r1, r0, #1
    adds r1, r1, r0
    lsls r1, r1, #3
    adds r1, r1, r2
    ldrb r0, [r1, #1]
    bx lr
    .align 2, 0
.L0809B108: .4byte 0x08CC5798
    func_end func_0809B0F8

    thumb_func_start func_0809B10C
func_0809B10C: @ 0x0809B10C
    push {r4, r5, lr}
    adds r5, r0, #0
    movs r4, #1
.L0809B112:
    adds r0, r4, #0
    bl GetUnit
    adds r2, r0, #0
    cmp r2, #0
    beq .L0809B140
    ldr r3, [r2]
    cmp r3, #0
    beq .L0809B140
    ldr r0, [r2, #0xc]
    ldr r1, .L0809B13C @ =0x00010004
    ands r0, r1
    cmp r0, #0
    bne .L0809B140
    ldrb r0, [r3, #4]
    cmp r0, r5
    bne .L0809B140
    ldr r0, [r2, #4]
    ldrb r0, [r0, #4]
    b .L0809B152
    .align 2, 0
.L0809B13C: .4byte 0x00010004
.L0809B140:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0809B112
    ldr r2, .L0809B158 @ =0x08BDCE4C
    subs r1, r5, #1
    movs r0, #0x34
    muls r0, r1, r0
    adds r0, r0, r2
    ldrb r0, [r0, #5]
.L0809B152:
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L0809B158: .4byte 0x08BDCE4C
    func_end func_0809B10C

    thumb_func_start func_0809B15C
func_0809B15C: @ 0x0809B15C
    adds r2, r0, #0
    ldr r1, .L0809B164 @ =0x08C9F9F4
    b .L0809B17A
    .align 2, 0
.L0809B164: .4byte 0x08C9F9F4
.L0809B168:
    ldrb r0, [r1]
    cmp r0, r2
    beq .L0809B174
    ldrb r0, [r1, #1]
    cmp r0, r2
    bne .L0809B178
.L0809B174:
    movs r0, #1
    b .L0809B182
.L0809B178:
    adds r1, #0x14
.L0809B17A:
    ldrb r0, [r1]
    cmp r0, #0
    bne .L0809B168
    movs r0, #0
.L0809B182:
    bx lr
    func_end func_0809B15C

    thumb_func_start func_0809B184
func_0809B184: @ 0x0809B184
    push {r4, r5, r6, lr}
    ldr r6, .L0809B18C @ =0x08C9F9F4
    b .L0809B1B8
    .align 2, 0
.L0809B18C: .4byte 0x08C9F9F4
.L0809B190:
    ldrb r0, [r6]
    movs r1, #0
    bl MetaSave_SetMetCharacter
    ldrb r0, [r6, #1]
    movs r1, #0
    bl MetaSave_SetMetCharacter
    ldrb r4, [r6]
    ldrb r5, [r6, #1]
    adds r0, r4, #0
    adds r1, r5, #0
    bl func_0809EBC0
    adds r2, r0, #0
    adds r0, r4, #0
    adds r1, r5, #0
    bl func_0809EE50
    adds r6, #0x14
.L0809B1B8:
    ldrb r0, [r6]
    cmp r0, #0
    bne .L0809B190
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_0809B184

    thumb_func_start func_0809B1C4
func_0809B1C4: @ 0x0809B1C4
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x90
    adds r4, r0, #0
    mov r1, sp
    movs r0, #0
    strh r0, [r1]
    ldr r7, .L0809B344 @ =0x08CC5798
    ldr r1, [r7]
    ldr r2, .L0809B348 @ =0x01000600
    mov r0, sp
    bl CpuSet
    ldr r5, .L0809B34C @ =0x02012BF8
    movs r1, #0
    str r1, [r5]
    adds r4, #0x42
    movs r0, #0
    ldrsb r0, [r4, r0]
    cmp r0, #0
    bne .L0809B1F6
    b .L0809B35C
.L0809B1F6:
    add r0, sp, #0x24
    strh r1, [r0]
    add r1, sp, #4
    ldr r2, .L0809B350 @ =0x01000010
    bl CpuSet
    movs r4, #1
.L0809B204:
    adds r0, r4, #0
    bl GetUnit
    cmp r0, #0
    beq .L0809B234
    ldr r2, [r0]
    cmp r2, #0
    beq .L0809B234
    ldr r0, [r0, #0xc]
    ldr r1, .L0809B354 @ =0x00010004
    ands r0, r1
    cmp r0, #0
    bne .L0809B234
    ldrb r1, [r2, #4]
    lsrs r2, r1, #5
    lsls r2, r2, #2
    add r2, sp
    movs r0, #0x1f
    ands r0, r1
    movs r1, #1
    lsls r1, r0
    ldr r0, [r2, #4]
    orrs r0, r1
    str r0, [r2, #4]
.L0809B234:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0809B204
    movs r4, #1
    ldr r0, .L0809B34C @ =0x02012BF8
    mov sb, r0
.L0809B240:
    adds r0, r4, #0
    bl GetUnit
    adds r5, r0, #0
    adds r4, #1
    str r4, [sp, #0x8c]
    cmp r5, #0
    beq .L0809B33A
    ldr r2, [r5]
    cmp r2, #0
    beq .L0809B33A
    ldr r0, [r5, #0xc]
    ldr r1, .L0809B354 @ =0x00010004
    ands r0, r1
    cmp r0, #0
    bne .L0809B33A
    ldrb r0, [r2, #4]
    bl func_0809C524
    cmp r0, #0
    beq .L0809B33A
    mov r0, sb
    ldr r1, [r0]
    ldr r0, .L0809B344 @ =0x08CC5798
    ldr r2, [r0]
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    adds r0, r0, r2
    ldr r1, [r5]
    ldrb r1, [r1, #4]
    strb r1, [r0]
    mov r0, sb
    ldr r1, [r0]
    ldr r0, .L0809B344 @ =0x08CC5798
    ldr r2, [r0]
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    adds r0, r0, r2
    ldr r1, [r5, #4]
    ldrb r1, [r1, #4]
    strb r1, [r0, #1]
    movs r6, #0
    ldr r0, [r5]
    ldrb r1, [r0, #4]
    subs r1, #1
    movs r0, #0x34
    muls r0, r1, r0
    ldr r1, .L0809B358 @ =0x08BDCE78
    adds r0, r0, r1
    ldr r0, [r0]
    ldrb r0, [r0, #0x15]
    cmp r6, r0
    bge .L0809B332
    ldr r7, .L0809B34C @ =0x02012BF8
    ldr r0, .L0809B344 @ =0x08CC5798
    mov r8, r0
    mov sl, r1
.L0809B2B6:
    ldr r0, [r7]
    adds r1, r6, #0
    bl func_0809B0C0
    adds r4, r0, #0
    adds r0, r5, #0
    adds r1, r6, #0
    bl GetUnitSupportLevel
    ldr r2, [r7]
    mov r1, r8
    ldr r3, [r1]
    lsls r1, r2, #1
    adds r1, r1, r2
    lsls r1, r1, #3
    adds r1, r1, r3
    adds r1, #2
    adds r1, r1, r6
    strb r0, [r1]
    adds r0, r4, #0
    bl func_0809B10C
    ldr r2, [r7]
    mov r1, r8
    ldr r3, [r1]
    lsls r1, r2, #1
    adds r1, r1, r2
    lsls r1, r1, #3
    adds r1, r1, r3
    adds r1, #9
    adds r1, r1, r6
    strb r0, [r1]
    ldr r0, [r7]
    mov r1, r8
    ldr r2, [r1]
    lsls r1, r0, #1
    adds r1, r1, r0
    lsls r1, r1, #3
    adds r1, r1, r2
    adds r1, #0x10
    adds r1, r1, r6
    asrs r0, r4, #5
    lsls r0, r0, #2
    add r0, sp
    movs r2, #0x1f
    ands r2, r4
    ldr r0, [r0, #4]
    lsrs r0, r2
    movs r2, #1
    ands r0, r2
    strb r0, [r1]
    adds r6, #1
    ldr r0, [r5]
    ldrb r1, [r0, #4]
    subs r1, #1
    movs r0, #0x34
    muls r0, r1, r0
    add r0, sl
    ldr r0, [r0]
    ldrb r0, [r0, #0x15]
    cmp r6, r0
    blt .L0809B2B6
.L0809B332:
    mov r1, sb
    ldr r0, [r1]
    adds r0, #1
    str r0, [r1]
.L0809B33A:
    ldr r4, [sp, #0x8c]
    cmp r4, #0x3f
    bgt .L0809B342
    b .L0809B240
.L0809B342:
    b .L0809B430
    .align 2, 0
.L0809B344: .4byte 0x08CC5798
.L0809B348: .4byte 0x01000600
.L0809B34C: .4byte 0x02012BF8
.L0809B350: .4byte 0x01000010
.L0809B354: .4byte 0x00010004
.L0809B358: .4byte 0x08BDCE78
.L0809B35C:
    add r4, sp, #0x28
    adds r0, r4, #0
    bl ReadGlobalSaveInfo
    ldr r0, .L0809B3D4 @ =0x0000055B
    bl DecodeMsg
    bl SetTacticianName
    movs r6, #0
    add r0, sp, #0x28
    mov sl, r0
    ldr r1, .L0809B3D8 @ =0x08BDCE4C
    mov sb, r1
.L0809B378:
    adds r0, r6, #0
    mov r1, sl
    bl MetaSave_HasMetCharacter
    lsls r0, r0, #0x18
    adds r1, r6, #1
    mov r8, r1
    cmp r0, #0
    beq .L0809B42A
    adds r0, r6, #0
    bl func_0809C524
    cmp r0, #0
    beq .L0809B42A
    ldr r1, [r5]
    ldr r2, [r7]
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    adds r0, r0, r2
    strb r6, [r0]
    ldr r0, [r5]
    ldr r2, [r7]
    lsls r1, r0, #1
    adds r1, r1, r0
    lsls r1, r1, #3
    adds r1, r1, r2
    subs r2, r6, #1
    movs r0, #0x34
    muls r0, r2, r0
    add r0, sb
    ldrb r0, [r0, #5]
    strb r0, [r1, #1]
    ldr r1, [r5]
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    ldr r1, [r7]
    adds r1, r1, r0
    adds r1, #2
    adds r0, r6, #0
    mov r2, sl
    bl func_0809ED34
    movs r4, #0
    b .L0809B41A
    .align 2, 0
.L0809B3D4: .4byte 0x0000055B
.L0809B3D8: .4byte 0x08BDCE4C
.L0809B3DC:
    ldr r0, [r5]
    adds r1, r4, #0
    bl func_0809B0C0
    ldr r1, [r5]
    ldr r3, [r7]
    lsls r2, r1, #1
    adds r2, r2, r1
    lsls r2, r2, #3
    adds r2, r2, r3
    adds r2, #9
    adds r2, r2, r4
    subs r3, r0, #1
    movs r1, #0x34
    muls r1, r3, r1
    add r1, sb
    ldrb r1, [r1, #5]
    strb r1, [r2]
    add r1, sp, #0x28
    bl MetaSave_HasMetCharacter
    ldr r2, [r5]
    ldr r3, [r7]
    lsls r1, r2, #1
    adds r1, r1, r2
    lsls r1, r1, #3
    adds r1, r1, r3
    adds r1, #0x10
    adds r1, r1, r4
    strb r0, [r1]
    adds r4, #1
.L0809B41A:
    adds r0, r6, #0
    bl func_0809C524
    cmp r4, r0
    blt .L0809B3DC
    ldr r0, [r5]
    adds r0, #1
    str r0, [r5]
.L0809B42A:
    mov r6, r8
    cmp r6, #0xff
    ble .L0809B378
.L0809B430:
    add sp, #0x90
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809B1C4

    thumb_func_start func_0809B440
func_0809B440: @ 0x0809B440
    push {r4, r5, lr}
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L0809B474
    movs r4, #1
.L0809B450:
    adds r0, r4, #0
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L0809B46C
    ldr r0, [r1]
    cmp r0, #0
    beq .L0809B46C
    adds r0, r1, #0
    bl GetUnitSMSId
    bl UseUnitSprite
.L0809B46C:
    adds r4, #1
    cmp r4, #0x3f
    ble .L0809B450
    b .L0809B49C
.L0809B474:
    movs r4, #0
    ldr r0, .L0809B4A8 @ =0x02012BF8
    ldr r0, [r0]
    cmp r4, r0
    bge .L0809B49C
    movs r5, #0
.L0809B480:
    ldr r0, .L0809B4AC @ =0x08CC5798
    ldr r0, [r0]
    adds r0, r5, r0
    ldrb r0, [r0, #1]
    bl GetClassSMSId
    bl UseUnitSprite
    adds r5, #0x18
    adds r4, #1
    ldr r0, .L0809B4A8 @ =0x02012BF8
    ldr r0, [r0]
    cmp r4, r0
    blt .L0809B480
.L0809B49C:
    bl ForceSyncUnitSpriteSheet
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809B4A8: .4byte 0x02012BF8
.L0809B4AC: .4byte 0x08CC5798
    func_end func_0809B440

    thumb_func_start func_0809B4B0
func_0809B4B0: @ 0x0809B4B0
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    movs r6, #0
    movs r4, #0
    ldr r7, .L0809B4BC @ =0x08BDCE78
    b .L0809B4CC
    .align 2, 0
.L0809B4BC: .4byte 0x08BDCE78
.L0809B4C0:
    adds r0, r5, #0
    adds r1, r4, #0
    bl func_0809B074
    adds r6, r6, r0
    adds r4, #1
.L0809B4CC:
    adds r0, r5, #0
    bl func_0809B0E4
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    adds r0, r0, r7
    ldr r0, [r0]
    ldrb r0, [r0, #0x15]
    cmp r4, r0
    blt .L0809B4C0
    adds r0, r6, #0
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809B4B0

    thumb_func_start func_0809B4EC
func_0809B4EC: @ 0x0809B4EC
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r6, r1, #0
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809B508
    adds r0, r6, #0
    bl func_0809B4B0
    cmp r0, #5
    beq .L0809B54A
    b .L0809B550
.L0809B508:
    movs r0, #0
    mov r8, r0
    adds r0, r6, #0
    bl func_0809B4B0
    mov sb, r0
    adds r0, r6, #0
    bl func_0809B0E4
    bl func_0809C524
    adds r7, r0, #0
    movs r5, #0
    cmp r8, r7
    bge .L0809B546
.L0809B526:
    adds r0, r6, #0
    bl func_0809B0E4
    adds r4, r0, #0
    adds r0, r6, #0
    adds r1, r5, #0
    bl func_0809B0C0
    adds r1, r0, #0
    adds r0, r4, #0
    bl func_0809EBC0
    add r8, r0
    adds r5, #1
    cmp r5, r7
    blt .L0809B526
.L0809B546:
    cmp r8, sb
    bne .L0809B54E
.L0809B54A:
    movs r0, #2
    b .L0809B55A
.L0809B54E:
    mov r0, sb
.L0809B550:
    cmp r0, #0
    beq .L0809B558
    movs r0, #1
    b .L0809B55A
.L0809B558:
    movs r0, #0
.L0809B55A:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809B4EC

    thumb_func_start func_0809B568
func_0809B568: @ 0x0809B568
    push {r4, r5, r6, lr}
    ldr r4, .L0809B5E0 @ =0x02012A90
    bl func_0809EC90
    adds r5, r0, #0
    adds r4, #8
    adds r0, r4, #0
    bl ClearText
    movs r6, #0
    cmp r5, #0x64
    bne .L0809B582
    movs r6, #4
.L0809B582:
    ldr r0, .L0809B5E4 @ =0x000012C9
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0
    adds r2, r6, #0
    bl Text_InsertDrawString
    adds r0, r4, #0
    movs r1, #0x30
    bl Text_SetCursor
    movs r1, #2
    cmp r5, #0x64
    bne .L0809B5A4
    movs r1, #4
.L0809B5A4:
    adds r0, r4, #0
    bl Text_SetColor
    adds r0, r4, #0
    adds r1, r5, #0
    bl Text_DrawNumberOrBlank
    adds r0, r4, #0
    movs r1, #1
    bl Text_Skip
    movs r2, #0
    cmp r5, #0x64
    bne .L0809B5C2
    movs r2, #4
.L0809B5C2:
    ldr r3, .L0809B5E8 @ =0x0840F420
    adds r0, r4, #0
    movs r1, #0x38
    bl Text_InsertDrawString
    ldr r1, .L0809B5EC @ =0x02023108
    adds r0, r4, #0
    bl PutText
    movs r0, #1
    bl EnableBgSync
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809B5E0: .4byte 0x02012A90
.L0809B5E4: .4byte 0x000012C9
.L0809B5E8: .4byte 0x0840F420
.L0809B5EC: .4byte 0x02023108
    func_end func_0809B568

    thumb_func_start func_0809B5F0
func_0809B5F0: @ 0x0809B5F0
    movs r1, #0
    str r1, [r0, #0x2c]
    adds r2, r0, #0
    adds r2, #0x40
    strb r1, [r2]
    str r1, [r0, #0x34]
    str r1, [r0, #0x38]
    subs r1, #1
    str r1, [r0, #0x3c]
    bx lr
    func_end func_0809B5F0

    thumb_func_start func_0809B604
func_0809B604: @ 0x0809B604
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #4
    mov r8, r0
    bl func_0809B040
    adds r7, r0, #0
    movs r6, #0
    cmp r6, r7
    bge .L0809B65E
.L0809B61A:
    adds r0, r6, #0
    movs r1, #3
    bl __divsi3
    lsls r0, r0, #4
    mov r2, r8
    ldr r1, [r2, #0x34]
    subs r1, #0x4c
    subs r5, r0, r1
    adds r0, r6, #0
    movs r1, #3
    bl __modsi3
    lsls r0, r0, #6
    adds r4, r0, #0
    adds r4, #0x18
    adds r0, r5, #0
    subs r0, #0x4c
    cmp r0, #0x30
    bhi .L0809B658
    adds r0, r6, #0
    bl func_0809B0F8
    str r0, [sp]
    movs r0, #0
    adds r1, r4, #0
    adds r2, r5, #0
    movs r3, #0xc8
    lsls r3, r3, #8
    bl func_0802619C
.L0809B658:
    adds r6, #1
    cmp r6, r7
    blt .L0809B61A
.L0809B65E:
    bl func_08025518
    add sp, #4
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809B604

    thumb_func_start func_0809B670
func_0809B670: @ 0x0809B670
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x3c]
    movs r1, #1
    rsbs r1, r1, #0
    cmp r0, r1
    beq .L0809B6F8
    str r0, [r4, #0x38]
    str r1, [r4, #0x3c]
    movs r1, #3
    bl __divsi3
    adds r1, r0, #0
    ldr r0, [r4, #0x34]
    cmp r0, #0
    bge .L0809B692
    adds r0, #0xf
.L0809B692:
    asrs r0, r0, #4
    subs r0, r1, r0
    lsls r0, r0, #4
    adds r0, #0x4c
    cmp r0, #0x4c
    bgt .L0809B6AC
    cmp r1, #0
    bne .L0809B6A6
    str r1, [r4, #0x34]
    b .L0809B6AC
.L0809B6A6:
    subs r0, r1, #1
    lsls r0, r0, #4
    str r0, [r4, #0x34]
.L0809B6AC:
    ldr r0, [r4, #0x38]
    movs r1, #3
    bl __divsi3
    adds r5, r0, #0
    ldr r0, [r4, #0x34]
    cmp r0, #0
    bge .L0809B6BE
    adds r0, #0xf
.L0809B6BE:
    asrs r0, r0, #4
    subs r0, r5, r0
    lsls r0, r0, #4
    adds r0, #0x4c
    cmp r0, #0x7b
    ble .L0809B6F8
    bl func_0809B040
    subs r0, #1
    movs r1, #3
    bl __divsi3
    cmp r5, r0
    bne .L0809B6EA
    bl func_0809B040
    subs r0, #1
    movs r1, #3
    bl __divsi3
    subs r0, #3
    b .L0809B6F4
.L0809B6EA:
    ldr r0, [r4, #0x38]
    movs r1, #3
    bl __divsi3
    subs r0, #2
.L0809B6F4:
    lsls r0, r0, #4
    str r0, [r4, #0x34]
.L0809B6F8:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0809B670

    thumb_func_start func_0809B700
func_0809B700: @ 0x0809B700
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    adds r7, r0, #0
    ldr r4, .L0809B930 @ =gDispIo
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
    movs r2, #3
    ldrb r0, [r4, #0x10]
    orrs r0, r2
    strb r0, [r4, #0x10]
    ldrb r5, [r4, #0x14]
    ands r1, r5
    movs r0, #1
    orrs r1, r0
    strb r1, [r4, #0x14]
    ldrb r0, [r4, #0x18]
    orrs r2, r0
    strb r2, [r4, #0x18]
    bl InitFaces
    bl ResetText
    bl InitIcons
    bl UnpackUiWindowFrameGraphics
    bl ApplySystemObjectsGraphics
    movs r0, #0xe
    bl ApplyIconPalettes
    adds r0, r7, #0
    bl func_0809B670
    movs r0, #0
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    movs r0, #1
    movs r1, #0
    movs r2, #0
    bl SetBgOffset
    ldr r1, .L0809B934 @ =0x0000FFD8
    ldr r2, [r7, #0x34]
    subs r2, #0x4c
    lsls r2, r2, #0x10
    lsrs r2, r2, #0x10
    movs r0, #2
    bl SetBgOffset
    bl PrepRestartMuralBackground
    bl ApplyUnitSpritePalettes
    bl ResetUnitSprites
    adds r0, r7, #0
    bl func_0809B440
    movs r0, #0xa0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    ldr r0, .L0809B938 @ =gBg1Tm
    ldr r1, .L0809B93C @ =0x0840EBE8
    movs r2, #0xa5
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    movs r0, #7
    bl EnableBgSync
    bl func_0809B040
    cmp r0, #0
    beq .L0809B826
    adds r0, r7, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    ldr r4, [r7, #0x38]
    adds r0, r4, #0
    movs r1, #3
    bl __modsi3
    lsls r0, r0, #6
    adds r5, r0, #0
    adds r5, #0x14
    adds r0, r4, #0
    movs r1, #3
    bl __divsi3
    ldr r1, [r7, #0x34]
    cmp r1, #0
    bge .L0809B812
    adds r1, #0xf
.L0809B812:
    asrs r1, r1, #4
    subs r1, r0, r1
    lsls r1, r1, #4
    adds r1, #0x4c
    movs r3, #0x80
    lsls r3, r3, #4
    adds r0, r5, #0
    movs r2, #7
    bl ShowSysHandCursor
.L0809B826:
    ldr r1, .L0809B930 @ =gDispIo
    mov ip, r1
    movs r6, #0x20
    ldrb r0, [r1, #1]
    orrs r0, r6
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    mov r2, ip
    strb r0, [r2, #1]
    mov r0, ip
    adds r0, #0x2d
    movs r5, #0
    mov r8, r5
    mov r1, r8
    strb r1, [r0]
    mov r1, ip
    adds r1, #0x31
    movs r0, #0x4c
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x8c
    strb r0, [r1]
    movs r2, #0x34
    add r2, ip
    mov sb, r2
    movs r0, #1
    ldrb r1, [r2]
    orrs r1, r0
    movs r5, #2
    orrs r1, r5
    movs r2, #4
    orrs r1, r2
    movs r4, #8
    orrs r1, r4
    movs r3, #0x10
    orrs r1, r3
    movs r2, #0x36
    add r2, ip
    mov sl, r2
    ldrb r5, [r2]
    orrs r0, r5
    movs r2, #2
    orrs r0, r2
    subs r2, #7
    ands r0, r2
    orrs r0, r4
    orrs r0, r3
    orrs r1, r6
    mov r5, sb
    strb r1, [r5]
    orrs r0, r6
    mov r1, sl
    strb r0, [r1]
    mov r1, ip
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r2, [r1]
    orrs r0, r2
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x44
    mov r5, r8
    strb r5, [r0]
    adds r0, #1
    strb r5, [r0]
    adds r1, #0xa
    movs r0, #0x10
    strb r0, [r1]
    ldr r0, .L0809B940 @ =0x0000FFE0
    mov r1, ip
    ldrh r1, [r1, #0x3c]
    ands r0, r1
    movs r1, #0x1f
    orrs r0, r1
    mov r2, ip
    strh r0, [r2, #0x3c]
    adds r6, r7, #0
    adds r6, #0x42
    movs r5, #0x43
    adds r5, r5, r7
    mov r8, r5
    ldr r5, .L0809B944 @ =0x020129A8
    movs r4, #0xe
.L0809B8D8:
    adds r0, r5, #0
    movs r1, #5
    bl InitText
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L0809B8D8
    ldr r4, .L0809B948 @ =0x02012A90
    adds r0, r4, #0
    movs r1, #5
    bl InitText
    adds r4, #8
    adds r0, r4, #0
    movs r1, #9
    bl InitText
    bl func_0809B568
    movs r3, #0xa
    rsbs r3, r3, #0
    ldr r0, .L0809B94C @ =0x00000901
    str r0, [sp]
    movs r0, #0
    movs r1, #0x41
    movs r2, #0x38
    bl StartBmFace
    movs r0, #0x28
    movs r1, #0
    movs r2, #1
    bl InitTalk
    ldr r0, .L0809B950 @ =0x08403A48
    ldr r1, .L0809B954 @ =0x06017800
    bl Decompress
    movs r0, #0
    ldrsb r0, [r6, r0]
    cmp r0, #0
    beq .L0809B95C
    ldr r0, .L0809B958 @ =0x00000F6F
    b .L0809B95E
    .align 2, 0
.L0809B930: .4byte gDispIo
.L0809B934: .4byte 0x0000FFD8
.L0809B938: .4byte gBg1Tm
.L0809B93C: .4byte 0x0840EBE8
.L0809B940: .4byte 0x0000FFE0
.L0809B944: .4byte 0x020129A8
.L0809B948: .4byte 0x02012A90
.L0809B94C: .4byte 0x00000901
.L0809B950: .4byte 0x08403A48
.L0809B954: .4byte 0x06017800
.L0809B958: .4byte 0x00000F6F
.L0809B95C:
    ldr r0, .L0809B9B0 @ =0x00000FC4
.L0809B95E:
    str r0, [r7, #0x30]
    ldr r0, .L0809B9B4 @ =func_0809B604
    adds r1, r7, #0
    bl StartParallelWorker
    adds r0, r7, #0
    bl StartMenuScrollBar
    movs r0, #0x80
    lsls r0, r0, #2
    movs r1, #4
    bl InitMenuScrollBarImg
    movs r0, #0xd8
    movs r1, #0x54
    bl PutMenuScrollBarAt
    ldrh r4, [r7, #0x34]
    bl func_0809B040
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
    ldr r1, [r7, #0x34]
    cmp r1, #0
    bge .L0809B9AC
    adds r1, #0xf
.L0809B9AC:
    asrs r4, r1, #4
    b .L0809B9C2
    .align 2, 0
.L0809B9B0: .4byte 0x00000FC4
.L0809B9B4: .4byte func_0809B604
.L0809B9B8:
    adds r0, r7, #0
    adds r1, r4, #0
    bl func_0809BE80
    adds r4, #1
.L0809B9C2:
    ldr r0, [r7, #0x34]
    cmp r0, #0
    bge .L0809B9CA
    adds r0, #0xf
.L0809B9CA:
    asrs r0, r0, #4
    adds r0, #4
    cmp r4, r0
    blt .L0809B9B8
    adds r0, r7, #0
    bl StartGreenText
    movs r0, #0
    mov r1, r8
    strb r0, [r1]
    ldr r0, .L0809BA1C @ =0x06014800
    movs r1, #0xa
    bl LoadHelpBoxGfx
    ldr r2, .L0809BA20 @ =gDispIo
    movs r0, #1
    ldrb r5, [r2, #1]
    orrs r0, r5
    movs r1, #2
    orrs r0, r1
    movs r1, #4
    orrs r0, r1
    movs r1, #8
    orrs r0, r1
    movs r1, #0x10
    orrs r0, r1
    strb r0, [r2, #1]
    movs r0, #0x10
    movs r1, #0x8c
    adds r2, r7, #0
    bl StartHelpPromptSprite
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809BA1C: .4byte 0x06014800
.L0809BA20: .4byte gDispIo
    func_end func_0809B700

    thumb_func_start func_0809BA24
func_0809BA24: @ 0x0809BA24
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
    func_end func_0809BA24

    thumb_func_start func_0809BA48
func_0809BA48: @ 0x0809BA48
    push {lr}
    sub sp, #0x10
    ldr r0, [r0, #0x30]
    str r0, [sp]
    ldr r0, .L0809BA78 @ =0x06013000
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
    ldr r0, .L0809BA7C @ =0x000008FC
    bl SetCgFlags
    add sp, #0x10
    pop {r0}
    bx r0
    .align 2, 0
.L0809BA78: .4byte 0x06013000
.L0809BA7C: .4byte 0x000008FC
    func_end func_0809BA48

    thumb_func_start func_0809BA80
func_0809BA80: @ 0x0809BA80
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r6, r0, #0
    bl func_0809B040
    cmp r0, #0
    bne .L0809BA96
    b .L0809BDB8
.L0809BA96:
    adds r0, r6, #0
    adds r0, #0x40
    movs r4, #0
    ldrsb r4, [r0, r4]
    mov r8, r0
    cmp r4, #0
    beq .L0809BAA6
    b .L0809BD44
.L0809BAA6:
    ldr r0, [r6, #0x38]
    mov sl, r0
    ldr r3, .L0809BAF0 @ =gpKeySt
    ldr r1, [r3]
    ldrh r5, [r1, #6]
    adds r2, r6, #0
    adds r2, #0x41
    movs r0, #4
    strb r0, [r2]
    movs r0, #0x80
    lsls r0, r0, #2
    ldrh r7, [r1, #4]
    ands r0, r7
    cmp r0, #0
    beq .L0809BACA
    ldrh r5, [r1, #4]
    movs r0, #8
    strb r0, [r2]
.L0809BACA:
    adds r0, r6, #0
    adds r0, #0x43
    movs r1, #0
    ldrsb r1, [r0, r1]
    mov sb, r0
    cmp r1, #0
    beq .L0809BAF4
    ldr r1, [r3]
    movs r0, #2
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0809BBB4
    bl CloseHelpBox
    mov r0, sb
    strb r4, [r0]
    b .L0809BDE0
    .align 2, 0
.L0809BAF0: .4byte gpKeySt
.L0809BAF4:
    ldr r0, [r3]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L0809BB54
    ldr r7, [r6, #0x38]
    adds r0, r7, #0
    movs r1, #3
    bl __modsi3
    lsls r0, r0, #6
    adds r0, #0x14
    mov r8, r0
    adds r0, r7, #0
    movs r1, #3
    bl __divsi3
    adds r1, r0, #0
    ldr r0, [r6, #0x34]
    cmp r0, #0
    bge .L0809BB24
    adds r0, #0xf
.L0809BB24:
    asrs r4, r0, #4
    subs r4, r1, r4
    lsls r4, r4, #4
    adds r4, #0x4c
    ldr r5, .L0809BB50 @ =0x08BDCE4C
    adds r0, r7, #0
    bl func_0809B0E4
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    adds r0, r0, r5
    ldrh r2, [r0, #2]
    mov r0, r8
    adds r1, r4, #0
    bl StartHelpBox
    movs r0, #1
    mov r1, sb
    strb r0, [r1]
    b .L0809BDE0
    .align 2, 0
.L0809BB50: .4byte 0x08BDCE4C
.L0809BB54:
    movs r0, #1
    ands r0, r1
    cmp r0, #0
    beq .L0809BB84
    adds r0, r6, #0
    movs r1, #2
    bl Proc_Goto
    ldr r0, .L0809BB7C @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L0809BB72
    b .L0809BDE0
.L0809BB72:
    ldr r0, .L0809BB80 @ =0x0000038A
    bl m4aSongNumStart
    b .L0809BDE0
    .align 2, 0
.L0809BB7C: .4byte gPlaySt
.L0809BB80: .4byte 0x0000038A
.L0809BB84:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L0809BBB4
    adds r0, r6, #0
    movs r1, #3
    bl Proc_Goto
    ldr r0, .L0809BBAC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    bge .L0809BBA2
    b .L0809BDE0
.L0809BBA2:
    ldr r0, .L0809BBB0 @ =0x0000038B
    bl m4aSongNumStart
    b .L0809BDE0
    .align 2, 0
.L0809BBAC: .4byte gPlaySt
.L0809BBB0: .4byte 0x0000038B
.L0809BBB4:
    movs r0, #0x20
    ands r0, r5
    cmp r0, #0
    beq .L0809BBCE
    ldr r4, [r6, #0x38]
    adds r0, r4, #0
    movs r1, #3
    bl __modsi3
    cmp r0, #0
    beq .L0809BBCE
    subs r0, r4, #1
    str r0, [r6, #0x38]
.L0809BBCE:
    movs r0, #0x10
    ands r0, r5
    cmp r0, #0
    beq .L0809BBFA
    ldr r4, [r6, #0x38]
    adds r0, r4, #0
    movs r1, #3
    bl __modsi3
    cmp r0, #2
    beq .L0809BBFA
    adds r0, r4, #1
    str r0, [r6, #0x38]
    bl func_0809B040
    ldr r1, [r6, #0x38]
    cmp r1, r0
    blt .L0809BBFA
    bl func_0809B040
    subs r0, #1
    str r0, [r6, #0x38]
.L0809BBFA:
    movs r0, #0x40
    ands r0, r5
    cmp r0, #0
    beq .L0809BC0C
    ldr r0, [r6, #0x38]
    cmp r0, #2
    ble .L0809BC0C
    subs r0, #3
    str r0, [r6, #0x38]
.L0809BC0C:
    movs r0, #0x80
    ands r5, r0
    cmp r5, #0
    beq .L0809BC26
    ldr r4, [r6, #0x38]
    adds r4, #3
    bl func_0809B040
    cmp r4, r0
    bge .L0809BC26
    ldr r0, [r6, #0x38]
    adds r0, #3
    str r0, [r6, #0x38]
.L0809BC26:
    ldr r0, [r6, #0x38]
    cmp sl, r0
    bne .L0809BC2E
    b .L0809BD3A
.L0809BC2E:
    movs r1, #3
    bl __divsi3
    adds r1, r0, #0
    ldr r0, [r6, #0x34]
    cmp r0, #0
    bge .L0809BC3E
    adds r0, #0xf
.L0809BC3E:
    asrs r0, r0, #4
    subs r0, r1, r0
    lsls r4, r0, #4
    movs r0, #0
    mov r7, r8
    strb r0, [r7]
    ldr r0, .L0809BC80 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809BC5C
    ldr r0, .L0809BC84 @ =0x00000385
    bl m4aSongNumStart
.L0809BC5C:
    cmp r4, #0xf
    bgt .L0809BC88
    ldr r1, [r6, #0x34]
    cmp r1, #0
    beq .L0809BC88
    cmp r1, #0
    bge .L0809BC6C
    adds r1, #0xf
.L0809BC6C:
    asrs r1, r1, #4
    subs r1, #1
    adds r0, r6, #0
    bl func_0809BE80
    movs r0, #0xff
    mov r1, r8
    strb r0, [r1]
    b .L0809BCB8
    .align 2, 0
.L0809BC80: .4byte gPlaySt
.L0809BC84: .4byte 0x00000385
.L0809BC88:
    cmp r4, #0x2f
    ble .L0809BCCA
    bl func_0809B040
    subs r0, #1
    movs r1, #3
    bl __divsi3
    subs r0, #3
    lsls r0, r0, #4
    ldr r1, [r6, #0x34]
    cmp r1, r0
    beq .L0809BCCA
    cmp r1, #0
    bge .L0809BCA8
    adds r1, #0xf
.L0809BCA8:
    asrs r1, r1, #4
    adds r1, #4
    adds r0, r6, #0
    bl func_0809BE80
    movs r0, #1
    mov r7, r8
    strb r0, [r7]
.L0809BCB8:
    ldr r0, [r6, #0x38]
    movs r1, #3
    bl __modsi3
    lsls r0, r0, #6
    adds r0, #0x14
    bl func_080A94E4
    b .L0809BCE4
.L0809BCCA:
    ldr r0, [r6, #0x38]
    movs r1, #3
    bl __modsi3
    lsls r0, r0, #6
    adds r0, #0x14
    adds r1, r4, #0
    adds r1, #0x4c
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #7
    bl ShowSysHandCursor
.L0809BCE4:
    mov r1, sb
    movs r0, #0
    ldrsb r0, [r1, r0]
    cmp r0, #0
    beq .L0809BD3A
    ldr r7, [r6, #0x38]
    adds r0, r7, #0
    movs r1, #3
    bl __modsi3
    lsls r0, r0, #6
    adds r0, #0x14
    mov sb, r0
    adds r0, r7, #0
    movs r1, #3
    bl __divsi3
    ldr r4, [r6, #0x34]
    cmp r4, #0
    bge .L0809BD0E
    adds r4, #0xf
.L0809BD0E:
    asrs r4, r4, #4
    subs r4, r0, r4
    lsls r4, r4, #4
    mov r1, r8
    movs r0, #0
    ldrsb r0, [r1, r0]
    lsls r0, r0, #4
    subs r0, #0x4c
    subs r4, r4, r0
    ldr r5, .L0809BDB0 @ =0x08BDCE4C
    adds r0, r7, #0
    bl func_0809B0E4
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    adds r0, r0, r5
    ldrh r2, [r0, #2]
    mov r0, sb
    adds r1, r4, #0
    bl StartHelpBox
.L0809BD3A:
    mov r7, r8
    movs r0, #0
    ldrsb r0, [r7, r0]
    cmp r0, #0
    beq .L0809BDE0
.L0809BD44:
    mov r2, r8
    movs r0, #0
    ldrsb r0, [r2, r0]
    cmp r0, #0
    bge .L0809BD5A
    adds r1, r6, #0
    adds r1, #0x41
    ldr r0, [r6, #0x34]
    ldrb r1, [r1]
    subs r0, r0, r1
    str r0, [r6, #0x34]
.L0809BD5A:
    movs r0, #0
    ldrsb r0, [r2, r0]
    cmp r0, #0
    ble .L0809BD6E
    adds r1, r6, #0
    adds r1, #0x41
    ldr r0, [r6, #0x34]
    ldrb r1, [r1]
    adds r0, r1, r0
    str r0, [r6, #0x34]
.L0809BD6E:
    ldr r1, [r6, #0x34]
    movs r0, #0xf
    ands r1, r0
    cmp r1, #0
    bne .L0809BD7C
    mov r0, r8
    strb r1, [r0]
.L0809BD7C:
    ldrh r4, [r6, #0x34]
    bl func_0809B040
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
    ldr r1, .L0809BDB4 @ =0x0000FFD8
    ldr r2, [r6, #0x34]
    subs r2, #0x4c
    movs r0, #0xff
    ands r2, r0
    movs r0, #2
    bl SetBgOffset
    b .L0809BDE0
    .align 2, 0
.L0809BDB0: .4byte 0x08BDCE4C
.L0809BDB4: .4byte 0x0000FFD8
.L0809BDB8:
    ldr r0, .L0809BDF0 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #2
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0809BDE0
    adds r0, r6, #0
    movs r1, #3
    bl Proc_Goto
    ldr r0, .L0809BDF4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809BDE0
    ldr r0, .L0809BDF8 @ =0x0000038B
    bl m4aSongNumStart
.L0809BDE0:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809BDF0: .4byte gpKeySt
.L0809BDF4: .4byte gPlaySt
.L0809BDF8: .4byte 0x0000038B
    func_end func_0809BA80

    thumb_func_start func_0809BDFC
func_0809BDFC: @ 0x0809BDFC
    push {lr}
    adds r2, r0, #0
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    ldr r1, [r2, #0x38]
    bl func_0809D754
    pop {r0}
    bx r0
    func_end func_0809BDFC

    thumb_func_start func_0809BE14
func_0809BE14: @ 0x0809BE14
    push {lr}
    sub sp, #4
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L0809BE36
    movs r1, #0x80
    lsls r1, r1, #1
    str r0, [sp]
    movs r0, #0x5a
    movs r2, #0xc0
    movs r3, #0x18
    bl CallSomeSoundMaybe
    b .L0809BE48
.L0809BE36:
    movs r2, #0x80
    lsls r2, r2, #1
    movs r0, #0
    str r0, [sp]
    movs r0, #0x49
    adds r1, r2, #0
    movs r3, #0x18
    bl CallSomeSoundMaybe
.L0809BE48:
    add sp, #4
    pop {r0}
    bx r0
    func_end func_0809BE14

    thumb_func_start func_0809BE50
func_0809BE50: @ 0x0809BE50
    push {lr}
    adds r1, r0, #0
    ldr r0, .L0809BE64 @ =0x08CC57F4
    bl Proc_StartBlocking
    adds r0, #0x42
    movs r1, #1
    strb r1, [r0]
    pop {r0}
    bx r0
    .align 2, 0
.L0809BE64: .4byte 0x08CC57F4
    func_end func_0809BE50

    thumb_func_start func_0809BE68
func_0809BE68: @ 0x0809BE68
    push {lr}
    adds r1, r0, #0
    ldr r0, .L0809BE7C @ =0x08CC57F4
    bl Proc_StartBlocking
    adds r0, #0x42
    movs r1, #0
    strb r1, [r0]
    pop {r0}
    bx r0
    .align 2, 0
.L0809BE7C: .4byte 0x08CC57F4
    func_end func_0809BE68

    thumb_func_start func_0809BE80
func_0809BE80: @ 0x0809BE80
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    str r0, [sp]
    mov sb, r1
    movs r0, #1
    mov sl, r0
    movs r0, #0
    bl SetTextFontGlyphs
    movs r0, #0
    bl SetTextFont
    mov r1, sb
    lsls r4, r1, #1
    add r4, sb
    adds r0, r4, #0
    movs r1, #0xf
    bl __modsi3
    lsls r0, r0, #3
    ldr r1, .L0809BEF8 @ =0x020129A8
    adds r5, r0, r1
    movs r7, #0
    adds r6, r4, #0
.L0809BEB8:
    adds r0, r5, #0
    bl ClearText
    bl func_0809B040
    cmp r6, r0
    bge .L0809BF4E
    adds r0, r7, #0
    movs r1, #3
    bl __modsi3
    lsls r0, r0, #3
    mov r8, r0
    mov r0, sb
    lsls r4, r0, #1
    movs r0, #0x1f
    ands r4, r0
    ldr r0, [sp]
    adds r0, #0x42
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r1, r6, #0
    bl func_0809B4EC
    cmp r0, #1
    beq .L0809BF06
    cmp r0, #1
    bgt .L0809BEFC
    cmp r0, #0
    beq .L0809BF02
    b .L0809BF10
    .align 2, 0
.L0809BEF8: .4byte 0x020129A8
.L0809BEFC:
    cmp r0, #2
    beq .L0809BF0C
    b .L0809BF10
.L0809BF02:
    movs r1, #1
    b .L0809BF0E
.L0809BF06:
    movs r0, #0
    mov sl, r0
    b .L0809BF10
.L0809BF0C:
    movs r1, #4
.L0809BF0E:
    mov sl, r1
.L0809BF10:
    adds r0, r5, #0
    movs r1, #0
    bl Text_SetCursor
    adds r0, r5, #0
    mov r1, sl
    bl Text_SetColor
    adds r0, r6, #0
    bl func_0809B0E4
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    ldr r1, .L0809BF70 @ =0x08BDCE4C
    adds r0, r0, r1
    ldrh r0, [r0]
    bl DecodeMsg
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_DrawString
    lsls r1, r4, #5
    add r1, r8
    lsls r1, r1, #1
    ldr r0, .L0809BF74 @ =gBg2Tm
    adds r1, r1, r0
    adds r0, r5, #0
    bl PutText
.L0809BF4E:
    adds r5, #8
    adds r6, #1
    adds r7, #1
    cmp r7, #2
    ble .L0809BEB8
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
.L0809BF70: .4byte 0x08BDCE4C
.L0809BF74: .4byte gBg2Tm
    func_end func_0809BE80

    thumb_func_start func_0809BF78
func_0809BF78: @ 0x0809BF78
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L0809BF90 @ =0x08CC57F4
    bl Proc_Find
    cmp r0, #0
    beq .L0809BF88
    str r4, [r0, #0x3c]
.L0809BF88:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809BF90: .4byte 0x08CC57F4
    func_end func_0809BF78

    thumb_func_start func_0809BF94
func_0809BF94: @ 0x0809BF94
    push {r4, r5, r6, lr}
    mov r6, r8
    push {r6}
    adds r5, r0, #0
    adds r6, r1, #0
    mov r8, r2
    bl func_0809B0E4
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x18
    adds r0, r5, #0
    adds r1, r6, #0
    bl func_0809B0C0
    adds r2, r0, #0
    lsls r2, r2, #0x18
    lsrs r2, r2, #0x18
    movs r0, #0
    adds r1, r4, #0
    mov r3, r8
    bl func_08078B4C
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    func_end func_0809BF94

    thumb_func_start func_0809BFCC
func_0809BFCC: @ 0x0809BFCC
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    mov r8, r0
    ldr r2, [r0, #0x34]
    subs r1, r2, #1
    lsls r0, r1, #4
    subs r0, r0, r1
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    movs r1, #0x7e
    subs r1, r1, r0
    movs r0, #0x54
    mov sb, r0
    movs r6, #0
    cmp r6, r2
    bge .L0809C028
    ldr r7, .L0809C038 @ =0x08CC58D4
    adds r5, r1, #2
    adds r4, r1, #0
.L0809BFFA:
    ldr r0, .L0809C03C @ =0x0000EF80
    str r0, [sp]
    movs r0, #4
    adds r1, r5, #0
    mov r2, sb
    adds r3, r7, #0
    bl PutSpriteExt
    ldr r0, .L0809C040 @ =0x0000FF80
    str r0, [sp]
    movs r0, #4
    adds r1, r4, #0
    mov r2, sb
    adds r3, r7, #0
    bl PutSpriteExt
    adds r5, #0xf
    adds r4, #0xf
    adds r6, #1
    mov r1, r8
    ldr r0, [r1, #0x34]
    cmp r6, r0
    blt .L0809BFFA
.L0809C028:
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C038: .4byte 0x08CC58D4
.L0809C03C: .4byte 0x0000EF80
.L0809C040: .4byte 0x0000FF80
    func_end func_0809BFCC

    thumb_func_start func_0809C044
func_0809C044: @ 0x0809C044
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #8
    ldr r4, .L0809C118 @ =0x020129A8
    ldr r0, .L0809C11C @ =0x08194714
    movs r1, #0
    movs r2, #0x20
    bl ApplyPaletteExt
    adds r0, r4, #0
    subs r0, #0x18
    bl SetTextFont
    movs r0, #1
    bl SetTextFontGlyphs
    bl GetTacticianName
    adds r1, r4, #0
    adds r4, #8
    ldr r6, .L0809C120 @ =0x02023D80
    movs r2, #0
    mov r8, r2
    str r2, [sp]
    str r0, [sp, #4]
    adds r0, r1, #0
    adds r1, r6, #0
    movs r2, #4
    movs r3, #0
    bl PutDrawText
    subs r0, r6, #4
    ldr r2, .L0809C124 @ =0x081C3AC0
    ldr r5, .L0809C128 @ =gPlaySt
    adds r7, r5, #0
    adds r7, #0x2b
    ldrb r3, [r7]
    lsrs r1, r3, #4
    lsls r1, r1, #2
    adds r1, r1, r2
    ldr r1, [r1]
    adds r1, #0x79
    movs r2, #0xa0
    lsls r2, r2, #7
    bl PutIcon
    ldrb r7, [r7]
    lsrs r0, r7, #4
    bl TactGetMsg_Birth
    bl DecodeMsg
    adds r7, r0, #0
    movs r0, #0x40
    adds r1, r7, #0
    bl GetStringTextCenteredPos
    adds r3, r0, #0
    adds r0, r4, #0
    adds r4, #8
    adds r1, r6, #0
    adds r1, #0xee
    mov r2, r8
    str r2, [sp]
    str r7, [sp, #4]
    movs r2, #4
    bl PutDrawText
    adds r5, #0x2c
    ldrb r5, [r5]
    lsls r0, r5, #0x1f
    lsrs r0, r0, #0x1f
    bl TactGetMsg_Gender
    bl DecodeMsg
    adds r7, r0, #0
    movs r0, #0x40
    adds r1, r7, #0
    bl GetStringTextCenteredPos
    adds r3, r0, #0
    movs r0, #0x82
    lsls r0, r0, #1
    adds r6, r6, r0
    mov r2, r8
    str r2, [sp]
    str r7, [sp, #4]
    adds r0, r4, #0
    adds r1, r6, #0
    movs r2, #4
    bl PutDrawText
    movs r0, #0
    bl SetTextFont
    movs r0, #4
    bl EnableBgSync
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C118: .4byte 0x020129A8
.L0809C11C: .4byte 0x08194714
.L0809C120: .4byte 0x02023D80
.L0809C124: .4byte 0x081C3AC0
.L0809C128: .4byte gPlaySt
    func_end func_0809C044

    thumb_func_start func_0809C12C
func_0809C12C: @ 0x0809C12C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L0809C150 @ =gPlaySt
    ldrh r0, [r0, #0x2c]
    lsls r0, r0, #0x13
    lsrs r0, r0, #0x17
    movs r1, #0xc
    bl __divsi3
    cmp r0, #0xa
    ble .L0809C144
    movs r0, #0xa
.L0809C144:
    str r0, [r4, #0x34]
    movs r0, #0
    str r0, [r4, #0x2c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C150: .4byte gPlaySt
    func_end func_0809C12C

    thumb_func_start func_0809C154
func_0809C154: @ 0x0809C154
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #0x10
    mov r8, r0
    ldr r7, .L0809C310 @ =gDispIo
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r1, [r7]
    ands r0, r1
    strb r0, [r7]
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
    ldrb r2, [r7, #0xc]
    ands r0, r2
    strb r0, [r7, #0xc]
    movs r2, #3
    ldrb r0, [r7, #0x10]
    orrs r0, r2
    strb r0, [r7, #0x10]
    ldrb r3, [r7, #0x14]
    ands r1, r3
    strb r1, [r7, #0x14]
    ldrb r6, [r7, #0x18]
    orrs r2, r6
    strb r2, [r7, #0x18]
    bl InitFaces
    bl ResetText
    bl InitIcons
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
    movs r2, #0
    bl SetBgOffset
    movs r0, #4
    bl ApplyIconPalettes
    bl PrepRestartMuralBackground
    ldr r0, .L0809C314 @ =0x0841629C
    ldr r1, .L0809C318 @ =0x06000400
    bl Decompress
    ldr r0, .L0809C31C @ =0x0841627C
    movs r1, #0xf0
    lsls r1, r1, #1
    movs r2, #0x20
    bl ApplyPaletteExt
    movs r0, #0
    str r0, [sp, #8]
    ldr r4, .L0809C320 @ =gBuf
    ldr r2, .L0809C324 @ =0x01000110
    add r0, sp, #8
    adds r1, r4, #0
    bl CpuFastSet
    ldr r1, .L0809C328 @ =0x08418818
    ldr r2, .L0809C32C @ =0x0000F020
    adds r0, r4, #0
    bl TmApplyTsa_thm
    adds r4, #0x40
    ldr r1, .L0809C330 @ =gBg1Tm
    movs r2, #0x88
    lsls r2, r2, #1
    adds r0, r4, #0
    bl CpuFastSet
    movs r0, #7
    bl EnableBgSync
    movs r0, #0x21
    rsbs r0, r0, #0
    ldrb r1, [r7, #1]
    ands r0, r1
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r7, #1]
    adds r1, r7, #0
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
    movs r2, #0x34
    adds r2, r2, r7
    mov sb, r2
    movs r0, #1
    ldrb r1, [r2]
    orrs r1, r0
    movs r5, #2
    orrs r1, r5
    movs r2, #4
    orrs r1, r2
    movs r4, #8
    orrs r1, r4
    movs r3, #0x10
    orrs r1, r3
    movs r6, #0x36
    ldrb r2, [r6, r7]
    orrs r0, r2
    orrs r0, r5
    movs r2, #5
    rsbs r2, r2, #0
    ands r0, r2
    orrs r0, r4
    orrs r0, r3
    movs r2, #0x20
    orrs r1, r2
    mov r3, sb
    strb r1, [r3]
    orrs r0, r2
    strb r0, [r6, r7]
    adds r1, r7, #0
    adds r1, #0x3c
    movs r0, #0x3f
    ldrb r6, [r1]
    ands r0, r6
    strb r0, [r1]
    adds r0, r7, #0
    adds r0, #0x44
    movs r1, #8
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    adds r0, #1
    strb r1, [r0]
    ldr r4, .L0809C334 @ =0x02012990
    ldr r1, .L0809C338 @ =0x06004000
    movs r2, #0x80
    lsls r2, r2, #2
    adds r0, r4, #0
    movs r3, #0
    bl InitTextFont
    adds r0, r4, #0
    bl SetTextFont
    add r6, sp, #0xc
    adds r4, #0x18
    movs r5, #0xb
.L0809C2D0:
    adds r0, r4, #0
    movs r1, #8
    bl InitText
    adds r4, #8
    subs r5, #1
    cmp r5, #0
    bge .L0809C2D0
    ldr r0, .L0809C33C @ =0x02012A90
    movs r1, #8
    bl InitText
    movs r0, #0
    bl SetTextFont
    bl func_0809C044
    ldr r0, .L0809C340 @ =gPlaySt
    ldrb r0, [r0, #0x1b]
    cmp r0, #3
    bne .L0809C344
    movs r3, #0x81
    lsls r3, r3, #1
    movs r0, #0
    str r0, [sp]
    movs r0, #0x29
    movs r1, #0xd8
    movs r2, #0x58
    bl func_08008F18
    b .L0809C356
    .align 2, 0
.L0809C310: .4byte gDispIo
.L0809C314: .4byte 0x0841629C
.L0809C318: .4byte 0x06000400
.L0809C31C: .4byte 0x0841627C
.L0809C320: .4byte gBuf
.L0809C324: .4byte 0x01000110
.L0809C328: .4byte 0x08418818
.L0809C32C: .4byte 0x0000F020
.L0809C330: .4byte gBg1Tm
.L0809C334: .4byte 0x02012990
.L0809C338: .4byte 0x06004000
.L0809C33C: .4byte 0x02012A90
.L0809C340: .4byte gPlaySt
.L0809C344:
    movs r3, #0x81
    lsls r3, r3, #1
    movs r0, #0
    str r0, [sp]
    movs r0, #0x32
    movs r1, #0xd8
    movs r2, #0x58
    bl func_08008F18
.L0809C356:
    movs r0, #0
    movs r1, #0
    movs r2, #1
    bl InitTalk
    ldr r0, .L0809C3C4 @ =0x0840E830
    ldr r1, .L0809C3C8 @ =0x06017000
    bl Decompress
    movs r4, #0
    str r4, [sp, #0xc]
    ldr r1, .L0809C3CC @ =0x02022C20
    ldr r2, .L0809C3D0 @ =0x01000008
    adds r0, r6, #0
    bl CpuFastSet
    ldr r0, .L0809C3D4 @ =0x0840E978
    movs r1, #0xf8
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L0809C3D8 @ =func_0809BFCC
    mov r1, r8
    bl StartParallelWorker
    ldr r0, .L0809C3DC @ =0x08418C54
    ldr r1, .L0809C3E0 @ =0x06017800
    bl Decompress
    ldr r0, .L0809C3E4 @ =0x08418D40
    movs r1, #0xe8
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    ldr r0, .L0809C3E8 @ =0x08418D60
    ldr r3, .L0809C3EC @ =0x0000DBC0
    str r4, [sp]
    movs r1, #0xd
    str r1, [sp, #4]
    movs r1, #0x86
    movs r2, #0x6c
    bl StartSpriteAnimProc
    ldr r0, .L0809C3F0 @ =0x00000FC3
    mov r1, r8
    str r0, [r1, #0x30]
    add sp, #0x10
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C3C4: .4byte 0x0840E830
.L0809C3C8: .4byte 0x06017000
.L0809C3CC: .4byte 0x02022C20
.L0809C3D0: .4byte 0x01000008
.L0809C3D4: .4byte 0x0840E978
.L0809C3D8: .4byte func_0809BFCC
.L0809C3DC: .4byte 0x08418C54
.L0809C3E0: .4byte 0x06017800
.L0809C3E4: .4byte 0x08418D40
.L0809C3E8: .4byte 0x08418D60
.L0809C3EC: .4byte 0x0000DBC0
.L0809C3F0: .4byte 0x00000FC3
    func_end func_0809C154

    thumb_func_start func_0809C3F4
func_0809C3F4: @ 0x0809C3F4
    push {r4, lr}
    adds r4, r0, #0
    bl EndEachSpriteAnimProc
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
    func_end func_0809C3F4

    thumb_func_start func_0809C41C
func_0809C41C: @ 0x0809C41C
    push {lr}
    sub sp, #0x10
    ldr r0, [r0, #0x30]
    str r0, [sp]
    ldr r0, .L0809C448 @ =0x06011000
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
    pop {r0}
    bx r0
    .align 2, 0
.L0809C448: .4byte 0x06011000
    func_end func_0809C41C

    thumb_func_start func_0809C44C
func_0809C44C: @ 0x0809C44C
    push {r4, lr}
    adds r4, r0, #0
    bl func_08088A90
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809C462
    adds r0, r4, #0
    bl Proc_Break
    b .L0809C488
.L0809C462:
    ldr r0, .L0809C490 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #8
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0809C488
    adds r0, r4, #0
    bl Proc_Break
    ldr r0, .L0809C494 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809C488
    ldr r0, .L0809C498 @ =0x0000038B
    bl m4aSongNumStart
.L0809C488:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C490: .4byte gpKeySt
.L0809C494: .4byte gPlaySt
.L0809C498: .4byte 0x0000038B
    func_end func_0809C44C

    thumb_func_start func_0809C49C
func_0809C49C: @ 0x0809C49C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    movs r0, #0
    ldr r1, .L0809C510 @ =gBg1Tm
    mov sl, r1
    ldr r6, .L0809C514 @ =gBg2Tm
    mov sb, r6
    ldr r7, .L0809C518 @ =0x02012BFC
    ldr r1, .L0809C51C @ =gBg0Tm
    mov r8, r1
    movs r6, #0x80
    lsls r6, r6, #4
    adds r6, r6, r7
    mov ip, r6
.L0809C4C0:
    adds r1, r0, #1
    str r1, [sp]
    lsls r0, r0, #1
    ldr r6, .L0809C520 @ =0x02013BFC
    adds r4, r0, r6
    adds r3, r0, r7
    adds r2, r0, #0
    movs r5, #0x13
.L0809C4D0:
    mov r1, r8
    adds r0, r2, r1
    ldrh r0, [r0]
    strh r0, [r3]
    mov r6, ip
    adds r1, r2, r6
    mov r6, sl
    adds r0, r2, r6
    ldrh r0, [r0]
    strh r0, [r1]
    mov r1, sb
    adds r0, r2, r1
    ldrh r0, [r0]
    strh r0, [r4]
    adds r4, #0x40
    adds r3, #0x40
    adds r2, #0x40
    subs r5, #1
    cmp r5, #0
    bge .L0809C4D0
    ldr r0, [sp]
    cmp r0, #0x1d
    ble .L0809C4C0
    add sp, #4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C510: .4byte gBg1Tm
.L0809C514: .4byte gBg2Tm
.L0809C518: .4byte 0x02012BFC
.L0809C51C: .4byte gBg0Tm
.L0809C520: .4byte 0x02013BFC
    func_end func_0809C49C

    thumb_func_start func_0809C524
func_0809C524: @ 0x0809C524
    ldr r2, .L0809C53C @ =0x08BDCE4C
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    adds r2, #0x2c
    adds r0, r0, r2
    ldr r0, [r0]
    cmp r0, #0
    beq .L0809C540
    ldrb r0, [r0, #0x15]
    b .L0809C542
    .align 2, 0
.L0809C53C: .4byte 0x08BDCE4C
.L0809C540:
    movs r0, #0
.L0809C542:
    bx lr
    func_end func_0809C524

    thumb_func_start func_0809C544
func_0809C544: @ 0x0809C544
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r6, r0, #0
    ldr r1, [r6, #0x30]
    adds r1, #0x80
    ldr r5, .L0809C634 @ =0x000001FF
    ands r1, r5
    ldr r3, .L0809C638 @ =0x08CC593C
    movs r4, #0xe0
    lsls r4, r4, #2
    str r4, [sp]
    movs r0, #4
    movs r2, #0xa
    bl PutSpriteExt
    ldr r1, [r6, #0x30]
    adds r1, #0xa8
    ands r1, r5
    ldr r3, .L0809C63C @ =0x08CC5944
    str r4, [sp]
    movs r0, #4
    movs r2, #0xa
    bl PutSpriteExt
    ldr r1, [r6, #0x30]
    adds r1, #0xc8
    ands r1, r5
    ldr r3, .L0809C640 @ =0x08CC5952
    str r4, [sp]
    movs r0, #4
    movs r2, #0xa
    bl PutSpriteExt
    ldr r1, [r6, #0x30]
    adds r1, #0x20
    ands r1, r5
    ldr r3, .L0809C644 @ =0x08CC5960
    ldr r4, .L0809C648 @ =0x0000E280
    str r4, [sp]
    movs r0, #4
    movs r2, #0x50
    bl PutSpriteExt
    ldr r1, [r6, #0x30]
    adds r1, #0xa0
    ands r1, r5
    ldr r3, .L0809C64C @ =0x08CC596E
    str r4, [sp]
    movs r0, #4
    movs r2, #0x90
    bl PutSpriteExt
    ldr r0, [r6, #0x30]
    adds r7, r0, #0
    adds r7, #0x70
    ands r7, r5
    ldr r0, [r6, #0x34]
    adds r2, r0, #0
    adds r2, #0x16
    movs r4, #0
    adds r0, r6, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    cmp r4, r0
    bge .L0809C60E
    adds r5, r2, #0
.L0809C5C8:
    movs r3, #0xc0
    lsls r3, r3, #8
    adds r0, r6, #0
    adds r0, #0x40
    adds r0, r0, r4
    ldrb r0, [r0]
    cmp r0, #0
    bne .L0809C5DC
    movs r3, #0xd0
    lsls r3, r3, #8
.L0809C5DC:
    cmp r0, #2
    bne .L0809C5E4
    movs r3, #0xf0
    lsls r3, r3, #8
.L0809C5E4:
    movs r1, #0xc0
    lsls r1, r1, #4
    adds r0, r1, #0
    orrs r3, r0
    adds r0, r6, #0
    adds r0, #0x4e
    adds r0, r0, r4
    ldrb r0, [r0]
    str r0, [sp]
    movs r0, #0
    adds r1, r7, #0
    adds r2, r5, #0
    bl func_0802619C
    adds r5, #0x10
    adds r4, #1
    adds r0, r6, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    cmp r4, r0
    blt .L0809C5C8
.L0809C60E:
    ldr r1, [r6, #0x30]
    adds r1, #8
    ldr r0, .L0809C634 @ =0x000001FF
    ands r1, r0
    ldr r3, .L0809C650 @ =0x08CC4FC4
    movs r0, #0xaf
    lsls r0, r0, #6
    str r0, [sp]
    movs r0, #4
    movs r2, #0x90
    bl PutSpriteExt
    bl func_08025518
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C634: .4byte 0x000001FF
.L0809C638: .4byte 0x08CC593C
.L0809C63C: .4byte 0x08CC5944
.L0809C640: .4byte 0x08CC5952
.L0809C644: .4byte 0x08CC5960
.L0809C648: .4byte 0x0000E280
.L0809C64C: .4byte 0x08CC596E
.L0809C650: .4byte 0x08CC4FC4
    func_end func_0809C544

    thumb_func_start func_0809C654
func_0809C654: @ 0x0809C654
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x24
    mov sb, r0
    mov sl, r1
    add r1, sp, #8
    ldr r0, .L0809C6E8 @ =0x0840F424
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    mov r0, sb
    adds r0, #0x40
    mov r1, sl
    adds r4, r0, r1
    ldrb r0, [r4]
    cmp r0, #0
    bne .L0809C6F0
    movs r5, #0
    lsls r1, r1, #1
    mov r8, r1
    mov r0, r8
    adds r0, #3
    lsls r0, r0, #5
    adds r0, #0x10
    ldr r1, .L0809C6EC @ =gBg2Tm
    lsls r0, r0, #1
    adds r4, r0, r1
.L0809C68E:
    adds r0, r4, #0
    movs r1, #1
    movs r2, #0x14
    bl PutSpecialChar
    adds r4, #2
    adds r5, #1
    cmp r5, #4
    ble .L0809C68E
    movs r5, #0
    mov r0, r8
    adds r0, #3
    lsls r0, r0, #5
    adds r0, #0x16
    ldr r1, .L0809C6EC @ =gBg2Tm
    lsls r0, r0, #1
    adds r4, r0, r1
.L0809C6B0:
    adds r0, r4, #0
    movs r1, #1
    movs r2, #0x14
    bl PutSpecialChar
    adds r4, #2
    adds r5, #1
    cmp r5, #1
    ble .L0809C6B0
    movs r5, #0
    mov r0, r8
    adds r0, #3
    lsls r0, r0, #5
    adds r0, #0x19
    ldr r1, .L0809C6EC @ =gBg2Tm
    lsls r0, r0, #1
    adds r4, r0, r1
.L0809C6D2:
    adds r0, r4, #0
    movs r1, #1
    movs r2, #0x14
    bl PutSpecialChar
    adds r4, #2
    adds r5, #1
    cmp r5, #2
    ble .L0809C6D2
    b .L0809C830
    .align 2, 0
.L0809C6E8: .4byte 0x0840F424
.L0809C6EC: .4byte gBg2Tm
.L0809C6F0:
    movs r7, #0
    mov r2, sb
    ldr r0, [r2, #0x2c]
    bl func_0809B0E4
    str r0, [sp, #0x14]
    mov r3, sb
    ldr r0, [r3, #0x2c]
    mov r1, sl
    bl func_0809B0C0
    str r0, [sp, #0x18]
    ldrb r4, [r4]
    cmp r4, #2
    bne .L0809C710
    movs r7, #1
.L0809C710:
    mov r4, sb
    ldr r0, [r4, #0x2c]
    mov r1, sl
    bl func_0809B0C0
    subs r0, #1
    movs r6, #0x34
    muls r0, r6, r0
    ldr r1, .L0809C7A0 @ =0x08BDCE4C
    adds r0, r0, r1
    ldrh r0, [r0]
    bl DecodeMsg
    mov r2, sl
    lsls r2, r2, #1
    mov r8, r2
    mov r4, r8
    adds r4, #3
    lsls r3, r4, #5
    str r3, [sp, #0x1c]
    lsls r4, r4, #6
    ldr r5, .L0809C7A4 @ =0x02023C80
    adds r1, r4, r5
    movs r2, #5
    str r2, [sp]
    str r0, [sp, #4]
    movs r0, #0
    adds r2, r7, #0
    movs r3, #0
    bl PutDrawText
    adds r5, #0xc
    adds r4, r4, r5
    mov r1, sb
    ldr r0, [r1, #0x2c]
    mov r1, sl
    bl func_0809B0C0
    subs r0, #1
    muls r0, r6, r0
    ldr r2, .L0809C7A0 @ =0x08BDCE4C
    adds r0, r0, r2
    ldrb r1, [r0, #9]
    adds r1, #0x79
    movs r2, #0xe0
    lsls r2, r2, #8
    adds r0, r4, #0
    bl PutIcon
    ldr r0, [sp, #0x14]
    ldr r1, [sp, #0x18]
    bl func_0809EBC0
    cmp r0, #2
    bne .L0809C7EC
    movs r5, #0
    mov r0, sb
    adds r0, #0x47
    mov r3, sl
    adds r6, r0, r3
    ldr r0, [sp, #0x1c]
    adds r0, #0x19
    add r4, sp, #8
    mov sb, r4
    lsls r4, r0, #1
.L0809C792:
    movs r7, #1
    ldrb r0, [r6]
    cmp r0, #2
    bne .L0809C7A8
    movs r7, #4
    b .L0809C7B0
    .align 2, 0
.L0809C7A0: .4byte 0x08BDCE4C
.L0809C7A4: .4byte 0x02023C80
.L0809C7A8:
    ldrb r1, [r6]
    cmp r1, r5
    ble .L0809C7B0
    movs r7, #0
.L0809C7B0:
    ldr r3, .L0809C7E8 @ =gBg2Tm
    adds r0, r4, r3
    mov r1, sb
    adds r1, #4
    mov sb, r1
    subs r1, #4
    ldm r1!, {r2}
    adds r1, r7, #0
    str r3, [sp, #0x20]
    bl PutSpecialChar
    adds r4, #2
    adds r5, #1
    ldr r3, [sp, #0x20]
    cmp r5, #1
    ble .L0809C792
    mov r0, r8
    adds r0, #3
    lsls r0, r0, #6
    adds r1, r3, #0
    adds r1, #0x36
    adds r0, r0, r1
    movs r1, #1
    movs r2, #0x14
    bl PutSpecialChar
    b .L0809C830
    .align 2, 0
.L0809C7E8: .4byte gBg2Tm
.L0809C7EC:
    movs r5, #0
    mov r0, sb
    adds r0, #0x47
    mov r2, sl
    adds r6, r0, r2
    ldr r0, [sp, #0x1c]
    adds r0, #0x19
    add r3, sp, #8
    mov r8, r3
    lsls r4, r0, #1
.L0809C800:
    movs r7, #1
    ldrb r0, [r6]
    cmp r0, #3
    bne .L0809C80C
    movs r7, #4
    b .L0809C814
.L0809C80C:
    ldrb r1, [r6]
    cmp r1, r5
    ble .L0809C814
    movs r7, #0
.L0809C814:
    ldr r0, .L0809C840 @ =gBg2Tm
    adds r0, r4, r0
    mov r3, r8
    adds r3, #4
    mov r8, r3
    subs r3, #4
    ldm r3!, {r2}
    adds r1, r7, #0
    bl PutSpecialChar
    adds r4, #2
    adds r5, #1
    cmp r5, #2
    ble .L0809C800
.L0809C830:
    add sp, #0x24
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C840: .4byte gBg2Tm
    func_end func_0809C654

    thumb_func_start func_0809C844
func_0809C844: @ 0x0809C844
    push {r4, r5, r6, lr}
    sub sp, #0x20
    adds r5, r0, #0
    ldr r1, .L0809C914 @ =0x06015000
    mov r0, sp
    movs r2, #0xe
    bl InitSpriteTextFont
    ldr r0, .L0809C918 @ =0x08194674
    movs r1, #0xf0
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    add r6, sp, #0x18
    adds r0, r6, #0
    bl InitSpriteText
    mov r0, sp
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    adds r0, r6, #0
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    ldr r4, .L0809C91C @ =0x08BDCE4C
    ldr r0, [r5, #0x2c]
    bl func_0809B0E4
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    adds r0, r0, r4
    ldrh r0, [r0]
    bl DecodeMsg
    adds r4, r0, #0
    movs r0, #0x30
    adds r1, r4, #0
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r0, r6, #0
    movs r2, #0
    adds r3, r4, #0
    bl Text_InsertDrawString
    movs r4, #0
    adds r5, #0x3d
    ldrb r0, [r5]
    cmp r0, #0
    bne .L0809C8B4
    movs r4, #1
.L0809C8B4:
    movs r0, #0x94
    lsls r0, r0, #5
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r6, #0
    movs r1, #0x30
    adds r2, r4, #0
    bl Text_InsertDrawString
    movs r4, #0
    ldrb r0, [r5]
    cmp r0, #0
    bne .L0809C8D2
    movs r4, #1
.L0809C8D2:
    ldr r0, .L0809C920 @ =0x00001281
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r6, #0
    movs r1, #0x60
    adds r2, r4, #0
    bl Text_InsertDrawString
    adds r0, r6, #0
    movs r1, #0x70
    bl Text_SetCursor
    ldrb r0, [r5]
    movs r1, #2
    cmp r0, #0
    bne .L0809C8F6
    movs r1, #1
.L0809C8F6:
    adds r0, r6, #0
    bl Text_SetColor
    ldrb r1, [r5]
    adds r0, r6, #0
    bl Text_DrawNumberOrBlank
    movs r0, #0
    bl SetTextFont
    add sp, #0x20
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809C914: .4byte 0x06015000
.L0809C918: .4byte 0x08194674
.L0809C91C: .4byte 0x08BDCE4C
.L0809C920: .4byte 0x00001281
    func_end func_0809C844

    thumb_func_start func_0809C924
func_0809C924: @ 0x0809C924
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    adds r6, r0, #0
    adds r0, #0x38
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L0809C9B0
    movs r4, #0
    adds r0, r6, #0
    adds r0, #0x3c
    mov r8, r0
    ldrb r0, [r0]
    cmp r4, r0
    bge .L0809C9FA
    movs r1, #0x40
    adds r1, r1, r6
    mov sl, r1
.L0809C950:
    ldr r0, [r6, #0x2c]
    adds r1, r4, #0
    bl func_0809B0C0
    adds r7, r0, #0
    mov r2, sl
    adds r1, r2, r4
    movs r0, #0
    strb r0, [r1]
    movs r5, #1
    adds r4, #1
    mov sb, r4
    adds r4, r1, #0
.L0809C96A:
    adds r0, r5, #0
    bl GetUnit
    adds r1, r0, #0
    cmp r1, #0
    beq .L0809C99E
    ldr r0, [r1]
    cmp r0, #0
    beq .L0809C99E
    ldrb r0, [r0, #4]
    cmp r0, r7
    bne .L0809C99E
    ldr r1, [r1, #0xc]
    movs r0, #0x80
    lsls r0, r0, #9
    ands r0, r1
    cmp r0, #0
    bne .L0809C99E
    movs r0, #4
    ands r1, r0
    cmp r1, #0
    beq .L0809C99A
    movs r0, #2
    b .L0809C99C
.L0809C99A:
    movs r0, #1
.L0809C99C:
    strb r0, [r4]
.L0809C99E:
    adds r5, #1
    cmp r5, #0x3f
    ble .L0809C96A
    mov r4, sb
    mov r0, r8
    ldrb r0, [r0]
    cmp r4, r0
    blt .L0809C950
    b .L0809C9FA
.L0809C9B0:
    adds r1, r6, #0
    adds r1, #0x3b
    strb r0, [r1]
    movs r4, #0
    adds r0, r6, #0
    adds r0, #0x3c
    mov r8, r0
    ldrb r2, [r0]
    cmp r4, r2
    bge .L0809C9FA
    adds r7, r1, #0
.L0809C9C6:
    adds r0, r6, #0
    adds r0, #0x40
    adds r5, r0, r4
    movs r0, #0
    strb r0, [r5]
    ldr r0, [r6, #0x2c]
    adds r1, r4, #0
    bl func_0809B0A4
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809C9F0
    movs r0, #1
    strb r0, [r5]
    ldr r0, [r6, #0x2c]
    adds r1, r4, #0
    bl func_0809B074
    ldrb r1, [r7]
    adds r0, r1, r0
    strb r0, [r7]
.L0809C9F0:
    adds r4, #1
    mov r2, r8
    ldrb r2, [r2]
    cmp r4, r2
    blt .L0809C9C6
.L0809C9FA:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809C924

    thumb_func_start func_0809CA08
func_0809CA08: @ 0x0809CA08
    push {r4, r5, r6, r7, lr}
    adds r5, r0, #0
    movs r4, #0
    adds r0, #0x3c
    ldrb r1, [r0]
    cmp r4, r1
    bge .L0809CA30
    adds r7, r5, #0
    adds r7, #0x47
    adds r6, r0, #0
.L0809CA1C:
    ldr r0, [r5, #0x2c]
    adds r1, r4, #0
    bl func_0809B074
    adds r1, r7, r4
    strb r0, [r1]
    adds r4, #1
    ldrb r0, [r6]
    cmp r4, r0
    blt .L0809CA1C
.L0809CA30:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809CA08

    thumb_func_start func_0809CA38
func_0809CA38: @ 0x0809CA38
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r4, r0, #0
    adds r0, #0x38
    movs r5, #0
    ldrsb r5, [r0, r5]
    cmp r5, #0
    beq .L0809CA5E
    ldr r0, [r4, #0x2c]
    bl func_0809B4B0
    movs r1, #5
    subs r1, r1, r0
    adds r0, r4, #0
    adds r0, #0x3d
    strb r1, [r0]
    b .L0809CAAC
.L0809CA5E:
    ldr r0, [r4, #0x2c]
    bl func_0809B0E4
    mov sb, r0
    adds r1, r4, #0
    adds r1, #0x3d
    strb r5, [r1]
    movs r5, #0
    adds r0, r4, #0
    adds r0, #0x3c
    mov r8, r1
    adds r7, r0, #0
    ldrb r0, [r7]
    cmp r5, r0
    bge .L0809CA9C
    mov r6, r8
.L0809CA7E:
    ldr r0, [r4, #0x2c]
    adds r1, r5, #0
    bl func_0809B0C0
    adds r1, r0, #0
    mov r0, sb
    bl func_0809EBC0
    ldrb r1, [r6]
    adds r0, r1, r0
    strb r0, [r6]
    adds r5, #1
    ldrb r2, [r7]
    cmp r5, r2
    blt .L0809CA7E
.L0809CA9C:
    ldr r0, [r4, #0x2c]
    bl func_0809B4B0
    mov r1, r8
    ldrb r1, [r1]
    subs r0, r1, r0
    mov r2, r8
    strb r0, [r2]
.L0809CAAC:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809CA38

    thumb_func_start func_0809CAB8
func_0809CAB8: @ 0x0809CAB8
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    bl ResetUnitSprites
    movs r4, #0
    b .L0809CAE0
.L0809CAC4:
    ldr r0, [r5, #0x2c]
    adds r1, r4, #0
    bl func_0809B08C
    adds r1, r5, #0
    adds r1, #0x4e
    adds r1, r1, r4
    strb r0, [r1]
    ldrb r0, [r1]
    bl GetClassSMSId
    bl UseUnitSprite
    adds r4, #1
.L0809CAE0:
    adds r0, r5, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    cmp r4, r0
    blt .L0809CAC4
    bl ForceSyncUnitSpriteSheet
    movs r4, #0
    adds r0, r5, #0
    adds r0, #0x3c
    adds r6, r0, #0
    b .L0809CB02
.L0809CAF8:
    adds r0, r5, #0
    adds r1, r4, #0
    bl func_0809C654
    adds r4, #1
.L0809CB02:
    ldrb r0, [r6]
    cmp r4, r0
    blt .L0809CAF8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_0809CAB8

    thumb_func_start func_0809CB10
func_0809CB10: @ 0x0809CB10
    push {r4, r5, r6, r7, lr}
    adds r7, r0, #0
    adds r5, r1, #0
    adds r4, r2, #0
.L0809CB18:
    cmp r5, #0
    blt .L0809CB84
    adds r0, r7, #0
    adds r0, #0x3c
    ldrb r0, [r0]
    subs r0, #1
    cmp r5, r0
    bgt .L0809CB84
    adds r1, r7, #0
    adds r1, #0x40
    adds r1, r1, r5
    movs r0, #1
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L0809CB80
    ldr r0, [r7, #0x2c]
    adds r1, r5, #0
    bl func_0809B074
    cmp r0, #0
    ble .L0809CB80
    adds r6, r7, #0
    adds r6, #0x39
    movs r1, #0xe3
    ldrb r0, [r6]
    ands r1, r0
    movs r2, #7
    adds r0, r5, #0
    ands r0, r2
    lsls r0, r0, #2
    adds r1, r1, r0
    strb r1, [r6]
    movs r4, #3
    ands r4, r1
    ldr r0, [r7, #0x2c]
    adds r1, r5, #0
    bl func_0809B074
    cmp r4, r0
    blt .L0809CB84
    ldr r0, [r7, #0x2c]
    adds r1, r5, #0
    bl func_0809B074
    movs r1, #0xfc
    ldrb r2, [r6]
    ands r1, r2
    subs r0, #1
    adds r1, r1, r0
    strb r1, [r6]
    b .L0809CB84
.L0809CB80:
    adds r5, r5, r4
    b .L0809CB18
.L0809CB84:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0809CB10

    thumb_func_start func_0809CB8C
func_0809CB8C: @ 0x0809CB8C
    push {r4, lr}
    adds r4, r0, #0
    movs r0, #0
    str r0, [r4, #0x30]
    str r0, [r4, #0x34]
    adds r2, r4, #0
    adds r2, #0x39
    movs r0, #0xfc
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0xe3
    ands r0, r1
    strb r0, [r2]
    ldr r0, [r4, #0x2c]
    bl func_0809B0E4
    bl func_0809C524
    adds r1, r4, #0
    adds r1, #0x3c
    strb r0, [r1]
    adds r0, r4, #0
    bl func_0809C924
    adds r0, r4, #0
    bl func_0809CA08
    adds r0, r4, #0
    bl func_0809CA38
    adds r0, r4, #0
    movs r1, #0
    movs r2, #1
    bl func_0809CB10
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809CB8C

    thumb_func_start func_0809CBD8
func_0809CBD8: @ 0x0809CBD8
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    ldr r3, .L0809CC2C @ =0x02022BE0
    adds r5, r3, #0
    adds r5, #0x20
    movs r0, #0x1f
    mov r8, r0
    movs r7, #0xf8
    lsls r7, r7, #2
    movs r6, #0xf8
    lsls r6, r6, #7
    movs r4, #0xf
    movs r0, #0x1f
    mov ip, r0
.L0809CBF6:
    ldrh r2, [r3]
    mov r1, ip
    ands r1, r2
    lsrs r1, r1, #1
    mov r0, r8
    ands r1, r0
    adds r0, r7, #0
    ands r0, r2
    lsrs r0, r0, #1
    ands r0, r7
    adds r1, r1, r0
    adds r0, r6, #0
    ands r0, r2
    lsrs r0, r0, #1
    ands r0, r6
    adds r1, r1, r0
    strh r1, [r5]
    adds r5, #2
    adds r3, #2
    subs r4, #1
    cmp r4, #0
    bge .L0809CBF6
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809CC2C: .4byte 0x02022BE0
    func_end func_0809CBD8

    thumb_func_start func_0809CC30
func_0809CC30: @ 0x0809CC30
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r5, r0, #0
    ldr r4, .L0809CDB4 @ =gDispIo
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r1, [r4]
    ands r0, r1
    strb r0, [r4]
    movs r0, #0
    bl InitBgs
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r4, #0xc]
    ands r0, r2
    movs r3, #1
    orrs r0, r3
    strb r0, [r4, #0xc]
    movs r2, #3
    ldrb r0, [r4, #0x10]
    orrs r0, r2
    strb r0, [r4, #0x10]
    ldrb r0, [r4, #0x14]
    ands r1, r0
    orrs r1, r3
    strb r1, [r4, #0x14]
    ldrb r1, [r4, #0x18]
    orrs r2, r1
    strb r2, [r4, #0x18]
    bl ResetText
    bl InitIcons
    bl UnpackUiWindowFrameGraphics
    bl ApplySystemObjectsGraphics
    bl ApplyUnitSpritePalettes
    bl func_0809CBD8
    movs r0, #0xd
    bl ApplyIconPalettes
    adds r0, r5, #0
    bl StartGreenText
    adds r0, r5, #0
    adds r0, #0x38
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L0809CCFC
    ldr r2, .L0809CDB8 @ =gPlaySt
    adds r2, #0x40
    movs r0, #0x61
    rsbs r0, r0, #0
    ldrb r4, [r2]
    ands r0, r4
    movs r1, #0x20
    orrs r0, r1
    strb r0, [r2]
    adds r0, r5, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    movs r0, #1
    bl ConfigSysHandCursorShadowEnabled
    adds r1, r5, #0
    adds r1, #0x3a
    movs r0, #0xff
    strb r0, [r1]
    adds r0, r5, #0
    adds r0, #0x3b
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0809CCFC
    adds r0, r5, #0
    adds r0, #0x39
    ldrb r1, [r0]
    movs r0, #3
    ands r0, r1
    lsls r0, r0, #3
    adds r0, #0xc4
    lsrs r1, r1, #2
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #4
    adds r1, #0x18
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #1
    bl ShowSysHandCursor
.L0809CCFC:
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
    movs r2, #0
    bl SetBgOffset
    ldr r3, .L0809CDB4 @ =gDispIo
    adds r2, r3, #0
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r1, [r2]
    ands r0, r1
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x44
    movs r6, #0
    strb r6, [r0]
    adds r0, #1
    strb r6, [r0]
    adds r0, #1
    strb r6, [r0]
    ldr r0, .L0809CDBC @ =0x0000FFE0
    ldrh r4, [r3, #0x3c]
    ands r0, r4
    ldr r1, .L0809CDC0 @ =0x0000E0FF
    ands r0, r1
    movs r4, #0x80
    lsls r4, r4, #4
    adds r1, r4, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    movs r1, #0x21
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r4, [r2]
    ands r0, r4
    strb r0, [r2]
    adds r0, r3, #0
    adds r0, #0x3d
    ldrb r2, [r0]
    ands r1, r2
    strb r1, [r0]
    bl PrepRestartMuralBackground
    movs r0, #0x80
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    ldr r0, .L0809CDC4 @ =gBg1Tm
    ldr r1, .L0809CDC8 @ =0x0840ECC4
    movs r2, #0xa4
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    ldr r4, .L0809CDCC @ =0x08BDCE4C
    ldr r0, [r5, #0x2c]
    bl func_0809B0E4
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    adds r0, r0, r4
    ldrh r4, [r0, #6]
    adds r0, r4, #0
    bl ShouldFaceBeRaised
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809CDD0
    adds r0, r5, #0
    adds r0, #0x3f
    strb r6, [r0]
    movs r0, #0x80
    lsls r0, r0, #1
    str r0, [sp]
    movs r0, #0
    adds r1, r4, #0
    movs r2, #0x38
    movs r3, #0
    bl StartBmFace
    b .L0809CDE8
    .align 2, 0
.L0809CDB4: .4byte gDispIo
.L0809CDB8: .4byte gPlaySt
.L0809CDBC: .4byte 0x0000FFE0
.L0809CDC0: .4byte 0x0000E0FF
.L0809CDC4: .4byte gBg1Tm
.L0809CDC8: .4byte 0x0840ECC4
.L0809CDCC: .4byte 0x08BDCE4C
.L0809CDD0:
    adds r1, r5, #0
    adds r1, #0x3f
    movs r0, #8
    strb r0, [r1]
    adds r0, #0xfc
    str r0, [sp]
    movs r0, #0
    adds r1, r4, #0
    movs r2, #0x38
    movs r3, #8
    bl StartBmFace
.L0809CDE8:
    ldr r0, .L0809CE20 @ =0x0840EDB8
    ldr r1, .L0809CE24 @ =0x06017000
    bl Decompress
    ldr r0, .L0809CE28 @ =0x0840E40C
    ldr r1, .L0809CE2C @ =0x06017800
    bl Decompress
    ldr r0, .L0809CE30 @ =0x0840E4EC
    movs r1, #0x90
    lsls r1, r1, #2
    movs r2, #0x20
    bl ApplyPaletteExt
    adds r0, r5, #0
    bl func_0809CAB8
    adds r0, r5, #0
    bl func_0809C844
    ldr r0, .L0809CE34 @ =func_0809C544
    adds r1, r5, #0
    bl StartParallelWorker
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L0809CE20: .4byte 0x0840EDB8
.L0809CE24: .4byte 0x06017000
.L0809CE28: .4byte 0x0840E40C
.L0809CE2C: .4byte 0x06017800
.L0809CE30: .4byte 0x0840E4EC
.L0809CE34: .4byte func_0809C544
    func_end func_0809CC30

    thumb_func_start func_0809CE38
func_0809CE38: @ 0x0809CE38
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    ldr r0, .L0809CE6C @ =gpKeySt
    ldr r1, [r0]
    ldrh r3, [r1, #8]
    movs r0, #2
    ands r0, r3
    cmp r0, #0
    beq .L0809CE78
    ldr r0, .L0809CE70 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809CE60
    ldr r0, .L0809CE74 @ =0x0000038B
    bl m4aSongNumStart
.L0809CE60:
    adds r0, r6, #0
    movs r1, #3
    bl Proc_Goto
    b .L0809CFE8
    .align 2, 0
.L0809CE6C: .4byte gpKeySt
.L0809CE70: .4byte gPlaySt
.L0809CE74: .4byte 0x0000038B
.L0809CE78:
    ldrh r2, [r1, #6]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r2
    cmp r0, #0
    beq .L0809CE8E
    adds r0, r6, #0
    movs r1, #4
    bl Proc_Goto
    b .L0809CFE8
.L0809CE8E:
    movs r0, #0x80
    lsls r0, r0, #2
    ands r0, r2
    cmp r0, #0
    beq .L0809CEA2
    adds r0, r6, #0
    movs r1, #5
    bl Proc_Goto
    b .L0809CFE8
.L0809CEA2:
    adds r0, r6, #0
    adds r0, #0x38
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    beq .L0809CEB2
    b .L0809CFE8
.L0809CEB2:
    adds r0, r6, #0
    adds r0, #0x3b
    ldrb r0, [r0]
    cmp r0, #0
    bne .L0809CEBE
    b .L0809CFCC
.L0809CEBE:
    adds r1, r6, #0
    adds r1, #0x39
    ldrb r7, [r1]
    movs r0, #1
    ands r0, r3
    adds r5, r1, #0
    cmp r0, #0
    beq .L0809CEF4
    ldr r0, .L0809CEEC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809CEE0
    ldr r0, .L0809CEF0 @ =0x0000038A
    bl m4aSongNumStart
.L0809CEE0:
    adds r0, r6, #0
    movs r1, #2
    bl Proc_Goto
    b .L0809CFE8
    .align 2, 0
.L0809CEEC: .4byte gPlaySt
.L0809CEF0: .4byte 0x0000038A
.L0809CEF4:
    movs r0, #0x20
    ands r0, r2
    cmp r0, #0
    beq .L0809CF0E
    movs r1, #3
    ands r1, r7
    cmp r1, #0
    beq .L0809CF0E
    movs r0, #0xfc
    ands r0, r7
    adds r0, #0xff
    adds r0, r0, r1
    strb r0, [r5]
.L0809CF0E:
    ldr r0, .L0809CFC0 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x10
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L0809CF48
    ldrb r1, [r5]
    movs r0, #3
    mov r8, r0
    mov r4, r8
    ands r4, r1
    ldr r0, [r6, #0x2c]
    lsrs r1, r1, #2
    movs r2, #7
    ands r1, r2
    bl func_0809B074
    subs r0, #1
    cmp r4, r0
    bge .L0809CF48
    ldrb r0, [r5]
    movs r1, #0xfc
    ands r1, r0
    adds r1, #1
    mov r2, r8
    ands r2, r0
    adds r1, r1, r2
    strb r1, [r5]
.L0809CF48:
    ldr r4, .L0809CFC0 @ =gpKeySt
    ldr r1, [r4]
    movs r0, #0x40
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L0809CF6A
    ldrb r0, [r5]
    lsrs r1, r0, #2
    movs r0, #7
    ands r1, r0
    subs r1, #1
    movs r2, #1
    rsbs r2, r2, #0
    adds r0, r6, #0
    bl func_0809CB10
.L0809CF6A:
    ldr r1, [r4]
    movs r0, #0x80
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L0809CF88
    ldrb r0, [r5]
    lsrs r1, r0, #2
    movs r0, #7
    ands r1, r0
    adds r1, #1
    adds r0, r6, #0
    movs r2, #1
    bl func_0809CB10
.L0809CF88:
    ldrb r1, [r5]
    cmp r7, r1
    beq .L0809CFE8
    movs r0, #3
    ands r0, r1
    lsls r0, r0, #3
    adds r0, #0xc4
    lsrs r1, r1, #2
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #4
    adds r1, #0x18
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #1
    bl ShowSysHandCursor
    ldr r0, .L0809CFC4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809CFE8
    ldr r0, .L0809CFC8 @ =0x00000385
    bl m4aSongNumStart
    b .L0809CFE8
    .align 2, 0
.L0809CFC0: .4byte gpKeySt
.L0809CFC4: .4byte gPlaySt
.L0809CFC8: .4byte 0x00000385
.L0809CFCC:
    movs r0, #1
    ands r0, r3
    cmp r0, #0
    beq .L0809CFE8
    ldr r0, .L0809CFF4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809CFE8
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
.L0809CFE8:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809CFF4: .4byte gPlaySt
    func_end func_0809CE38

    thumb_func_start func_0809CFF8
func_0809CFF8: @ 0x0809CFF8
    push {r4, r5, lr}
    adds r5, r0, #0
    movs r0, #0
    bl InitBgs
    ldr r3, .L0809D0B0 @ =gDispIo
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
    ldr r0, .L0809D0B4 @ =0x0000FFE0
    ldrh r1, [r3, #0x3c]
    ands r0, r1
    movs r1, #0x1f
    orrs r0, r1
    ldr r1, .L0809D0B8 @ =0x0000E0FF
    ands r0, r1
    movs r2, #0x80
    lsls r2, r2, #2
    adds r1, r2, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    bl InitFaces
    bl ResetText
    bl InitIcons
    bl UnpackUiWindowFrameGraphics
    bl ApplySystemObjectsGraphics
    ldr r0, [r5, #0x2c]
    bl func_0809B0E4
    adds r4, r0, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x18
    ldr r0, [r5, #0x2c]
    adds r5, #0x39
    ldrb r2, [r5]
    lsrs r1, r2, #2
    movs r2, #7
    ands r1, r2
    bl func_0809B0C0
    adds r1, r0, #0
    lsls r1, r1, #0x18
    lsrs r1, r1, #0x18
    movs r2, #3
    ldrb r5, [r5]
    ands r2, r5
    adds r2, #1
    adds r0, r4, #0
    bl func_08078AF4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D0B0: .4byte gDispIo
.L0809D0B4: .4byte 0x0000FFE0
.L0809D0B8: .4byte 0x0000E0FF
    func_end func_0809CFF8

    thumb_func_start func_0809D0BC
func_0809D0BC: @ 0x0809D0BC
    push {r4, r5, lr}
    adds r0, #0x3a
    movs r4, #0
    strb r4, [r0]
    bl HideSysHandCursor
    ldr r3, .L0809D14C @ =gDispIo
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r2, [r3, #0xc]
    ands r0, r2
    movs r2, #1
    orrs r0, r2
    strb r0, [r3, #0xc]
    movs r0, #3
    ldrb r5, [r3, #0x10]
    orrs r0, r5
    strb r0, [r3, #0x10]
    adds r0, r1, #0
    ldrb r5, [r3, #0x14]
    ands r0, r5
    orrs r0, r2
    strb r0, [r3, #0x14]
    ldrb r0, [r3, #0x18]
    ands r1, r0
    strb r1, [r3, #0x18]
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
    strb r4, [r0]
    adds r1, r3, #0
    adds r1, #0x45
    movs r0, #0x10
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x46
    strb r4, [r0]
    ldr r0, .L0809D150 @ =0x0000FFE0
    ldrh r2, [r3, #0x3c]
    ands r0, r2
    movs r1, #8
    orrs r0, r1
    ldr r1, .L0809D154 @ =0x0000E0FF
    ands r0, r1
    movs r5, #0xb8
    lsls r5, r5, #5
    adds r1, r5, #0
    orrs r0, r1
    strh r0, [r3, #0x3c]
    bl func_0809C49C
    ldr r0, .L0809D158 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809D144
    movs r0, #0xc8
    bl m4aSongNumStart
.L0809D144:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D14C: .4byte gDispIo
.L0809D150: .4byte 0x0000FFE0
.L0809D154: .4byte 0x0000E0FF
.L0809D158: .4byte gPlaySt
    func_end func_0809D0BC

    thumb_func_start func_0809D15C
func_0809D15C: @ 0x0809D15C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #4
    str r0, [sp]
    movs r4, #0
    ldr r0, .L0809D1CC @ =gBg2Tm
    mov sl, r0
.L0809D170:
    ldr r2, [sp]
    adds r1, r4, r2
    cmp r1, #0x1d
    bhi .L0809D1E0
    adds r3, r4, #1
    mov sb, r3
    ldr r2, .L0809D1D0 @ =0x02012BFC
    lsls r1, r1, #1
    movs r3, #0x80
    lsls r3, r3, #5
    adds r0, r2, r3
    adds r0, r0, r1
    mov ip, r0
    adds r7, r1, r2
    adds r6, r1, #0
    lsls r0, r4, #1
    ldr r4, .L0809D1D4 @ =gBg0Tm
    adds r5, r0, r4
    adds r3, r0, #0
    ldr r0, .L0809D1D8 @ =gBg1Tm
    mov r8, r0
    movs r4, #0x13
.L0809D19C:
    ldrh r0, [r7]
    strh r0, [r5]
    mov r2, r8
    adds r1, r3, r2
    ldr r2, .L0809D1DC @ =0x020133FC
    adds r0, r6, r2
    ldrh r0, [r0]
    strh r0, [r1]
    mov r0, sl
    adds r1, r3, r0
    mov r2, ip
    ldrh r0, [r2]
    strh r0, [r1]
    movs r0, #0x40
    add ip, r0
    adds r7, #0x40
    adds r6, #0x40
    adds r5, #0x40
    adds r3, #0x40
    subs r4, #1
    cmp r4, #0
    bge .L0809D19C
    b .L0809D208
    .align 2, 0
.L0809D1CC: .4byte gBg2Tm
.L0809D1D0: .4byte 0x02012BFC
.L0809D1D4: .4byte gBg0Tm
.L0809D1D8: .4byte gBg1Tm
.L0809D1DC: .4byte 0x020133FC
.L0809D1E0:
    adds r1, r4, #1
    mov sb, r1
    movs r3, #0
    lsls r0, r4, #1
    mov r4, sl
    adds r2, r0, r4
    ldr r4, .L0809D224 @ =gBg1Tm
    adds r1, r0, r4
    ldr r4, .L0809D228 @ =gBg0Tm
    adds r0, r0, r4
    movs r4, #0x13
.L0809D1F6:
    strh r3, [r0]
    strh r3, [r1]
    strh r3, [r2]
    adds r2, #0x40
    adds r1, #0x40
    adds r0, #0x40
    subs r4, #1
    cmp r4, #0
    bge .L0809D1F6
.L0809D208:
    mov r4, sb
    cmp r4, #0x1d
    ble .L0809D170
    movs r0, #7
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
.L0809D224: .4byte gBg1Tm
.L0809D228: .4byte gBg0Tm
    func_end func_0809D15C

    thumb_func_start func_0809D22C
func_0809D22C: @ 0x0809D22C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r7, r0, #0
    movs r0, #0x3a
    adds r0, r0, r7
    mov r8, r0
    ldrb r0, [r0]
    adds r0, #1
    movs r6, #0
    mov r1, r8
    strb r0, [r1]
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
    movs r4, #0x10
    subs r4, r4, r0
    rsbs r0, r5, #0
    lsls r0, r0, #3
    str r0, [r7, #0x30]
    adds r0, r5, #0
    bl func_0809D15C
    ldr r1, [r7, #0x30]
    adds r1, #0x38
    ldr r0, .L0809D2CC @ =0x000001FF
    ands r1, r0
    adds r0, r7, #0
    adds r0, #0x3f
    ldrb r2, [r0]
    movs r0, #0
    bl func_08007CF0
    ldr r3, .L0809D2D0 @ =gDispIo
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
    strb r4, [r0]
    movs r0, #0x10
    subs r0, r0, r4
    adds r1, r3, #0
    adds r1, #0x45
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x46
    strb r6, [r0]
    mov r0, r8
    ldrb r0, [r0]
    cmp r0, #0xa
    bne .L0809D2C2
    adds r0, r7, #0
    bl Proc_Break
    ldr r0, [r7, #0x2c]
    bl func_0809B04C
    str r0, [r7, #0x2c]
.L0809D2C2:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D2CC: .4byte 0x000001FF
.L0809D2D0: .4byte gDispIo
    func_end func_0809D22C

    thumb_func_start func_0809D2D4
func_0809D2D4: @ 0x0809D2D4
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r7, r0, #0
    movs r0, #0x3a
    adds r0, r0, r7
    mov sb, r0
    ldrb r0, [r0]
    adds r0, #1
    movs r1, #0
    mov r8, r1
    mov r1, sb
    strb r0, [r1]
    movs r4, #0xa
    subs r4, r4, r0
    lsls r0, r4, #3
    muls r0, r4, r0
    movs r1, #0x64
    bl __divsi3
    adds r6, r0, #0
    movs r5, #8
    subs r6, r5, r6
    lsls r0, r4, #4
    muls r0, r4, r0
    movs r1, #0x64
    bl __divsi3
    movs r4, #0x10
    subs r4, r4, r0
    subs r5, r5, r6
    lsls r5, r5, #3
    str r5, [r7, #0x30]
    subs r6, #8
    adds r0, r6, #0
    bl func_0809D15C
    ldr r1, [r7, #0x30]
    adds r1, #0x38
    ldr r0, .L0809D378 @ =0x000001FF
    ands r1, r0
    adds r0, r7, #0
    adds r0, #0x3f
    ldrb r2, [r0]
    movs r0, #0
    bl func_08007CF0
    ldr r3, .L0809D37C @ =gDispIo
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
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x45
    strb r4, [r0]
    adds r0, #1
    mov r1, r8
    strb r1, [r0]
    mov r0, sb
    ldrb r0, [r0]
    cmp r0, #0xa
    bne .L0809D36A
    adds r0, r7, #0
    bl Proc_Break
.L0809D36A:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D378: .4byte 0x000001FF
.L0809D37C: .4byte gDispIo
    func_end func_0809D2D4

    thumb_func_start func_0809D380
func_0809D380: @ 0x0809D380
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r7, r0, #0
    movs r0, #0x3a
    adds r0, r0, r7
    mov r8, r0
    ldrb r0, [r0]
    adds r0, #1
    movs r6, #0
    mov r1, r8
    strb r0, [r1]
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
    movs r4, #0x10
    subs r4, r4, r0
    lsls r0, r5, #3
    str r0, [r7, #0x30]
    rsbs r5, r5, #0
    adds r0, r5, #0
    bl func_0809D15C
    ldr r1, [r7, #0x30]
    adds r1, #0x38
    ldr r0, .L0809D420 @ =0x000001FF
    ands r1, r0
    adds r0, r7, #0
    adds r0, #0x3f
    ldrb r2, [r0]
    movs r0, #0
    bl func_08007CF0
    ldr r3, .L0809D424 @ =gDispIo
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
    strb r4, [r0]
    movs r0, #0x10
    subs r0, r0, r4
    adds r1, r3, #0
    adds r1, #0x45
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x46
    strb r6, [r0]
    mov r0, r8
    ldrb r0, [r0]
    cmp r0, #0xa
    bne .L0809D416
    adds r0, r7, #0
    bl Proc_Break
    ldr r0, [r7, #0x2c]
    bl func_0809B064
    str r0, [r7, #0x2c]
.L0809D416:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D420: .4byte 0x000001FF
.L0809D424: .4byte gDispIo
    func_end func_0809D380

    thumb_func_start func_0809D428
func_0809D428: @ 0x0809D428
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r7, r0, #0
    movs r0, #0x3a
    adds r0, r0, r7
    mov sb, r0
    ldrb r0, [r0]
    adds r0, #1
    movs r1, #0
    mov r8, r1
    mov r1, sb
    strb r0, [r1]
    movs r4, #0xa
    subs r4, r4, r0
    lsls r0, r4, #3
    muls r0, r4, r0
    movs r1, #0x64
    bl __divsi3
    adds r5, r0, #0
    movs r6, #8
    subs r5, r6, r5
    lsls r0, r4, #4
    muls r0, r4, r0
    movs r1, #0x64
    bl __divsi3
    movs r4, #0x10
    subs r4, r4, r0
    adds r0, r5, #0
    subs r0, #8
    lsls r0, r0, #3
    str r0, [r7, #0x30]
    subs r6, r6, r5
    adds r0, r6, #0
    bl func_0809D15C
    ldr r1, [r7, #0x30]
    adds r1, #0x38
    ldr r0, .L0809D4CC @ =0x000001FF
    ands r1, r0
    adds r0, r7, #0
    adds r0, #0x3f
    ldrb r2, [r0]
    movs r0, #0
    bl func_08007CF0
    ldr r3, .L0809D4D0 @ =gDispIo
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
    strb r0, [r1]
    adds r0, r3, #0
    adds r0, #0x45
    strb r4, [r0]
    adds r0, #1
    mov r1, r8
    strb r1, [r0]
    mov r0, sb
    ldrb r0, [r0]
    cmp r0, #0xa
    bne .L0809D4C0
    adds r0, r7, #0
    bl Proc_Break
.L0809D4C0:
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D4CC: .4byte 0x000001FF
.L0809D4D0: .4byte gDispIo
    func_end func_0809D428

    thumb_func_start func_0809D4D4
func_0809D4D4: @ 0x0809D4D4
    push {r4, r5, lr}
    sub sp, #4
    adds r5, r0, #0
    bl InitFaces
    bl ResetText
    bl InitIcons
    ldr r0, .L0809D584 @ =gBg0Tm
    movs r1, #0
    bl TmFill
    ldr r4, .L0809D588 @ =gBg1Tm
    adds r0, r4, #0
    movs r1, #0
    bl TmFill
    ldr r0, .L0809D58C @ =gBg2Tm
    movs r1, #0
    bl TmFill
    adds r2, r5, #0
    adds r2, #0x39
    movs r0, #0xfc
    ldrb r1, [r2]
    ands r0, r1
    movs r1, #0xe3
    ands r0, r1
    strb r0, [r2]
    ldr r0, [r5, #0x2c]
    bl func_0809B0E4
    bl func_0809C524
    adds r1, r5, #0
    adds r1, #0x3c
    strb r0, [r1]
    adds r0, r5, #0
    bl func_0809C924
    adds r0, r5, #0
    bl func_0809CA08
    adds r0, r5, #0
    bl func_0809CA38
    adds r0, r5, #0
    movs r1, #0
    movs r2, #1
    bl func_0809CB10
    ldr r1, .L0809D590 @ =0x0840ECC4
    movs r2, #0xa4
    lsls r2, r2, #7
    adds r0, r4, #0
    bl TmApplyCompressedTsa
    ldr r4, .L0809D594 @ =0x08BDCE4C
    ldr r0, [r5, #0x2c]
    bl func_0809B0E4
    subs r0, #1
    movs r1, #0x34
    muls r0, r1, r0
    adds r0, r0, r4
    ldrh r4, [r0, #6]
    adds r0, r4, #0
    bl ShouldFaceBeRaised
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809D598
    adds r1, r5, #0
    adds r1, #0x3f
    movs r0, #0
    strb r0, [r1]
    movs r0, #0x80
    lsls r0, r0, #1
    str r0, [sp]
    movs r0, #0
    adds r1, r4, #0
    movs r2, #0x38
    movs r3, #0
    bl StartBmFace
    b .L0809D5B0
    .align 2, 0
.L0809D584: .4byte gBg0Tm
.L0809D588: .4byte gBg1Tm
.L0809D58C: .4byte gBg2Tm
.L0809D590: .4byte 0x0840ECC4
.L0809D594: .4byte 0x08BDCE4C
.L0809D598:
    adds r1, r5, #0
    adds r1, #0x3f
    movs r0, #8
    strb r0, [r1]
    adds r0, #0xfc
    str r0, [sp]
    movs r0, #0
    adds r1, r4, #0
    movs r2, #0x38
    movs r3, #8
    bl StartBmFace
.L0809D5B0:
    adds r0, r5, #0
    bl func_0809CAB8
    adds r0, r5, #0
    bl func_0809C844
    bl func_0809C49C
    adds r1, r5, #0
    adds r1, #0x3a
    movs r0, #0
    strb r0, [r1]
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_0809D4D4

    thumb_func_start func_0809D5D0
func_0809D5D0: @ 0x0809D5D0
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, .L0809D69C @ =gDispIo
    mov ip, r0
    movs r1, #4
    rsbs r1, r1, #0
    adds r0, r1, #0
    mov r2, ip
    ldrb r2, [r2, #0xc]
    ands r0, r2
    movs r3, #1
    orrs r0, r3
    mov r5, ip
    strb r0, [r5, #0xc]
    movs r2, #3
    ldrb r0, [r5, #0x10]
    orrs r0, r2
    strb r0, [r5, #0x10]
    ldrb r0, [r5, #0x14]
    ands r1, r0
    orrs r1, r3
    strb r1, [r5, #0x14]
    ldrb r1, [r5, #0x18]
    orrs r2, r1
    strb r2, [r5, #0x18]
    mov r2, ip
    adds r2, #0x3c
    movs r0, #0x3f
    ldrb r3, [r2]
    ands r0, r3
    movs r1, #0x40
    orrs r0, r1
    strb r0, [r2]
    mov r0, ip
    adds r0, #0x44
    movs r1, #0
    strb r1, [r0]
    mov r3, ip
    adds r3, #0x45
    movs r0, #0xc
    strb r0, [r3]
    mov r0, ip
    adds r0, #0x46
    strb r1, [r0]
    ldr r0, .L0809D6A0 @ =0x0000FFE0
    ldrh r5, [r5, #0x3c]
    ands r0, r5
    ldr r1, .L0809D6A4 @ =0x0000E0FF
    ands r0, r1
    movs r3, #0xf8
    lsls r3, r3, #5
    adds r1, r3, #0
    orrs r0, r1
    mov r5, ip
    strh r0, [r5, #0x3c]
    movs r1, #0x21
    rsbs r1, r1, #0
    adds r0, r1, #0
    ldrb r3, [r2]
    ands r0, r3
    strb r0, [r2]
    mov r0, ip
    adds r0, #0x3d
    ldrb r5, [r0]
    ands r1, r5
    strb r1, [r0]
    adds r0, r4, #0
    adds r0, #0x38
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L0809D696
    adds r0, r4, #0
    adds r0, #0x3b
    ldrb r0, [r0]
    cmp r0, #0
    beq .L0809D696
    adds r0, r4, #0
    adds r0, #0x39
    ldrb r1, [r0]
    movs r0, #3
    ands r0, r1
    lsls r0, r0, #3
    adds r0, #0xc4
    lsrs r1, r1, #2
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #4
    adds r1, #0x18
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #1
    bl ShowSysHandCursor
    adds r1, r4, #0
    adds r1, #0x3a
    movs r0, #0xff
    strb r0, [r1]
.L0809D696:
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D69C: .4byte gDispIo
.L0809D6A0: .4byte 0x0000FFE0
.L0809D6A4: .4byte 0x0000E0FF
    func_end func_0809D5D0

    thumb_func_start func_0809D6A8
func_0809D6A8: @ 0x0809D6A8
    push {r4, lr}
    adds r4, r0, #0
    bl EndAllProcChildren
    bl EndMuralBackground_
    movs r0, #0
    bl EndFaceById
    ldr r0, [r4, #0x2c]
    bl func_0809BF78
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809D6A8

    thumb_func_start func_0809D6C8
func_0809D6C8: @ 0x0809D6C8
    push {r4, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r0, [r4, #0x2c]
    adds r1, r4, #0
    adds r1, #0x39
    ldrb r3, [r1]
    lsrs r1, r3, #2
    movs r2, #7
    ands r1, r2
    movs r2, #3
    ands r2, r3
    adds r2, #1
    bl func_0809BF94
    adds r4, #0x3e
    movs r3, #0
    strb r0, [r4]
    lsls r0, r0, #0x18
    cmp r0, #0
    bne .L0809D704
    movs r1, #0x80
    lsls r1, r1, #1
    str r3, [sp]
    movs r0, #0x30
    movs r2, #0x80
    movs r3, #0x10
    bl CallSomeSoundMaybe
    b .L0809D714
.L0809D704:
    ldrb r0, [r4]
    movs r2, #0x80
    lsls r2, r2, #1
    str r3, [sp]
    adds r1, r2, #0
    movs r3, #0x10
    bl CallSomeSoundMaybe
.L0809D714:
    add sp, #4
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0809D6C8

    thumb_func_start func_0809D71C
func_0809D71C: @ 0x0809D71C
    push {lr}
    sub sp, #4
    adds r0, #0x3e
    ldrb r0, [r0]
    cmp r0, #0
    bne .L0809D73A
    movs r2, #0x80
    lsls r2, r2, #1
    str r0, [sp]
    movs r0, #0x30
    movs r1, #0x80
    movs r3, #0x10
    bl CallSomeSoundMaybe
    b .L0809D74C
.L0809D73A:
    movs r2, #0x80
    lsls r2, r2, #1
    movs r0, #0
    str r0, [sp]
    movs r0, #0x30
    adds r1, r2, #0
    movs r3, #0x10
    bl CallSomeSoundMaybe
.L0809D74C:
    add sp, #4
    pop {r0}
    bx r0
    func_end func_0809D71C

    thumb_func_start func_0809D754
func_0809D754: @ 0x0809D754
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r1, r2, #0
    lsls r4, r4, #0x18
    lsrs r4, r4, #0x18
    ldr r0, .L0809D774 @ =0x08CC5984
    bl Proc_StartBlocking
    adds r1, r0, #0
    adds r1, #0x38
    strb r4, [r1]
    str r5, [r0, #0x2c]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L0809D774: .4byte 0x08CC5984
    func_end func_0809D754
