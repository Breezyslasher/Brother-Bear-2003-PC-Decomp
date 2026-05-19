class PlayerPawn extends Pawn
    native
    nativereplication
    config(User)
    notplaceable;

enum EDifficulty
{
    DifficultyEasy,                 // 0
    DifficultyMedium,               // 1
    DifficultyHard                  // 2
};

enum EObjectDetail
{
    ObjectDetailVeryHigh,           // 0
    ObjectDetailHigh,               // 1
    ObjectDetailMedium,             // 2
    ObjectDetailLow,                // 3
    ObjectDetailVeryLow             // 4
};

var const Player Player;
var() bool bIsMainPlayer;
var globalconfig string Password;
var travel float DodgeClickTimer;
var(Movement) globalconfig float DodgeClickTime;
var(Movement) globalconfig float Bob;
var float LandBob;
var float AppliedBob;
var float bobtime;
var int ShowFlags;
var int RendMap;
var int Misc1;
var int Misc2;
var Actor ViewTarget;
var Plane FlashFog;
var HUD myHUD;
var ScoreBoard Scoring;
var Class<HUD> HUDType;
var Class<ScoreBoard> ScoringType;
var Plane DesiredFlashFog;
var Plane ConstantGlowFog;
var Plane InstantFog;
var float FadeRate;
var globalconfig float DesiredFOV;
var globalconfig float DefaultFOV;
var transient bool LastDistanceFogEnabled;
var transient Color LastDistanceFogColor;
var transient float LastDistanceFogStart;
var transient float LastDistanceFogEnd;
var float CurrentDistanceFogEnd;
var transient float TimeSinceLastFogChange;
var transient int LastZone;
var string Song;
var Actor.EMusicTransition Transition;
var const bool bSongFinished;
var float shaketimer;
var int ShakeMag;
var float ShakeVert;
var float maxshake;
var float verttimer;
var(Pawn) Class<Carcass> CarcassType;
var globalconfig travel float MyAutoAim;
var globalconfig travel float Handedness;
var(Sounds) Sound JumpSound;
var bool bAdmin;
var() globalconfig bool bLookUpStairs;
var() globalconfig bool bSnapToLevel;
var() globalconfig bool bAlwaysMouseLook;
var() globalconfig bool bAutoJump;
var globalconfig bool bKeyboardLook;
var bool bWasForward;
var bool bWasBack;
var bool bWasLeft;
var bool bWasRight;
var bool bEdgeForward;
var bool bEdgeBack;
var bool bEdgeLeft;
var bool bEdgeRight;
var bool bIsCrouching;
var bool bShakeDir;
var bool bAnimTransition;
var bool bIsTurning;
var bool bFrozen;
var bool bBadConnectionAlert;
var globalconfig bool bInvertMouse;
var bool bShowScores;
var bool bShowMenu;
var bool bSpecialMenu;
var bool bWokeUp;
var bool bPressedJump;
var bool bUpdatePosition;
var bool bDelayedCommand;
var bool bRising;
var bool bReducedVis;
var bool bCenterView;
var() globalconfig bool bMaxMouseSmoothing;
var bool bMouseZeroed;
var bool bReadyToPlay;
var globalconfig bool bNoFlash;
var globalconfig bool bNoVoices;
var globalconfig bool bMessageBeep;
var bool bZooming;
var() bool bSinglePlayer;
var bool bJustFired;
var bool bJustAltFired;
var bool bIsTyping;
var bool bFixedCamera;
var globalconfig bool bNeverAutoSwitch;
var bool bJumpStatus;
var bool bUpdating;
var bool bCheatsEnabled;
var bool bCorraledByMover;
var float fSavedGroundSpeed;
var float ZoomLevel;
var Class<Menu> SpecialMenu;
var string DelayedCommand;
var globalconfig float MouseSensitivity;
var globalconfig name WeaponPriority[50];
var globalconfig PlayerPawn.EDifficulty Difficulty;
var globalconfig PlayerPawn.EObjectDetail ObjectDetail;
var float SmoothMouseX;
var float SmoothMouseY;
var float BorrowedMouseX;
var float BorrowedMouseY;
var() globalconfig float MouseSmoothThreshold;
var float MouseZeroTime;
var input float aBaseX;
var input float aBaseY;
var input float aBaseZ;
var input float aMouseX;
var input float aMouseY;
var input float aForward;
var input float aTurn;
var input float aStrafe;
var input float aUp;
var input float aLookUp;
var input float aExtra4;
var input float aExtra3;
var input float aExtra2;
var input float aExtra1;
var input float aExtra0;
var float aSideMove;
var SavedMove SavedMoves;
var SavedMove FreeMoves;
var SavedMove PendingMove;
var float CurrentTimeStamp;
var float LastUpdateTime;
var float ServerTimeStamp;
var float TimeMargin;
var float ClientUpdateTime;
var globalconfig float MaxTimeMargin;
var string ProgressMessage[8];
var Color ProgressColor[8];
var float ProgressTimeOut;
var localized string QuickSaveString;
var localized string NoPauseMessage;
var localized string ViewingFrom;
var localized string OwnCamera;
var localized string FailedView;
var GameReplicationInfo GameReplicationInfo;
var() private globalconfig string ngWorldSecret;
var() globalconfig bool ngSecretSet;
var bool ReceivedSecretChecksum;
var Rotator TargetViewRotation;
var float TargetEyeHeight;
var Vector TargetWeaponViewOffset;
var int DemoViewPitch;
var int DemoViewYaw;
var float LastPlaySound;
var float LastMessageWindow;
var bool bactionPressed;
var float aForMove;
var BoundingBox ScreenBoundingBox;
var bool bMakeScreenBoundingBox;
var Actor DontBlockViewActor;
var() float fFadeBlockingOpacityMin;
var() float fFadeRate;
var travel bool bShowLoadingScreen;
var int TotalGameStateTokens;
var int GameStateTokenLen;
var(GameState) const editconst string GameStateMasterList;
var(GameState) travel string CurrentGameState;
var bool bLumosOn;
var float fLumosRadius;
var bool bQueuedToSaveGame;
var string OptionSaveScreenBMP;
var bool bIsCaptured;
var input byte bMouseAltFire;
var input byte bKeyAltFire;

replication
{
    // Pos:0x04D
    unreliable if(bool(Role) < bool(ROLE_Authority))
        CallForHelp;

    // Pos:0x063
    unreliable if(bool(Role) < bool(ROLE_Authority))
        Fly, Ghost, 
        ServerMove, Walk;

    // Pos:0x091
    unreliable if(bool(Role) == bool(ROLE_Authority))
        ClientFlash, ClientInstantFlash, 
        ClientShake, SetFOVAngle;

    // Pos:0x09C
    unreliable if((bool(Role) == bool(ROLE_Authority)) && !bDemoRecording)
        ClientPlaySound;

    // Pos:0x0B4
    unreliable if(bool(RemoteRole) == bool(ROLE_AutonomousProxy))
        ClientAdjustPosition;

    // Pos:0x000
    reliable if(bNetOwner && bool(Role) == bool(ROLE_Authority))
        GameReplicationInfo, HUDType, 
        ScoringType, ViewTarget, 
        bCheatsEnabled, bFixedCamera;

    // Pos:0x016
    reliable if(bNetOwner && bool(Role) == bool(ROLE_Authority))
        TargetEyeHeight, TargetViewRotation, 
        TargetWeaponViewOffset;

    // Pos:0x02C
    reliable if(bDemoRecording && bool(Role) == bool(ROLE_Authority))
        DemoViewPitch, DemoViewYaw;

    // Pos:0x042
    reliable if(bool(Role) < bool(ROLE_Authority))
        Password, bReadyToPlay;

    // Pos:0x058
    reliable if(bool(Role) < bool(ROLE_Authority))
        ActivateItem, ActivateTranslator, 
        Admin, AdminLogin, 
        AdminLogout, BehindView, 
        ChangeName, ChangeTeam, 
        GetWeapon, God, 
        Grab, Kick, 
        KickBan, KillAll, 
        Mutate, NeverSwitchOnPickup, 
        NextWeapon, Pause, 
        PlayersOnly, PrevItem, 
        PrevWeapon, RememberSpot, 
        RestartLevel, Say, 
        ServerAddBots, ServerChangeSkin, 
        ServerFeignDeath, ServerNeverSwitchOnPickup, 
        ServerReStartGame, ServerReStartPlayer, 
        ServerSetHandedness, ServerSetSloMo, 
        ServerSetWeaponPriority, ServerTaunt, 
        ServerUpdateWeapons, SetPause, 
        ShowInventory, ShowPath, 
        Speech, Suicide, 
        Summon, SwitchCoopLevel, 
        SwitchLevel, SwitchWeapon, 
        TeamSay, ThrowWeapon, 
        Typing, ViewClass, 
        ViewPlayer, ViewPlayerNum, 
        ViewSelf;

    // Pos:0x06E
    reliable if((bool(Role) == bool(ROLE_Authority)) && !bDemoRecording)
        ClientTravel;

    // Pos:0x086
    reliable if(bool(Role) == bool(ROLE_Authority))
        ClearProgressMessages, ClientAdjustGlow, 
        ClientChangeTeam, ClientReliablePlaySound, 
        ClientReplicateSkins, ClientSetMusic, 
        ClientWeaponEvent, EndZoom, 
        SetDesiredFOV, SetProgressColor, 
        SetProgressMessage, SetProgressTime, 
        StartZoom, StopZoom, 
        ToggleZoom;
}

// Export UPlayerPawn::execClientTravel(FFrame&, void* const)
native event ClientTravel(string URL, Actor.ETravelType TravelType, bool bItems);

// Export UPlayerPawn::execResetKeyboard(FFrame&, void* const)
native(544) final function ResetKeyboard();

// Export UPlayerPawn::execUpdateURL(FFrame&, void* const)
native(546) final function UpdateURL(string NewOption, string NewValue, bool bSaveDefault);

// Export UPlayerPawn::execGetDefaultURL(FFrame&, void* const)
native final function string GetDefaultURL(string Option);

// Export UPlayerPawn::execGetEntryLevel(FFrame&, void* const)
native final function LevelInfo GetEntryLevel();

// Export UPlayerPawn::execGetPlayerNetworkAddress(FFrame&, void* const)
native final function string GetPlayerNetworkAddress();

// Export UPlayerPawn::execConsoleCommand(FFrame&, void* const)
native function string ConsoleCommand(string Command);

// Export UPlayerPawn::execCopyToClipboard(FFrame&, void* const)
native function CopyToClipboard(string Text);

// Export UPlayerPawn::execPasteFromClipboard(FFrame&, void* const)
native function string PasteFromClipboard();

function InitPlayerReplicationInfo()
{
    super.InitPlayerReplicationInfo();
    PlayerReplicationInfo.bAdmin = bAdmin;
    return;
}

function SaveGame()
{
    ClientMessage("Going to save game...");
    bQueuedToSaveGame = true;
    return;
}

function ResetDistanceFogParams()
{
    LastDistanceFogEnabled = false;
    LastDistanceFogStart = 40.0000000;
    LastDistanceFogEnd = 800.0000000;
    LastDistanceFogColor.R = 181;
    LastDistanceFogColor.G = 181;
    LastDistanceFogColor.B = bool(255);
    return;
}

event PreClientTravel()
{
    return;
}

exec function Ping()
{
    ClientMessage("Current ping is" @ string(PlayerReplicationInfo.Ping));
    return;
}

function ClientWeaponEvent(name EventType)
{
    // End:0x1F
    if(Weapon != none)
    {
        Weapon.ClientWeaponEvent(EventType);
    }
    return;
}

simulated event RenderOverlays(Canvas Canvas)
{
    // End:0x1F
    if(Weapon != none)
    {
        Weapon.RenderOverlays(Canvas);
    }
    // End:0x3E
    if(myHUD != none)
    {
        myHUD.RenderOverlays(Canvas);
    }
    return;
}

function ClientReplicateSkins(Texture Skin1, optional Texture Skin2, optional Texture Skin3, optional Texture Skin4)
{
    LogInternal((((((("Getting " $ string(Skin1)) $ ", ") $ string(Skin2)) $ ", ") $ string(Skin3)) $ ", ") $ string(Skin4));
    return;
    return;
}

function CheckBob(float DeltaTime, float Speed2D, Vector Y)
{
    local float OldBobTime;

    OldBobTime = bobtime;
    // End:0x2E
    if(Speed2D < byte(10))
    {
        bobtime += (0.2000000 * DeltaTime);        
    }
    else
    {
        bobtime += (DeltaTime * (0.3000000 + ((0.7000000 * Speed2D) / GroundSpeed)));
    }
    WalkBob = (((Y * 0.6500000) * Bob) * Speed2D) * Sin(6.0000000 * bobtime);
    AppliedBob = AppliedBob * (byte(1) - FMin(1.0000000, 16.0000000 * DeltaTime));
    // End:0xEF
    if(LandBob > 0.0100000)
    {
        AppliedBob += (FMin(1.0000000, 16.0000000 * DeltaTime) * LandBob);
        LandBob *= (byte(1) - (byte(8) * DeltaTime));
    }
    // End:0x12B
    if(Speed2D < byte(10))
    {
        WalkBob.Z = AppliedBob + ((Bob * byte(30)) * Sin(12.0000000 * bobtime));        
    }
    else
    {
        WalkBob.Z = AppliedBob + ((Bob * Speed2D) * Sin(12.0000000 * bobtime));
    }
    return;
}

