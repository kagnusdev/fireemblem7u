    .section ".rodata"

    @ 0C5E50 ... 677370

    .incbin "baserom.gba", 0x0C5E50, 0x0C5EA4 - 0x0C5E50

    @ 0C5EA4
    .global Img_Icons
Img_Icons:
    .incbin "baserom.gba", 0x0C5EA4, 0x0CBEA4 - 0x0C5EA4
    .global Pal_Icons
Pal_Icons:
    .incbin "baserom.gba", 0x0CBEA4, 0x0CBEE4 - 0x0CBEA4

    .global Img_FactionMiniCard
Img_FactionMiniCard:
    .incbin "baserom.gba", 0x0CBEE4, 0x0CCCE4 - 0x0CBEE4

    .global Pal_FactionMiniCard
Pal_FactionMiniCard:
    .incbin "baserom.gba", 0x0CCCE4, 0x18C004 - 0x0CCCE4

    .global Img_DragonsGate
Img_DragonsGate:
    .incbin "baserom.gba", 0x18C004, 0x18F2D4 - 0x18C004

    .global Tsa_DragonsGate
Tsa_DragonsGate:
    .incbin "baserom.gba", 0x18F2D4, 0x18F7B0 - 0x18F2D4

    .global Pal_DragonsGate
Pal_DragonsGate:
    .incbin "baserom.gba", 0x18F7B0, 0x18F8B0 - 0x18F7B0

    .global Img_NilsInDragonsGate
Img_NilsInDragonsGate:
    .incbin "baserom.gba", 0x18F8B0, 0x18FC08 - 0x18F8B0

    .global Tsa_NilsInDragonsGate
Tsa_NilsInDragonsGate:
    .incbin "baserom.gba", 0x18FC08, 0x1900E4 - 0x18FC08

    .global Pal_NilsInDragonsGate
Pal_NilsInDragonsGate:
    .incbin "baserom.gba", 0x1900E4, 0x193DA0 - 0x1900E4

    .global gUnk_08193DA0
gUnk_08193DA0:
    .incbin "baserom.gba", 0x193DA0, 0x193DA4 - 0x193DA0

    .global rodata_sEnd
rodata_sEnd:

    .section ".rodata_1", "a"

    .incbin "baserom.gba", 0x193E20, 0x193E90 - 0x193E20

    .global Gfx_MiscUiGraphics
Gfx_MiscUiGraphics:
    .incbin "baserom.gba", 0x193E90, 0x19431C - 0x193E90

    .global Pal_MiscUiGraphics
Pal_MiscUiGraphics:
    .incbin "baserom.gba", 0x19431C, 0x19435C - 0x19431C

    .global Img_UiCursorHandTop
Img_UiCursorHandTop:
    .incbin "baserom.gba", 0x19435C, 0x194398 - 0x19435C

    .global Img_UiCursorHandBottom
Img_UiCursorHandBottom:
    .incbin "baserom.gba", 0x194398, 0x194674 - 0x194398

    .global Pal_Text
Pal_Text:
    .incbin "baserom.gba", 0x194674, 0x194714 - 0x194674

    .global Pal_08194714
Pal_08194714:
    .incbin "baserom.gba", 0x194714, 0x194734 - 0x194714

    .global Pal_GreenTextColors
Pal_GreenTextColors:
    .incbin "baserom.gba", 0x194734, 0x194754 - 0x194734

    .global gUnk_08194754
gUnk_08194754:
    .incbin "baserom.gba", 0x194754, 0x194774 - 0x194754

    .global gUnk_08194774
gUnk_08194774:
    .incbin "baserom.gba", 0x194774, 0x195680 - 0x194774

    .global Tsa_Unk_08195680
Tsa_Unk_08195680:
    .incbin "baserom.gba", 0x195680, 0x195738 - 0x195680

    .global Tsa_Unk_08195738
Tsa_Unk_08195738:
    .incbin "baserom.gba", 0x195738, 0x197CC8 - 0x195738

    .global Img_DragonFlameSmallFire
Img_DragonFlameSmallFire:
    .incbin "baserom.gba", 0x197CC8, 0x198164 - 0x197CC8

    .global Pal_DragonFlameSmallFire
Pal_DragonFlameSmallFire:
    .incbin "baserom.gba", 0x198164, 0x198838 - 0x198164

    .global SpriteConf_DragonFlameSmallFire
SpriteConf_DragonFlameSmallFire:
    .incbin "baserom.gba", 0x198838, 0x19D22C - 0x198838

    .global Img_EventSnowStormfx
Img_EventSnowStormfx:
    .incbin "baserom.gba", 0x19D22C, 0x19D6E4 - 0x19D22C

    .global Pal_EventSnowStormfx
Pal_EventSnowStormfx:
    .incbin "baserom.gba", 0x19D6E4, 0x19D724 - 0x19D6E4

    .global Tsa_EventSnowStormfx
Tsa_EventSnowStormfx:
    .incbin "baserom.gba", 0x19D724, 0x1A68FC - 0x19D724

    .global Img_FlameBreathfx
Img_FlameBreathfx:
    .incbin "baserom.gba", 0x1A68FC, 0x1A71C8 - 0x1A68FC

    .global Pal_FlameBreathfx
Pal_FlameBreathfx:
    .incbin "baserom.gba", 0x1A71C8, 0x1A71E8 - 0x1A71C8

    .global Tsa_FlameBreathfxR
Tsa_FlameBreathfxR:
    .incbin "baserom.gba", 0x1A71E8, 0x1A73A8 - 0x1A71E8

    .global Tsa_FlameBreathfxL
Tsa_FlameBreathfxL:
    .incbin "baserom.gba", 0x1A73A8, 0x1A755C - 0x1A73A8

    .global Pal_EventThunderfx
Pal_EventThunderfx:
    .incbin "baserom.gba", 0x1A755C, 0x1A757C - 0x1A755C

    .global Img_EventThunderfx1
Img_EventThunderfx1:
    .incbin "baserom.gba", 0x1A757C, 0x1A80E0 - 0x1A757C

    .global Img_EventThunderfx2
Img_EventThunderfx2:
    .incbin "baserom.gba", 0x1A80E0, 0x1A8A40 - 0x1A80E0

    .global Tsa_EventThunderfx1
Tsa_EventThunderfx1:
    .incbin "baserom.gba", 0x1A8A40, 0x1A8A80 - 0x1A8A40

    .global Tsa_EventThunderfx2
Tsa_EventThunderfx2:
    .incbin "baserom.gba", 0x1A8A80, 0x1A8B08 - 0x1A8A80

    .global Tsa_EventThunderfx3
Tsa_EventThunderfx3:
    .incbin "baserom.gba", 0x1A8B08, 0x1A8B90 - 0x1A8B08

    .global Tsa_EventThunderfx4
