class BearHud extends HPHUD
    config(User);

var ScoreManagerIceRun IceRunManager;
var ScoreManagerSalmonRun SalmonRunManager;

function RegisterIceRunScoreManager(ScoreManagerIceRun manager)
{
    IceRunManager = manager;
    return;
}

function RegisterSalmonRunScoreManager(ScoreManagerSalmonRun manager)
{
    SalmonRunManager = manager;
    return;
}

simulated function PostRender(Canvas Canvas)
{
    local int I;
    local bool bInGameMenuUp, bFullCutMode, bHalfCutMode;

    HUDSetup(Canvas);
    bFullCutMode = (bCutSceneMode == true) || managerCutScene.bBothBordersActive;
    bHalfCutMode = (bCutPopupMode == true) || managerCutScene.bPopupBorderActive;
    // End:0x7E
    if(PlayerPawn(Owner) != none)
    {
        // End:0x7E
        if(PlayerPawn(Owner).PlayerReplicationInfo == none)
        {
            return;
        }
    }
    // End:0x1E1
    if(!bInGameMenuUp)
    {
        // End:0xB8
        if(bHalfCutMode)
        {
            managerCutScene.RenderHudItemManager(Canvas, bInGameMenuUp, bFullCutMode, bHalfCutMode);
        }
        // End:0xE7
        if(bFullCutMode)
        {
            managerCutScene.RenderHudItemManager(Canvas, bInGameMenuUp, bFullCutMode, bHalfCutMode);
        }
        // End:0x126
        if(!bHideStatus)
        {
            Hero(Owner).managerStatus.RenderHudItemManager(Canvas, bInGameMenuUp, bFullCutMode, bHalfCutMode);
        }
        I = 0;
        J0x12D:

        // End:0x174 [Loop If]
        if(I < 20)
        {
            // End:0x150
            if(propArray[I] == none)
            {
                // [Explicit Break]
                goto J0x174;
                // [Explicit Continue]
                goto J0x16A;
            }
            propArray[I].RenderHud(Canvas);
            J0x16A:

            I++;
            // [Loop Continue]
            goto J0x12D;
        }
        J0x174:

        // End:0x1A5
        if(IceRunManager != none)
        {
            IceRunManager.RenderHudItemManager(Canvas, bInGameMenuUp, bFullCutMode, bHalfCutMode);
        }
        // End:0x1D6
        if(SalmonRunManager != none)
        {
            SalmonRunManager.RenderHudItemManager(Canvas, bInGameMenuUp, bFullCutMode, bHalfCutMode);
        }
        DrawPopup(Canvas);
    }
    return;
}