exec function ViewPlayerNum(optional int Num)
{
    local Pawn P;

    // End:0x35
    if(!PlayerReplicationInfo.bIsSpectator && !Level.Game.bTeamGame)
    {
        return;
    }
    // End:0x17F
    if(Num >= 0)
    {
        P = Pawn(ViewTarget);
        // End:0xA3
        if(((P != none) && P.bIsPlayer) && P.PlayerReplicationInfo.TeamID == Num)
        {
            ViewTarget = none;
            bBehindView = false;
            return;
        }
        P = Level.PawnList;
        J0xB7:

        // End:0x17D [Loop If]
        if(P != none)
        {
            // End:0x166
            if((((P.PlayerReplicationInfo != none) && bool(P.PlayerReplicationInfo.Team) == bool(PlayerReplicationInfo.Team)) && !P.PlayerReplicationInfo.bIsSpectator) && P.PlayerReplicationInfo.TeamID == Num)
            {
                // End:0x164
                if(P != self)
                {
                    ViewTarget = P;
                    bBehindView = true;
                }
                return;
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0xB7;
        }
        return;
    }
    // End:0x245
    if(bool(Role) == bool(ROLE_Authority))
    {
        ViewClass(Class'Engine.Pawn', true);
        J0x199:

        // End:0x1F0 [Loop If]
        if((ViewTarget != none) && !Pawn(ViewTarget).bIsPlayer || Pawn(ViewTarget).PlayerReplicationInfo.bIsSpectator)
        {
            ViewClass(Class'Engine.Pawn', true);
            // [Loop Continue]
            goto J0x199;
        }
        // End:0x22D
        if(ViewTarget != none)
        {
            ClientMessage(ViewingFrom @ Pawn(ViewTarget).PlayerReplicationInfo.PlayerName, 'Event', true);            
        }
        else
        {
            ClientMessage(ViewingFrom @ OwnCamera, 'Event', true);
        }
    }
    return;
}

exec function Profile()
{
    LogInternal("Average AI Time" @ string(Level.AvgAITime));
    LogInternal(" < 5% " $ string(Level.AIProfile[0]));
    LogInternal(" < 10% " $ string(Level.AIProfile[1]));
    LogInternal(" < 15% " $ string(Level.AIProfile[2]));
    LogInternal(" < 20% " $ string(Level.AIProfile[3]));
    LogInternal(" < 25% " $ string(Level.AIProfile[4]));
    LogInternal(" < 30% " $ string(Level.AIProfile[5]));
    LogInternal(" < 35% " $ string(Level.AIProfile[6]));
    LogInternal(" > 35% " $ string(Level.AIProfile[7]));
    return;
}

exec function Admin(string CommandLine)
{
    local string Result;

    // End:0x1A
    if(bAdmin)
    {
        Result = ConsoleCommand(CommandLine);
    }
    // End:0x31
    if(Result != "")
    {
        ClientMessage(Result);
    }
    return;
}

exec function AdminLogin(string Password)
{
    Level.Game.AdminLogin(self, Password);
    return;
}

exec function AdminLogout()
{
    Level.Game.AdminLogout(self);
    return;
}

exec function SShot(optional string FileName)
{
    local float B;

    B = float(ConsoleCommand("get ini:Engine.Engine.ViewportManager Brightness"));
    ConsoleCommand("set ini:Engine.Engine.ViewportManager Brightness 0.65");
    ConsoleCommand("flush");
    ConsoleCommand("shot " $ FileName);
    ConsoleCommand("set ini:Engine.Engine.ViewportManager Brightness " $ string(B));
    ConsoleCommand("flush");
    return;
}

exec function Thumbnail(int iResX, int iResY, string FileName)
{
    local float B;

    B = float(ConsoleCommand("get ini:Engine.Engine.ViewportManager Brightness"));
    ConsoleCommand("set ini:Engine.Engine.ViewportManager Brightness 0.65");
    ConsoleCommand("flush");
    ConsoleCommand((("thumbnail x=" $ string(iResX)) $ " y=") $ string(iResY));
    ConsoleCommand("saveThumbnail " $ FileName);
    ConsoleCommand("set ini:Engine.Engine.ViewportManager Brightness " $ string(B));
    ConsoleCommand("flush");
    return;
}

exec function PlayerList()
{
    local PlayerReplicationInfo PRI;

    LogInternal("Player List:");
    // End:0x51
    foreach AllActors(Class'Engine.PlayerReplicationInfo', PRI)
    {
        LogInternal(((PRI.PlayerName @ "( ping") @ string(PRI.Ping)) $ ")");        
    }    
    return;
}

event ReceiveLocalizedMessage(Class<LocalMessage> Message, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
    Message.static.ClientReceive(self, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
    return;
}

event ClientMessage(coerce string S, optional name Type, optional bool bBeep)
{
    // End:0x0D
    if(Player == none)
    {
        return;
    }
    // End:0x27
    if(Type == 'None')
    {
        Type = 'Event';
    }
    // End:0x62
    if(Player.Console != none)
    {
        Player.Console.Message(PlayerReplicationInfo, S, Type);
    }
    // End:0x7C
    if(bBeep && bMessageBeep)
    {
        PlayBeepSound();
    }
    // End:0xA5
    if(myHUD != none)
    {
        myHUD.Message(PlayerReplicationInfo, S, Type);
    }
    return;
}

event TeamMessage(PlayerReplicationInfo PRI, coerce string S, name Type, optional bool bBeep)
{
    // End:0x3B
    if(Player.Console != none)
    {
        Player.Console.Message(PRI, S, Type);
    }
    // End:0x55
    if(bBeep && bMessageBeep)
    {
        PlayBeepSound();
    }
    // End:0x7E
    if(myHUD != none)
    {
        myHUD.Message(PRI, S, Type);
    }
    return;
}

function ClientVoiceMessage(PlayerReplicationInfo Sender, PlayerReplicationInfo Recipient, name MessageType, byte MessageID)
{
    local VoicePack V;

    // End:0x39
    if(((Sender == none) || Sender.VoiceType == none) || Player.Console == none)
    {
        return;
    }
    V = __NFUN_278__(Sender.VoiceType, self);
    // End:0x7F
    if(V != none)
    {
        V.ClientInitialize(Sender, Recipient, MessageType, MessageID);
    }
    return;
}

simulated function PlayBeepSound()
{
    return;
}

function ServerMove(float TimeStamp, Vector InAccel, Vector ClientLoc, bool NewbRun, bool NewbDuck, bool NewbJumpStatus, bool bFired, bool bAltFired, bool bForceFire, bool bForceAltFire, Actor.EDodgeDir DodgeMove, byte ClientRoll, int View, optional byte OldTimeDelta, optional int OldAccel)
{
    local float DeltaTime, clientErr, OldTimeStamp;
    local Rotator DeltaRot, Rot;
    local Vector Accel, LocDiff;
    local int maxPitch, ViewPitch, ViewYaw;
    local Actor OldBase;
    local bool NewbPressedJump, OldbRun, OldbDuck;
    local Actor.EDodgeDir OldDodgeMove;

    // End:0x11
    if(CurrentTimeStamp >= TimeStamp)
    {
        return;
    }
    // End:0x234
    if(bool(OldTimeDelta) != 0)
    {
        OldTimeStamp = (TimeStamp - (byte(OldTimeDelta) / byte(500))) - 0.0010000;
        // End:0x234
        if(CurrentTimeStamp < (OldTimeStamp - 0.0010000))
        {
            Accel.X = byte(OldAccel >>> 23);
            // End:0x9D
            if(Accel.X > byte(127))
            {
                Accel.X = -1.0000000 * (Accel.X - byte(128));
            }
            Accel.Y = byte(bool(byte(OldAccel >>> 15)) & 255);
            // End:0xEB
            if(Accel.Y > byte(127))
            {
                Accel.Y = -1.0000000 * (Accel.Y - byte(128));
            }
            Accel.Z = byte(bool(byte(OldAccel >>> 7)) & 255);
            // End:0x139
            if(Accel.Z > byte(127))
            {
                Accel.Z = -1.0000000 * (Accel.Z - byte(128));
            }
            Accel *= byte(20);
            OldbRun = (OldAccel & 64) != 0;
            OldbDuck = (OldAccel & 32) != 0;
            NewbPressedJump = (OldAccel & 16) != 0;
            // End:0x192
            if(NewbPressedJump)
            {
                bJumpStatus = NewbJumpStatus;
            }
            switch(OldAccel & 7)
            {
                // End:0x1AC
                case 0:
                    OldDodgeMove = 0;
                    // End:0x1EE
                    break;
                // End:0x1BB
                case 1:
                    OldDodgeMove = 1;
                    // End:0x1EE
                    break;
                // End:0x1CB
                case 2:
                    OldDodgeMove = 2;
                    // End:0x1EE
                    break;
                // End:0x1DB
                case 3:
                    OldDodgeMove = 3;
                    // End:0x1EE
                    break;
                // End:0x1EB
                case 4:
                    OldDodgeMove = 4;
                    // End:0x1EE
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            MoveAutonomous(OldTimeStamp - CurrentTimeStamp, OldbRun, OldbDuck, NewbPressedJump, OldDodgeMove, Accel, rot(0, 0, 0));
            CurrentTimeStamp = OldTimeStamp;
        }
    }
    ViewPitch = View / 32768;
    ViewYaw = 2 * (View - (32768 * ViewPitch));
    ViewPitch *= byte(2);
    Accel = InAccel / byte(10);
    NewbPressedJump = bJumpStatus != NewbJumpStatus;
    bJumpStatus = NewbJumpStatus;
    // End:0x2F2
    if(bFired)
    {
        // End:0x2D0
        if(bForceFire && Weapon != none)
        {
            Weapon.ForceFire();            
        }
        else
        {
            // End:0x2E7
            if(bool(bFire) == 0)
            {
                Fire(0.0000000);
            }
        }
        bFire = 1;        
    }
    else
    {
        bFire = 0;
    }
    // End:0x34D
    if(bAltFired)
    {
        // End:0x32B
        if(bForceAltFire && Weapon != none)
        {
            Weapon.ForceAltFire();            
        }
        else
        {
            // End:0x342
            if(bool(bAltFire) == 0)
            {
                AltFire(0.0000000);
            }
        }
        bAltFire = 1;        
    }
    else
    {
        bAltFire = 0;
    }
    DeltaTime = TimeStamp - CurrentTimeStamp;
    // End:0x3EB
    if(ServerTimeStamp > byte(0))
    {
        TimeMargin += (DeltaTime - (1.0100000 * (Level.TimeSeconds - ServerTimeStamp)));
        // End:0x3EB
        if(TimeMargin > MaxTimeMargin)
        {
            TimeMargin -= DeltaTime;
            // End:0x3D5
            if(TimeMargin < 0.5000000)
            {
                MaxTimeMargin = default.MaxTimeMargin;                
            }
            else
            {
                MaxTimeMargin = 0.5000000;
            }
            DeltaTime = 0.0000000;
        }
    }
    CurrentTimeStamp = TimeStamp;
    ServerTimeStamp = Level.TimeSeconds;
    Rot.Roll = 256 * bool(ClientRoll);
    Rot.Yaw = ViewYaw;
    // End:0x45B
    if((bool(Physics) == bool(3)) || bool(Physics) == bool(4))
    {
        maxPitch = 2;        
    }
    else
    {
        maxPitch = 1;
    }
    // End:0x4F5
    if((ViewPitch > (maxPitch * RotationRate.Pitch)) && ViewPitch < (65536 - (maxPitch * RotationRate.Pitch)))
    {
        // End:0x4CF
        if(ViewPitch < 32768)
        {
            Rot.Pitch = maxPitch * RotationRate.Pitch;            
        }
        else
        {
            Rot.Pitch = 65536 - (maxPitch * RotationRate.Pitch);
        }        
    }
    else
    {
        Rot.Pitch = ViewPitch;
    }
    DeltaRot = Rotation - Rot;
    ViewRotation.Pitch = ViewPitch;
    ViewRotation.Yaw = ViewYaw;
    ViewRotation.Roll = 0;
    SetRotation(Rot);
    OldBase = Base;
    // End:0x5A6
    if((Level.Pauser == "") && DeltaTime > byte(0))
    {
        MoveAutonomous(DeltaTime, NewbRun, NewbDuck, NewbPressedJump, DodgeMove, Accel, DeltaRot);
    }
    // End:0x5E4
    if((Level.TimeSeconds - LastUpdateTime) > (500.0000000 / byte(Player.CurrentNetSpeed)))
    {
        clientErr = 10000.0000000;        
    }
    else
    {
        // End:0x638
        if((Level.TimeSeconds - LastUpdateTime) > (180.0000000 / byte(Player.CurrentNetSpeed)))
        {
            LocDiff = Location - ClientLoc;
            clientErr = LocDiff Dot LocDiff;
        }
    }
    // End:0x6E6
    if(clientErr > byte(3))
    {
        // End:0x673
        if(Mover(Base) != none)
        {
            ClientLoc = Location - Base.Location;            
        }
        else
        {
            ClientLoc = Location;
        }
        LastUpdateTime = Level.TimeSeconds;
        ClientAdjustPosition(TimeStamp, GetStateName(), Physics, ClientLoc.X, ClientLoc.Y, ClientLoc.Z, Velocity.X, Velocity.Y, Velocity.Z, Base);
    }
    return;
}

function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
{
    Acceleration = NewAccel;
    return;
}

final function MoveAutonomous(float DeltaTime, bool NewbRun, bool NewbDuck, bool NewbPressedJump, Actor.EDodgeDir DodgeMove, Vector NewAccel, Rotator DeltaRot)
{
    // End:0x14
    if(NewbRun)
    {
        bRun = 1;        
    }
    else
    {
        bRun = 0;
    }
    // End:0x30
    if(NewbDuck)
    {
        bDuck = 1;        
    }
    else
    {
        bDuck = 0;
    }
    bPressedJump = NewbPressedJump;
    HandleWalking();
    ProcessMove(DeltaTime, NewAccel, DodgeMove, DeltaRot);
    AutonomousPhysics(DeltaTime);
    return;
}

function ClientAdjustPosition(float TimeStamp, name NewState, Actor.EPhysics newPhysics, float NewLocX, float NewLocY, float NewLocZ, float NewVelX, float NewVelY, float NewVelZ, Actor NewBase)
{
    local Decoration Carried;
    local Vector OldLoc, NewLocation;

    // End:0x11
    if(CurrentTimeStamp > TimeStamp)
    {
        return;
    }
    CurrentTimeStamp = TimeStamp;
    NewLocation.X = NewLocX;
    NewLocation.Y = NewLocY;
    NewLocation.Z = NewLocZ;
    Velocity.X = NewVelX;
    Velocity.Y = NewVelY;
    Velocity.Z = NewVelZ;
    SetBase(NewBase);
    // End:0xA9
    if(Mover(NewBase) != none)
    {
        NewLocation += NewBase.Location;
    }
    Carried = carriedDecoration;
    OldLoc = Location;
    bCanTeleport = false;
    SetLocation(NewLocation);
    bCanTeleport = true;
    // End:0x130
    if(Carried != none)
    {
        carriedDecoration = Carried;
        carriedDecoration.SetLocation((NewLocation + carriedDecoration.Location) - OldLoc);
        carriedDecoration.SetPhysics(0);
        carriedDecoration.SetBase(self);
    }
    SetPhysics(newPhysics);
    // End:0x14C
    if(!IsInState(NewState))
    {
        GotoState(NewState);
    }
    bUpdatePosition = true;
    return;
}

function ClientUpdatePosition()
{
    local SavedMove CurrentMove;
    local int realbRun, realbDuck;
    local bool bRealJump;
    local float TotalTime, AdjPCol;
    local Pawn P;
    local Vector Dir;

    bUpdatePosition = false;
    realbRun = bool(bRun);
    realbDuck = bool(bDuck);
    bRealJump = bPressedJump;
    CurrentMove = SavedMoves;
    bUpdating = true;
    J0x40:

    // End:0x270 [Loop If]
    if(CurrentMove != none)
    {
        // End:0xB3
        if(CurrentMove.TimeStamp <= CurrentTimeStamp)
        {
            SavedMoves = CurrentMove.NextMove;
            CurrentMove.NextMove = FreeMoves;
            FreeMoves = CurrentMove;
            FreeMoves.Clear();
            CurrentMove = SavedMoves;            
        }
        else
        {
            // End:0x1DA
            if(TotalTime > byte(0))
            {
                // End:0x1D9
                foreach AllActors(Class'Engine.Pawn', P)
                {
                    // End:0x1D8
                    if(((P != self) && P.Velocity != vect(0.0000000, 0.0000000, 0.0000000)) && P.bBlockPlayers)
                    {
                        Dir = Normal(P.Location - Location);
                        // End:0x1D8
                        if(((Velocity Dot Dir) > byte(0)) && (P.Velocity Dot Dir) > byte(0))
                        {
                            // End:0x1D8
                            if(VSize(P.Location - Location) < ((P.CollisionRadius + CollisionRadius) + (CurrentMove.Delta * GroundSpeed)))
                            {
                                P.MoveSmooth((P.Velocity * 0.5000000) * byte(PlayerReplicationInfo.Ping));
                            }
                        }
                    }                    
                }                
            }
            TotalTime += CurrentMove.Delta;
            MoveAutonomous(CurrentMove.Delta, CurrentMove.bRun, CurrentMove.bDuck, CurrentMove.bPressedJump, CurrentMove.DodgeMove, CurrentMove.Acceleration, rot(0, 0, 0));
            CurrentMove = CurrentMove.NextMove;
        }
        // [Loop Continue]
        goto J0x40;
    }
    bUpdating = false;
    bDuck = bool(realbDuck);
    bRun = bool(realbRun);
    bPressedJump = bRealJump;
    return;
}

final function SavedMove GetFreeMove()
{
    local SavedMove S;

    // End:0x17
    if(FreeMoves == none)
    {
        return __NFUN_278__(Class'Engine.SavedMove');        
    }
    else
    {
        S = FreeMoves;
        FreeMoves = FreeMoves.NextMove;
        S.NextMove = none;
        return S;
    }
    return;
}

function int CompressAccel(int C)
{
    // End:0x1D
    if(C >= 0)
    {
        C = Min(C, 127);        
    }
    else
    {
        C = Min(bool(Abs(byte(C))), 127) + 128;
    }
    return C;
    return;
}

function ReplicateMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
{
    local SavedMove NewMove, OldMove, LastMove;
    local byte ClientRoll;
    local int I;
    local float OldTimeDelta, TotalTime, NetMoveDelta;
    local int OldAccel;
    local Vector BuildAccel, AccelNorm;
    local float AdjPCol;
    local Pawn P;
    local Vector Dir;

    // End:0x20B
    if(PendingMove != none)
    {
        PendingMove.TimeStamp = Level.TimeSeconds;
        // End:0x4F
        if(VSize(NewAccel) > byte(3072))
        {
            NewAccel = byte(3072) * Normal(NewAccel);
        }
        TotalTime = PendingMove.Delta + DeltaTime;
        PendingMove.Acceleration = ((DeltaTime * NewAccel) + (PendingMove.Delta * PendingMove.Acceleration)) / TotalTime;
        // End:0xD7
        if(bool(PendingMove.DodgeMove) == bool(0))
        {
            PendingMove.DodgeMove = DodgeMove;
        }
        PendingMove.bRun = bool(bRun) > 0;
        PendingMove.bDuck = bool(bDuck) > 0;
        PendingMove.bPressedJump = bPressedJump || PendingMove.bPressedJump;
        PendingMove.bFire = (PendingMove.bFire || bJustFired) || bool(bFire) != 0;
        PendingMove.bForceFire = PendingMove.bForceFire || bJustFired;
        PendingMove.bAltFire = (PendingMove.bAltFire || bJustAltFired) || bool(bAltFire) != 0;
        PendingMove.bForceAltFire = PendingMove.bForceAltFire || bJustFired;
        PendingMove.Delta = TotalTime;
    }
    // End:0x36F
    if(SavedMoves != none)
    {
        NewMove = SavedMoves;
        AccelNorm = Normal(NewAccel);
        J0x22E:

        // End:0x2E4 [Loop If]
        if(NewMove.NextMove != none)
        {
            // End:0x2CD
            if((NewMove.bPressedJump || (bool(NewMove.DodgeMove) != bool(0)) && bool(NewMove.DodgeMove) < 5) || (NewMove.Acceleration != NewAccel) && (Normal(NewMove.Acceleration) Dot AccelNorm) < 0.9500000)
            {
                OldMove = NewMove;
            }
            NewMove = NewMove.NextMove;
            // [Loop Continue]
            goto J0x22E;
        }
        // End:0x36F
        if((NewMove.bPressedJump || (bool(NewMove.DodgeMove) != bool(0)) && bool(NewMove.DodgeMove) < 5) || (NewMove.Acceleration != NewAccel) && (Normal(NewMove.Acceleration) Dot AccelNorm) < 0.9500000)
        {
            OldMove = NewMove;
        }
    }
    LastMove = NewMove;
    NewMove = GetFreeMove();
    NewMove.Delta = DeltaTime;
    // End:0x3C1
    if(VSize(NewAccel) > byte(3072))
    {
        NewAccel = byte(3072) * Normal(NewAccel);
    }
    NewMove.Acceleration = NewAccel;
    NewMove.DodgeMove = DodgeMove;
    NewMove.TimeStamp = Level.TimeSeconds;
    NewMove.bRun = bool(bRun) > 0;
    NewMove.bDuck = bool(bDuck) > 0;
    NewMove.bPressedJump = bPressedJump;
    NewMove.bFire = bJustFired || bool(bFire) != 0;
    NewMove.bForceFire = bJustFired;
    NewMove.bAltFire = bJustAltFired || bool(bAltFire) != 0;
    NewMove.bForceAltFire = bJustAltFired;
    // End:0x4F4
    if(Weapon != none)
    {
        Weapon.bPointing = (bool(bFire) != 0) || bool(bAltFire) != 0;
    }
    bJustFired = false;
    bJustAltFired = false;
    // End:0x61E
    foreach AllActors(Class'Engine.Pawn', P)
    {
        // End:0x61D
        if(((P != self) && P.Velocity != vect(0.0000000, 0.0000000, 0.0000000)) && P.bBlockPlayers)
        {
            Dir = Normal(P.Location - Location);
            // End:0x61D
            if(((Velocity Dot Dir) > byte(0)) && (P.Velocity Dot Dir) > byte(0))
            {
                // End:0x61D
                if(VSize(P.Location - Location) < ((P.CollisionRadius + CollisionRadius) + (NewMove.Delta * GroundSpeed)))
                {
                    P.MoveSmooth((P.Velocity * 0.5000000) * byte(PlayerReplicationInfo.Ping));
                }
            }
        }        
    }    
    ProcessMove(NewMove.Delta, NewMove.Acceleration, NewMove.DodgeMove, DeltaRot);
    AutonomousPhysics(NewMove.Delta);
    // End:0x67E
    if(PendingMove == none)
    {
        PendingMove = NewMove;        
    }
    else
    {
        NewMove.NextMove = FreeMoves;
        FreeMoves = NewMove;
        FreeMoves.Clear();
        NewMove = PendingMove;
    }
    NetMoveDelta = FMax(64.0000000 / byte(Player.CurrentNetSpeed), 0.0110000);
    // End:0x740
    if(((!PendingMove.bForceFire && !PendingMove.bForceAltFire) && !PendingMove.bPressedJump) && PendingMove.Delta < (NetMoveDelta - ClientUpdateTime))
    {
        return;        
    }
    else
    {
        // End:0x772
        if((ClientUpdateTime < byte(0)) && PendingMove.Delta < (NetMoveDelta - ClientUpdateTime))
        {
            return;            
        }
        else
        {
            ClientUpdateTime = PendingMove.Delta - NetMoveDelta;
            // End:0x7A6
            if(SavedMoves == none)
            {
                SavedMoves = PendingMove;                
            }
            else
            {
                LastMove.NextMove = PendingMove;
            }
            PendingMove = none;
        }
    }
    // End:0x8D9
    if(OldMove != none)
    {
        OldTimeDelta = FMin(255.0000000, (Level.TimeSeconds - OldMove.TimeStamp) * byte(500));
        BuildAccel = (0.0500000 * OldMove.Acceleration) + vect(0.5000000, 0.5000000, 0.5000000);
        OldAccel = (((CompressAccel(bool(BuildAccel.X))) << 23) + ((CompressAccel(bool(BuildAccel.Y))) << 15)) + ((CompressAccel(bool(BuildAccel.Z))) << 7);
        // End:0x88D
        if(OldMove.bRun)
        {
            OldAccel += 64;
        }
        // End:0x8A8
        if(OldMove.bDuck)
        {
            OldAccel += 32;
        }
        // End:0x8C3
        if(OldMove.bPressedJump)
        {
            OldAccel += 16;
        }
        OldAccel += bool(OldMove.DodgeMove);
    }
    ClientRoll = bool(bool(bool(Rotation.Roll >> 8)) & 255);
    // End:0x915
    if(NewMove.bPressedJump)
    {
        bJumpStatus = !bJumpStatus;
    }
    ServerMove(NewMove.TimeStamp, NewMove.Acceleration * byte(10), Location, NewMove.bRun, NewMove.bDuck, bJumpStatus, NewMove.bFire, NewMove.bAltFire, NewMove.bForceFire, NewMove.bForceAltFire, NewMove.DodgeMove, ClientRoll, ((32767 & (ViewRotation.Pitch / 2)) * 32768) + (32767 & (ViewRotation.Yaw / 2)), int(OldTimeDelta), OldAccel);
    return;
}

function HandleWalking()
{
    local Rotator Carried;

    bIsWalking = ((bool(bRun) != 0) || bool(bDuck) != 0) && !Region.Zone.__NFUN_303__('WarpZoneInfo');
    // End:0x10C
    if(carriedDecoration != none)
    {
        // End:0x69
        if((bool(Role) == bool(ROLE_Authority)) && bool(StandingCount) == 0)
        {
            carriedDecoration = none;
        }
        // End:0x10C
        if(carriedDecoration != none)
        {
            bIsWalking = true;
            // End:0x10C
            if(bool(Role) == bool(ROLE_Authority))
            {
                Carried = Rotator(carriedDecoration.Location - Location);
                Carried.Yaw = ((Carried.Yaw & 65535) - (Rotation.Yaw & 65535)) & 65535;
                // End:0x10C
                if((Carried.Yaw > 3072) && Carried.Yaw < 62463)
                {
                    DropDecoration();
                }
            }
        }
    }
    return;
}

simulated event Destroyed()
{
    super.Destroyed();
    // End:0x1D
    if(myHUD != none)
    {
        myHUD.Destroy();
    }
    // End:0x34
    if(Scoring != none)
    {
        Scoring.Destroy();
    }
    J0x34:

    // End:0x62 [Loop If]
    if(FreeMoves != none)
    {
        FreeMoves.Destroy();
        FreeMoves = FreeMoves.NextMove;
        // [Loop Continue]
        goto J0x34;
    }
    J0x62:

    // End:0x90 [Loop If]
    if(SavedMoves != none)
    {
        SavedMoves.Destroy();
        SavedMoves = SavedMoves.NextMove;
        // [Loop Continue]
        goto J0x62;
    }
    return;
}

function ServerReStartGame()
{
    return;
}

function PlayHit(float Damage, Vector HitLocation, name DamageType, Vector Momentum)
{
    Level.Game.SpecialDamageString = "";
    return;
}

function SetFOVAngle(float newFOV)
{
    FovAngle = newFOV;
    return;
}

function ClientFlash(float Scale, Vector fog)
{
    DesiredFlashFog = PlaneV(0.0010000 * fog, Scale);
    return;
}

function ClientInstantFlash(float Scale, Vector fog)
{
    InstantFog = PlaneV(0.0010000 * fog, Scale);
    return;
}

simulated function ClientPlaySound(Sound ASound, optional bool bInterrupt, optional bool bVolumeControl)
{
    local Actor SoundPlayer;

    // End:0x19
    if(ViewTarget != none)
    {
        SoundPlayer = ViewTarget;        
    }
    else
    {
        SoundPlayer = self;
    }
    SoundPlayer.__NFUN_264__(ASound, 0, 1.0000000, bInterrupt);
    return;
}

simulated function ClientReliablePlaySound(Sound ASound, optional bool bInterrupt, optional bool bVolumeControl)
{
    ClientPlaySound(ASound, bInterrupt, bVolumeControl);
    return;
}

function ClientAdjustGlow(float Scale, Vector fog)
{
    AddEqual_PlanePlane(ConstantGlowFog, PlaneV(0.0010000 * fog, Scale));
    return;
}

function ClientFadeIn(Vector Color, float Time)
{
    FlashFog = PlaneV(0.0010000 * Color, 0.0000000);
    ConstantGlowFog = PlaneV(0.0010000 * Color, -1.0000000);
    FadeRate = 1.0000000 / Time;
    return;
}

function ClientFadeOut(Vector Color, float Time)
{
    FlashFog = PlaneV(0.0010000 * Color, 1.0000000);
    ConstantGlowFog = PlaneV(0.0010000 * Color, 0.0000000);
    FadeRate = -1.0000000 / Time;
    return;
}

function ClientShake(Vector shake)
{
    return;
}

function ShakeView(float ShakeTime, float RollMag, float vertmag)
{
    ShakeMag = bool(RollMag);
    shaketimer = ShakeTime;
    maxshake = vertmag;
    verttimer = 0.0000000;
    ShakeVert = -1.1000000 * maxshake;
    return;
}

function ClientSetMusic(string NewSong, Actor.EMusicTransition NewTransition)
{
    StopAllMusic(0.0000000);
    PlayMusic(NewSong, 3.0000000);
    Song = NewSong;
    Transition = NewTransition;
    return;
}

function ServerFeignDeath()
{
    return;
}

function ServerSetHandedness(float Hand)
{
    Handedness = Hand;
    // End:0x2A
    if(Weapon != none)
    {
        Weapon.SetHand(Handedness);
    }
    return;
}

function ServerReStartPlayer()
{
    return;
}

function ServerChangeSkin(coerce string SkinName, coerce string FaceName, byte TeamNum)
{
    local string MeshName;

    MeshName = GetItemName(string(Mesh));
    // End:0x48
    if(Level.Game.bCanChangeSkin)
    {
        self.SetMultiSkin(self, SkinName, FaceName, TeamNum);
    }
    return;
}

exec function ShowSpecialMenu(string ClassName)
{
    local Class<Menu> aMenuClass;

    aMenuClass = Class<Menu>(DynamicLoadObject(ClassName, Class'Core.Class'));
    // End:0x3F
    if(aMenuClass != none)
    {
        bSpecialMenu = true;
        SpecialMenu = aMenuClass;
        ShowMenu();
    }
    return;
}

exec function Jump(optional float F)
{
    // End:0x38
    if(!bShowMenu && Level.Pauser == PlayerReplicationInfo.PlayerName)
    {
        SetPause(false);        
    }
    else
    {
        bPressedJump = true;
    }
    return;
}

exec function CauseEvent(name N)
{
    local Actor A;

    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x68
    if((bAdmin || bool(Level.NetMode) == bool(NM_Standalone)) && N != 'None')
    {
        // End:0x67
        foreach AllActors(Class'Engine.Actor', A, N)
        {
            A.Trigger(self, self);            
        }        
    }
    return;
}

exec function Taunt(name Sequence)
{
    // End:0x2F
    if(__NFUN_293__(Sequence) == 'Gesture')
    {
        ServerTaunt(Sequence);
        __NFUN_259__(Sequence, 0.7000000, 0.2000000);
    }
    return;
}

function ServerTaunt(name Sequence)
{
    __NFUN_259__(Sequence, 0.7000000, 0.2000000);
    return;
}

exec function FeignDeath()
{
    return;
}

exec function CallForHelp()
{
    local Pawn P;

    // End:0x42
    if((!Level.Game.bTeamGame || Enemy == none) || Enemy.Health <= 0)
    {
        return;
    }
    P = Level.PawnList;
    J0x56:

    // End:0xC8 [Loop If]
    if(P != none)
    {
        // End:0xB1
        if(P.bIsPlayer && bool(P.PlayerReplicationInfo.Team) == bool(PlayerReplicationInfo.Team))
        {
            P.HandleHelpMessageFrom(self);
        }
        P = P.nextPawn;
        // [Loop Continue]
        goto J0x56;
    }
    return;
}

function damageAttitudeTo(Pawn Other)
{
    // End:0x16
    if(Other != self)
    {
        Enemy = Other;
    }
    return;
}

exec function Grab()
{
    // End:0x14
    if(carriedDecoration == none)
    {
        GrabDecoration();        
    }
    else
    {
        DropDecoration();
    }
    return;
}

exec function Speech(int Type, int Index, int Callsign)
{
    local VoicePack V;

    V = __NFUN_278__(PlayerReplicationInfo.VoiceType, self);
    // End:0x41
    if(V != none)
    {
        V.PlayerSpeech(Type, Index, Callsign);
    }
    return;
}

function PlayChatting()
{
    return;
}

function Typing(bool bTyping)
{
    bIsTyping = bTyping;
    // End:0x9F
    if(bTyping)
    {
        // End:0x56
        if(Level.Game.WorldLog != none)
        {
            Level.Game.WorldLog.LogTypingEvent(true, self);
        }
        // End:0x96
        if(Level.Game.LocalLog != none)
        {
            Level.Game.LocalLog.LogTypingEvent(true, self);
        }
        PlayChatting();        
    }
    else
    {
        // End:0xDF
        if(Level.Game.WorldLog != none)
        {
            Level.Game.WorldLog.LogTypingEvent(false, self);
        }
        // End:0x11F
        if(Level.Game.LocalLog != none)
        {
            Level.Game.LocalLog.LogTypingEvent(false, self);
        }
    }
    return;
}

exec function Say(string Msg)
{
    local Pawn P;

    // End:0xC5
    if(bAdmin && Left(Msg, 1) == "#")
    {
        Msg = Right(Msg, Len(Msg) - 1);
        P = Level.PawnList;
        J0x46:

        // End:0xC3 [Loop If]
        if(P != none)
        {
            // End:0xAC
            if(P.__NFUN_303__('PlayerPawn'))
            {
                PlayerPawn(P).ClearProgressMessages();
                PlayerPawn(P).SetProgressTime(6.0000000);
                PlayerPawn(P).SetProgressMessage(Msg, 0);
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x46;
        }
        return;
    }
    // End:0x1F4
    if(Level.Game.AllowsBroadcast(self, Len(Msg)))
    {
        P = Level.PawnList;
        J0xFC:

        // End:0x1F4 [Loop If]
        if(P != none)
        {
            // End:0x1DD
            if(P.bIsPlayer || P.__NFUN_303__('MessagingSpectator'))
            {
                // End:0x1BE
                if((Level.Game != none) && Level.Game.MessageMutator != none)
                {
                    // End:0x1BB
                    if(Level.Game.MessageMutator.MutatorTeamMessage(self, P, PlayerReplicationInfo, Msg, 'Say', true))
                    {
                        P.TeamMessage(PlayerReplicationInfo, Msg, 'Say', true);
                    }                    
                }
                else
                {
                    P.TeamMessage(PlayerReplicationInfo, Msg, 'Say', true);
                }
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0xFC;
        }
    }
    return;
    return;
}

exec function TeamSay(string Msg)
{
    local Pawn P;

    // End:0x2A
    if(!Level.Game.bTeamGame)
    {
        Say(Msg);
        return;
    }
    // End:0x42
    if(Msg ~= "Help")
    {
        CallForHelp();
        return;
    }
    // End:0x19D
    if(Level.Game.AllowsBroadcast(self, Len(Msg)))
    {
        P = Level.PawnList;
        J0x79:

        // End:0x19D [Loop If]
        if(P != none)
        {
            // End:0x186
            if(P.bIsPlayer && bool(P.PlayerReplicationInfo.Team) == bool(PlayerReplicationInfo.Team))
            {
                // End:0x186
                if(P.__NFUN_303__('PlayerPawn'))
                {
                    // End:0x167
                    if((Level.Game != none) && Level.Game.MessageMutator != none)
                    {
                        // End:0x164
                        if(Level.Game.MessageMutator.MutatorTeamMessage(self, P, PlayerReplicationInfo, Msg, 'TeamSay', true))
                        {
                            P.TeamMessage(PlayerReplicationInfo, Msg, 'TeamSay', true);
                        }                        
                    }
                    else
                    {
                        P.TeamMessage(PlayerReplicationInfo, Msg, 'TeamSay', true);
                    }
                }
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x79;
        }
    }
    return;
}

exec function RestartLevel()
{
    // End:0x35
    if(bAdmin || bool(Level.NetMode) == bool(NM_Standalone))
    {
        ClientTravel("?restart", NM_ListenServer, false);
    }
    return;
}

exec function LocalTravel(string URL)
{
    // End:0x30
    if(bAdmin || bool(Level.NetMode) == bool(NM_Standalone))
    {
        ClientTravel(URL, 2, true);
    }
    return;
}

exec function ThrowWeapon()
{
    // End:0x19
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        return;
    }
    // End:0x72
    if(((Weapon == none) || Weapon.Class == Level.Game.BaseMutator.MutatedDefaultWeapon()) || !Weapon.bCanThrow)
    {
        return;
    }
    Weapon.Velocity = (int(ViewRotation) * byte(500)) + vect(0.0000000, 0.0000000, 220.0000000);
    Weapon.bTossedOut = true;
    TossWeapon();
    // End:0xC6
    if(Weapon == none)
    {
        SwitchToBestWeapon();
    }
    return;
}

function ToggleZoom()
{
    // End:0x18
    if(DefaultFOV != DesiredFOV)
    {
        EndZoom();        
    }
    else
    {
        StartZoom();
    }
    return;
}

function StartZoom()
{
    ZoomLevel = 0.0000000;
    bZooming = true;
    return;
}

function StopZoom()
{
    bZooming = false;
    return;
}

function EndZoom()
{
    bZooming = false;
    DesiredFOV = DefaultFOV;
    return;
}

exec function FOV(float F)
{
    SetDesiredFOV(F);
    return;
}

exec function SetDesiredFOV(float F)
{
    // End:0x6C
    if((((F >= 80.0000000) || Level.bAllowFOV) || bAdmin) || bool(Level.NetMode) == bool(NM_Standalone))
    {
        DefaultFOV = FClamp(F, 1.0000000, 170.0000000);
        DesiredFOV = DefaultFOV;
        SaveConfig();
    }
    return;
}

exec function PrevWeapon()
{
    local int prevGroup;
    local Inventory Inv;
    local Weapon realWeapon, W, Prev;
    local bool bFoundWeapon;

    // End:0x22
    if(bShowMenu || Level.Pauser != "")
    {
        return;
    }
    // End:0x35
    if(Weapon == none)
    {
        SwitchToBestWeapon();
        return;
    }
    prevGroup = 0;
    realWeapon = Weapon;
    // End:0x5D
    if(PendingWeapon != none)
    {
        Weapon = PendingWeapon;
    }
    PendingWeapon = none;
    Inv = Inventory;
    J0x6F:

    // End:0x1E3 [Loop If]
    if(Inv != none)
    {
        W = Weapon(Inv);
        // End:0x1CC
        if(W != none)
        {
            // End:0x139
            if(bool(W.InventoryGroup) == bool(Weapon.InventoryGroup))
            {
                // End:0xEB
                if(W == Weapon)
                {
                    bFoundWeapon = true;
                    // End:0xE8
                    if(Prev != none)
                    {
                        PendingWeapon = Prev;
                        // [Explicit Break]
                        goto J0x1E3;
                    }                    
                }
                else
                {
                    // End:0x136
                    if(!bFoundWeapon && (W.AmmoType == none) || W.AmmoType.AmmoAmount > 0)
                    {
                        Prev = W;
                    }
                }                
            }
            else
            {
                // End:0x1CC
                if(((bool(W.InventoryGroup) < bool(Weapon.InventoryGroup)) && (W.AmmoType == none) || W.AmmoType.AmmoAmount > 0) && bool(W.InventoryGroup) >= prevGroup)
                {
                    prevGroup = bool(W.InventoryGroup);
                    PendingWeapon = W;
                }
            }
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x6F;
    }
    J0x1E3:

    bFoundWeapon = false;
    prevGroup = bool(Weapon.InventoryGroup);
    // End:0x357
    if(PendingWeapon == none)
    {
        Inv = Inventory;
        J0x216:

        // End:0x357 [Loop If]
        if(Inv != none)
        {
            W = Weapon(Inv);
            // End:0x340
            if(W != none)
            {
                // End:0x2D2
                if(bool(W.InventoryGroup) == bool(Weapon.InventoryGroup))
                {
                    // End:0x279
                    if(W == Weapon)
                    {
                        bFoundWeapon = true;                        
                    }
                    else
                    {
                        // End:0x2CF
                        if((bFoundWeapon && PendingWeapon == none) && (W.AmmoType == none) || W.AmmoType.AmmoAmount > 0)
                        {
                            PendingWeapon = W;
                        }
                    }                    
                }
                else
                {
                    // End:0x340
                    if((bool(W.InventoryGroup) > prevGroup) && (W.AmmoType == none) || W.AmmoType.AmmoAmount > 0)
                    {
                        prevGroup = bool(W.InventoryGroup);
                        PendingWeapon = W;
                    }
                }
            }
            Inv = Inv.Inventory;
            // [Loop Continue]
            goto J0x216;
        }
    }
    Weapon = realWeapon;
    // End:0x36F
    if(PendingWeapon == none)
    {
        return;
    }
    Weapon.PutDown();
    return;
}

exec function NextWeapon()
{
    local int nextGroup;
    local Inventory Inv;
    local Weapon realWeapon, W, Prev;
    local bool bFoundWeapon;

    // End:0x22
    if(bShowMenu || Level.Pauser != "")
    {
        return;
    }
    // End:0x35
    if(Weapon == none)
    {
        SwitchToBestWeapon();
        return;
    }
    nextGroup = 100;
    realWeapon = Weapon;
    // End:0x5E
    if(PendingWeapon != none)
    {
        Weapon = PendingWeapon;
    }
    PendingWeapon = none;
    Inv = Inventory;
    J0x70:

    // End:0x1CC [Loop If]
    if(Inv != none)
    {
        W = Weapon(Inv);
        // End:0x1B5
        if(W != none)
        {
            // End:0x122
            if(bool(W.InventoryGroup) == bool(Weapon.InventoryGroup))
            {
                // End:0xD3
                if(W == Weapon)
                {
                    bFoundWeapon = true;                    
                }
                else
                {
                    // End:0x11F
                    if(bFoundWeapon && (W.AmmoType == none) || W.AmmoType.AmmoAmount > 0)
                    {
                        PendingWeapon = W;
                        // [Explicit Break]
                        goto J0x1CC;
                    }
                }                
            }
            else
            {
                // End:0x1B5
                if(((bool(W.InventoryGroup) > bool(Weapon.InventoryGroup)) && (W.AmmoType == none) || W.AmmoType.AmmoAmount > 0) && bool(W.InventoryGroup) < nextGroup)
                {
                    nextGroup = bool(W.InventoryGroup);
                    PendingWeapon = W;
                }
            }
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x70;
    }
    J0x1CC:

    bFoundWeapon = false;
    nextGroup = bool(Weapon.InventoryGroup);
    // End:0x358
    if(PendingWeapon == none)
    {
        Inv = Inventory;
        J0x1FF:

        // End:0x358 [Loop If]
        if(Inv != none)
        {
            W = Weapon(Inv);
            // End:0x341
            if(W != none)
            {
                // End:0x2D3
                if(bool(W.InventoryGroup) == bool(Weapon.InventoryGroup))
                {
                    // End:0x278
                    if(W == Weapon)
                    {
                        bFoundWeapon = true;
                        // End:0x275
                        if(Prev != none)
                        {
                            PendingWeapon = Prev;
                        }                        
                    }
                    else
                    {
                        // End:0x2D0
                        if((!bFoundWeapon && PendingWeapon == none) && (W.AmmoType == none) || W.AmmoType.AmmoAmount > 0)
                        {
                            Prev = W;
                        }
                    }                    
                }
                else
                {
                    // End:0x341
                    if((bool(W.InventoryGroup) < nextGroup) && (W.AmmoType == none) || W.AmmoType.AmmoAmount > 0)
                    {
                        nextGroup = bool(W.InventoryGroup);
                        PendingWeapon = W;
                    }
                }
            }
            Inv = Inv.Inventory;
            // [Loop Continue]
            goto J0x1FF;
        }
    }
    Weapon = realWeapon;
    // End:0x370
    if(PendingWeapon == none)
    {
        return;
    }
    Weapon.PutDown();
    return;
}

exec function Mutate(string MutateString)
{
    // End:0x19
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        return;
    }
    Level.Game.BaseMutator.Mutate(MutateString, self);
    return;
}

exec function QuickSave()
{
    // End:0x61
    if(((Health > 0) && bool(Level.NetMode) == bool(NM_Standalone)) && !Level.Game.bDeathMatch)
    {
        ClientMessage(QuickSaveString);
        ConsoleCommand("SaveGame 9");
    }
    return;
}

exec function QuickLoad()
{
    // End:0x48
    if((bool(Level.NetMode) == bool(NM_Standalone)) && !Level.Game.bDeathMatch)
    {
        ClientTravel("?load=9", 0, false);
    }
    return;
}

exec function Kick(string S)
{
    local Pawn aPawn;

    // End:0x0D
    if(!bAdmin)
    {
        return;
    }
    aPawn = Level.PawnList;
    J0x21:

    // End:0xB8 [Loop If]
    if(aPawn != none)
    {
        // End:0xA1
        if((aPawn.bIsPlayer && aPawn.PlayerReplicationInfo.PlayerName ~= S) && (PlayerPawn(aPawn) == none) || NetConnection(PlayerPawn(aPawn).Player) != none)
        {
            aPawn.Destroy();
            return;
        }
        aPawn = aPawn.nextPawn;
        // [Loop Continue]
        goto J0x21;
    }
    return;
}

exec function KickBan(string S)
{
    local Pawn aPawn;
    local string IP;
    local int J;

    // End:0x0D
    if(!bAdmin)
    {
        return;
    }
    aPawn = Level.PawnList;
    J0x21:

    // End:0x1B8 [Loop If]
    if(aPawn != none)
    {
        // End:0x1A1
        if((aPawn.bIsPlayer && aPawn.PlayerReplicationInfo.PlayerName ~= S) && (PlayerPawn(aPawn) == none) || NetConnection(PlayerPawn(aPawn).Player) != none)
        {
            IP = PlayerPawn(aPawn).GetPlayerNetworkAddress();
            // End:0x193
            if(Level.Game.CheckIPPolicy(IP))
            {
                IP = Left(IP, InStr(IP, ":"));
                LogInternal("Adding IP Ban for: " $ IP);
                J = 0;
                J0x109:

                // End:0x146 [Loop If]
                if(J < 50)
                {
                    // End:0x13C
                    if(Level.Game.IPPolicies[J] == "")
                    {
                        // [Explicit Break]
                        goto J0x146;
                    }
                    J++;
                    // [Loop Continue]
                    goto J0x109;
                }
                J0x146:

                // End:0x17E
                if(J < 50)
                {
                    Level.Game.IPPolicies[J] = "DENY," $ IP;
                }
                Level.Game.SaveConfig();
            }
            aPawn.Destroy();
            return;
        }
        aPawn = aPawn.nextPawn;
        // [Loop Continue]
        goto J0x21;
    }
    return;
}

function bool SetPause(bool bPause)
{
    return Level.Game.SetPause(bPause, self);
    return;
}

exec function SetMouseSmoothThreshold(float F)
{
    MouseSmoothThreshold = FClamp(F, 0.0000000, 0.1000000);
    SaveConfig();
    return;
}

exec function SetMaxMouseSmoothing(bool B)
{
    bMaxMouseSmoothing = B;
    SaveConfig();
    return;
}

exec function Pause()
{
    // End:0x0B
    if(bShowMenu)
    {
        return;
    }
    // End:0x33
    if(!SetPause(Level.Pauser == ""))
    {
        ClientMessage(NoPauseMessage);
    }
    return;
}

exec function ActivateInventoryItem(Class InvItem)
{
    local Inventory Inv;

    Inv = FindInventoryType(InvItem);
    // End:0x2B
    if(Inv != none)
    {
        Inv.Activate();
    }
    return;
}

exec function ActivateTranslator()
{
    // End:0x22
    if(bShowMenu || Level.Pauser != "")
    {
        return;
    }
    // End:0x3D
    if(Inventory != none)
    {
        Inventory.ActivateTranslator(false);
    }
    return;
}

exec function ActivateHint()
{
    // End:0x22
    if(bShowMenu || Level.Pauser != "")
    {
        return;
    }
    // End:0x3D
    if(Inventory != none)
    {
        Inventory.ActivateTranslator(true);
    }
    return;
}

exec function ChangeHud()
{
    // End:0x1B
    if(myHUD != none)
    {
        myHUD.ChangeHud(1);
    }
    myHUD.SaveConfig();
    return;
}

exec function ChangeCrosshair()
{
    // End:0x1B
    if(myHUD != none)
    {
        myHUD.ChangeCrosshair(1);
    }
    myHUD.SaveConfig();
    return;
}

event PreRender(Canvas Canvas)
{
    // End:0x22
    if(myHUD != none)
    {
        myHUD.PreRender(Canvas);        
    }
    else
    {
        // End:0x4E
        if((Viewport(Player) != none) && HUDType != none)
        {
            myHUD = __NFUN_278__(HUDType, self);
        }
    }
    return;
}

event PostRender(Canvas Canvas)
{
    // End:0x22
    if(myHUD != none)
    {
        myHUD.PostRender(Canvas);        
    }
    else
    {
        // End:0x4E
        if((Viewport(Player) != none) && HUDType != none)
        {
            myHUD = __NFUN_278__(HUDType, self);
        }
    }
    return;
}

exec function FunctionKey(byte Num)
{
    return;
}

exec function SwitchWeapon(byte F)
{
    local Weapon NewWeapon;

    // End:0x41
    if(bShowMenu || Level.Pauser != "")
    {
        // End:0x3F
        if(myHUD != none)
        {
            myHUD.InputNumber(F);
        }
        return;
    }
    // End:0x4E
    if(Inventory == none)
    {
        return;
    }
    // End:0x95
    if((Weapon != none) && Weapon.Inventory != none)
    {
        NewWeapon = Weapon.Inventory.WeaponChange(F);        
    }
    else
    {
        NewWeapon = none;
    }
    // End:0xC1
    if(NewWeapon == none)
    {
        NewWeapon = Inventory.WeaponChange(F);
    }
    // End:0xCE
    if(NewWeapon == none)
    {
        return;
    }
    // End:0xED
    if(Weapon == none)
    {
        PendingWeapon = NewWeapon;
        ChangedWeapon();        
    }
    else
    {
        // End:0x122
        if(Weapon != NewWeapon)
        {
            PendingWeapon = NewWeapon;
            // End:0x122
            if(!Weapon.PutDown())
            {
                PendingWeapon = none;
            }
        }
    }
    return;
}

exec function GetWeapon(Class<Weapon> NewWeaponClass)
{
    local Inventory Inv;

    // End:0x41
    if(((Inventory == none) || NewWeaponClass == none) || (Weapon != none) && Weapon.Class == NewWeaponClass)
    {
        return;
    }
    Inv = Inventory;
    J0x4C:

    // End:0x115 [Loop If]
    if(Inv != none)
    {
        // End:0xFE
        if(Inv.Class == NewWeaponClass)
        {
            PendingWeapon = Weapon(Inv);
            // End:0xED
            if((PendingWeapon.AmmoType != none) && PendingWeapon.AmmoType.AmmoAmount <= 0)
            {
                Pawn(Owner).ClientMessage(PendingWeapon.ItemName $ PendingWeapon.MessageNoAmmo);
                PendingWeapon = none;
                return;
            }
            Weapon.PutDown();
            return;
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x4C;
    }
    return;
}

exec function PrevItem()
{
    local Inventory Inv, LastItem;

    // End:0x22
    if(bShowMenu || Level.Pauser != "")
    {
        return;
    }
    // End:0x44
    if(SelectedItem == none)
    {
        SelectedItem = Inventory.SelectNext();
        return;
    }
    // End:0xB9
    if(SelectedItem.Inventory != none)
    {
        Inv = SelectedItem.Inventory;
        J0x6C:

        // End:0xB9 [Loop If]
        if(Inv != none)
        {
            // End:0x85
            if(Inv == none)
            {
                // [Explicit Break]
                goto J0xB9;
            }
            // End:0xA2
            if(Inv.bActivatable)
            {
                LastItem = Inv;
            }
            Inv = Inv.Inventory;
            // [Loop Continue]
            goto J0x6C;
        }
    }
    J0xB9:

    Inv = Inventory;
    J0xC4:

    // End:0x115 [Loop If]
    if(Inv != SelectedItem)
    {
        // End:0xE1
        if(Inv == none)
        {
            // [Explicit Break]
            goto J0x115;
        }
        // End:0xFE
        if(Inv.bActivatable)
        {
            LastItem = Inv;
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0xC4;
    }
    J0x115:

    // End:0x14F
    if(LastItem != none)
    {
        SelectedItem = LastItem;
        ClientMessage(SelectedItem.ItemName $ SelectedItem.M_Selected);
    }
    return;
}

exec function ActivateItem()
{
    // End:0x22
    if(bShowMenu || Level.Pauser != "")
    {
        return;
    }
    // End:0x3C
    if(SelectedItem != none)
    {
        SelectedItem.Activate();
    }
    return;
}

exec function Fire(optional float F)
{
    bJustFired = true;
    // End:0xA5
    if((bShowMenu || Level.Pauser != "") || bool(Role) < bool(ROLE_Authority))
    {
        // End:0x6E
        if((bool(Role) < bool(ROLE_Authority)) && Weapon != none)
        {
            bJustFired = Weapon.ClientFire(F);
        }
        // End:0xA3
        if(!bShowMenu && Level.Pauser == PlayerReplicationInfo.PlayerName)
        {
            SetPause(false);
        }
        return;
    }
    // End:0xDB
    if(Weapon != none)
    {
        Weapon.bPointing = true;
        PlayFiring();
        Weapon.Fire(F);
    }
    return;
}

exec function AltFire(optional float F)
{
    bJustAltFired = true;
    // End:0xA5
    if((bShowMenu || Level.Pauser != "") || bool(Role) < bool(ROLE_Authority))
    {
        // End:0x6E
        if((bool(Role) < bool(ROLE_Authority)) && Weapon != none)
        {
            bJustAltFired = Weapon.ClientAltFire(F);
        }
        // End:0xA3
        if(!bShowMenu && Level.Pauser == PlayerReplicationInfo.PlayerName)
        {
            SetPause(false);
        }
        return;
    }
    // End:0xDB
    if(Weapon != none)
    {
        Weapon.bPointing = true;
        PlayFiring();
        Weapon.AltFire(F);
    }
    return;
}

event DoJump(optional float F)
{
    // End:0x0D
    if(carriedDecoration != none)
    {
        return;
    }
    // End:0x132
    if(!bIsCrouching && bool(Physics) == bool(1))
    {
        // End:0x50
        if(!bUpdating)
        {
            PlayOwnedSound(JumpSound, 5, 1.5000000, true, 1200.0000000, 1.0000000);
        }
        // End:0xA6
        if((Level.Game != none) && bool(Level.Game.Difficulty) > 0)
        {
            MakeNoise(0.1000000 * byte(Level.Game.Difficulty));
        }
        PlayInAir();
        // End:0xE1
        if((bCountJumps && bool(Role) == bool(ROLE_Authority)) && Inventory != none)
        {
            Inventory.OwnerJumped();
        }
        Velocity.Z += JumpZ;
        // End:0x12D
        if((Base != Level) && Base != none)
        {
            Velocity.Z += Base.Velocity.Z;
        }
        SetPhysics(2);
    }
    return;
}

exec function Suicide()
{
    KilledBy(none);
    return;
}

exec function AlwaysMouseLook(bool B)
{
    ChangeAlwaysMouseLook(B);
    SaveConfig();
    return;
}

function ChangeAlwaysMouseLook(bool B)
{
    bAlwaysMouseLook = B;
    // End:0x1E
    if(bAlwaysMouseLook)
    {
        bLookUpStairs = false;
    }
    return;
}

exec function SnapView(bool B)
{
    ChangeSnapView(B);
    SaveConfig();
    return;
}

function ChangeSnapView(bool B)
{
    bSnapToLevel = B;
    return;
}

exec function StairLook(bool B)
{
    ChangeStairLook(B);
    SaveConfig();
    return;
}

function ChangeStairLook(bool B)
{
    bLookUpStairs = B;
    // End:0x1E
    if(bLookUpStairs)
    {
        bAlwaysMouseLook = false;
    }
    return;
}

exec function SetDodgeClickTime(float F)
{
    ChangeDodgeClickTime(F);
    SaveConfig();
    return;
}

function ChangeDodgeClickTime(float F)
{
    DodgeClickTime = FMin(0.3000000, F);
    return;
}

final function ReplaceText(out string Text, string Replace, string With)
{
    local int I;
    local string Input;

    Input = Text;
    Text = "";
    I = InStr(Input, Replace);
    J0x25:

    // End:0x84 [Loop If]
    if(I != -1)
    {
        Text = (Text $ Left(Input, I)) $ With;
        Input = Mid(Input, I + Len(Replace));
        I = InStr(Input, Replace);
        // [Loop Continue]
        goto J0x25;
    }
    Text = Text $ Input;
    return;
}

exec function SetName(coerce string S)
{
    // End:0x1D
    if(Len(S) > 28)
    {
        S = Left(S, 28);
    }
    ReplaceText(S, " ", "_");
    ChangeName(S);
    UpdateURL("Name", S, true);
    SaveConfig();
    return;
}

exec function Name(coerce string S)
{
    SetName(S);
    return;
}

function ChangeName(coerce string S)
{
    Level.Game.ChangeName(self, S, false);
    return;
}

function ChangeTeam(int N)
{
    local int OldTeam;

    OldTeam = bool(PlayerReplicationInfo.Team);
    Level.Game.ChangeTeam(self, N);
    // End:0x7A
    if(Level.Game.bTeamGame && bool(PlayerReplicationInfo.Team) != OldTeam)
    {
        Died(none, 'None', Location);
    }
    return;
}

function ClientChangeTeam(int N)
{
    local Pawn P;

    // End:0x20
    if(PlayerReplicationInfo != none)
    {
        PlayerReplicationInfo.Team = bool(N);
    }
    // End:0xB0
    if((bool(Level.NetMode) == bool(NM_ListenServer)) && Player == none)
    {
        P = Level.PawnList;
        J0x58:

        // End:0xB0 [Loop If]
        if(P != none)
        {
            // End:0x99
            if(P.__NFUN_303__('PlayerPawn') && Viewport(PlayerPawn(P).Player) != none)
            {
                return;
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x58;
        }
    }
    UpdateURL("Team", string(N), true);
    return;
}

exec function SetAutoAim(float F)
{
    ChangeAutoAim(F);
    SaveConfig();
    return;
}

function ChangeAutoAim(float F)
{
    MyAutoAim = FMax(Level.Game.AutoAim, F);
    return;
}

exec function PlayersOnly()
{
    // End:0x19
    if(bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    Level.bPlayersOnly = !Level.bPlayersOnly;
    return;
}

exec function SetHand(string S)
{
    ChangeSetHand(S);
    SaveConfig();
    return;
}

function ChangeSetHand(string S)
{
    // End:0x1E
    if(S ~= "Left")
    {
        Handedness = 1.0000000;        
    }
    else
    {
        // End:0x3D
        if(S ~= "Right")
        {
            Handedness = -1.0000000;            
        }
        else
        {
            // End:0x5D
            if(S ~= "Center")
            {
                Handedness = 0.0000000;                
            }
            else
            {
                // End:0x7A
                if(S ~= "Hidden")
                {
                    Handedness = 2.0000000;
                }
            }
        }
    }
    ServerSetHandedness(Handedness);
    return;
}

exec function ViewPlayer(string S)
{
    local Pawn P;

    P = Level.PawnList;
    J0x14:

    // End:0x6E [Loop If]
    if(P != none)
    {
        // End:0x57
        if(P.bIsPlayer && P.PlayerReplicationInfo.PlayerName ~= S)
        {
            // [Explicit Break]
            goto J0x6E;
        }
        P = P.nextPawn;
        // [Loop Continue]
        goto J0x14;
    }
    J0x6E:

    // End:0xE9
    if((P != none) && Level.Game.CanSpectate(self, P))
    {
        ClientMessage(ViewingFrom @ P.PlayerReplicationInfo.PlayerName, 'Event', true);
        // End:0xDB
        if(P == self)
        {
            ViewTarget = none;            
        }
        else
        {
            ViewTarget = P;
        }        
    }
    else
    {
        ClientMessage(FailedView);
    }
    bBehindView = ViewTarget != none;
    // End:0x11B
    if(bBehindView)
    {
        ViewTarget.BecomeViewTarget();
    }
    return;
}

exec function CheatView(Class<Actor> aClass)
{
    local Actor Other, first;
    local bool bFound;

    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    first = none;
    // End:0x8C
    foreach AllActors(aClass, Other)
    {
        // End:0x75
        if((first == none) && Other != self)
        {
            first = Other;
            bFound = true;
        }
        // End:0x8B
        if(Other == ViewTarget)
        {
            first = none;
        }        
    }    
    // End:0x143
    if(first != none)
    {
        // End:0x11C
        if((first.__NFUN_303__('Pawn') && Pawn(first).bIsPlayer) && Pawn(first).PlayerReplicationInfo.PlayerName != "")
        {
            ClientMessage(ViewingFrom @ Pawn(first).PlayerReplicationInfo.PlayerName, 'Event', true);            
        }
        else
        {
            ClientMessage(ViewingFrom @ string(first), 'Event', true);
        }
        ViewTarget = first;        
    }
    else
    {
        // End:0x167
        if(bFound)
        {
            ClientMessage(ViewingFrom @ OwnCamera, 'Event', true);            
        }
        else
        {
            ClientMessage(FailedView, 'Event', true);
        }
        ViewTarget = none;
    }
    bBehindView = ViewTarget != none;
    // End:0x1A6
    if(bBehindView)
    {
        ViewTarget.BecomeViewTarget();
    }
    return;
}

exec function ViewSelf()
{
    bBehindView = false;
    ViewTarget = none;
    ClientMessage(ViewingFrom @ OwnCamera, 'Event', true);
    return;
}

exec function ViewClass(Class<Actor> aClass, optional bool bQuiet)
{
    local Actor Other, first;
    local bool bFound;

    // End:0x35
    if((Level.Game != none) && !Level.Game.bCanViewOthers)
    {
        return;
    }
    first = none;
    // End:0xD2
    foreach AllActors(aClass, Other)
    {
        // End:0xBB
        if(((first == none) && Other != self) && (bAdmin && Level.Game == none) || Level.Game.CanSpectate(self, Other))
        {
            first = Other;
            bFound = true;
        }
        // End:0xD1
        if(Other == ViewTarget)
        {
            first = none;
        }        
    }    
    // End:0x194
    if(first != none)
    {
        // End:0x186
        if(!bQuiet)
        {
            // End:0x16D
            if((first.__NFUN_303__('Pawn') && Pawn(first).bIsPlayer) && Pawn(first).PlayerReplicationInfo.PlayerName != "")
            {
                ClientMessage(ViewingFrom @ Pawn(first).PlayerReplicationInfo.PlayerName, 'Event', true);                
            }
            else
            {
                ClientMessage(ViewingFrom @ string(first), 'Event', true);
            }
        }
        ViewTarget = first;        
    }
    else
    {
        // End:0x1D4
        if(!bQuiet)
        {
            // End:0x1C3
            if(bFound)
            {
                ClientMessage(ViewingFrom @ OwnCamera, 'Event', true);                
            }
            else
            {
                ClientMessage(FailedView, 'Event', true);
            }
        }
        ViewTarget = none;
    }
    bBehindView = ViewTarget != none;
    // End:0x202
    if(bBehindView)
    {
        ViewTarget.BecomeViewTarget();
    }
    return;
}

exec function NeverSwitchOnPickup(bool B)
{
    bNeverAutoSwitch = B;
    bNeverSwitchOnPickup = B;
    ServerNeverSwitchOnPickup(B);
    SaveConfig();
    return;
}

function ServerNeverSwitchOnPickup(bool B)
{
    bNeverSwitchOnPickup = B;
    return;
}

exec function InvertMouse(bool B)
{
    bInvertMouse = B;
    SaveConfig();
    return;
}

exec function AutoJump(bool B)
{
    bAutoJump = B;
    SaveConfig();
    return;
}

exec function SwitchLevel(string URL)
{
    // End:0x34
    if(bAdmin || Player.__NFUN_303__('Viewport'))
    {
        Level.ServerTravel(URL, false);
    }
    return;
}

exec function SwitchCoopLevel(string URL)
{
    // End:0x34
    if(bAdmin || Player.__NFUN_303__('Viewport'))
    {
        Level.ServerTravel(URL, true);
    }
    return;
}

exec function ShowScores()
{
    bShowScores = !bShowScores;
    return;
}

exec function ShowMenu()
{
    WalkBob = vect(0.0000000, 0.0000000, 0.0000000);
    bShowMenu = true;
    Player.Console.GotoState('Menuing');
    // End:0x52
    if(bool(Level.NetMode) == bool(NM_Standalone))
    {
        SetPause(true);
    }
    return;
}

exec function ShowLoadMenu()
{
    ShowMenu();
    return;
}

exec function AddBots(int N)
{
    ServerAddBots(N);
    return;
}

function ServerAddBots(int N)
{
    local int I;

    // End:0x26
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    // End:0x45
    if(!Level.Game.bDeathMatch)
    {
        return;
    }
    I = 0;
    J0x4C:

    // End:0x7D [Loop If]
    if(I < N)
    {
        Level.Game.ForceAddBot();
        I++;
        // [Loop Continue]
        goto J0x4C;
    }
    return;
}

exec function ClearProgressMessages()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x67 [Loop If]
    if(I < 8)
    {
        ProgressMessage[I] = "";
        ProgressColor[I].R = bool(255);
        ProgressColor[I].G = bool(255);
        ProgressColor[I].B = bool(255);
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

exec function SetProgressMessage(string S, int Index)
{
    // End:0x1D
    if(Index < 8)
    {
        ProgressMessage[Index] = S;
    }
    return;
}

exec function SetProgressColor(Color C, int Index)
{
    // End:0x1D
    if(Index < 8)
    {
        ProgressColor[Index] = C;
    }
    return;
}

exec function SetProgressTime(float T)
{
    ProgressTimeOut = T + Level.TimeSeconds;
    return;
}

exec event ShowUpgradeMenu()
{
    return;
}

exec function Amphibious()
{
    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    UnderWaterTime = 999999.0000000;
    return;
}

exec function Fly()
{
    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    UnderWaterTime = default.UnderWaterTime;
    ClientMessage("You feel much lighter");
    SetCollision(true, true, true);
    bCollideWorld = true;
    GotoState('CheatFlying');
    return;
}

exec function SetWeaponStay(bool B)
{
    local Weapon W;

    // End:0x26
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    Level.Game.bCoopWeaponMode = B;
    // End:0x76
    foreach AllActors(Class'Engine.Weapon', W)
    {
        W.bWeaponStay = false;
        W.SetWeaponStay();        
    }    
    return;
}

exec function Walk()
{
    // End:0x26
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    StartWalk();
    return;
}

function StartWalk()
{
    UnderWaterTime = default.UnderWaterTime;
    SetCollision(true, true, true);
    SetPhysics(1);
    bCollideWorld = true;
    ClientReStart();
    return;
}

exec function Ghost()
{
    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    UnderWaterTime = -1.0000000;
    ClientMessage("You feel ethereal");
    SetCollision(false, false, false);
    bCollideWorld = false;
    GotoState('CheatFlying');
    return;
}

exec function ShowInventory()
{
    local Inventory Inv;

    // End:0x2B
    if(Weapon != none)
    {
        LogInternal("   Weapon: " $ string(Weapon.Class));
    }
    Inv = Inventory;
    J0x36:

    // End:0x83 [Loop If]
    if(Inv != none)
    {
        LogInternal((("Inv: " $ string(Inv)) $ " state ") $ string(Inv.GetStateName()));
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x36;
    }
    // End:0xC2
    if(SelectedItem != none)
    {
        LogInternal((("Selected Item" @ string(SelectedItem)) @ "Charge") @ string(SelectedItem.Charge));
    }
    return;
}

exec function AllAmmo()
{
    local Inventory Inv;

    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    Inv = Inventory;
    J0x3E:

    // End:0xA2 [Loop If]
    if(Inv != none)
    {
        // End:0x8B
        if(Ammo(Inv) != none)
        {
            Ammo(Inv).AmmoAmount = 999;
            Ammo(Inv).MaxAmmo = 999;
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x3E;
    }
    return;
}

exec function Invisible(bool B)
{
    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    // End:0x4F
    if(B)
    {
        bHidden = true;
        Visibility = 0;        
    }
    else
    {
        bHidden = false;
        Visibility = default.Visibility;
    }
    return;
}

exec function God()
{
    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    // End:0x63
    if(ReducedDamageType == 'All')
    {
        ReducedDamageType = 'None';
        ClientMessage("God mode off");
        return;
    }
    ReducedDamageType = 'All';
    ClientMessage("God Mode on");
    return;
}

exec function BehindView(bool B)
{
    bBehindView = B;
    return;
}

exec function SetBob(float F)
{
    UpdateBob(F);
    SaveConfig();
    return;
}

function UpdateBob(float F)
{
    Bob = FClamp(F, 0.0000000, 0.0320000);
    return;
}

exec function SetSensitivity(float F)
{
    UpdateSensitivity(F);
    SaveConfig();
    return;
}

function UpdateSensitivity(float F)
{
    MouseSensitivity = FMax(0.0000000, F);
    return;
}

exec function SloMo(float T)
{
    ServerSetSloMo(T);
    return;
}

function NormalSpeed()
{
    Level.Game.SetGameSpeed(1.0000000);
    return;
}

function ServerSetSloMo(float T)
{
    // End:0x3F
    if(bAdmin || bool(Level.NetMode) == bool(NM_Standalone))
    {
        Level.Game.SetGameSpeed(T);
    }
    return;
}

exec function SetJumpZ(float F)
{
    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    JumpZ = F;
    return;
}

exec function SetFriction(float F)
{
    local ZoneInfo Z;

    // End:0x26
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    // End:0x4B
    foreach AllActors(Class'Engine.ZoneInfo', Z)
    {
        Z.ZoneGroundFriction = F;        
    }    
    return;
}

exec function SetSpeed(float F)
{
    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    GroundSpeed = default.GroundSpeed * F;
    WaterSpeed = default.WaterSpeed * F;
    return;
}

exec function KillAll(Class<Actor> aClass)
{
    local Actor A;

    // End:0x26
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    // End:0x5C
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x5B
        if(ClassIsChildOf(A.Class, aClass))
        {
            A.Destroy();
        }        
    }    
    return;
}

exec function KillPawns()
{
    local Pawn P;

    // End:0x26
    if(!bCheatsEnabled || bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    // End:0x53
    foreach AllActors(Class'Engine.Pawn', P)
    {
        // End:0x52
        if(PlayerPawn(P) == none)
        {
            P.Destroy();
        }        
    }    
    return;
}

exec function Summon(string ClassName)
{
    local Class<Actor> NewClass;

    // End:0x0D
    if(!bCheatsEnabled)
    {
        return;
    }
    // End:0x33
    if(!bAdmin && bool(Level.NetMode) != bool(NM_Standalone))
    {
        return;
    }
    LogInternal("Fabricate " $ ClassName);
    NewClass = Class<Actor>(DynamicLoadObject(ClassName, Class'Core.Class'));
    // End:0x9E
    if(NewClass != none)
    {
        __NFUN_278__(NewClass,,, (Location + (byte(72) * int(Rotation))) + (vect(0.0000000, 0.0000000, 1.0000000) * byte(15)));
    }
    return;
}

exec function ShowPath()
{
    local Actor node;

    node = FindPathTo(Destination);
    // End:0x46
    if(node != none)
    {
        LogInternal("found path");
        __NFUN_278__(Class'Engine.WayBeacon', self, 'None', node.Location);        
    }
    else
    {
        LogInternal("didn't find path");
    }
    return;
}

exec function RememberSpot()
{
    Destination = Location;
    return;
}

event PlayerInput(float DeltaTime)
{
    local float SmoothTime, FOVScale, MouseScale, AbsSmoothX, AbsSmoothY, MouseTime;

    // End:0xB8
    if(bShowMenu && myHUD != none)
    {
        // End:0x47
        if(myHUD.MainMenu != none)
        {
            myHUD.MainMenu.MenuTick(DeltaTime);
        }
        bEdgeForward = false;
        bEdgeBack = false;
        bEdgeLeft = false;
        bEdgeRight = false;
        bWasForward = false;
        bWasBack = false;
        bWasLeft = false;
        bWasRight = false;
        aStrafe = 0.0000000;
        aTurn = 0.0000000;
        aForward = 0.0000000;
        aLookUp = 0.0000000;
        return;        
    }
    else
    {
        // End:0xD5
        if(bDelayedCommand)
        {
            bDelayedCommand = false;
            ConsoleCommand(DelayedCommand);
        }
    }
    bEdgeForward = bWasForward ^^ (aBaseY > byte(0));
    bEdgeBack = bWasBack ^^ (aBaseY < byte(0));
    bEdgeLeft = bWasLeft ^^ (aStrafe > byte(0));
    bEdgeRight = bWasRight ^^ (aStrafe < byte(0));
    bWasForward = aBaseY > byte(0);
    bWasBack = aBaseY < byte(0);
    bWasLeft = aStrafe > byte(0);
    bWasRight = aStrafe < byte(0);
    SmoothTime = FMin(0.2000000, (3.0000000 * DeltaTime) * Level.TimeDilation);
    FOVScale = DesiredFOV * 0.0111100;
    MouseScale = MouseSensitivity * FOVScale;
    aMouseX *= MouseScale;
    aMouseY *= MouseScale;
    AbsSmoothX = SmoothMouseX;
    AbsSmoothY = SmoothMouseY;
    MouseTime = (Level.TimeSeconds - MouseZeroTime) / Level.TimeDilation;
    // End:0x279
    if((bMaxMouseSmoothing && aMouseX == byte(0)) && MouseTime < MouseSmoothThreshold)
    {
        SmoothMouseX = ((0.5000000 * (MouseSmoothThreshold - MouseTime)) * AbsSmoothX) / MouseSmoothThreshold;
        BorrowedMouseX += SmoothMouseX;        
    }
    else
    {
        // End:0x2C5
        if(((SmoothMouseX == byte(0)) || aMouseX == byte(0)) || (SmoothMouseX > byte(0)) != (aMouseX > byte(0)))
        {
            SmoothMouseX = aMouseX;
            BorrowedMouseX = 0.0000000;            
        }
        else
        {
            SmoothMouseX = 0.5000000 * ((SmoothMouseX + aMouseX) - BorrowedMouseX);
            // End:0x321
            if((SmoothMouseX > byte(0)) != (aMouseX > byte(0)))
            {
                // End:0x316
                if(aMouseX > byte(0))
                {
                    SmoothMouseX = 1.0000000;                    
                }
                else
                {
                    SmoothMouseX = -1.0000000;
                }
            }
            BorrowedMouseX = SmoothMouseX - aMouseX;
        }
        AbsSmoothX = SmoothMouseX;
    }
    // End:0x39C
    if((bMaxMouseSmoothing && aMouseY == byte(0)) && MouseTime < MouseSmoothThreshold)
    {
        SmoothMouseY = ((0.5000000 * (MouseSmoothThreshold - MouseTime)) * AbsSmoothY) / MouseSmoothThreshold;
        BorrowedMouseY += SmoothMouseY;        
    }
    else
    {
        // End:0x3E8
        if(((SmoothMouseY == byte(0)) || aMouseY == byte(0)) || (SmoothMouseY > byte(0)) != (aMouseY > byte(0)))
        {
            SmoothMouseY = aMouseY;
            BorrowedMouseY = 0.0000000;            
        }
        else
        {
            SmoothMouseY = 0.5000000 * ((SmoothMouseY + aMouseY) - BorrowedMouseY);
            // End:0x444
            if((SmoothMouseY > byte(0)) != (aMouseY > byte(0)))
            {
                // End:0x439
                if(aMouseY > byte(0))
                {
                    SmoothMouseY = 1.0000000;                    
                }
                else
                {
                    SmoothMouseY = -1.0000000;
                }
            }
            BorrowedMouseY = SmoothMouseY - aMouseY;
        }
        AbsSmoothY = SmoothMouseY;
    }
    // End:0x48F
    if((aMouseX != byte(0)) || aMouseY != byte(0))
    {
        MouseZeroTime = Level.TimeSeconds;
    }
    aLookUp *= FOVScale;
    aTurn *= FOVScale;
    aSideMove = aBaseX;
    aForMove = aBaseY;
    // End:0x508
    if((bool(bStrafe) != 0) && !(PlayerIsAiming()) && !MoveWhileCasting())
    {
        aStrafe += aBaseX;
        aTurn = 0.0000000;
        aBaseX = 0.0000000;        
    }
    else
    {
        aTurn += ((aBaseX * FOVScale) + SmoothMouseX);
    }
    // End:0x53A
    if(bInvertMouse)
    {
        aLookUp -= SmoothMouseY;        
    }
    else
    {
        aLookUp += SmoothMouseY;
    }
    SmoothMouseX = AbsSmoothX;
    SmoothMouseY = AbsSmoothY;
    SmoothMouseX += (-aStrafe * (TurnWhileStrafingMult()));
    SmoothMouseX += aBaseX;
    // End:0x59D
    if(bool(bSnapLevel) != 0)
    {
        bCenterView = true;
        bKeyboardLook = false;        
    }
    else
    {
        // End:0x5BC
        if(aLookUp != byte(0))
        {
            bCenterView = false;
            bKeyboardLook = true;            
        }
        else
        {
            // End:0x5E2
            if(bSnapToLevel && !bAlwaysMouseLook)
            {
                bCenterView = true;
                bKeyboardLook = false;
            }
        }
    }
    // End:0x613
    if(bool(bFreeLook) != 0)
    {
        bKeyboardLook = true;
        aLookUp += ((0.5000000 * aBaseY) * FOVScale);        
    }
    else
    {
        aForward += aBaseY;
    }
    // End:0x681
    if(PlayerIsAiming())
    {
        aLookUp += (aBaseY * 0.3000000);
        // End:0x681
        if((bool(bKeyAltFire) != 0) || !MoveWhileCasting())
        {
            SmoothMouseY += ((0.5000000 * aBaseY) * FOVScale);
            bKeyboardLook = true;
            aForward = 0.0000000;
        }
    }
    aBaseY = 0.0000000;
    // End:0x6AB
    if(InputIsDisabled())
    {
        SmoothMouseX = 0.0000000;
        SmoothMouseY = 0.0000000;
    }
    HandleWalking();
    return;
}

function bool MoveWhileCasting()
{
    return true;
    return;
}

function float TurnWhileStrafingMult()
{
    return 0.0000000;
    return;
}

function bool InputIsDisabled()
{
    return false;
    return;
}

function bool PlayerIsAiming()
{
    return false;
    return;
}

event UpdateEyeHeight(float DeltaTime)
{
    local float smooth, bound;

    // End:0x102
    if((bool(Physics) == bool(1)) && !bJustLanded)
    {
        smooth = FMin(1.0000000, (10.0000000 * DeltaTime) / Level.TimeDilation);
        EyeHeight = (((EyeHeight - Location.Z) + OldLocation.Z) * (byte(1) - smooth)) + ((ShakeVert + BaseEyeHeight) * smooth);
        bound = -0.5000000 * CollisionHeight;
        // End:0xB6
        if(EyeHeight < bound)
        {
            EyeHeight = bound;            
        }
        else
        {
            bound = CollisionHeight + FClamp(OldLocation.Z - Location.Z, 0.0000000, MaxStepHeight);
            // End:0xFF
            if(EyeHeight > bound)
            {
                EyeHeight = bound;
            }
        }        
    }
    else
    {
        smooth = FClamp((10.0000000 * DeltaTime) / Level.TimeDilation, 0.3500000, 1.0000000);
        bJustLanded = false;
        EyeHeight = (EyeHeight * (byte(1) - smooth)) + ((BaseEyeHeight + ShakeVert) * smooth);
    }
    // End:0x201
    if(FovAngle != DesiredFOV)
    {
        // End:0x1B2
        if(FovAngle > DesiredFOV)
        {
            FovAngle = FovAngle - FMax(7.0000000, (0.9000000 * DeltaTime) * (FovAngle - DesiredFOV));            
        }
        else
        {
            FovAngle = FovAngle - FMin(-7.0000000, (0.9000000 * DeltaTime) * (FovAngle - DesiredFOV));
        }
        // End:0x201
        if(Abs(FovAngle - DesiredFOV) <= byte(10))
        {
            FovAngle = DesiredFOV;
        }
    }
    // End:0x25C
    if(bZooming)
    {
        ZoomLevel += (DeltaTime * 1.0000000);
        // End:0x237
        if(ZoomLevel > 0.9000000)
        {
            ZoomLevel = 0.9000000;
        }
        DesiredFOV = FClamp(90.0000000 - (ZoomLevel * 88.0000000), 1.0000000, 170.0000000);
    }
    return;
}

event PlayerTimeOut()
{
    // End:0x1C
    if(Health > 0)
    {
        Died(none, 'Suicided', Location);
    }
    return;
}

function ChangedWeapon()
{
    super.ChangedWeapon();
    // End:0x25
    if(PendingWeapon != none)
    {
        PendingWeapon.SetHand(Handedness);
    }
    return;
}

function JumpOffPawn()
{
    Velocity += (byte(60) * VRand());
    Velocity.Z = 120.0000000;
    SetPhysics(2);
    return;
}

event TravelPostAccept()
{
    // End:0x16
    if(Health <= 0)
    {
        Health = default.Health;
    }
    return;
}

event Possess()
{
    // End:0x34
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        ServerNeverSwitchOnPickup(bNeverAutoSwitch);
        ServerSetHandedness(Handedness);
        UpdateWeaponPriorities();
    }
    ServerUpdateWeapons();
    bIsPlayer = true;
    DodgeClickTime = FMin(0.3000000, DodgeClickTime);
    EyeHeight = BaseEyeHeight;
    NetPriority = 3.0000000;
    StartWalk();
    return;
}

function UpdateWeaponPriorities()
{
    local byte I;

    // End:0x4D
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        I = 0;
        J0x1F:

        // End:0x4D [Loop If]
        if(bool(I) < 50)
        {
            ServerSetWeaponPriority(I, WeaponPriority[bool(I)]);
            I++;
            // [Loop Continue]
            goto J0x1F;
        }
    }
    return;
}

function ServerSetWeaponPriority(byte I, name WeaponName)
{
    local Inventory Inv;

    WeaponPriority[bool(I)] = WeaponName;
    Inv = Inventory;
    J0x1D:

    // End:0x75 [Loop If]
    if(Inv != none)
    {
        // End:0x5E
        if(Inv.Class.Name == WeaponName)
        {
            Weapon(Inv).SetSwitchPriority(self);
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x1D;
    }
    return;
}

event UnPossess()
{
    LogInternal(string(self) $ " being unpossessed");
    // End:0x31
    if(myHUD != none)
    {
        myHUD.Destroy();
    }
    bIsPlayer = false;
    EyeHeight = 0.8000000 * CollisionHeight;
    return;
}

function Carcass SpawnCarcass()
{
    local Carcass carc;

    carc = __NFUN_278__(CarcassType);
    // End:0x1B
    if(carc == none)
    {
        return none;
    }
    carc.Initfor(self);
    // End:0x47
    if(Player != none)
    {
        carc.bPlayerCarcass = true;
    }
    // End:0x81
    if(!Level.Game.bGameEnded && Carcass(ViewTarget) == none)
    {
        ViewTarget = carc;
    }
    return carc;
    return;
}

function bool Gibbed(name DamageType)
{
    // End:0x22
    if((DamageType == 'Decapitated') || DamageType == 'shot')
    {
        return false;
    }
    // End:0x52
    if((Health < -80) || (Health < -40) && FRand() < 0.6000000)
    {
        return true;
    }
    return false;
    return;
}

function SpawnGibbedCarcass()
{
    local Carcass carc;

    carc = __NFUN_278__(CarcassType);
    // End:0x44
    if(carc != none)
    {
        carc.Initfor(self);
        carc.ChunkUp(-1 * Health);
    }
    return;
}

event PlayerTick(float Time)
{
    return;
}

event PreBeginPlay()
{
    super.PreBeginPlay();
    Level.LevelAction = 0;
    ClientFadeIn(Vec(0.0000000, 0.0000000, 0.0000000), 1.0000000);
    return;
}

event PostBeginPlay()
{
    super.PostBeginPlay();
    // End:0x2F
    if(Level.LevelEnterText != "")
    {
        ClientMessage(Level.LevelEnterText);
    }
    // End:0xA4
    if(bool(Level.NetMode) != bool(NM_Client))
    {
        HUDType = Level.Game.HUDType;
        ScoringType = Level.Game.ScoreBoardType;
        MyAutoAim = FMax(MyAutoAim, Level.Game.AutoAim);
    }
    DodgeClickTime = FMin(0.3000000, DodgeClickTime);
    DesiredFOV = DefaultFOV;
    EyeHeight = BaseEyeHeight;
    FlashFog.W = 0.0000000;
    return;
}

function ServerUpdateWeapons()
{
    local Inventory Inv;

    Inv = Inventory;
    J0x0B:

    // End:0x56 [Loop If]
    if(Inv != none)
    {
        // End:0x3F
        if(Inv.__NFUN_303__('Weapon'))
        {
            Weapon(Inv).SetSwitchPriority(self);
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x0B;
    }
    return;
}

function PlayDodge(Actor.EDodgeDir DodgeMove)
{
    PlayDuck();
    return;
}

function PlayTurning()
{
    return;
}

function PlaySwimming()
{
    PlayRunning();
    return;
}

function PlayFeignDeath()
{
    return;
}

function PlayRising()
{
    return;
}

simulated function bool AdjustHitLocation(out Vector HitLocation, Vector TraceDir)
{
    local float adjZ, maxZ;

    TraceDir = Normal(TraceDir);
    HitLocation = HitLocation + ((0.5000000 * CollisionRadius) * TraceDir);
    // End:0x3E
    if(BaseEyeHeight == default.BaseEyeHeight)
    {
        return true;
    }
    maxZ = (Location.Z + EyeHeight) + (0.2500000 * CollisionHeight);
    // End:0x127
    if(HitLocation.Z > maxZ)
    {
        // End:0x8A
        if(TraceDir.Z >= byte(0))
        {
            return false;
        }
        adjZ = (maxZ - HitLocation.Z) / TraceDir.Z;
        HitLocation.Z = maxZ;
        HitLocation.X = HitLocation.X + (TraceDir.X * adjZ);
        HitLocation.Y = HitLocation.Y + (TraceDir.Y * adjZ);
        // End:0x127
        if(VSize(HitLocation - Location) > CollisionRadius)
        {
            return false;
        }
    }
    return true;
    return;
}

function Rotator AdjustAim(float ProjSpeed, Vector projStart, int AimError, bool bLeadTarget, bool bWarnTarget)
{
    local Vector FireDir, AimSpot, HitNormal, HitLocation;
    local Actor BestTarget;
    local float bestAim, bestDist;
    local Actor HitActor;

    FireDir = int(ViewRotation);
    HitActor = Trace(HitLocation, HitNormal, projStart + (byte(4000) * FireDir), projStart, true);
    // End:0x9C
    if((HitActor != none) && HitActor.bProjTarget)
    {
        // End:0x96
        if(bWarnTarget && HitActor.__NFUN_303__('Pawn'))
        {
            Pawn(HitActor).WarnTarget(self, ProjSpeed, FireDir);
        }
        return ViewRotation;
    }
    bestAim = FMin(0.9300000, MyAutoAim);
    BestTarget = PickTarget(bestAim, bestDist, FireDir, projStart);
    // End:0x105
    if(bWarnTarget && Pawn(BestTarget) != none)
    {
        Pawn(BestTarget).WarnTarget(self, ProjSpeed, FireDir);
    }
    // End:0x17A
    if(((((bool(Level.NetMode) != bool(NM_Standalone)) || bool(Level.Game.Difficulty) > 2) || bAlwaysMouseLook) || (BestTarget != none) && bestAim < MyAutoAim) || MyAutoAim >= byte(1))
    {
        return ViewRotation;
    }
    // End:0x1BE
    if(BestTarget == none)
    {
        bestAim = MyAutoAim;
        BestTarget = __NFUN_534__(bestAim, bestDist, FireDir, projStart);
        // End:0x1BE
        if(BestTarget == none)
        {
            return ViewRotation;
        }
    }
    AimSpot = projStart + (FireDir * bestDist);
    AimSpot.Z = BestTarget.Location.Z + (0.3000000 * BestTarget.CollisionHeight);
    return Rotator(AimSpot - projStart);
    return;
}

function Falling()
{
    PlayInAir();
    return;
}

function Landed(Vector HitNormal)
{
    // End:0x0B
    if(bUpdating)
    {
        return;
    }
    PlayLanded(Velocity.Z);
    LandBob = FMin(50.0000000, 0.0550000 * Velocity.Z);
    TakeFallingDamage();
    bJustLanded = true;
    return;
}

function Died(Pawn Killer, name DamageType, Vector HitLocation)
{
    StopZoom();
    super.Died(Killer, DamageType, HitLocation);
    return;
}

function Pawn.EAttitude AttitudeTo(Pawn Other)
{
    // End:0x1B
    if(Other.bIsPlayer)
    {
        return AttitudeToPlayer;        
    }
    else
    {
        return Other.AttitudeToPlayer;
    }
    return;
}

function string KillMessage(name DamageType, Pawn Other)
{
    return Level.Game.PlayerKillMessage(DamageType, Other.PlayerReplicationInfo) $ PlayerReplicationInfo.PlayerName;
    return;
}

function KilledBy(Pawn EventInstigator)
{
    Health = 0;
    Died(EventInstigator, 'Suicided', Location);
    return;
}

function Actor FacingActor(float Radius, optional Vector Extent)
{
    local Vector Start, End, dummy;

    Start = Location + Vec(0.0000000, 0.0000000, EyeHeight);
    End = Start + (Vec(Radius, 0.0000000, 0.0000000) >> ViewRotation);
    return Trace(dummy, dummy, End, Start, true, Extent);
    return;
}

function CalcBehindView(out Vector CameraLocation, out Rotator CameraRotation, float Dist)
{
    local Vector View, HitLocation, HitNormal;
    local float ViewDist;

    CameraRotation = ViewRotation;
    View = vect(1.0000000, 0.0000000, 0.0000000) >> CameraRotation;
    // End:0x7A
    if(Trace(HitLocation, HitNormal, CameraLocation - ((Dist + byte(30)) * int(CameraRotation)), CameraLocation) != none)
    {
        ViewDist = FMin((CameraLocation - HitLocation) Dot View, Dist);        
    }
    else
    {
        ViewDist = Dist;
    }
    CameraLocation -= ((ViewDist - byte(30)) * View);
    return;
}

event PlayerCalcView(out Actor ViewActor, out Vector CameraLocation, out Rotator CameraRotation)
{
    local Pawn PTarget;

    // End:0x146
    if(ViewTarget != none)
    {
        ViewActor = ViewTarget;
        CameraLocation = ViewTarget.Location;
        CameraRotation = ViewTarget.Rotation;
        PTarget = Pawn(ViewTarget);
        // End:0x126
        if(PTarget != none)
        {
            // End:0xDB
            if(bool(Level.NetMode) == bool(NM_Client))
            {
                // End:0x96
                if(PTarget.bIsPlayer)
                {
                    PTarget.ViewRotation = TargetViewRotation;
                }
                PTarget.EyeHeight = TargetEyeHeight;
                // End:0xDB
                if(PTarget.Weapon != none)
                {
                    PTarget.Weapon.PlayerViewOffset = TargetWeaponViewOffset;
                }
            }
            // End:0x101
            if(PTarget.bIsPlayer)
            {
                CameraRotation = PTarget.ViewRotation;
            }
            // End:0x126
            if(!bBehindView)
            {
                CameraLocation.Z += PTarget.EyeHeight;
            }
        }
        // End:0x144
        if(bBehindView)
        {
            CalcBehindView(CameraLocation, CameraRotation, 180.0000000);
        }
        return;
    }
    ViewActor = self;
    CameraLocation = Location;
    // End:0x179
    if(bBehindView)
    {
        CalcBehindView(CameraLocation, CameraRotation, 150.0000000);        
    }
    else
    {
        CameraRotation = ViewRotation;
        CameraLocation.Z += EyeHeight;
        CameraLocation += WalkBob;
    }
    return;
}

exec function SetViewFlash(bool B)
{
    bNoFlash = !B;
    return;
}

event ViewFlash(float DeltaTime)
{
    local Plane goalFog;
    local float Delta;

    // End:0x1A
    if(bNoFlash)
    {
        InstantFog = PlaneC(0.0000000);
    }
    Delta = FMin(0.1000000, DeltaTime);
    Delta = FMax(0.0010000, Delta);
    // End:0xC1
    if(FadeRate != byte(0))
    {
        ConstantGlowFog.W += (FadeRate * Delta);
        // End:0x95
        if(ConstantGlowFog.W <= byte(-1))
        {
            ConstantGlowFog.W = -1.0000000;
            FadeRate = 0.0000000;            
        }
        else
        {
            // End:0xC1
            if(ConstantGlowFog.W >= byte(0))
            {
                ConstantGlowFog.W = 0.0000000;
                FadeRate = 0.0000000;
            }
        }
    }
    goalFog = Add_PlanePlane(Add_PlanePlane(DesiredFlashFog, ConstantGlowFog), HeadRegion.Zone.ViewFog);
    goalFog.W += byte(1);
    SubtractEqual_PlanePlane(DesiredFlashFog, Multiply_PlaneFloat(DesiredFlashFog, byte(2) * Delta));
    AddEqual_PlanePlane(FlashFog, Multiply_PlaneFloat(Add_PlanePlane(Subtract_PlanePlane(goalFog, FlashFog), InstantFog), byte(10) * Delta));
    InstantFog = PlaneC(0.0000000);
    // End:0x189
    if(FlashFog.W > 0.9810000)
    {
        FlashFog.W = 1.0000000;
    }
    // End:0x1AD
    if(FlashFog.X < 0.0190000)
    {
        FlashFog.X = 0.0000000;
    }
    // End:0x1D1
    if(FlashFog.Y < 0.0190000)
    {
        FlashFog.Y = 0.0000000;
    }
    // End:0x1F5
    if(FlashFog.Z < 0.0190000)
    {
        FlashFog.Z = 0.0000000;
    }
    return;
}

function ViewShake(float DeltaTime)
{
    local Rotator R;
    local float Scale;

    verttimer += DeltaTime;
    // End:0x9C
    if(verttimer < shaketimer)
    {
        Scale = (shaketimer - verttimer) / shaketimer;
        R.Yaw = bool(__NFUN_1033__(-maxshake, maxshake) * Scale);
        R.Pitch = bool(__NFUN_1033__(-maxshake, maxshake) * Scale);
        R.Roll = bool(__NFUN_1033__(byte(-ShakeMag), byte(ShakeMag)) * Scale);
    }
    ViewRotation += R;
    return;
}

function Vector CameraToWorld(Vector C)
{
    local float unproj;
    local Vector W;
    local Actor Cam;
    local Vector CamLoc;
    local Rotator CamRot;

    unproj = C.Z * Tan((FovAngle * 3.1415930) / 360.0000000);
    W.X = C.Z;
    W.Y = C.X * unproj;
    W.Z = C.Y * unproj;
    CamLoc = Location;
    CamRot = ViewRotation;
    PlayerCalcView(Cam, CamLoc, CamRot);
    return (W >> CamRot) + CamLoc;
    return;
}

// Export UPlayerPawn::execScreenToWorld(FFrame&, void* const)
native(542) final function Vector ScreenToWorld(Vector S);

function UpdateRotation(float DeltaTime, float maxPitch)
{
    local Rotator NewRotation;

    DesiredRotation = ViewRotation;
    ViewRotation.Pitch += bool((32.0000000 * DeltaTime) * aLookUp);
    ViewRotation.Pitch = ViewRotation.Pitch & 65535;
    // End:0xA0
    if((ViewRotation.Pitch > 18000) && ViewRotation.Pitch < 49152)
    {
        // End:0x90
        if(aLookUp > byte(0))
        {
            ViewRotation.Pitch = 18000;            
        }
        else
        {
            ViewRotation.Pitch = 49152;
        }
    }
    ViewRotation.Yaw += bool((32.0000000 * DeltaTime) * aTurn);
    ViewShake(DeltaTime);
    NewRotation = Rotation;
    NewRotation.Yaw = ViewRotation.Yaw;
    NewRotation.Pitch = ViewRotation.Pitch;
    // End:0x1A9
    if((byte(NewRotation.Pitch) > (maxPitch * byte(RotationRate.Pitch))) && byte(NewRotation.Pitch) < (byte(65536) - (maxPitch * byte(RotationRate.Pitch))))
    {
        // End:0x183
        if(ViewRotation.Pitch < 32768)
        {
            NewRotation.Pitch = bool(maxPitch * byte(RotationRate.Pitch));            
        }
        else
        {
            NewRotation.Pitch = bool(byte(65536) - (maxPitch * byte(RotationRate.Pitch)));
        }
    }
    SetRotation(NewRotation);
    return;
}

function SwimAnimUpdate(bool bNotForward)
{
    // End:0x65
    if(!bAnimTransition && __NFUN_293__(AnimSequence) != 'Gesture')
    {
        // End:0x48
        if(bNotForward)
        {
            // End:0x45
            if(__NFUN_293__(AnimSequence) != 'Waiting')
            {
                TweenToWaiting(0.1000000);
            }            
        }
        else
        {
            // End:0x65
            if(__NFUN_293__(AnimSequence) == 'Waiting')
            {
                TweenToSwimming(0.1000000);
            }
        }
    }
    return;
}

function string GetNGSecret()
{
    return ngWorldSecret;
    return;
}

function SetNGSecret(string newSecret)
{
    ngWorldSecret = newSecret;
    return;
}

function bool InLumosRadius(Vector Pos)
{
    return VSize(Location - Pos) < fLumosRadius;
    return;
}

function string GetGameStateMasterListToken(int Index)
{
    // End:0x12
    if(Index > TotalGameStateTokens)
    {
        return "";
    }
    return Mid(GameStateMasterList, Index * (GameStateTokenLen + 1), GameStateTokenLen);
    return;
}

function bool SetGameState(string NewGameState)
{
    NewGameState = Caps(NewGameState);
    // End:0x114
    if(Len(NewGameState) != GameStateTokenLen)
    {
        ClientMessage(("!E!R!R!O!R! GameState " $ NewGameState) $ " is not a valid GameState in the *GameStateMasterList*!!! (its length is incorrect)");
        LogInternal(("!E!R!R!O!R! GameState " $ NewGameState) $ " is not a valid GameState in the *GameStateMasterList*!!! (its length is incorrect)");
        return false;
    }
    // End:0x19B
    if(CurrentGameState ~= NewGameState)
    {
        ClientMessage(("!O!K! GameState " $ NewGameState) $ " IS the current GameState!");
        LogInternal(("!O!K! GameState " $ NewGameState) $ " IS the current GameState!");
        return true;
    }
    // End:0x22A
    if(InStr(GameStateMasterList, NewGameState) >= 0)
    {
        ClientMessage(("!*!*!*!* Changing currentGameState to " $ NewGameState) $ "!");
        LogInternal(("!*!*!*!* Changing currentGameState to " $ NewGameState) $ "!");
        CurrentGameState = NewGameState;
        return true;
    }
    ClientMessage(("!E!R!R!O!R! GameState " $ NewGameState) $ " is not a valid GameState in the *GameStateMasterList*!!! (its not in the list)");
    LogInternal(("!E!R!R!O!R! GameState " $ NewGameState) $ " is not a valid GameState in the *GameStateMasterList*!!! (its not in the list)");
    return false;
    return;
}

function SetDontBlockCameraView(Actor aDontBlock)
{
    // End:0x4B
    if(aDontBlock != none)
    {
        bMakeScreenBoundingBox = true;
        // End:0x32
        if(__NFUN_329__())
        {
            fFadeBlockingOpacityMin = 0.0000000;
            fFadeRate = 1.0000000;            
        }
        else
        {
            fFadeBlockingOpacityMin = default.fFadeBlockingOpacityMin;
            fFadeRate = default.fFadeRate;
        }        
    }
    else
    {
        bMakeScreenBoundingBox = false;
    }
    DontBlockViewActor = aDontBlock;
    return;
}

auto state InvalidState
{
    event PlayerTick(float DeltaTime)
    {
        LogInternal(string(self) $ " invalid state");
        // End:0x25
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        // End:0x35
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000), 0, rot(0, 0, 0));
        }
        return;
    }
    stop;
}

state PlayerWalking
{
    ignores Landed;

    exec function FeignDeath()
    {
        // End:0x2E
        if(bool(Physics) == bool(1))
        {
            ServerFeignDeath();
            Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
            GotoState('FeigningDeath');
        }
        return;
    }

    function ServerFeignDeath()
    {
        local Weapon W;

        W = Weapon;
        PendingWeapon = none;
        // End:0x2C
        if(Weapon != none)
        {
            Weapon.PutDown();
        }
        PendingWeapon = W;
        GotoState('FeigningDeath');
        return;
    }

    function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x1E
        if(NewZone.bWaterZone)
        {
            SetPhysics(3);
            GotoState('PlayerSwimming');
        }
        return;
    }

    function AnimEnd()
    {
        local name MyAnimGroup;

        bAnimTransition = false;
        // End:0x1B7
        if(bool(Physics) == bool(1))
        {
            // End:0x77
            if(bIsCrouching)
            {
                // End:0x6E
                if(!bIsTurning && ((Velocity.X * Velocity.X) + (Velocity.Y * Velocity.Y)) < byte(1000))
                {
                    PlayDuck();                    
                }
                else
                {
                    PlayCrawling();
                }                
            }
            else
            {
                MyAnimGroup = __NFUN_293__(AnimSequence);
                // End:0xEC
                if(((Velocity.X * Velocity.X) + (Velocity.Y * Velocity.Y)) < byte(1000))
                {
                    // End:0xD6
                    if(MyAnimGroup == 'Waiting')
                    {
                        PlayWaiting();                        
                    }
                    else
                    {
                        bAnimTransition = true;
                        TweenToWaiting(0.2000000);
                    }                    
                }
                else
                {
                    // End:0x156
                    if(bIsWalking)
                    {
                        // End:0x14D
                        if((((MyAnimGroup == 'Waiting') || MyAnimGroup == 'Landing') || MyAnimGroup == 'Gesture') || MyAnimGroup == 'TakeHit')
                        {
                            TweenToWalking(0.1000000);
                            bAnimTransition = true;                            
                        }
                        else
                        {
                            PlayWalking();
                        }                        
                    }
                    else
                    {
                        // End:0x1AE
                        if((((MyAnimGroup == 'Waiting') || MyAnimGroup == 'Landing') || MyAnimGroup == 'Gesture') || MyAnimGroup == 'TakeHit')
                        {
                            bAnimTransition = true;
                            TweenToRunning(0.1000000);                            
                        }
                        else
                        {
                            PlayRunning();
                        }
                    }
                }
            }            
        }
        else
        {
            PlayInAir();
        }
        return;
    }

    function Dodge(Actor.EDodgeDir DodgeMove)
    {
        local Vector X, Y, Z;

        // End:0x1B
        if(bIsCrouching || bool(Physics) != bool(1))
        {
            return;
        }
        GetAxes(Rotation, X, Y, Z);
        // End:0x70
        if(bool(DodgeMove) == bool(3))
        {
            Velocity = ((1.5000000 * GroundSpeed) * X) + ((Velocity Dot Y) * Y);            
        }
        else
        {
            // End:0xAF
            if(bool(DodgeMove) == bool(4))
            {
                Velocity = ((-1.5000000 * GroundSpeed) * X) + ((Velocity Dot Y) * Y);                
            }
            else
            {
                // End:0xEE
                if(bool(DodgeMove) == bool(1))
                {
                    Velocity = ((1.5000000 * GroundSpeed) * Y) + ((Velocity Dot X) * X);                    
                }
                else
                {
                    // End:0x12A
                    if(bool(DodgeMove) == bool(2))
                    {
                        Velocity = ((-1.5000000 * GroundSpeed) * Y) + ((Velocity Dot X) * X);
                    }
                }
            }
        }
        Velocity.Z = 160.0000000;
        PlayOwnedSound(JumpSound, 5, 1.0000000, true, 800.0000000, 1.0000000);
        PlayDodge(DodgeMove);
        DodgeDir = 5;
        SetPhysics(2);
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        local Vector OldAccel;

        OldAccel = Acceleration;
        Acceleration = NewAccel;
        bIsTurning = Abs(byte(DeltaRot.Yaw) / DeltaTime) > byte(5000);
        // End:0x62
        if((bool(DodgeMove) == bool(5)) && bool(Physics) == bool(2))
        {
            DodgeDir = 5;            
        }
        else
        {
            // End:0x8B
            if((bool(DodgeMove) != bool(0)) && bool(DodgeMove) < bool(5))
            {
                Dodge(DodgeMove);
            }
        }
        // End:0x9A
        if(bPressedJump)
        {
            DoJump();
        }
        // End:0x2D1
        if((bool(Physics) == bool(1)) && __NFUN_293__(AnimSequence) != 'Dodge')
        {
            // End:0xE4
            if(!bIsCrouching)
            {
                // End:0xE1
                if(bool(bDuck) != 0)
                {
                    bIsCrouching = true;
                    PlayDuck();
                }                
            }
            else
            {
                // End:0x116
                if(bool(bDuck) == 0)
                {
                    OldAccel = vect(0.0000000, 0.0000000, 0.0000000);
                    bIsCrouching = false;
                    TweenToRunning(0.1000000);
                }
            }
            // End:0x25D
            if(!bIsCrouching)
            {
                // End:0x25A
                if((!bAnimTransition || AnimFrame > byte(0)) && __NFUN_293__(AnimSequence) != 'Landing')
                {
                    // End:0x1B5
                    if(Acceleration != vect(0.0000000, 0.0000000, 0.0000000))
                    {
                        // End:0x1B2
                        if(((__NFUN_293__(AnimSequence) == 'Waiting') || __NFUN_293__(AnimSequence) == 'Gesture') || __NFUN_293__(AnimSequence) == 'TakeHit')
                        {
                            bAnimTransition = true;
                            TweenToRunning(0.1000000);
                        }                        
                    }
                    else
                    {
                        // End:0x25A
                        if((((Velocity.X * Velocity.X) + (Velocity.Y * Velocity.Y)) < byte(1000)) && __NFUN_293__(AnimSequence) != 'Gesture')
                        {
                            // End:0x23C
                            if(__NFUN_293__(AnimSequence) == 'Waiting')
                            {
                                // End:0x239
                                if(bIsTurning && AnimFrame >= byte(0))
                                {
                                    bAnimTransition = true;
                                    PlayTurning();
                                }                                
                            }
                            else
                            {
                                // End:0x25A
                                if(!bIsTurning)
                                {
                                    bAnimTransition = true;
                                    TweenToWaiting(0.2000000);
                                }
                            }
                        }
                    }
                }                
            }
            else
            {
                // End:0x296
                if((OldAccel == vect(0.0000000, 0.0000000, 0.0000000)) && Acceleration != vect(0.0000000, 0.0000000, 0.0000000))
                {
                    PlayCrawling();                    
                }
                else
                {
                    // End:0x2D1
                    if((!bIsTurning && Acceleration == vect(0.0000000, 0.0000000, 0.0000000)) && AnimFrame > 0.1000000)
                    {
                        PlayDuck();
                    }
                }
            }
        }
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Vector X, Y, Z, NewAccel;
        local Actor.EDodgeDir OldDodge, DodgeMove;
        local Rotator OldRotation;
        local float Speed2D;
        local bool bSaveJump;
        local name AnimGroupName;

        GetAxes(Rotation, X, Y, Z);
        aForward *= 0.4000000;
        aStrafe *= 0.4000000;
        aLookUp *= 0.2400000;
        aTurn *= 0.2400000;
        NewAccel = (aForward * X) + (aStrafe * Y);
        NewAccel.Z = 0.0000000;
        // End:0x8F
        if(bool(DodgeDir) == bool(5))
        {
            DodgeMove = 5;            
        }
        else
        {
            DodgeMove = 0;
        }
        // End:0x213
        if(DodgeClickTime > 0.0000000)
        {
            // End:0x18B
            if(bool(DodgeDir) < bool(5))
            {
                OldDodge = DodgeDir;
                DodgeDir = 0;
                // End:0xE3
                if(bEdgeForward && bWasForward)
                {
                    DodgeDir = 3;
                }
                // End:0xFF
                if(bEdgeBack && bWasBack)
                {
                    DodgeDir = 4;
                }
                // End:0x11B
                if(bEdgeLeft && bWasLeft)
                {
                    DodgeDir = 1;
                }
                // End:0x137
                if(bEdgeRight && bWasRight)
                {
                    DodgeDir = 2;
                }
                // End:0x153
                if(bool(DodgeDir) == bool(0))
                {
                    DodgeDir = OldDodge;                    
                }
                else
                {
                    // End:0x180
                    if(bool(DodgeDir) != bool(OldDodge))
                    {
                        DodgeClickTimer = DodgeClickTime + (0.5000000 * DeltaTime);                        
                    }
                    else
                    {
                        DodgeMove = DodgeDir;
                    }
                }
            }
            // End:0x1CA
            if(bool(DodgeDir) == bool(6))
            {
                DodgeClickTimer -= DeltaTime;
                // End:0x1C7
                if(DodgeClickTimer < -0.3500000)
                {
                    DodgeDir = 0;
                    DodgeClickTimer = DodgeClickTime;
                }                
            }
            else
            {
                // End:0x213
                if((bool(DodgeDir) != bool(0)) && bool(DodgeDir) != bool(5))
                {
                    DodgeClickTimer -= DeltaTime;
                    // End:0x213
                    if(DodgeClickTimer < byte(0))
                    {
                        DodgeDir = 0;
                        DodgeClickTimer = DodgeClickTime;
                    }
                }
            }
        }
        AnimGroupName = __NFUN_293__(AnimSequence);
        // End:0x36D
        if((bool(Physics) == bool(1)) && AnimGroupName != 'Dodge')
        {
            // End:0x314
            if(!bKeyboardLook && bool(bLook) == 0)
            {
                // End:0x278
                if(bLookUpStairs)
                {
                    ViewRotation.Pitch = FindStairRotation(DeltaTime);                    
                }
                else
                {
                    // End:0x314
                    if(bCenterView)
                    {
                        ViewRotation.Pitch = ViewRotation.Pitch & 65535;
                        // End:0x2C2
                        if(ViewRotation.Pitch > 32768)
                        {
                            ViewRotation.Pitch -= 65536;
                        }
                        ViewRotation.Pitch = bool(byte(ViewRotation.Pitch) * (byte(1) - (byte(12) * FMin(0.0833000, DeltaTime))));
                        // End:0x314
                        if(Abs(byte(ViewRotation.Pitch)) < byte(1000))
                        {
                            ViewRotation.Pitch = 0;
                        }
                    }
                }
            }
            Speed2D = Sqrt((Velocity.X * Velocity.X) + (Velocity.Y * Velocity.Y));
            // End:0x36A
            if(!bShowMenu)
            {
                CheckBob(DeltaTime, Speed2D, Y);
            }            
        }
        else
        {
            // End:0x3A7
            if(!bShowMenu)
            {
                bobtime = 0.0000000;
                WalkBob = WalkBob * (byte(1) - FMin(1.0000000, 8.0000000 * DeltaTime));
            }
        }
        OldRotation = Rotation;
        UpdateRotation(DeltaTime, 1.0000000);
        // End:0x3EF
        if(bPressedJump && AnimGroupName == 'Dodge')
        {
            bSaveJump = true;
            bPressedJump = false;            
        }
        else
        {
            bSaveJump = false;
        }
        // End:0x42A
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, NewAccel, DodgeMove, OldRotation - Rotation);            
        }
        else
        {
            ProcessMove(DeltaTime, NewAccel, DodgeMove, OldRotation - Rotation);
        }
        bPressedJump = bSaveJump;
        return;
    }

    function BeginState()
    {
        // End:0x11
        if(Mesh == none)
        {
            SetMesh();
        }
        WalkBob = vect(0.0000000, 0.0000000, 0.0000000);
        DodgeDir = 0;
        bIsCrouching = false;
        bIsTurning = false;
        bPressedJump = false;
        // End:0x57
        if(bool(Physics) != bool(2))
        {
            SetPhysics(1);
        }
        // End:0x65
        if(!__NFUN_282__())
        {
            PlayWaiting();
        }
        return;
    }

    function EndState()
    {
        WalkBob = vect(0.0000000, 0.0000000, 0.0000000);
        bIsCrouching = false;
        return;
    }
    stop;
}

state FeigningDeath
{
    ignores PlayDying, PlayTakeHit, ServerMove;

    function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x1E
        if(NewZone.bWaterZone)
        {
            SetPhysics(3);
            GotoState('PlayerSwimming');
        }
        return;
    }

    exec function Fire(optional float F)
    {
        bJustFired = true;
        return;
    }

    exec function AltFire(optional float F)
    {
        bJustFired = true;
        return;
    }

    function PlayChatting()
    {
        return;
    }

    exec function Taunt(name Sequence)
    {
        return;
    }

    function AnimEnd()
    {
        // End:0x10
        if(bool(Role) < bool(ROLE_Authority))
        {
            return;
        }
        // End:0x24
        if(Health <= 0)
        {
            GotoState('Dying');
            return;
        }
        GotoState('PlayerWalking');
        PendingWeapon.SetDefaultDisplayProperties();
        ChangedWeapon();
        return;
    }

    function Landed(Vector HitNormal)
    {
        // End:0x28
        if(bool(Role) == bool(ROLE_Authority))
        {
            __NFUN_264__(Land, 3, 0.3000000, false, 800.0000000, 1.0000000);
        }
        // End:0x33
        if(bUpdating)
        {
            return;
        }
        TakeFallingDamage();
        bJustLanded = true;
        return;
    }

    function Rise()
    {
        // End:0x24
        if((bool(Role) == bool(ROLE_Authority)) && Health <= 0)
        {
            GotoState('Dying');
            return;
        }
        // End:0x4F
        if(!bRising)
        {
            Enable('AnimEnd');
            BaseEyeHeight = default.BaseEyeHeight;
            bRising = true;
            PlayRising();
        }
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        // End:0x2D
        if((bJustFired || bPressedJump) || NewAccel.Z > byte(0))
        {
            Rise();
        }
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        Weapon = none;
        // End:0x16
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Rotator currentRot;
        local Vector NewAccel;

        aLookUp *= 0.2400000;
        aTurn *= 0.2400000;
        // End:0x52
        if((!__NFUN_282__() && aForward != byte(0)) || aStrafe != byte(0))
        {
            NewAccel = vect(0.0000000, 0.0000000, 1.0000000);            
        }
        else
        {
            NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
        }
        currentRot = Rotation;
        UpdateRotation(DeltaTime, 1.0000000);
        SetRotation(currentRot);
        // End:0xB8
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, NewAccel, 0, rot(0, 0, 0));            
        }
        else
        {
            ProcessMove(DeltaTime, NewAccel, 0, rot(0, 0, 0));
        }
        bPressedJump = false;
        return;
    }

    function ChangedWeapon()
    {
        Weapon = none;
        Inventory.ChangedWeapon();
        return;
    }

    function EndState()
    {
        bJustFired = false;
        PlayerReplicationInfo.bFeigningDeath = false;
        return;
    }

    function BeginState()
    {
        local Rotator NewRot;

        // End:0x11
        if(carriedDecoration != none)
        {
            DropDecoration();
        }
        NewRot = Rotation;
        NewRot.Pitch = 0;
        SetRotation(NewRot);
        BaseEyeHeight = -0.5000000 * CollisionHeight;
        bIsCrouching = false;
        bPressedJump = false;
        bJustFired = false;
        bRising = false;
        Disable('AnimEnd');
        PlayFeignDeath();
        PlayerReplicationInfo.bFeigningDeath = true;
        return;
    }
    stop;
}

state PlayerSwimming
{
    event UpdateEyeHeight(float DeltaTime)
    {
        local float smooth, bound;

        // End:0xF2
        if(!bJustLanded)
        {
            smooth = FMin(1.0000000, (10.0000000 * DeltaTime) / Level.TimeDilation);
            EyeHeight = (((EyeHeight - Location.Z) + OldLocation.Z) * (byte(1) - smooth)) + ((ShakeVert + BaseEyeHeight) * smooth);
            bound = -0.5000000 * CollisionHeight;
            // End:0xA6
            if(EyeHeight < bound)
            {
                EyeHeight = bound;                
            }
            else
            {
                bound = CollisionHeight + FClamp(OldLocation.Z - Location.Z, 0.0000000, MaxStepHeight);
                // End:0xEF
                if(EyeHeight > bound)
                {
                    EyeHeight = bound;
                }
            }            
        }
        else
        {
            smooth = FClamp((10.0000000 * DeltaTime) / Level.TimeDilation, 0.3500000, 1.0000000);
            bJustLanded = false;
            EyeHeight = (EyeHeight * (byte(1) - smooth)) + ((BaseEyeHeight + ShakeVert) * smooth);
        }
        // End:0x1F1
        if(FovAngle != DesiredFOV)
        {
            // End:0x1A2
            if(FovAngle > DesiredFOV)
            {
                FovAngle = FovAngle - FMax(7.0000000, (0.9000000 * DeltaTime) * (FovAngle - DesiredFOV));                
            }
            else
            {
                FovAngle = FovAngle - FMin(-7.0000000, (0.9000000 * DeltaTime) * (FovAngle - DesiredFOV));
            }
            // End:0x1F1
            if(Abs(FovAngle - DesiredFOV) <= byte(10))
            {
                FovAngle = DesiredFOV;
            }
        }
        // End:0x24C
        if(bZooming)
        {
            ZoomLevel += (DeltaTime * 1.0000000);
            // End:0x227
            if(ZoomLevel > 0.9000000)
            {
                ZoomLevel = 0.9000000;
            }
            DesiredFOV = FClamp(90.0000000 - (ZoomLevel * 88.0000000), 1.0000000, 170.0000000);
        }
        return;
    }

    function Landed(Vector HitNormal)
    {
        // End:0x29
        if(!bUpdating)
        {
            PlayLanded(Velocity.Z);
            TakeFallingDamage();
            bJustLanded = true;
        }
        // End:0x48
        if(Region.Zone.bWaterZone)
        {
            SetPhysics(3);            
        }
        else
        {
            GotoState('PlayerWalking');
            AnimEnd();
        }
        return;
    }

    function AnimEnd()
    {
        local Vector X, Y, Z;

        GetAxes(Rotation, X, Y, Z);
        // End:0x5A
        if((Acceleration Dot X) <= byte(0))
        {
            // End:0x51
            if(__NFUN_293__(AnimSequence) == 'TakeHit')
            {
                bAnimTransition = true;
                TweenToWaiting(0.2000000);                
            }
            else
            {
                PlayWaiting();
            }            
        }
        else
        {
            // End:0x82
            if(__NFUN_293__(AnimSequence) == 'TakeHit')
            {
                bAnimTransition = true;
                TweenToSwimming(0.2000000);                
            }
            else
            {
                PlaySwimming();
            }
        }
        return;
    }

    function ZoneChange(ZoneInfo NewZone)
    {
        local Actor HitActor;
        local Vector HitLocation, HitNormal, checkpoint;

        // End:0x10A
        if(!NewZone.bWaterZone)
        {
            SetPhysics(2);
            // End:0x5E
            if(bUpAndOut && CheckWaterJump(HitNormal))
            {
                Velocity.Z = 330.0000000 + (byte(2) * CollisionRadius);
                PlayDuck();
                GotoState('PlayerWalking');                
            }
            else
            {
                // End:0x9B
                if(!FootRegion.Zone.bWaterZone || Velocity.Z > byte(160))
                {
                    GotoState('PlayerWalking');
                    AnimEnd();                    
                }
                else
                {
                    checkpoint = Location;
                    checkpoint.Z -= (CollisionHeight + 6.0000000);
                    HitActor = Trace(HitLocation, HitNormal, checkpoint, Location, false);
                    // End:0xF7
                    if(HitActor != none)
                    {
                        GotoState('PlayerWalking');
                        AnimEnd();                        
                    }
                    else
                    {
                        Enable('Timer');
                        SetTimer(0.7000000, false);
                    }
                }
            }            
        }
        else
        {
            Disable('Timer');
            SetPhysics(3);
        }
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        local Vector X, Y, Z, Temp;

        GetAxes(ViewRotation, X, Y, Z);
        Acceleration = NewAccel;
        SwimAnimUpdate((X Dot Acceleration) <= byte(0));
        bUpAndOut = ((X Dot Acceleration) > byte(0)) && (Acceleration.Z > byte(0)) || ViewRotation.Pitch > 2048;
        // End:0xD4
        if((bUpAndOut && !Region.Zone.bWaterZone) && CheckWaterJump(Temp))
        {
            Velocity.Z = 330.0000000 + (byte(2) * CollisionRadius);
            PlayDuck();
            GotoState('PlayerWalking');
        }
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Rotator OldRotation;
        local Vector X, Y, Z, NewAccel;
        local float Speed2D;

        GetAxes(ViewRotation, X, Y, Z);
        aForward *= 0.2000000;
        aStrafe *= 0.1000000;
        aLookUp *= 0.2400000;
        aTurn *= 0.2400000;
        aUp *= 0.1000000;
        NewAccel = ((aForward * X) + (aStrafe * Y)) + (aUp * vect(0.0000000, 0.0000000, 1.0000000));
        // End:0x139
        if(!bShowMenu)
        {
            Speed2D = Sqrt((Velocity.X * Velocity.X) + (Velocity.Y * Velocity.Y));
            WalkBob = (((Y * Bob) * 0.5000000) * Speed2D) * Sin(4.0000000 * Level.TimeSeconds);
            WalkBob.Z = ((Bob * 1.5000000) * Speed2D) * Sin(8.0000000 * Level.TimeSeconds);
        }
        OldRotation = Rotation;
        UpdateRotation(DeltaTime, 2.0000000);
        // End:0x184
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, NewAccel, 0, OldRotation - Rotation);            
        }
        else
        {
            ProcessMove(DeltaTime, NewAccel, 0, OldRotation - Rotation);
        }
        bPressedJump = false;
        return;
    }

    function Timer()
    {
        // End:0x36
        if(!Region.Zone.bWaterZone && bool(Role) == bool(ROLE_Authority))
        {
            GotoState('PlayerWalking');
            AnimEnd();
        }
        Disable('Timer');
        return;
    }

    function BeginState()
    {
        Disable('Timer');
        // End:0x1A
        if(!__NFUN_282__())
        {
            TweenToWaiting(0.3000000);
        }
        return;
    }
    stop;
}

state PlayerFlying
{
    function AnimEnd()
    {
        PlaySwimming();
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Rotator NewRotation;
        local Vector X, Y, Z;

        GetAxes(Rotation, X, Y, Z);
        aForward *= 0.2000000;
        aStrafe *= 0.2000000;
        aLookUp *= 0.2400000;
        aTurn *= 0.2400000;
        Acceleration = (aForward * X) + (aStrafe * Y);
        UpdateRotation(DeltaTime, 2.0000000);
        // End:0xA6
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, Acceleration, 0, rot(0, 0, 0));            
        }
        else
        {
            ProcessMove(DeltaTime, Acceleration, 0, rot(0, 0, 0));
        }
        return;
    }

    function BeginState()
    {
        SetPhysics(4);
        // End:0x13
        if(!__NFUN_282__())
        {
            PlayWalking();
        }
        return;
    }
    stop;
}

