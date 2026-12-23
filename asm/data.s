    .section ".data_0", "a"

    @ B8590C ... B92474

    .incbin "baserom.gba", 0xB8590C, 0xB8610C - 0xB8590C

    .global TextColorLutTable
TextColorLutTable:
    .incbin "baserom.gba", 0xB8610C, 0xB86140 - 0xB8610C

    .global ProcScr_TextPrint
ProcScr_TextPrint:
    .incbin "baserom.gba", 0xB86140, 0xB86150 - 0xB86140

    .global ProcScr_GreenTextColor
ProcScr_GreenTextColor:
    .incbin "baserom.gba", 0xB86150, 0xB896B0 - 0xB86150

    .global TextGlyphs_System
TextGlyphs_System:
    .incbin "baserom.gba", 0xB896B0, 0xB8B5B0 - 0xB896B0

    .global TextGlyphs_Talk
TextGlyphs_Talk:
    .incbin "baserom.gba", 0xB8B5B0, 0xB901B0 - 0xB8B5B0

    .global TextGlyphs_Special
TextGlyphs_Special:
    .incbin "baserom.gba", 0xB901B0, 0xB905B0 - 0xB901B0


    .section ".data_0_1", "a"

    .global gUnk_08B909BC
gUnk_08B909BC:
    .incbin "baserom.gba", 0xB909BC, 0xB909D4 - 0xB909BC

    .global ProcScr_Talk
ProcScr_Talk:
    .incbin "baserom.gba", 0xB909D4, 0xB90A04 - 0xB909D4

    .global gUnk_08B90A04
gUnk_08B90A04:
    .incbin "baserom.gba", 0xB90A04, 0xB90A0C - 0xB90A04

    .global gUnk_08B90A0C
gUnk_08B90A0C:
    .incbin "baserom.gba", 0xB90A0C, 0xB90A2C - 0xB90A0C

    .global gUnk_08B90A2C
gUnk_08B90A2C:
    .incbin "baserom.gba", 0xB90A2C, 0xB90A4C - 0xB90A2C

    .global gUnk_08B90A4C
gUnk_08B90A4C:
    .incbin "baserom.gba", 0xB90A4C, 0xB90A8C - 0xB90A4C

    .global gUnk_08B90A8C
gUnk_08B90A8C:
    .incbin "baserom.gba", 0xB90A8C, 0xB90ACC - 0xB90A8C

    .global gUnk_08B90ACC
gUnk_08B90ACC:
    .incbin "baserom.gba", 0xB90ACC, 0xB90AEC - 0xB90ACC

    .global gUnk_08B90AEC
gUnk_08B90AEC:
    .incbin "baserom.gba", 0xB90AEC, 0xB90AFC - 0xB90AEC

    .global gUnk_08B90AFC
gUnk_08B90AFC:
    .incbin "baserom.gba", 0xB90AFC, 0xB90B0C - 0xB90AFC

    .global gUnk_08B90B0C
gUnk_08B90B0C:
    .incbin "baserom.gba", 0xB90B0C, 0xB90B24 - 0xB90B0C

    .global gUnk_08B90B24
gUnk_08B90B24:
    .incbin "baserom.gba", 0xB90B24, 0xB90B4C - 0xB90B24

    .global gUnk_08B90B4C
gUnk_08B90B4C:
    .incbin "baserom.gba", 0xB90B4C, 0xB90B7C - 0xB90B4C

    .global gUnk_08B90B7C
gUnk_08B90B7C:
    .incbin "baserom.gba", 0xB90B7C, 0xB90B8C - 0xB90B7C

    .global gUnk_08B90B8C
gUnk_08B90B8C:
    .incbin "baserom.gba", 0xB90B8C, 0xB90B9C - 0xB90B8C

    .global gUnk_08B90B9C
gUnk_08B90B9C:
    .incbin "baserom.gba", 0xB90B9C, 0xB90BCC - 0xB90B9C

    .global gUnk_08B90BCC
