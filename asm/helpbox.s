    .include "asm_prelude.inc"

    thumb_func_start func_080824D4
func_080824D4: @ 0x080824D4
    push {r4, r5, r6, r7, lr}
    adds r7, r1, #0
    ldr r5, [sp, #0x14]
    ldr r4, [sp, #0x18]
    asrs r1, r2, #3
    lsls r1, r1, #5
    adds r0, r0, r1
    asrs r1, r3, #3
    lsls r1, r1, #0xa
    adds r0, r0, r1
    movs r6, #7
    ands r3, r6
    lsls r3, r3, #2
    adds r0, r0, r3
    ands r2, r6
    lsls r2, r2, #2
    movs r1, #0xf
    lsls r1, r2
    ldr r3, [r0]
    ands r3, r1
    cmp r3, #0
    beq .L08082520
    asrs r1, r5, #3
    lsls r1, r1, #5
    adds r1, r7, r1
    asrs r0, r4, #3
    lsls r0, r0, #0xa
    adds r1, r1, r0
    ands r4, r6
    lsls r0, r4, #2
    adds r1, r1, r0
    lsrs r3, r2
    ands r5, r6
    lsls r0, r5, #2
    lsls r3, r0
    ldr r0, [r1]
    orrs r0, r3
    str r0, [r1]
.L08082520:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080824D4

    thumb_func_start LoadHelpBoxGfx
LoadHelpBoxGfx: @ 0x08082528
    push {r4, r5, r6, r7, lr}
    adds r7, r0, #0
    adds r5, r1, #0
    cmp r7, #0
    bne .L08082534
    ldr r7, .L080825A0 @ =0x06013000
.L08082534:
    cmp r5, #0
    bge .L0808253A
    movs r5, #5
.L0808253A:
    movs r4, #0xf
    adds r0, r4, #0
    ands r0, r5
    adds r5, r0, #0
    adds r5, #0x10
    ldr r0, .L080825A4 @ =0x083FD764
    adds r1, r7, #0
    bl Decompress
    ldr r0, .L080825A8 @ =0x08403A6C
    movs r2, #0x80
    lsls r2, r2, #4
    adds r1, r7, r2
    bl Decompress
    ldr r6, .L080825AC @ =0x0203E6A0
    adds r0, r6, #0
    adds r1, r7, #0
    adds r2, r5, #0
    bl InitSpriteTextFont
    adds r0, r6, #0
    adds r0, #0x18
    bl InitSpriteText
    adds r0, r6, #0
    adds r0, #0x20
    bl InitSpriteText
    adds r0, r6, #0
    adds r0, #0x28
    bl InitSpriteText
    movs r0, #0
    bl SetTextFont
    ldr r0, .L080825B0 @ =0x081946B4
    lsls r1, r5, #5
    movs r2, #0x20
    bl ApplyPaletteExt
    lsls r0, r7, #0x11
    lsrs r0, r0, #0x16
    ands r5, r4
    lsls r1, r5, #0xc
    adds r0, r0, r1
    strh r0, [r6, #0x30]
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080825A0: .4byte 0x06013000
.L080825A4: .4byte 0x083FD764
.L080825A8: .4byte 0x08403A6C
.L080825AC: .4byte 0x0203E6A0
.L080825B0: .4byte 0x081946B4
    func_end LoadHelpBoxGfx

    thumb_func_start func_080825B4
func_080825B4: @ 0x080825B4
    push {r4, r5, r6, r7, lr}
    adds r7, r0, #0
    adds r5, r1, #0
    cmp r7, #0
    bne .L080825C0
    ldr r7, .L08082628 @ =0x06013000
.L080825C0:
    cmp r5, #0
    bge .L080825C6
    movs r5, #5
.L080825C6:
    movs r4, #0xf
    adds r0, r4, #0
    ands r0, r5
    adds r5, r0, #0
    adds r5, #0x10
    ldr r0, .L0808262C @ =0x083FD764
    adds r1, r7, #0
    bl Decompress
    ldr r0, .L08082630 @ =0x08403A6C
    movs r2, #0x80
    lsls r2, r2, #4
    adds r1, r7, r2
    bl Decompress
    ldr r6, .L08082634 @ =0x0203E6A0
    adds r0, r6, #0
    adds r1, r7, #0
    adds r2, r5, #0
    bl InitSpriteTextFont
    adds r0, r6, #0
    adds r0, #0x18
    bl InitSpriteText
    adds r0, r6, #0
    adds r0, #0x20
    bl InitSpriteText
    adds r1, r6, #0
    adds r1, #0x2c
    movs r0, #0
    strb r0, [r1]
    bl SetTextFont
    ldr r0, .L08082638 @ =0x081946B4
    lsls r1, r5, #5
    movs r2, #0x20
    bl ApplyPaletteExt
    lsls r0, r7, #0x11
    lsrs r0, r0, #0x16
    ands r5, r4
    lsls r1, r5, #0xc
    adds r0, r0, r1
    strh r0, [r6, #0x30]
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08082628: .4byte 0x06013000
.L0808262C: .4byte 0x083FD764
.L08082630: .4byte 0x08403A6C
.L08082634: .4byte 0x0203E6A0
.L08082638: .4byte 0x081946B4
    func_end func_080825B4

    thumb_func_start PutSpriteTalkBox
PutSpriteTalkBox: @ 0x0808263C
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x1c
    mov sl, r0
    mov sb, r1
    adds r7, r2, #0
    mov r8, r3
    cmp r7, #0x1f
    bgt .L08082656
    movs r7, #0x20
.L08082656:
    cmp r7, #0xc0
    ble .L0808265C
    movs r7, #0xc0
.L0808265C:
    mov r0, r8
    cmp r0, #0xf
    bgt .L08082666
    movs r1, #0x10
    mov r8, r1
.L08082666:
    mov r3, r8
    cmp r3, #0x30
    ble .L08082670
    movs r0, #0x30
    mov r8, r0
.L08082670:
    adds r0, r7, #0
    adds r0, #0x1f
    cmp r0, #0
    bge .L0808267A
    adds r0, #0x1f
.L0808267A:
    asrs r0, r0, #5
    mov r1, r8
    adds r1, #0xf
    cmp r1, #0
    bge .L08082686
    adds r1, #0xf
.L08082686:
    asrs r1, r1, #4
    str r1, [sp, #4]
    subs r6, r0, #1
    str r6, [sp, #0x18]
    mov r1, sb
    subs r1, #8
    str r1, [sp, #0x14]
    mov r3, sb
    add r3, r8
    str r3, [sp, #0xc]
    mov r0, sl
    subs r0, #8
    str r0, [sp, #0x10]
    mov r1, sl
    adds r1, r1, r7
    str r1, [sp, #8]
    cmp r6, #0
    blt .L080826F2
.L080826AA:
    ldr r5, [sp, #4]
    subs r4, r6, #1
    cmp r5, #0
    blt .L080826EC
.L080826B2:
    adds r0, r6, #1
    lsls r1, r0, #5
    cmp r1, r7
    ble .L080826BC
    adds r1, r7, #0
.L080826BC:
    subs r1, #0x20
    adds r0, r5, #1
    lsls r0, r0, #4
    cmp r0, r8
    ble .L080826C8
    mov r0, r8
.L080826C8:
    subs r0, #0x10
    add r1, sl
    mov r3, sb
    adds r2, r3, r0
    ldr r3, .L080827F0 @ =0x0203E6A0
    lsls r0, r6, #2
    ldrh r3, [r3, #0x30]
    adds r0, r3, r0
    lsls r3, r5, #6
    adds r0, r0, r3
    str r0, [sp]
    movs r0, #0
    ldr r3, .L080827F4 @ =0x08B905F8
    bl PutSprite
    subs r5, #1
    cmp r5, #0
    bge .L080826B2
.L080826EC:
    adds r6, r4, #0
    cmp r6, #0
    bge .L080826AA
.L080826F2:
    ldr r6, [sp, #0x18]
    cmp r6, #0
    blt .L08082734
    ldr r5, .L080827F0 @ =0x0203E6A0
.L080826FA:
    adds r0, r6, #1
    lsls r1, r0, #5
    cmp r1, r7
    ble .L08082704
    adds r1, r7, #0
.L08082704:
    subs r1, #0x20
    mov r0, sl
    adds r4, r0, r1
    ldrh r0, [r5, #0x30]
    adds r0, #0x1b
    str r0, [sp]
    movs r0, #0
    adds r1, r4, #0
    ldr r2, [sp, #0x14]
    ldr r3, .L080827F8 @ =0x08B90608
    bl PutSprite
    ldrh r0, [r5, #0x30]
    adds r0, #0x1b
    str r0, [sp]
    movs r0, #0
    adds r1, r4, #0
    ldr r2, [sp, #0xc]
    ldr r3, .L080827FC @ =0x08B90618
    bl PutSprite
    subs r6, #1
    cmp r6, #0
    bge .L080826FA
.L08082734:
    ldr r5, [sp, #4]
    cmp r5, #0
    blt .L08082776
    ldr r6, .L080827F0 @ =0x0203E6A0
.L0808273C:
    adds r0, r5, #1
    lsls r0, r0, #4
    cmp r0, r8
    ble .L08082746
    mov r0, r8
.L08082746:
    subs r0, #0x10
    mov r1, sb
    adds r4, r1, r0
    ldrh r0, [r6, #0x30]
    adds r0, #0x1f
    str r0, [sp]
    movs r0, #0
    ldr r1, [sp, #0x10]
    adds r2, r4, #0
    ldr r3, .L08082800 @ =0x08B905D0
    bl PutSprite
    ldrh r0, [r6, #0x30]
    adds r0, #0x1f
    str r0, [sp]
    movs r0, #0
    ldr r1, [sp, #8]
    adds r2, r4, #0
    ldr r3, .L08082804 @ =0x08B90620
    bl PutSprite
    subs r5, #1
    cmp r5, #0
    bge .L0808273C
.L08082776:
    ldr r3, .L08082808 @ =0x08B905B0
    ldr r4, .L080827F0 @ =0x0203E6A0
    ldrh r0, [r4, #0x30]
    adds r0, #0x3e
    str r0, [sp]
    movs r0, #0
    ldr r1, [sp, #0x10]
    ldr r2, [sp, #0x14]
    bl PutSprite
    ldr r3, .L0808280C @ =0x08B90628
    ldrh r0, [r4, #0x30]
    adds r0, #0x3e
    str r0, [sp]
    movs r0, #0
    ldr r1, [sp, #8]
    ldr r2, [sp, #0x14]
    bl PutSprite
    ldr r3, .L08082810 @ =0x08B90630
    ldrh r0, [r4, #0x30]
    adds r0, #0x3e
    str r0, [sp]
    movs r0, #0
    ldr r1, [sp, #0x10]
    ldr r2, [sp, #0xc]
    bl PutSprite
    ldr r3, .L08082814 @ =0x08B90638
    ldrh r0, [r4, #0x30]
    adds r0, #0x3e
    str r0, [sp]
    movs r0, #0
    ldr r1, [sp, #8]
    ldr r2, [sp, #0xc]
    bl PutSprite
    ldr r0, [sp, #0x3c]
    cmp r0, #0
    bne .L080827DE
    mov r2, sb
    subs r2, #0xb
    ldr r3, .L080827F4 @ =0x08B905F8
    ldr r0, .L08082818 @ =0x000003FF
    ldrh r4, [r4, #0x30]
    ands r0, r4
    adds r0, #0x5c
    str r0, [sp]
    movs r0, #0
    mov r1, sl
    bl PutSprite
.L080827DE:
    add sp, #0x1c
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080827F0: .4byte 0x0203E6A0
.L080827F4: .4byte 0x08B905F8
.L080827F8: .4byte 0x08B90608
.L080827FC: .4byte 0x08B90618
.L08082800: .4byte 0x08B905D0
.L08082804: .4byte 0x08B90620
.L08082808: .4byte 0x08B905B0
.L0808280C: .4byte 0x08B90628
.L08082810: .4byte 0x08B90630
.L08082814: .4byte 0x08B90638
.L08082818: .4byte 0x000003FF
    func_end PutSpriteTalkBox

    thumb_func_start func_0808281C
func_0808281C: @ 0x0808281C
    push {r4, lr}
    ldr r4, .L08082898 @ =0x0203E6B8
    bl GetItemType
    bl GetItemKindString
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0
    movs r2, #8
    bl Text_InsertDrawString
    ldr r0, .L0808289C @ =0x0000110C
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x30
    movs r2, #8
    bl Text_InsertDrawString
    ldr r0, .L080828A0 @ =0x0000110E
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x6c
    movs r2, #8
    bl Text_InsertDrawString
    adds r4, #8
    ldr r0, .L080828A4 @ =0x0000110F
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0
    movs r2, #8
    bl Text_InsertDrawString
    ldr r0, .L080828A8 @ =0x00001104
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x30
    movs r2, #8
    bl Text_InsertDrawString
    ldr r0, .L080828AC @ =0x0000110D
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x6c
    movs r2, #8
    bl Text_InsertDrawString
    movs r0, #2
    pop {r4}
    pop {r1}
    bx r1
    .align 2, 0
.L08082898: .4byte 0x0203E6B8
.L0808289C: .4byte 0x0000110C
.L080828A0: .4byte 0x0000110E
.L080828A4: .4byte 0x0000110F
.L080828A8: .4byte 0x00001104
.L080828AC: .4byte 0x0000110D
    func_end func_0808281C

    thumb_func_start func_080828B0
func_080828B0: @ 0x080828B0
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, .L08082928 @ =0x0203E6B8
    bl GetWeaponLevelStringFromExp
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x20
    movs r2, #7
    bl Text_InsertDrawString
    adds r0, r5, #0
    bl GetItemDisplayRangeString
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x44
    movs r2, #7
    bl Text_InsertDrawString
    adds r0, r5, #0
    bl GetItemWeight
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x8c
    movs r2, #7
    bl Text_InsertDrawNumberOrBlank
    adds r4, #8
    adds r0, r5, #0
    bl GetItemMight
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x20
    movs r2, #7
    bl Text_InsertDrawNumberOrBlank
    adds r0, r5, #0
    bl GetItemHit
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x50
    movs r2, #7
    bl Text_InsertDrawNumberOrBlank
    adds r0, r5, #0
    bl GetItemCrit
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x8c
    movs r2, #7
    bl Text_InsertDrawNumberOrBlank
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08082928: .4byte 0x0203E6B8
    func_end func_080828B0

    thumb_func_start func_0808292C
func_0808292C: @ 0x0808292C
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, .L08082984 @ =0x0203E6B8
    ldr r0, .L08082988 @ =0x00001115
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0
    movs r2, #8
    bl Text_InsertDrawString
    adds r0, r5, #0
    bl GetWeaponLevelStringFromExp
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x20
    movs r2, #7
    bl Text_InsertDrawString
    ldr r0, .L0808298C @ =0x0000110C
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x30
    movs r2, #8
    bl Text_InsertDrawString
    adds r0, r5, #0
    bl GetItemDisplayRangeString
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x44
    movs r2, #7
    bl Text_InsertDrawString
    movs r0, #1
    pop {r4, r5}
    pop {r1}
    bx r1
    .align 2, 0
.L08082984: .4byte 0x0203E6B8
.L08082988: .4byte 0x00001115
.L0808298C: .4byte 0x0000110C
    func_end func_0808292C

    thumb_func_start func_08082990
func_08082990: @ 0x08082990
    push {r4, lr}
    ldr r1, .L080829DC @ =gPlaySt
    adds r1, #0x2b
    movs r0, #1
    ldrb r1, [r1]
    ands r0, r1
    cmp r0, #0
    beq .L080829EC
    ldr r4, .L080829E0 @ =0x0203E6B8
    movs r0, #0x88
    lsls r0, r0, #5
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0
    movs r2, #8
    bl Text_InsertDrawString
    ldr r0, .L080829E4 @ =0x000012AF
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x38
    movs r2, #8
    bl Text_InsertDrawString
    ldr r0, .L080829E8 @ =0x000010F2
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x70
    movs r2, #8
    bl Text_InsertDrawString
    b .L08082A00
    .align 2, 0
.L080829DC: .4byte gPlaySt
.L080829E0: .4byte 0x0203E6B8
.L080829E4: .4byte 0x000012AF
.L080829E8: .4byte 0x000010F2
.L080829EC:
    ldr r4, .L08082A08 @ =0x0203E6B8
    ldr r0, .L08082A0C @ =0x00001290
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x10
    movs r2, #7
    bl Text_InsertDrawString
.L08082A00:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08082A08: .4byte 0x0203E6B8
.L08082A0C: .4byte 0x00001290
    func_end func_08082990

    thumb_func_start func_08082A10
func_08082A10: @ 0x08082A10
    push {r4, r5, r6, r7, lr}
    ldr r7, .L08082A6C @ =gPlaySt
    adds r5, r7, #0
    adds r5, #0x2b
    movs r0, #1
    ldrb r1, [r5]
    ands r0, r1
    cmp r0, #0
    beq .L08082AC8
    bl GetTacticianName
    adds r6, r0, #0
    ldrb r0, [r6]
    cmp r0, #0
    bne .L08082A7C
    ldr r4, .L08082A70 @ =0x0203E6B8
    ldr r5, .L08082A74 @ =0x0000127C
    adds r0, r5, #0
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x14
    movs r2, #7
    bl Text_InsertDrawString
    adds r0, r5, #0
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x50
    movs r2, #7
    bl Text_InsertDrawString
    ldr r0, .L08082A78 @ =0x0000127E
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x8c
    movs r2, #7
    bl Text_InsertDrawString
    b .L08082AC8
    .align 2, 0
.L08082A6C: .4byte gPlaySt
.L08082A70: .4byte 0x0203E6B8
.L08082A74: .4byte 0x0000127C
.L08082A78: .4byte 0x0000127E
.L08082A7C:
    ldr r4, .L08082AD0 @ =0x0203E6B8
    ldr r1, .L08082AD4 @ =0x081C3AC0
    ldrb r5, [r5]
    lsrs r0, r5, #4
    lsls r0, r0, #2
    adds r0, r0, r1
    ldr r0, [r0]
    bl TactGetMsg_Affin
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x10
    movs r2, #7
    bl Text_InsertDrawString
    adds r0, r7, #0
    adds r0, #0x2c
    ldrb r0, [r0]
    lsls r0, r0, #0x1f
    lsrs r0, r0, #0x1f
    bl TactGetMsg_Gender
    bl DecodeMsg
    adds r3, r0, #0
    adds r0, r4, #0
    movs r1, #0x4c
    movs r2, #7
    bl Text_InsertDrawString
    adds r0, r4, #0
    movs r1, #0x8a
    movs r2, #7
    adds r3, r6, #0
    bl Text_InsertDrawString
.L08082AC8:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08082AD0: .4byte 0x0203E6B8
.L08082AD4: .4byte 0x081C3AC0
    func_end func_08082A10

    thumb_func_start func_08082AD8
func_08082AD8: @ 0x08082AD8
    push {r4, r5, r6, r7, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x5e
    ldrh r0, [r1]
    subs r0, #1
    strh r0, [r1]
    lsls r0, r0, #0x10
    cmp r0, #0
    bgt .L08082B66
    adds r0, r4, #0
    adds r0, #0x60
    ldrh r0, [r0]
    strh r0, [r1]
    ldr r0, [r4, #0x30]
    bl SetTextFont
    movs r6, #0
    adds r0, r4, #0
    adds r0, #0x62
    movs r2, #0
    ldrsh r1, [r0, r2]
    adds r7, r0, #0
    cmp r6, r1
    bge .L08082B60
    adds r5, r4, #0
    adds r5, #0x5c
.L08082B0E:
    ldr r0, [r4, #0x2c]
    ldrb r2, [r0]
    adds r3, r0, #0
    cmp r2, #1
    beq .L08082B30
    cmp r2, #1
    bgt .L08082B22
    cmp r2, #0
    beq .L08082B28
    b .L08082B40
.L08082B22:
    cmp r2, #4
    beq .L08082B3C
    b .L08082B40
.L08082B28:
    adds r0, r4, #0
    bl Proc_Break
    b .L08082B60
.L08082B30:
    adds r0, r3, #1
    str r0, [r4, #0x2c]
    ldrh r0, [r5]
    adds r0, #1
    strh r0, [r5]
    b .L08082B56
.L08082B3C:
    adds r0, r3, #1
    b .L08082B54
.L08082B40:
    movs r0, #0
    ldrsh r1, [r5, r0]
    lsls r1, r1, #2
    adds r0, r4, #0
    adds r0, #0x34
    adds r0, r0, r1
    ldr r0, [r0]
    adds r1, r3, #0
    bl Text_DrawCharacter
.L08082B54:
    str r0, [r4, #0x2c]
.L08082B56:
    adds r6, #1
    movs r1, #0
    ldrsh r0, [r7, r1]
    cmp r6, r0
    blt .L08082B0E
.L08082B60:
    movs r0, #0
    bl SetTextFont
.L08082B66:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08082AD8

    thumb_func_start func_08082B6C
func_08082B6C: @ 0x08082B6C
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    ldr r0, [r4, #0x30]
    bl SetTextFont
    movs r6, #0
.L08082B78:
    lsls r1, r6, #2
    adds r0, r4, #0
    adds r0, #0x34
    adds r0, r0, r1
    ldr r5, [r0]
    ldrb r1, [r5, #4]
    lsls r0, r1, #3
    ldr r1, [r4, #0x2c]
    bl GetStringTextCenteredPos
    adds r1, r0, #0
    adds r0, r5, #0
    bl Text_SetCursor
.L08082B94:
    ldr r0, [r4, #0x2c]
    ldrb r1, [r0]
    cmp r1, #1
    beq .L08082BB4
    cmp r1, #1
    bgt .L08082BA6
    cmp r1, #0
    beq .L08082BCC
    b .L08082BC0
.L08082BA6:
    cmp r1, #5
    bgt .L08082BC0
    cmp r1, #4
    blt .L08082BC0
    adds r0, #1
    str r0, [r4, #0x2c]
    b .L08082B94
.L08082BB4:
    adds r0, #1
    str r0, [r4, #0x2c]
    adds r6, #1
    cmp r6, #5
    ble .L08082B78
    b .L08082BCC
.L08082BC0:
    ldr r1, [r4, #0x2c]
    adds r0, r5, #0
    bl Text_DrawCharacter
    str r0, [r4, #0x2c]
    b .L08082B94
.L08082BCC:
    ldr r0, [r4, #0x30]
    bl SetTextFont
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_08082B6C

    thumb_func_start func_08082BD8
func_08082BD8: @ 0x08082BD8
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, [r5, #0x58]
    ldr r0, .L08082C00 @ =0x0203E6A0
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    adds r0, r4, #0
    bl GetHelpBoxItemInfoKind
    adds r1, r0, #0
    cmp r1, #1
    beq .L08082C16
    cmp r1, #1
    bgt .L08082C04
    cmp r1, #0
    beq .L08082C0E
    b .L08082C38
    .align 2, 0
.L08082C00: .4byte 0x0203E6A0
.L08082C04:
    cmp r1, #2
    beq .L08082C24
    cmp r1, #3
    beq .L08082C2C
    b .L08082C38
.L08082C0E:
    adds r0, r5, #0
    adds r0, #0x64
    strh r1, [r0]
    b .L08082C38
.L08082C16:
    adds r0, r4, #0
    bl func_0808281C
    adds r1, r5, #0
    adds r1, #0x64
    movs r0, #2
    b .L08082C36
.L08082C24:
    adds r0, r4, #0
    bl func_0808292C
    b .L08082C30
.L08082C2C:
    bl func_08082990
.L08082C30:
    adds r1, r5, #0
    adds r1, #0x64
    movs r0, #1
.L08082C36:
    strh r0, [r1]
.L08082C38:
    movs r0, #0
    bl SetTextFont
    adds r0, r5, #0
    bl Proc_Break
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08082BD8

    thumb_func_start func_08082C4C
func_08082C4C: @ 0x08082C4C
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, [r5, #0x58]
    ldr r0, .L08082C68 @ =0x0203E6A0
    bl SetTextFont
    adds r0, r4, #0
    bl GetHelpBoxItemInfoKind
    cmp r0, #1
    beq .L08082C6C
    cmp r0, #3
    beq .L08082C74
    b .L08082C78
    .align 2, 0
.L08082C68: .4byte 0x0203E6A0
.L08082C6C:
    adds r0, r4, #0
    bl func_080828B0
    b .L08082C78
.L08082C74:
    bl func_08082A10
.L08082C78:
    movs r0, #0
    bl SetTextFont
    adds r0, r5, #0
    bl Proc_Break
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08082C4C

    thumb_func_start func_08082C8C
func_08082C8C: @ 0x08082C8C
    push {r4, r5, r6, lr}
    mov r6, sl
    mov r5, sb
    mov r4, r8
    push {r4, r5, r6}
    mov sl, r0
    ldr r5, .L08082D34 @ =0x0203E6A0
    adds r0, r5, #0
    bl SetTextFont
    movs r0, #1
    bl SetTextFontGlyphs
    movs r0, #0x18
    adds r0, r0, r5
    mov sb, r0
    movs r1, #6
    bl Text_SetColor
    movs r1, #0x20
    adds r1, r1, r5
    mov r8, r1
    mov r0, r8
    movs r1, #6
    bl Text_SetColor
    adds r6, r5, #0
    adds r6, #0x28
    adds r0, r6, #0
    movs r1, #6
    bl Text_SetColor
    movs r0, #0
    bl SetTextFont
    ldr r4, .L08082D38 @ =0x08CC2994
    adds r0, r4, #0
    bl Proc_EndEach
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Start
    adds r4, r0, #0
    str r5, [r4, #0x30]
    mov r0, sb
    str r0, [r4, #0x34]
    mov r1, r8
    str r1, [r4, #0x38]
    str r6, [r4, #0x3c]
    mov r0, sl
    adds r0, #0x64
    ldrh r1, [r0]
    adds r0, r4, #0
    adds r0, #0x5c
    movs r5, #0
    strh r1, [r0]
    mov r1, sl
    ldr r0, [r1, #0x5c]
    bl DecodeMsg
    bl MsgExpand
    str r0, [r4, #0x2c]
    adds r1, r4, #0
    adds r1, #0x62
    movs r3, #1
    strh r3, [r1]
    adds r0, r4, #0
    adds r0, #0x5e
    strh r5, [r0]
    ldr r0, .L08082D3C @ =gPlaySt
    adds r0, #0x40
    ldrb r0, [r0]
    lsls r0, r0, #0x19
    lsrs r2, r0, #0x1e
    cmp r2, #1
    beq .L08082D52
    cmp r2, #1
    bgt .L08082D40
    cmp r2, #0
    beq .L08082D4A
    b .L08082D6E
    .align 2, 0
.L08082D34: .4byte 0x0203E6A0
.L08082D38: .4byte 0x08CC2994
.L08082D3C: .4byte gPlaySt
.L08082D40:
    cmp r2, #2
    beq .L08082D5A
    cmp r2, #3
    beq .L08082D64
    b .L08082D6E
.L08082D4A:
    adds r1, r4, #0
    adds r1, #0x60
    movs r0, #2
    b .L08082D6C
.L08082D52:
    adds r0, r4, #0
    adds r0, #0x60
    strh r2, [r0]
    b .L08082D6E
.L08082D5A:
    adds r0, r4, #0
    adds r0, #0x60
    strh r3, [r0]
    strh r2, [r1]
    b .L08082D6E
.L08082D64:
    adds r0, r4, #0
    adds r0, #0x60
    strh r5, [r0]
    movs r0, #0x7f
.L08082D6C:
    strh r0, [r1]
.L08082D6E:
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_08082C8C

    thumb_func_start StartHelpBoxTextInit
StartHelpBoxTextInit: @ 0x08082D7C
    push {r4, r5, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    ldr r0, .L08082D94 @ =0x08CC29BC
    movs r1, #3
    bl Proc_Start
    str r4, [r0, #0x58]
    str r5, [r0, #0x5c]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08082D94: .4byte 0x08CC29BC
    func_end StartHelpBoxTextInit

    thumb_func_start ClearHelpBoxText
ClearHelpBoxText: @ 0x08082D98
    push {r4, lr}
    ldr r4, .L08082DD4 @ =0x0203E6A0
    adds r0, r4, #0
    bl SetTextFont
    adds r0, r4, #0
    adds r0, #0x18
    bl SpriteText_DrawBackground
    adds r0, r4, #0
    adds r0, #0x20
    bl SpriteText_DrawBackground
    adds r4, #0x28
    adds r0, r4, #0
    bl SpriteText_DrawBackground
    ldr r0, .L08082DD8 @ =0x08CC2994
    bl Proc_EndEach
    ldr r0, .L08082DDC @ =0x08CC29BC
    bl Proc_EndEach
    movs r0, #0
    bl SetTextFont
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08082DD4: .4byte 0x0203E6A0
.L08082DD8: .4byte 0x08CC2994
.L08082DDC: .4byte 0x08CC29BC
    func_end ClearHelpBoxText

    thumb_func_start func_08082DE0
func_08082DE0: @ 0x08082DE0
    push {r4, r5, lr}
    adds r4, r0, #0
    movs r1, #5
    bl UpdateHelpBoxDisplay
    adds r2, r4, #0
    adds r2, #0x48
    adds r4, #0x4a
    ldrh r3, [r2]
    movs r0, #0
    ldrsh r1, [r2, r0]
    movs r5, #0
    ldrsh r0, [r4, r5]
    cmp r1, r0
    bge .L08082E02
    adds r0, r3, #1
    strh r0, [r2]
.L08082E02:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08082DE0

    thumb_func_start func_08082E08
func_08082E08: @ 0x08082E08
    push {r4, r5, lr}
    adds r4, r0, #0
    bl func_080830C8
    ldr r0, [r4, #0x2c]
    ldrb r1, [r0, #0x10]
    ldrb r2, [r0, #0x11]
    adds r0, r4, #0
    bl func_080830C0
    adds r5, r4, #0
    adds r5, #0x4a
    movs r1, #0
    ldrsh r0, [r5, r1]
    movs r1, #3
    bl __divsi3
    strh r0, [r5]
    adds r4, #0x48
    strh r0, [r4]
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08082E08

    thumb_func_start func_08082E38
func_08082E38: @ 0x08082E38
    push {r4, lr}
    adds r4, r0, #0
    movs r1, #0
    bl UpdateHelpBoxDisplay
    adds r1, r4, #0
    adds r1, #0x48
    ldrh r0, [r1]
    subs r0, #1
    strh r0, [r1]
    lsls r0, r0, #0x10
    cmp r0, #0
    bge .L08082E58
    adds r0, r4, #0
    bl Proc_Break
.L08082E58:
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08082E38

    thumb_func_start func_08082E60
func_08082E60: @ 0x08082E60
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08082E7C @ =0x0203E6D4
    movs r3, #0
    strb r4, [r0, #0x10]
    strb r1, [r0, #0x11]
    strh r2, [r0, #0x12]
    str r3, [r0, #0x14]
    str r3, [r0, #0x18]
    bl func_08082FD8
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08082E7C: .4byte 0x0203E6D4
    func_end func_08082E60

    thumb_func_start func_08082E80
func_08082E80: @ 0x08082E80
    push {r4, r5, r6, lr}
    sub sp, #8
    adds r6, r0, #0
    ldr r4, .L08082EC4 @ =0x08CC29E4
    adds r0, r4, #0
    bl Proc_Find
    adds r5, r0, #0
    cmp r5, #0
    bne .L08082ECC
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Start
    adds r5, r0, #0
    ldr r0, .L08082EC8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08082EB2
    movs r0, #0xe4
    lsls r0, r0, #2
    bl m4aSongNumStart
.L08082EB2:
    ldrb r1, [r6, #0x10]
    ldrb r2, [r6, #0x11]
    adds r0, r5, #0
    bl func_080830C0
    adds r0, r5, #0
    bl func_080830C8
    b .L08082EE8
    .align 2, 0
.L08082EC4: .4byte 0x08CC29E4
.L08082EC8: .4byte gPlaySt
.L08082ECC:
    ldrh r0, [r5, #0x30]
    strh r0, [r5, #0x38]
    ldrh r0, [r5, #0x32]
    strh r0, [r5, #0x3a]
    adds r0, r5, #0
    adds r0, #0x44
    ldrh r1, [r0]
    subs r0, #4
    strh r1, [r0]
    adds r0, #6
    ldrh r0, [r0]
    adds r1, r5, #0
    adds r1, #0x42
    strh r0, [r1]
.L08082EE8:
    str r6, [r5, #0x2c]
    adds r1, r5, #0
    adds r1, #0x48
    movs r0, #0
    strh r0, [r1]
    adds r1, #2
    movs r0, #0xc
    strh r0, [r1]
    ldrh r0, [r6, #0x12]
    adds r4, r5, #0
    adds r4, #0x4c
    strh r0, [r4]
    movs r0, #1
    bl SetTextFontGlyphs
    ldrh r0, [r4]
    bl DecodeMsg
    add r2, sp, #4
    mov r1, sp
    bl GetStringTextBox
    movs r0, #0
    bl SetTextFontGlyphs
    ldr r1, [sp]
    ldr r2, [sp, #4]
    adds r0, r5, #0
    bl func_08083008
    ldrb r1, [r6, #0x10]
    ldrb r2, [r6, #0x11]
    adds r0, r5, #0
    bl func_08083048
    bl ClearHelpBoxText
    adds r0, r5, #0
    adds r0, #0x4e
    ldrh r0, [r0]
    ldrh r1, [r4]
    bl StartHelpBoxTextInit
    ldr r0, .L08082F4C @ =0x0203E6F0
    str r6, [r0]
    add sp, #8
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08082F4C: .4byte 0x0203E6F0
    func_end func_08082E80

    thumb_func_start func_08082F50
func_08082F50: @ 0x08082F50
    push {lr}
    ldr r0, .L08082F74 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08082F64
    ldr r0, .L08082F78 @ =0x00000391
    bl m4aSongNumStart
.L08082F64:
    bl ClearHelpBoxText
    ldr r0, .L08082F7C @ =0x08CC29E4
    bl Proc_BreakEach
    pop {r0}
    bx r0
    .align 2, 0
.L08082F74: .4byte gPlaySt
.L08082F78: .4byte 0x00000391
.L08082F7C: .4byte 0x08CC29E4
    func_end func_08082F50

    thumb_func_start func_08082F80
func_08082F80: @ 0x08082F80
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x50
    movs r1, #0
    strh r1, [r0]
    ldr r0, [r4, #0x2c]
    ldr r1, [r0, #0x14]
    cmp r1, #0
    beq .L08082F98
    adds r0, r4, #0
    bl _call_via_r1
.L08082F98:
    ldr r0, [r4, #0x2c]
    bl func_08082E80
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08082F80

    thumb_func_start func_08082FA4
func_08082FA4: @ 0x08082FA4
    push {lr}
    adds r2, r0, #0
    ldr r0, .L08082FC0 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08082FBC
    adds r0, r2, #0
    bl Proc_Break
.L08082FBC:
    pop {r0}
    bx r0
    .align 2, 0
.L08082FC0: .4byte gpKeySt
    func_end func_08082FA4

    thumb_func_start func_08082FC4
func_08082FC4: @ 0x08082FC4
    push {r4, lr}
    adds r4, r0, #0
    bl func_08082F50
    adds r0, r4, #0
    bl Proc_End
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08082FC4

    thumb_func_start func_08082FD8
func_08082FD8: @ 0x08082FD8
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08082FEC @ =0x08CC2A04
    movs r1, #3
    bl Proc_Start
    str r4, [r0, #0x2c]
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08082FEC: .4byte 0x08CC2A04
    func_end func_08082FD8

    thumb_func_start func_08082FF0
func_08082FF0: @ 0x08082FF0
    push {lr}
    ldr r0, .L08083004 @ =0x08CC2A04
    bl Proc_Find
    cmp r0, #0
    beq .L08082FFE
    movs r0, #1
.L08082FFE:
    pop {r1}
    bx r1
    .align 2, 0
.L08083004: .4byte 0x08CC2A04
    func_end func_08082FF0

    thumb_func_start func_08083008
func_08083008: @ 0x08083008
    push {r4, r5, r6, lr}
    adds r6, r0, #0
    adds r4, r1, #0
    adds r5, r2, #0
    adds r4, #0x1f
    movs r0, #0xe0
    ands r4, r0
    adds r0, r6, #0
    adds r0, #0x4e
    ldrh r0, [r0]
    bl func_080830D8
    cmp r0, #1
    beq .L0808302A
    cmp r0, #2
    beq .L08083030
    b .L08083038
.L0808302A:
    movs r4, #0xa0
    adds r5, #0x20
    b .L08083038
.L08083030:
    cmp r4, #0x5f
    bgt .L08083036
    movs r4, #0x60
.L08083036:
    adds r5, #0x10
.L08083038:
    adds r0, r6, #0
    adds r0, #0x44
    strh r4, [r0]
    adds r0, #2
    strh r5, [r0]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_08083008

    thumb_func_start func_08083048
func_08083048: @ 0x08083048
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r5, r0, #0
    adds r4, r1, #0
    mov r8, r2
    adds r0, #0x44
    movs r1, #0
    ldrsh r0, [r0, r1]
    adds r6, r0, #0
    adds r6, #0x10
    adds r0, r5, #0
    adds r0, #0x46
    movs r1, #0
    ldrsh r0, [r0, r1]
    adds r7, r0, #0
    adds r7, #0x10
    adds r0, r6, #0
    movs r1, #6
    bl __divsi3
    adds r0, #0x10
    subs r4, r4, r0
    strh r4, [r5, #0x3c]
    lsls r4, r4, #0x10
    cmp r4, #0
    bge .L08083082
    movs r0, #0
    strh r0, [r5, #0x3c]
.L08083082:
    movs r1, #0x3c
    ldrsh r0, [r5, r1]
    adds r0, r0, r6
    cmp r0, #0xf0
    ble .L08083092
    movs r0, #0xf0
    subs r0, r0, r6
    strh r0, [r5, #0x3c]
.L08083092:
    mov r0, r8
    adds r0, #0x10
    strh r0, [r5, #0x3e]
    movs r1, #0x3e
    ldrsh r0, [r5, r1]
    adds r0, r0, r7
    cmp r0, #0xa0
    ble .L080830A8
    mov r1, r8
    subs r0, r1, r7
    strh r0, [r5, #0x3e]
.L080830A8:
    ldrh r0, [r5, #0x3c]
    adds r0, #8
    strh r0, [r5, #0x3c]
    ldrh r0, [r5, #0x3e]
    adds r0, #8
    strh r0, [r5, #0x3e]
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_08083048

    thumb_func_start func_080830C0
func_080830C0: @ 0x080830C0
    strh r1, [r0, #0x38]
    strh r2, [r0, #0x3a]
    bx lr
    func_end func_080830C0

    thumb_func_start func_080830C8
func_080830C8: @ 0x080830C8
    adds r2, r0, #0
    adds r2, #0x40
    movs r1, #0x20
    strh r1, [r2]
    adds r0, #0x42
    movs r1, #0x10
    strh r1, [r0]
    bx lr
    func_end func_080830C8

    thumb_func_start func_080830D8
func_080830D8: @ 0x080830D8
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080830E8 @ =0x0000FFFF
    cmp r4, r0
    bne .L080830EC
    movs r0, #3
    b .L08083122
    .align 2, 0
.L080830E8: .4byte 0x0000FFFF
.L080830EC:
    adds r0, r4, #0
    bl GetItemAttributes
    movs r1, #0x80
    lsls r1, r1, #3
    ands r1, r0
    cmp r1, #0
    bne .L0808311C
    adds r0, r4, #0
    bl GetItemAttributes
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L0808310E
    movs r0, #1
    b .L08083122
.L0808310E:
    adds r0, r4, #0
    bl GetItemAttributes
    movs r1, #4
    ands r1, r0
    cmp r1, #0
    bne .L08083120
.L0808311C:
    movs r0, #0
    b .L08083122
.L08083120:
    movs r0, #2
.L08083122:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_080830D8

    thumb_func_start func_08083128
func_08083128: @ 0x08083128
    push {lr}
    adds r2, r0, #0
    ldr r0, .L08083144 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #1
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08083140
    adds r0, r2, #0
    bl Proc_Break
.L08083140:
    pop {r0}
    bx r0
    .align 2, 0
.L08083144: .4byte gpKeySt
    func_end func_08083128

    thumb_func_start func_08083148
func_08083148: @ 0x08083148
    push {r4, r5, r6, lr}
    adds r5, r0, #0
    adds r6, r1, #0
    movs r1, #1
    rsbs r1, r1, #0
    movs r0, #0
    bl LoadHelpBoxGfx
    bl GetUiHandPrevX
    adds r4, r0, #0
    bl GetUiHandPrevY
    adds r1, r0, #0
    adds r0, r4, #0
    adds r2, r5, #0
    bl func_08082E60
    ldr r0, .L0808317C @ =0x08CC2A34
    adds r1, r6, #0
    bl Proc_StartBlocking
    movs r0, #1
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L0808317C: .4byte 0x08CC2A34
    func_end func_08083148

    thumb_func_start BoxTalkActive
BoxTalkActive: @ 0x08083180
    push {lr}
    ldr r0, .L08083190 @ =0x08CC2A4C
    bl Proc_Find
    cmp r0, #0
    bne .L08083194
    movs r0, #0
    b .L08083196
    .align 2, 0
.L08083190: .4byte 0x08CC2A4C
.L08083194:
    movs r0, #1
.L08083196:
    pop {r1}
    bx r1
    func_end BoxTalkActive

    thumb_func_start SetDialogueBoxConfig
SetDialogueBoxConfig: @ 0x0808319C
    ldr r1, .L080831A4 @ =0x0203E6F4
    adds r1, #0x42
    strh r0, [r1]
    bx lr
    .align 2, 0
.L080831A4: .4byte 0x0203E6F4
    func_end SetDialogueBoxConfig

    thumb_func_start GetBoxTalkFlags
GetBoxTalkFlags: @ 0x080831A8
    ldr r0, .L080831B0 @ =0x0203E6F4
    adds r0, #0x42
    ldrh r0, [r0]
    bx lr
    .align 2, 0
.L080831B0: .4byte 0x0203E6F4
    func_end GetBoxTalkFlags

    thumb_func_start func_080831B4
func_080831B4: @ 0x080831B4
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    sub sp, #4
    mov sb, r0
    ldr r3, .L08083214 @ =0x0203E6F4
    adds r2, r3, #0
    adds r2, #0x40
    ldr r0, .L08083218 @ =0x000003FF
    ldrh r2, [r2]
    ands r0, r2
    ldrh r3, [r3, #0x18]
    adds r0, r3, r0
    lsls r0, r0, #5
    ldr r2, .L0808321C @ =0x06010000
    adds r5, r0, r2
    movs r7, #0
    lsls r0, r1, #1
    cmp r7, r0
    bge .L08083246
    adds r3, r0, #0
.L080831E0:
    adds r4, r5, #0
    movs r2, #0
    adds r0, r7, #1
    mov r8, r0
    cmp r2, sb
    bge .L0808323A
.L080831EC:
    adds r6, r2, #1
    movs r1, #6
.L080831F0:
    ldr r0, [r4, #4]
    stm r4!, {r0}
    subs r1, #1
    cmp r1, #0
    bge .L080831F0
    subs r0, r3, #1
    cmp r7, r0
    bne .L08083228
    str r3, [sp]
    bl GetBoxTalkFlags
    movs r1, #1
    ands r1, r0
    ldr r3, [sp]
    cmp r1, #0
    bne .L08083224
    ldr r0, .L08083220 @ =0x44444444
    b .L08083232
    .align 2, 0
.L08083214: .4byte 0x0203E6F4
.L08083218: .4byte 0x000003FF
.L0808321C: .4byte 0x06010000
.L08083220: .4byte 0x44444444
.L08083224:
    movs r0, #0
    b .L08083232
.L08083228:
    adds r0, r2, #0
    adds r0, #0x20
    lsls r0, r0, #5
    adds r0, r0, r5
    ldr r0, [r0]
.L08083232:
    stm r4!, {r0}
    adds r2, r6, #0
    cmp r2, sb
    blt .L080831EC
.L0808323A:
    movs r2, #0x80
    lsls r2, r2, #3
    adds r5, r5, r2
    mov r7, r8
    cmp r7, r3
    blt .L080831E0
.L08083246:
    add sp, #4
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080831B4

    thumb_func_start func_08083254
func_08083254: @ 0x08083254
    push {r4, r5, r6, r7, lr}
    adds r6, r0, #0
    adds r5, r1, #0
    cmp r6, #0
    bne .L08083260
    ldr r6, .L08083284 @ =0x06013000
.L08083260:
    cmp r5, #0
    bge .L08083266
    movs r5, #5
.L08083266:
    movs r0, #0xf
    ands r0, r5
    adds r5, r0, #0
    adds r5, #0x10
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L0808328C
    ldr r0, .L08083288 @ =0x083FD884
    adds r1, r6, #0
    bl Decompress
    b .L08083294
    .align 2, 0
.L08083284: .4byte 0x06013000
.L08083288: .4byte 0x083FD884
.L0808328C:
    ldr r0, .L08083308 @ =0x083FD764
    adds r1, r6, #0
    bl Decompress
.L08083294:
    bl ClearAllTalkFlags
    bl GetBoxTalkFlags
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    bne .L08083324
    ldr r4, .L0808330C @ =0x0203E6F4
    adds r0, r4, #0
    adds r1, r6, #0
    adds r2, r5, #0
    bl InitSpriteTextFont
    adds r0, r4, #0
    adds r0, #0x18
    bl InitSpriteText
    adds r0, r4, #0
    adds r0, #0x20
    bl InitSpriteText
    adds r0, r4, #0
    adds r0, #0x28
    bl InitSpriteText
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L080832F0
    bl GetBoxTalkFlags
    movs r1, #0x20
    ands r1, r0
    cmp r1, #0
    bne .L080832F0
    adds r0, r4, #0
    adds r0, #0x30
    bl InitSpriteText
    adds r0, r4, #0
    adds r0, #0x38
    bl InitSpriteText
.L080832F0:
    movs r0, #0
    bl SetTextFont
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L08083314
    ldr r0, .L08083310 @ =0x081946F4
    b .L08083316
    .align 2, 0
.L08083308: .4byte 0x083FD764
.L0808330C: .4byte 0x0203E6F4
.L08083310: .4byte 0x081946F4
.L08083314:
    ldr r0, .L08083320 @ =0x081946D4
.L08083316:
    lsls r1, r5, #5
    movs r2, #0x20
    bl ApplyPaletteExt
    b .L08083360
    .align 2, 0
.L08083320: .4byte 0x081946D4
.L08083324:
    ldr r0, .L08083334 @ =0x0203E6F4
    adds r1, r6, #0
    adds r2, r5, #0
    bl InitSpriteTextFont
    movs r4, #0
    lsls r7, r5, #5
    b .L08083344
    .align 2, 0
.L08083334: .4byte 0x0203E6F4
.L08083338:
    lsls r0, r4, #3
    ldr r1, .L08083398 @ =0x0203E70C
    adds r0, r0, r1
    bl InitSpriteText
    adds r4, #1
.L08083344:
    bl GetBoxTalkFlags
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x18
    cmp r4, r0
    blt .L08083338
    movs r0, #0
    bl SetTextFont
    ldr r0, .L0808339C @ =0x08194674
    adds r1, r7, #0
    movs r2, #0x20
    bl ApplyPaletteExt
.L08083360:
    ldr r2, .L080833A0 @ =0x0203E6F4
    lsls r1, r6, #0x11
    lsrs r1, r1, #0x16
    movs r0, #0xf
    ands r0, r5
    lsls r0, r0, #0xc
    adds r1, r1, r0
    adds r2, #0x40
    strh r1, [r2]
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L08083390
    ldr r0, .L080833A4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08083390
    ldr r0, .L080833A8 @ =0x000002E6
    bl m4aSongNumStart
.L08083390:
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08083398: .4byte 0x0203E70C
.L0808339C: .4byte 0x08194674
.L080833A0: .4byte 0x0203E6F4
.L080833A4: .4byte gPlaySt
.L080833A8: .4byte 0x000002E6
    func_end func_08083254

    thumb_func_start func_080833AC
func_080833AC: @ 0x080833AC
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r6, r2, #0
    adds r0, #0x46
    movs r1, #0
    ldrsh r0, [r0, r1]
    adds r0, #0x10
    mov r8, r0
    adds r1, r4, #0
    adds r1, #0x44
    movs r2, #0
    ldrsh r0, [r1, r2]
    cmp r0, #0xbf
    ble .L080833D2
    movs r0, #0xc0
    strh r0, [r1]
.L080833D2:
    movs r2, #0
    ldrsh r0, [r1, r2]
    adds r7, r0, #0
    adds r7, #0x10
    bl GetBoxTalkFlags
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    bne .L08083424
    strh r5, [r4, #0x3c]
    adds r0, r6, #0
    adds r0, #8
    strh r0, [r4, #0x3e]
    bl GetBoxTalkFlags
    movs r1, #0x40
    ands r1, r0
    cmp r1, #0
    bne .L0808341C
    movs r1, #0x3c
    ldrsh r0, [r4, r1]
    adds r0, r0, r7
    cmp r0, #0xf0
    ble .L0808340A
    movs r0, #0xf0
    subs r0, r0, r7
    strh r0, [r4, #0x3c]
.L0808340A:
    movs r2, #0x3e
    ldrsh r0, [r4, r2]
    add r0, r8
    cmp r0, #0xa0
    ble .L0808341C
    movs r0, #0x98
    mov r1, r8
    subs r0, r0, r1
    strh r0, [r4, #0x3e]
.L0808341C:
    ldrh r0, [r4, #0x3c]
    adds r0, #8
    strh r0, [r4, #0x3c]
    b .L08083428
.L08083424:
    strh r5, [r4, #0x3c]
    strh r6, [r4, #0x3e]
.L08083428:
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080833AC

    thumb_func_start func_08083434
func_08083434: @ 0x08083434
    movs r3, #0xf8
    ands r3, r1
    adds r1, r0, #0
    adds r1, #0x44
    strh r3, [r1]
    adds r0, #0x46
    strh r2, [r0]
    bx lr
    func_end func_08083434

    thumb_func_start func_08083444
func_08083444: @ 0x08083444
    push {r4, lr}
    adds r4, r0, #0
    adds r1, r4, #0
    adds r1, #0x40
    ldrb r0, [r1]
    cmp r0, #0xff
    bne .L0808345E
    movs r1, #1
    rsbs r1, r1, #0
    movs r0, #0
    bl func_08083254
    b .L08083466
.L0808345E:
    ldr r0, [r4, #0x3c]
    ldrb r1, [r1]
    bl func_08083254
.L08083466:
    ldr r0, [r4, #0x2c]
    ldr r1, [r4, #0x30]
    ldr r2, [r4, #0x34]
    bl func_0808380C
    pop {r4}
    pop {r0}
    bx r0
    func_end func_08083444

    thumb_func_start func_08083478
func_08083478: @ 0x08083478
    push {r4, lr}
    adds r4, r0, #0
    bl GetBoxTalkFlags
    movs r1, #0x82
    ands r1, r0
    cmp r1, #0
    bne .L0808349E
    ldr r0, .L080834A4 @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0xa
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L0808349E
    adds r0, r4, #0
    movs r1, #2
    bl Proc_Goto
.L0808349E:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080834A4: .4byte gpKeySt
    func_end func_08083478

    thumb_func_start func_080834A8
func_080834A8: @ 0x080834A8
    push {lr}
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L080834C8
    ldr r0, .L080834D8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080834C8
    ldr r0, .L080834DC @ =0x000002E7
    bl m4aSongNumStart
.L080834C8:
    movs r0, #0
    bl SetTextFontGlyphs
    bl func_080835EC
    pop {r0}
    bx r0
    .align 2, 0
.L080834D8: .4byte gPlaySt
.L080834DC: .4byte 0x000002E7
    func_end func_080834A8

    thumb_func_start func_080834E0
func_080834E0: @ 0x080834E0
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #8
    adds r7, r0, #0
    adds r5, r1, #0
    movs r1, #0x3c
    ldrsh r0, [r7, r1]
    mov r8, r0
    movs r3, #0x3e
    ldrsh r2, [r7, r3]
    mov sb, r2
    adds r0, r7, #0
    adds r0, #0x40
    movs r4, #0
    ldrsh r1, [r0, r4]
    adds r0, #4
    movs r6, #0
    ldrsh r2, [r0, r6]
    adds r4, r7, #0
    adds r4, #0x48
    movs r3, #0
    ldrsh r0, [r4, r3]
    mov ip, r0
    movs r6, #0x4a
    adds r6, r6, r7
    mov sl, r6
    movs r3, #0
    ldrsh r0, [r6, r3]
    str r0, [sp]
    adds r0, r5, #0
    mov r3, ip
    bl Interpolate
    str r0, [sp, #4]
    adds r0, r7, #0
    adds r0, #0x42
    movs r6, #0
    ldrsh r1, [r0, r6]
    adds r0, #4
    movs r3, #0
    ldrsh r2, [r0, r3]
    movs r6, #0
    ldrsh r3, [r4, r6]
    mov r4, sl
    movs r6, #0
    ldrsh r0, [r4, r6]
    str r0, [sp]
    adds r0, r5, #0
    bl Interpolate
    adds r3, r0, #0
    mov r0, r8
    strh r0, [r7, #0x30]
    mov r1, sb
    strh r1, [r7, #0x32]
    mov r0, r8
    mov r1, sb
    ldr r2, [sp, #4]
    bl func_080838FC
    add sp, #8
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080834E0

    thumb_func_start func_08083570
func_08083570: @ 0x08083570
    push {r4, r5, lr}
    adds r4, r0, #0
    movs r1, #5
    bl func_080834E0
    adds r2, r4, #0
    adds r2, #0x48
    adds r4, #0x4a
    ldrh r3, [r2]
    movs r0, #0
    ldrsh r1, [r2, r0]
    movs r5, #0
    ldrsh r0, [r4, r5]
    cmp r1, r0
    bge .L08083592
    adds r0, r3, #1
    strh r0, [r2]
.L08083592:
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08083570

    thumb_func_start func_08083598
func_08083598: @ 0x08083598
    push {r4, r5, lr}
    adds r4, r0, #0
    bl ResetHelpBoxInitSize
    adds r5, r4, #0
    adds r5, #0x4a
    movs r1, #0
    ldrsh r0, [r5, r1]
    movs r1, #3
    bl __divsi3
    strh r0, [r5]
    adds r4, #0x48
    strh r0, [r4]
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08083598

    thumb_func_start func_080835BC
func_080835BC: @ 0x080835BC
    push {r4, lr}
    adds r4, r0, #0
    movs r1, #0
    bl func_080834E0
    adds r1, r4, #0
    adds r1, #0x48
    ldrh r0, [r1]
    subs r0, #1
    strh r0, [r1]
    lsls r0, r0, #0x10
    cmp r0, #0
    bge .L080835E2
    adds r0, r4, #0
    bl Proc_Break
    ldr r0, .L080835E8 @ =0x08CC2B84
    bl Proc_EndEach
.L080835E2:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080835E8: .4byte 0x08CC2B84
    func_end func_080835BC

    thumb_func_start func_080835EC
func_080835EC: @ 0x080835EC
    push {lr}
    bl func_0808460C
    ldr r0, .L080835FC @ =0x08CC2AAC
    bl Proc_BreakEach
    pop {r0}
    bx r0
    .align 2, 0
.L080835FC: .4byte 0x08CC2AAC
    func_end func_080835EC

    thumb_func_start StartBoxTalk
StartBoxTalk: @ 0x08083600
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    adds r6, r0, #0
    adds r7, r1, #0
    mov r8, r2
    adds r5, r3, #0
    ldr r4, .L0808362C @ =0x08CC2A4C
    adds r0, r4, #0
    bl Proc_EndEach
    movs r0, #0
    bl SetDialogueBoxConfig
    cmp r5, #0
    bne .L08083630
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Start
    b .L08083638
    .align 2, 0
.L0808362C: .4byte 0x08CC2A4C
.L08083630:
    adds r0, r4, #0
    adds r1, r5, #0
    bl Proc_StartBlocking
.L08083638:
    adds r2, r0, #0
    str r6, [r2, #0x2c]
    str r7, [r2, #0x30]
    mov r0, r8
    str r0, [r2, #0x34]
    adds r1, r2, #0
    adds r1, #0x40
    movs r0, #0xff
    strb r0, [r1]
    subs r1, #8
    movs r0, #1
    strb r0, [r1]
    ldr r0, .L08083664 @ =0x08CC2B84
    movs r1, #0
    bl Proc_Start
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08083664: .4byte 0x08CC2B84
    func_end StartBoxTalk

    thumb_func_start StartBoxDialogueExt
StartBoxDialogueExt: @ 0x08083668
    push {r4, r5, r6, r7, lr}
    mov r7, sb
    mov r6, r8
    push {r6, r7}
    adds r6, r0, #0
    adds r7, r1, #0
    mov r8, r2
    mov sb, r3
    ldr r5, [sp, #0x20]
    ldr r4, .L08083698 @ =0x08CC2A4C
    adds r0, r4, #0
    bl Proc_EndEach
    movs r0, #0
    bl SetDialogueBoxConfig
    cmp r5, #0
    bne .L0808369C
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Start
    b .L080836A4
    .align 2, 0
.L08083698: .4byte 0x08CC2A4C
.L0808369C:
    adds r0, r4, #0
    adds r1, r5, #0
    bl Proc_StartBlocking
.L080836A4:
    adds r2, r0, #0
    str r6, [r2, #0x2c]
    str r7, [r2, #0x30]
    mov r0, r8
    str r0, [r2, #0x34]
    adds r1, r2, #0
    adds r1, #0x40
    ldr r0, [sp, #0x1c]
    strb r0, [r1]
    mov r0, sb
    str r0, [r2, #0x3c]
    subs r1, #8
    movs r0, #1
    strb r0, [r1]
    ldr r0, .L080836D4 @ =0x08CC2B84
    movs r1, #0
    bl Proc_Start
    pop {r3, r4}
    mov r8, r3
    mov sb, r4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080836D4: .4byte 0x08CC2B84
    func_end StartBoxDialogueExt

    thumb_func_start func_080836D8
func_080836D8: @ 0x080836D8
    push {r4, r5, r6, r7, lr}
    sub sp, #4
    adds r3, r0, #0
    adds r4, r1, #0
    adds r6, r2, #0
    movs r5, #0
    movs r7, #0x10
    str r5, [r4]
    str r5, [r6]
.L080836EA:
    ldrb r0, [r3]
    cmp r0, #7
    bgt .L0808370C
    cmp r0, #4
    bge .L0808372A
    cmp r0, #1
    beq .L0808372E
    cmp r0, #1
    bgt .L08083702
    cmp r0, #0
    beq .L0808376E
    b .L08083780
.L08083702:
    cmp r0, #2
    beq .L0808373C
    cmp r0, #3
    beq .L08083752
    b .L08083780
.L0808370C:
    cmp r0, #0x19
    ble .L08083716
    cmp r0, #0x80
    beq .L08083724
    b .L08083780
.L08083716:
    cmp r0, #0x18
    bge .L08083728
    cmp r0, #0x14
    bgt .L08083780
    cmp r0, #0x12
    blt .L08083780
    b .L0808376E
.L08083724:
    adds r3, #2
    b .L080836EA
.L08083728:
    movs r5, #0x40
.L0808372A:
    adds r3, #1
    b .L080836EA
.L0808372E:
    adds r7, #0x10
    ldr r0, [r4]
    cmp r0, r5
    bge .L08083738
    str r5, [r4]
.L08083738:
    movs r5, #0
    b .L0808372A
.L0808373C:
    adds r3, #1
    ldr r0, [r6]
    cmp r0, r7
    bge .L08083746
    str r7, [r6]
.L08083746:
    movs r7, #0
    ldr r0, [r4]
    cmp r0, r5
    bge .L0808376A
    str r5, [r4]
    b .L0808376A
.L08083752:
    adds r3, #1
    ldr r0, [r6]
    cmp r0, r7
    bge .L0808375C
    str r7, [r6]
.L0808375C:
    movs r7, #0
    adds r1, r5, #0
    adds r1, #8
    ldr r0, [r4]
    cmp r0, r1
    bge .L0808376A
    str r1, [r4]
.L0808376A:
    movs r5, #0
    b .L080836EA
.L0808376E:
    ldr r0, [r4]
    cmp r0, r5
    bge .L08083776
    str r5, [r4]
.L08083776:
    ldr r0, [r6]
    cmp r0, r7
    bge .L08083790
    str r7, [r6]
    b .L08083790
.L08083780:
    adds r0, r3, #0
    mov r1, sp
    bl GetCharTextLen
    adds r3, r0, #0
    ldr r0, [sp]
    adds r5, r5, r0
    b .L080836EA
.L08083790:
    add sp, #4
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_080836D8

    thumb_func_start func_08083798
func_08083798: @ 0x08083798
    push {r4, r5, r6, lr}
    sub sp, #4
    adds r6, r1, #0
    movs r5, #0
    adds r4, r0, #0
    strb r5, [r6]
    movs r0, #1
    bl SetTextFontGlyphs
.L080837AA:
    ldrb r0, [r4]
    cmp r0, #7
    bgt .L080837CC
    cmp r0, #4
    bge .L080837E2
    cmp r0, #1
    beq .L080837E6
    cmp r0, #1
    bgt .L080837C2
    cmp r0, #0
    beq .L08083800
    b .L080837F0
.L080837C2:
    cmp r0, #2
    beq .L080837E2
    cmp r0, #3
    beq .L08083800
    b .L080837F0
.L080837CC:
    cmp r0, #0x19
    ble .L080837D6
    cmp r0, #0x80
    beq .L080837EC
    b .L080837F0
.L080837D6:
    cmp r0, #0x18
    bge .L080837E6
    cmp r0, #0x14
    bgt .L080837F0
    cmp r0, #0x12
    blt .L080837F0
.L080837E2:
    adds r4, #1
    b .L080837AA
.L080837E6:
    adds r4, #1
    movs r5, #0
    b .L080837AA
.L080837EC:
    adds r4, #2
    b .L080837AA
.L080837F0:
    adds r0, r4, #0
    mov r1, sp
    bl GetCharTextLen
    adds r4, r0, #0
    ldr r0, [sp]
    adds r5, r5, r0
    b .L080837AA
.L08083800:
    adds r0, r5, #2
    strb r0, [r6]
    add sp, #4
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_08083798

    thumb_func_start func_0808380C
func_0808380C: @ 0x0808380C
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #8
    adds r6, r0, #0
    adds r7, r1, #0
    mov r8, r2
    movs r5, #0
    str r5, [sp]
    str r5, [sp, #4]
    ldr r4, .L0808385C @ =0x08CC2AAC
    adds r0, r4, #0
    bl Proc_EndEach
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Start
    adds r4, r0, #0
    adds r1, r6, #0
    adds r2, r7, #0
    bl SetHelpBoxInitPosition
    adds r0, r4, #0
    bl ResetHelpBoxInitSize
    str r5, [r4, #0x2c]
    adds r0, r4, #0
    adds r0, #0x48
    strh r5, [r0]
    bl GetBoxTalkFlags
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L08083860
    adds r0, r4, #0
    adds r0, #0x4a
    strh r5, [r0]
    b .L08083868
    .align 2, 0
.L0808385C: .4byte 0x08CC2AAC
.L08083860:
    adds r1, r4, #0
    adds r1, #0x4a
    movs r0, #0xc
    strh r0, [r1]
.L08083868:
    adds r1, r4, #0
    adds r1, #0x4e
    movs r0, #0
    strh r0, [r1]
    adds r5, r4, #0
    adds r5, #0x4c
    mov r0, r8
    strh r0, [r5]
    movs r0, #1
    bl SetTextFontGlyphs
    ldrh r0, [r5]
    bl DecodeMsg
    bl MsgExpand
    add r2, sp, #4
    mov r1, sp
    bl func_080836D8
    movs r0, #0
    bl SetTextFontGlyphs
    ldr r1, [sp]
    ldr r2, [sp, #4]
    adds r0, r4, #0
    bl func_08083434
    bl GetBoxTalkFlags
    movs r1, #0x80
    lsls r1, r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L080838D6
    adds r0, r4, #0
    adds r0, #0x44
    movs r2, #0
    ldrsh r1, [r0, r2]
    movs r0, #0xd8
    subs r0, r0, r1
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    adds r6, r6, r0
    adds r0, r4, #0
    adds r0, #0x46
    movs r2, #0
    ldrsh r1, [r0, r2]
    movs r0, #0x90
    subs r0, r0, r1
    lsrs r1, r0, #0x1f
    adds r0, r0, r1
    asrs r0, r0, #1
    adds r7, r7, r0
.L080838D6:
    adds r0, r4, #0
    adds r1, r6, #0
    adds r2, r7, #0
    bl func_080833AC
    bl func_0808460C
    ldrh r0, [r5]
    ldr r1, [sp]
    ldr r2, [sp, #4]
    bl func_080845C8
    add sp, #8
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    func_end func_0808380C

    thumb_func_start func_080838FC
func_080838FC: @ 0x080838FC
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0x24
    mov sb, r0
    str r1, [sp, #4]
    adds r4, r2, #0
    mov r8, r3
    cmp r4, #0x1f
    bgt .L08083916
    movs r4, #0x20
.L08083916:
    cmp r4, #0xc0
    ble .L0808391C
    movs r4, #0xc0
.L0808391C:
    mov r0, r8
    cmp r0, #0xf
    bgt .L08083926
    movs r1, #0x10
    mov r8, r1
.L08083926:
    mov r2, r8
    cmp r2, #0x50
    ble .L08083930
    movs r3, #0x50
    mov r8, r3
.L08083930:
    bl GetBoxTalkFlags
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L0808393E
    b .L08083B90
.L0808393E:
    mov r0, r8
    adds r0, #0xf
    cmp r0, #0
    bge .L08083948
    adds r0, #0xf
.L08083948:
    asrs r0, r0, #4
    str r0, [sp, #0xc]
    adds r0, r4, #7
    cmp r0, #0
    bge .L08083954
    adds r0, #7
.L08083954:
    asrs r0, r0, #3
    adds r1, r0, #1
    str r1, [sp, #8]
    movs r6, #0
    subs r0, #3
    ldr r2, [sp, #4]
    subs r2, #8
    str r2, [sp, #0x14]
    ldr r3, [sp, #4]
    add r3, r8
    str r3, [sp, #0x20]
    mov r1, sb
    subs r1, #8
    str r1, [sp, #0x10]
    cmp r6, r0
    bge .L080839BA
    str r0, [sp, #0x18]
.L08083976:
    lsls r7, r6, #3
    ldr r5, [sp, #0xc]
    adds r4, r6, #4
    cmp r5, #0
    blt .L080839B2
    ldr r2, .L08083B60 @ =0x0203E734
    mov sl, r2
.L08083984:
    adds r0, r5, #1
    lsls r0, r0, #4
    cmp r0, r8
    ble .L0808398E
    mov r0, r8
.L0808398E:
    subs r0, #0x10
    ldr r3, [sp, #4]
    adds r2, r3, r0
    mov r1, sl
    ldrh r1, [r1]
    adds r0, r1, r6
    lsls r1, r5, #6
    adds r0, r0, r1
    str r0, [sp]
    movs r0, #2
    mov r3, sb
    adds r1, r3, r7
    ldr r3, .L08083B64 @ =0x08B905F8
    bl PutSprite
    subs r5, #1
    cmp r5, #0
    bge .L08083984
.L080839B2:
    adds r6, r4, #0
    ldr r0, [sp, #0x18]
    cmp r6, r0
    blt .L08083976
.L080839BA:
    ldr r1, [sp, #8]
    subs r1, #2
    str r1, [sp, #0x1c]
    cmp r6, r1
    bge .L08083A08
.L080839C4:
    lsls r7, r6, #3
    ldr r5, [sp, #0xc]
    adds r4, r6, #2
    cmp r5, #0
    blt .L08083A00
    ldr r2, .L08083B60 @ =0x0203E734
    mov sl, r2
.L080839D2:
    adds r0, r5, #1
    lsls r0, r0, #4
    cmp r0, r8
    ble .L080839DC
    mov r0, r8
.L080839DC:
    subs r0, #0x10
    ldr r3, [sp, #4]
    adds r2, r3, r0
    mov r1, sl
    ldrh r1, [r1]
    adds r0, r1, r6
    lsls r1, r5, #6
    adds r0, r0, r1
    str r0, [sp]
    movs r0, #2
    mov r3, sb
    adds r1, r3, r7
    ldr r3, .L08083B68 @ =0x08B905B8
    bl PutSprite
    subs r5, #1
    cmp r5, #0
    bge .L080839D2
.L08083A00:
    adds r6, r4, #0
    ldr r0, [sp, #0x1c]
    cmp r6, r0
    blt .L080839C4
.L08083A08:
    ldr r1, [sp, #8]
    cmp r6, r1
    bge .L08083A52
.L08083A0E:
    lsls r7, r6, #3
    ldr r5, [sp, #0xc]
    adds r4, r6, #1
    cmp r5, #0
    blt .L08083A4A
    ldr r2, .L08083B60 @ =0x0203E734
    mov sl, r2
.L08083A1C:
    adds r0, r5, #1
    lsls r0, r0, #4
    cmp r0, r8
    ble .L08083A26
    mov r0, r8
.L08083A26:
    subs r0, #0x10
    ldr r3, [sp, #4]
    adds r2, r3, r0
    mov r1, sl
    ldrh r1, [r1]
    adds r0, r1, r6
    lsls r1, r5, #6
    adds r0, r0, r1
    str r0, [sp]
    movs r0, #2
    mov r3, sb
    adds r1, r3, r7
    ldr r3, .L08083B6C @ =0x08B905D0
    bl PutSprite
    subs r5, #1
    cmp r5, #0
    bge .L08083A1C
.L08083A4A:
    adds r6, r4, #0
    ldr r0, [sp, #8]
    cmp r6, r0
    blt .L08083A0E
.L08083A52:
    movs r6, #0
    ldr r1, [sp, #0x1c]
    cmp r6, r1
    bge .L08083A8C
    ldr r5, .L08083B60 @ =0x0203E734
    mov r4, sb
.L08083A5E:
    ldrh r0, [r5]
    adds r0, #0x1b
    str r0, [sp]
    movs r0, #2
    adds r1, r4, #0
    ldr r2, [sp, #0x14]
    ldr r3, .L08083B70 @ =0x08B905E8
    bl PutSprite
    ldrh r0, [r5]
    adds r0, #0x1b
    str r0, [sp]
    movs r0, #2
    adds r1, r4, #0
    ldr r2, [sp, #0x20]
    ldr r3, .L08083B74 @ =0x08B905F0
    bl PutSprite
    adds r4, #0x10
    adds r6, #2
    ldr r2, [sp, #0x1c]
    cmp r6, r2
    blt .L08083A5E
.L08083A8C:
    ldr r3, [sp, #8]
    cmp r6, r3
    bge .L08083AC8
    ldr r5, .L08083B60 @ =0x0203E734
    lsls r0, r6, #3
    mov r1, sb
    adds r4, r0, r1
.L08083A9A:
    ldrh r0, [r5]
    adds r0, #0x1b
    str r0, [sp]
    movs r0, #2
    adds r1, r4, #0
    ldr r2, [sp, #0x14]
    ldr r3, .L08083B78 @ =0x08B905B0
    bl PutSprite
    ldrh r0, [r5]
    adds r0, #0x1b
    str r0, [sp]
    movs r0, #2
    adds r1, r4, #0
    ldr r2, [sp, #0x20]
    ldr r3, .L08083B7C @ =0x08B90630
    bl PutSprite
    adds r4, #8
    adds r6, #1
    ldr r2, [sp, #8]
    cmp r6, r2
    blt .L08083A9A
.L08083AC8:
    ldr r5, [sp, #0xc]
    lsls r6, r6, #3
    cmp r5, #0
    blt .L08083B0E
    ldr r7, .L08083B60 @ =0x0203E734
.L08083AD2:
    adds r0, r5, #1
    lsls r0, r0, #4
    cmp r0, r8
    ble .L08083ADC
    mov r0, r8
.L08083ADC:
    subs r0, #0x10
    ldr r3, [sp, #4]
    adds r4, r3, r0
    ldrh r0, [r7]
    adds r0, #0x1f
    str r0, [sp]
    movs r0, #2
    ldr r1, [sp, #0x10]
    adds r2, r4, #0
    ldr r3, .L08083B6C @ =0x08B905D0
    bl PutSprite
    ldrh r0, [r7]
    adds r0, #0x1f
    str r0, [sp]
    movs r0, #2
    mov r2, sb
    adds r1, r2, r6
    adds r2, r4, #0
    ldr r3, .L08083B80 @ =0x08B90620
    bl PutSprite
    subs r5, #1
    cmp r5, #0
    bge .L08083AD2
.L08083B0E:
    ldr r3, .L08083B78 @ =0x08B905B0
    ldr r4, .L08083B84 @ =0x0203E6F4
    adds r4, #0x40
    ldrh r0, [r4]
    adds r0, #0x3e
    str r0, [sp]
    movs r0, #2
    ldr r1, [sp, #0x10]
    ldr r2, [sp, #0x14]
    bl PutSprite
    mov r3, sb
    adds r5, r3, r6
    ldr r3, .L08083B88 @ =0x08B90628
    ldrh r0, [r4]
    adds r0, #0x3e
    str r0, [sp]
    movs r0, #2
    adds r1, r5, #0
    ldr r2, [sp, #0x14]
    bl PutSprite
    ldr r3, .L08083B7C @ =0x08B90630
    ldrh r0, [r4]
    adds r0, #0x3e
    str r0, [sp]
    movs r0, #2
    ldr r1, [sp, #0x10]
    ldr r2, [sp, #0x20]
    bl PutSprite
    ldr r3, .L08083B8C @ =0x08B90638
    ldrh r0, [r4]
    adds r0, #0x3e
    str r0, [sp]
    movs r0, #2
    adds r1, r5, #0
    ldr r2, [sp, #0x20]
    bl PutSprite
    b .L08083BF2
    .align 2, 0
.L08083B60: .4byte 0x0203E734
.L08083B64: .4byte 0x08B905F8
.L08083B68: .4byte 0x08B905B8
.L08083B6C: .4byte 0x08B905D0
.L08083B70: .4byte 0x08B905E8
.L08083B74: .4byte 0x08B905F0
.L08083B78: .4byte 0x08B905B0
.L08083B7C: .4byte 0x08B90630
.L08083B80: .4byte 0x08B90620
.L08083B84: .4byte 0x0203E6F4
.L08083B88: .4byte 0x08B90628
.L08083B8C: .4byte 0x08B90638
.L08083B90:
    adds r0, r4, #0
    adds r0, #0x1f
    cmp r0, #0
    bge .L08083B9A
    adds r0, #0x1f
.L08083B9A:
    asrs r0, r0, #5
    str r0, [sp, #8]
    bl GetBoxTalkFlags
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x18
    subs r0, #1
    str r0, [sp, #0xc]
    ldr r6, [sp, #8]
    subs r6, #1
    cmp r6, #0
    blt .L08083BF2
.L08083BB2:
    ldr r5, [sp, #0xc]
    subs r0, r6, #1
    mov r8, r0
    cmp r5, #0
    blt .L08083BEC
    lsls r7, r6, #5
    ldr r1, .L08083C04 @ =0x0203E734
    mov sl, r1
    lsls r0, r5, #4
    ldr r2, [sp, #4]
    adds r4, r0, r2
.L08083BC8:
    lsls r0, r6, #2
    mov r3, sl
    ldrh r3, [r3]
    adds r0, r3, r0
    lsls r1, r5, #6
    adds r0, r0, r1
    str r0, [sp]
    movs r0, #2
    mov r2, sb
    adds r1, r2, r7
    adds r2, r4, #0
    ldr r3, .L08083C08 @ =0x08B905F8
    bl PutSprite
    subs r4, #0x10
    subs r5, #1
    cmp r5, #0
    bge .L08083BC8
.L08083BEC:
    mov r6, r8
    cmp r6, #0
    bge .L08083BB2
.L08083BF2:
    add sp, #0x24
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L08083C04: .4byte 0x0203E734
.L08083C08: .4byte 0x08B905F8
    func_end func_080838FC

    thumb_func_start func_08083C0C
func_08083C0C: @ 0x08083C0C
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08083C40 @ =0x08CC2AAC
    bl Proc_Find
    adds r2, r4, #0
    adds r2, #0x59
    movs r1, #0
    strb r1, [r2]
    ldrh r2, [r0, #0x30]
    subs r2, #8
    adds r1, r4, #0
    adds r1, #0x50
    strb r2, [r1]
    ldrh r0, [r0, #0x32]
    subs r0, #8
    adds r1, #1
    strb r0, [r1]
    ldr r0, [r4, #0x2c]
    adds r1, #1
    bl func_08083798
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08083C40: .4byte 0x08CC2AAC
    func_end func_08083C0C

    thumb_func_start func_08083C44
func_08083C44: @ 0x08083C44
    push {lr}
    bl GetBoxTalkFlags
    movs r1, #4
    ands r1, r0
    cmp r1, #0
    beq .L08083C64
    movs r0, #0
    bl GetFaceDispById
    movs r1, #0x11
    rsbs r1, r1, #0
    ands r1, r0
    movs r0, #0
    bl SetFaceDispById
.L08083C64:
    pop {r0}
    bx r0
    func_end func_08083C44

    thumb_func_start func_08083C68
func_08083C68: @ 0x08083C68
    push {lr}
    bl GetBoxTalkFlags
    movs r1, #4
    ands r1, r0
    cmp r1, #0
    beq .L08083C86
    movs r0, #0
    bl GetFaceDispById
    movs r1, #0x10
    orrs r1, r0
    movs r0, #0
    bl SetFaceDispById
.L08083C86:
    pop {r0}
    bx r0
    func_end func_08083C68

    thumb_func_start func_08083C8C
func_08083C8C: @ 0x08083C8C
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, .L08083CE4 @ =0x0203E70C
    adds r0, r4, #0
    bl SpriteText_DrawBackground
    adds r0, r4, #0
    adds r0, #8
    bl SpriteText_DrawBackground
    adds r0, r4, #0
    adds r0, #0x10
    bl SpriteText_DrawBackground
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L08083CD0
    bl GetBoxTalkFlags
    movs r1, #0x20
    ands r1, r0
    cmp r1, #0
    bne .L08083CD0
    adds r0, r4, #0
    adds r0, #0x18
    bl SpriteText_DrawBackground
    adds r0, r4, #0
    adds r0, #0x20
    bl SpriteText_DrawBackground
.L08083CD0:
    adds r0, r5, #0
    adds r0, #0x58
    movs r1, #0
    strb r1, [r0]
    subs r0, #0x10
    strh r1, [r0]
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08083CE4: .4byte 0x0203E70C
    func_end func_08083C8C

    thumb_func_start func_08083CE8
func_08083CE8: @ 0x08083CE8
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x14
    adds r6, r0, #0
    adds r0, #0x4e
    movs r2, #0
    ldrsh r1, [r0, r2]
    mov r8, r1
    ldr r0, .L08083D1C @ =gpKeySt
    ldr r1, [r0]
    movs r0, #0xf3
    ldrh r1, [r1, #8]
    ands r0, r1
    cmp r0, #0
    beq .L08083D6A
    bl GetBoxTalkFlags
    movs r1, #8
    ands r1, r0
    cmp r1, #0
    bne .L08083D6A
    movs r3, #0x80
    mov r8, r3
    b .L08083D84
    .align 2, 0
.L08083D1C: .4byte gpKeySt
.L08083D20:
    bl func_08083C44
    ldr r0, .L08083D40 @ =0x08CC2A4C
    bl Proc_Find
    movs r1, #1
    bl Proc_Goto
    adds r0, r6, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L08083D44 @ =0x08CC2B84
    bl Proc_EndEach
    b .L08084028
    .align 2, 0
.L08083D40: .4byte 0x08CC2A4C
.L08083D44: .4byte 0x08CC2B84
.L08083D48:
    adds r1, r6, #0
    adds r1, #0x58
    movs r0, #0
    strb r0, [r1]
    adds r0, r6, #0
    movs r1, #4
    bl Proc_Goto
    b .L080842D6
.L08083D5A:
    adds r0, r6, #0
    bl Proc_Break
    b .L080842D6
.L08083D62:
    adds r0, r6, #0
    bl func_08083C8C
    b .L080842D6
.L08083D6A:
    adds r1, r6, #0
    adds r1, #0x4a
    ldrh r0, [r1]
    subs r0, #1
    strh r0, [r1]
    lsls r0, r0, #0x10
    cmp r0, #0
    ble .L08083D7C
    b .L080842DC
.L08083D7C:
    adds r0, r6, #0
    adds r0, #0x4c
    ldrh r0, [r0]
    strh r0, [r1]
.L08083D84:
    bl func_08083C68
    ldr r0, [r6, #0x30]
    bl SetTextFont
    movs r7, #0
    cmp r7, r8
    blt .L08083D96
    b .L080842D6
.L08083D96:
    ldr r0, [r6, #0x2c]
    ldrb r1, [r0]
    adds r2, r0, #0
    cmp r1, #0x80
    bls .L08083DA2
    b .L0808420C
.L08083DA2:
    lsls r0, r1, #2
    ldr r1, .L08083DAC @ =.L08083DB0
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L08083DAC: .4byte .L08083DB0
.L08083DB0: @ jump table
    .4byte .L080840D0 @ case 0
    .4byte .L080840D6 @ case 1
    .4byte .L0808414E @ case 2
    .4byte .L080841C8 @ case 3
    .4byte .L080840FE @ case 4
    .4byte .L08084112 @ case 5
    .4byte .L08084126 @ case 6
    .4byte .L0808413A @ case 7
    .4byte .L0808420C @ case 8
    .4byte .L0808420C @ case 9
    .4byte .L0808420C @ case 10
    .4byte .L0808420C @ case 11
    .4byte .L0808420C @ case 12
    .4byte .L0808420C @ case 13
    .4byte .L0808420C @ case 14
    .4byte .L0808420C @ case 15
    .4byte .L0808420C @ case 16
    .4byte .L0808420C @ case 17
    .4byte .L08084060 @ case 18
    .4byte .L08084060 @ case 19
    .4byte .L08084060 @ case 20
    .4byte .L0808420C @ case 21
    .4byte .L0808420C @ case 22
    .4byte .L0808420C @ case 23
    .4byte .L08083FB4 @ case 24
    .4byte .L08083FF0 @ case 25
    .4byte .L0808420C @ case 26
    .4byte .L0808420C @ case 27
    .4byte .L0808420C @ case 28
    .4byte .L0808420C @ case 29
    .4byte .L0808420C @ case 30
    .4byte .L0808420C @ case 31
    .4byte .L0808420C @ case 32
    .4byte .L0808420C @ case 33
    .4byte .L0808420C @ case 34
    .4byte .L0808420C @ case 35
    .4byte .L0808420C @ case 36
    .4byte .L0808420C @ case 37
    .4byte .L0808420C @ case 38
    .4byte .L0808420C @ case 39
    .4byte .L0808420C @ case 40
    .4byte .L0808420C @ case 41
    .4byte .L0808420C @ case 42
    .4byte .L0808420C @ case 43
    .4byte .L0808420C @ case 44
    .4byte .L0808420C @ case 45
    .4byte .L0808420C @ case 46
    .4byte .L0808420C @ case 47
    .4byte .L0808420C @ case 48
    .4byte .L0808420C @ case 49
    .4byte .L0808420C @ case 50
    .4byte .L0808420C @ case 51
    .4byte .L0808420C @ case 52
    .4byte .L0808420C @ case 53
    .4byte .L0808420C @ case 54
    .4byte .L0808420C @ case 55
    .4byte .L0808420C @ case 56
    .4byte .L0808420C @ case 57
    .4byte .L0808420C @ case 58
    .4byte .L0808420C @ case 59
    .4byte .L0808420C @ case 60
    .4byte .L0808420C @ case 61
    .4byte .L0808420C @ case 62
    .4byte .L0808420C @ case 63
    .4byte .L0808420C @ case 64
    .4byte .L0808420C @ case 65
    .4byte .L0808420C @ case 66
    .4byte .L0808420C @ case 67
    .4byte .L0808420C @ case 68
    .4byte .L0808420C @ case 69
    .4byte .L0808420C @ case 70
    .4byte .L0808420C @ case 71
    .4byte .L0808420C @ case 72
    .4byte .L0808420C @ case 73
    .4byte .L0808420C @ case 74
    .4byte .L0808420C @ case 75
    .4byte .L0808420C @ case 76
    .4byte .L0808420C @ case 77
    .4byte .L0808420C @ case 78
    .4byte .L0808420C @ case 79
    .4byte .L0808420C @ case 80
    .4byte .L0808420C @ case 81
    .4byte .L0808420C @ case 82
    .4byte .L0808420C @ case 83
    .4byte .L0808420C @ case 84
    .4byte .L0808420C @ case 85
    .4byte .L0808420C @ case 86
    .4byte .L0808420C @ case 87
    .4byte .L0808420C @ case 88
    .4byte .L0808420C @ case 89
    .4byte .L0808420C @ case 90
    .4byte .L0808420C @ case 91
    .4byte .L0808420C @ case 92
    .4byte .L0808420C @ case 93
    .4byte .L0808420C @ case 94
    .4byte .L0808420C @ case 95
    .4byte .L0808420C @ case 96
    .4byte .L0808420C @ case 97
    .4byte .L0808420C @ case 98
    .4byte .L0808420C @ case 99
    .4byte .L0808420C @ case 100
    .4byte .L0808420C @ case 101
    .4byte .L0808420C @ case 102
    .4byte .L0808420C @ case 103
    .4byte .L0808420C @ case 104
    .4byte .L0808420C @ case 105
    .4byte .L0808420C @ case 106
    .4byte .L0808420C @ case 107
    .4byte .L0808420C @ case 108
    .4byte .L0808420C @ case 109
    .4byte .L0808420C @ case 110
    .4byte .L0808420C @ case 111
    .4byte .L0808420C @ case 112
    .4byte .L0808420C @ case 113
    .4byte .L0808420C @ case 114
    .4byte .L0808420C @ case 115
    .4byte .L0808420C @ case 116
    .4byte .L0808420C @ case 117
    .4byte .L0808420C @ case 118
    .4byte .L0808420C @ case 119
    .4byte .L0808420C @ case 120
    .4byte .L0808420C @ case 121
    .4byte .L0808420C @ case 122
    .4byte .L0808420C @ case 123
    .4byte .L0808420C @ case 124
    .4byte .L0808420C @ case 125
    .4byte .L0808420C @ case 126
    .4byte .L0808420C @ case 127
    .4byte .L08084038 @ case 128
.L08083FB4:
    bl func_08083C44
    ldr r0, .L08083FE8 @ =0x08CC2AAC
    bl Proc_Find
    adds r3, r0, #0
    ldr r0, .L08083FEC @ =0x08CC2A44
    adds r1, r6, #0
    adds r1, #0x48
    movs r5, #0
    ldrsh r4, [r1, r5]
    lsls r2, r4, #2
    subs r1, #0x14
    adds r1, r1, r2
    ldr r1, [r1]
    movs r5, #0x3c
    ldrsh r2, [r3, r5]
    movs r5, #0x3e
    ldrsh r3, [r3, r5]
    lsls r4, r4, #4
    adds r3, r3, r4
    movs r4, #6
    str r4, [sp]
    movs r4, #1
    b .L08084020
    .align 2, 0
.L08083FE8: .4byte 0x08CC2AAC
.L08083FEC: .4byte 0x08CC2A44
.L08083FF0:
    bl func_08083C44
    ldr r0, .L08084030 @ =0x08CC2AAC
    bl Proc_Find
    adds r3, r0, #0
    ldr r0, .L08084034 @ =0x08CC2A44
    adds r1, r6, #0
    adds r1, #0x48
    movs r2, #0
    ldrsh r4, [r1, r2]
    lsls r2, r4, #2
    subs r1, #0x14
    adds r1, r1, r2
    ldr r1, [r1]
    movs r5, #0x3c
    ldrsh r2, [r3, r5]
    movs r5, #0x3e
    ldrsh r3, [r3, r5]
    lsls r4, r4, #4
    adds r3, r3, r4
    movs r4, #6
    str r4, [sp]
    movs r4, #2
.L08084020:
    str r4, [sp, #4]
    str r6, [sp, #8]
    bl func_08088B88
.L08084028:
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    b .L080842D6
    .align 2, 0
.L08084030: .4byte 0x08CC2AAC
.L08084034: .4byte 0x08CC2A44
.L08084038:
    adds r0, r2, #1
    str r0, [r6, #0x2c]
    ldrb r0, [r2, #1]
    cmp r0, #0x21
    bne .L0808405A
    adds r2, r6, #0
    adds r2, #0x59
    ldrb r0, [r2]
    adds r0, #1
    movs r1, #1
    ands r0, r1
    strb r0, [r2]
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    subs r7, #1
    b .L080842CE
.L0808405A:
    cmp r0, #4
    bne .L08084060
    b .L08083D20
.L08084060:
    ldr r0, .L080840CC @ =0x08CC2AAC
    bl Proc_Find
    adds r4, r0, #0
    bl func_08083C44
    ldr r0, [r6, #0x2c]
    adds r1, r0, #1
    str r1, [r6, #0x2c]
    ldrb r0, [r0, #1]
    cmp r0, #1
    bne .L0808407C
    adds r0, r1, #1
    str r0, [r6, #0x2c]
.L0808407C:
    cmp r4, #0
    bne .L08084082
    b .L080842D6
.L08084082:
    adds r0, r6, #0
    bl func_08083C8C
    ldr r0, [r6, #0x2c]
    add r2, sp, #0x10
    add r1, sp, #0xc
    bl func_080836D8
    ldr r0, [sp, #0xc]
    adds r1, r6, #0
    adds r1, #0x56
    movs r2, #0
    strb r0, [r1]
    ldr r0, [sp, #0x10]
    adds r1, #1
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x44
    ldrh r1, [r0]
    adds r0, r6, #0
    adds r0, #0x54
    strb r1, [r0]
    adds r0, r4, #0
    adds r0, #0x46
    ldrh r0, [r0]
    adds r1, r6, #0
    adds r1, #0x55
    strb r0, [r1]
    adds r0, r6, #0
    adds r0, #0x58
    strb r2, [r0]
    adds r0, r6, #0
    movs r1, #6
    bl Proc_Goto
    b .L080842D6
    .align 2, 0
.L080840CC: .4byte 0x08CC2AAC
.L080840D0:
    bl func_08083C44
    b .L0808416A
.L080840D6:
    bl func_08083C44
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    adds r0, r6, #0
    adds r0, #0x55
    ldrb r1, [r0]
    adds r2, r6, #0
    adds r2, #0x48
    movs r3, #0
    ldrsh r0, [r2, r3]
    adds r0, #1
    cmp r1, r0
    bne .L080840F6
    b .L08083D48
.L080840F6:
    ldrh r0, [r2]
    adds r0, #1
    strh r0, [r2]
    b .L080842CE
.L080840FE:
    bl func_08083C44
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    adds r1, r6, #0
    adds r1, #0x4a
    movs r0, #8
    strh r0, [r1]
    b .L080842D6
.L08084112:
    bl func_08083C44
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    adds r1, r6, #0
    adds r1, #0x4a
    movs r0, #0x10
    strh r0, [r1]
    b .L080842D6
.L08084126:
    bl func_08083C44
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    adds r1, r6, #0
    adds r1, #0x4a
    movs r0, #0x20
    strh r0, [r1]
    b .L080842D6
.L0808413A:
    bl func_08083C44
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    adds r1, r6, #0
    adds r1, #0x4a
    movs r0, #0x40
    strh r0, [r1]
    b .L080842D6
.L0808414E:
    bl func_08083C44
    ldr r0, [r6, #0x2c]
    adds r1, r0, #1
    str r1, [r6, #0x2c]
    ldrb r0, [r0, #1]
    cmp r0, #1
    bne .L08084162
    adds r0, r1, #1
    str r0, [r6, #0x2c]
.L08084162:
    ldr r0, [r6, #0x2c]
    ldrb r0, [r0]
    cmp r0, #0
    bne .L0808419C
.L0808416A:
    bl GetBoxTalkFlags
    movs r1, #2
    ands r1, r0
    cmp r1, #0
    bne .L08084178
    b .L08083D5A
.L08084178:
    ldr r0, .L08084194 @ =0x08CC2A4C
    bl Proc_Find
    movs r1, #1
    bl Proc_Goto
    adds r0, r6, #0
    movs r1, #1
    bl Proc_Goto
    ldr r0, .L08084198 @ =0x08CC2B84
    bl Proc_EndEach
    b .L080842D6
    .align 2, 0
.L08084194: .4byte 0x08CC2A4C
.L08084198: .4byte 0x08CC2B84
.L0808419C:
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    lsls r1, r1, #0x10
    lsrs r1, r1, #0x10
    cmp r1, #0
    beq .L080841AE
    b .L08083D62
.L080841AE:
    ldr r0, [r6, #0x2c]
    ldrb r0, [r0]
    cmp r0, #0
    bne .L080841B8
    b .L080842D6
.L080841B8:
    adds r0, r6, #0
    adds r0, #0x58
    strb r1, [r0]
    adds r0, r6, #0
    movs r1, #5
    bl Proc_Goto
    b .L080842D6
.L080841C8:
    bl func_08083C44
    ldr r0, [r6, #0x2c]
    adds r0, #1
    str r0, [r6, #0x2c]
    ldr r0, .L08084208 @ =0x08CC2AAC
    bl Proc_Find
    movs r5, #0x3c
    ldrsh r1, [r0, r5]
    adds r4, r6, #0
    adds r4, #0x52
    ldrb r2, [r4]
    adds r1, r2, r1
    movs r3, #0x3e
    ldrsh r2, [r0, r3]
    adds r0, r6, #0
    adds r0, #0x48
    movs r5, #0
    ldrsh r0, [r0, r5]
    lsls r0, r0, #4
    adds r2, r2, r0
    adds r2, #8
    adds r0, r6, #0
    bl func_080092BC
    ldr r0, [r6, #0x2c]
    adds r1, r4, #0
    bl func_08083798
    b .L080842D6
    .align 2, 0
.L08084208: .4byte 0x08CC2AAC
.L0808420C:
    bl GetBoxTalkFlags
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    beq .L08084232
    adds r5, r6, #0
    adds r5, #0x48
    movs r1, #0
    ldrsh r0, [r5, r1]
    lsls r0, r0, #2
    adds r4, r6, #0
    adds r4, #0x34
    adds r0, r4, r0
    ldr r0, [r0]
    movs r1, #1
    bl Text_SetColor
    b .L0808426E
.L08084232:
    adds r0, r6, #0
    adds r0, #0x59
    ldrb r0, [r0]
    cmp r0, #0
    beq .L08084256
    adds r5, r6, #0
    adds r5, #0x48
    movs r2, #0
    ldrsh r0, [r5, r2]
    lsls r0, r0, #2
    adds r4, r6, #0
    adds r4, #0x34
    adds r0, r4, r0
    ldr r0, [r0]
    movs r1, #0xa
    bl Text_SetColor
    b .L0808426E
.L08084256:
    adds r5, r6, #0
    adds r5, #0x48
    movs r3, #0
    ldrsh r0, [r5, r3]
    lsls r0, r0, #2
    adds r4, r6, #0
    adds r4, #0x34
    adds r0, r4, r0
    ldr r0, [r0]
    movs r1, #6
    bl Text_SetColor
.L0808426E:
    movs r1, #0
    ldrsh r0, [r5, r1]
    lsls r0, r0, #2
    adds r0, r4, r0
    ldr r0, [r0]
    ldr r1, [r6, #0x2c]
    bl Text_DrawCharacter
    str r0, [r6, #0x2c]
    bl GetTextPrintDelay
    adds r4, r0, #0
    cmp r4, #1
    bne .L08084294
    bl GetGameTime
    ands r0, r4
    cmp r0, #0
    beq .L080842CE
.L08084294:
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L080842BC
    ldr r0, .L080842B4 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080842CE
    ldr r0, .L080842B8 @ =0x000002E5
    bl m4aSongNumStart
    b .L080842CE
    .align 2, 0
.L080842B4: .4byte gPlaySt
.L080842B8: .4byte 0x000002E5
.L080842BC:
    ldr r0, .L080842E8 @ =gPlaySt
    adds r0, #0x41
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L080842CE
    ldr r0, .L080842EC @ =0x0000038E
    bl m4aSongNumStart
.L080842CE:
    adds r7, #1
    cmp r7, r8
    bge .L080842D6
    b .L08083D96
.L080842D6:
    movs r0, #0
    bl SetTextFont
.L080842DC:
    add sp, #0x14
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080842E8: .4byte gPlaySt
.L080842EC: .4byte 0x0000038E
    func_end func_08083CE8

    thumb_func_start func_080842F0
func_080842F0: @ 0x080842F0
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L08084318 @ =0x08CC2B84
    bl Proc_Find
    cmp r0, #0
    beq .L08084312
    ldr r0, .L0808431C @ =0x08CC2A4C
    bl Proc_Find
    movs r1, #0
    bl Proc_Goto
    adds r0, r4, #0
    movs r1, #0
    bl Proc_Goto
.L08084312:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08084318: .4byte 0x08CC2B84
.L0808431C: .4byte 0x08CC2A4C
    func_end func_080842F0

    thumb_func_start func_08084320
func_08084320: @ 0x08084320
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x54
    ldrb r0, [r0]
    adds r0, #1
    adds r1, r4, #0
    adds r1, #0x55
    ldrb r1, [r1]
    bl func_080831B4
    adds r1, r4, #0
    adds r1, #0x58
    ldrb r0, [r1]
    adds r0, #1
    strb r0, [r1]
    lsls r0, r0, #0x18
    lsrs r0, r0, #0x18
    cmp r0, #0x10
    bne .L08084360
    adds r0, r4, #0
    adds r0, #0x48
    movs r1, #0
    ldrsh r0, [r0, r1]
    lsls r0, r0, #3
    ldr r1, .L08084368 @ =0x0203E70C
    adds r0, r0, r1
    movs r1, #0
    bl Text_SetCursor
    adds r0, r4, #0
    bl Proc_Break
.L08084360:
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L08084368: .4byte 0x0203E70C
    func_end func_08084320

    thumb_func_start func_0808436C
func_0808436C: @ 0x0808436C
    push {r4, lr}
    adds r4, r0, #0
    adds r0, #0x48
    movs r1, #0
    ldrsh r0, [r0, r1]
    cmp r0, #0
    bne .L08084382
    adds r0, r4, #0
    bl Proc_Break
    b .L0808438A
.L08084382:
    adds r0, r4, #0
    movs r1, #5
    bl Proc_Goto
.L0808438A:
    adds r1, r4, #0
    adds r1, #0x48
    ldrh r2, [r1]
    movs r3, #0
    ldrsh r0, [r1, r3]
    cmp r0, #0
    beq .L0808439C
    subs r0, r2, #1
    strh r0, [r1]
.L0808439C:
    adds r1, r4, #0
    adds r1, #0x58
    movs r0, #0
    strb r0, [r1]
    pop {r4}
    pop {r0}
    bx r0
    func_end func_0808436C

    thumb_func_start func_080843AC
func_080843AC: @ 0x080843AC
    push {r4, lr}
    adds r4, r0, #0
    ldr r0, .L080843D4 @ =0x08CC2A4C
    bl Proc_Find
    movs r1, #3
    bl Proc_Goto
    adds r0, r4, #0
    bl Proc_Break
    movs r0, #0
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080843D4: .4byte 0x08CC2A4C
    func_end func_080843AC

    thumb_func_start func_080843D8
func_080843D8: @ 0x080843D8
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    ldr r0, .L08084468 @ =0x08CC2AAC
    bl Proc_Find
    adds r6, r0, #0
    adds r5, r4, #0
    adds r5, #0x58
    ldrb r0, [r5]
    adds r0, #1
    strb r0, [r5]
    cmp r6, #0
    beq .L08084430
    adds r0, r4, #0
    adds r0, #0x54
    ldrb r3, [r5]
    movs r2, #2
    subs r2, r2, r3
    ldrb r0, [r0]
    adds r1, r0, #0
    muls r1, r2, r1
    adds r0, r4, #0
    adds r0, #0x56
    ldrb r0, [r0]
    muls r0, r3, r0
    adds r1, r1, r0
    lsrs r0, r1, #0x1f
    adds r1, r1, r0
    asrs r1, r1, #1
    adds r0, r4, #0
    adds r0, #0x55
    ldrb r0, [r0]
    muls r2, r0, r2
    adds r0, r4, #0
    adds r0, #0x57
    ldrb r0, [r0]
    muls r0, r3, r0
    adds r2, r2, r0
    lsrs r0, r2, #0x1f
    adds r2, r2, r0
    asrs r2, r2, #1
    adds r0, r6, #0
    bl func_08083434
.L08084430:
    ldrb r5, [r5]
    cmp r5, #2
    bne .L08084460
    adds r0, r4, #0
    adds r0, #0x56
    ldrb r0, [r0]
    lsrs r0, r0, #3
    adds r1, r4, #0
    adds r1, #0x54
    strb r0, [r1]
    adds r0, r4, #0
    adds r0, #0x57
    ldrb r0, [r0]
    lsrs r0, r0, #4
    adds r1, r0, #0
    cmp r0, #5
    bls .L08084454
    movs r1, #5
.L08084454:
    adds r0, r4, #0
    adds r0, #0x55
    strb r1, [r0]
    adds r0, r4, #0
    bl Proc_Break
.L08084460:
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    .align 2, 0
.L08084468: .4byte 0x08CC2AAC
    func_end func_080843D8

    thumb_func_start func_0808446C
func_0808446C: @ 0x0808446C
    push {lr}
    ldr r0, .L08084484 @ =0x08CC2A4C
    bl Proc_Find
    cmp r0, #0
    beq .L08084488
    adds r0, #0x38
    ldrb r0, [r0]
    cmp r0, #0
    bne .L08084488
    movs r0, #0
    b .L0808448A
    .align 2, 0
.L08084484: .4byte 0x08CC2A4C
.L08084488:
    movs r0, #1
.L0808448A:
    pop {r1}
    bx r1
    func_end func_0808446C

    thumb_func_start func_08084490
func_08084490: @ 0x08084490
    push {r4, r5, lr}
    adds r5, r0, #0
    ldr r4, .L08084500 @ =0x0203E6F4
    adds r0, r4, #0
    bl SetTextFont
    movs r0, #0
    bl SetTextFontGlyphs
    movs r0, #1
    bl SetTextFontGlyphs
    bl GetBoxTalkFlags
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    bne .L08084504
    adds r0, r4, #0
    adds r0, #0x18
    movs r1, #6
    bl Text_SetColor
    adds r0, r4, #0
    adds r0, #0x20
    movs r1, #6
    bl Text_SetColor
    adds r0, r4, #0
    adds r0, #0x28
    movs r1, #6
    bl Text_SetColor
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L08084522
    bl GetBoxTalkFlags
    movs r1, #0x20
    ands r1, r0
    cmp r1, #0
    bne .L08084522
    adds r0, r4, #0
    adds r0, #0x30
    movs r1, #6
    bl Text_SetColor
    adds r0, r4, #0
    adds r0, #0x38
    movs r1, #6
    bl Text_SetColor
    b .L08084522
    .align 2, 0
.L08084500: .4byte 0x0203E6F4
.L08084504:
    movs r4, #0
    b .L08084516
.L08084508:
    lsls r0, r4, #3
    ldr r1, .L080845A0 @ =0x0203E70C
    adds r0, r0, r1
    movs r1, #0
    bl Text_SetColor
    adds r4, #1
.L08084516:
    bl GetBoxTalkFlags
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x18
    cmp r4, r0
    blt .L08084508
.L08084522:
    movs r0, #0
    bl SetTextFont
    ldr r4, .L080845A4 @ =0x08CC2ACC
    adds r0, r4, #0
    bl Proc_EndEach
    adds r0, r4, #0
    movs r1, #3
    bl Proc_Start
    adds r4, r0, #0
    ldr r1, .L080845A8 @ =0x0203E6F4
    str r1, [r4, #0x30]
    adds r0, r1, #0
    adds r0, #0x18
    str r0, [r4, #0x34]
    adds r0, #8
    str r0, [r4, #0x38]
    adds r0, #8
    str r0, [r4, #0x3c]
    adds r0, #8
    str r0, [r4, #0x40]
    adds r0, #8
    str r0, [r4, #0x44]
    adds r1, r4, #0
    adds r1, #0x48
    movs r0, #0
    strh r0, [r1]
    ldr r0, [r5, #0x5c]
    bl DecodeMsg
    bl MsgExpand
    str r0, [r4, #0x2c]
    ldr r1, [r5, #0x2c]
    adds r0, r4, #0
    adds r0, #0x54
    strb r1, [r0]
    ldr r0, [r5, #0x30]
    adds r1, r4, #0
    adds r1, #0x55
    strb r0, [r1]
    bl func_0808446C
    lsls r0, r0, #0x18
    asrs r1, r0, #0x18
    cmp r1, #0
    beq .L080845AC
    bl GetTextPrintDelay
    adds r1, r4, #0
    adds r1, #0x4c
    strh r0, [r1]
    lsls r0, r0, #0x10
    movs r1, #0x80
    cmp r0, #0
    beq .L08084598
    movs r1, #1
.L08084598:
    adds r0, r4, #0
    adds r0, #0x4e
    strh r1, [r0]
    b .L080845BA
    .align 2, 0
.L080845A0: .4byte 0x0203E70C
.L080845A4: .4byte 0x08CC2ACC
.L080845A8: .4byte 0x0203E6F4
.L080845AC:
    adds r0, r4, #0
    adds r0, #0x4c
    strh r1, [r0]
    adds r1, r4, #0
    adds r1, #0x4e
    movs r0, #0x80
    strh r0, [r1]
.L080845BA:
    adds r1, r4, #0
    adds r1, #0x4a
    movs r0, #0
    strh r0, [r1]
    pop {r4, r5}
    pop {r0}
    bx r0
    func_end func_08084490

    thumb_func_start func_080845C8
func_080845C8: @ 0x080845C8
    push {r4, r5, r6, lr}
    adds r4, r0, #0
    adds r5, r1, #0
    adds r6, r2, #0
    ldr r0, .L080845FC @ =0x08CC2B6C
    movs r1, #3
    bl Proc_Start
    adds r1, r0, #0
    str r4, [r1, #0x5c]
    cmp r5, #0
    bge .L080845E2
    adds r5, #7
.L080845E2:
    asrs r0, r5, #3
    str r0, [r1, #0x2c]
    adds r0, r6, #0
    cmp r6, #0
    bge .L080845EE
    adds r0, #0xf
.L080845EE:
    asrs r0, r0, #4
    cmp r0, #5
    bgt .L08084600
    cmp r0, #0
    bge .L08084602
    movs r0, #0
    b .L08084602
    .align 2, 0
.L080845FC: .4byte 0x08CC2B6C
.L08084600:
    movs r0, #5
.L08084602:
    str r0, [r1, #0x30]
    pop {r4, r5, r6}
    pop {r0}
    bx r0
    func_end func_080845C8

    thumb_func_start func_0808460C
func_0808460C: @ 0x0808460C
    push {r4, lr}
    ldr r4, .L08084664 @ =0x0203E6F4
    adds r0, r4, #0
    bl SetTextFont
    bl GetBoxTalkFlags
    movs r1, #1
    ands r1, r0
    cmp r1, #0
    bne .L08084668
    adds r0, r4, #0
    adds r0, #0x18
    bl SpriteText_DrawBackground
    adds r0, r4, #0
    adds r0, #0x20
    bl SpriteText_DrawBackground
    adds r0, r4, #0
    adds r0, #0x28
    bl SpriteText_DrawBackground
    bl GetBoxTalkFlags
    movs r1, #0x10
    ands r1, r0
    cmp r1, #0
    beq .L08084686
    bl GetBoxTalkFlags
    movs r1, #0x20
    ands r1, r0
    cmp r1, #0
    bne .L08084686
    adds r0, r4, #0
    adds r0, #0x30
    bl SpriteText_DrawBackground
    adds r0, r4, #0
    adds r0, #0x38
    bl SpriteText_DrawBackground
    b .L08084686
    .align 2, 0
.L08084664: .4byte 0x0203E6F4
.L08084668:
    movs r4, #0
    b .L0808467A
.L0808466C:
    lsls r0, r4, #3
    ldr r1, .L080846A0 @ =0x0203E70C
    adds r0, r0, r1
    movs r1, #0
    bl SpriteText_DrawBackgroundExt
    adds r4, #1
.L0808467A:
    bl GetBoxTalkFlags
    lsls r0, r0, #0x10
    lsrs r0, r0, #0x18
    cmp r4, r0
    blt .L0808466C
.L08084686:
    ldr r0, .L080846A4 @ =0x08CC2ACC
    bl Proc_EndEach
    ldr r0, .L080846A8 @ =0x08CC2B6C
    bl Proc_EndEach
    movs r0, #0
    bl SetTextFont
    pop {r4}
    pop {r0}
    bx r0
    .align 2, 0
.L080846A0: .4byte 0x0203E70C
.L080846A4: .4byte 0x08CC2ACC
.L080846A8: .4byte 0x08CC2B6C
    func_end func_0808460C

    thumb_func_start StartNoBoxTalk
StartNoBoxTalk: @ 0x080846AC
    push {lr}
    ldr r0, .L080846BC @ =0x08CC2B84
    movs r1, #0
    bl Proc_Start
    pop {r0}
    bx r0
    .align 2, 0
.L080846BC: .4byte 0x08CC2B84
    func_end StartNoBoxTalk

    thumb_func_start func_080846C0
func_080846C0: @ 0x080846C0
    push {lr}
    ldr r0, .L080846D0 @ =0x08CC2B84
    bl Proc_Find
    cmp r0, #0
    bne .L080846D4
    movs r0, #0
    b .L080846D6
    .align 2, 0
.L080846D0: .4byte 0x08CC2B84
.L080846D4:
    movs r0, #1
.L080846D6:
    pop {r1}
    bx r1
    func_end func_080846C0

    thumb_func_start func_080846DC
func_080846DC: @ 0x080846DC
    push {lr}
    ldr r0, .L08084700 @ =0x08CC2A4C
    bl Proc_EndEach
    ldr r0, .L08084704 @ =0x08CC2B84
    bl Proc_EndEach
    ldr r0, .L08084708 @ =0x08CC2AAC
    bl Proc_EndEach
    ldr r0, .L0808470C @ =0x08CC2ACC
    bl Proc_EndEach
    ldr r0, .L08084710 @ =0x08CC2B6C
    bl Proc_EndEach
    pop {r0}
    bx r0
    .align 2, 0
.L08084700: .4byte 0x08CC2A4C
.L08084704: .4byte 0x08CC2B84
.L08084708: .4byte 0x08CC2AAC
.L0808470C: .4byte 0x08CC2ACC
.L08084710: .4byte 0x08CC2B6C
    func_end func_080846DC

    thumb_func_start func_08084714
func_08084714: @ 0x08084714
    cmp r0, #0
    bge .L08084724
    cmp r1, #0
    bge .L08084720
    movs r0, #0
    b .L0808472E
.L08084720:
    movs r0, #1
    b .L0808472E
.L08084724:
    cmp r1, #0
    blt .L0808472C
    movs r0, #3
    b .L0808472E
.L0808472C:
    movs r0, #2
.L0808472E:
    bx lr
    func_end func_08084714

    thumb_func_start func_08084730
func_08084730: @ 0x08084730
    push {r4, lr}
    ldr r2, .L0808475C @ =gBmSt
    movs r0, #0x14
    ldrsh r3, [r2, r0]
    lsls r3, r3, #4
    movs r1, #0xc
    ldrsh r0, [r2, r1]
    subs r0, #8
    subs r3, r3, r0
    movs r4, #0x16
    ldrsh r1, [r2, r4]
    lsls r1, r1, #4
    movs r4, #0xe
    ldrsh r0, [r2, r4]
    subs r0, #8
    subs r1, r1, r0
    cmp r3, #0x68
    bgt .L08084760
    cmp r1, #0x50
    bgt .L08084768
    movs r0, #0
    b .L0808476E
    .align 2, 0
.L0808475C: .4byte gBmSt
.L08084760:
    cmp r1, #0x50
    bgt .L0808476C
    movs r0, #1
    b .L0808476E
.L08084768:
    movs r0, #2
    b .L0808476E
.L0808476C:
    movs r0, #3
.L0808476E:
    pop {r4}
    pop {r1}
    bx r1
    func_end func_08084730