state CheatFlying
{
    ignores TakeDamage;

    function AnimEnd()
    {
        PlaySwimming();
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        Acceleration = Normal(NewAccel);
        Velocity = Normal(NewAccel) * byte(300);
        AutonomousPhysics(DeltaTime);
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Rotator NewRotation;
        local Vector X, Y, Z;

        GetAxes(ViewRotation, X, Y, Z);
        aForward *= 0.1000000;
        aStrafe *= 0.1000000;
        aLookUp *= 0.2400000;
        aTurn *= 0.2400000;
        aUp *= 0.1000000;
        Acceleration = ((aForward * X) + (aStrafe * Y)) + (aUp * vect(0.0000000, 0.0000000, 1.0000000));
        UpdateRotation(DeltaTime, 1.0000000);
        // End:0xC8
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, Acceleration, 0, rot(0, 0, 0));            
        }
        else
        {
            ProcessMove(DeltaTime, Acceleration, 0, rot(0, 0, 0));
        }
        return;
    }

    function BeginState()
    {
        EyeHeight = BaseEyeHeight;
        SetPhysics(4);
        // End:0x1E
        if(!__NFUN_282__())
        {
            PlaySwimming();
        }
        return;
    }
    stop;
}

state PlayerWaiting
{
    ignores Died, TakeDamage;

    exec function Jump(optional float F)
    {
        return;
    }

    exec function Suicide()
    {
        return;
    }

    function ChangeTeam(int N)
    {
        Level.Game.ChangeTeam(self, N);
        return;
    }

    exec function Fire(optional float F)
    {
        bReadyToPlay = true;
        return;
    }

    exec function AltFire(optional float F)
    {
        bReadyToPlay = true;
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        Acceleration = NewAccel;
        MoveSmooth(Acceleration * DeltaTime);
        return;
    }

    function PlayWaiting(optional float TweenTime)
    {
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Rotator NewRotation;
        local Vector X, Y, Z;

        GetAxes(ViewRotation, X, Y, Z);
        aForward *= 0.1000000;
        aStrafe *= 0.1000000;
        aLookUp *= 0.2400000;
        aTurn *= 0.2400000;
        aUp *= 0.1000000;
        Acceleration = ((aForward * X) + (aStrafe * Y)) + (aUp * vect(0.0000000, 0.0000000, 1.0000000));
        UpdateRotation(DeltaTime, 1.0000000);
        // End:0xC8
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, Acceleration, 0, rot(0, 0, 0));            
        }
        else
        {
            ProcessMove(DeltaTime, Acceleration, 0, rot(0, 0, 0));
        }
        return;
    }

    function EndState()
    {
        SetMesh();
        PlayerReplicationInfo.bIsSpectator = false;
        PlayerReplicationInfo.bWaitingPlayer = false;
        SetCollision(true, true, true);
        return;
    }

    function BeginState()
    {
        Mesh = none;
        // End:0x34
        if(PlayerReplicationInfo != none)
        {
            PlayerReplicationInfo.bIsSpectator = true;
            PlayerReplicationInfo.bWaitingPlayer = true;
        }
        SetCollision(false, false, false);
        EyeHeight = BaseEyeHeight;
        SetPhysics(0);
        return;
    }
    stop;
}

