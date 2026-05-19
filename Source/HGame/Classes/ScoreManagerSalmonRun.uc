class ScoreManagerSalmonRun extends HudItemManager
    notplaceable;

const strDIALOGBOX = "Bears_Interface.Dialogs.popupbkgnd";
const strDIALOGBOX_BUTTON_NORMAL = "Bears_Interface.Dialogs.yesnobut";
const strDIALOGBOX_BUTTON_OVER = "Bears_Interface.Dialogs.yesnobutRO";
const fDIALOGBOX_W = 256.0;
const fDIALOGBOX_H = 198.0;
const fDIALOGBOX_BUTTON_W = 92.0;
const fDIALOGBOX_BUTTON_H = 32.0;
const fDIALOGBOX_YESBUTTON_X = 32.0;
const fDIALOGBOX_YESBUTTON_Y = 150.0;
const fDIALOGBOX_NOBUTTON_X = 134.0;
const fDIALOGBOX_NOBUTTON_Y = 150.0;
const fDIALOGBOX_BUTTON_TEXT_X = 46.0;
const fDIALOGBOX_BUTTON_TEXT_Y = 15.0;
const fDIALOGBOX_TEXT_X = 50.0;
const fDIALOGBOX_TEXT_Y = 50.0;
const strID_PLAYAGAIN = "IceRun_Popups_2";
const strID_YES = "Shared_Menu_0003";
const strID_NO = "Shared_Menu_0004";

var Texture airBorderTexture[3];
var Texture airFillTexture[3];
var Texture airFillTextureLow[3];
var int airWidth[3];
var int airHeight[3];
var int fillOffset[3];
var(CountdownTimerManager) bool bStartOnLevelLoad;
var(CountdownTimerManager) float fDuration;
var int otherBearScore;
var int otherBearDesiredScore;
var Kenai playerKenai;
var float fBubbleAmount;
var int nBestScore;
var int iSalmonRunID;
var float fCountdownTime;
var float fLastTickTime;
var bool bShowNumericTime;
var bool bBringUpDialogAfterCutScene;
var float fLastBlink;
var bool bBlink;
var float fBlinkThreshold;
var float fBlinkOff;
var float fBlinkOn;
var float fFillPercentage;
var bool bPlayAgain;
var Canvas DialogBoxCanvas;
var Texture textureDialogBox;
var Texture textureDialogBoxButtonNormal;
var Texture textureDialogBoxButtonOver;
var string strYes;
var string strNo;
var string strPlayAgain;

event PostBeginPlay()
{
    // End:0x15
    if(bStartOnLevelLoad == true)
    {
        SetTimer(0.2000000, false);
    }
    LoadAirMeterGraphics();
    GetLastHighScore();
    // End:0xD8
    if(textureDialogBox == none)
    {
        textureDialogBox = Texture(DynamicLoadObject("Bears_Interface.Dialogs.popupbkgnd", Class'Engine.Texture'));
        textureDialogBoxButtonNormal = Texture(DynamicLoadObject("Bears_Interface.Dialogs.yesnobut", Class'Engine.Texture'));
        textureDialogBoxButtonOver = Texture(DynamicLoadObject("Bears_Interface.Dialogs.yesnobutRO", Class'Engine.Texture'));
    }
    strPlayAgain = Localize("All", "IceRun_Popups_2", "HPMenu");
    strYes = Localize("All", "Shared_Menu_0003", "HPMenu");
    strNo = Localize("All", "Shared_Menu_0004", "HPMenu");
    return;
}

function PickedUpBubble(float amt)
{
    fBubbleAmount = amt;
    return;
}

