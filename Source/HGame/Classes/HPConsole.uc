class HPConsole extends baseConsole
    transient
    config;

const BUTTONS_X = 185;
const BUTTONS_Y = 193;

var UWindowDialogClientWindow levSelect;
var UWindowButton OKButton;
var bool bLevelSelect;
var bool firstRun;
var int CanvasSizeX;
var int CanvasSizeY;
var float fFadeDirection;
var bool bShootingRange;
var bool bLoadNewLevel;
var bool bFastForwardMode;
var bool bFastForwarding;
var bool bQuitting;
var FEBook menuBook;
var bool bToggleMoveModePressed;
var bool bShowPos;
var bool bBoostKeyPressed;
var ParticleFX MouseParticle;
var bool bShiftDown;
var bool bAltDown;
var UWindowMessageBoxCW TestConfirm;
var globalconfig bool bScreenShotsAllowed;
var bool bInHubFlow;
var string ResTimeOutSettings;
var ShortCutWindow SCWindow;
var CutLogWindow CutConsoleWindow;
var bool bShowCutConsole;
var float fSlomoSpeed;
var string CutSkippingString;
var bool bVendorBar;
var bool bDialogBox;
var() globalconfig bool bCCEnabled;
var bool bKeyboardIdle;
var float IdleKeyboardTime;

exec function DestroyClass(string Input)
{
    Hero(Viewport.Actor).DestroyClass(Input);
    return;
}

exec function ListGroups()
{
    Hero(Viewport.Actor).ListGroups();
    return;
}

exec function ShortCut()
{
    // End:0x41
    if(SCWindow == none)
    {
        SCWindow = ShortCutWindow(Root.CreateWindow(Class'HGame.ShortCutWindow', 64.0000000, 64.0000000, 448.0000000, 320.0000000));        
    }
    else
    {
        // End:0x68
        if(true == SCWindow.bUWindowActive)
        {
            SCWindow.Close();            
        }
        else
        {
            SCWindow.ActivateWindow(0, false);
        }
    }
    return;
}

function CutConsoleLog(string Msg)
{
    CutLogClientWindow(CutConsoleWindow.ClientArea).TextArea.AddText(Msg);
    return;
}

function ShowCutConsole(bool flag)
{
    // End:0x23
    if(flag)
    {
        bShowCutConsole = true;
        CutConsoleWindow.ShowWindow();        
    }
    else
    {
        bShowCutConsole = false;
        CutConsoleWindow.HideWindow();
    }
    return;
}

exec function Lumos_Debug()
{
    // End:0x64
    if(baseWand(Hero(Viewport.Actor).Weapon).TheLumosLight != none)
    {
        baseWand(Hero(Viewport.Actor).Weapon).TheLumosLight.ShowDebugInfo();
    }
    return;
}

exec function Wand_Debug(bool bInput)
{
    baseWand(Hero(Viewport.Actor).Weapon).SetDebugMode(bInput);
    return;
}

exec function SpellCursor_Debug(bool bInput)
{
    Hero(Viewport.Actor).SpellCursor.SetDebugMode(bInput);
    return;
}

exec function SpellCursor_Distance(float fInput)
{
    Hero(Viewport.Actor).SpellCursor.SetLOSDistance(fInput);
    return;
}

exec function Cam_Mode(string sInput)
{
    Hero(Viewport.Actor).Cam.SetModeByString(sInput);
    return;
}

exec function Cam_Settings()
{
    Hero(Viewport.Actor).Cam.ShowSettings();
    return;
}

exec function Cam_SaveSettings(int iInput)
{
    Hero(Viewport.Actor).Cam.SaveUserSettings(iInput);
    return;
}

exec function Cam_LoadSettings(int iInput)
{
    Hero(Viewport.Actor).Cam.LoadUserSettings(iInput);
    return;
}

exec function Cam_MinPitch(float fInput)
{
    Hero(Viewport.Actor).Cam.SetMinPitch(fInput);
    return;
}

exec function Cam_MaxPitch(float fInput)
{
    Hero(Viewport.Actor).Cam.SetMaxPitch(fInput);
    return;
}

exec function Cam_XOffset(float fInput)
{
    Hero(Viewport.Actor).Cam.SetXOffset(fInput);
    return;
}

exec function Cam_YOffset(float fInput)
{
    Hero(Viewport.Actor).Cam.SetYOffset(fInput);
    return;
}

exec function Cam_ZOffset(float fInput)
{
    Hero(Viewport.Actor).Cam.SetZOffset(fInput);
    return;
}

exec function Cam_OffsetRelative()
{
    Hero(Viewport.Actor).Cam.SetOffsetRelative(true);
    return;
}

exec function Cam_OffsetFixed()
{
    Hero(Viewport.Actor).Cam.SetOffsetRelative(false);
    return;
}

exec function Cam_Distance(float fInput)
{
    Hero(Viewport.Actor).Cam.SetDistance(fInput);
    return;
}

exec function Cam_RotStepYaw(float fInput)
{
    Hero(Viewport.Actor).Cam.SetRotStepYaw(fInput);
    return;
}

exec function Cam_RotStepPitch(float fInput)
{
    Hero(Viewport.Actor).Cam.SetRotStepPitch(fInput);
    return;
}

exec function Cam_RotStepRoll(float fInput)
{
    Hero(Viewport.Actor).Cam.SetRotStepRoll(fInput);
    return;
}

exec function Cam_RotTightness(float fInput)
{
    Hero(Viewport.Actor).Cam.SetRotTightness(fInput);
    return;
}

