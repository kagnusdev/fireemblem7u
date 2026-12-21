    .include "asm_prelude.inc"

    thumb_func_start func_0809498C
func_0809498C: @ 0x0809498C
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    ldr r5, .L080949B8 @ =gpKeySt
    ldr r0, [r5]
    ldrh r1, [r0, #6]
    movs r7, #0x40
    adds r0, r7, #0
    ands r0, r1
    lsls r0, r0, #0x10
    lsrs r6, r0, #0x10
    cmp r6, #0
    beq .L080949CE
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r2, r0, #0
    ldr r0, [r4, #0x30]
    cmp r0, #0
    ble .L080949BC
    subs r0, #1
    str r0, [r4, #0x30]
    b .L080949FA
    .align 2, 0
.L080949B8: .4byte gpKeySt
.L080949BC:
    ldr r1, [r5]
    adds r0, r7, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08094A18
    subs r0, r2, #1
    str r0, [r4, #0x30]
    b .L080949FA
.L080949CE:
    movs r7, #0x80
    adds r0, r7, #0
    ands r0, r1
    cmp r0, #0
    beq .L08094A18
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    subs r0, #1
    ldr r1, [r4, #0x30]
    cmp r1, r0
    bge .L080949EC
    adds r0, r1, #1
    str r0, [r4, #0x30]
    b .L080949FA
.L080949EC:
    ldr r1, [r5]
    adds r0, r7, #0
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08094A18
    str r6, [r4, #0x30]
.L080949FA:
    ldr r0, .L08094A10 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08094A0C
    ldr r0, .L08094A14 @ =0x00000386
    bl m4aSongNumStart
.L08094A0C:
    movs r0, #1
    b .L08094A1A
    .align 2, 0
.L08094A10: .4byte gPlaySt
.L08094A14: .4byte 0x00000386
.L08094A18:
    movs r0, #0
.L08094A1A:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    func_end func_0809498C

    thumb_func_start func_08094A20
func_08094A20: @ 0x08094A20
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #8
    mov r8, r0
    ldr r6, .L08094A88 @ =0x020129A8
    adds r5, r6, #0
    movs r4, #7
.L08094A30:
    adds r0, r5, #0
    bl ClearText
    adds r5, #8
    subs r4, #1
    cmp r4, #0
    bge .L08094A30
    ldr r0, .L08094A8C @ =0x000010F4
    bl DecodeMsg
    adds r1, r6, #0
    adds r6, #8
    ldr r5, .L08094A90 @ =0x02023D82
    movs r7, #0
    str r7, [sp]
    str r0, [sp, #4]
    adds r0, r1, #0
    adds r1, r5, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    mov r0, r8
    bl UnitHasMagicRank
    lsls r0, r0, #0x18
    asrs r4, r0, #0x18
    cmp r4, #0
    beq .L08094A98
    ldr r0, .L08094A94 @ =0x000010F9
    bl DecodeMsg
    adds r2, r6, #0
    adds r6, #8
    adds r1, r5, #0
    adds r1, #0x80
    str r7, [sp]
    str r0, [sp, #4]
    adds r0, r2, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    b .L08094AB4
    .align 2, 0
.L08094A88: .4byte 0x020129A8
.L08094A8C: .4byte 0x000010F4
.L08094A90: .4byte 0x02023D82
.L08094A94: .4byte 0x000010F9
.L08094A98:
    ldr r0, .L08094BA8 @ =0x000010F8
    bl DecodeMsg
    adds r2, r6, #0
    adds r6, #8
    adds r1, r5, #0
    adds r1, #0x80
    str r4, [sp]
    str r0, [sp, #4]
    adds r0, r2, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
.L08094AB4:
    ldr r0, .L08094BAC @ =0x000010FB
    bl DecodeMsg
    adds r1, r6, #0
    adds r6, #8
    ldr r7, .L08094BB0 @ =0x02023E82
    movs r5, #0
    str r5, [sp]
    str r0, [sp, #4]
    adds r0, r1, #0
    adds r1, r7, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    ldr r0, .L08094BB4 @ =0x000010FC
    bl DecodeMsg
    adds r2, r6, #0
    adds r6, #8
    adds r1, r7, #0
    adds r1, #0x80
    str r5, [sp]
    str r0, [sp, #4]
    adds r0, r2, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    ldr r0, .L08094BB8 @ =0x000010FD
    bl DecodeMsg
    adds r2, r6, #0
    adds r6, #8
    adds r1, r7, #0
    subs r1, #0xf4
    str r5, [sp]
    str r0, [sp, #4]
    adds r0, r2, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    ldr r0, .L08094BBC @ =0x000010FE
    bl DecodeMsg
    adds r2, r6, #0
    adds r6, #8
    adds r1, r7, #0
    subs r1, #0x74
    str r5, [sp]
    str r0, [sp, #4]
    adds r0, r2, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    ldr r0, .L08094BC0 @ =0x000010FF
    bl DecodeMsg
    adds r2, r6, #0
    adds r6, #8
    adds r1, r7, #0
    adds r1, #0xc
    str r5, [sp]
    str r0, [sp, #4]
    adds r0, r2, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    ldr r0, .L08094BC4 @ =0x00001107
    bl DecodeMsg
    adds r2, r6, #0
    adds r6, #8
    adds r1, r7, #0
    adds r1, #0x8c
    str r5, [sp]
    str r0, [sp, #4]
    adds r0, r2, #0
    movs r2, #3
    movs r3, #0
    bl PutDrawText
    mov r1, r8
    ldr r0, [r1, #4]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r4, r0, #0
    movs r0, #0x38
    adds r1, r4, #0
    bl GetStringTextCenteredPos
    adds r3, r0, #0
    adds r0, r6, #0
    ldr r2, .L08094BC8 @ =0xFFFFFE0A
    adds r1, r7, r2
    str r5, [sp]
    str r4, [sp, #4]
    movs r2, #0
    bl PutDrawText
    ldr r1, .L08094BCC @ =0xFFFFFE02
    adds r0, r7, r1
    movs r1, #3
    movs r2, #0x24
    bl PutSpecialChar
    ldr r2, .L08094BD0 @ =0xFFFFFE04
    adds r0, r7, r2
    movs r1, #3
    movs r2, #0x25
    bl PutSpecialChar
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08094BA8: .4byte 0x000010F8
.L08094BAC: .4byte 0x000010FB
.L08094BB0: .4byte 0x02023E82
.L08094BB4: .4byte 0x000010FC
.L08094BB8: .4byte 0x000010FD
.L08094BBC: .4byte 0x000010FE
.L08094BC0: .4byte 0x000010FF
.L08094BC4: .4byte 0x00001107
.L08094BC8: .4byte 0xFFFFFE0A
.L08094BCC: .4byte 0xFFFFFE02
.L08094BD0: .4byte 0xFFFFFE04
    func_end func_08094A20

    thumb_func_start DrawPrepScreenItemUseStatBars
DrawPrepScreenItemUseStatBars: @ 0x08094BD4
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x2c
    adds r5, r0, #0
    mov r8, r1
    movs r0, #2
    bl ApplyUiStatBarPal
    add r4, sp, #0xc
    adds r0, r5, #0
    bl GetUnitCurrentHp
    adds r1, r0, #0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r2, r0, #3
    movs r0, #0xc0
    ldrb r3, [r5, #0xb]
    ands r0, r3
    cmp r0, #0x80
    beq .L08094C06
    adds r0, r2, #0
    movs r1, #0x3c
    b .L08094C0A
.L08094C06:
    adds r0, r1, #0
    movs r1, #5
.L08094C0A:
    bl __divsi3
    str r0, [r4]
    adds r0, r5, #0
    bl GetUnitPower
    adds r1, r0, #0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    ldr r1, [r5, #4]
    ldrb r1, [r1, #0x14]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    bl __divsi3
    str r0, [sp, #0x10]
    adds r0, r5, #0
    bl GetUnitSkill
    adds r1, r0, #0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    ldr r1, [r5, #4]
    ldrb r1, [r1, #0x15]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    bl __divsi3
    str r0, [sp, #0x14]
    adds r0, r5, #0
    bl GetUnitSpeed
    adds r1, r0, #0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    ldr r1, [r5, #4]
    ldrb r1, [r1, #0x16]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    bl __divsi3
    str r0, [sp, #0x18]
    adds r0, r5, #0
    bl GetUnitLuck
    adds r1, r0, #0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    movs r1, #0x1e
    bl __divsi3
    str r0, [sp, #0x1c]
    adds r0, r5, #0
    bl GetUnitDefense
    adds r1, r0, #0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    ldr r1, [r5, #4]
    ldrb r1, [r1, #0x17]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    bl __divsi3
    str r0, [sp, #0x20]
    adds r0, r5, #0
    bl GetUnitResistance
    adds r1, r0, #0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    ldr r4, [r5, #4]
    movs r1, #0x18
    ldrsb r1, [r4, r1]
    bl __divsi3
    str r0, [sp, #0x24]
    movs r1, #0x11
    ldrsb r1, [r4, r1]
    ldr r0, [r5]
    ldrb r0, [r0, #0x13]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r1, r1, r0
    movs r0, #0x1a
    ldrsb r0, [r5, r0]
    adds r1, r1, r0
    lsls r0, r1, #1
    adds r0, r0, r1
    lsls r0, r0, #3
    movs r1, #0x19
    ldrsb r1, [r4, r1]
    bl __divsi3
    str r0, [sp, #0x28]
    movs r5, #0
    add r6, sp, #0xc
    movs r7, #0xe0
    lsls r7, r7, #7
.L08094CDC:
    mov r4, r8
    asrs r4, r5
    movs r0, #1
    ands r4, r0
    cmp r4, #0
    beq .L08094D20
    lsls r0, r7, #0xf
    lsrs r0, r0, #0x14
    movs r2, #3
    ands r2, r5
    lsls r2, r2, #6
    adds r2, #0xb3
    asrs r3, r5, #2
    lsls r1, r3, #1
    adds r1, r1, r3
    lsls r1, r1, #1
    adds r2, r2, r1
    lsls r2, r2, #1
    ldr r1, .L08094D1C @ =gBg0Tm
    adds r2, r2, r1
    movs r1, #0x18
    str r1, [sp]
    ldr r1, [r6]
    str r1, [sp, #4]
    movs r1, #0
    str r1, [sp, #8]
    movs r1, #4
    movs r3, #0xc0
    lsls r3, r3, #6
    bl PutDrawUiGauge
    b .L08094D50
    .align 2, 0
.L08094D1C: .4byte gBg0Tm
.L08094D20:
    lsls r0, r7, #0xf
    lsrs r0, r0, #0x14
    movs r2, #3
    ands r2, r5
    lsls r2, r2, #6
    adds r2, #0xb3
    asrs r3, r5, #2
    lsls r1, r3, #1
    adds r1, r1, r3
    lsls r1, r1, #1
    adds r2, r2, r1
    lsls r2, r2, #1
    ldr r1, .L08094D70 @ =gBg0Tm
    adds r2, r2, r1
    movs r1, #0x18
    str r1, [sp]
    ldr r1, [r6]
    str r1, [sp, #4]
    str r4, [sp, #8]
    movs r1, #4
    movs r3, #0x80
    lsls r3, r3, #6
    bl PutDrawUiGauge
.L08094D50:
    adds r6, #4
    movs r0, #0x80
    lsls r0, r0, #1
    adds r7, r7, r0
    adds r5, #1
    cmp r5, #7
    ble .L08094CDC
    movs r0, #1
    bl EnableBgSync
    add sp, #0x2c
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08094D70: .4byte gBg0Tm
    func_end DrawPrepScreenItemUseStatBars

    thumb_func_start func_08094D74
func_08094D74: @ 0x08094D74
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    ldr r6, .L08094D90 @ =0x02023D8A
    bl GetUnitCurrentHp
    adds r1, r0, #0
    movs r0, #0xc0
    ldrb r2, [r4, #0xb]
    ands r0, r2
    cmp r0, #0x80
    bne .L08094D94
    cmp r1, #0x78
    beq .L08094D98
    b .L08094D9C
    .align 2, 0
.L08094D90: .4byte 0x02023D8A
.L08094D94:
    cmp r1, #0x3c
    bne .L08094D9C
.L08094D98:
    movs r5, #4
    b .L08094D9E
.L08094D9C:
    movs r5, #2
.L08094D9E:
    adds r0, r4, #0
    bl GetUnitCurrentHp
    adds r2, r0, #0
    adds r0, r6, #0
    adds r1, r5, #0
    bl PutNumberOrBlank
    ldr r5, .L08094EEC @ =0x02023E0A
    adds r0, r4, #0
    bl GetUnitPower
    ldr r1, [r4, #4]
    ldrb r1, [r1, #0x14]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    movs r6, #2
    cmp r0, r1
    bne .L08094DC6
    movs r6, #4
.L08094DC6:
    adds r0, r4, #0
    bl GetUnitPower
    adds r2, r0, #0
    adds r0, r5, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    adds r7, #0x80
    adds r0, r4, #0
    bl GetUnitSkill
    ldr r1, [r4, #4]
    ldrb r1, [r1, #0x15]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    movs r6, #2
    cmp r0, r1
    bne .L08094DF0
    movs r6, #4
.L08094DF0:
    adds r0, r4, #0
    bl GetUnitSkill
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    movs r0, #0x80
    lsls r0, r0, #1
    adds r7, r5, r0
    adds r0, r4, #0
    bl GetUnitSpeed
    ldr r1, [r4, #4]
    ldrb r1, [r1, #0x16]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    movs r6, #2
    cmp r0, r1
    bne .L08094E1C
    movs r6, #4
.L08094E1C:
    adds r0, r4, #0
    bl GetUnitSpeed
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    subs r7, #0x74
    adds r0, r4, #0
    bl GetUnitLuck
    movs r6, #2
    cmp r0, #0x1e
    bne .L08094E3E
    movs r6, #4
.L08094E3E:
    adds r0, r4, #0
    bl GetUnitLuck
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    adds r7, #0xc
    adds r0, r4, #0
    bl GetUnitDefense
    ldr r1, [r4, #4]
    ldrb r1, [r1, #0x17]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    movs r6, #2
    cmp r0, r1
    bne .L08094E68
    movs r6, #4
.L08094E68:
    adds r0, r4, #0
    bl GetUnitDefense
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    adds r7, r5, #0
    adds r7, #0x8c
    adds r0, r4, #0
    bl GetUnitResistance
    ldr r1, [r4, #4]
    ldrb r1, [r1, #0x18]
    lsls r1, r1, #0x18
    asrs r1, r1, #0x18
    movs r6, #2
    cmp r0, r1
    bne .L08094E92
    movs r6, #4
.L08094E92:
    adds r0, r4, #0
    bl GetUnitResistance
    adds r2, r0, #0
    adds r0, r7, #0
    adds r1, r6, #0
    bl PutNumberOrBlank
    movs r1, #0x86
    lsls r1, r1, #1
    adds r6, r5, r1
    ldr r2, [r4, #4]
    movs r1, #0x11
    ldrsb r1, [r2, r1]
    ldr r0, [r4]
    ldrb r0, [r0, #0x13]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    adds r1, r1, r0
    movs r0, #0x1a
    ldrsb r0, [r4, r0]
    adds r3, r1, r0
    movs r0, #0x19
    ldrsb r0, [r2, r0]
    movs r1, #2
    cmp r3, r0
    bne .L08094ECA
    movs r1, #4
.L08094ECA:
    adds r0, r6, #0
    adds r2, r3, #0
    bl PutNumberOrBlank
    ldr r2, .L08094EF0 @ =0xFFFFFE80
    adds r0, r5, r2
    movs r2, #8
    ldrsb r2, [r4, r2]
    movs r1, #2
    bl PutNumberOrBlank
    movs r0, #4
    bl EnableBgSync
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08094EEC: .4byte 0x02023E0A
.L08094EF0: .4byte 0xFFFFFE80
    func_end func_08094D74

    thumb_func_start func_08094EF4
func_08094EF4: @ 0x08094EF4
    push {r4, r5, r6, lr}
    sub sp, #0xc
    adds r6, r0, #0
    adds r4, r1, #0
    mov r1, sp
    ldr r0, .L08094F70 @ =0x0840F3E4
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldr r0, [sp]
    bl ClearText
    ldr r0, [sp, #4]
    bl ClearText
    ldr r0, [sp, #8]
    bl ClearText
    movs r0, #1
    rsbs r0, r0, #0
    cmp r4, r0
    beq .L08094FA2
    lsls r1, r4, #1
    adds r0, r6, #0
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r4, [r0]
    adds r0, r4, #0
    bl func_08017244
    adds r5, r0, #0
    cmp r5, #0
    beq .L08094FA2
    adds r0, r6, #0
    adds r1, r4, #0
    bl func_0802803C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08094F78
    ldr r0, [sp]
    movs r1, #0
    bl Text_SetColor
    ldr r0, [sp, #4]
    movs r1, #0
    bl Text_SetColor
    ldr r0, [sp, #8]
    movs r1, #0
    bl Text_SetColor
    adds r0, r5, #0
    bl DecodeMsg
    adds r1, r0, #0
    ldr r2, .L08094F74 @ =0x02022FBE
    mov r0, sp
    movs r3, #3
    bl PrintStringToTexts
    b .L08094FA2
    .align 2, 0
.L08094F70: .4byte 0x0840F3E4
.L08094F74: .4byte 0x02022FBE
.L08094F78:
    ldr r0, [sp]
    movs r1, #1
    bl Text_SetColor
    ldr r0, [sp, #4]
    movs r1, #1
    bl Text_SetColor
    ldr r0, [sp, #8]
    movs r1, #1
    bl Text_SetColor
    adds r0, r5, #0
    bl DecodeMsg
    adds r1, r0, #0
    ldr r2, .L08094FB0 @ =0x02022FBE
    mov r0, sp
    movs r3, #3
    bl PrintStringToTexts
.L08094FA2:
    movs r0, #1
    bl EnableBgSync
    add sp, #0xc
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08094FB0: .4byte 0x02022FBE
    func_end func_08094EF4

    thumb_func_start func_08094FB4
func_08094FB4: @ 0x08094FB4
    push {lr}
    sub sp, #4
    movs r3, #0xc8
    lsls r3, r3, #8
    ldr r0, [r0, #0x2c]
    ldr r0, [r0, #4]
    ldrb r0, [r0, #4]
    str r0, [sp]
    movs r0, #0
    movs r1, #0x80
    movs r2, #2
    bl func_0802619C
    bl func_08025518
    add sp, #4
    pop {r0}
    bx r0
    func_end func_08094FB4

    thumb_func_start func_08094FD8
func_08094FD8: @ 0x08094FD8
    movs r1, #0
    str r1, [r0, #0x30]
    movs r1, #0xff
    str r1, [r0, #0x38]
    bx lr
    func_end func_08094FD8

    thumb_func_start func_08094FE4
func_08094FE4: @ 0x08094FE4
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x28
    adds r7, r0, #0
    add r1, sp, #8
    ldr r0, .L080952EC @ =0x0840F3F0
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r5, r6}
    stm r1!, {r2, r5, r6}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, .L080952F0 @ =gDispIo
    movs r0, #8
    rsbs r0, r0, #0
    ldrb r5, [r4]
    ands r0, r5
    strb r0, [r4]
    ldr r0, .L080952F4 @ =0x08CC3B18
    bl InitBgs
    add r0, sp, #8
    bl SetFaceConfig
    movs r0, #0xff
    str r0, [r7, #0x34]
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
    movs r2, #4
    rsbs r2, r2, #0
    adds r0, r2, #0
    ldrb r6, [r4, #0xc]
    ands r0, r6
    movs r1, #1
    orrs r0, r1
    strb r0, [r4, #0xc]
    adds r0, r2, #0
    ldrb r1, [r4, #0x10]
    ands r0, r1
    movs r1, #2
    orrs r0, r1
    strb r0, [r4, #0x10]
    ldrb r3, [r4, #0x14]
    ands r2, r3
    strb r2, [r4, #0x14]
    movs r0, #3
    ldrb r5, [r4, #0x18]
    orrs r0, r5
    strb r0, [r4, #0x18]
    bl ResetText
    bl InitIcons
    bl UnpackUiWindowFrameGraphics
    bl ApplySystemObjectsGraphics
    bl ApplyUnitSpritePalettes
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
    ldr r0, .L080952F8 @ =0x06014000
    movs r1, #1
    rsbs r1, r1, #0
    bl LoadHelpBoxGfx
    movs r0, #4
    bl ApplyIconPalettes
    bl PrepRestartMuralBackground
    ldr r4, .L080952FC @ =0x02012A20
    movs r6, #4
    mov sl, r6
.L080950B8:
    adds r0, r4, #0
    movs r1, #7
    bl InitTextDb
    adds r4, #8
    movs r0, #1
    rsbs r0, r0, #0
    add sl, r0
    mov r1, sl
    cmp r1, #0
    bge .L080950B8
    ldr r4, .L08095300 @ =0x020129A8
    movs r2, #7
    mov sl, r2
.L080950D4:
    adds r0, r4, #0
    movs r1, #3
    bl InitText
    adds r4, #8
    movs r3, #1
    rsbs r3, r3, #0
    add sl, r3
    mov r5, sl
    cmp r5, #0
    bge .L080950D4
    movs r6, #8
    mov sl, r6
    ldr r0, .L08095300 @ =0x020129A8
    mov sb, r0
    adds r0, #0x40
    movs r1, #7
    bl InitText
    mov r0, sb
    adds r0, #0xc8
    movs r1, #0xf
    bl InitText
    mov r0, sb
    adds r0, #0xd0
    movs r1, #0xf
    bl InitText
    mov r0, sb
    adds r0, #0xe8
    movs r1, #0xf
    bl InitText
    mov r0, sb
    adds r0, #0xd8
    movs r1, #0xc
    bl InitText
    mov r0, sb
    adds r0, #0xe0
    movs r1, #8
    bl InitText
    ldr r0, [r7, #0x2c]
    bl func_08094A20
    ldr r0, [r7, #0x2c]
    bl func_08094D74
    ldr r0, [r7, #0x2c]
    movs r1, #0
    bl DrawPrepScreenItemUseStatBars
    ldr r0, [r7, #0x2c]
    bl GetUnitPortraitId
    adds r1, r0, #0
    movs r3, #4
    rsbs r3, r3, #0
    ldr r0, .L08095304 @ =0x00000203
    str r0, [sp]
    movs r0, #0
    movs r2, #0x40
    bl StartBmFace
    movs r0, #0xc0
    lsls r0, r0, #7
    movs r1, #5
    bl func_08091944
    movs r0, #0xc0
    lsls r0, r0, #6
    movs r1, #0xa
    bl func_08091994
    ldr r0, .L08095308 @ =gBg1Tm
    ldr r1, .L0809530C @ =0x0840E50C
    movs r2, #0xa6
    lsls r2, r2, #7
    bl TmApplyCompressedTsa
    movs r0, #7
    bl EnableBgSync
    movs r1, #0xe0
    lsls r1, r1, #4
    movs r3, #0xc0
    lsls r3, r3, #4
    movs r2, #0
    str r2, [sp]
    str r7, [sp, #4]
    movs r0, #0xd
    movs r2, #0xf
    bl StartSysBrownBox
    movs r1, #0x28
    rsbs r1, r1, #0
    movs r2, #1
    rsbs r2, r2, #0
    movs r0, #0
    movs r3, #1
    bl EnableSysBrownBox
    ldr r0, [r7, #0x2c]
    ldr r0, [r0]
    ldrh r0, [r0]
    bl DecodeMsg
    adds r4, r0, #0
    bl GetStringTextLen
    movs r3, #0x30
    subs r3, r3, r0
    lsrs r0, r3, #0x1f
    adds r3, r3, r0
    asrs r3, r3, #1
    movs r0, #6
    str r0, [sp]
    str r4, [sp, #4]
    movs r0, #0
    ldr r1, .L08095310 @ =gBg0Tm
    movs r2, #0
    bl PutDrawText
    adds r0, r7, #0
    bl StartUiCursorHand
    adds r0, r7, #0
    bl ResetSysHandCursor
    movs r0, #0xc0
    lsls r0, r0, #3
    movs r1, #1
    bl DisplaySysHandCursorTextShadow
    ldr r0, .L08095314 @ =func_08094FB4
    adds r1, r7, #0
    bl StartParallelWorker
    ldr r3, .L080952F0 @ =gDispIo
    mov ip, r3
    movs r0, #0x20
    ldrb r4, [r3, #1]
    orrs r0, r4
    movs r1, #0x41
    rsbs r1, r1, #0
    ands r0, r1
    movs r1, #0x7f
    ands r0, r1
    strb r0, [r3, #1]
    mov r1, ip
    adds r1, #0x2d
    movs r0, #0x68
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x66
    strb r0, [r1]
    subs r1, #5
    movs r0, #0xf0
    strb r0, [r1]
    adds r1, #4
    movs r0, #0x9a
    strb r0, [r1]
    movs r0, #1
    ldr r5, .L08095318 @ =0x030028A4
    ldrb r1, [r5]
    orrs r1, r0
    movs r6, #2
    orrs r1, r6
    movs r4, #4
    orrs r1, r4
    movs r3, #8
    orrs r1, r3
    movs r2, #0x10
    orrs r1, r2
    movs r5, #0x36
    add r5, ip
    mov r8, r5
    ldrb r6, [r5]
    orrs r0, r6
    movs r5, #2
    orrs r0, r5
    orrs r0, r4
    orrs r0, r3
    orrs r0, r2
    movs r6, #0x20
    orrs r1, r6
    ldr r2, .L08095318 @ =0x030028A4
    strb r1, [r2]
    movs r1, #0x21
    rsbs r1, r1, #0
    ands r0, r1
    mov r3, r8
    strb r0, [r3]
    mov r1, ip
    adds r1, #0x3c
    movs r0, #0xc0
    ldrb r4, [r1]
    orrs r0, r4
    strb r0, [r1]
    mov r0, ip
    adds r0, #0x44
    movs r5, #0
    strb r5, [r0]
    adds r0, #1
    strb r5, [r0]
    adds r0, #1
    mov r6, sl
    strb r6, [r0]
    ldr r0, .L0809531C @ =0x0000FFE0
    mov r1, ip
    ldrh r1, [r1, #0x3c]
    ands r0, r1
    movs r1, #8
    orrs r0, r1
    mov r2, ip
    strh r0, [r2, #0x3c]
    adds r0, r7, #0
    bl StartGreenText
    movs r0, #0xc4
    movs r1, #0x90
    adds r2, r7, #0
    bl StartHelpPromptSprite
    ldr r0, [r7, #0x2c]
    ldr r1, [r7, #0x30]
    bl func_08094EF4
    mov r1, sb
    adds r1, #0x78
    ldr r2, [r7, #0x2c]
    ldr r0, .L08095320 @ =0x02022EA4
    movs r3, #1
    bl func_08094230
    ldr r1, [r7, #0x30]
    asrs r2, r1, #3
    lsls r0, r2, #3
    subs r0, r0, r2
    lsls r0, r0, #4
    adds r0, #0x10
    movs r2, #7
    ands r1, r2
    lsls r1, r1, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r2, #0xb
    bl ShowSysHandCursor
    ldr r0, [r7, #0x2c]
    bl GetUnitSMSId
    bl UseUnitSprite
    bl ForceSyncUnitSpriteSheet
    add sp, #0x28
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080952EC: .4byte 0x0840F3F0
.L080952F0: .4byte gDispIo
.L080952F4: .4byte 0x08CC3B18
.L080952F8: .4byte 0x06014000
.L080952FC: .4byte 0x02012A20
.L08095300: .4byte 0x020129A8
.L08095304: .4byte 0x00000203
.L08095308: .4byte gBg1Tm
.L0809530C: .4byte 0x0840E50C
.L08095310: .4byte gBg0Tm
.L08095314: .4byte func_08094FB4
.L08095318: .4byte 0x030028A4
.L0809531C: .4byte 0x0000FFE0
.L08095320: .4byte 0x02022EA4
    func_end func_08094FE4

    thumb_func_start func_08095324
func_08095324: @ 0x08095324
    push {r4, r5, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x38]
    cmp r0, #0xff
    beq .L0809534C
    ldr r0, .L08095348 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0x81
    lsls r0, r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08095404
    bl CloseHelpBox
    movs r0, #0xff
    b .L0809544C
    .align 2, 0
.L08095348: .4byte gpKeySt
.L0809534C:
    ldr r0, .L080953B0 @ =gpKeySt
    ldr r0, [r0]
    ldrh r1, [r0, #8]
    movs r0, #0x80
    lsls r0, r0, #1
    ands r0, r1
    cmp r0, #0
    bne .L08095430
    movs r5, #1
    adds r0, r5, #0
    ands r0, r1
    cmp r0, #0
    beq .L080953D8
    ldr r0, [r4, #0x2c]
    ldr r2, [r4, #0x30]
    lsls r2, r2, #1
    adds r1, r0, #0
    adds r1, #0x1e
    adds r1, r1, r2
    ldrh r1, [r1]
    bl func_0802803C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L080953BC
    ldr r2, [r4, #0x30]
    str r2, [r4, #0x34]
    lsls r2, r2, #4
    adds r2, #0x48
    movs r0, #0
    movs r1, #0x10
    movs r3, #0
    bl SetUiCursorHandConfig
    str r5, [r4, #0x3c]
    ldr r0, .L080953B4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080953A4
    ldr r0, .L080953B8 @ =0x0000038A
    bl m4aSongNumStart
.L080953A4:
    adds r0, r4, #0
    movs r1, #2
    bl Proc_Goto
    b .L0809544E
    .align 2, 0
.L080953B0: .4byte gpKeySt
.L080953B4: .4byte gPlaySt
.L080953B8: .4byte 0x0000038A
.L080953BC:
    ldr r0, .L080953D4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809544E
    movs r0, #0xe3
    lsls r0, r0, #2
    bl m4aSongNumStart
    b .L0809544E
    .align 2, 0
.L080953D4: .4byte gPlaySt
.L080953D8:
    movs r0, #2
    ands r0, r1
    cmp r0, #0
    beq .L08095404
    adds r0, r4, #0
    movs r1, #5
    bl Proc_Goto
    ldr r0, .L080953FC @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809544E
    ldr r0, .L08095400 @ =0x0000038B
    bl m4aSongNumStart
    b .L0809544E
    .align 2, 0
.L080953FC: .4byte gPlaySt
.L08095400: .4byte 0x0000038B
.L08095404:
    adds r0, r4, #0
    bl func_0809498C
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L0809544E
    ldr r1, [r4, #0x30]
    lsls r1, r1, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    ldr r0, [r4, #0x2c]
    ldr r1, [r4, #0x30]
    bl func_08094EF4
    ldr r0, [r4, #0x38]
    cmp r0, #0xff
    beq .L0809544E
.L08095430:
    ldr r0, [r4, #0x2c]
    ldr r3, [r4, #0x30]
    lsls r1, r3, #1
    adds r0, #0x1e
    adds r0, r0, r1
    ldrh r2, [r0]
    cmp r2, #0
    beq .L0809544E
    lsls r1, r3, #4
    adds r1, #0x48
    movs r0, #0x10
    bl StartItemHelpBox
    ldr r0, [r4, #0x30]
.L0809544C:
    str r0, [r4, #0x38]
.L0809544E:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08095324

    thumb_func_start func_08095454
func_08095454: @ 0x08095454
    push {lr}
    bl EndMuralBackground_
    movs r0, #0
    bl EndFaceById
    movs r0, #1
    bl EndFaceById
    pop {r0}
    bx r0
    func_end func_08095454

    thumb_func_start func_0809546C
func_0809546C: @ 0x0809546C
    push {r4, r5, r6, lr}
    sub sp, #8
    ldr r4, .L080954D8 @ =0x02012A80
    adds r0, r4, #0
    bl ClearText
    ldr r0, .L080954DC @ =0x00001269
    bl DecodeMsg
    adds r1, r4, #0
    adds r4, #8
    ldr r5, .L080954E0 @ =0x02023FC2
    movs r6, #0
    str r6, [sp]
    str r0, [sp, #4]
    adds r0, r1, #0
    adds r1, r5, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    adds r0, r4, #0
    bl ClearText
    ldr r0, .L080954E4 @ =0x000010EE
    bl DecodeMsg
    adds r5, #0x82
    str r6, [sp]
    str r0, [sp, #4]
    adds r0, r4, #0
    adds r1, r5, #0
    movs r2, #0
    movs r3, #0
    bl PutDrawText
    ldr r0, .L080954E8 @ =0x000010EF
    bl DecodeMsg
    str r6, [sp]
    str r0, [sp, #4]
    adds r0, r4, #0
    adds r1, r5, #0
    movs r2, #0
    movs r3, #0x20
    bl PutDrawText
    movs r0, #4
    bl EnableBgSync
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L080954D8: .4byte 0x02012A80
.L080954DC: .4byte 0x00001269
.L080954E0: .4byte 0x02023FC2
.L080954E4: .4byte 0x000010EE
.L080954E8: .4byte 0x000010EF
    func_end func_0809546C

    thumb_func_start func_080954EC
func_080954EC: @ 0x080954EC
    push {lr}
    ldr r0, .L08095504 @ =0x02023FC2
    movs r1, #0xd
    movs r2, #4
    movs r3, #0
    bl TmFillRect_thm
    movs r0, #4
    bl EnableBgSync
    pop {r0}
    bx r0
    .align 2, 0
.L08095504: .4byte 0x02023FC2
    func_end func_080954EC

    thumb_func_start func_08095508
func_08095508: @ 0x08095508
    push {r4, lr}
    adds r4, r0, #0
    bl func_0809546C
    ldr r0, [r4, #0x3c]
    lsls r0, r0, #5
    adds r0, #0x8c
    movs r3, #0x80
    lsls r3, r3, #4
    movs r1, #0x78
    movs r2, #0
    bl ShowSysHandCursor
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08095508

    thumb_func_start func_08095528
func_08095528: @ 0x08095528
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r4, r0, #0
    ldr r7, [r4, #0x3c]
    ldr r0, .L08095580 @ =0x0000A580
    str r0, [sp]
    movs r0, #0x7e
    movs r1, #0x64
    movs r2, #0xd
    movs r3, #4
    bl PrepItemDrawPopupBox
    ldr r5, .L08095584 @ =gpKeySt
    ldr r1, [r5]
    ldrh r3, [r1, #8]
    movs r0, #2
    ands r0, r3
    cmp r0, #0
    beq .L08095590
    ldr r1, [r4, #0x30]
    lsls r1, r1, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    movs r0, #0
    bl DisableUiCursorHand
    bl func_080954EC
    ldr r0, .L08095588 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080955F6
    ldr r0, .L0809558C @ =0x0000038B
    bl m4aSongNumStart
    b .L080955F6
    .align 2, 0
.L08095580: .4byte 0x0000A580
.L08095584: .4byte gpKeySt
.L08095588: .4byte gPlaySt
.L0809558C: .4byte 0x0000038B
.L08095590:
    movs r6, #1
    adds r2, r6, #0
    ands r2, r3
    cmp r2, #0
    beq .L08095608
    bl func_080954EC
    ldr r0, [r4, #0x3c]
    cmp r0, #0
    bne .L080955CC
    bl HideSysHandCursor
    ldr r0, .L080955C4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080955BA
    ldr r0, .L080955C8 @ =0x0000038A
    bl m4aSongNumStart
.L080955BA:
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Goto
    b .L0809564A
    .align 2, 0
.L080955C4: .4byte gPlaySt
.L080955C8: .4byte 0x0000038A
.L080955CC:
    ldr r1, [r4, #0x30]
    lsls r1, r1, #4
    adds r1, #0x48
    movs r3, #0x80
    lsls r3, r3, #4
    movs r0, #0x10
    movs r2, #0xb
    bl ShowSysHandCursor
    ldr r0, .L08095600 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080955F0
    ldr r0, .L08095604 @ =0x0000038B
    bl m4aSongNumStart
.L080955F0:
    movs r0, #0
    bl DisableUiCursorHand
.L080955F6:
    adds r0, r4, #0
    bl Proc_Break
    b .L0809564A
    .align 2, 0
.L08095600: .4byte gPlaySt
.L08095604: .4byte 0x0000038B
.L08095608:
    movs r0, #0x20
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L08095614
    str r2, [r4, #0x3c]
.L08095614:
    ldr r1, [r5]
    movs r0, #0x10
    ldrh r1, [r1, #6]
    ands r0, r1
    cmp r0, #0
    beq .L08095622
    str r6, [r4, #0x3c]
.L08095622:
    ldr r0, [r4, #0x3c]
    cmp r7, r0
    beq .L0809564A
    lsls r0, r0, #5
    adds r0, #0x8c
    movs r3, #0x80
    lsls r3, r3, #4
    movs r1, #0x78
    movs r2, #0
    bl ShowSysHandCursor
    ldr r0, .L08095654 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0809564A
    ldr r0, .L08095658 @ =0x00000387
    bl m4aSongNumStart
.L0809564A:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08095654: .4byte gPlaySt
.L08095658: .4byte 0x00000387
    func_end func_08095528

    thumb_func_start func_0809565C
func_0809565C: @ 0x0809565C
    push {r4, lr}
    adds r4, r0, #0
    ldr r1, [r4, #0x2c]
    ldr r0, [r4, #0x30]
    lsls r0, r0, #1
    adds r1, #0x1e
    adds r1, r1, r0
    ldrh r0, [r1]
    bl GetItemIndex
    subs r0, #0x63
    cmp r0, #0x33
    bhi .L0809576E
    lsls r0, r0, #2
    ldr r1, .L08095680 @ =.L08095684
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L08095680: .4byte .L08095684
.L08095684: @ jump table
    .4byte .L08095754 @ case 0
    .4byte .L08095754 @ case 1
    .4byte .L08095754 @ case 2
    .4byte .L08095754 @ case 3
    .4byte .L08095754 @ case 4
    .4byte .L0809576E @ case 5
    .4byte .L0809576E @ case 6
    .4byte .L0809576E @ case 7
    .4byte .L0809576E @ case 8
    .4byte .L0809576E @ case 9
    .4byte .L0809576E @ case 10
    .4byte .L0809576E @ case 11
    .4byte .L0809576E @ case 12
    .4byte .L0809576E @ case 13
    .4byte .L0809576E @ case 14
    .4byte .L0809576E @ case 15
    .4byte .L0809576E @ case 16
    .4byte .L0809576E @ case 17
    .4byte .L0809576E @ case 18
    .4byte .L0809576E @ case 19
    .4byte .L0809576E @ case 20
    .4byte .L0809576E @ case 21
    .4byte .L0809576E @ case 22
    .4byte .L0809576E @ case 23
    .4byte .L0809576E @ case 24
    .4byte .L0809576E @ case 25
    .4byte .L0809576E @ case 26
    .4byte .L0809576E @ case 27
    .4byte .L0809576E @ case 28
    .4byte .L0809576E @ case 29
    .4byte .L0809576E @ case 30
    .4byte .L0809576E @ case 31
    .4byte .L0809576E @ case 32
    .4byte .L0809576E @ case 33
    .4byte .L0809576E @ case 34
    .4byte .L0809576E @ case 35
    .4byte .L08095754 @ case 36
    .4byte .L0809576E @ case 37
    .4byte .L08095754 @ case 38
    .4byte .L0809576E @ case 39
    .4byte .L08095754 @ case 40
    .4byte .L0809576E @ case 41
    .4byte .L0809576E @ case 42
    .4byte .L0809576E @ case 43
    .4byte .L0809576E @ case 44
    .4byte .L0809576E @ case 45
    .4byte .L0809576E @ case 46
    .4byte .L0809576E @ case 47
    .4byte .L0809576E @ case 48
    .4byte .L0809576E @ case 49
    .4byte .L0809576E @ case 50
    .4byte .L08095754 @ case 51
.L08095754:
    ldr r0, .L08095774 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08095766
    ldr r0, .L08095778 @ =0x0000038A
    bl m4aSongNumStart
.L08095766:
    adds r0, r4, #0
    movs r1, #4
    bl Proc_Goto
.L0809576E:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08095774: .4byte gPlaySt
.L08095778: .4byte 0x0000038A
.L0809577C:
    .byte 0x10, 0xB5, 0x04, 0x1C
    .byte 0xF8, 0xF7, 0x74, 0xFE, 0x6F, 0xF7, 0x14, 0xFE, 0x00, 0x20, 0x6D, 0xF7, 0x6F, 0xF9, 0x70, 0xF7
    .byte 0x43, 0xFC, 0x7F, 0xF7, 0xC9, 0xFD, 0x00, 0x06, 0x00, 0x0E, 0x20, 0x64, 0x71, 0xF7, 0xCA, 0xF9
    .byte 0xEC, 0xF7, 0x38, 0xFC, 0x1E, 0x4B, 0x21, 0x20, 0x40, 0x42, 0x59, 0x78, 0x08, 0x40, 0x41, 0x21
    .byte 0x49, 0x42, 0x08, 0x40, 0x7F, 0x21, 0x08, 0x40, 0x58, 0x70, 0x1A, 0x1C, 0x34, 0x32, 0x20, 0x20
    .byte 0x11, 0x78, 0x01, 0x43, 0x11, 0x70, 0x19, 0x1C, 0x36, 0x31, 0x0A, 0x78, 0x10, 0x43, 0x08, 0x70
    .byte 0x06, 0x31, 0x3F, 0x20, 0x0A, 0x78, 0x10, 0x40, 0x08, 0x70, 0x18, 0x1C, 0x44, 0x30, 0x00, 0x21
    .byte 0x01, 0x70, 0x01, 0x30, 0x01, 0x70, 0x19, 0x1C, 0x46, 0x31, 0x08, 0x20, 0x08, 0x70, 0x14, 0xF0
    .byte 0x4B, 0xFA, 0x13, 0xF0, 0x93, 0xFD, 0x00, 0x20, 0x71, 0xF7, 0xAA, 0xFA, 0x00, 0x20, 0x13, 0xF0
    .byte 0x3B, 0xF9, 0xE0, 0x6A, 0x21, 0x6B, 0x00, 0x22, 0x97, 0xF7, 0xD0, 0xF9, 0x05, 0x49, 0x88, 0x20
    .byte 0x40, 0x00, 0x08, 0x80, 0x94, 0xF7, 0xCC, 0xFD, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
.L08095820: .4byte gDispIo
.L08095824: .4byte 0x0203A3D8
    func_end func_0809565C

    thumb_func_start func_08095828
func_08095828: @ 0x08095828
    push {r4, lr}
    adds r4, r0, #0
    bl GetGameLock
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    ldr r1, [r4, #0x40]
    cmp r1, r0
    bne .L08095840
    adds r0, r4, #0
    bl Proc_Break
.L08095840:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08095828

    thumb_func_start func_08095848
func_08095848: @ 0x08095848
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x2c]
    bl GetUnitItemCount
    adds r1, r0, #0
    cmp r1, #0
    bne .L08095862
    adds r0, r4, #0
    movs r1, #6
    bl Proc_Goto
    b .L08095872
.L08095862:
    ldr r0, [r4, #0x30]
    cmp r0, r1
    blt .L0809586C
    subs r0, #1
    str r0, [r4, #0x30]
.L0809586C:
    adds r0, r4, #0
    bl Proc_Break
.L08095872:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08095848

    thumb_func_start func_08095878
func_08095878: @ 0x08095878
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
    func_end func_08095878

    thumb_func_start func_08095894
func_08095894: @ 0x08095894
    push {lr}
    sub sp, #4
    movs r1, #0x80
    lsls r1, r1, #1
    movs r0, #0
    str r0, [sp]
    movs r2, #0
    movs r3, #0x10
    bl CallSomeSoundMaybe
    add sp, #4
    pop {r0}
    bx r0
    func_end func_08095894

    thumb_func_start func_080958B0
func_080958B0: @ 0x080958B0
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080958C4 @ =0x08CC4A2C
    bl Proc_StartBlocking
    str r4, [r0, #0x2c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080958C4: .4byte 0x08CC4A2C
    func_end func_080958B0
