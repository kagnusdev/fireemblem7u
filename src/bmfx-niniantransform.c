#include "gbafe.h"

struct ProcCmd ProcScr_NinianTransformToHuman[] = {
    PROC_YIELD,
    PROC_LABEL(0),
    PROC_CALL(func_080213A8),
    PROC_REPEAT(func_08021480),
    PROC_GOTO(0),
    PROC_CALL(ClearUi),
    PROC_LABEL(0x63),
    PROC_CALL(func_080214DC),
    PROC_END,
};

void func_08021374(u16 * tilemap, int x, int y)
{
    int i, j;
    for (i = 0; i < 4; i++)
    {
        for (j = 0; j < 4; j++)
        {
            tilemap[TM_OFFSET(j, i)] = j + TM_OFFSET((x * 4), i) + y;
        }
    }
}

void func_080213A8(struct Proc * proc)
{
    if (proc->unk4A == 6)
    {
        Proc_Goto(proc, 0x63);
    }
    else
    {
        ClearUi();
        func_08021374(&gBg0Tm[TM_OFFSET(proc->x, proc->y)], proc->unk4A, 0xA2 << 7);
        func_08021374(&gBg1Tm[TM_OFFSET(proc->x, proc->y)], ++proc->unk4A, 0xA2 << 7);

        SetWinEnable(0, 0, 0);
        SetBlendAlpha(16, 0);

        SetBlendTargetA(1, 0, 0, 0, 0);
        SetBlendTargetB(0, 1, 1, 1, 1);

        proc->unk4C = 0;
    }
}

void func_08021480(struct Proc * proc)
{
    if ((GetGameTime() & 1) == 0)
    {
        SetBlendConfig(1, 16 - proc->unk4C, proc->unk4C, 0);

        if (++proc->unk4C > 16)
        {
            Proc_Break(proc);
        }
    }
}

void func_080214DC()
{
    TmFill(gBg0Tm, 0);
    EnableBgSync(BG_1);
}

void NinianStartTransformToHuman(struct Proc * parent, int x, int y)
{
    struct Proc * proc;

    Decompress(Img_NinianReturnToHuman, (void*)(VRAM + 0x2000));
    ApplyPalettes(&gPal[480], 5, 1);
    proc = Proc_StartBlocking(ProcScr_NinianTransformToHuman, parent);
    proc->x = x * 2 - 1;
    proc->y = y * 2 - 2;
    proc->unk4A = 0;
}