exec function Cam_RotSpeed(float fInput)
{
    Hero(Viewport.Actor).Cam.SetRotSpeed(fInput);
    return;
}

exec function Cam_MoveBackTightness(float fInput)
{
    Hero(Viewport.Actor).Cam.SetMoveBackTightness(fInput);
    return;
}

exec function Cam_MoveTightness(float fInput)
{
    Hero(Viewport.Actor).Cam.SetMoveTightness(fInput);
    return;
}

exec function Cam_MoveSpeed(float fInput)
{
    Hero(Viewport.Actor).Cam.SetMoveSpeed(fInput);
    return;
}

exec function Cam_Yaw(float fInput)
{
    Hero(Viewport.Actor).Cam.SetYaw(fInput);
    return;
}

exec function Cam_Pitch(float fInput)
{
    Hero(Viewport.Actor).Cam.SetPitch(fInput);
    return;
}

exec function Cam_Roll(float fInput)
{
    Hero(Viewport.Actor).Cam.SetRoll(fInput);
    return;
}

exec function Cam_Target(name nInput)
{
    Hero(Viewport.Actor).Cam.SetTargetActor(nInput);
    return;
}

exec function Cam_SyncPos(bool bInput)
{
    Hero(Viewport.Actor).Cam.SetSyncPosWithTarget(bInput);
    return;
}

exec function Cam_SyncRot(bool bInput)
{
    Hero(Viewport.Actor).Cam.SetSyncRotWithTarget(bInput);
    return;
}

exec function Cam_FOV(float fInput)
{
    Hero(Viewport.Actor).Cam.SetFOV(fInput, 1.0000000, true);
    return;
}

exec function Cam_CutCommand(string sInput)
{
    Hero(Viewport.Actor).Cam.CutCommand(sInput);
    return;
}

exec function Boss(string sInput)
{
    baseBoss(Hero(Viewport.Actor).BossTarget).TweakSetting(sInput);
    return;
}

exec function SetGState(string Str)
{
    Hero(Viewport.Actor).SetGameState(Str);
    return;
}

exec function ShowGState()
{
    Hero(Viewport.Actor).ClientMessage("Current GameState : " $ Hero(Viewport.Actor).CurrentGameState);
    return;
}

exec function AddRamFlower(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddRamFlower(nCount);
    return;
}

exec function AddCharm(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddCharm(nCount);
    return;
}

exec function AddHoneycomb(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddHoneycomb(nCount);
    return;
}

exec function AddAcorn(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddAcorn(nCount);
    return;
}

exec function AddCrowTotemPower(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddCrowTotemPower(nCount);
    return;
}

exec function AddEagleTotemPower(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddEagleTotemPower(nCount);
    return;
}

exec function AddWolfTotemPower(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddWolfTotemPower(nCount);
    return;
}

exec function AddBearTotemPower(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddBearTotemPower(nCount);
    return;
}

exec function AddTigerTotemPower(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddTigerTotemPower(nCount);
    return;
}

exec function AddSalmonTotemPower(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddSalmonTotemPower(nCount);
    return;
}

exec function AddDenahiHealth(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddDenahiHealth(nCount);
    return;
}

exec function AddSalmonRun(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddSalmonRun(nCount);
    return;
}

exec function AddPinecone(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddPinecone(nCount);
    return;
}

exec function StartPowerUp()
{
    BearHero(Viewport.Actor).StartPowerUp();
    return;
}

exec function AddTurbo(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddTurbo(nCount);
    return;
}

exec function AddSnowball(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddSnowball(nCount);
    return;
}

exec function AddHealth(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddHealth(nCount);
    return;
}

exec function AddHealthPotential(int nCount)
{
    Hero(Viewport.Actor).managerStatus.AddHealthPotential(nCount);
    return;
}

exec function CursorSpeed(float fInput)
{
    Hero(Viewport.Actor).SetScreenMouseSpeed(fInput);
    return;
}

exec function MultiDecalLevel(int iInput)
{
    // End:0xB0
    if(Hero(Viewport.Actor).Shadow != none)
    {
        Hero(Viewport.Actor).Shadow.MultiDecalLevel = iInput;
        Hero(Viewport.Actor).ClientMessage("Hero Shadow MultiDecalLevel " $ string(Hero(Viewport.Actor).Shadow.MultiDecalLevel));
    }
    return;
}

exec function VisRadius(int iRadius, optional Class<Actor> aClass, optional bool bDontOverride)
{
    // End:0x16
    if(aClass == none)
    {
        aClass = Class'Engine.Actor';
    }
    Hero(Viewport.Actor).ClientMessage((("Setting " $ string(aClass)) $ " visibility radius to ") $ string(iRadius));
    Hero(Viewport.Actor).SetVisibilityRadius(aClass, iRadius, !bDontOverride);
    return;
}

exec function DrawScale(float fScale)
{
    Hero(Viewport.Actor).DrawScale = fScale;
    return;
}

exec function Fatness(int iFatness)
{
    Hero(Viewport.Actor).Fatness = bool(iFatness);
    return;
}

exec function Opacity(float fOpacity)
{
    Hero(Viewport.Actor).Opacity = fOpacity;
    return;
}

exec function GoyleMode()
{
    Hero(Viewport.Actor).bIsGoyle = !Hero(Viewport.Actor).bIsGoyle;
    Hero(Viewport.Actor).SetNewMesh();
    return;
}