gUnk_08B90BCC:
    .incbin "baserom.gba", 0xB90BCC, 0xB90BEC - 0xB90BCC

    .global gUnk_08B90BEC
gUnk_08B90BEC:
    .incbin "baserom.gba", 0xB90BEC, 0xB90C06 - 0xB90BEC

    .global gUnk_08B90C06
gUnk_08B90C06:
    .incbin "baserom.gba", 0xB90C06, 0xB90C68 - 0xB90C06

    .global data_0_1End
data_0_1End:


    .section ".data_0_2", "a"

    .incbin "baserom.gba", 0xB90C9C, 0xB90D88 - 0xB90C9C

    .global ProcScr_UnkEvt
ProcScr_UnkEvt:
    .incbin "baserom.gba", 0xB90D88, 0xB90DE8 - 0xB90D88

gUnk_08B90DE8:
    .incbin "baserom.gba", 0xB90DE8, 0xB92034 - 0xB90DE8


    .section ".data_0_3", "a"

    @ B928BC ... B92AF8
    .incbin "baserom.gba", 0xB928BC, 0xB92AF8 - 0xB928BC


    .data

    @ B92E70 ... CF0CD0
    .global dataStart
dataStart:
    .incbin "baserom.gba", 0xB92E70, 0xB92E88 - 0xB92E70

    .global gUnk_08B92E88
gUnk_08B92E88:
    .incbin "baserom.gba", 0xB92E88, 0xB92EB0 - 0xB92E88

    .global gUnitLut
gUnitLut:
    .incbin "baserom.gba", 0xB92EB0, 0x400

gUnk_08B932B0:
    .incbin "baserom.gba", 0xB932B0, 0xB93374 - 0xB932B0


    .section ".data_1", "a"

gUnk_08B935EC:
    .incbin "baserom.gba", 0xB935EC, 0xB93664 - 0xB935EC

    .global ProcUnk_08B93664
ProcUnk_08B93664:
    .incbin "baserom.gba", 0xB93664, 0xB9367C - 0xB93664

    .global ProcScr_ADJUSTSFROMXI
ProcScr_ADJUSTSFROMXI:
    .incbin "baserom.gba", 0xB9367C, 0xB9369C - 0xB9367C

gUnk_08B9369C:
    .incbin "baserom.gba", 0xB9369C, 0xB937AC - 0xB9369C

    .global ProcScr_BmMain_08B937AC
ProcScr_BmMain_08B937AC:
    .incbin "baserom.gba", 0xB937AC, 0xB937F4 - 0xB937AC

gUnk_08B937F4:
    .incbin "baserom.gba", 0xB937F4, 0xB9390C - 0xB937F4


    .section ".data_1_1", "a"

    .global ProcScr_BmMain_08B93ADC
ProcScr_BmMain_08B93ADC:
    .incbin "baserom.gba", 0xB93ADC, 0xB93B04 - 0xB93ADC

gUnk_B93B04:
    .incbin "baserom.gba", 0xB93B04, 0xB93D0C - 0xB93B04


    .section ".data_1_1_1", "a"

gUnk_08B93DA4:
    .incbin "baserom.gba", 0xB93DA4, 0xB94184 - 0xB93DA4


    .section ".data_1_1_2", "a"

    .incbin "baserom.gba", 0xB94194, 0xB9426C - 0xB94194


    .section ".data_1_1_3", "a"

    .incbin "baserom.gba", 0xB942B8, 0xB94578 - 0xB942B8

    .global ProcScr_UpdateTraps
ProcScr_UpdateTraps:
    .incbin "baserom.gba", 0xB94578, 0xB945C8 - 0xB94578

gUnk_08B945C8:
    .incbin "baserom.gba", 0xB945C8, 0xB95AAC - 0xB945C8

    .global gUnitActionMenuDef
