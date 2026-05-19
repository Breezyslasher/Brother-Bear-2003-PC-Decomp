class Koda extends BearHero
    config(User);

var int NumHairballs;
var Critters CurrentCritter;
var int LoopCount;
var bool bMovedToInterestActor;
var Actor CurrentInterestActor;
var float TimeAwayFromKenai;
var bool bDebugPath;
var float FidgetTime;
var Vector CircleCenter;
var float angle;
var float CircleRadius;
var bool bWaitMode;
var KodaInterestManager InterestManager;
var BearsDialogManager MyDialogManager;
var bool bPendingWaitMode;
var string BearEasyPullupSounds[4];
var string BearHardPullupSounds[5];
var string BearAmbientSounds[5];
var string KenaiHitIceRunObstacleDialog[3];
var string BearSpongifySounds[8];
var string BearLandedSounds[2];
var string BearBumpSounds[3];
var int iChooseEagleSounds;
var int iNumEagleSounds;
var string BearEagleSounds[3];
var int iChooseIceSlideSounds;
var int iNumIceSlideSounds;
var string BearIceSlideSounds[8];
var float SpongifyEmoteTime;

function PostBeginPlay()
{
    // End:0x11
    if(InterestManager == none)
    {
        SetUpInterestManager();
    }
    super.PostBeginPlay();
    return;
}

function bool CutCommand_Say(string Command, optional string cue, optional bool bFastFlag)
{
    local Sound dlgSound;
    local string sSayTextID;

    // End:0x7E
    if((GetDialogManager()) != none)
    {
        sSayTextID = ParseDelimitedString(Command, " ", 2, false);
        dlgSound = Sound(DynamicLoadObject("AllDialog." $ sSayTextID, Class'Engine.Sound'));
        GetDialogManager().fNextTimeACommentCanBeSaid = FMax(5.0000000, Level.TimeSeconds + GetSoundDuration(dlgSound));
    }
    return super(Actor).CutCommand_Say(Command, cue, bFastFlag);
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, sCutName;
    local Actor A;
    local string sSayText, sSayTextID;
    local Characters CurrCharacter;
    local bool bReturnStatus;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x54
    if(sActualCommand ~= "KodaWait")
    {
        bWaitMode = true;
        StateToGotoWhenDone = 'Waiting';
        GotoState('Waiting');
        CutCue(cue);
        return true;        
    }
    else
    {
        return super.CutCommand(Command, cue, bFastFlag);
    }
    return;
}

function BearsDialogManager GetDialogManager()
{
    local BearsDialogManager BDM;

    // End:0x14
    if(MyDialogManager != none)
    {
        return MyDialogManager;        
    }
    else
    {
        // End:0x37
        foreach AllActors(Class'HGame.BearsDialogManager', BDM)
        {
            MyDialogManager = BDM;            
            return MyDialogManager;            
        }        
    }
    return;
}

function HandleGesture()
{
    return;
}

function SetUpInterestManager()
{
    local KodaInterestManager k;

    // End:0x67
    foreach AllActors(Class'HGame.KodaInterestManager', k)
    {
        LogInternal(((string(self) $ " will be using ") $ string(k)) $ " as an interest manager.");
        InterestManager = k;
        InterestManager.SetOwner(self);        
        return;        
    }    
    InterestManager = __NFUN_278__(Class'HGame.KodaInterestManager', self);
    InterestManager.SetOwner(self);
    LogInternal(string(self) $ " has found no interest manager in this level.");
    return;
}

function EndIceRun()
{
    // End:0x122
    if(Kenai(Level.PlayerHeroActor).IceRunManager != none)
    {
        // End:0x74
        if(Kenai(Level.PlayerHeroActor).IceRunManager.KodaFinishedRace == false)
        {
            Kenai(Level.PlayerHeroActor).IceRunManager.KodaCrossedFinishLine();
        }
        // End:0x122
        if(Kenai(Level.PlayerHeroActor).IceRunManager.AllContestantsFinished() == true)
        {
            Kenai(Level.PlayerHeroActor).UpdateChallengeScores("", Kenai(Level.PlayerHeroActor).0, Kenai(Level.PlayerHeroActor).IceRunManager.nCurrTime);
            Kenai(Level.PlayerHeroActor).IceRunManager.TriggerIceRunWonLostEvent();
        }
    }
    super.EndIceRun();
    return;
}

