class HPHUD extends baseHUD
    config(User);

var CutSceneManager managerCutScene;
var HProp propArray[20];
var bool bHideStatus;

function StartCutScene()
{
    // End:0x22
    if(Hero(Owner).bIsCaptured)
    {
        bCutSceneMode = true;        
    }
    else
    {
        bCutPopupMode = true;
    }
    managerCutScene.StartCutScene();
    return;
}

function EndCutScene()
{
    managerCutScene.EndCutScene();
    bCutSceneMode = false;
    bCutPopupMode = false;
    return;
}

function SetSubtitleText(string Text, float duration)
{
    managerCutScene.SetText(Text, duration);
    return;
}

function ClearSubtitleText()
{
    managerCutScene.ClearText();
    return;
}

function RegisterPickupProp(HProp Prop)
{
    local int I;
    local bool bFoundSlot;

    bFoundSlot = false;
    I = 0;
    J0x0F:

    // End:0x52 [Loop If]
    if(I < 20)
    {
        // End:0x48
        if(propArray[I] == none)
        {
            bFoundSlot = true;
            propArray[I] = Prop;
            // [Explicit Break]
            goto J0x52;
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    J0x52:

    // End:0xC6
    if(bFoundSlot == false)
    {
        Hero(Owner).ClientMessage("WARNING: Not enough prop slots in HPHud");
        LogInternal("WARNING: Not enough prop slots in HPHud");
    }
    return;
}

function UnregisterPickupProp(HProp Prop)
{
    local int I, J;

    I = 0;
    J0x07:

    // End:0x8D [Loop If]
    if(I < 20)
    {
        // End:0x83
        if(propArray[I] == Prop)
        {
            propArray[I] = none;
            J = I + 1;
            J0x43:

            // End:0x80 [Loop If]
            if(J < 20)
            {
                propArray[J - 1] = propArray[J];
                propArray[J] = none;
                J++;
                // [Loop Continue]
                goto J0x43;
            }
            // [Explicit Break]
            goto J0x8D;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0x8D:

    return;
}

function bool IsCutSceneOrPopupInProgress()
{
    return ((bCutSceneMode || bCutPopupMode) || managerCutScene.bPopupBorderActive) || managerCutScene.bBothBordersActive;
    return;
}

event Tick(float DeltaTime)
{
    super.Tick(DeltaTime);
    // End:0x3F
    if(bScoreCountup)
    {
        fScoreCountTime -= DeltaTime;
        // End:0x3F
        if(fScoreCountTime <= byte(0))
        {
            fScoreCountTime = 0.0000000;
            bScoreCountup = false;
        }
    }
    return;
}

function DrawSpellIcon(Canvas Canvas)
{
    local Texture Icon;

    Icon = baseWand(PlayerPawn(Owner).Weapon).GetSpellIcon();
    // End:0x78
    if(Icon != none)
    {
        Canvas.SetPos(5.0000000, byte(Canvas.SizeY - 64) - byte(5));
        Canvas.DrawIcon(Icon, 1.0000000);
    }
    return;
}

function DrawHoops(Canvas Canvas, int iNumber, int iMaxNumber)
{
    local int Ox, Oy;

    Ox = 8;
    Oy = Canvas.SizeY - 156;
    // End:0x52
    if(iNumber < 10)
    {
        Canvas.SetPos(byte(Ox + 94), byte(Oy + 100));        
    }
    else
    {
        Canvas.SetPos(byte(Ox + 85), byte(Oy + 100));
    }
    Canvas.__NFUN_465__((string(iNumber) $ "/") $ string(iMaxNumber), false);
    return;
}

simulated function PreBeginPlay()
{
    local int I;

    super(Actor).PreBeginPlay();
    // End:0x1F
    if(managerCutScene == none)
    {
        managerCutScene = __NFUN_278__(Class'HGame.CutSceneManager');
    }
    I = 0;
    J0x26:

    // End:0x49 [Loop If]
    if(I < 20)
    {
        propArray[I] = none;
        I++;
        // [Loop Continue]
        goto J0x26;
    }
    return;
}

simulated function PostBeginPlay()
{
    super(Actor).PostBeginPlay();
    return;
}

simulated function bool DisplayMessages(Canvas Canvas)
{
    // End:0x30
    if(HPConsole(PlayerPawn(Owner).Player.Console).bDebugMode)
    {
        return false;
    }
    return true;
    return;
}

simulated function PostRender(Canvas Canvas)
{
    local FEBook menuBook;
    local int I;
    local bool bInGameMenuUp, bFullCutMode, bHalfCutMode;
    local FEClickablePage ClickablePage;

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
    menuBook = HPConsole(PlayerPawn(Owner).Player.Console).menuBook;
    ClickablePage = FEClickablePage(menuBook.ClickablePage);
    ClickablePage.DrawScreenMouse(Canvas, bool(Hero(Owner).ScreenMouseX), bool(Hero(Owner).ScreenMouseY));
    // End:0x143
    if(menuBook != none)
    {
        // End:0x143
        if(menuBook.bIsOpen)
        {
            bInGameMenuUp = menuBook.IsInGameMenuShowing();
            // End:0x143
            if(!bInGameMenuUp)
            {
                return;
            }
        }
    }
    // End:0x244
    if(!bInGameMenuUp)
    {
        // End:0x17D
        if(bHalfCutMode)
        {
            managerCutScene.RenderHudItemManager(Canvas, bInGameMenuUp, bFullCutMode, bHalfCutMode);
        }
        // End:0x1AC
        if(bFullCutMode)
        {
            managerCutScene.RenderHudItemManager(Canvas, bInGameMenuUp, bFullCutMode, bHalfCutMode);
        }
        // End:0x1EB
        if(!bHideStatus)
        {
            Hero(Owner).managerStatus.RenderHudItemManager(Canvas, bInGameMenuUp, bFullCutMode, bHalfCutMode);
        }
        I = 0;
        J0x1F2:

        // End:0x239 [Loop If]
        if(I < 20)
        {
            // End:0x215
            if(propArray[I] == none)
            {
                // [Explicit Break]
                goto J0x239;
                // [Explicit Continue]
                goto J0x22F;
            }
            propArray[I].RenderHud(Canvas);
            J0x22F:

            I++;
            // [Loop Continue]
            goto J0x1F2;
        }
        J0x239:

        DrawPopup(Canvas);
    }
    return;
}

function DrawCutStyleText(Canvas Canvas, string strText, int nXPos, int nYPos, int nHeight, Color colorText, optional Font fontText, optional float fClipX)
{
    local Font fontSave;
    local Color colorSave;
    local int nStyleSave;
    local float fClipXSave, fTextW, fTextH;
    local int nLines, nAvailLines;
    local string strTextLine, strSearch;
    local int nOrgPos, nNewPos;

    // End:0x0E
    if(strText == "")
    {
        return;
    }
    // End:0x42
    if(fClipX != byte(0))
    {
        fClipXSave = Canvas.ClipX;
        Canvas.ClipX = fClipX;
    }
    fontSave = Canvas.Font;
    colorSave = Canvas.DrawColor;
    nStyleSave = bool(Canvas.Style);
    // End:0xC6
    if(fontText == none)
    {
        Canvas.Font = baseConsole(PlayerPawn(Owner).Player.Console).LocalMedFont;        
    }
    else
    {
        Canvas.Font = fontText;
    }
    Canvas.Style = 2;
    Canvas.DrawColor = colorText;
    Canvas.__NFUN_470__(strText, fTextW, fTextH);
    nLines = (bool(fTextW + byte(90)) / Canvas.SizeX) + 1;
    nAvailLines = bool(byte(nHeight) / fTextH);
    // End:0x323
    if(nLines > nAvailLines)
    {
        Canvas.Font = baseConsole(PlayerPawn(Owner).Player.Console).LocalMedFont;
        Canvas.__NFUN_470__(strText, fTextW, fTextH);
        nLines = (bool(fTextW + byte(90)) / Canvas.SizeX) + 1;
        nAvailLines = bool(byte(nHeight) / fTextH);
        // End:0x323
        if(nLines > nAvailLines)
        {
            Canvas.Font = baseConsole(PlayerPawn(Owner).Player.Console).LocalSmallFont;
            Canvas.__NFUN_470__(strText, fTextW, fTextH);
            nLines = (bool(fTextW + byte(90)) / Canvas.SizeX) + 1;
            nAvailLines = bool(byte(nHeight) / fTextH);
            // End:0x323
            if(nLines > nAvailLines)
            {
                Canvas.Font = baseConsole(PlayerPawn(Owner).Player.Console).LocalTinyFont;
                Canvas.__NFUN_470__(strText, fTextW, fTextH);
                nLines = (bool(fTextW + byte(90)) / Canvas.SizeX) + 1;
                nAvailLines = bool(byte(nHeight) / fTextH);
            }
        }
    }
    // End:0x54E
    if((Caps(GetLanguage()) == "THA") && InStr(strText, "_") > -1)
    {
        strTextLine = "";
        nOrgPos = 0;
        Canvas.SetPos(byte(nXPos), byte(nYPos));
        strSearch = strText;
        J0x380:

        // End:0x4B6 [Loop If]
        if(nOrgPos <= Len(strText))
        {
            nNewPos = InStr(strSearch, "_");
            // End:0x3CC
            if(nNewPos != -1)
            {
                strTextLine = strTextLine $ Left(strSearch, nNewPos);                
            }
            else
            {
                strTextLine = strTextLine $ strSearch;
            }
            Canvas.__NFUN_470__(strTextLine, fTextW, fTextH);
            // End:0x474
            if(fTextW > byte((Canvas.SizeX - 16) - nXPos))
            {
                strTextLine = Left(strTextLine, nOrgPos);
                Canvas.__NFUN_465__(strTextLine, false);
                nYPos += bool(fTextH);
                Canvas.SetPos(byte(nXPos), byte(nYPos));
                strTextLine = "";                
            }
            else
            {
                // End:0x4B0
                if(nNewPos != -1)
                {
                    nOrgPos += nNewPos;
                    strSearch = Right(strSearch, (Len(strSearch) - nNewPos) - 1);                    
                }
                else
                {
                    // [Explicit Break]
                    goto J0x4B6;
                }
            }
            // [Loop Continue]
            goto J0x380;
        }
        J0x4B6:

        Canvas.__NFUN_470__(strTextLine, fTextW, fTextH);
        // End:0x51E
        if(fTextW < byte((Canvas.SizeX - 16) - nXPos))
        {
            nXPos = bool((byte(Canvas.SizeX) - fTextW) - byte(nXPos)) / 2;
        }
        Canvas.SetPos(byte(nXPos), byte(nYPos));
        Canvas.__NFUN_465__(strTextLine, false);        
    }
    else
    {
        // End:0x59B
        if(fTextW < byte((Canvas.SizeX - 16) - nXPos))
        {
            nXPos = bool((byte(Canvas.SizeX) - fTextW) - byte(nXPos)) / 2;
        }
        Canvas.SetPos(byte(nXPos), byte(nYPos));
        Canvas.__NFUN_465__(strText, false);
    }
    Canvas.Font = fontSave;
    Canvas.DrawColor = colorSave;
    Canvas.Style = bool(nStyleSave);
    // End:0x625
    if(fClipX != byte(0))
    {
        Canvas.ClipX = fClipXSave;
    }
    return;
}

auto state Loading
{
    event BeginState()
    {
        local CutScene aCut;

        // End:0x2E
        foreach AllActors(Class'HGame.CutScene', aCut)
        {
            // End:0x2D
            if(aCut.bLevelLoadStarts)
            {
                bHideStatus = true;
                // End:0x2E
                break;
            }            
        }        
        return;
    }
Begin:

    // End:0x20
    if(bHideStatus)
    {
        Sleep(2.0000000);
        bHideStatus = false;
        GotoState('Idle');
    }
    stop;            
}

state Idle
{
    event BeginState()
    {
        bHideStatus = false;
        return;
    }
    stop;
}