Tsa_EventThunderfx4:
    .incbin "baserom.gba", 0x1A8B90, 0x1A8BEC - 0x1A8B90

    .global Tsa_EventThunderfx5
Tsa_EventThunderfx5:
    .incbin "baserom.gba", 0x1A8BEC, 0x1A8CE4 - 0x1A8BEC

    .global Tsa_EventThunderfx6
Tsa_EventThunderfx6:
    .incbin "baserom.gba", 0x1A8CE4, 0x1A8DEC - 0x1A8CE4

    .global Tsa_EventThunderfx7
Tsa_EventThunderfx7:
    .incbin "baserom.gba", 0x1A8DEC, 0x1A8E7C - 0x1A8DEC

    .global Img_EventThunderfx3
Img_EventThunderfx3:
    .incbin "baserom.gba", 0x1A8E7C, 0x1A99CC - 0x1A8E7C

    .global Img_EventThunderfx4
Img_EventThunderfx4:
    .incbin "baserom.gba", 0x1A99CC, 0x1AA294 - 0x1A99CC

    .global Tsa_EventThunderfx8
Tsa_EventThunderfx8:
    .incbin "baserom.gba", 0x1AA294, 0x1AA3AC - 0x1AA294

    .global Tsa_EventThunderfx9
Tsa_EventThunderfx9:
    .incbin "baserom.gba", 0x1AA3AC, 0x1AA4C4 - 0x1AA3AC

    .global Tsa_EventThunderfx10
Tsa_EventThunderfx10:
    .incbin "baserom.gba", 0x1AA4C4, 0x1AA5E0 - 0x1AA4C4

    .global Tsa_EventThunderfx11
Tsa_EventThunderfx11:
    .incbin "baserom.gba", 0x1AA5E0, 0x1AA680 - 0x1AA5E0

    .global Img_NinianDispfx
Img_NinianDispfx:
    .incbin "baserom.gba", 0x1AA680, 0x1AA898 - 0x1AA680

    .global Pal_NinianDispfx
Pal_NinianDispfx:
    .incbin "baserom.gba", 0x1AA898, 0x1AA8B8 - 0x1AA898

    .global SpritAnim_NinianDispfx
SpritAnim_NinianDispfx:
    .incbin "baserom.gba", 0x1AA8B8, 0x1AB504 - 0x1AA8B8

    .global Pal_NinianDisp_081AB504
Pal_NinianDisp_081AB504:
    .incbin "baserom.gba", 0x1AB504, 0x1AB524 - 0x1AB504

    .global Img_NinianDisp_081AB524
Img_NinianDisp_081AB524:
    .incbin "baserom.gba", 0x1AB524, 0x1ABCD8 - 0x1AB524

    .global Img_NinianDisp_081ABCD8
Img_NinianDisp_081ABCD8:
    .incbin "baserom.gba", 0x1ABCD8, 0x1AC3A0 - 0x1ABCD8

    .global Tsa_NinianDisp_081AC3A0
Tsa_NinianDisp_081AC3A0:
    .incbin "baserom.gba", 0x1AC3A0, 0x1AC3D8 - 0x1AC3A0

    .global Tsa_NinianDisp_081AC3D8
Tsa_NinianDisp_081AC3D8:
    .incbin "baserom.gba", 0x1AC3D8, 0x1AC420 - 0x1AC3D8

    .global Tsa_NinianDisp_081AC420
Tsa_NinianDisp_081AC420:
    .incbin "baserom.gba", 0x1AC420, 0x1AC494 - 0x1AC420

    .global Tsa_NinianDisp_081AC494
Tsa_NinianDisp_081AC494:
    .incbin "baserom.gba", 0x1AC494, 0x1AC52C - 0x1AC494

    .global Tsa_NinianDisp_081AC52C
Tsa_NinianDisp_081AC52C:
    .incbin "baserom.gba", 0x1AC52C, 0x1AC5BC - 0x1AC52C

    .global Tsa_NinianDisp_081AC5BC
Tsa_NinianDisp_081AC5BC:
    .incbin "baserom.gba", 0x1AC5BC, 0x1AC63C - 0x1AC5BC

    .global Tsa_NinianDisp_081AC63C
Tsa_NinianDisp_081AC63C:
    .incbin "baserom.gba", 0x1AC63C, 0x1AC6B0 - 0x1AC63C

    .global Img_NinianDisp_081AC6B0
Img_NinianDisp_081AC6B0:
    .incbin "baserom.gba", 0x1AC6B0, 0x1AD0A4 - 0x1AC6B0

    .global Img_NinianDisp_081AD0A4
Img_NinianDisp_081AD0A4:
    .incbin "baserom.gba", 0x1AD0A4, 0x1AD9D0 - 0x1AD0A4

    .global Tsa_NinianDisp_081AD9D0
Tsa_NinianDisp_081AD9D0:
    .incbin "baserom.gba", 0x1AD9D0, 0x1ADA48 - 0x1AD9D0

    .global Tsa_NinianDisp_081ADA48
Tsa_NinianDisp_081ADA48:
    .incbin "baserom.gba", 0x1ADA48, 0x1ADAC8 - 0x1ADA48

    .global Tsa_NinianDisp_081ADAC8
Tsa_NinianDisp_081ADAC8:
    .incbin "baserom.gba", 0x1ADAC8, 0x1ADB54 - 0x1ADAC8

    .global Tsa_NinianDisp_081ADB54
Tsa_NinianDisp_081ADB54:
    .incbin "baserom.gba", 0x1ADB54, 0x1ADBF0 - 0x1ADB54

    .global Tsa_NinianDisp_081ADBF0
Tsa_NinianDisp_081ADBF0:
    .incbin "baserom.gba", 0x1ADBF0, 0x1ADCA0 - 0x1ADBF0

    .global Img_NinianDisp_081ADCA0
Img_NinianDisp_081ADCA0:
    .incbin "baserom.gba", 0x1ADCA0, 0x1AE774 - 0x1ADCA0

    .global Img_NinianDisp_081AE774
Img_NinianDisp_081AE774:
    .incbin "baserom.gba", 0x1AE774, 0x1AED08 - 0x1AE774

    .global Tsa_NinianDisp_081AED08
Tsa_NinianDisp_081AED08:
    .incbin "baserom.gba", 0x1AED08, 0x1AEDC8 - 0x1AED08

    .global Tsa_NinianDisp_081AEDC8
Tsa_NinianDisp_081AEDC8:
    .incbin "baserom.gba", 0x1AEDC8, 0x1AEE9C - 0x1AEDC8

    .global Tsa_NinianDisp_081AEE9C