event Falling()
{
    __NFUN_260__('jumploop',, 0.1200000);
    return;
}

function PlayEasyPullupEmoteSound()
{
    // End:0x20
    if(Rand(4) == 0)
    {
        BearEasyPullupSound = BearEasyPullupSounds[Rand(4)];
        super.PlayEasyPullupEmoteSound();
    }
    return;
}

function PlayHardPullupEmoteSound()
{
    // End:0x21
    if(Rand(4) == 3)
    {
        BearHardPullupSound = BearHardPullupSounds[Rand(5)];
        super.PlayHardPullupEmoteSound();
    }
    return;
}

function PlayAmbientEmoteSound()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearAmbientSounds[Rand(5)], Class'Engine.Sound')), 5);
    return;
}

function PlayBearEagleEmoteSound()
{
    local int iNext;
    local string temp;

    iNext = Rand(iChooseEagleSounds);
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearEagleSounds[iNext], Class'Engine.Sound')), 5);
    // End:0x8C
    if(iNext != (iChooseEagleSounds - 1))
    {
        temp = BearEagleSounds[iChooseEagleSounds - 1];
        BearEagleSounds[iChooseEagleSounds - 1] = BearEagleSounds[iNext];
        BearEagleSounds[iNext] = temp;
    }
    iChooseEagleSounds--;
    // End:0xA9
    if(iChooseEagleSounds == 0)
    {
        iChooseEagleSounds = iNumEagleSounds;
    }
    return;
}

function PlayBearIceSlideEmoteSound()
{
    local int iNext;
    local string temp;

    iNext = Rand(iChooseIceSlideSounds);
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearIceSlideSounds[iNext], Class'Engine.Sound')), 5);
    iChooseIceSlideSounds--;
    // End:0x58
    if(iChooseIceSlideSounds == 0)
    {
        iChooseIceSlideSounds = iNumIceSlideSounds;
    }
    return;
}

function DoRoar()
{
    // End:0x30
    if(FRand() < 0.5000000)
    {
        // End:0x30
        if((LeadChar != none) && CanSee(LeadChar))
        {
            GotoState('IdleWander', 'KodaRoar');
        }
    }
    return;
}

function HandlePathToLeadChar()
{
    PathActorTag = 'Kenai';
    GotoState('Pathing', 'Begin');
    return;
}

function SetHeroCaptured(bool bCaptured)
{
    // End:0x39
    if((!bCaptured && bWaitMode) && BearHero(LeadChar).CombatDirector == none)
    {
        bWaitMode = false;
    }
    super(Hero).SetHeroCaptured(bCaptured);
    return;
}

function PickedUp(Actor Other)
{
    // End:0x4F
    if((GatherItemTag != 'None') && Other.Tag == GatherItemTag)
    {
        MySalmonController.CollectedByKoda++;
        MySalmonController.RemoveSalmon();
        PathToActor = none;
    }
    LogInternal((string(self) $ " PickedUp ") $ string(Other));
    // End:0x8A
    if(GetStateName() == 'StateAttachedToTarget')
    {
        IceRunControllerKoda(MyIceRunController).SetNextIceRunPickupGoal();
    }
    return;
}

function Vector GetPaceDestination(bool bPacingLeft)
{
    local Vector X, Y, Z;

    GetAxes(Rotation, X, Y, Z);
    // End:0x37
    if(bPacingLeft)
    {
        return Location + (Y * byte(-72));        
    }
    else
    {
        return Location + (Y * byte(72));
    }
    return;
}

function TweenToRunning(float TweenTime)
{
    local Vector X, Y, Z, Dir;

    // End:0x8C
    if((AnimSequence != JumpEndAnim) || !__NFUN_282__())
    {
        // End:0x44
        if((AnimSequence == 'runbackRight') || AnimSequence == 'runbackLeft')
        {
            TweenTime = 1.2000000;
        }
        // End:0x72
        if((bool(RunMode) == 0) || !bIsMainPlayer)
        {
            __NFUN_260__('run', 1.2000000, TweenTime);            
        }
        else
        {
            __NFUN_260__('run2', 1.2000000, TweenTime);
        }
        bMovingBackwards = false;
    }
    return;
}