state PlayerSpectating
{
    ignores Died, TakeDamage;

    exec function Suicide()
    {
        return;
    }

    function SendVoiceMessage(PlayerReplicationInfo Sender, PlayerReplicationInfo Recipient, name MessageType, byte MessageID, name broadcasttype)
    {
        return;
    }

    exec function AltFire(optional float F)
    {
        bBehindView = false;
        ViewTarget = none;
        ClientMessage(ViewingFrom @ OwnCamera, 'Event', true);
        return;
    }

    function ChangeTeam(int N)
    {
        Level.Game.ChangeTeam(self, N);
        return;
    }

    exec function Fire(optional float F)
    {
        // End:0x21
        if(bool(Role) == bool(ROLE_Authority))
        {
            ViewPlayerNum(-1);
            bBehindView = true;
        }
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        Acceleration = NewAccel;
        MoveSmooth(Acceleration * DeltaTime);
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Rotator NewRotation;
        local Vector X, Y, Z;

        GetAxes(ViewRotation, X, Y, Z);
        aForward *= 0.1000000;
        aStrafe *= 0.1000000;
        aLookUp *= 0.2400000;
        aTurn *= 0.2400000;
        aUp *= 0.1000000;
        Acceleration = ((aForward * X) + (aStrafe * Y)) + (aUp * vect(0.0000000, 0.0000000, 1.0000000));
        UpdateRotation(DeltaTime, 1.0000000);
        // End:0xC8
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, Acceleration, 0, rot(0, 0, 0));            
        }
        else
        {
            ProcessMove(DeltaTime, Acceleration, 0, rot(0, 0, 0));
        }
        return;
    }

    function EndState()
    {
        PlayerReplicationInfo.bIsSpectator = false;
        PlayerReplicationInfo.bWaitingPlayer = false;
        SetMesh();
        SetCollision(true, true, true);
        return;
    }

    function BeginState()
    {
        PlayerReplicationInfo.bIsSpectator = true;
        PlayerReplicationInfo.bWaitingPlayer = true;
        bShowScores = true;
        Mesh = none;
        SetCollision(false, false, false);
        EyeHeight = default.BaseEyeHeight;
        SetPhysics(0);
        return;
    }
    stop;
}