Tsa_NinianDisp_081AEE9C:
    .incbin "baserom.gba", 0x1AEE9C, 0x1AEF38 - 0x1AEE9C

    .global Img_NinianDisp_081AEF38
Img_NinianDisp_081AEF38:
    .incbin "baserom.gba", 0x1AEF38, 0x1AF934 - 0x1AEF38

    .global Img_NinianDisp_081AF934
Img_NinianDisp_081AF934:
    .incbin "baserom.gba", 0x1AF934, 0x1B0044 - 0x1AF934

    .global Tsa_NinianDisp_081B0044
Tsa_NinianDisp_081B0044:
    .incbin "baserom.gba", 0x1B0044, 0x1B00FC - 0x1B0044

    .global Tsa_NinianDisp_081B00FC
Tsa_NinianDisp_081B00FC:
    .incbin "baserom.gba", 0x1B00FC, 0x1B01C4 - 0x1B00FC

    .global Tsa_NinianDisp_081B01C4
Tsa_NinianDisp_081B01C4:
    .incbin "baserom.gba", 0x1B01C4, 0x1B02A4 - 0x1B01C4

    .global Img_NinianDisp_081B02A4
Img_NinianDisp_081B02A4:
    .incbin "baserom.gba", 0x1B02A4, 0x1B0B38 - 0x1B02A4

    .global Img_NinianDisp_081B0B38
Img_NinianDisp_081B0B38:
    .incbin "baserom.gba", 0x1B0B38, 0x1B0EE8 - 0x1B0B38

    .global Tsa_NinianDisp_081B0EE8
Tsa_NinianDisp_081B0EE8:
    .incbin "baserom.gba", 0x1B0EE8, 0x1B0F78 - 0x1B0EE8

    .global Tsa_NinianDisp_081B0F78
Tsa_NinianDisp_081B0F78:
    .incbin "baserom.gba", 0x1B0F78, 0x1B1038 - 0x1B0F78

    .global Tsa_NinianDisp_081B1038
Tsa_NinianDisp_081B1038:
    .incbin "baserom.gba", 0x1B1038, 0x1B93C8 - 0x1B1038

    .global Img_DragonGateFlame
Img_DragonGateFlame:
    .incbin "baserom.gba", 0x1B93C8, 0x1B9790 - 0x1B93C8

    .global Pal_DragonGateFlame
Pal_DragonGateFlame:
    .incbin "baserom.gba", 0x1B9790, 0x1B97B0 - 0x1B9790

    .global Tsa_DragonGateFlame
Tsa_DragonGateFlame:
    .incbin "baserom.gba", 0x1B97B0, 0x1B98C8 - 0x1B97B0

    .global Pal_QuintessenceFx
Pal_QuintessenceFx:
    .incbin "baserom.gba", 0x1B98C8, 0x1B98E8 - 0x1B98C8

    .global Tsa_QuintessenceFx
Tsa_QuintessenceFx:
    .incbin "baserom.gba", 0x1B98E8, 0x1BAC1C - 0x1B98E8

    .global Img_SwingSword
Img_SwingSword:
    .incbin "baserom.gba", 0x1BAC1C, 0x1BAFD4 - 0x1BAC1C

    .global Pal_SwingSword
Pal_SwingSword:
    .incbin "baserom.gba", 0x1BAFD4, 0x1BB1D4 - 0x1BAFD4

    .global Tsa_SwingSword
Tsa_SwingSword:
    .incbin "baserom.gba", 0x1BB1D4, 0x1BB310 - 0x1BB1D4

    .global Img_DragonGateLight
Img_DragonGateLight:
    .incbin "baserom.gba", 0x1BB310, 0x1BC744 - 0x1BB310

    .global Pal_DragonGateLight
Pal_DragonGateLight:
    .incbin "baserom.gba", 0x1BC744, 0x1BC764 - 0x1BC744

    .global Pal_DragonGateLightForMixing
Pal_DragonGateLightForMixing:
    .incbin "baserom.gba", 0x1BC764, 0x1BC784 - 0x1BC764

    .global Tsa_DragonGateLight
Tsa_DragonGateLight:
    .incbin "baserom.gba", 0x1BC784, 0x1BCB1C - 0x1BC784

    .global Img_DragonGateDragon
Img_DragonGateDragon:
    .incbin "baserom.gba", 0x1BCB1C, 0x1BD758 - 0x1BCB1C

    .global Pal_DragonGateDragon
Pal_DragonGateDragon:
    .incbin "baserom.gba", 0x1BD758, 0x1BD958 - 0x1BD758

    .global Tsa_DragonGateDragon
Tsa_DragonGateDragon:
    .incbin "baserom.gba", 0x1BD958, 0x1BDAEC - 0x1BD958

    .global Img_NinianReturnToHuman
Img_NinianReturnToHuman:
    .incbin "baserom.gba", 0x1BDAEC, 0x1BEFE4 - 0x1BDAEC

    .global Img_EventDragonsSpritefx1
Img_EventDragonsSpritefx1:
    .incbin "baserom.gba", 0x1BEFE4, 0x1C07B4 - 0x1BEFE4

    .global gUnk_081C07B4
gUnk_081C07B4:
    .incbin "baserom.gba", 0x1C07B4, 0x1C0DE0 - 0x1C07B4

    .global Img_EventDragonsSpritefx2
Img_EventDragonsSpritefx2:
    .incbin "baserom.gba", 0x1C0DE0, 0x1C1ED0 - 0x1C0DE0

    .global gUnk_081C1ED0
gUnk_081C1ED0:
    .incbin "baserom.gba", 0x1C1ED0, 0x1C2340 - 0x1C1ED0

    .global Img_DragonFlameImpact
Img_DragonFlameImpact:
    .incbin "baserom.gba", 0x1C2340, 0x1C23C8 - 0x1C2340

    .global Pal_DragonFlameImpact
Pal_DragonFlameImpact:
    .incbin "baserom.gba", 0x1C23C8, 0x1C25C8 - 0x1C23C8

    .global Tsa_DragonFlameImpact
Tsa_DragonFlameImpact:
    .incbin "baserom.gba", 0x1C25C8, 0x1C3368 - 0x1C25C8

    .global Img_MineFx
Img_MineFx:
    .incbin "baserom.gba", 0x1C3368, 0x1C34DC - 0x1C3368

    .global SpritAnim_MineFx
SpritAnim_MineFx:
    .incbin "baserom.gba", 0x1C34DC, 0x1C3570 - 0x1C34DC

    .global Pal_MineFx
Pal_MineFx:
    .incbin "baserom.gba", 0x1C3570, 0x1C3590 - 0x1C3570

    .global Img_OneYearLater
Img_OneYearLater:
    .incbin "baserom.gba", 0x1C3590, 0x1C39A4 - 0x1C3590

    .global Pal_OneYearLater