function DrawDebugInfo(Canvas Canvas)
{
    local float YSize;
    local int I;

    super.DrawDebugInfo(Canvas);
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.7200000);
    Canvas.__NFUN_465__("bWaitMode..." $ string(bWaitMode));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.7400000);
    Canvas.__NFUN_465__("bPWaitMode..." $ string(bPendingWaitMode));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.7600000);
    Canvas.__NFUN_465__("PathActor..." $ string(PathToActor));
    return;
}

function bool TransformToBear(optional Rotator RT)
{
    PathToActor = none;
    return super.TransformToBear(RT);
    return;
}

function ResetGatherProperties()
{
    PathToActor = none;
    GatherItemClass = none;
    GatherItemTag = 'None';
    bGatheringItems = false;
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    return;
    return;
}

function TweenToWaiting(float TweenTime)
{
    // End:0x23
    if((HeroAnimChannel != none) && !HeroAnimChannel.PlayHeroMovementAnims())
    {
        return;
    }
    // End:0x3B
    if(__NFUN_282__() && PlayingFidgetAnimation(AnimSequence))
    {
        return;
    }
    CurrIdleAnimName = GetCurrIdleAnimName();
    // End:0x60
    if(bool(Physics) == bool(3))
    {
        __NFUN_260__('swim');        
    }
    else
    {
        __NFUN_260__(CurrIdleAnimName,, TweenTime,, HeroAnimType);
    }
    return;
}

function PlayKenaiHitIceRunObstacleDialog()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ KenaiHitIceRunObstacleDialog[Rand(3)], Class'Engine.Sound')), 5,, true);
    return;
}

function PlayKodaSawMooseDialog()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog.pc_kod_bumpline_163", Class'Engine.Sound')), 5,, true);
    return;
}

function PlaySpongifyEmoteSound()
{
    // End:0x47
    if((Level.TimeSeconds - SpongifyEmoteTime) > byte(7))
    {
        BearSpongifySound = BearSpongifySounds[Rand(3)];
        super.PlaySpongifyEmoteSound();
        SpongifyEmoteTime = Level.TimeSeconds;
    }
    return;
}

function PlayLandedEmoteSound()
{
    // End:0x39
    if(Rand(4) == 0)
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearLandedSounds[Rand(2)], Class'Engine.Sound')), 5,, true);
    }
    return;
}

function PlayBumpSoundEmote()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearBumpSounds[Rand(3)], Class'Engine.Sound')), 5,, true);
    return;
}

function PlayRoarSound()
{
    return;
}

state stateMovingToLoc
{
    function BeginState()
    {
        LastMoveTarget = none;
        MoveTarget = none;
        super(Object).BeginState();
        return;
    }

    function EndState()
    {
        // End:0x65
        if(((BearHero(LeadChar).CombatDirector != none) && BearHero(LeadChar).CombatDirector.bFinalBattle) && !LeadChar.bIsCaptured)
        {
            bWaitMode = true;
            GotoState('Waiting');
            return;            
        }
        else
        {
            super.EndState();
        }
        return;
    }
    stop;
}