exec function FPSMode()
{
    Hero(Viewport.Actor).Cam.SetDistance(0.0000000);
    Hero(Viewport.Actor).Cam.SetZOffset(32.0000000);
    Hero(Viewport.Actor).Opacity = 0.0000000;
    return;
}

exec function SwordMode()
{
    Hero(Viewport.Actor).ToggleUseSword();
    // End:0xA4
    if(Hero(Viewport.Actor).bHeroUsingSword)
    {
        Hero(Viewport.Actor).bMSword = true;
        Hero(Viewport.Actor).makeTarget();
        Hero(Viewport.Actor).SpellCursor.bSpellCursorAlwaysOn = true;        
    }
    else
    {
        Hero(Viewport.Actor).bMSword = false;
        Hero(Viewport.Actor).SpellCursor.bSpellCursorAlwaysOn = false;
        Hero(Viewport.Actor).SpellCursor.EnableEmission(false);
        Hero(Viewport.Actor).TurnOffSpellCursor();
    }
    return;
}

exec function DuelingMode()
{
    // End:0x41
    if(Hero(Viewport.Actor).bInDuelingMode)
    {
        Hero(Viewport.Actor).TurnOnDuelingMode(none);        
    }
    else
    {
        Hero(Viewport.Actor).TurnOffDuelingMode();
    }
    return;
}

function ToggleDebugMode()
{
    local string IniDebugMode;

    LogInternal(((" BEFORE ToggleDebugMode bDebugMode " $ string(bDebugMode)) $ " bDebugEnabled ") $ string(Class'HGame.Version'.default.bDebugEnabled));
    // End:0x69
    if(bDebugMode)
    {
        bDebugMode = false;        
    }
    else
    {
        IniDebugMode = Hero(Viewport.Actor).ConsoleCommand("get ini:Engine.Engine.Console bDebugMode");
        // End:0xE2
        if((IniDebugMode == "True") || Class'HGame.Version'.default.bDebugEnabled)
        {
            bDebugMode = true;
        }
    }
    // End:0xF3
    if(bDebugMode)
    {
        bScreenShotsAllowed = true;
    }
    LogInternal(((" AFTER ToggleDebugMode bDebugMode " $ string(bDebugMode)) $ " bDebugEnabled ") $ string(Class'HGame.Version'.default.bDebugEnabled));
    return;
}

function SaveSelectedSlot()
{
    Hero(Viewport.Actor).SloMo(1.0000000);
    menuBook.SaveSelectedSlot();
    return;
}

function LoadSelectedSlot()
{
    menuBook.LoadSelectedSlot();
    Hero(Viewport.Actor).SloMo(1.0000000);
    return;
}

function ShowConsole()
{
    // End:0x0D
    if(!bDebugMode)
    {
        return;
    }
    bShowConsole = true;
    // End:0x2D
    if(bCreatedRoot)
    {
        ConsoleWindow.ShowWindow();
    }
    return;
}

function HideConsole()
{
    bShowConsole = false;
    // End:0x20
    if(bCreatedRoot)
    {
        ConsoleWindow.HideWindow();
    }
    return;
}

function ChangeLevel(string lev, bool flag)
{
    LogInternal((("Changing level to:" $ lev) $ ",") $ string(flag));
    Viewport.Actor.Level.ServerTravel(lev, flag);
    bLoadNewLevel = true;
    return;
}

function LaunchUWindow(optional bool bPause)
{
    super(WindowConsole).LaunchUWindow(bPause);
    return;
}

function CloseUWindow()
{
    super(WindowConsole).CloseUWindow();
    return;
}

event Tick(float Delta)
{
    // End:0x1A
    if(firstRun == false)
    {
        LaunchUWindow();
        firstRun = true;
    }
    HandleFastForward();
    HandleIdleKeyboard(Delta);
    // End:0x4A
    if(Root != none)
    {
        Root.DoTick(Delta);
    }
    return;
}

function StartFastForward()
{
    local CutScene cut;

    // End:0x0B
    if(bFastForwarding)
    {
        return;
    }
    Hero(Viewport.Actor).ClientMessage("*****STARTING FASTFORWARD****************************");
    LogInternal("*****STARTING FASTFORWARD****************************");
    // End:0xF8
    foreach Viewport.Actor.AllActors(Class'HGame.CutScene', cut)
    {
        // End:0xF7
        if(cut.bPlaying && cut.bSkipAllowed)
        {
            cut.FastForward();
            bFastForwarding = true;
        }        
    }    
    return;
}

function HandleFastForward()
{
    local CutScene cut;
    local bool bStillFastForwarding;
    local int Count;

    // End:0x0D
    if(!bFastForwarding)
    {
        return;
    }
    bStillFastForwarding = false;
    Count = 0;
    // End:0x60
    foreach Viewport.Actor.AllActors(Class'HGame.CutScene', cut)
    {
        // End:0x5F
        if(cut.bFastForwarding)
        {
            bStillFastForwarding = true;
            Count++;
        }        
    }    
    // End:0x222
    if(!bStillFastForwarding)
    {
        bFastForwarding = false;
        Hero(Viewport.Actor).SloMo(1.0000000);
        LogInternal("*****FINISHED FASTFORWARD****************************");
        Hero(Viewport.Actor).ClientMessage("*****FINISHED FASTFORWARD****************************");
        HPHUD(Hero(Viewport.Actor).myHUD).managerCutScene.SetCutCommentText("");
        HPHUD(Hero(Viewport.Actor).myHUD).managerCutScene.bShowFF = false;
        HPHUD(Hero(Viewport.Actor).myHUD).managerCutScene.SetText("", 0.0100000);
        Hero(Viewport.Actor).bForceBlackScreen = false;
        Hero(Viewport.Actor).ViewFlash(0.1000000);
        ConsoleCommand("UNMUTESOUNDS");        
    }
    else
    {
        // End:0x254
        if(CutSkippingString == "")
        {
            CutSkippingString = Localize("all", "SkipCS_0001", "HPMenu");
        }
        HPHUD(Hero(Viewport.Actor).myHUD).managerCutScene.SetCutCommentText(CutSkippingString);
        HPHUD(Hero(Viewport.Actor).myHUD).managerCutScene.bShowFF = true;
        HPHUD(Hero(Viewport.Actor).myHUD).managerCutScene.SetText("", 2.0000000);
        Hero(Viewport.Actor).bForceBlackScreen = true;
        Hero(Viewport.Actor).ViewFlash(0.1000000);
        ConsoleCommand("MUTESOUNDS");
    }
    return;
}