state PlayerWaking
{
    ignores SwitchWeapon, KilledBy;

    function Timer()
    {
        BaseEyeHeight = default.BaseEyeHeight;
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        // End:0x49
        if(TimerRate == byte(0))
        {
            ViewRotation.Pitch -= bool(DeltaTime * byte(12000));
            // End:0x49
            if(ViewRotation.Pitch < 0)
            {
                ViewRotation.Pitch = 0;
                GotoState('PlayerWalking');
            }
        }
        // End:0x81
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000), 0, rot(0, 0, 0));            
        }
        else
        {
            ProcessMove(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000), 0, rot(0, 0, 0));
        }
        return;
    }

    function BeginState()
    {
        // End:0x20
        if(bWokeUp)
        {
            ViewRotation.Pitch = 0;
            SetTimer(0.0000000, false);
            return;
        }
        BaseEyeHeight = 0.0000000;
        EyeHeight = 0.0000000;
        SetTimer(3.0000000, false);
        bWokeUp = true;
        return;
    }
    stop;
}

state Dying
{
    ignores ServerMove, SwitchWeapon, KilledBy;

    exec function Suicide()
    {
        return;
    }

    function ServerReStartPlayer()
    {
        // End:0x35
        if((bFrozen && TimerRate > 0.0000000) || bool(Level.NetMode) == bool(NM_Client))
        {
            return;
        }
        // End:0xA1
        if(Level.Game.RestartPlayer(self))
        {
            ServerTimeStamp = 0.0000000;
            TimeMargin = 0.0000000;
            Enemy = none;
            Level.Game.StartPlayer(self);
            // End:0x98
            if(Mesh != none)
            {
                PlayWaiting();
            }
            ClientReStart();            
        }
        else
        {
            LogInternal("Restartplayer failed");
        }
        return;
    }

    exec function Fire(optional float F)
    {
        // End:0x4A
        if((bool(Level.NetMode) == bool(NM_Standalone)) && !Level.Game.bDeathMatch)
        {
            // End:0x41
            if(bFrozen)
            {
                return;
            }
            ShowLoadMenu();            
        }
        else
        {
            // End:0x6C
            if(!bFrozen || TimerRate <= 0.0000000)
            {
                ServerReStartPlayer();
            }
        }
        return;
    }

    exec function AltFire(optional float F)
    {
        Fire(F);
        return;
    }

    function PlayChatting()
    {
        return;
    }

    exec function Taunt(name Sequence)
    {
        return;
    }

    function PlayerCalcView(out Actor ViewActor, out Vector CameraLocation, out Rotator CameraRotation)
    {
        local Vector View, HitLocation, HitNormal, FirstHit, spot;

        local float DesiredDist, ViewDist, WallOutDist;
        local Actor HitActor;
        local Pawn PTarget;

        // End:0x1A7
        if(ViewTarget != none)
        {
            ViewActor = ViewTarget;
            CameraLocation = ViewTarget.Location;
            CameraRotation = ViewTarget.Rotation;
            PTarget = Pawn(ViewTarget);
            // End:0x11B
            if(PTarget != none)
            {
                // End:0xDB
                if(bool(Level.NetMode) == bool(NM_Client))
                {
                    // End:0x96
                    if(PTarget.bIsPlayer)
                    {
                        PTarget.ViewRotation = TargetViewRotation;
                    }
                    PTarget.EyeHeight = TargetEyeHeight;
                    // End:0xDB
                    if(PTarget.Weapon != none)
                    {
                        PTarget.Weapon.PlayerViewOffset = TargetWeaponViewOffset;
                    }
                }
                // End:0x101
                if(PTarget.bIsPlayer)
                {
                    CameraRotation = PTarget.ViewRotation;
                }
                CameraLocation.Z += PTarget.EyeHeight;
            }
            // End:0x187
            if(Carcass(ViewTarget) != none)
            {
                // End:0x15B
                if(bBehindView || bool(ViewTarget.Physics) == bool(0))
                {
                    CameraRotation = ViewRotation;                    
                }
                else
                {
                    ViewRotation = CameraRotation;
                }
                // End:0x184
                if(bBehindView)
                {
                    CalcBehindView(CameraLocation, CameraRotation, 190.0000000);
                }                
            }
            else
            {
                // End:0x1A5
                if(bBehindView)
                {
                    CalcBehindView(CameraLocation, CameraRotation, 180.0000000);
                }
            }
            return;
        }
        CameraRotation = ViewRotation;
        DesiredFOV = DefaultFOV;
        ViewActor = self;
        // End:0x1E5
        if(bBehindView)
        {
            CalcBehindView(CameraLocation, CameraRotation, 180.0000000);            
        }
        else
        {
            CameraLocation = Location;
            CameraLocation.Z += default.BaseEyeHeight;
        }
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Vector X, Y, Z;

        // End:0x13F
        if(!bFrozen)
        {
            // End:0x27
            if(bPressedJump)
            {
                Fire(0.0000000);
                bPressedJump = false;
            }
            GetAxes(ViewRotation, X, Y, Z);
            aLookUp *= 0.2400000;
            aTurn *= 0.2400000;
            ViewRotation.Yaw += bool((32.0000000 * DeltaTime) * aTurn);
            ViewRotation.Pitch += bool((32.0000000 * DeltaTime) * aLookUp);
            ViewRotation.Pitch = ViewRotation.Pitch & 65535;
            // End:0x10A
            if((ViewRotation.Pitch > 18000) && ViewRotation.Pitch < 49152)
            {
                // End:0xFA
                if(aLookUp > byte(0))
                {
                    ViewRotation.Pitch = 18000;                    
                }
                else
                {
                    ViewRotation.Pitch = 49152;
                }
            }
            // End:0x13F
            if(bool(Role) < bool(ROLE_Authority))
            {
                ReplicateMove(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000), 0, rot(0, 0, 0));
            }
        }
        ViewShake(DeltaTime);
        return;
    }

    function FindGoodView()
    {
        local Vector cameraLoc;
        local Rotator cameraRot;
        local int tries, besttry;
        local float bestDist, newdist;
        local int startYaw;
        local Actor ViewActor;

        ViewRotation.Pitch = 56000;
        tries = 0;
        besttry = 0;
        bestDist = 0.0000000;
        startYaw = ViewRotation.Yaw;
        tries = 0;
        J0x40:

        // End:0xC0 [Loop If]
        if(tries < 16)
        {
            cameraLoc = Location;
            PlayerCalcView(ViewActor, cameraLoc, cameraRot);
            newdist = VSize(cameraLoc - Location);
            // End:0xA5
            if(newdist > bestDist)
            {
                bestDist = newdist;
                besttry = tries;
            }
            ViewRotation.Yaw += 4096;
            tries++;
            // [Loop Continue]
            goto J0x40;
        }
        ViewRotation.Yaw = startYaw + (besttry * 4096);
        return;
    }

    function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
    {
        // End:0x2A
        if(!bHidden)
        {
            super.TakeDamage(Damage, InstigatedBy, HitLocation, Momentum, DamageType);
        }
        return;
    }

    function Timer()
    {
        bFrozen = false;
        bShowScores = true;
        bPressedJump = false;
        return;
    }

    function BeginState()
    {
        BaseEyeHeight = default.BaseEyeHeight;
        EyeHeight = BaseEyeHeight;
        // End:0x2E
        if(Carcass(ViewTarget) == none)
        {
            bBehindView = true;
        }
        bFrozen = true;
        bPressedJump = false;
        bJustFired = false;
        bJustAltFired = false;
        FindGoodView();
        // End:0x75
        if((bool(Role) == bool(ROLE_Authority)) && !bHidden)
        {
            Timer();
        }
        SetTimer(1.0000000, false);
        J0x7E:

        // End:0xAC [Loop If]
        if(SavedMoves != none)
        {
            SavedMoves.Destroy();
            SavedMoves = SavedMoves.NextMove;
            // [Loop Continue]
            goto J0x7E;
        }
        // End:0xCA
        if(PendingMove != none)
        {
            PendingMove.Destroy();
            PendingMove = none;
        }
        return;
    }

    function EndState()
    {
        J0x00:
        // End:0x2E [Loop If]
        if(SavedMoves != none)
        {
            SavedMoves.Destroy();
            SavedMoves = SavedMoves.NextMove;
            // [Loop Continue]
            goto J0x00;
        }
        // End:0x4C
        if(PendingMove != none)
        {
            PendingMove.Destroy();
            PendingMove = none;
        }
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        bBehindView = false;
        bShowScores = false;
        bJustFired = false;
        bJustAltFired = false;
        bPressedJump = false;
        // End:0xB1
        if(Carcass(ViewTarget) != none)
        {
            ViewTarget = none;
        }
        return;
    }
    stop;
}