gUnitActionMenuDef:
    .incbin "baserom.gba", 0xB95AAC, 0xB95AF4 - 0xB95AAC

    .global gMapMenuDef
gMapMenuDef:
    .incbin "baserom.gba", 0xB95AF4, 0xB96460 - 0xB95AF4

    .global ProcScr_SALLYCURSOR
ProcScr_SALLYCURSOR:
    .incbin "baserom.gba", 0xB96460, 0xB96998 - 0xB96460

gUnk_08B96998:
    .incbin "baserom.gba", 0xB96998, 0xB96BAC - 0xB96998

    .global ProcScr_BmMain_08B96BAC
ProcScr_BmMain_08B96BAC:
    .incbin "baserom.gba", 0xB96BAC, 0xB96C0C - 0xB96BAC

    .global ProcScr_BmMain_08B96C0C
ProcScr_BmMain_08B96C0C:
    .incbin "baserom.gba", 0xB96C0C, 0xB96C74 - 0xB96C0C

    .global ProcScr_BmMain_08B96C74
ProcScr_BmMain_08B96C74:
    .incbin "baserom.gba", 0xB96C74, 0xB96CCC - 0xB96C74

gUnk_08B96CCC:
    .incbin "baserom.gba", 0xB96CCC, 0xB96E80 - 0xB96CCC

    .global ProcScr_AiPhase
ProcScr_AiPhase:
    .incbin "baserom.gba", 0xB96E80, 0xB96EA8 - 0xB96E80

    .global ProcUnk_08B96EA8
ProcUnk_08B96EA8:
    .incbin "baserom.gba", 0xB96EA8, 0xB9A824 - 0xB96EA8

    .global gUiWindowFrameModelLut
gUiWindowFrameModelLut:
    .incbin "baserom.gba", 0xB9A824, 0xB9A830 - 0xB9A824

    .global gUiWindowFramePalLut
gUiWindowFramePalLut:
    .incbin "baserom.gba", 0xB9A830, 0xB9A840 - 0xB9A830

    .global gUiWindowFrameImgLut
gUiWindowFrameImgLut:
    .incbin "baserom.gba", 0xB9A840, 0xB9A850 - 0xB9A840

    .global gUiStatBarPalLut
gUiStatBarPalLut:
    .incbin "baserom.gba", 0xB9A850, 0xB9A860 - 0xB9A850

    .global Sprite_UiHand
Sprite_UiHand:
    .incbin "baserom.gba", 0xB9A860, 0xB9A868 - 0xB9A860

    .global sHandXOffsetLut
sHandXOffsetLut:
    .incbin "baserom.gba", 0xB9A868, 0xB9B28C - 0xB9A868


    .section ".data_1_2", "a"

    .incbin "baserom.gba", 0xB9B2DC, 0xBA4700 - 0xB9B2DC


    .section ".data_1_3", "a"

    .incbin "baserom.gba", 0xBA47D8, 0xBD9318 - 0xBA47D8


    .section ".data_1_4", "a"

    .incbin "baserom.gba", 0xBD95E0, 0xBDABA0 - 0xBD95E0

    .global AnimScr_EfxDragonDeadFallBody
AnimScr_EfxDragonDeadFallBody:
    .incbin "baserom.gba", 0xBDABA0, 0xBDAC58 - 0xBDABA0

    .global AnimScr_EkrDragonHead
AnimScr_EkrDragonHead:
    .incbin "baserom.gba", 0xBDAC58, 0xBDAC60 - 0xBDAC58

    .global AnimScr_EfxDragonDeadFallBody2
AnimScr_EfxDragonDeadFallBody2:
    .incbin "baserom.gba", 0xBDAC60, 0xBDACB0 - 0xBDAC60

    .global AnimScr_EfxDragonDeadFallHeadFx
AnimScr_EfxDragonDeadFallHeadFx:
    .incbin "baserom.gba", 0xBDACB0, 0xBDACBC - 0xBDACB0

    .global EkrBg3HfScrollingConf