Pal_OneYearLater:
    .incbin "baserom.gba", 0x1C39A4, 0x1C39C4 - 0x1C39A4

    .global Tsa_OneYearLater
Tsa_OneYearLater:
    .incbin "baserom.gba", 0x1C39C4, 0x1C3AC0 - 0x1C39C4

    .global TacticianAffins
TacticianAffins:
    .incbin "baserom.gba", 0x1C3AC0, 0x1C3B6C - 0x1C3AC0


    .section ".rodata_1_2", "a"

    .incbin "baserom.gba", 0x1C3B74, 0x1C3C68 - 0x1C3B74


    .section ".rodata_1_2_1", "a"

    .incbin "baserom.gba", 0x1C3CB8, 0x1C3CC0 - 0x1C3CB8


    .section ".rodata_1_2_2", "a"

    .incbin "baserom.gba", 0x1C3CEC, 0x1C8184 - 0x1C3CEC

    .global Pal_LinkArenaMuralBackground
Pal_LinkArenaMuralBackground:
    .incbin "baserom.gba", 0x1C8184, 0x1D581C - 0x1C8184

    .global gUiItemHoverModel
gUiItemHoverModel:
    .incbin "baserom.gba", 0x1D581C, 0x1D60F0 - 0x1D581C

    .global Pal_UiWindowFrame1
Pal_UiWindowFrame1:
    .incbin "baserom.gba", 0x1D60F0, 0x1D7B80 - 0x1D60F0

    .global gUnk_081D7B80
gUnk_081D7B80:
    .incbin "baserom.gba", 0x1D7B80, 0x1D7DD4 - 0x1D7B80

    .global gUnk_081D7DD4
gUnk_081D7DD4:
    .incbin "baserom.gba", 0x1D7DD4, 0x1D7E54 - 0x1D7DD4

    .global Img_SysGrayBox
Img_SysGrayBox:
    .incbin "baserom.gba", 0x1D7E54, 0x1D856C - 0x1D7E54


    .section ".rodata_1_3", "a"

    .incbin "baserom.gba", 0x1D85A4, 0x1D8654 - 0x1D85A4

    .global TsaConf_BanimTmA1
TsaConf_BanimTmA1:
    .incbin "baserom.gba", 0x1D8654, 0x1D86EC - 0x1D8654

    .global TsaConf_BanimTmA2
TsaConf_BanimTmA2:
    .incbin "baserom.gba", 0x1D86EC, 0x1D8784 - 0x1D86EC

    .global TsaConf_BanimTmA3
TsaConf_BanimTmA3:
    .incbin "baserom.gba", 0x1D8784, 0x1D881C - 0x1D8784

    .global TsaConf_BanimTmA4
TsaConf_BanimTmA4:
    .incbin "baserom.gba", 0x1D881C, 0x1D97D0 - 0x1D881C

    .global Pal_EkrDragon
Pal_EkrDragon:
    .incbin "baserom.gba", 0x1D97D0, 0x1E9792 - 0x1D97D0

    .global FrameLut_EfxDrsmmoya
FrameLut_EfxDrsmmoya:
    .incbin "baserom.gba", 0x1E9792, 0x2B49EC - 0x1E9792

    .global Tsa_EfxDrsmmoyaBgRight1
Tsa_EfxDrsmmoyaBgRight1:
    .incbin "baserom.gba", 0x2B49EC, 0x2B5798 - 0x2B49EC

    .global Tsa_EfxDrsmmoyaBgRight2
Tsa_EfxDrsmmoyaBgRight2:
    .incbin "baserom.gba", 0x2B5798, 0x2B694C - 0x2B5798

    .global Tsa_EfxDrsmmoyaBgRight3
Tsa_EfxDrsmmoyaBgRight3:
    .incbin "baserom.gba", 0x2B694C, 0x2B7834 - 0x2B694C

    .global Tsa_EfxDrsmmoyaBgRight4
Tsa_EfxDrsmmoyaBgRight4:
    .incbin "baserom.gba", 0x2B7834, 0x2B83B4 - 0x2B7834

    .global Pal_EfxDrsmmoyaBg
Pal_EfxDrsmmoyaBg:
    .incbin "baserom.gba", 0x2B83B4, 0x2B83D4 - 0x2B83B4

    .global Tsa_EfxDrsmmoyaBgLeft1
Tsa_EfxDrsmmoyaBgLeft1:
    .incbin "baserom.gba", 0x2B83D4, 0x2B8490 - 0x2B83D4

    .global Tsa_EfxDrsmmoyaBgLeft2
Tsa_EfxDrsmmoyaBgLeft2:
    .incbin "baserom.gba", 0x2B8490, 0x2B8568 - 0x2B8490

    .global Tsa_EfxDrsmmoyaBgLeft3
Tsa_EfxDrsmmoyaBgLeft3:
    .incbin "baserom.gba", 0x2B8568, 0x2B8668 - 0x2B8568

    .global Tsa_EfxDrsmmoyaBgLeft4
Tsa_EfxDrsmmoyaBgLeft4:
    .incbin "baserom.gba", 0x2B8668, 0x2B8794 - 0x2B8668

    .global Tsa_EfxDrsmmoyaBgLeft5
Tsa_EfxDrsmmoyaBgLeft5:
    .incbin "baserom.gba", 0x2B8794, 0x2B88EC - 0x2B8794

    .global Tsa_EfxDrsmmoyaBgLeft6
Tsa_EfxDrsmmoyaBgLeft6:
    .incbin "baserom.gba", 0x2B88EC, 0x2B8A68 - 0x2B88EC

    .global Tsa_EfxDrsmmoyaBgLeft7
Tsa_EfxDrsmmoyaBgLeft7:
    .incbin "baserom.gba", 0x2B8A68, 0x2B8BE4 - 0x2B8A68

    .global Tsa_EfxDrsmmoyaBgLeft8
Tsa_EfxDrsmmoyaBgLeft8:
    .incbin "baserom.gba", 0x2B8BE4, 0x2B8D44 - 0x2B8BE4

    .global Tsa_EfxDrsmmoyaBgLeft9
Tsa_EfxDrsmmoyaBgLeft9:
    .incbin "baserom.gba", 0x2B8D44, 0x2B8E94 - 0x2B8D44

    .global Tsa_EfxDrsmmoyaBgLeft10
Tsa_EfxDrsmmoyaBgLeft10:
    .incbin "baserom.gba", 0x2B8E94, 0x2B8FD0 - 0x2B8E94

    .global Tsa_EfxDrsmmoyaBgLeft11
Tsa_EfxDrsmmoyaBgLeft11:
    .incbin "baserom.gba", 0x2B8FD0, 0x2B90F8 - 0x2B8FD0

    .global Tsa_EfxDrsmmoyaBgLeft12
