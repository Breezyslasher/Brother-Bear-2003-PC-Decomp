class ScoreManagerIceRun extends HudItemManager
    notplaceable;

const nUNDEFINED = 99999;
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

var Texture timerTexture[3];
var int timerWidth[3];
var int timerHeight[3];
var Texture turboBorderTexture[3];
var Texture turboFillTexture[3];
var int turboWidth[3];
var int turboHeight[3];
var float fPowerUpTime;
var float fLastTickTime;
var bool bPowerUp;
var() float fPowerUpDuration;
var Kenai playerKenai;
var int nBestTime;
var int nCurrTime;
var bool bFirstTime;
var bool bIceRunDone;
var bool bBringUpDialogAfterCutScene;
var(IceRun) name nameChallengeLevel;
var(IceRun) int nStartTime;
var(IceRun) int nMaxPoints;
var bool bPlayAgain;
var Canvas DialogBoxCanvas;
var Texture textureDialogBox;
var Texture textureDialogBoxButtonNormal;
var Texture textureDialogBoxButtonOver;
var string strYes;
var string strNo;
var string strPlayAgain;
var bool KenaiFinishedRace;
var bool KodaFinishedRace;
var bool KenaiWonRace;
var int KenaiSnowballs;
var int KodaSnowballs;

event PostBeginPlay()
{
    super(Actor).PostBeginPlay();
    timerTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.TimerBkgnd", Class'Engine.Texture'));
    timerTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.TimerBkgndMed", Class'Engine.Texture'));
    timerTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.TimerBkgndLrg", Class'Engine.Texture'));
    LoadPowerUpGraphics();
    bPowerUp = false;
    // End:0x17A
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

function BeginChallenge()
{
    local int MaxScoreUnused, PowerUpAmount;

    KenaiFinishedRace = false;
    KodaFinishedRace = false;
    KenaiWonRace = false;
    KodaSnowballs = 0;
    KenaiSnowballs = 0;
    LogInternal("ScoreManagerIceRun BeginChallenge");
    // End:0x5F
    foreach AllActors(Class'HGame.Kenai', playerKenai)
    {
        // End:0x5F
        break;        
    }    
    BearHud(playerKenai.myHUD).RegisterIceRunScoreManager(self);
    playerKenai.GetIceRunChallengeScore(nBestTime, MaxScoreUnused);
    LogInternal("ScoreManagerIceRun BeginChallenge");
    GotoState('IceRunInProgress');
    return;
}

function EndChallenge()
{
    local HPawn foreachActor;

    // End:0x20
    foreach AllActors(Class'HGame.HPawn', foreachActor)
    {
        foreachActor.PlayerCutCapture();        
    }    
    bIceRunDone = true;
    // End:0x54
    if((nBestTime == 99999) || nBestTime > nCurrTime)
    {
        nBestTime = nCurrTime;
    }
    GotoState('Idle');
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
            if(sActualCommand ~= "BeginChallenge")
            {
                BeginChallenge();
                CutNotifyActor.CutCue(cue);
                return true;                
            }
            else
            {
                // End:0xC5
                if(sActualCommand ~= "EndChallenge")
                {
                    EndChallenge();
                    CutNotifyActor.CutCue(cue);
                    return true;                    
                }
                else
                {
                    // End:0x125
                    if(sActualCommand ~= "BringUpDialogBox")
                    {
                        LogInternal("BringUpDialogBox!!! cut command");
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

function bool CutQuestion(string question)
{
    CutErrorString = "";
    // End:0x38
    if(question ~= "ChallengeIsFirstTime")
    {
        return nBestTime == 99999;        
    }
    else
    {
        // End:0x69
        if(question ~= "ChallengePreviouslyMastered")
        {
            return PreviouslyMastered();            
        }
        else
        {
            // End:0xA4
            if(question ~= "ChallengeWorseThanBefore")
            {
                return (WorseThanBefore()) && !PreviouslyMastered();                
            }
            else
            {
                // End:0xD3
                if(question ~= "ChallengeJustWonFirstTime")
                {
                    return JustWonFirstTime();                    
                }
                else
                {
                    // End:0xFD
                    if(question ~= "ChallengeNewBestTime")
                    {
                        return NewBestTime();                        
                    }
                    else
                    {
                        return super(Actor).CutQuestion(question);
                    }
                }
            }
        }
    }
    return;
}

function bool PreviouslyMastered()
{
    return nBestTime != 99999;
    return;
}

function bool WorseThanBefore()
{
    return nCurrTime >= nBestTime;
    return;
}

function bool JustWonFirstTime()
{
    return (nBestTime == 99999) && nCurrTime > 0;
    return;
}

function bool NewBestTime()
{
    return nCurrTime < nBestTime;
    return;
}

function DrawTimer(Canvas Canvas, bool bMenuMode)
{
    local int X, Y;
    local Color colorSave;
    local Font fontSave;
    local string strCurrTime;
    local float strWidth, strHeight;
    local int sizeIndex;
    local Texture bgTex;
    local int bgWidth, bgHeight;
    local float dx, dy;

    // End:0x0B
    if(bMenuMode)
    {
        return;
    }
    // End:0x2D
    if(Canvas.SizeX <= 640)
    {
        sizeIndex = 0;        
    }
    else
    {
        // End:0x4F
        if(Canvas.SizeX < 1024)
        {
            sizeIndex = 1;            
        }
        else
        {
            sizeIndex = 2;
        }
    }
    bgTex = timerTexture[sizeIndex];
    bgWidth = timerWidth[sizeIndex];
    bgHeight = timerHeight[sizeIndex];
    X = (Canvas.SizeX - 4) - bgWidth;
    Y = 5;
    Canvas.SetPos(byte(X), byte(Y));
    Canvas.DrawIcon(bgTex, 1.0000000);
    colorSave = Canvas.DrawColor;
    fontSave = Canvas.Font;
    Canvas.Font = GetTimerFont(Canvas);
    Canvas.DrawColor.R = 0;
    Canvas.DrawColor.G = 0;
    Canvas.DrawColor.B = 0;
    strCurrTime = GetTimeString(nCurrTime);
    Canvas.__NFUN_470__(strCurrTime, strWidth, strHeight);
    dx = (byte(bgWidth) - strWidth) / 2.0000000;
    dy = (byte(bgHeight) - strHeight) / 2.0000000;
    Canvas.SetPos(byte(X) + dx, byte(Y) + dy);
    Canvas.__NFUN_465__(strCurrTime, false);
    Canvas.DrawColor = colorSave;
    Canvas.Font = fontSave;
    return;
}

function string GetTimeString(int numSeconds)
{
    local string strHun, strSec, strMin, strResult;
    local int WholeSeconds, hundreths, Seconds, minutes;

    hundreths = bool(byte(numSeconds) % byte(100));
    WholeSeconds = numSeconds / 100;
    minutes = WholeSeconds / 60;
    Seconds = WholeSeconds - (minutes * 60);
    // End:0x66
    if(Seconds < 10)
    {
        strSec = "0" $ string(Seconds);        
    }
    else
    {
        strSec = string(Seconds);
    }
    // End:0x92
    if(minutes < 10)
    {
        strMin = "0" $ string(minutes);        
    }
    else
    {
        strMin = string(minutes);
    }
    // End:0xBE
    if(hundreths < 10)
    {
        strHun = "0" $ string(hundreths);        
    }
    else
    {
        strHun = string(hundreths);
    }
    strResult = (((strMin $ ":") $ strSec) $ ":") $ strHun;
    return strResult;
    return;
}

function Font GetTimerFont(Canvas Canvas)
{
    local Font fontRet;

    // End:0x26
    if(Canvas.SizeX <= 640)
    {
        fontRet = Font'UWindow.MenuFontSmallBold640';        
    }
    else
    {
        // End:0x4C
        if(Canvas.SizeX == 800)
        {
            fontRet = Font'UWindow.MenuFontSmallBold800';            
        }
        else
        {
            fontRet = Font'UWindow.MenuFontSmallBold1024';
        }
    }
    return fontRet;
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

function KenaiCrossedFinishLine()
{
    Kenai(Level.PlayerHeroActor).MaxStepHeight = Kenai(Level.PlayerHeroActor).default.MaxStepHeight;
    // End:0x50
    if(KodaFinishedRace == false)
    {
        KenaiWonRace = true;        
    }
    KenaiFinishedRace = true;
    // End:0xB7
    if(VSize(Kenai(Level.PlayerHeroActor).Location - Koda(Kenai(Level.PlayerHeroActor).TrailingChar[0]).Location) > byte(1000))
    {
        KodaFinishedRace = true;
    }
    return;
}

function KodaCrossedFinishLine()
{
    Koda(Kenai(Level.PlayerHeroActor).TrailingChar[0]).MaxStepHeight = Koda(Kenai(Level.PlayerHeroActor).TrailingChar[0]).default.MaxStepHeight;
    // End:0x68
    if(KenaiFinishedRace == false)
    {        
    }
    KodaFinishedRace = true;
    return;
}

function bool AllContestantsFinished()
{
    // End:0x1F
    if((KenaiFinishedRace == true) && KodaFinishedRace == true)
    {
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function TriggerIceRunWonLostEvent()
{
    // End:0x1C
    if(KenaiWonRace == true)
    {
        TriggerEvent('KenaiWonIceRace', self, none);        
    }
    else
    {
        TriggerEvent('KenaiLostIceRace', self, none);
    }
    EndChallenge();
    return;
}

function BringUpDialogBox()
{
    GotoState('IceRunComplete');
    return;
}

function LoadPowerUpGraphics()
{
    turboBorderTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.TurboMeter", Class'Engine.Texture'));
    turboBorderTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.TurboMeterMed", Class'Engine.Texture'));
    turboBorderTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.TurboMeterLrg", Class'Engine.Texture'));
    turboFillTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.TurboMeterFill", Class'Engine.Texture'));
    turboFillTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.TurboMeterFillMed", Class'Engine.Texture'));
    turboFillTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.TurboMeterFillLrg", Class'Engine.Texture'));
    return;
}

function DrawCountdown(Canvas Canvas)
{
    local int X, Y;
    local float fFullRatio, fSegmentWidth;
    local int sizeIndex;
    local Texture Border, fill;
    local int W, H;

    // End:0x22
    if(Canvas.SizeX <= 640)
    {
        sizeIndex = 0;        
    }
    else
    {
        // End:0x44
        if(Canvas.SizeX < 1024)
        {
            sizeIndex = 1;            
        }
        else
        {
            sizeIndex = 2;
        }
    }
    Border = turboBorderTexture[sizeIndex];
    fill = turboFillTexture[sizeIndex];
    W = turboWidth[sizeIndex];
    H = turboHeight[sizeIndex];
    X = (Canvas.SizeX - W) / 2;
    Y = (Canvas.SizeY - H) - 5;
    Canvas.SetPos(byte(X), byte(Y));
    Canvas.DrawIcon(Border, 1.0000000);
    fFullRatio = fPowerUpTime / (GetPowerUpDuration());
    fSegmentWidth = fFullRatio * byte(W - 2);
    Canvas.SetPos(byte(X), byte(Y));
    Canvas.__NFUN_466__(fill, fSegmentWidth, byte(fill.VSize), 0.0000000, 0.0000000, fSegmentWidth, byte(fill.VSize));
    return;
}

function float GetPowerUpDuration()
{
    return 2.0000000;
    return;
}

function StartPowerUpCountDown()
{
    bPowerUp = true;
    fPowerUpTime = GetPowerUpDuration();
    fLastTickTime = 0.0000000;
    return;
}

function StopPowerUpCountDown()
{
    bPowerUp = false;
    return;
}

function PlayPowerUpSound()
{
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

auto state Idle
{    stop;
}

state IceRunInProgress
{
    event Tick(float fDelta)
    {
        // End:0x5C
        if(bPowerUp == true)
        {
            // End:0x3A
            if(!BearHud(playerKenai.myHUD).IsCutSceneOrPopupInProgress())
            {
                fPowerUpTime -= fDelta;
            }
            // End:0x5C
            if(fPowerUpTime <= 0.0000000)
            {
                StopPowerUpCountDown();
                TriggerEvent('IceRunControllerBear', none, none);
            }
        }
        nCurrTime += bool(fDelta * 100.0000000);
        return;
    }

    function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
    {
        // End:0x39
        if(!bFullCutMode)
        {
            DrawTimer(Canvas, bMenuMode);
            // End:0x39
            if(bPowerUp == true)
            {
                DrawCountdown(Canvas);
                PlayPowerUpSound();
            }
        }
        return;
    }

    function BeginState()
    {
        bIceRunDone = false;
        return;
    }
    stop;
}

state IceRunComplete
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

    playerKenai.managerStatus.ResetTurbo();
    // End:0x9F
    if(bPlayAgain == true)
    {
        BearHud(playerKenai.myHUD).RegisterIceRunScoreManager(none);
        playerKenai.SetHealth(playerKenai.managerStatus.GetHealthPotentialCount());
        HPConsole(playerKenai.Player.Console).ChangeLevel("icerun.unr", true);        
    }
    else
    {
        BearHud(playerKenai.myHUD).RegisterIceRunScoreManager(none);
        // End:0x10E
        if(playerKenai.CurrentGameState ~= "GSTATE920")
        {
            HPConsole(playerKenai.Player.Console).Root.DoQuitGame(true);            
        }
        else
        {
            // End:0x171
            if(playerKenai.CurrentGameState ~= "GSTATE930")
            {
                LogInternal("IceRun -- QUIT");
                HPConsole(playerKenai.Player.Console).Root.DoQuitGame(true);                
            }
            else
            {
                HPConsole(playerKenai.Player.Console).ChangeLevel("CavePainting2.unr", true);
            }
        }
    }
    BearHud(playerKenai.myHUD).RegisterIceRunScoreManager(none);
    stop;        
}

defaultproperties
{
    timerWidth(0)=101
    timerWidth(1)=123
    timerWidth(2)=160
    timerHeight(0)=40
    timerHeight(1)=48
    timerHeight(2)=62
    turboWidth(0)=126
    turboWidth(1)=155
    turboWidth(2)=201
    turboHeight(0)=42
    turboHeight(1)=51
    turboHeight(2)=66
    nBestTime=99999
    bFirstTime=true
    nMaxPoints=200
    bHidden=true
    DrawType=1
    CutName="ScoreManagerIceRun"
}