state IdleWander
{
    function BeginState()
    {
        super.BeginState();
        return;
    }

    function HandleGesture()
    {
        StopMoving();
        GotoState('IdleWander', 'Gesture');
        return;
    }

    function Timer()
    {
        local AmbientBugs_Butterfly B;

        // End:0x64
        foreach AllActors(Class'HPParticle.AmbientBugs_Butterfly', B)
        {
            // End:0x49
            if(LineOfSightTo(B) && !B.bFrightened)
            {
                StopMoving();
                GotoState('IdleWander', 'NewGoal');
                // End:0x64
                break;
                // End:0x63
                continue;
            }
            LogInternal(string(B) $ " Not Reachable");            
        }        
        return;
    }

    function Vector GetBumpLocation()
    {
        local Vector X, Y, Z, ChoiceA, ChoiceB;

        GetAxes(LeadChar.Rotation, X, Y, Z);
        ChoiceB = Location + (Y * byte(64));
        ChoiceA = Location - (Y * byte(64));
        // End:0x74
        if(VSize(ChoiceA - Location) < VSize(ChoiceB - Location))
        {
            return ChoiceA;
        }
        return ChoiceB;
        return;
    }

    function Bump(Actor Other)
    {
        // End:0x45
        if(Other.__NFUN_303__('Pawn') && Pawn(Other) == LeadChar)
        {
            Destination = GetBumpLocation();
            GotoState('IdleWander', 'Testing');            
        }
        else
        {
            super.Bump(Other);
        }
        return;
    }

    function EndState()
    {
        bMovedToInterestActor = false;
        Disable('Timer');
        SetTimer(0.0000000, false);
        InterestManager.SetTimer(5.0000000, true);
        super.EndState();
        return;
    }

    function Tick(float DeltaTime)
    {
        local float CurrentAccel;

        CurrentAccel = VSize2D(Acceleration);
        // End:0x93
        if((CurrentAccel == byte(0)) && AnimSequence != 'idle_1')
        {
            FidgetTime += DeltaTime;
            // End:0x6D
            if((FidgetTime > 3.5000000) && FRand() < 0.2100000)
            {
                __NFUN_259__('idle_1');
                FidgetTime = 0.0000000;                
            }
            else
            {
                // End:0x90
                if((FidgetTime > 2.5000000) && FRand() < 0.1500000)
                {
                    PlayAmbientEmoteSound();
                }
            }            
        }
        else
        {
            FidgetTime = 0.0000000;
        }
        super.Tick(DeltaTime);
        return;
    }
Gesture:

    __NFUN_510__(LeadChar);
    __NFUN_259__('Gesture',, 0.1200000);
    FinishAnim();
    TweenToWaiting(0.1200000);
    goto 'Begin';
MoveToInterestActor:


    // End:0x51
    if(bMovedToInterestActor)
    {
        InterestManager.SetTimer(3.0000000, true);
        GotoState('IdleWander', 'Begin');
    }
    bMovedToInterestActor = true;
    CurrentLabel = 'MoveToInterestActor';
    // End:0x16B
    if(CurrentInterestActor != none)
    {
        TweenToWalking(0.1200000);
        MoveTo(CurrentInterestActor.Location - (Normal(CurrentInterestActor.Location - Location) * byte(32)));
        // End:0x145
        if(VSize(CurrentInterestActor.Location - Location) < byte(128))
        {
            TweenToWaiting(0.1200000);
            // End:0x100
            if(CurrentInterestActor.__NFUN_303__('BearsPickups'))
            {
                __NFUN_510__(LeadChar);
                __NFUN_259__('throw',, 0.1200000);                
            }
            else
            {
                __NFUN_260__('fidget_1',, 0.1200000);
                Sleep(2.0000000);
            }
            FinishAnim();
            TweenToWaiting(0.1200000);
            InterestManager.SetTimer(5.0000000, true);
            GotoState('IdleWander', 'Begin');            
        }
        else
        {
            InterestManager.SetTimer(5.0000000, true);
            CurrentLabel = 'None';
            goto 'MoveToInterestActor';
        }        
    }
    else
    {
        InterestManager.SetTimer(5.0000000, true);
        CurrentLabel = 'None';
        GotoState('ZZZ');
    }
    J0x18F:

    TweenToWalking(0.1200000);
KodaRoar:


    StopMoving();
    __NFUN_259__('roar');
    FinishAnim();
    Sleep(4.0000000);
    IdleMonitorTime = 0.0000000;
    GotoState('PlayerWalking');
Testing:


    Disable('Bump');
    TweenToWalking(0.1200000);
    MoveTo(Destination);
    Enable('Bump');
    IdleMonitorTime = 0.0000000;
    GotoState('PlayerWalking');
    stop;            
}

state PlayerWalking
{
    function BeginState()
    {
        // End:0x1A
        if(LeadChar != none)
        {
            LeadChar.SetTargetLocations();
        }
        // End:0x2C
        if(bWaitMode)
        {
            GotoState('Waiting');
            return;
        }
        super.BeginState();
        return;
    }

    function Tick(float DeltaTime)
    {
        local float CurrentAccel;

        CurrentAccel = VSize2D(Acceleration);
        // End:0x93
        if((CurrentAccel == byte(0)) && AnimSequence != 'idle_1')
        {
            FidgetTime += DeltaTime;
            // End:0x6D
            if((FidgetTime > 3.7000000) && FRand() < 0.2400000)
            {
                __NFUN_259__('idle_1');
                FidgetTime = 0.0000000;                
            }
            else
            {
                // End:0x90
                if((FidgetTime > 3.7000000) && FRand() < 0.1200000)
                {
                    PlayAmbientEmoteSound();
                }
            }            
        }
        else
        {
            FidgetTime = 0.0000000;
        }
        // End:0x138
        if(((bool(LeadChar.Physics) != bool(2)) && VSize(LeadChar.Location - Location) > byte(500)) && bool(Physics) != bool(4))
        {
            // End:0x129
            if((TimeAwayFromKenai > 15.0000000) && !bWaitMode)
            {
                TimeAwayFromKenai = 0.0000000;
                BearHero(LeadChar).SummonSibling();
                return;                
            }
            else
            {
                TimeAwayFromKenai += DeltaTime;
            }            
        }
        else
        {
            TimeAwayFromKenai = 0.0000000;
        }
        super.Tick(DeltaTime);
        return;
    }
    stop;
}