Tsa_EfxDrsmmoyaBgLeft12:
    .incbin "baserom.gba", 0x2B90F8, 0x2B920C - 0x2B90F8

    .global Tsa_EfxDrsmmoyaBgLeft13
Tsa_EfxDrsmmoyaBgLeft13:
    .incbin "baserom.gba", 0x2B920C, 0x2DE598 - 0x2B920C

    .global FrameLut_EkrDragonWingFlashingNormalAtk
FrameLut_EkrDragonWingFlashingNormalAtk:
    .incbin "baserom.gba", 0x2DE598, 0x2DE5AA - 0x2DE598

    .global FrameLut_EkrDragonWingFlashingCriticalAtk
FrameLut_EkrDragonWingFlashingCriticalAtk:
    .incbin "baserom.gba", 0x2DE5AA, 0x2DE6A4 - 0x2DE5AA

    .global FrameLut_EkrDragonFlashingWingObjNormalAtk
FrameLut_EkrDragonFlashingWingObjNormalAtk:
    .incbin "baserom.gba", 0x2DE6A4, 0x2DE6AA - 0x2DE6A4

    .global FrameLut_EkrDragonFlashingWingObjCriticalAtk
FrameLut_EkrDragonFlashingWingObjCriticalAtk:
    .incbin "baserom.gba", 0x2DE6AA, 0x2DE7A4 - 0x2DE6AA

    .global FrameLut_EkrDragon_082DE7A4
FrameLut_EkrDragon_082DE7A4:
    .incbin "baserom.gba", 0x2DE7A4, 0x2DE7AA - 0x2DE7A4

    .global FrameLut_EkrDragon_082DE7AA
FrameLut_EkrDragon_082DE7AA:
    .incbin "baserom.gba", 0x2DE7AA, 0x2DE7BC - 0x2DE7AA

    .global FrameLut_EkrDragon_082DE7BC
FrameLut_EkrDragon_082DE7BC:
    .incbin "baserom.gba", 0x2DE7BC, 0x2DE7CE - 0x2DE7BC

    .global FrameLut_EkrDragon_082DE7CE
FrameLut_EkrDragon_082DE7CE:
    .incbin "baserom.gba", 0x2DE7CE, 0x2DE7E8 - 0x2DE7CE

    .global Img_EkrDragon_082DE7E8
Img_EkrDragon_082DE7E8:
    .incbin "baserom.gba", 0x2DE7E8, 0x2E0FEC - 0x2DE7E8

    .global Pals_EkrDragonFlashingWingBg
Pals_EkrDragonFlashingWingBg:
    .incbin "baserom.gba", 0x2E0FEC, 0x2E10CC - 0x2E0FEC

    .global Tsa_EkrDragon_DragonTail
Tsa_EkrDragon_DragonTail:
    .incbin "baserom.gba", 0x2E10CC, 0x2E1218 - 0x2E10CC

    .global Tsa_EkrDragon_MainBg
Tsa_EkrDragon_MainBg:
    .incbin "baserom.gba", 0x2E1218, 0x2E14FC - 0x2E1218

    .global Tsa_EkrDragon_082E14FC
Tsa_EkrDragon_082E14FC:
    .incbin "baserom.gba", 0x2E14FC, 0x2E17A4 - 0x2E14FC

    .global Tsa_EkrDragon_082E17A4
Tsa_EkrDragon_082E17A4:
    .incbin "baserom.gba", 0x2E17A4, 0x2E1A30 - 0x2E17A4

    .global Img_EkrDragonTunkFace
Img_EkrDragonTunkFace:
    .incbin "baserom.gba", 0x2E1A30, 0x2E2910 - 0x2E1A30

    .global Img_EkrDragonBark
Img_EkrDragonBark:
    .incbin "baserom.gba", 0x2E2910, 0x2E35CC - 0x2E2910

    .global Img_EfxDragonDeadFallHead
Img_EfxDragonDeadFallHead:
    .incbin "baserom.gba", 0x2E35CC, 0x2E4064 - 0x2E35CC

    .global Pal_EkrDragonHead
Pal_EkrDragonHead:
    .incbin "baserom.gba", 0x2E4064, 0x2E4084 - 0x2E4064

    .global Pals_EkrDragonFlashingWingObj
Pals_EkrDragonFlashingWingObj:
    .incbin "baserom.gba", 0x2E4084, 0x2E4164 - 0x2E4084

    .global Img_EkrDragonFireBg3
Img_EkrDragonFireBg3:
    .incbin "baserom.gba", 0x2E4164, 0x2E4B54 - 0x2E4164

    .global Pal_EkrDragonFireBg3
Pal_EkrDragonFireBg3:
    .incbin "baserom.gba", 0x2E4B54, 0x2E4B74 - 0x2E4B54

    .global Tsa_EkrDragonFireBg3
Tsa_EkrDragonFireBg3:
    .incbin "baserom.gba", 0x2E4B74, 0x2E4D30 - 0x2E4B74

    .global Img_EkrDragonFireBG2
Img_EkrDragonFireBG2:
    .incbin "baserom.gba", 0x2E4D30, 0x2E589C - 0x2E4D30

    .global Pal_EkrDragonFireBG2
Pal_EkrDragonFireBG2:
    .incbin "baserom.gba", 0x2E589C, 0x2E58BC - 0x2E589C

    .global Tsa_EkrDragonFireBG2
Tsa_EkrDragonFireBG2:
    .incbin "baserom.gba", 0x2E58BC, 0x3FBD34 - 0x2E58BC

    .global gUnk_083FBD34
gUnk_083FBD34:
    .incbin "baserom.gba", 0x3FBD34, 0x3FBDDC - 0x3FBD34

    .global gUnk_083FBDDC
gUnk_083FBDDC:
    .incbin "baserom.gba", 0x3FBDDC, 0x3FBE80 - 0x3FBDDC

    .global gUnk_083FBE80
gUnk_083FBE80:
    .incbin "baserom.gba", 0x3FBE80, 0x3FBEDC - 0x3FBE80

    .global gUnk_083FBEDC
gUnk_083FBEDC:
    .incbin "baserom.gba", 0x3FBEDC, 0x3FBF30 - 0x3FBEDC

    .global gUnk_083FBF30
gUnk_083FBF30:
    .incbin "baserom.gba", 0x3FBF30, 0x3FBF80 - 0x3FBF30

    .global gUnk_083FBF80
gUnk_083FBF80:
    .incbin "baserom.gba", 0x3FBF80, 0x3FBFD0 - 0x3FBF80

    .global gUnk_083FBFD0