function LoadAirMeterGraphics()
{
    airBorderTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeter", Class'Engine.Texture'));
    airBorderTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeterMed", Class'Engine.Texture'));
    airBorderTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeterLrg", Class'Engine.Texture'));
    airFillTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeterFill", Class'Engine.Texture'));
    airFillTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeterFillMed", Class'Engine.Texture'));
    airFillTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeterFillLrg", Class'Engine.Texture'));
    airFillTextureLow[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeterFillLow", Class'Engine.Texture'));
    airFillTextureLow[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeterFillMedLow", Class'Engine.Texture'));
    airFillTextureLow[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.AirMeterFillLrgLow", Class'Engine.Texture'));
    return;
}

function GetLastHighScore()
{
    local int MaxScoreUnused;

    playerKenai.GetSalmonRunChallengeScore(nBestScore, MaxScoreUnused);
    return;
}

function SaveScore()
{
    local int currentScore;

    currentScore = playerKenai.GetSalmonAmount();
    // End:0x2F
    if(currentScore > nBestScore)
    {
        nBestScore = currentScore;
    }
    playerKenai.UpdateChallengeScores("", iSalmonRunID, nBestScore);
    return;
}

function ResetScore()
{
    otherBearScore = 0;
    otherBearDesiredScore = 0;
    playerKenai.SetSalmonRunScore(0);
    return;
}

function DrawCountdown(Canvas Canvas)
{
    local int X, Y;
    local float fFullRatio, fSegmentWidth;
    local int sizeIndex;
    local Texture Border, fill, fillLow;
    local int W, H, Offset;

    // End:0x22
    if(BearHud(playerKenai.myHUD).IsCutSceneOrPopupInProgress())
    {
        return;
    }
    // End:0x44
    if(Canvas.SizeX <= 640)
    {
        sizeIndex = 0;        
    }
    else
    {
        // End:0x66
        if(Canvas.SizeX < 1024)
        {
            sizeIndex = 1;            
        }
        else
        {
            sizeIndex = 2;
        }
    }
    Border = airBorderTexture[sizeIndex];
    fill = airFillTexture[sizeIndex];
    fillLow = airFillTextureLow[sizeIndex];
    W = airWidth[sizeIndex];
    H = airHeight[sizeIndex];
    Offset = fillOffset[sizeIndex];
    X = (Canvas.SizeX - W) - 8;
    Y = 5;
    Canvas.SetPos(byte(X), byte(Y));
    Canvas.DrawIcon(Border, 1.0000000);
    fCountdownTime += fBubbleAmount;
    fBubbleAmount = 0.0000000;
    // End:0x162
    if(fCountdownTime > (GetTimerDuration()))
    {
        fCountdownTime = GetTimerDuration();
    }
    fFullRatio = fCountdownTime / (GetTimerDuration());
    // End:0x1DA
    if(fFullRatio < fBlinkThreshold)
    {
        // End:0x1B5
        if(bBlink == true)
        {
            // End:0x1B2
            if(fLastBlink > fBlinkOn)
            {
                bBlink = false;
                fLastBlink = 0.0000000;
            }            
        }
        else
        {
            // End:0x1D7
            if(fLastBlink > fBlinkOff)
            {
                bBlink = true;
                fLastBlink = 0.0000000;
            }
        }        
    }
    else
    {
        bBlink = false;
        fLastBlink = 0.0000000;
    }
    fSegmentWidth = (fFullRatio * fFillPercentage) * byte(W);
    Canvas.SetPos(byte(X + Offset), byte(Y));
    // End:0x27B
    if(bBlink == true)
    {
        Canvas.__NFUN_466__(fillLow, fSegmentWidth, byte(fillLow.VSize), 0.0000000, 0.0000000, fSegmentWidth, byte(fillLow.VSize));        
    }
    else
    {
        Canvas.__NFUN_466__(fill, fSegmentWidth, byte(fill.VSize), 0.0000000, 0.0000000, fSegmentWidth, byte(fill.VSize));
    }
    DrawTuningModeData(Canvas);
    return;
}

event Timer()
{
    // End:0x44
    if(bStartOnLevelLoad)
    {
        // End:0x1D
        foreach AllActors(Class'HGame.Kenai', playerKenai)
        {
            // End:0x1D
            break;            
        }        
        // End:0x35
        if(playerKenai == none)
        {
            SetTimer(0.2000000, false);            
        }
        else
        {
            // End:0x44
            if(bStartOnLevelLoad)
            {
                StartCountDown();
            }
        }
    }
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, sCutName;
    local Actor A;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x2E
    if(sActualCommand ~= "Capture")
    {
        return true;        
    }
    else
    {
        // End:0x55
        if(sActualCommand ~= "Release")
        {
            // End:0x50
            if(bBringUpDialogAfterCutScene)
            {
                BringUpDialogBox();
            }
            return true;            
        }
        else
        {
            // End:0x8E
            if(sActualCommand ~= "StartCountdown")
            {
                StartCountDown();
                CutNotifyActor.CutCue(cue);
                return true;                
            }
            else
            {
                // End:0xC6
                if(sActualCommand ~= "StopCountdown")
                {
                    StopCountDown();
                    CutNotifyActor.CutCue(cue);
                    return true;                    
                }
                else
                {
                    // End:0x103
                    if(sActualCommand ~= "BringUpDialogBox")
                    {
                        bBringUpDialogAfterCutScene = true;
                        CutNotifyActor.CutCue(cue);
                        return true;                        
                    }
                    else
                    {
                        return false;
                    }
                }
            }
        }
    }
    return;
}

function float GetTimerDuration()
{
    return fDuration;
    return;
}

function StartCountDown()
{
    // End:0x14
    foreach AllActors(Class'HGame.Kenai', playerKenai)
    {
        // End:0x14
        break;        
    }    
    BearHud(playerKenai.myHUD).RegisterSalmonRunScoreManager(self);
    GotoState('CountingDown');
    fLastBlink = 0.0000000;
    return;
}

function StopCountDown()
{
    GotoState('Idle');
    return;
}

function BringUpDialogBox()
{
    GotoState('CountdownComplete');
    return;
}

function EndSalmonRun()
{
    local Salmon S;
    local int Score;

    Score = playerKenai.GetSalmonAmount();
    // End:0x69
    if(Score > otherBearScore)
    {
        LogInternal(string(self) $ " EndSalmonRun() triggering KenaiWonSalmonRun ");
        TriggerEvent('KenaiWonSalmonRun', self, none);        
    }
    else
    {
        LogInternal(string(self) $ " EndSalmonRun() triggering KenaiLostSalmonRun ");
        TriggerEvent('KenaiLostSalmonRun', self, none);
    }
    return;
}

function DrawTuningModeData(Canvas Canvas)
{
    local string strCurrTime;

    // End:0x65
    if(bShowNumericTime)
    {
        Canvas.SetPos(byte(Canvas.SizeX - 75), byte(Canvas.SizeY - 60));
        strCurrTime = string(bool((GetTimerDuration()) - fCountdownTime));
        Canvas.__NFUN_465__(strCurrTime, false);
    }
    return;
}

function PlayCountdownSound()
{
    return;
}

function Font GetDialogFont(Canvas Canvas)
{
    local Font fontRet;

    // End:0x26
    if(Canvas.SizeX < 640)
    {
        fontRet = Font'UWindow.MenuFontSmallBold512';        
    }
    else
    {
        // End:0x4C
        if(Canvas.SizeX == 640)
        {
            fontRet = Font'UWindow.MenuFontSmallBold640';            
        }
        else
        {
            // End:0x72
            if(Canvas.SizeX == 800)
            {
                fontRet = Font'UWindow.MenuFontSmallBold800';                
            }
            else
            {
                fontRet = Font'UWindow.MenuFontSmallBold1024';
            }
        }
    }
    return fontRet;
    return;
}

function GetDialogBoxInput()
{
    return;
}

function SetConsoleDialogBoxFlags(bool bSet)
{
    HPConsole(playerKenai.Player.Console).bDialogBox = bSet;
    HPConsole(playerKenai.Player.Console).bUWindowActive = bSet;
    HPConsole(playerKenai.Player.Console).Viewport.bShowWindowsMouse = bSet;
    return;
}

function DrawDialogBox(Canvas Canvas)
{
    local Texture textureYesButton, textureNoButton;
    local float fBarX, fBarY;
    local string strCurrPrice;
    local Color colorSave;
    local Font fontSave;
    local float fXTextLen, fYTextLen, fScaleFactor;
    local StatusItem siJellybeans;
    local Color colorText, colorTextShadow;

    DialogBoxCanvas = Canvas;
    fontSave = Canvas.Font;
    colorSave = Canvas.DrawColor;
    fScaleFactor = Canvas.GetHudScaleFactor();
    // End:0x6A
    if(IsMouseOverDialogBoxYes())
    {
        textureYesButton = textureDialogBoxButtonOver;
        textureNoButton = textureDialogBoxButtonNormal;        
    }
    else
    {
        // End:0x8C
        if(IsMouseOverDialogBoxNo())
        {
            textureYesButton = textureDialogBoxButtonNormal;
            textureNoButton = textureDialogBoxButtonOver;            
        }
        else
        {
            textureYesButton = textureDialogBoxButtonNormal;
            textureNoButton = textureDialogBoxButtonNormal;
        }
    }
    fBarX = GetDialogBoxX(Canvas);
    fBarY = GetDialogBoxY(Canvas);
    Canvas.SetPos(fBarX, fBarY);
    Canvas.DrawIcon(textureDialogBox, fScaleFactor);
    Canvas.SetPos(fBarX + (32.0000000 * fScaleFactor), fBarY + (150.0000000 * fScaleFactor));
    Canvas.DrawIcon(textureYesButton, fScaleFactor);
    Canvas.SetPos(fBarX + (134.0000000 * fScaleFactor), fBarY + (150.0000000 * fScaleFactor));
    Canvas.DrawIcon(textureNoButton, fScaleFactor);
    Canvas.Font = GetDialogFont(Canvas);
    Canvas.DrawColor.R = 0;
    Canvas.DrawColor.G = 0;
    Canvas.DrawColor.B = 0;
    Canvas.__NFUN_470__(strPlayAgain, fXTextLen, fYTextLen);
    Canvas.SetPos(fBarX + (50.0000000 * fScaleFactor), fBarY + (50.0000000 * fScaleFactor));
    Canvas.__NFUN_465__(strPlayAgain, false);
    Canvas.__NFUN_470__(strYes, fXTextLen, fYTextLen);
    Canvas.SetPos(((fBarX + (32.0000000 * fScaleFactor)) + (46.0000000 * fScaleFactor)) - (fXTextLen / byte(2)), ((fBarY + (150.0000000 * fScaleFactor)) + (15.0000000 * fScaleFactor)) - (fYTextLen / byte(2)));
    Canvas.__NFUN_465__(strYes, false);
    Canvas.__NFUN_470__(strNo, fXTextLen, fYTextLen);
    Canvas.SetPos(((fBarX + (134.0000000 * fScaleFactor)) + (46.0000000 * fScaleFactor)) - (fXTextLen / byte(2)), ((fBarY + (150.0000000 * fScaleFactor)) + (15.0000000 * fScaleFactor)) - (fYTextLen / byte(2)));
    Canvas.__NFUN_465__(strNo, false);
    Canvas.Font = fontSave;
    Canvas.DrawColor = colorSave;
    return;
}

function float GetDialogBoxX(Canvas Canvas)
{
    return byte(Canvas.SizeX / 2) - (Canvas.GetHudScaleFactor() * (256.0000000 / byte(2)));
    return;
}

function float GetDialogBoxY(Canvas Canvas)
{
    return byte(Canvas.SizeY / 2) - (Canvas.GetHudScaleFactor() * (198.0000000 / byte(2)));
    return;
}

function bool IsMouseOverDialogBoxYes()
{
    return IsMouseOverDialogBoxButton(32, 150, 92, 32);
    return;
}

function bool IsMouseOverDialogBoxNo()
{
    return IsMouseOverDialogBoxButton(134, 150, 92, 32);
    return;
}

function bool IsMouseOverDialogBoxButton(int nLeft, int nTop, int nWidth, int nHeight)
{
    local HPConsole hpCon;
    local int nDialogBoxMouseX, nDialogBoxMouseY;
    local float fScaleFactor;

    hpCon = HPConsole(playerKenai.Player.Console);
    fScaleFactor = DialogBoxCanvas.GetHudScaleFactor();
    nDialogBoxMouseX = bool(hpCon.MouseX * hpCon.Root.GUIScale);
    nDialogBoxMouseY = bool(hpCon.MouseY * hpCon.Root.GUIScale);
    nLeft *= fScaleFactor;
    nTop *= fScaleFactor;
    nWidth *= fScaleFactor;
    nHeight *= fScaleFactor;
    nLeft += bool(GetDialogBoxX(DialogBoxCanvas));
    nTop += bool(GetDialogBoxY(DialogBoxCanvas));
    // End:0x138
    if((nDialogBoxMouseX >= nLeft) && nDialogBoxMouseX <= (nLeft + nWidth))
    {
        return (nDialogBoxMouseY >= nTop) && nDialogBoxMouseY <= (nTop + nHeight);        
    }
    else
    {
        return false;
    }
    return;
}

event Tick(float fDeltaTime)
{
    super(Actor).Tick(fDeltaTime);
    // End:0x3B
    if(HPConsole(playerKenai.Player.Console).bDialogBox)
    {
        SetConsoleDialogBoxFlags(true);
    }
    return;
}

function RanOutOfAir()
{
    local Salmon S;

    playerKenai.GetOffPath();
    playerKenai.ResetPitchRotation();
    TriggerEvent('RanOutOfAir', self, none);
    TriggerEvent('SalmonRunControllerBear', none, none);
    return;
}

auto state Idle
{
    event Trigger(Actor Other, Pawn EventInstigator)
    {
        playerKenai.ClientMessage("countdown ON");
        StartCountDown();
        return;
    }
Begin:

    stop;            
}

state CountingDown
{
    event Tick(float fDelta)
    {
        local int iStoreRand;
        local CutScene cs;

        // End:0x2E
        if(!BearHud(playerKenai.myHUD).IsCutSceneOrPopupInProgress())
        {
            fCountdownTime -= fDelta;
        }
        fLastBlink += fDelta;
        // End:0x55
        if(fCountdownTime <= 0.0000000)
        {
            RanOutOfAir();
            StopCountDown();
        }
        // End:0x88
        if(otherBearScore < otherBearDesiredScore)
        {
            iStoreRand = bool(byte(1) / fDelta);
            // End:0x88
            if(Rand(iStoreRand) == 0)
            {
                otherBearScore++;
            }
        }
        return;
    }

    event Trigger(Actor Other, Pawn EventInstigator)
    {
        StopCountDown();
        return;
    }

    function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
    {
        // End:0x0B
        if(bMenuMode)
        {
            return;
        }
        DrawCountdown(Canvas);
        PlayCountdownSound();
        return;
    }

    event BeginState()
    {
        fCountdownTime = GetTimerDuration();
        fLastTickTime = 0.0000000;
        return;
    }
Begin:

    stop;            
}

state CountdownComplete
{
    function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
    {
        DrawDialogBox(Canvas);
        return;
    }

    function GetDialogBoxInput()
    {
        // End:0x36
        if(!HPConsole(playerKenai.Player.Console).Viewport.bShowWindowsMouse)
        {
            return;
        }
        // End:0x58
        if(IsMouseOverDialogBoxYes())
        {
            SetConsoleDialogBoxFlags(false);
            bPlayAgain = true;
            GotoState('DialogReply');            
        }
        else
        {
            // End:0x77
            if(IsMouseOverDialogBoxNo())
            {
                SetConsoleDialogBoxFlags(false);
                bPlayAgain = false;
                GotoState('DialogReply');
            }
        }
        return;
    }

    event BeginState()
    {
        SetConsoleDialogBoxFlags(true);
        bPlayAgain = false;
        Kenai(Level.PlayerHeroActor).GotoState('stateIdle');
        return;
    }

    event EndState()
    {
        SetConsoleDialogBoxFlags(false);
        return;
    }
    stop;
}

state DialogReply
{Begin:

    // End:0x15
    if(fCountdownTime > 0.0000000)
    {
        SaveScore();
    }
    ResetScore();
    // End:0x7F
    if(bPlayAgain == true)
    {
        BearHud(playerKenai.myHUD).RegisterSalmonRunScoreManager(none);
        HPConsole(playerKenai.Player.Console).ChangeLevel("salmon_run.unr", true);        
    }
    else
    {
        BearHud(playerKenai.myHUD).RegisterSalmonRunScoreManager(none);
        // End:0xEE
        if(playerKenai.CurrentGameState ~= "GSTATE920")
        {
            HPConsole(playerKenai.Player.Console).Root.DoQuitGame(true);            
        }
        else
        {
            // End:0x162
            if(playerKenai.CurrentGameState ~= "GSTATE930")
            {
                LogInternal("SalmonRun no saved game -- QUIT");
                HPConsole(playerKenai.Player.Console).Root.DoQuitGame(true);                
            }
            else
            {
                HPConsole(playerKenai.Player.Console).ChangeLevel("Final_Battle.unr", true);
            }
        }
    }
    stop;                
}

defaultproperties
{
    airWidth(0)=144
    airWidth(1)=177
    airWidth(2)=229
    airHeight(0)=29
    airHeight(1)=36
    airHeight(2)=47
    fillOffset(0)=28
    fillOffset(1)=35
    fillOffset(2)=45
    iSalmonRunID=1
    fBlinkThreshold=0.2000000
    fBlinkOff=0.5000000
    fBlinkOn=0.5000000
    fFillPercentage=0.8000000
    bHidden=true
    DrawType=1
    CutName="ScoreManagerSalmonRun"
}