function HandleIdleKeyboard(float DeltaTime)
{
    local Hero CurrentHero;

    CurrentHero = Hero(Viewport.Actor);
    // End:0x115
    if((CurrentHero != none) && CurrentHero.MaxIdleTime > 0.0000000)
    {
        // End:0x8A
        if((CurrentHero.MaxIdleTime > 0.0000000) && IdleKeyboardTime >= CurrentHero.MaxIdleTime)
        {
            bKeyboardIdle = true;
            CurrentHero.HandleIdleKeyboard();            
        }
        else
        {
            // End:0xE9
            if(bKeyboardIdle && CurrentHero.bIsCaptured || (CurrentHero.MaxIdleTime > 0.0000000) && IdleKeyboardTime == 0.0000000)
            {
                bKeyboardIdle = false;
                CurrentHero.HandleActiveKeyboard();
            }
        }
        // End:0x109
        if(CurrentHero.bIsCaptured)
        {
            IdleKeyboardTime = 0.0000000;            
        }
        else
        {
            IdleKeyboardTime += DeltaTime;
        }
    }
    return;
}

function doLevelSave(int I)
{
    local string savePauser;
    local PlayerPawn PlayerPawn;
    local GameSaveInfo GameSaveInfo;
    local int N, savePointID;

    Hero(Viewport.Actor).SloMo(1.0000000);
    PlayerPawn = Viewport.Actor;
    savePauser = PlayerPawn.Level.Pauser;
    PlayerPawn.Level.Pauser = "";
    PlayerPawn.SaveGame();
    PlayerPawn.Level.Pauser = savePauser;
    GameSaveInfo = new Class'Engine.GameSaveInfo';
    N = InStr(PlayerPawn.Level.LevelEnterText, ".");
    // End:0x102
    if(N == -1)
    {
        GameSaveInfo.currentLevelString = PlayerPawn.Level.LevelEnterText;        
    }
    else
    {
        GameSaveInfo.currentLevelString = Left(PlayerPawn.Level.LevelEnterText, N);
    }
    LogInternal("LevelSave: Level Name is" $ GameSaveInfo.currentLevelString);
    savePointID = -1;
    savePointID = Hero(Viewport.Actor).FindNearestSavePointID();
    LogInternal("Found Savepoint ID = " $ string(savePointID));
    GameSaveInfo.savePointID = savePointID;
    PlayerPawn.__NFUN_325__("GameSaveInfo" $ string(I), GameSaveInfo);
    return;
}

exec function LangBrowser()
{
    menuBook.OpenBook("Lang");
    return;
}

function DrawE3DemoLockout(Canvas Canvas)
{
    local float W, H;
    local Font saveFont;

    saveFont = Canvas.Font;
    Canvas.Font = Root.Fonts[0];
    Canvas.SetPos(10.0000000, 460.0000000);
    Canvas.__NFUN_465__("Locked");
    Canvas.Font = saveFont;
    return;
}

exec function ShowPos()
{
    bShowPos = !bShowPos;
    return;
}

function ExitFromGame()
{
    menuBook.ExitFromGame();
    return;
}

function WarpHeroToCameraLocation()
{
    local Rotator Rot;

    Hero(Viewport.Actor).GotoLocation(Hero(Viewport.Actor).Cam.Location);
    Rot.Yaw = Hero(Viewport.Actor).Cam.Rotation.Yaw;
    Hero(Viewport.Actor).SetRotation(Rot);
    return;
}