gUnk_083FBFD0:
    .incbin "baserom.gba", 0x3FBFD0, 0x3FC91C - 0x3FBFD0


    .section ".rodata_1_4", "a"

    .incbin "baserom.gba", 0x3FC924, 0x3FC994 - 0x3FC924


    .section ".rodata_1_5", "a"

    .global Tsa_StatScreen_083FC9FC
Tsa_StatScreen_083FC9FC:
    .incbin "baserom.gba", 0x3FC9FC, 0x3FCA4C - 0x3FC9FC

    .global Tsa_StatScreenPage0
Tsa_StatScreenPage0:
    .incbin "baserom.gba", 0x3FCA4C, 0x3FCAC0 - 0x3FCA4C

    .global Tsa_Statscreen_Pag1_083FCAC0
Tsa_Statscreen_Pag1_083FCAC0:
    .incbin "baserom.gba", 0x3FCAC0, 0x3FCB30 - 0x3FCAC0

    .global Tsa_StatScreen_083FCB30
Tsa_StatScreen_083FCB30:
    .incbin "baserom.gba", 0x3FCB30, 0x3FCBAC - 0x3FCB30

    .global Pal_StatScreenFaceDefault
Pal_StatScreenFaceDefault:
    .incbin "baserom.gba", 0x3FCBAC, 0x3FCBCC - 0x3FCBAC

    .global Pal_StatScreenFaceGeneric
Pal_StatScreenFaceGeneric:
    .incbin "baserom.gba", 0x3FCBCC, 0x3FCBEC - 0x3FCBCC

    .global Img_StatScreen_083FCBEC
Img_StatScreen_083FCBEC:
    .incbin "baserom.gba", 0x3FCBEC, 0x3FCC90 - 0x3FCBEC

    .global Img_StatScreen_083FCC90
Img_StatScreen_083FCC90:
    .incbin "baserom.gba", 0x3FCC90, 0x3FCE0C - 0x3FCC90

    .global Pal_StatScreen_083FCE0C
Pal_StatScreen_083FCE0C:
    .incbin "baserom.gba", 0x3FCE0C, 0x3FCE2C - 0x3FCE0C

    .global Tsa_Statscreen_Pag1_083FCE2C
Tsa_Statscreen_Pag1_083FCE2C:
    .incbin "baserom.gba", 0x3FCE2C, 0x3FCE68 - 0x3FCE2C

    .global Tsa_Statscreen_Pag1_083FCE68
Tsa_Statscreen_Pag1_083FCE68:
    .incbin "baserom.gba", 0x3FCE68, 0x3FCE8C - 0x3FCE68

    .global Img_StatScreen_083FCE8C
Img_StatScreen_083FCE8C:
    .incbin "baserom.gba", 0x3FCE8C, 0x3FD4C4 - 0x3FCE8C

    .global Pals_StatScreen_Title
Pals_StatScreen_Title:
    .incbin "baserom.gba", 0x3FD4C4, 0x3FD5C4 - 0x3FD4C4

    .global Tsa_Statscreen_083FD5C4
Tsa_Statscreen_083FD5C4:
    .incbin "baserom.gba", 0x3FD5C4, 0x3FD62C - 0x3FD5C4

    .global Tsa_StatScreen_083FD62C
Tsa_StatScreen_083FD62C:
    .incbin "baserom.gba", 0x3FD62C, 0x3FDA1C - 0x3FD62C

    .global Img_LimitViewSquares
Img_LimitViewSquares:
    .incbin "baserom.gba", 0x3FDA1C, 0x3FDC9C - 0x3FDA1C

    .global Img_LimitViewSquareFull
Img_LimitViewSquareFull:
    .incbin "baserom.gba", 0x3FDC9C, 0x3FDD1C - 0x3FDC9C

    .global Pal_LimitViewBlue
Pal_LimitViewBlue:
    .incbin "baserom.gba", 0x3FDD1C, 0x3FDD7C - 0x3FDD1C

    .global Pal_LimitViewRed
Pal_LimitViewRed:
    .incbin "baserom.gba", 0x3FDD7C, 0x3FDDDC - 0x3FDD7C

    .global Pal_LimitViewGreen
Pal_LimitViewGreen:
    .incbin "baserom.gba", 0x3FDDDC, 0x3FE2F8 - 0x3FDDDC

    .global Pal_083FE2F8
Pal_083FE2F8:
    .incbin "baserom.gba", 0x3FE2F8, 0x3FE438 - 0x3FE2F8

    .global Pal_083FE438
Pal_083FE438:
    .incbin "baserom.gba", 0x3FE438, 0x3FE578 - 0x3FE438

    .global Img_ChapterIntroMotif
Img_ChapterIntroMotif:
    .incbin "baserom.gba", 0x3FE578, 0x3FF538 - 0x3FE578

    .global Tm_ChapterIntroMotif
Tm_ChapterIntroMotif:
    .incbin "baserom.gba", 0x3FF538, 0x3FF760 - 0x3FF538

    .global Pal_ChapterIntroMotif
Pal_ChapterIntroMotif:
    .incbin "baserom.gba", 0x3FF760, 0x3FF780 - 0x3FF760

    .global Img_ChapterIntroFog
Img_ChapterIntroFog:
    .incbin "baserom.gba", 0x3FF780, 0x401404 - 0x3FF780

    .global Pal_ChapterIntroFog
Pal_ChapterIntroFog:
    .incbin "baserom.gba", 0x401404, 0x4017F4 - 0x401404

    .global Img_ChapterTitleBG
Img_ChapterTitleBG:
    .incbin "baserom.gba", 0x4017F4, 0x401C2C - 0x4017F4

    .global Img_ChapterTitle_08401C2C
Img_ChapterTitle_08401C2C:
    .incbin "baserom.gba", 0x401C2C, 0x40213C - 0x401C2C

    .global Tsa_ChapterTitle_0840213C
Tsa_ChapterTitle_0840213C:
    .incbin "baserom.gba", 0x40213C, 0x402230 - 0x40213C

    .global Pal_08402230
Pal_08402230:
    .incbin "baserom.gba", 0x402230, 0x40260C - 0x402230

    .global gUnk_0840260C
gUnk_0840260C:
    .incbin "baserom.gba", 0x40260C, 0x403A48 - 0x40260C

    .global Img_SysBlackBox
Img_SysBlackBox:
    .incbin "baserom.gba", 0x403A48, 0x4049A0 - 0x403A48

    .global gStatScreenPersonalInfoLabelsInfo
gStatScreenPersonalInfoLabelsInfo:
    .incbin "baserom.gba", 0x4049A0, 0x404A60 - 0x4049A0

    .global gStatScreenEquipmentLabelsInfo
gStatScreenEquipmentLabelsInfo:
    .incbin "baserom.gba", 0x404A60, 0x404B60 - 0x404A60


    .section ".rodata_1_6", "a"

    .global Pal_08404BBC