state HairBall
{
    function CreateChipmunk()
    {
        local Critters S;
        local Vector BoneLocation;

        BoneLocation = __NFUN_257__('Body_jaw_control');
        S = __NFUN_278__(Class'HGame.Chipmunk', self,, BoneLocation);
        CurrentCritter = S;
        S.DrawScale = 0.4500000;
        S.GroundSpeed *= 0.5000000;
        S.MaxStepHeight = 1.0000000;
        S.GotoState('None');
        S.SetPhysics(2);
        S.AddVelocity(int(Rotation) * byte(96));
        S.SetRotation(S.default.Rotation);
        S.Shadow.Destroy();
        S.PlayCritterSound();
        S.GotoState('IdleWander');
        return;
    }

    function Timer()
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearLandedSounds[Rand(2)], Class'Engine.Sound')), 5,, true,, 0.9500000);
        return;
    }
Begin:

    __NFUN_260__('negative', 2.0000000, 0.1200000);
    Sleep(0.2500000);
    GetDialogManager().GenericNegativeComment();
    Sleep(3.0000000);
    __NFUN_260__('OutOfBreath', 1.2500000, 0.1200000);
    SetTimer(1.2500000, true);
Loop:


    Sleep(__NFUN_1033__(1.0000000, 2.5000000));
    // End:0xAD
    if(FRand() < 0.1200000)
    {
        __NFUN_260__('negative', 2.0000000, 0.1200000);
        GetDialogManager().GenericNegativeComment();
        Sleep(__NFUN_1033__(1.0000000, 2.5000000));
        __NFUN_260__('OutOfBreath', 1.2500000, 0.1200000);
    }
    // End:0xDC
    if(FRand() < 0.2500000)
    {
        __NFUN_259__('negative', 2.0000000, 0.1200000);
        FinishAnim();
        __NFUN_260__('OutOfBreath',, 0.1200000);
    }
    LoopCount++;
    NumHairballs++;
    // End:0xFF
    if(LoopCount < 3)
    {
        goto 'Loop';        
    }
    else
    {
        goto 'Spit';
    }
    J0x105:

    __NFUN_260__('sad',, 0.1200000);
    Sleep(0.1200000);
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearLandedSounds[Rand(2)], Class'Engine.Sound')), 5,, false,, 0.4000000);
    Sleep(0.5000000);
    CreateChipmunk();
    Sleep(0.1000000);
    CreateChipmunk();
    Sleep(0.0500000);
    CreateChipmunk();
    Sleep(0.2000000);
    __NFUN_260__('OutOfBreath',, 0.1200000);
    Sleep(2.0000000);
    LoopCount = 0;
    // End:0x1B9
    if(NumHairballs > 2)
    {
        NumHairballs = 0;
        GotoState(NextState);
    }
    goto 'Loop';
    stop;                
}

state FallAfterEagle
{
    function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x46
        if(NewZone.bWaterZone)
        {
            // End:0x27
            if(fTimeInAir > 0.1000000)
            {
                PlayBigSplashSound();
            }
            fTimeInAir = 0.0000000;
            SetPhysics(3);
            __NFUN_278__(Class'HPParticle.WaterSplashSmall');
            GotoState('BearSwimming');
        }
        return;
    }
Begin:

    SetPhysics(2);
    WaitForLanding();
    // End:0x2B
    if(!Region.Zone.bWaterZone)
    {
        GotoState('PlayerWalking');        
    }
    else
    {
        GotoState('BearSwimming');
    }
    stop;    
}