EkrBg3HfScrollingConf:
    .incbin "baserom.gba", 0xBDACBC, 0xBDCE4C - 0xBDACBC

    .global gCharacterData
gCharacterData:
    .incbin "baserom.gba", 0xBDCE4C, 0xBE01B0 - 0xBDCE4C

    .global gClassData
gClassData:
    .incbin "baserom.gba", 0xBE01B0, 0xBE3888 - 0xBE01B0

    .global gUnk_08BE3888
gUnk_08BE3888:
    .incbin "baserom.gba", 0xBE3888, 0xBE3C16 - 0xBE3888

    .global MoveTable_Flying
MoveTable_Flying:
    .incbin "baserom.gba", 0xBE3C16, 0xBE3C98 - 0xBE3C16

    .global MoveTable_Ballista
MoveTable_Ballista:
    .incbin "baserom.gba", 0xBE3C98, 0xC96584 - 0xBE3C98

    .global FaceInfoTable
FaceInfoTable:
    .incbin "baserom.gba", 0xC96584, 0xC9A1C0 - 0xC96584

    .global AffinityBonuses
AffinityBonuses:
    .incbin "baserom.gba", 0xC9A1C0, 0xCA0448 - 0xC9A1C0

    .global gLynModeTransferList
gLynModeTransferList:
    .incbin "baserom.gba", 0xCA0448, 0xCA756C - 0xCA0448


    .section ".data_1_5", "a"

    .incbin "baserom.gba", 0xCA78DC, 0xCBFC74 - 0xCA78DC


    .section ".data_1_6", "a"

    .incbin "baserom.gba", 0xCBFCCC, 0xCC1198 - 0xCBFCCC

    .global ProcScr_NilsEpilogueIntro
ProcScr_NilsEpilogueIntro:
    .incbin "baserom.gba", 0xCC1198, 0xCC1208 - 0xCC1198

    .global ProcScr_NilsEpilogueOutro
ProcScr_NilsEpilogueOutro:
    .incbin "baserom.gba", 0xCC1208, 0xCC1280 - 0xCC1208

gUnk_08CC1280:
    .incbin "baserom.gba", 0xCC1280, 0xCC1B1C - 0xCC1280

    .global gUnk_08CC1B1C
gUnk_08CC1B1C:
    .incbin "baserom.gba", 0xCC1B1C, 0xCC1B50 - 0xCC1B1C

    .global gUnk_08CC1B50
gUnk_08CC1B50:
    .incbin "baserom.gba", 0xCC1B50, 0xCC1B84 - 0xCC1B50

    .global gUnk_08CC1B84
gUnk_08CC1B84:
    .incbin "baserom.gba", 0xCC1B84, 0xCC1BF0 - 0xCC1B84

    .global gUnk_08CC1BF0
gUnk_08CC1BF0:
    .incbin "baserom.gba", 0xCC1BF0, 0xCC1C5C - 0xCC1BF0


    .section ".data_1_7", "a"

    .incbin "baserom.gba", 0xCC20B4, 0xCC2140 - 0xCC20B4

    .global HelpInfo_StatScreenPersonalInfo_Pow
HelpInfo_StatScreenPersonalInfo_Pow:
    .incbin "baserom.gba", 0xCC2140, 0xCC231C - 0xCC2140

    .global HelpInfo_StatScreenItems_ItemA
HelpInfo_StatScreenItems_ItemA:
    .incbin "baserom.gba", 0xCC231C, 0xCC24C0 -0xCC231C

    .global HelpInfo_StatScreenWeaponExp_WExpA
HelpInfo_StatScreenWeaponExp_WExpA:
    .incbin "baserom.gba", 0xCC24C0, 0xCC2784 - 0xCC24C0

    .global gUnk_08CC2784
