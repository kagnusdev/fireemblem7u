OUTPUT_ARCH(arm)
ENTRY(_start)

MEMORY
{
    EWRAM (w!x)  : ORIGIN = 0x02000000, LENGTH = 256K
    IWRAM (w!x)  : ORIGIN = 0x03000000, LENGTH = 32K
    ROM   (x)    : ORIGIN = 0x08000000, LENGTH = 32M
}

__text_start            =       ORIGIN(ROM);
__ewram_start           =       ORIGIN(EWRAM);
__iwram_start           =       ORIGIN(IWRAM);

/* TODO: dump */
gMusicPlayerTable = 0x0869D668;
gSongTable = 0x0869D6E0;
MsgHuffNodes = 0x08B7D71C;
MsgHuffRoot = 0x08B808A8;

gpKeySt = 0x08B857F8;
gEventCmdTable = 0x08B90E48;
gBackgroundTable = 0x08B91588;
ProcScr_EventWaitForMu = 0x08B91A08;
UnitInfo_Dummy = 0x08B91A18;
ProcScr_EventFlashCursor = 0x08B91A38;
ProcScr_EventCursor = 0x08B91A50;
ProcScr_MoveCamera = 0x08B92E38;

gMsgTable = 0x08B808AC;
gActionSt = 0x0203A85C;

gNumMusicPlayers = 9;
gMaxLines = 0;