state Waiting
{
    function BeginState()
    {
        bWaitMode = true;
        super(Object).BeginState();
        return;
    }

    function bool IsFinalBattle()
    {
        // End:0x53
        if(((BearHero(LeadChar).CombatDirector != none) && BearHero(LeadChar).CombatDirector.bFinalBattle) && !LeadChar.bIsCaptured)
        {
            return true;
        }
        return false;
        return;
    }

    function EndState()
    {
        StopHeadLook();
        super(Object).EndState();
        return;
    }
Begin:

    StopMoving();
    // End:0x5B
    if((!IsFinalBattle() && FRand() < 0.1200000) && LineOfSightTo(LeadChar))
    {
        // End:0x4B
        if(FRand() < 0.6500000)
        {
            GetDialogManager().PositiveHackComment();            
        }
        else
        {
            GetDialogManager().EncourageHackComment();
        }
    }
    TweenToWaiting(0.1200000);
    // End:0x7C
    if(LeadChar != none)
    {
        MakeHeadWatchActor(LeadChar);
    }
    // End:0x8F
    if(LeadChar != none)
    {
        __NFUN_510__(LeadChar);
    }
    // End:0xC2
    if((FRand() < 0.2200000) && !IsFinalBattle())
    {
        StopHeadLook();
        __NFUN_259__('hooray',, 0.1200000);
        FinishAnim();        
    }
    else
    {
        // End:0x1B2
        if(FRand() < 0.2200000)
        {
            // End:0x11C
            if(FRand() < 0.5000000)
            {
                StopHeadLook();
                __NFUN_259__('standstart');
                FinishAnim();
                __NFUN_260__('standloop',, 0.1200000);
                Sleep(3.0000000 + byte(Rand(3)));
                __NFUN_259__('standend',, 0.1200000);
                FinishAnim();                
            }
            else
            {
                // End:0x1AF
                if(!IsFinalBattle())
                {
                    __NFUN_259__('StartJump',, 0.1200000);
                    FinishAnim();
                    __NFUN_259__('EndJump',, 0.1200000);
                    FinishAnim();
                    __NFUN_259__('StartJump',, 0.1200000);
                    FinishAnim();
                    __NFUN_259__('EndJump',, 0.1200000);
                    FinishAnim();
                    __NFUN_259__('StartJump',, 0.1200000);
                    FinishAnim();
                    __NFUN_259__('EndJump',, 0.1200000);
                    FinishAnim();
                    __NFUN_259__('StartJump',, 0.1200000);
                    FinishAnim();
                    __NFUN_259__('EndJump',, 0.1200000);
                    FinishAnim();
                }
            }            
        }
        else
        {
            // End:0x1F9
            if((FRand() < 0.1200000) && !IsFinalBattle())
            {
                // End:0x1E8
                if(FRand() < 0.5000000)
                {
                    __NFUN_259__('fidget_2',, 0.1200000);                    
                }
                else
                {
                    __NFUN_259__('fidget_3',, 0.1200000);
                }
                FinishAnim();
            }
        }
    }
    TweenToWaiting(0.1200000);
    MakeHeadWatchActor(LeadChar);
    Sleep(1.0000000 + byte(Rand(2)));
    goto 'Begin';
    stop;            
}

state BearSwimming
{
    function Vector ProcessAccel()
    {
        local float D;
        local Vector V, X, Y, Z, x2, y2;

        local float xMag, yMag;
        local BossRailMove B;
        local Vector N;

        // End:0x1A
        if(aForward > fLargestAForward)
        {
            fLargestAForward = aForward;
        }
        UpdateRotationToTarget();
        // End:0x60
        if(baseBoss(BossTarget) != none)
        {
            GetAxes(Rotator(baseBoss(BossTarget).GetHeroMovementCenter() - Location), X, Y, Z);            
        }
        else
        {
            GetAxes(Rotation, X, Y, Z);
        }
        // End:0x1ED
        if(bLockedOnTarget && BossRailMove(BossTarget) != none)
        {
            B = BossRailMove(BossTarget);
            xMag = aForward;
            yMag = aStrafe;
            xMag -= (Abs(aStrafe) * 0.2500000);
            V = (xMag * X) + (yMag * Y);
            V = KeepPawnInsidePlane(V, B.v1, -B.n2);
            V = KeepPawnInsidePlane(V, B.v1, B.n1);
            V = KeepPawnInsidePlane(V, B.v2, B.n2);
            V = KeepPawnInsidePlane(V, B.v4, -B.n1);
            // End:0x1EA
            if(((V.X != byte(0)) || V.Y != byte(0)) && fLargestAForward != byte(0))
            {
                V = Normal(V) * fLargestAForward;
            }            
        }
        else
        {
            V = (aForward * X) + (aStrafe * Y);
        }
        V += vAdditionalAccel;
        vAdditionalAccel = vect(0.0000000, 0.0000000, 0.0000000);
        return V;
        return;
    }

    function Tick(float DeltaTime)
    {
        // End:0x30
        if((bool(Physics) == bool(3)) && PrePivot.Z < byte(13))
        {
            PrePivot.Z += byte(1);
        }
        super.Tick(DeltaTime);
        return;
    }

    function EndState()
    {
        // End:0x2E
        if(PrePivot.Z > default.PrePivot.Z)
        {
            PrePivot.Z = default.PrePivot.Z;
        }
        super.EndState();
        return;
    }
    stop;
}

