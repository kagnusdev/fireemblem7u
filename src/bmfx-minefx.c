#include "gbafe.h"

struct ProcCmd ProcScr_MineFx[] = {
    PROC_SLEEP(24),
    PROC_CALL(ProcMineFxFunc),
    PROC_END,
};

void ProcMineFxFunc()
{
    if (!gPlaySt.cfgDisableSoundEffects)
    {
        m4aSongNumStart(0x2F9);
    }
}

void StartMineAnim(ProcPtr proc, int x, int y)
{
    x = (x << 4) - gBmSt.camera.x + 8;
    y = (y << 4) - gBmSt.camera.y + 4;

    StartTemporaryLock(proc, 0x20);
    Decompress(Img_MineFx, (void*)(VRAM + 0x13000));
    ApplyPalette(Pal_MineFx, 0x15);

    StartSpriteAnimProc(SpritAnim_MineFx, x, y, 0x5180, 0, 0);
    Proc_Start(ProcScr_MineFx, proc);
}