SECTIONS
{
    ROM __text_start : ALIGN(4)
    {
        src/crt0.o(.text);
        src/armfunc.o(.text);
        src/main.o(.text);
        src/interrupt.o(.text);
        src/random.o(.text);
        src/hardware.o(.text);
        src/move-data.o(.text);
        src/oam.o(.text);
        src/sound.o(.text);
        src/ram-funcs.o(.text);
        src/proc.o(.text);
        src/icon.o(.text);
        asm/debug-text.o(.text);
        src/text.o(.text);
        src/anime.o(.text);
        src/sprite.o(.text);
        src/face.o(.text);
        src/talk.o(.text);
        src/talk-advance.o(.text);
        src/event.o(.text);
        asm/event-engine.o(.text);
        src/eventscr.o(.text);
        asm/eventscr.o(.text);
        asm/eventscr-080101CC.o(.text);
        src/eventscr_snowstormfx.o(.text);
        src/eventscr_thunderfx.o(.text);
        src/eventscr_niniandisp.o(.text);
        src/eventscr_screenflashfx.o(.text);
        src/eventscr_fadefx.o(.text);
        src/eventscr_spriteanim.o(.text);
        src/sprite-anim.o(.text);
        src/game-ctrl.o(.text);
        src/msg.o(.text);
        asm/utils.o(.text);
        src/bm.o(.text);
        asm/items.o(.text);
        src/unit.o(.text);
        asm/map.o(.text);
        asm/mapwork.o(.text);
        asm/debug-menu.o(.text);
        src/player-phase.o(.text);
        asm/bmfx.o(.text);
        src/bmfx-chapterintrofx.o(.text);
        asm/bmfx_080200D8.o(.text);
        src/bmfx-swingsword.o(.text);
        src/bmfx-minefx.o(.text);
        src/bmfx-niniantransform.o(.text);
        asm/map-menu.o(.text);
        src/faction.o(.text);
        src/gold.o(.text);
        asm/target-sel.o(.text);
        asm/unit-sprite.o(.text);
        src/support.o(.text);
        asm/item-use.o(.text);
        src/battle.o(.text);
        asm/trade-menu.o(.text);
        asm/trap.o(.text);
        asm/item-action.o(.text);
        asm/bmio.o(.text);

        asm/code1.o(.text);
        asm/code-ai.o(.text);
        asm/code-sio.o(.text);
        src/ui.o(.text);
        asm/ui-menu.o(.text);
        asm/map-sel.o(.text);
        asm/banim-ekrbattle.o(.text);
        asm/banim-ekrgauge.o(.text);
        asm/banim-efxbattle.o(.text);
        asm/code-banim1.o(.text);
        src/banim-main.o(.text);
        src/banim-mainutils.o(.text);
        asm/code-banim.o(.text);
        src/banim-efxdrsmmoya.o(.text);
        asm/code-banim-08063FE0.o(.text);
        src/banim-ekrdragon.o(.text);
        src/banim-ekrdragonfx.o(.text);
        asm/code-banim2.o(.text);
        asm/mu.o(.text);
        asm/mapanim.o(.text);
        asm/scanline.o(.text);
        asm/eventcall.o(.text);
        src/eventcall_quakefx.o(.text);
        src/eventcall_dragongate.o(.text);
        src/eventcall_dragonflamefx.o(.text);
        src/eventcall_zephielepilogue.o(.text);
        src/quintessence-fx.o(.text);
        src/eventcall_unittornout.o(.text);
        src/eventcall_flamebreath.o(.text);
        src/eventcall_icecrystal.o(.text);
        asm/eventcallfx.o(.text);
        src/eventcall_firedragonsprite.o(.text);
        src/eventcall_0807ED78.o(.text);
        src/statscreenfx.o(.text);
        src/statscreen-util.o(.text);
        src/statscreen.o(.text);
        src/statscreen-helpbox.o(.text);
        src/chapter-title.o(.text);
        asm/helpbox.o(.text);
        asm/mapui.o(.text);
        src/sioerror.o(.text);
        asm/sioerror.o(.text);
        asm/chapter-status.o(.text);
        asm/cgtext.o(.text);
        asm/unitlistscreen.o(.text);
        src/prepscreen.o(.text);
        src/preputil_atmenuitem.o(.text);
        src/preputil_unitlist.o(.text);
        src/prep_atmenu.o(.text);
        asm/prep_atmenu.o(.text);
        src/prepscreenfx.o(.text);
        src/prep_menu.o(.text);
        src/prep_menuscroll.o(.text);
        src/prep_bgscroll.o(.text);
        src/prep_sallycir.o(.text);
        src/prep_utils.o(.text);
        asm/prep_utils.o(.text);
        src/prep_itemscreen.o(.text);
        asm/prep_itemscreen.o(.text);
        src/prep_unitselect.o(.text);
        asm/prep_unitselect.o(.text);
        asm/prep_itemtrade.o(.text);
        asm/prep_itemuse.o(.text);
        src/prep_itemusemind.o(.text);
        asm/prep_itemsupply.o(.text);
        asm/prep_itemlist.o(.text);
        asm/prep_itemsell.o(.text);
        asm/prep_fortune.o(.text);
        asm/prep_8099358.o(.text);
        asm/prep_uisupport.o(.text);
        asm/prep.o(.text);
        src/save_core.o(.text);
        asm/save.o(.text);
        src/savemenu.o(.text);
        asm/savemenu.o(.text);
        src/savedraw.o(.text);
        asm/savedraw.o(.text);
        src/savedrawfx.o(.text);
        asm/savedrawfx.o(.text);
        asm/savemenu_difficulty.o(.text);
        src/savemenu_tactician.o(.text);
        asm/savemenu_tactician.o(.text);
        src/savemenu_modeselect.o(.text);
        src/scrolling_util.o(.text);
        src/cursor-hand.o(.text);
        src/spinning_arrow.o(.text);
        src/sysutil.o(.text);
        asm/code_080AAAA8.o(.text);
        src/lord-select.o(.text);
        asm/code_080AEF00.o(.text);
        src/titlescreen.o(.text);
        src/opanim_scanline.o(.text);
        asm/opanim_scanline.o(.text);
        src/opanim.o(.text);
        asm/opanim.o(.text);
        src/m4a_1.o(.text);
        src/m4a.o(.text);
        src/gbasvc.o(.text);
        src/gbasram.o(.text);
        *libgcc.a:_ashldi3.o(.text);
        *libgcc.a:_call_via_rX.o(.text);
        *libgcc.a:_divsi3.o(.text);
        *libgcc.a:_dvmd_tls.o(.text);
        *libgcc.a:_modsi3.o(.text);
        *libgcc.a:_muldi3.o(.text);
        *libgcc.a:_udivsi3.o(.text);
        *libgcc.a:_umodsi3.o(.text);
        *libc.a:memcpy.o(.text);
        *libc.a:memset.o(.text);
        *libc.a:sprintf.o(.text);
        *libc.a:strcpy.o(.text);
        *libc.a:strlen.o(.text);
        *libc.a:strstr.o(.text);
        *libc.a:vfprintf.o(.text);
        *libc.a:vsprintf.o(.text);
        *libc.a:wsetup.o(.text);
        *libc.a:dtoa.o(.text);
        *libc.a:fflush.o(.text);
        *libc.a:findfp.o(.text);
        *libc.a:freer.o(.text);
        *libc.a:fvwrite.o(.text);
        *libc.a:fwalk.o(.text);
        *libc.a:locale.o(.text);
        *libc.a:makebuf.o(.text);
        *libc.a:mallocr.o(.text);
        *libc.a:mbtowc_r.o(.text);
        *libc.a:memchr.o(.text);
        *libc.a:memmove.o(.text);
        *libc.a:mlock.o(.text);
        *libc.a:mprec.o(.text);
        *libc.a:s_isinf.o(.text);
        *libc.a:s_isnan.o(.text);
        *libc.a:sbrkr.o(.text);
        *libc.a:stdio.o(.text);
        *libc.a:strcmp.o(.text);
        *libc.a:syscalls.o(.text);
        *libc.a:writer.o(.text);
        *libc.a:callocr.o(.text);
        *libc.a:closer.o(.text);
        *libc.a:errno.o(.text);
        *libc.a:fstatr.o(.text);
        *libc.a:libcfunc.o(.text);
        *libc.a:lseekr.o(.text);
        *libc.a:readr.o(.text);
        *libgcc.a:dp-bit.o(.text);
        *libgcc.a:fp-bit.o(.text);
        *libgcc.a:_lshrdi3.o(.text);
        *libgcc.a:_negdi2.o(.text);

        *(fake_glue);

        . = ALIGN(4); src/main.o(.rodata);
        . = ALIGN(4); src/interrupt.o(.rodata);
        . = ALIGN(4); src/random.o(.rodata);
        . = ALIGN(4); src/hardware.o(.rodata);
        . = ALIGN(4); src/move-data.o(.rodata);
        . = ALIGN(4); src/oam.o(.rodata);
        . = ALIGN(4); src/sound.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata);
        . = ALIGN(4); src/face.o(.rodata);
        . = ALIGN(4); src/talk.o(.rodata);
        . = ALIGN(4); src/msg.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1);
        . = ALIGN(4); src/unit.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_2);
        . = ALIGN(4); src/bmfx-swingsword.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_2_1);
        . = ALIGN(4); src/support.o(.rodata);
        . = ALIGN(4); src/battle.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_2_2);
        . = ALIGN(4); src/banim-mainutils.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_3);
        . = ALIGN(4); src/banim-efxdrsmmoya.o(.rodata);
        . = ALIGN(4); src/eventcall_flamebreath.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_4);
        . = ALIGN(4); src/eventcall_firedragonsprite.o(.rodata);
        . = ALIGN(4); src/eventcall_0807ED78.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_5);
        . = ALIGN(4); src/statscreenfx.o(.rodata);
        . = ALIGN(4); src/statscreen-util.o(.rodata);
        . = ALIGN(4); src/statscreen.o(.rodata);
        . = ALIGN(4); src/chapter-title.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_6);
        . = ALIGN(4); src/prepscreen.o(.rodata);
        . = ALIGN(4); src/prep_atmenu.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_7);
        . = ALIGN(4); src/save_core.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_8);
        . = ALIGN(4); src/savemenu_tactician.o(.rodata);
        . = ALIGN(4); src/savemenu_modeselect.o(.rodata);
        . = ALIGN(4); src/sysutil.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_9);
        . = ALIGN(4); src/titlescreen.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_1_10);
        . = ALIGN(4); src/m4a.o(.rodata);
        . = ALIGN(4); asm/rodata.o(.rodata_2);
        . = ALIGN(4); *libc.a:vfprintf.o(.rodata);
        . = ALIGN(4); *libc.a:dtoa.o(.rodata);
        . = ALIGN(4); *libc.a:impure.o(.rodata);
        . = ALIGN(4); *libc.a:locale.o(.rodata);
        . = ALIGN(4); *libc.a:mprec.o(.rodata);
        . = ALIGN(4); *libc.a:syscalls.o(.rodata);

        . = ALIGN(4); src/hardware.o(.data);
        . = ALIGN(4); src/sound.o(.data);
        . = ALIGN(4); src/proc.o(.data);
        . = ALIGN(4); asm/data.o(.data_0);
        . = ALIGN(4); src/sprite.o(.data);
        . = ALIGN(4); src/face.o(.data);
        . = ALIGN(4); src/talk.o(.data);
        . = ALIGN(4); asm/data.o(.data_0_1);
        . = ALIGN(4); src/talk-advance.o(.data);
        . = ALIGN(4); src/event.o(.data);
        . = ALIGN(4); asm/data.o(.data_0_2);
        . = ALIGN(4); src/eventscr_snowstormfx.o(.data);
        . = ALIGN(4); src/eventscr_thunderfx.o(.data);
        . = ALIGN(4); src/eventscr_niniandisp.o(.data);
        . = ALIGN(4); src/eventscr_screenflashfx.o(.data);
        . = ALIGN(4); src/eventscr_fadefx.o(.data);
        . = ALIGN(4); src/eventscr_spriteanim.o(.data);
        . = ALIGN(4); src/sprite-anim.o(.data);
        . = ALIGN(4); src/game-ctrl.o(.data);
        . = ALIGN(4); src/msg.o(.data);
        . = ALIGN(4); asm/data.o(.data_0_3);
        . = ALIGN(4); src/bm.o(.data);
        . = ALIGN(4); asm/data.o(.data);
        . = ALIGN(4); src/player-phase.o(.data);
        . = ALIGN(4); asm/data.o(.data_1);
        . = ALIGN(4); src/bmfx-chapterintrofx.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_1);
        . = ALIGN(4); src/bmfx-swingsword.o(.data);
        . = ALIGN(4); src/bmfx-minefx.o(.data);
        . = ALIGN(4); src/bmfx-niniantransform.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_1_1);
        . = ALIGN(4); src/support.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_1_2);
        . = ALIGN(4); src/battle.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_1_3);
        . = ALIGN(4); src/banim-mainutils.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_2);
        . = ALIGN(4); src/banim-efxdrsmmoya.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_3);
        . = ALIGN(4); src/banim-ekrdragon.o(.data);
        . = ALIGN(4); src/banim-ekrdragonfx.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_4);
        . = ALIGN(4); src/eventcall_quakefx.o(.data);
        . = ALIGN(4); src/eventcall_dragongate.o(.data);
        . = ALIGN(4); src/eventcall_dragonflamefx.o(.data);
        . = ALIGN(4); src/eventcall_zephielepilogue.o(.data);
        . = ALIGN(4); src/quintessence-fx.o(.data);
        . = ALIGN(4); src/eventcall_unittornout.o(.data);
        . = ALIGN(4); src/eventcall_flamebreath.o(.data);
        . = ALIGN(4); src/eventcall_icecrystal.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_5);
        . = ALIGN(4); src/eventcall_firedragonsprite.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_6);
        . = ALIGN(4); src/statscreenfx.o(.data);
        . = ALIGN(4); src/statscreen-util.o(.data);
        . = ALIGN(4); src/statscreen.o(.data);
        . = ALIGN(4); src/statscreen-helpbox.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_7);
        . = ALIGN(4); src/prepscreen.o(.data);
        . = ALIGN(4); src/prep_atmenu.o(.data);
        . = ALIGN(4); src/prepscreenfx.o(.data);
        . = ALIGN(4); src/prep_menu.o(.data);
        . = ALIGN(4); src/prep_menuscroll.o(.data);
        . = ALIGN(4); src/prep_bgscroll.o(.data);
        . = ALIGN(4); src/prep_sallycir.o(.data);
        . = ALIGN(4); src/prep_utils.o(.data);
        . = ALIGN(4); src/prep_itemscreen.o(.data);
        . = ALIGN(4); src/prep_unitselect.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_8);
        . = ALIGN(4); src/save_core.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_9);
        . = ALIGN(4); src/savemenu.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_10);
        . = ALIGN(4); src/savedrawfx.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_11);
        . = ALIGN(4); src/savemenu_tactician.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_12);
        . = ALIGN(4); src/savemenu_modeselect.o(.data);
        . = ALIGN(4); src/cursor-hand.o(.data);
        . = ALIGN(4); src/spinning_arrow.o(.data);
        . = ALIGN(4); src/sysutil.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_13);
        . = ALIGN(4); src/lord-select.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_14);
        . = ALIGN(4); src/titlescreen.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_15);
        . = ALIGN(4); src/opanim.o(.data);
        . = ALIGN(4); asm/data.o(.data_1_16);
        . = ALIGN(4); src/sio_link_loader.o(.data);

        /* libc */
        . = ALIGN(4); *libc.a:impure.o(.data);
        . = ALIGN(4); *libc.a:locale.o(.data);
        . = ALIGN(4); *libc.a:mallocr.o(.data);

        /* garbage first then banim */
        . = ALIGN(4); asm/data.o(.data_2);
    }

    IWRAM __iwram_start (NOLOAD) : ALIGN(4)
    {
        . = ALIGN(4); src/random.o(.bss);
        . = ALIGN(4); src/hardware.o(.bss);
        . = ALIGN(4); src/oam.o(.bss);
        . = ALIGN(4); src/sound.o(.bss);
        . = ALIGN(4); src/talk.o(.bss);
        . = 0x000110;
        . = ALIGN(4); src/sprite-anim.o(.bss);
        . = 0x002258;
        . = ALIGN(4); src/gbasram.o(.bss);
        . = ALIGN(4); *libc.a:syscalls.o(.bss);
        . = ALIGN(4); *libgcc.a:dp-bit.o(.bss);
        . = ALIGN(4); *libgcc.a:fp-bit.o(.bss);
        . = ALIGN(4); *(bss.SoundMainRam);

        /* COMMON */
        . = 0x002850; gArenaLevelBackup = .;
        . = 0x002860; gOamLoPutIt = .;
        . = 0x002870; gDispIo = .;
        . = 0x0028E0; IntrFuncTable = .;
        . = 0x002918; MapFloodCoreRamFunc = .;
        . = 0x00291C; gOamAffinePutId = .;
        . = 0x002920; PutOamHiRamFunc = .;
        . = 0x002924; gOnHBlankA = .;
        . = 0x002930; gOam = .;
        . = 0x002F30; DrawGlyphRamFunc = .;
        . = 0x002F34; gOamHiPutIt = .;
        . = 0x002F38; gOnHBlankB = .;
        . = 0x002F40; RamFuncArea = .;
        . = 0x003940; DecodeStringRamFunc = .;
        . = 0x003944; PutOamLoRamFunc = .;
        . = 0x003948; gOamAffinePutIt = .;
        . = 0x003950; IntrMainRam = .;
        . = 0x004150; MapFloodCoreStepRamFunc = .;
        . = 0x004190; gSpriteAllocIt = .;
        . = 0x0041C0; gFaces = .;
        . = 0x0041D0; gMutableUnitInfo = .; sEventLoadUnitBuf = .;
        . = 0x0041E0; gWorkingMap = .;
        . = 0x0041F0; gMapFloodSquareBufB = .;
        . = 0x0043F0; gWorkingMovTable = .;
        . = 0x004490; gMapFloodSquareBufA = .;
        . = 0x004690; gActiveUnit = .;
        . = 0x0046A0; gMapFloodSt = .;
        . = 0x004830; gBanimDebugCurrentIndex = .;
        . = 0x004AE0; *(COMMON.gSoundInfo);
        . = 0x005A90; gMPlayInfo_SE4 = .;
        . = 0x005AD0; gMPlayInfo_SE5 = .;
        . = 0x005B10; gMPlayInfo_BGM1 = .;
        . = 0x005B50;
        . = ALIGN(4); *(COMMON.gMPlayJumpTable);
        . = ALIGN(4); *(COMMON.gCgbChans);
        . = 0x005CE0; gMPlayInfo_SE6 = .;
        . = 0x005D20; gMPlayInfo_BGM2 = .;
        . = 0x005D60; gMPlayInfo_SE1 = .;
        . = 0x005DA0; gMPlayInfo_SE3 = .;
        . = 0x005DE0; *(COMMON.gMPlayMemAccArea);
        . = 0x005DF0; gMPlayInfo_SE7 = .;
        . = 0x005E30; gMPlayInfo_SE2 = .;
        . = 0x005E70;
        . = ALIGN(4); *(COMMON.ReadSramFast);
        . = ALIGN(4); *(COMMON.VerifySramFast);
        . = ALIGN(4); errno = .; . = . + 4;
    }

    ewram_overlay_0 __ewram_start (NOLOAD) : ALIGN(4)
    {
        . = 0x00006C; src/savemenu_tactician.o(ewram_overlay_0);
        . = 0x001F70;
        . = ALIGN(4); src/bmfx-chapterintrofx.o(ewram_overlay_0);

        . = 0x00310C; gStatScreenSt = .;
        . = 0x00323C; gUiTmScratchA = .;
        . = 0x00373C; gUiTmScratchB = .;
        . = 0x003C3C; gUiTmScratchC = .;

        . = 0x01068C; src/prepscreen.o(ewram_overlay_0);
        . = 0x012468; gUnk_02012468 = .;
        . = 0x012968; gUnk_02012968 = .;
        . = 0x0129A8; gPrepItemTexts = .;
        . = 0x012AA0; gPrepUnitTexts = .;
        . = 0x012BF8; sSupportScreenUnitCount = .;
    }

    ewram_overlay_gamestart __ewram_start (NOLOAD) : ALIGN(4)
    {
        . = 0x000000;
        . = ALIGN(4); src/titlescreen.o(ewram_overlay_gamestart);

        . = 0x007018;
        . = ALIGN(4); src/opanim_scanline.o(ewram_overlay_gamestart);
        . = 0x00750C; gUnkOpAnim_0200750C = .;
    }

    ewram_overlay_savemenu __ewram_start (NOLOAD) : ALIGN(4)
    {
        . = ALIGN(4); src/savemenu.o(ewram_overlay_savemenu);
        . = 0x0000A4; gUnk_020000A4 = .;
        . = 0x0000F4; gUnk_020000F4 = .;
        . = 0x0020F4; gUnk_020020F4 = .;
        . = 0x0040F4; gUnk_020040F4 = .;
        . = 0x0060F4; gUnk_020060F4 = .;
        . = 0x00B8F4; gUnk_0200B8F4 = .;
        . = 0x0110F4; gUnk_020110F4 = .;
        . = 0x0168F4; gUnk_020168F4 = .;
        . = 0x016994; gUnk_02016994 = .;
        . = 0x016A34; gUnk_02016A34 = .;
        . = 0x016AD4; gUnk_02016AD4 = .;
        . = 0x0194D4; gUnk_020194D4 = .;
        . = 0x01BED4; gUnk_0201BED4 = .;
        . = 0x01E8D4; gUnk_0201E8D4 = .;
        . = 0x01E97C; gUnk_0201E97C = .;
        . = 0x01E9F4; gUnk_0201E9F4 = .;
    }

    ewram_overlay_banim __ewram_start (NOLOAD) : ALIGN(4)
    {
        . = 0x000000; gAnims = .;
        . = 0x000024; gAnimC01Blocking = .;
        . = 0x000028; gEkrXPosReal = .;
        . = 0x00002C; gEkrYPosReal = .;
        . = 0x000038; gEkrBg0QuakeVec = .;
        . = 0x000054; gpEfxUnitPaletteBackup = .;
        . = 0x00005C; gpBanimModesLeft = .;
        . = 0x000060; gpBanimModesRight = .;
        . = 0x004088; gBanimPaletteLeft = .;
        . = 0x004128; gBanimPaletteRight = .;
        . = 0x0041C8; gBanimOaml = .;
        . = 0x0099C8; gBanimOamr2 = .;
        . = 0x00F1C8; gBanimScrLeft = .;
        . = 0x011BC8; gBanimScrRight = .;
        . = 0x0165C8; gEfxPal = .;
        . = 0x017758; gEfxTeonoState = .;
        . = 0x017760; gEkrBg2QuakeVec = .;
        . = 0x019784; gEkrTsaBuffer = .;
        . = 0x01D41C; gEfxFrameTmap = .;
        . = 0x01FAD0; EkrMainMiniConf_0201FAD0 = .;
        . = 0x01FAF8; gBanimDoneFlag = .;
        . = 0x01FB00; gEkrBgPosition = .;
        . = 0x01FB10; gpImgSheet = .;
        . = 0x01FB20; gEkrBg2ScrollFlip = .;
        . = 0x01FB24; gpBg2ScrollOffsetStart = .;
        . = 0x01FB28; gpBg2ScrollOffset = .;
        . = 0x01FB2C; gpBg2ScrollOffsetTable2 = .;
        . = 0x01FC6C; gpBg2ScrollOffsetTable1 = .;
        . = 0x01FDAC; gEkrBg1ScrollFlip = .;
        . = 0x01FDB0; gpBg1ScrollOffsetStart = .;
        . = 0x01FDB4; gpBg1ScrollOffset = .;
        . = 0x01FDB8; gpBg1ScrollOffsetList2 = .;
        . = 0x01FEF8; gpBg1ScrollOffsetList1 = .;
        . = 0x020040; gEkrDragonStatusLeft = .;
        . = 0x020050; gEkrDragonStatusRight = .;
        . = 0x020060; gEkrBgPaletteBackup = .;
    }

    ewram_data __ewram_start (NOLOAD) : ALIGN(4)
    {
        . = 0x020140; /* begin (before that is ewram overlay) */

        . = ALIGN(4); src/hardware.o(ewram_data);
        . = ALIGN(4); src/move-data.o(ewram_data);
        . = ALIGN(4); src/sound.o(ewram_data);
        . = ALIGN(4); src/proc.o(ewram_data);
        . = ALIGN(4); src/icon.o(ewram_data);
        . = ALIGN(4); src/debug_text.o(ewram_data);
        . = ALIGN(4); src/text.o(ewram_data);
        . = ALIGN(4); src/anime.o(ewram_data);
        . = ALIGN(4); src/sprite.o(ewram_data);
        . = ALIGN(4); src/face.o(ewram_data);
        . = ALIGN(4); src/eventscr.o(ewram_data);
        . = ALIGN(4); src/msg.o(ewram_data);
        . = ALIGN(4); src/util.o(ewram_data);
        . = ALIGN(4); src/bm.o(ewram_data);
        . = ALIGN(4); src/unit.o(ewram_data);
        . = ALIGN(4); src/map.o(ewram_data);

        . = 0x033E00; gWorkingMoveScr = .;

        . = 0x03A3D8;
        . = ALIGN(4); src/battle.o(ewram_data);

        . = 0x03A7F4; gArenaSt = .;

        . = 0x03DCEC; src/ui.o(ewram_data);
        . = 0x03E010; gBanimValid = .;

        . = 0x03E01C; gBanimUniquePal = .;
        . = 0x03E020; gBanimFactionPal = .;
        . = 0x03E024; gEkrSpellAnimIndex = .;
        . = 0x03E02C; gEkrDistanceType = .;

        . = 0x03E08E; gBanimIdx = .;

        . = 0x03E094; gpEkrBattleUnitLeft = .;
        . = 0x03E098; gpEkrBattleUnitRight = .;

        . = 0x03E0A0; gpEkrTriangleUnits = .;
        . = 0x03E0A8; gBanimTriAtkPalettes = .;
        . = 0x03E0B0; gBanimForceUnitChgDebug = .;

        . = 0x03E0E8; gBanimUniquePaletteDisabled = .;

        . = 0x03E160; src/scanline.o(ewram_data);

        . = 0x03E670;
        . = ALIGN(4); src/statscreen.o(ewram_data);
        . = ALIGN(4); src/statscreen-helpbox.o(ewram_data);
        . = ALIGN(4); src/chapter-title.o(ewram_data);
        . = 0x03E788;
        . = ALIGN(4); src/prepscreen.o(ewram_data);
        . = 0x03E798;
        . = ALIGN(4); src/save_core.o(ewram_data);

        . = 0x03EEA8;
        . = ALIGN(4); end = .;
    }

    /* DWARF 2 sections */
    .debug_aranges  0 : { *(.debug_aranges) }
    .debug_pubnames 0 : { *(.debug_pubnames) }
    .debug_info     0 : { *(.debug_info) }
    .debug_abbrev   0 : { *(.debug_abbrev) }
    .debug_line     0 : { *(.debug_line) }
    .debug_frame    0 : { *(.debug_frame) }
    .debug_str      0 : { *(.debug_str) }
    .debug_loc      0 : { *(.debug_loc) }
    .debug_macinfo  0 : { *(.debug_macinfo) }

    /* Discard everything not specifically mentioned above. */
    /DISCARD/ :
    {
        *(*);
    }
}