event bool KeyEvent(Console.EInputKey Key, Console.EInputAction Action, float Delta)
{
    local byte k;

    IdleKeyboardTime = 0.0000000;
    k = Key;
    switch(Action)
    {
        // End:0x3A9
        case 3:
            switch(k)
            {
                // End:0x124
                case 46:
                    // End:0x121
                    if(bDebugMode)
                    {
                        // End:0xD0
                        if(bool(Hero(Viewport.Actor).Cam.CameraMode) != bool(Hero(Viewport.Actor).Cam.13))
                        {
                            Hero(Viewport.Actor).Cam.SetCameraMode(Hero(Viewport.Actor).Cam.13);                            
                        }
                        else
                        {
                            WarpHeroToCameraLocation();
                            Hero(Viewport.Actor).Cam.SetCameraMode(Hero(Viewport.Actor).Cam.LastCamMode);
                        }
                    }
                    // End:0x3A6
                    break;
                // End:0x134
                case 1:
                    bSpaceReleased = true;
                    // End:0x3A6
                    break;
                // End:0x14C
                case 32:
                    bSpacePressed = false;
                    bBoostKeyPressed = false;
                    // End:0x3A6
                    break;
                // End:0x151
                case 19:
                // End:0x187
                case 3:
                    // End:0x184
                    if(bDebugMode)
                    {
                        Hero(Viewport.Actor).ConsoleCommand("pause");
                    }
                    // End:0x3A6
                    break;
                // End:0x233
                case 33:
                    // End:0x230
                    if(bDebugMode)
                    {
                        // End:0x1C0
                        if(fSlomoSpeed >= 1.0000000)
                        {
                            // End:0x1BD
                            if(fSlomoSpeed < byte(20))
                            {
                                fSlomoSpeed += 0.5000000;
                            }                            
                        }
                        else
                        {
                            fSlomoSpeed = 1.0000000;
                        }
                        Hero(Viewport.Actor).SloMo(fSlomoSpeed);
                        Hero(Viewport.Actor).ClientMessage(" ^^^ Setting GameSpeed to: X" $ string(fSlomoSpeed));
                    }
                    // End:0x3A6
                    break;
                // End:0x2D2
                case 34:
                    // End:0x2CF
                    if(bDebugMode)
                    {
                        // End:0x25F
                        if(fSlomoSpeed <= 1.0000000)
                        {
                            fSlomoSpeed *= 0.5000000;                            
                        }
                        else
                        {
                            fSlomoSpeed = 1.0000000;
                        }
                        Hero(Viewport.Actor).SloMo(fSlomoSpeed);
                        Hero(Viewport.Actor).ClientMessage(" ^^^ Setting GameSpeed to: X" $ string(fSlomoSpeed));
                    }
                    // End:0x3A6
                    break;
                // End:0x2D7
                case 37:
                // End:0x2E7
                case 100:
                    bLeftKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x2EC
                case 39:
                // End:0x2FC
                case 102:
                    bRightKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x301
                case 38:
                // End:0x311
                case 104:
                    bForwardKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x316
                case 40:
                // End:0x326
                case 98:
                    bBackKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x336
                case 97:
                    bRotateLeftKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x346
                case 99:
                    bRotateRightKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x356
                case 96:
                    bRotateUpKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x366
                case 110:
                    bRotateDownKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x376
                case 103:
                    bUpKeyDown = false;
                    // End:0x3A6
                    break;
                // End:0x383
                case 105:
                    bDownKeyDown = false;
                // End:0x393
                case 16:
                    bShiftDown = false;
                    // End:0x3A6
                    break;
                // End:0x3A3
                case 18:
                    bAltDown = false;
                    // End:0x3A6
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x844
            break;
        // End:0x411
        case 4:
            // End:0x40E
            if(bVendorBar || bDialogBox)
            {
                switch(Key)
                {
                    // End:0x3EA
                    case 228:
                        MouseX = MouseX + (MouseScale * Delta);
                        // End:0x40E
                        break;
                    // End:0x40B
                    case 229:
                        MouseY = MouseY - (MouseScale * Delta);
                        // End:0x40E
                        break;
                    // End:0xFFFF
                    default:
                        break;
                }
            }
            else
            {
                // End:0x844
                break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x40E! */
            // End:0x841
            case 1:
                // End:0x452
                if(Hero(Viewport.Actor) != none)
                {
                    Hero(Viewport.Actor).KeyDownEvent(bool(Key));
                }
                switch(k)
                {
                    // End:0x469
                    case 16:
                        bShiftDown = true;
                        // End:0x83E
                        break;
                    // End:0x479
                    case 18:
                        bAltDown = true;
                        // End:0x83E
                        break;
                    // End:0x4A1
                    case 8:
                        // End:0x49E
                        if(bDebugMode && GetStateName() != 'Typing')
                        {
                            LangBrowser();
                            return true;
                        }
                        // End:0x83E
                        break;
                    // End:0x4A9
                    case 9:
                        // End:0x83E
                        break;
                    // End:0x4AE
                    case 37:
                    // End:0x4BE
                    case 100:
                        bLeftKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x4C3
                    case 39:
                    // End:0x4D3
                    case 102:
                        bRightKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x4D8
                    case 38:
                    // End:0x4E8
                    case 104:
                        bForwardKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x4ED
                    case 40:
                    // End:0x4FD
                    case 98:
                        bBackKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x50D
                    case 97:
                        bRotateLeftKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x51D
                    case 99:
                        bRotateRightKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x52D
                    case 96:
                        bRotateUpKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x53D
                    case 110:
                        bRotateDownKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x54D
                    case 103:
                        bUpKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x55D
                    case 105:
                        bDownKeyDown = true;
                        // End:0x83E
                        break;
                    // End:0x586
                    case 45:
                        // End:0x583
                        if(bScreenShotsAllowed)
                        {
                            Viewport.Actor.SShot();
                        }
                        // End:0x83E
                        break;
                    // End:0x58E
                    case 2:
                        // End:0x83E
                        break;
                    // End:0x5A4
                    case 27:
                        menuBook.EscFromConsole();
                        return true;
                    // End:0x61D
                    case ConsoleKey:
                        // End:0x5B7
                        if(bLocked)
                        {
                            return true;
                        }
                        Root.bAllowConsole = Class'HGame.Version'.default.bDebugEnabled;
                        // End:0x5E3
                        if(!bDebugMode)
                        {
                            return true;
                        }
                        // End:0x5FC
                        if(bShiftDown)
                        {
                            ShowCutConsole(!bShowCutConsole);
                            return true;
                        }
                        bQuickKeyEnable = true;
                        LaunchUWindow();
                        // End:0x61B
                        if(!bShowConsole)
                        {
                            ShowConsole();
                        }
                        return true;
                    // End:0x630
                    case 1:
                        bSpaceReleased = false;
                        // End:0x83E
                        break;
                        // End:0x83E
                        break;
                    // End:0x648
                    case 32:
                        bSpacePressed = true;
                        bBoostKeyPressed = true;
                        // End:0x83E
                        break;
                    // End:0x694
                    case 115:
                        // End:0x67C
                        if(bAltDown)
                        {
                            // End:0x679
                            if(!bQuitting)
                            {
                                bQuitting = true;
                                Root.DoQuitGame(false);
                            }                            
                        }
                        else
                        {
                            // End:0x691
                            if(bDebugMode)
                            {
                                LaunchUWindow();
                                ShortCut();
                            }
                        }
                        // End:0x83E
                        break;
                    // End:0x6B9
                    case 116:
                        // End:0x6B6
                        if(bDebugMode)
                        {
                            ConsoleCommand("RestartLevel");
                        }
                        // End:0x83E
                        break;
                    // End:0x6F1
                    case 117:
                        // End:0x6EE
                        if(bDebugMode)
                        {
                            Hero(Viewport.Actor).GetHealthStatusItem().SetCountToMaxPotential();
                        }
                        // End:0x83E
                        break;
                    // End:0x6FF
                    case 118:
                        ToggleDebugMode();
                        // End:0x83E
                        break;
                    // End:0x707
                    case 119:
                        // End:0x83E
                        break;
                    // End:0x735
                    case 120:
                        // End:0x732
                        if(bDebugMode)
                        {
                            Hero(Viewport.Actor).AddAllSpellsToSpellBook();
                        }
                        // End:0x83E
                        break;
                    // End:0x73D
                    case 121:
                        // End:0x83E
                        break;
                    // End:0x83B
                    case 123:
                        // End:0x838
                        if((Hero(Viewport.Actor).ClickablePageDir != none) && !Hero(Viewport.Actor).ClickablePageDir.bStoryBook)
                        {
                            // End:0x838
                            if(!Hero(Viewport.Actor).ClickablePageDir.WaitTillCanClick())
                            {
                                // End:0x810
                                if(Hero(Viewport.Actor).ClickablePageDir.bActive)
                                {
                                    Hero(Viewport.Actor).ClickablePageDir.bActive = false;                                    
                                }
                                else
                                {
                                    Hero(Viewport.Actor).ClickablePageDir.bActive = true;
                                }
                            }
                        }
                        // End:0x83E
                        break;
                    // End:0xFFFF
                    default:
                        break;
                }
                // End:0x844
                break;
            // End:0xFFFF
            default:
                break;
        }/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x3A9! */
        return false;
        return;
    }/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x016! */
}

function handleMenuEvent()
{
    return;
}

function drawLegal(Canvas Canvas)
{
    return;
}

function newDrawBack(Canvas Canvas)
{
    return;
}

function drawBack(Canvas Canvas)
{
    return;
}

function SetupLanguage()
{
    local string f1, f2, f3, f4;
    local int f1s, f2s, f3s, f4s;

    LanguageCode = GetLanguage();
    LogInternal("LanguageCode=" $ LanguageCode);
    switch(Caps(LanguageCode))
    {
        // End:0x35
        case "SIM":
        // End:0x3D
        case "CHI":
        // End:0x45
        case "TRA":
        // End:0x4D
        case "KOR":
        // End:0x55
        case "THA":
        // End:0x5D
        case "JAP":
        // End:0x65
        case "GRE":
        // End:0x6D
        case "RUS":
        // End:0x75
        case "CHE":
        // End:0x7D
        case "CZE":
        // End:0x308
        case "POL":
            bUseAsianFont = true;
            f1 = Localize("all", "Font1Name", "SAPFont");
            f1s = int(Localize("all", "Font1Size", "SAPFont"));
            f2 = Localize("all", "Font2Name", "SAPFont");
            f2s = int(Localize("all", "Font2Size", "SAPFont"));
            f3 = Localize("all", "Font3Name", "SAPFont");
            f3s = int(Localize("all", "Font3Size", "SAPFont"));
            f4 = Localize("all", "Font4Name", "SAPFont");
            f4s = int(Localize("all", "Font4Size", "SAPFont"));
            LogInternal((("Font1:" $ f1) $ ":") $ string(f1s));
            LogInternal((("Font2:" $ f2) $ ":") $ string(f2s));
            LogInternal((("Font3:" $ f3) $ ":") $ string(f3s));
            LogInternal((("Font4:" $ f4) $ ":") $ string(f4s));
            LocalBigFont = CreateNativeFont(f1, f1s);
            LocalMedFont = CreateNativeFont(f2, f2s);
            LocalSmallFont = CreateNativeFont(f3, f3s);
            LocalTinyFont = CreateNativeFont(f4, f4s);
            LocalIconMessageFont = LocalBigFont;
            Root.Fonts[0] = LocalSmallFont;
            Root.Fonts[1] = LocalSmallFont;
            Root.Fonts[2] = LocalMedFont;
            Root.Fonts[3] = LocalMedFont;
            Root.Fonts[4] = LocalMedFont;
            // End:0x397
            break;
        // End:0x310
        case "ENG":
        // End:0x352
        case "INT":
            LocalBigFont = Font'HGame.HugeInkFont';
            LocalMedFont = Font'HGame.BigInkFont';
            LocalSmallFont = Font'HGame.MedInkFont';
            LocalTinyFont = Font'HGame.SmallInkFont';
            LocalIconMessageFont = LocalSmallFont;
            // End:0x397
            break;
        // End:0x35A
        case "GER":
        // End:0xFFFF
        default:
            LocalBigFont = Font'HGame.BigInkFont';
            LocalMedFont = Font'HGame.MedInkFont';
            LocalSmallFont = Font'HGame.SmallInkFont';
            LocalTinyFont = Font'HGame.TinyInkFont';
            LocalIconMessageFont = Font'HGame.SmallInkFont';
            // End:0x397
            break;
            break;
    }
    IntMedFont = Font'HGame.BigInkFont';
    SaveConfig();
    return;
}

event PostRender(Canvas Canvas)
{
    local LevelInfo lev;

    super(Console).PostRender(Canvas);
    // End:0x54
    if(Root != none)
    {
        // End:0x54
        if(((menuBook.bIsOpen || bShowCutConsole) || bVendorBar) || bDialogBox)
        {
            RenderUWindow(Canvas);
        }
    }
    // End:0x158
    if(bShowPos)
    {
        Canvas.DrawColor.R = bool(255);
        Canvas.DrawColor.G = bool(255);
        Canvas.DrawColor.B = bool(255);
        Canvas.SetPos(byte(Canvas.SizeX - 200), byte(Canvas.SizeY - 40));
        Canvas.__NFUN_465__((((("Player @ " $ string(bool(Viewport.Actor.Location.X))) $ ",") $ string(bool(Viewport.Actor.Location.Y))) $ ",") $ string(bool(Viewport.Actor.Location.Z)));
    }
    // End:0x183
    if(Hero(Viewport.Actor).bE3DemoLockout)
    {
        DrawE3DemoLockout(Canvas);
    }
    return;
}

function RenderUWindow(Canvas Canvas)
{
    local LevelInfo lev;
    local UWindowWindow NewFocusWindow;
    local Texture curTexture;

    Canvas.bNoSmooth = true;
    Canvas.Z = 1.0000000;
    Canvas.Style = 1;
    Canvas.DrawColor.R = bool(255);
    Canvas.DrawColor.G = bool(255);
    Canvas.DrawColor.B = bool(255);
    // End:0xE2
    if(Viewport.bWindowsMouseAvailable && Root != none)
    {
        MouseX = Viewport.WindowsMouseX / Root.GUIScale;
        MouseY = Viewport.WindowsMouseY / Root.GUIScale;
    }
    // End:0x218
    if(!bCreatedRoot)
    {
        CreateRootWindow(Canvas);
        Root.SetScale(Root.RealWidth / byte(640));
        Hero(Viewport.Actor).ScreenMouseX = Root.WinWidth / byte(2);
        Hero(Viewport.Actor).ScreenMouseY = Root.WinHeight / byte(2);
        SetupLanguage();
        menuBook = FEBook(Root.CreateWindow(Class'HGame.FEBook', 0.0000000 * ((Root.WinWidth / byte(2)) - byte(320)), 0.0000000 * ((Root.WinHeight / byte(2)) - byte(240)), 640.0000000, 480.0000000, Root));
        menuBook.bGamePlaying = true;
        menuBook.CloseBook();
        HideConsole();
    }
    Root.bWindowVisible = true;
    Root.bUWindowActive = bUWindowActive;
    Root.bQuickKeyEnable = bQuickKeyEnable;
    // End:0x3EA
    if((Canvas.ClipX != OldClipX) || Canvas.ClipY != OldClipY)
    {
        OldClipX = Canvas.ClipX;
        OldClipY = Canvas.ClipY;
        Root.WinTop = 0.0000000;
        Root.WinLeft = 0.0000000;
        Root.WinWidth = Canvas.ClipX / Root.GUIScale;
        Root.WinHeight = Canvas.ClipY / Root.GUIScale;
        Root.RealWidth = Canvas.ClipX;
        Root.RealHeight = Canvas.ClipY;
        Root.ClippingRegion.X = 0;
        Root.ClippingRegion.Y = 0;
        Root.ClippingRegion.W = bool(Root.WinWidth);
        Root.ClippingRegion.H = bool(Root.WinHeight);
        Root.Resized();
    }
    // End:0x416
    if(MouseX > Root.WinWidth)
    {
        MouseX = Root.WinWidth;
    }
    // End:0x442
    if(MouseY > Root.WinHeight)
    {
        MouseY = Root.WinHeight;
    }
    // End:0x459
    if(MouseX < byte(0))
    {
        MouseX = 0.0000000;
    }
    // End:0x470
    if(MouseY < byte(0))
    {
        MouseY = 0.0000000;
    }
    NewFocusWindow = Root.CheckKeyFocusWindow();
    // End:0x4E1
    if(NewFocusWindow != Root.KeyFocusWindow)
    {
        Root.KeyFocusWindow.KeyFocusExit();
        Root.KeyFocusWindow = NewFocusWindow;
        Root.KeyFocusWindow.KeyFocusEnter();
    }
    Root.MoveMouse(MouseX, MouseY);
    Root.WindowEvent(9, Canvas, MouseX, MouseY, 0);
    // End:0x543
    if(bUWindowActive || bQuickKeyEnable)
    {
        Root.DrawMouse(Canvas);
    }
    return;
}

event DrawLevelInfo(Canvas C, string URL)
{
    local float SizeX, SizeY;
    local string Index, Text;
    local int Dot, cards, secrets;

    SizeX = (256.0000000 * FrameX) / 640.0000000;
    SizeY = (256.0000000 * FrameY) / 480.0000000;
    Dot = InStr(URL, ".");
    // End:0x5F
    if(Dot >= 0)
    {
        URL = Left(URL, Dot);
    }
    LogInternal("NextURL = " $ URL);
    C.bCenter = true;
    C.OrgX = FrameX * 0.1500000;
    C.ClipX = FrameX * 0.7000000;
    C.DrawColor.R = 0;
    C.DrawColor.G = 0;
    C.DrawColor.B = 0;
    Index = Localize("text", "n_" $ URL, "Dobby");
    Text = Localize("text", "level_name_" $ Index, "HGame");
    // End:0x1B9
    if(Left(Text, 1) != "<")
    {
        C.CurX = FrameX * 0.3500000;
        C.CurY = FrameY * 0.2500000;
        C.Font = LocalBigFont;
        C.__NFUN_465__(Text);
    }
    Text = Localize("text", "objective_" $ Index, "HGame");
    // End:0x250
    if(Left(Text, 1) != "<")
    {
        C.CurX = FrameX * 0.3500000;
        C.CurY = FrameY * 0.5000000;
        C.Font = LocalMedFont;
        C.__NFUN_465__(Text);
    }
    // End:0x3E4
    if(bInHubFlow)
    {
        Text = Localize("text", "secret_" $ URL, "Dobby");
        cards = int(Left(Text, 1));
        secrets = int(Mid(Text, 2, 1));
        C.Font = LocalSmallFont;
        C.CurY = FrameY * 0.7000000;
        // End:0x368
        if(cards > 0)
        {
            C.CurX = FrameX * 0.3500000;
            Text = Localize("all", "find_wizard_text_0" $ string(cards), "Pickup");
            // End:0x34D
            if(Left(Text, 1) != "<")
            {
                C.__NFUN_465__(Text);
            }
            C.CurY = FrameY * 0.7500000;
        }
        // End:0x3E4
        if(secrets > 0)
        {
            C.CurX = FrameX * 0.3500000;
            Text = Localize("all", "find_secret_text_0" $ string(secrets), "Pickup");
            // End:0x3E4
            if(Left(Text, 1) != "<")
            {
                C.__NFUN_465__(Text);
            }
        }
    }
    return;
}

exec function ChangedCCState(bool B)
{
    bCCEnabled = B;
    SaveConfig();
    return;
}

exec function AddAir(float air)
{
    // End:0x4E
    if(Kenai(Viewport.Actor).SalmonRunManager != none)
    {
        Kenai(Viewport.Actor).SalmonRunManager.fCountdownTime += air;
    }
    return;
}

state UWindow
{
    event bool KeyType(Console.EInputKey Key)
    {
        // End:0x2D
        if(Root != none)
        {
            Root.WindowEvent(8, none, MouseX, MouseY, bool(Key));
        }
        return true;
        return;
    }

    event bool KeyEvent(Console.EInputKey Key, Console.EInputAction Action, float Delta)
    {
        local byte k;

        IdleKeyboardTime = 0.0000000;
        // End:0x94
        if(ResTimeOutSettings != "")
        {
            LogInternal("HPConsole : setRes");
            Viewport.Actor.ConsoleCommand("SetRes " $ ResTimeOutSettings);
            ResTimeOutSettings = "";
            // End:0x94
            if(FEOptionsPage(menuBook.curPage) != none)
            {
                FEOptionsPage(menuBook.curPage).LoadVideoSettings();
            }
        }
        k = Key;
        // End:0xC5
        if(menuBook.KeyEvent(Key, Action, Delta))
        {
            return true;            
        }
        else
        {
            switch(Action)
            {
                // End:0x123
                case 3:
                    switch(k)
                    {
                        // End:0x10D
                        case 1:
                            // End:0x10A
                            if(Root != none)
                            {
                                Root.WindowEvent(1, none, MouseX, MouseY, bool(k));
                            }
                            // End:0x120
                            break;
                        // End:0x11D
                        case 18:
                            bAltDown = false;
                            // End:0x120
                            break;
                        // End:0xFFFF
                        default:
                            break;
                    }
                    // End:0x1A2
                    break;
                // End:0x19F
                case 1:
                    switch(k)
                    {
                        // End:0x17B
                        case 115:
                            // End:0x163
                            if(bAltDown)
                            {
                                // End:0x160
                                if(!bQuitting)
                                {
                                    bQuitting = true;
                                    Root.DoQuitGame(false);
                                }                                
                            }
                            else
                            {
                                SCWindow.Close();
                                CloseUWindow();
                            }
                            // End:0x19C
                            break;
                        // End:0x18B
                        case 18:
                            bAltDown = true;
                            // End:0x19C
                            break;
                        // End:0x199
                        case 118:
                            ToggleDebugMode();
                            // End:0x19C
                            break;
                        // End:0xFFFF
                        default:
                            break;
                    }
                    // End:0x1A2
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            return super.KeyEvent(Key, Action, Delta);
        }
        return;
    }
Begin:

    stop;            
}

defaultproperties
{
    bShootingRange=true
    bScreenShotsAllowed=true
    fSlomoSpeed=1.0000000
    bCCEnabled=true
    FadeOutTime=0.5000000
    FadeInTime=1.0000000
    PausedMessage="PRESS ESC TO EXIT"
    PrecachingMessage="ENTERING"
}