state Teleporting
{Begin:

    StopMoving();
    Sleep(1.0000000);
    GotoState('PlayerWalking');
    stop;        
}

state CircleXXXXX
{
    function HitWall(Vector HitNormal, Actor Wall)
    {
        CurrentLabel = 'HitWall';
        StopMoving();
        TweenToWaiting(0.1200000);
        return;
    }

    function Bump(Actor Other)
    {
        CurrentLabel = 'Bump';
        StopMoving();
        TweenToWaiting(0.1200000);
        return;
    }

    singular function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x4B
        if(NewZone.bWaterZone)
        {
            SetLocation(OldLocation);
            Velocity = vect(0.0000000, 0.0000000, 0.0000000);
            Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
            MoveTimer = -1.0000000;
        }
        return;
    }

    function BeginState()
    {
        Destination = vect(0.0000000, 0.0000000, 0.0000000);
        return;
    }

    function CheckRadius()
    {
        local Actor A, Interesting;
        local int I;

        // End:0x69
        foreach __NFUN_310__(Class'Engine.Actor', A, 450.0000000)
        {
            // End:0x68
            if((((A != self) && LineOfSightTo(A)) && ActorReachable(A)) && !A.bHidden)
            {
                Interesting[I] = A;
                I++;
            }            
        }        
        A = Interesting[Rand(I)];
        CircleCenter = A.Location;
        return;
    }

    function bool IsSafe(Vector Destination)
    {
        local Actor HitActor;
        local Vector X, Y, Z, Extent, HitLocation, HitNormal;

        return true;
        GetAxes(Rotation, X, Y, Z);
        Extent = CollisionRadius * vect(1.0000000, 1.0000000, 0.0000000);
        Extent.Z = CollisionHeight;
        HitActor = Trace(HitLocation, HitNormal, Destination, Location, true, Extent);
        // End:0x72
        if(HitActor != none)
        {
            return false;
        }
        return true;
        return;
    }
Begin:

    CircleCenter = LeadChar.Location;
    CircleRadius = 96.0000000;
    LogInternal("LeadChar: " $ string(LeadChar));
    Destination.X = Location.X;
    Destination.Y = CircleCenter.Y - (CircleRadius * Cos(angle));
    Destination.Z = Location.Z;
    angle += 1.0484000;
    TweenToWalking(0.1200000);
    MoveTo(Destination, 0.1200000);
    goto 'Begin';
    stop;    
}

state Sitting
{
    function BeginState()
    {
        ActorShadow(Shadow).bOriented = true;
        return;
    }

    function EndState()
    {
        ActorShadow(Shadow).bOriented = ActorShadow(Shadow).default.bOriented;
        return;
    }
getup:

    __NFUN_259__('sitend',, 0.1200000);
    FinishAnim();
    TweenToWaiting(0.1200000);
    GotoState('PlayerWalking');
Begin:


    StopMoving();
    // End:0x34
    if(LeadChar != none)
    {
    }
    __NFUN_510__(LeadChar);
    __NFUN_259__('sitstart',, 0.1200000);
    FinishAnim();
    __NFUN_260__('sitloop',, 0.1200000);
    stop;                
}

state stateIdle
{Begin:

    TweenToWaiting(0.1200000);
    stop;                
}

state StateCarriedByEagle
{
    function EndState()
    {
        LogInternal("StateCarriedByEagle EndState() " $ string(GetStateName()));
        super(Object).EndState();
        return;
    }
    stop;
}