Pal_08404BBC:
    .incbin "baserom.gba", 0x404BBC, 0x404BDC - 0x404BBC

    .global Img_08404BDC
Img_08404BDC:
    .incbin "baserom.gba", 0x404BDC, 0x4050D8 - 0x404BDC

    .global Tsa_084050D8
Tsa_084050D8:
    .incbin "baserom.gba", 0x4050D8, 0x405690 - 0x4050D8

    .global Img_MenuScrollBar
Img_MenuScrollBar:
    .incbin "baserom.gba", 0x405690, 0x405734 - 0x405690

    .global Pal_MenuScrollBar
Pal_MenuScrollBar:
    .incbin "baserom.gba", 0x405734, 0x405EC4 - 0x405734

    .global Img_PrepScreenTitle
Img_PrepScreenTitle:
    .incbin "baserom.gba", 0x405EC4, 0x40624C - 0x405EC4

    .global Pal_SysBrownBox
Pal_SysBrownBox:
    .incbin "baserom.gba", 0x40624C, 0x4062AC - 0x40624C

    .global SpriteAnim_084062AC
SpriteAnim_084062AC:
    .incbin "baserom.gba", 0x4062AC, 0x406528 - 0x4062AC

    .global Img_PrepWindow
Img_PrepWindow:
    .incbin "baserom.gba", 0x406528, 0x406D50 - 0x406528

    .global Pal_08406D50
Pal_08406D50:
    .incbin "baserom.gba", 0x406D50, 0x406DF0 - 0x406D50

    .global Pal_08406DF0
Pal_08406DF0:
    .incbin "baserom.gba", 0x406DF0, 0x406E90 - 0x406DF0

    .global Pal_08406E90
Pal_08406E90:
    .incbin "baserom.gba", 0x406E90, 0x406F30 - 0x406E90

    .global Pal_08406F30
Pal_08406F30:
    .incbin "baserom.gba", 0x406F30, 0x407354 - 0x406F30

    .global TSA_08407354
TSA_08407354:
    .incbin "baserom.gba", 0x407354, 0x40736C - 0x407354

    .global TSA_0840736C
TSA_0840736C:
    .incbin "baserom.gba", 0x40736C, 0x4073AC - 0x40736C

    .global TSA_084073AC
TSA_084073AC:
    .incbin "baserom.gba", 0x4073AC, 0x407440 - 0x4073AC

    .global Img_PrepMuralBackground
Img_PrepMuralBackground:
    .incbin "baserom.gba", 0x407440, 0x40C7CE - 0x407440

    .global TsaConfig_PrepMuralBackground
TsaConfig_PrepMuralBackground:
    .incbin "baserom.gba", 0x40C7CE, 0x40D130 - 0x40C7CE

    .global Pal_PrepMuralBackground
Pal_PrepMuralBackground:
    .incbin "baserom.gba", 0x40D130, 0x40D150 - 0x40D130

    .global gUnk_0840D150
gUnk_0840D150:
    .incbin "baserom.gba", 0x40D150, 0x40D224 - 0x40D150

    .global gUnk_0840D224
gUnk_0840D224:
    .incbin "baserom.gba", 0x40D224, 0x40DCE4 - 0x40D224

    .global gUnk_0840DCE4
gUnk_0840DCE4:
    .incbin "baserom.gba", 0x40DCE4, 0x40DD24 - 0x40DCE4

    .global Pal_0840DD24
Pal_0840DD24:
    .incbin "baserom.gba", 0x40DD24, 0x40DDA4 - 0x40DD24

    .global Img_PrepAtMenuUpfx
Img_PrepAtMenuUpfx:
    .incbin "baserom.gba", 0x40DDA4, 0x40E058 - 0x40DDA4

    .global Pal_PrepAtMenuUpfx
Pal_PrepAtMenuUpfx:
    .incbin "baserom.gba", 0x40E058, 0x40E078 - 0x40E058

    .global Pal_PrepScreenTitleSprites
Pal_PrepScreenTitleSprites:
    .incbin "baserom.gba", 0x40E078, 0x40E098 - 0x40E078

    .global Img_PrepTextShadow
Img_PrepTextShadow:
    .incbin "baserom.gba", 0x40E098, 0x40E0C0 - 0x40E098

    .global Img_PrepScreenTitleSprites
Img_PrepScreenTitleSprites:
    .incbin "baserom.gba", 0x40E0C0, 0x40F238 - 0x40E0C0

    .global Img_SysBrownBox
Img_SysBrownBox:
    .incbin "baserom.gba", 0x40F238, 0x40F374 - 0x40F238


    .section ".rodata_1_7", "a"

    .incbin "baserom.gba", 0x40F384, 0x40F430 - 0x40F384


    .section ".rodata_1_8", "a"

    .incbin "baserom.gba", 0x40F438, 0x40F9A0 - 0x40F438

    .global Pal_SaveMenuBackground
Pal_SaveMenuBackground:
    .incbin "baserom.gba", 0x40F9A0, 0x40FA00 - 0x40F9A0

    .global Tsa_SaveMenuBackground
Tsa_SaveMenuBackground:
    .incbin "baserom.gba", 0x40FA00, 0x40FEB4 - 0x40FA00

    .global Img_SpinRotation
Img_SpinRotation:
    .incbin "baserom.gba", 0x40FEB4, 0x411F34 - 0x40FEB4

    .global Tsa_SpinRotation
Tsa_SpinRotation:
    .incbin "baserom.gba", 0x411F34, 0x4138F0 - 0x411F34

    .global Pal_SaveMenuWindow
Pal_SaveMenuWindow:
    .incbin "baserom.gba", 0x4138F0, 0x414940 - 0x4138F0

    .global Img_ModeSelect_Sprites
Img_ModeSelect_Sprites:
    .incbin "baserom.gba", 0x414940, 0x4150C0 - 0x414940

    .global Pal_084150C0
Pal_084150C0:
    .incbin "baserom.gba", 0x4150C0, 0x4150E0 - 0x4150C0

    .global Tsa_ModeSelect_Menu
Tsa_ModeSelect_Menu:
    .incbin "baserom.gba", 0x4150E0, 0x415594 - 0x4150E0

    .global Img_ModeSelect_Menu
Img_ModeSelect_Menu:
    .incbin "baserom.gba", 0x415594, 0x415AA0 - 0x415594

    .global Pal_ModeSelect_Menu
Pal_ModeSelect_Menu:
    .incbin "baserom.gba", 0x415AA0, 0x415AC0 - 0x415AA0

    .global Tsa_08415AC0
Tsa_08415AC0:
    .incbin "baserom.gba", 0x415AC0, 0x415BE8 - 0x415AC0

    .global Img_08415BE8
