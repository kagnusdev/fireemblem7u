#include "gbafe.h"

EWRAM_DATA struct ChapTitleSt gChapTitleSt = {};

void PutChapterTitlePalette(int config, int pal_bank)
{
    const u16 * pal;

    if (config & 8)
    {
        ApplyPalette(Pal_08402230, pal_bank);
        return;
    }

    pal = (config & 1) ? Pal_083FE2F8 : Pal_083FE438;

    if (config & 0x10)
        pal += 0x20;

    if (config & 0x20)
        pal += 0x40;

    if (config & 0x40)
        pal += 0x60;

    if (config & 0x80)
        pal += 0x80;

    if (config & 0x2)
        pal += 0x10;

    ApplyPalette(pal, pal_bank);
}

struct UnkStruct_08CC2784
{
    u8 unk0;
    u8 unk1;
    u8 unk2;
    u8 unk3;
    u8 unk4;
    u8 unk5;
    u8 unk6;
    u8 unk7;
};

extern struct UnkStruct_08CC2784 gUnk_08CC2784[];

int func_080820CC(int r0)
{
    int r2 = 0;
    struct UnkStruct_08CC2784 *ptr = gUnk_08CC2784;

    while (r0)
    {
        int r3 = ptr->unk4;

        r2 = r3 + r2;
        ptr++;
        r0--;
    }

    return r2;
}

#include "tools/agbcc/include/stdio.h"
int func_080820E8(u8 *arg)
{
    char sp0[0x20];

    if ((u8)(*arg - 0x41) <= 0x19)
    {
        return *arg - 0x41;
    }
    if ((u8)(*arg - 0x61) <= 0x19)
    {
        return *arg - 0x47;
    }
    if ((u8)(*arg - 0x30) <= 9)
    {
        return *arg + 4;
    }
    if (*arg == 0x2D)
    {
        return 0x3E;
    }
    if (*arg == 0x27)
    {
        return 0x3F;
    }
    if (*arg == 0x3A)
    {
        return 0x40;
    }
    if (*arg == 0x2E)
    {
        return 0x41;
    }

    if (*arg == 0x20)
    {
        return 0x80;
    }
    else
    {
        sprintf(sp0, "none chapter message = %c", *arg);
        return -1;
    }
}

void func_08082168(s32 *arg0, s32 *arg1, s32 arg2, s32 arg3)
{
    s32 i;
    s32 j;
    s32 tmp_res;
    struct UnkStruct_08CC2784 *ptr;
    s32 sp_0c;
    s32 sp_10;

    tmp_res = func_080820CC(arg2);
    sp_0c = 0xFF & tmp_res;
    sp_10 = (tmp_res >> 8) << 4;

    ptr = &gUnk_08CC2784[arg2];
    for (i = ptr->unk6; i < ptr->unk7; i++)
    {
        for (j = 0; j < ptr->unk5; j++)
        {
            s32 inner = sp_0c + j;
            s32 r4 = arg3 + j;
            u32 tmp;
            u32 *parg0 = arg0 + ((inner >> 3) << 3);
            parg0 += ((sp_10 + i) >> 3) << 8;
            parg0 += ((sp_10 + i) & 7);
            tmp = *parg0 & (0xf << (((inner) & 7) << 2));

            if (tmp)
            {
                s32 *parg1 = arg1 + ((r4 >> 3) << 3);
                parg1 += (i >> 3) << 8;
                parg1 += i & 7;
                *parg1 |= (tmp >> (((inner) & 7) << 2)) << (((r4) & 7) << 2);
            }
        }
    }
}