defaultproperties
{
    BearEasyPullupSounds(0)="Pc_kod_KodaEmotes_1"
    BearEasyPullupSounds(1)="Kod_KodaEmotes_2"
    BearEasyPullupSounds(2)="Kod_KodaEmotes_4"
    BearEasyPullupSounds(3)="Kod_KodaEmotes_5"
    BearHardPullupSounds(0)="Kod_KodaEmotes_3"
    BearHardPullupSounds(1)="Kod_KodaEmotes_6"
    BearHardPullupSounds(2)="Kod_KodaEmotes_7"
    BearHardPullupSounds(3)="Kod_KodaEmotes_8"
    BearHardPullupSounds(4)="Kod_KodaEmotes_10"
    BearAmbientSounds(0)="Kod_KodaEmotes_11"
    BearAmbientSounds(1)="Kod_KodaEmotes_12"
    BearAmbientSounds(2)="Kod_KodaEmotes_13"
    BearAmbientSounds(3)="Pc_kod_KodaEmotes_33"
    BearAmbientSounds(4)="Pc_kod_KodaEmotes_35"
    KenaiHitIceRunObstacleDialog(0)="pc_kod_bumpline_168"
    KenaiHitIceRunObstacleDialog(1)="pc_kod_bumpline_169"
    KenaiHitIceRunObstacleDialog(2)="pc_kod_bumpline_170"
    BearSpongifySounds(0)="Kod_KodaEmotes_19"
    BearSpongifySounds(1)="Kod_KodaEmotes_20"
    BearSpongifySounds(2)="Kod_KodaEmotes_21"
    BearSpongifySounds(3)="Kod_KodaEmotes_22"
    BearSpongifySounds(4)="Kod_KodaEmotes_23"
    BearSpongifySounds(5)="Kod_KodaEmotes_24"
    BearSpongifySounds(6)="Kod_KodaEmotes_25"
    BearSpongifySounds(7)="Pc_kod_KodaEmotes_41"
    BearLandedSounds(0)="Kod_KodaEmotes_14"
    BearLandedSounds(1)="Kod_KodaEmotes_15"
    BearBumpSounds(0)="Kod_KodaEmotes_16"
    BearBumpSounds(1)="Kod_KodaEmotes_17"
    BearBumpSounds(2)="Kod_KodaEmotes_18"
    iChooseEagleSounds=3
    iNumEagleSounds=3
    BearEagleSounds(0)="Kod_KodaEmotes_20"
    BearEagleSounds(1)="Kod_KodaEmotes_22"
    BearEagleSounds(2)="Kod_KodaEmotes_23"
    iChooseIceSlideSounds=8
    iNumIceSlideSounds=8
    BearIceSlideSounds(0)="Kod_KodaEmotes_19"
    BearIceSlideSounds(1)="Kod_KodaEmotes_20"
    BearIceSlideSounds(2)="Kod_KodaEmotes_21"
    BearIceSlideSounds(3)="Kod_KodaEmotes_22"
    BearIceSlideSounds(4)="Kod_KodaEmotes_23"
    BearIceSlideSounds(5)="Kod_KodaEmotes_24"
    BearIceSlideSounds(6)="Kod_KodaEmotes_25"
    BearIceSlideSounds(7)="PC_Kod_KodaEmotes_41"
    ClimbRate=1.8500000
    TotalRoarSounds=1
    DegreeOffsetFromBehind=90.0000000
    DistanceOffset=30.0000000
    Target2dTolerance=44.0000000
    bCanIdleWander=true
    ShadowClass=Class'HGame.KodaShadow'
    CamClass=none
    HeroAnims(0)=()
    HeroAnims(1)=()
    HeroAnims(2)=()
    HeroAnims(3)=()
    HeroAnims(4)=()
    HeroAnims(5)=()
    bFraserMode=true
    bIsMainPlayer=false
    MoveToSecondsTimeOut=12.0000000
    MeleeRange=220.0000000
    WaterSpeed=400.0000000
    FootstepSounds(5)=()
    FootstepSounds(8)=()
    FootstepSounds(9)=()
    FootstepSounds(10)=()
    FootstepSoundRollOff=0.7200000
    Mesh=SkeletalMesh'HPModels.skKodaMesh'
    CollisionRadius=17.0000000
    CollisionHeight=24.0000000
    bBlockPlayers=false
    CutName="Koda"
}