Img_08415BE8:
    .incbin "baserom.gba", 0x415BE8, 0x415CB0 - 0x415BE8

    .global Img_08415CB0
Img_08415CB0:
    .incbin "baserom.gba", 0x415CB0, 0x415DC4 - 0x415CB0

    .global Img_08415DC4
Img_08415DC4:
    .incbin "baserom.gba", 0x415DC4, 0x415E04 - 0x415DC4

    .global Img_08415E04
Img_08415E04:
    .incbin "baserom.gba", 0x415E04, 0x415E54 - 0x415E04

    .global Img_08415E54
Img_08415E54:
    .incbin "baserom.gba", 0x415E54, 0x415F14 - 0x415E54

    .global Img_08415F14
Img_08415F14:
    .incbin "baserom.gba", 0x415F14, 0x415FF0 - 0x415F14

    .global Img_08415FF0
Img_08415FF0:
    .incbin "baserom.gba", 0x415FF0, 0x41601C - 0x415FF0

    .global Img_0841601C
Img_0841601C:
    .incbin "baserom.gba", 0x41601C, 0x416058 - 0x41601C

    .global Img_08416058
Img_08416058:
    .incbin "baserom.gba", 0x416058, 0x416118 - 0x416058

    .global Img_08416118
Img_08416118:
    .incbin "baserom.gba", 0x416118, 0x4161F4 - 0x416118

    .global Img_084161F4
Img_084161F4:
    .incbin "baserom.gba", 0x4161F4, 0x416220 - 0x4161F4

    .global Img_08416220
Img_08416220:
    .incbin "baserom.gba", 0x416220, 0x41625C - 0x416220

    .global Pal_ModeSelect_Sprites
Pal_ModeSelect_Sprites:
    .incbin "baserom.gba", 0x41625C, 0x41627C - 0x41625C

    .global Pal_TactInfoBg
Pal_TactInfoBg:
    .incbin "baserom.gba", 0x41627C, 0x41629C - 0x41627C

    .global Img_TactInfoBg
Img_TactInfoBg:
    .incbin "baserom.gba", 0x41629C, 0x418818 - 0x41629C

    .global Tsa_TactInfoBg
Tsa_TactInfoBg:
    .incbin "baserom.gba", 0x418818, 0x418DA8 - 0x418818


    .section ".rodata_1_9", "a"

    .incbin "baserom.gba", 0x418E18, 0x418E44 - 0x418E18

    .global Img_MuralBackground
Img_MuralBackground:
    .incbin "baserom.gba", 0x418E44, 0x41E2D8 - 0x418E44

    .global Pal_MuralBackground
Pal_MuralBackground:
    .incbin "baserom.gba", 0x41E2D8, 0x425478 - 0x41E2D8

    .global Img_CandleFlame
Img_CandleFlame:
    .incbin "baserom.gba", 0x425478, 0x425558 - 0x425478

    .global Pal_CandleFlame
Pal_CandleFlame:
    .incbin "baserom.gba", 0x425558, 0x425578 - 0x425558

    .global Tsa_CandleFlame
Tsa_CandleFlame:
    .incbin "baserom.gba", 0x425578, 0x425B20 - 0x425578

    .global Pal_CandleFlameMix_08425B20
Pal_CandleFlameMix_08425B20:
    .incbin "baserom.gba", 0x425B20, 0x425C20 - 0x425B20

    .global Pal_ZephielEpilogue_08425C20
Pal_ZephielEpilogue_08425C20:
    .incbin "baserom.gba", 0x425C20, 0x5499B4 - 0x425C20

    .global Pal_CandleFlameMix_085499B4
Pal_CandleFlameMix_085499B4:
    .incbin "baserom.gba", 0x5499B4, 0x54F180 - 0x5499B4

    .global Pal_ZephielEpilogue_0854F180
Pal_ZephielEpilogue_0854F180:
    .incbin "baserom.gba", 0x54F180, 0x5E9B2C - 0x54F180

    .global Pal_TitleFlameIdle
Pal_TitleFlameIdle:
    .incbin "baserom.gba", 0x5E9B2C, 0x66AB28 - 0x5E9B2C

    .global Pal_TitleTextShadow
Pal_TitleTextShadow:
    .incbin "baserom.gba", 0x66AB28, 0x66AB48 - 0x66AB28

    .global Img_TitleTextShadow
Img_TitleTextShadow:
    .incbin "baserom.gba", 0x66AB48, 0x66ADEC - 0x66AB48

    .global Tsa_TitleTextShadow
Tsa_TitleTextShadow:
    .incbin "baserom.gba", 0x66ADEC, 0x66AF6C - 0x66ADEC

    .global Pal_TitleBg
Pal_TitleBg:
    .incbin "baserom.gba", 0x66AF6C, 0x66AF8C - 0x66AF6C

    .global Img_TitleBg
Img_TitleBg:
    .incbin "baserom.gba", 0x66AF8C, 0x66EDC0 - 0x66AF8C

    .global Tsa_TitleBg
Tsa_TitleBg:
    .incbin "baserom.gba", 0x66EDC0, 0x66F274 - 0x66EDC0

    .global Pal_TitleAxe
Pal_TitleAxe:
    .incbin "baserom.gba", 0x66F274, 0x66F294 - 0x66F274

    .global Img_TitleAxe
Img_TitleAxe:
    .incbin "baserom.gba", 0x66F294, 0x66FB1C - 0x66F294

    .global Tsa_TitleAxe
Tsa_TitleAxe:
    .incbin "baserom.gba", 0x66FB1C, 0x66FCE0 - 0x66FB1C

    .global Pal_TitleSprites
Pal_TitleSprites:
    .incbin "baserom.gba", 0x66FCE0, 0x66FD80 - 0x66FCE0

    .global Img_TitleSprites
Img_TitleSprites:
    .incbin "baserom.gba", 0x66FD80, 0x672570 - 0x66FD80

    .global SpriteAnim_TitleText
SpriteAnim_TitleText:
    .incbin "baserom.gba", 0x672570, 0x676E04 - 0x672570

    .global Pal_TitleTextFlame
Pal_TitleTextFlame:
    .incbin "baserom.gba", 0x676E04, 0x676E24 - 0x676E04

    .global Img_TitleTextFlame
Img_TitleTextFlame:
    .incbin "baserom.gba", 0x676E24, 0x6771DC - 0x676E24

    .global Tsa_TitleTextFlame
Tsa_TitleTextFlame:
    .incbin "baserom.gba", 0x6771DC, 0x6772EC - 0x6771DC


    .section ".rodata_1_10", "a"

    .incbin "baserom.gba", 0x677304, 0x677370 - 0x677304


    .section ".rodata_2", "a"

    @ 677648 ... B855DC

    .incbin "baserom.gba", 0x677648, 0xB855DC - 0x677648