s32 func_08082224(u8* arg0)
{
    s32 res;
    u8 r4;
    u8 r5;
    u8 *r6;
    struct UnkStruct_08CC2784 *entry;

    r6 = arg0;
    r5 = 0;
    r4 = 0;

    for (;*r6 && *r6 != 0x1F; r6++)
    {
        res = func_080820E8(r6);
        if (res == 0x80)
        {
            if (r4 > r5)
            {
                r4 = (u8)(r4 + 3);
                r5 = r4;
            }
            else
            {
                r5 = (u8)(r5 + 3);
                r4 = r5;
            }
        }
        else
        {
            entry = &gUnk_08CC2784[res];
            if ((s32)(r4 - entry->unk0) > (s32)(r5 - entry->unk1))
            {
                r5 = r4;
            }
            else
            {
                r4 = r5;
            }
            r4 = entry->unk2 + 0xFF + r4;
            r5 = entry->unk3 + 0xFF + r5;
        }
    }

    return (s32) (0xC0 - ((s32) (r4 + r5) >> 1)) >> 1;
}

char *func_080822A4(s32 arg0)
{
    s32 id;
    char *res;

    id = arg0;
    if (id < 0)
    {
        id = 0x4A;
    }
    switch (id)
    {
        case 0x4A:
            res = DecodeMsg(0x5D2U);
            break;
        case 0x4B:
            res = DecodeMsg(0x5D3U);
            break;
        case 0x4C:
            res = DecodeMsg(0x5D4U);
            break;
        default:
            res = DecodeMsg(GetChapterInfo(0x7F & id)->msg_chapter_numbers[(id >> 7) & 1]);
            break;
    }

    return res;
}

extern u8 gUnk_0840260C[];

void PutChapterTitleGfx(int chr, u32 titleId)
{
    char *r7;
    int *r8;
    u8 r5;
    u8 r6;
    struct UnkStruct_08CC2784 *entry;

    r7 = func_080822A4(titleId);
    r8 = (void *)BG_VRAM + chr * TILE_SIZE_4BPP;
    r5 = func_08082224(r7);
    r6 = r5;
    gChapTitleSt.chr_str = OAM2_CHR(chr);
    CpuFastFill(0, r8, 0x800);
    Decompress(gUnk_0840260C, gBuf);

    for (;*r7 && *r7 != 0x1F; r7++)
    {
        int res = func_080820E8(r7);

        if (res == 0x80)
        {
            if (r6 > r5)
            {
                r6 += 3;
                r5 = r6;
            }
            else
            {
                r5 += 3;
                r6 = r5;
            }
        }
        else
        {
            entry = &gUnk_08CC2784[res];
            if ((s32)(r6 - entry->unk0) > (s32)(r5 - entry->unk1))
            {
                r5 = r6;
            }
            else
            {
                r6 = r5;
            }
            func_08082168((s32 *)gBuf, r8, res, r6);
            r6 = entry->unk2 + 0xFF + r6;
            r5 = entry->unk3 + 0xFF + r5;
        }
    }
}

void PutChapterTitleBG(int chr)
{
    gChapTitleSt.chr_bg = OAM2_CHR(chr);
    Decompress(Img_ChapterTitleBG, (void *)BG_VRAM + chr * TILE_SIZE_4BPP);
}

void PutChapterTitleUnkBG(int chr)
{
    gChapTitleSt.chr_bg = OAM2_CHR(chr);
    Decompress(Img_ChapterTitle_08401C2C, (void *)BG_VRAM + chr * TILE_SIZE_4BPP);
}

void PutChapterTitleNameTsa(u16 * tm, int pal)
{
    int i;
    int tile = TILEREF(gChapTitleSt.chr_str, pal);

    for (i = 0; i < 0x40; i++)
        *tm++ = tile++;
}

void PutChapterTitleBgTsa(u16 * tm, int pal)
{
    int i;
    int tile = TILEREF(gChapTitleSt.chr_bg, pal);

    for (i = 0; i < 0x80; i++)
        *tm++ = tile++;
}

void PutChapterTitleBgUnkTsa(u16 * tm, int pal)
{
    TmApplyTsa(tm, Tsa_ChapterTitle_0840213C, TILEREF(gChapTitleSt.chr_bg, pal));
}

int GetChapterTitle(struct PlaySt * playst)
{
    if (playst == NULL)
        return 0x4A;

    if (playst->chapterStateBits & PLAY_FLAG_COMPLETE)
        return 0x4B;

    if (playst->chapterModeIndex == 3)
        return playst->chapterIndex | 0x80;
    else
        return playst->chapterIndex;
}