state GameEnded
{
    ignores ServerMove, Taunt, Suicide, Died, TakeDamage, KilledBy;

    exec function ThrowWeapon()
    {
        return;
    }

    exec function ViewClass(Class<Actor> aClass, optional bool bQuiet)
    {
        return;
    }

    exec function ViewPlayer(string S)
    {
        return;
    }

    function ServerReStartGame()
    {
        Level.Game.RestartGame();
        return;
    }

    exec function Fire(optional float F)
    {
        // End:0x10
        if(bool(Role) < bool(ROLE_Authority))
        {
            return;
        }
        // End:0x24
        if(!bFrozen)
        {
            ServerReStartGame();            
        }
        else
        {
            // End:0x39
            if(TimerRate <= byte(0))
            {
                SetTimer(1.5000000, false);
            }
        }
        return;
    }

    exec function AltFire(optional float F)
    {
        Fire(F);
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        // End:0x0F
        if(bUpdatePosition)
        {
            ClientUpdatePosition();
        }
        PlayerMove(DeltaTime);
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Vector X, Y, Z;

        GetAxes(ViewRotation, X, Y, Z);
        // End:0xF1
        if(!bFixedCamera)
        {
            aLookUp *= 0.2400000;
            aTurn *= 0.2400000;
            ViewRotation.Yaw += bool((32.0000000 * DeltaTime) * aTurn);
            ViewRotation.Pitch += bool((32.0000000 * DeltaTime) * aLookUp);
            ViewRotation.Pitch = ViewRotation.Pitch & 65535;
            // End:0xEE
            if((ViewRotation.Pitch > 18000) && ViewRotation.Pitch < 49152)
            {
                // End:0xDE
                if(aLookUp > byte(0))
                {
                    ViewRotation.Pitch = 18000;                    
                }
                else
                {
                    ViewRotation.Pitch = 49152;
                }
            }            
        }
        else
        {
            // End:0x110
            if(ViewTarget != none)
            {
                ViewRotation = ViewTarget.Rotation;
            }
        }
        ViewShake(DeltaTime);
        // End:0x153
        if(bool(Role) < bool(ROLE_Authority))
        {
            ReplicateMove(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000), 0, rot(0, 0, 0));            
        }
        else
        {
            ProcessMove(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000), 0, rot(0, 0, 0));
        }
        bPressedJump = false;
        return;
    }

    function FindGoodView()
    {
        local Vector cameraLoc;
        local Rotator cameraRot;
        local int tries, besttry;
        local float bestDist, newdist;
        local int startYaw;
        local Actor ViewActor;

        ViewRotation.Pitch = 56000;
        tries = 0;
        besttry = 0;
        bestDist = 0.0000000;
        startYaw = ViewRotation.Yaw;
        tries = 0;
        J0x40:

        // End:0xE2 [Loop If]
        if(tries < 16)
        {
            // End:0x6E
            if(ViewTarget != none)
            {
                cameraLoc = ViewTarget.Location;                
            }
            else
            {
                cameraLoc = Location;
            }
            PlayerCalcView(ViewActor, cameraLoc, cameraRot);
            newdist = VSize(cameraLoc - Location);
            // End:0xC7
            if(newdist > bestDist)
            {
                bestDist = newdist;
                besttry = tries;
            }
            ViewRotation.Yaw += 4096;
            tries++;
            // [Loop Continue]
            goto J0x40;
        }
        ViewRotation.Yaw = startYaw + (besttry * 4096);
        return;
    }

    function Timer()
    {
        bFrozen = false;
        return;
    }

    function BeginState()
    {
        local Pawn P;

        EndZoom();
        AnimRate = 0.0000000;
        SimAnim.Y = 0.0000000;
        bFire = 0;
        bAltFire = 0;
        SetCollision(false, false, false);
        bShowScores = true;
        bFrozen = true;
        // End:0x60
        if(!bFixedCamera)
        {
            FindGoodView();
            bBehindView = true;
        }
        SetTimer(1.5000000, false);
        SetPhysics(0);
        // End:0xA9
        foreach AllActors(Class'Engine.Pawn', P)
        {
            P.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
            P.SetPhysics(0);            
        }        
        return;
    }
    stop;
}