gUnk_08CC2784:
    .incbin "baserom.gba", 0xCC2784, 0xCC3B18 - 0xCC2784

    .global gBgConfig_PrepScreen
gBgConfig_PrepScreen:
    .incbin "baserom.gba", 0xCC3B18, 0xCC3B30 - 0xCC3B18


    .section ".data_1_8", "a"

    .incbin "baserom.gba", 0xCC49E4, 0xCE3B58 - 0xCC49E4


    .section ".data_1_9", "a"

    .incbin "baserom.gba", 0xCE3B5C, 0xCE3C0C - 0xCE3B5C


    .section ".data_1_10", "a"

    .incbin "baserom.gba", 0xCE3C24, 0xCE4314 - 0xCE3C24


    .section ".data_1_11", "a"

    .incbin "baserom.gba", 0xCE433C, 0xCE45C0 - 0xCE433C


    .section ".data_1_12", "a"

    .incbin "baserom.gba", 0xCE47AC, 0xCE480C - 0xCE47AC


    .section ".data_1_13", "a"

    .incbin "baserom.gba", 0xCE4CF8, 0xCE5E44 - 0xCE4CF8


    .section ".data_1_14", "a"

    .incbin "baserom.gba", 0xCE5E9C, 0xCE7768 - 0xCE5E9C

    .global ProcScr_StartWorldMapEvent
ProcScr_StartWorldMapEvent:
    .incbin "baserom.gba", 0xCE7768, 0xCEDEE4 - 0xCE7768

    .global ProcScr_Unk_08CEDEE4
ProcScr_Unk_08CEDEE4:
    .incbin "baserom.gba", 0xCEDEE4, 0xCEE084 - 0xCEDEE4

    .global ProcScr_Unk_08CEE084
ProcScr_Unk_08CEE084:
    .incbin "baserom.gba", 0xCEE084, 0xCEE0C4 - 0xCEE084

    .global ProcScr_Unk_08CEE0C4
ProcScr_Unk_08CEE0C4:
    .incbin "baserom.gba", 0xCEE0C4, 0xCEEF6C - 0xCEE0C4


    .section ".data_1_15", "a"

    .incbin "baserom.gba", 0xCEF074, 0xCEF10C - 0xCEF074

    .global ProcScr_OpeningSequence
ProcScr_OpeningSequence:
    .incbin "baserom.gba", 0xCEF10C, 0xCEFA40 - 0xCEF10C

    .global BmBgfxConf_GameTitle
BmBgfxConf_GameTitle:
    .incbin "baserom.gba", 0xCEFA40, 0xCF0214 - 0xCEFA40

    .global BmBgfxConf_DeadDragonFlame
BmBgfxConf_DeadDragonFlame:
    .incbin "baserom.gba", 0xCF0214, 0xCF09B8 - 0xCF0214

    .global BmBgfxConf_DragonFlame
BmBgfxConf_DragonFlame:
    .incbin "baserom.gba", 0xCF09B8, 0xCF0B8C - 0xCF09B8

    .global BmBgfxConf_IceCrystal
BmBgfxConf_IceCrystal:
    .incbin "baserom.gba", 0xCF0B8C, 0xCF0CD0 - 0xCF0B8C


    .section ".data_2", "a"

    @ this is more than just the .data section (starting with a bunch of garbage)
    @ I am very lazy

    @ CF6A94 ... 1000000

    .incbin "baserom.gba", 0xCF6A94, 0xE00008 - 0xCF6A94

    .global banim_data
banim_data:
    .incbin "baserom.gba", 0xE00008, 0xFC0008 - 0xE00008

    .global battle_terrain_table
battle_terrain_table:
    .incbin "baserom.gba", 0xFC0008, 0xFD8008 - 0xFC0008

    .global character_battle_animation_palette_table
character_battle_animation_palette_table:
    .incbin "baserom.gba", 0xFD8008, 0x1000000 - 0xFD8008