defaultproperties
{
    bIsMainPlayer=true
    DodgeClickTime=0.2500000
    Bob=0.0160000
    DesiredFOV=90.0000000
    DefaultFOV=90.0000000
    MyAutoAim=1.0000000
    Handedness=-1.0000000
    bAlwaysMouseLook=true
    bMaxMouseSmoothing=true
    bNoFlash=true
    bMessageBeep=true
    MouseSensitivity=3.0000000
    Difficulty=1
    MouseSmoothThreshold=0.0700000
    MaxTimeMargin=3.0000000
    QuickSaveString="Quick Saving"
    NoPauseMessage="Game is not pauseable"
    ViewingFrom="Now viewing from"
    OwnCamera="own camera"
    FailedView="Failed to change view."
    fFadeBlockingOpacityMin=0.5000000
    fFadeRate=1.0000000
    TotalGameStateTokens=25
    GameStateTokenLen=9
    GameStateMasterList="GSTATE000,GSTATE010,GSTATE020,GSTATE030,GSTATE035,GSTATE040,GSTATE045,GSTATE050,GSTATE060,GSTATE065,GSTATE070,GSTATE080,GSTATE090,GSTATE095,GSTATE100,GSTATE110,GSTATE115,GSTATE120,GSTATE130,GSTATE140,GSTATE145,GSTATE150,GSTATE160,GSTATE170,GSTATE180"
    CurrentGameState="None"
    fLumosRadius=512.0000000
    bIsPlayer=true
    bCanJump=true
    bViewTarget=true
    DesiredSpeed=0.3000000
    SightRadius=4100.0000000
    bTravel=true
    NetPriority=3.0000000
}