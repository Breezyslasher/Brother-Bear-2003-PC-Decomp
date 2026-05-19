class Kenai extends BearHero
    config(User);

const nICERUN_CHALLENGE_IDX = 0;
const nSALMONRUN_CHALLENGE_IDX = 1;
const nUNKNOWN1_CHALLENGE_IDX = 2;
const nUNKNOWN2_CHALLENGE_IDX = 3;

var ScoreManagerIceRun IceRunManager;
var ScoreManagerSalmonRun SalmonRunManager;
var float FidgetTime;
var float WetTimer;
var globalconfig bool SalmonRunUnlocked;
var globalconfig int SalmonRunHighScore;
var globalconfig bool IceRunUnlocked;
var globalconfig int IceRunBestTime;
var float LastStandTime;
var Sound IceRunWaterSound[4];
var string BearFallHurtSounds[3];
var string BearFallDeadSounds[3];
var string BearSpearHurtSounds[5];
var string BearEasyPullupSounds[8];
var string BearHardPullupSounds[8];
var string BearSpongifySounds[3];
var string BearAmbientSounds[3];
var string BearTurboSounds[2];
var int iChooseEagleSounds;
var int iNumEagleSounds;
var string BearEagleSounds[3];
var int iChooseIceSlideSounds;
var int iNumIceSlideSounds;
var string BearIceSlideSounds[8];
var bool bFirstFrightRoarEffect;

exec function WaitTest()
{
    Koda(TrailingChar[0]).bWaitMode = true;
    return;
}

exec function SayTest()
{
    local BearsDialogManager BDM;

    // End:0x20
    foreach AllActors(Class'HGame.BearsDialogManager', BDM)
    {
        BDM.SayTest();        
    }    
    return;
}

function PostBeginPlay()
{
    Level.Game.HUDType = HUDType;
    // End:0x3C
    foreach AllActors(Class'HGame.ScoreManagerIceRun', IceRunManager)
    {
        // End:0x3B
        if(IceRunManager != none)
        {
            // End:0x3C
            break;
        }        
    }    
    // End:0x5C
    foreach AllActors(Class'HGame.ScoreManagerSalmonRun', SalmonRunManager)
    {
        // End:0x5B
        if(SalmonRunManager != none)
        {
            // End:0x5C
            break;
        }        
    }    
    // End:0x7C
    if((SalmonRunManager == none) && IceRunManager == none)
    {
        SetDontBlockCameraView(self);
    }
    super.PostBeginPlay();
    return;
}

function ResetPitchRotation()
{
    local Rotator TempRot;

    // End:0x2F
    if(Rotation.Pitch != 0)
    {
        TempRot = Rotation;
        TempRot.Pitch = 0;
        SetRotation(TempRot);
    }
    return;
}

event FootZoneChange(ZoneInfo newFootZone)
{
    // End:0x38
    if(newFootZone.bKillZone)
    {
        TakeDamage(10000, self, Location, vect(0.0000000, 0.0000000, 0.0000000), 'KillZoneDamage');        
    }
    else
    {
        super(Pawn).FootZoneChange(newFootZone);
    }
    return;
}

function PickedUp(Actor Other)
{
    // End:0x6F
    if((Koda(TrailingChar[0]).bGatheringItems && Other.Tag == Koda(TrailingChar[0]).GatherItemTag) && MySalmonController != none)
    {
        MySalmonController.CollectedByKenai++;
        MySalmonController.RemoveSalmon();
    }
    return;
}

function StartIceRun(bool bShowPawn)
{
    // End:0x21
    if(IceRunManager == none)
    {
        IceRunManager = ScoreManagerIceRun(FancySpawn(Class'HGame.ScoreManagerIceRun'));
    }
    IceRunManager.BeginChallenge();
    super.StartIceRun(bShowPawn);
    return;
}

function EndIceRun()
{
    IceRunUnlocked = true;
    SaveConfig();
    // End:0x75
    if(IceRunManager != none)
    {
        // End:0x3A
        if(IceRunManager.KenaiFinishedRace == false)
        {
            IceRunManager.KenaiCrossedFinishLine();
        }
        // End:0x75
        if(IceRunManager.AllContestantsFinished() == true)
        {
            UpdateChallengeScores("", 0, IceRunManager.nCurrTime);
            IceRunManager.TriggerIceRunWonLostEvent();
        }
    }
    super.EndIceRun();
    return;
}

exec function FX()
{
    Level.PlayerHeroActor.myHUD.SetSubtitleText("So THAT'S where all the berries went!", 15.0000000);
    return;
}

exec function TestZZ()
{
    local Denahi D;
    local NavigationPoint N;

    // End:0x8F
    foreach AllActors(Class'HGame.Denahi', D)
    {
        // End:0x8E
        if((D.GetStateName() == 'Hunting') || D.GetStateName() == 'AttackingTarget')
        {
            // End:0x8D
            foreach AllActors(Class'Engine.NavigationPoint', N, 'Denahi_EmergencyClimb_06')
            {
                D.SetLocation(N.Location);
                D.StopMoving();
                D.GotoState('None');                
            }            
        }        
    }    
    return;
}

exec function ZZTest()
{
    local Actor A;

    // End:0x59
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x58
        if(A.CutName ~= "Directions_KenaiFinalRunMark")
        {
            cm("FOUND: " $ string(A));
        }        
    }    
    return;
}

function OnEvent(name EventName)
{
    // End:0x1E
    if(EventName == 'PlayIceRunWaterSound')
    {
        __NFUN_264__(IceRunWaterSound[Rand(4)], 1);
    }
    super(Hero).OnEvent(EventName);
    return;
}

function StartSalmonRun(bool bShowPawn)
{
    // End:0x35
    if(SalmonRunManager == none)
    {
        SalmonRunManager = ScoreManagerSalmonRun(FancySpawn(Class'HGame.ScoreManagerSalmonRun'));
        SalmonRunManager.fDuration = 80.0000000;
    }
    SalmonRunManager.StartCountDown();
    StatusItemHealth(GetHealthStatusItem()).bHide = true;
    super.StartSalmonRun(bShowPawn);
    return;
}

function EndSalmonRun()
{
    SalmonRunUnlocked = true;
    SaveConfig();
    // End:0x25
    if(SalmonRunManager != none)
    {
        SalmonRunManager.EndSalmonRun();
    }
    // End:0x3B
    if(Rotation.Pitch != 0)
    {
        ResetPitchRotation();
    }
    super.EndSalmonRun();
    return;
}

exec function TestPath(optional name NewPathTag)
{
    // End:0x2D
    if(NewPathTag == 'None')
    {
        Koda(TrailingChar[0]).PathActorTag = 'AFA3Spongify3';        
    }
    else
    {
        Koda(TrailingChar[0]).PathActorTag = NewPathTag;
    }
    Koda(TrailingChar[0]).GotoState('PathToGoal', 'startPath');
    Koda(TrailingChar[0]).bDebugPath = true;
    KodaCam();
    return;
}

function HandleSitting()
{
    // End:0x58
    if((((!bIsCaptured && !TrailingChar[0].bIsCaptured) && bool(Physics) != bool(3)) && CombatDirector == none) && AnimSequence != 'idle_2')
    {
        GotoState('Sitting');
    }
    return;
}

exec function BZ()
{
    ConsoleCommand("set ini:Engine.Engine.ViewportManager Brightness " $ string(255));
    return;
}

function bool IsStanding()
{
    // End:0x11
    if(AnimSequence == 'idle_2')
    {
        return true;
    }
    return false;
    return;
}

function PlayFidgetAnim()
{
    local int RandChoice;
    local name FidgetAnim;

    RandChoice = Rand(3);
    switch(RandChoice)
    {
        // End:0x23
        case 0:
            FidgetAnim = 'fidget_1';
            // End:0x5E
            break;
        // End:0x35
        case 1:
            FidgetAnim = 'fidget_2';
            // End:0x5E
            break;
        // End:0x48
        case 2:
            FidgetAnim = 'fidget_3';
            // End:0x5E
            break;
        // End:0x5B
        case 3:
            FidgetAnim = 'fidget_4';
            // End:0x5E
            break;
        // End:0xFFFF
        default:
            break;
    }
    __NFUN_259__(FidgetAnim,, 0.1200000);
    FidgetTime = 0.0000000;
    return;
}

function bool EvaluatePathDistance()
{
    local int I;
    local float TotalPathDistance;
    local NavigationPoint LastRouteCache;

    I = 0;
    J0x07:

    // End:0xA3 [Loop If]
    if(I <= 15)
    {
        // End:0x96
        if(RouteCache[I] != none)
        {
            // End:0x5F
            if(LastRouteCache != none)
            {
                TotalPathDistance += VSize(RouteCache[I].Location - LastRouteCache.Location);                
            }
            else
            {
                TotalPathDistance = VSize(RouteCache[I].Location - Location);
            }
            LastRouteCache = RouteCache[I];
            // [Explicit Continue]
            goto J0x99;
        }
        // [Explicit Break]
        goto J0xA3;
        J0x99:

        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0xA3:

    // End:0xB5
    if(TotalPathDistance < byte(256))
    {
        return true;
    }
    return false;
    return;
}

exec function SummonSibling()
{
    local Koda k;
    local int I;
    local Vector X, Y, Z;
    local float XDist;

    // End:0x0D
    if(MyAttachedController != none)
    {
        return;
    }
    GetAxes(Rotation, X, Y, Z);
    XDist = -196.0000000;
    SetTargetLocations();
    // End:0xD8
    foreach AllActors(Class'HGame.Koda', k)
    {
        I = 0;
        J0x4B:

        // End:0xD4 [Loop If]
        if(I <= 25)
        {
            k.SetCollision(true, true, false);
            // End:0xBE
            if(k.SetLocation(Location))
            {
                k.bWaitMode = false;
                k.StopMoving();
                k.SetPhysics(2);
                k.GotoState('PlayerWalking');
                // [Explicit Break]
                goto J0xD4;
                // [Explicit Continue]
                goto J0xCA;
            }
            XDist *= 0.7500000;
            J0xCA:

            I++;
            // [Loop Continue]
            goto J0x4B;
        }
        J0xD4:

        // End:0xD8
        break;        
    }    
    return;
}

function PlayPainSound()
{
    local int Choice;

    Choice = Rand(2);
    switch(Choice)
    {
        // End:0x36
        case 0:
            __NFUN_264__(Sound'HPSounds.Critters.KEN_groan01', 1, 500.0000000, true, 1000.0000000,,,,, 0.1000000);
            // End:0xA2
            break;
        // End:0x5B
        case 1:
            __NFUN_264__(Sound'HPSounds.Critters.KEN_groan02', 1, 500.0000000, true, 1000.0000000,,,,, 0.1000000);
            // End:0xA2
            break;
        // End:0x81
        case 2:
            __NFUN_264__(Sound'HPSounds.Critters.KEN_groan03', 1, 500.0000000, true, 1000.0000000,,,,, 0.1000000);
            // End:0xA2
            break;
        // End:0xFFFF
        default:
            __NFUN_264__(Sound'HPSounds.Critters.KEN_groan02', 1, 500.0000000, true, 1000.0000000,,,,, 0.1000000);
            break;
    }
    return;
}

exec function SendDenahi()
{
    local Denahi D;
    local NavigationPoint N;

    // End:0xC6
    foreach AllActors(Class'HGame.Denahi', D)
    {
        // End:0xC5
        if((D.GetStateName() == 'Hunting') || D.GetStateName() == 'throwing')
        {
            N = Level.NavigationPointList;
            J0x52:

            // End:0xC5 [Loop If]
            if(N != none)
            {
                // End:0xAE
                if(N.Tag == 'SendDenahiHere')
                {
                    D.SetLocation(N.Location);
                    D.StopMoving();
                    D.GotoState('None');
                }
                N = N.nextNavigationPoint;
                // [Loop Continue]
                goto J0x52;
            }
        }        
    }    
    return;
}

exec function TZ()
{
    local Denahi D;
    local NavigationPoint t;

    // End:0xAB
    foreach AllActors(Class'HGame.Denahi', D)
    {
        // End:0xAA
        if(((D.GetStateName() == 'Hunting') || D.GetStateName() == 'AttackingTarget') || D.GetStateName() == 'FallingState')
        {
            // End:0xA9
            foreach AllActors(Class'Engine.NavigationPoint', t)
            {
                // End:0xA8
                if(t.Tag == 'TestFall1')
                {
                    D.SetLocation(t.Location);
                    D.GotoState('None');
                }                
            }            
        }        
    }    
    return;
}

function StopRoarEffect()
{
    SetTimer(0.0000000, false);
    return;
}

function UpdateChallengeScores(string strLevelURL, int nIdx, int nCurrentScore)
{
    // End:0x35
    if(nIdx == 0)
    {
        // End:0x32
        if((nCurrentScore < IceRunBestTime) || IceRunBestTime == 0)
        {
            IceRunBestTime = nCurrentScore;
        }        
    }
    else
    {
        // End:0x5A
        if(nIdx == 1)
        {
            // End:0x5A
            if(nCurrentScore > SalmonRunHighScore)
            {
                SalmonRunHighScore = nCurrentScore;
            }
        }
    }
    SaveConfig();
    return;
}

function GetIceRunChallengeScore(out int nHighScore, out int nMaxScore)
{
    nHighScore = IceRunBestTime;
    nMaxScore = 0;
    return;
}

function GetSalmonRunChallengeScore(out int nHighScore, out int nMaxScore)
{
    nHighScore = SalmonRunHighScore;
    nMaxScore = 0;
    return;
}

function AnimNotifyShakeOff()
{
    __NFUN_278__(Class'HPParticle.WaterSplash');
    return;
}

exec function HB()
{
    // End:0x4A
    if(bool(TrailingChar[0].Physics) != bool(2))
    {
        TrailingChar[0].NextState = TrailingChar[0].GetStateName();
        TrailingChar[0].GotoState('HairBall');
    }
    return;
}

exec function KodaSize()
{
    SetCollisionSize(17.0000000, 24.0000000);
    return;
}

function PlayHurtEmoteSound()
{
    return;
}

function PlayTurboEmoteSound()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearTurboSounds[Rand(2)], Class'Engine.Sound')), 5);
    return;
}

function PlayHurtSound()
{
    // End:0x14
    if(CombatDirector != none)
    {
        PlayGruntSound();        
    }
    else
    {
        BearHurtSound = BearFallHurtSounds[Rand(3)];
        super.PlayHurtSound();
    }
    return;
}

function PlayFallHurtSound()
{
    // End:0x14
    if(CombatDirector != none)
    {
        PlayGruntSound();        
    }
    else
    {
        BearFallHurtSound = BearFallHurtSounds[Rand(3)];
        super.PlayFallHurtSound();
    }
    return;
}

function PlayFallDeadSound()
{
    // End:0x14
    if(CombatDirector != none)
    {
        PlayGruntSound();        
    }
    else
    {
        BearFallDeadSound = BearFallDeadSounds[Rand(3)];
        super.PlayFallDeadSound();
    }
    return;
}

function PlaySpearHurtSound()
{
    PlayGruntSound();
    return;
}

function PlayEasyPullupEmoteSound()
{
    // End:0x14
    if(CombatDirector != none)
    {
        PlayGruntSound();        
    }
    else
    {
        BearEasyPullupSound = BearEasyPullupSounds[Rand(8)];
        super.PlayEasyPullupEmoteSound();
    }
    return;
}

function PlayFallingPullupEmoteSound()
{
    // End:0x14
    if(CombatDirector != none)
    {
        PlayGruntSound();        
    }
    else
    {
        BearHardPullupSound = BearHardPullupSounds[Rand(8)];
        PlayHardPullupEmoteSound();
    }
    return;
}

function PlayHardPullupEmoteSound()
{
    // End:0x14
    if(CombatDirector != none)
    {
        PlayGruntSound();        
    }
    else
    {
        BearHardPullupSound = BearHardPullupSounds[Rand(8)];
        super.PlayHardPullupEmoteSound();
    }
    return;
}

function PlaySpongifyEmoteSound()
{
    // End:0x14
    if(CombatDirector != none)
    {
        PlayGruntSound();        
    }
    else
    {
        BearSpongifySound = BearSpongifySounds[Rand(3)];
        super.PlaySpongifyEmoteSound();
    }
    return;
}

function PlayAmbientEmoteSound()
{
    // End:0x14
    if(CombatDirector != none)
    {
        PlayGruntSound();        
    }
    else
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearAmbientSounds[Rand(3)], Class'Engine.Sound')), 5);
    }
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

state Sitting
{
    function BeginState()
    {
        ActorShadow(Shadow).bOriented = true;
        return;
    }

    function HandleActiveKeyboard()
    {
        // End:0x4A
        if(AnimSequence != 'sitend')
        {
            // End:0x3E
            if(TrailingChar[0].GetStateName() == 'Sitting')
            {
                TrailingChar[0].GotoState('Sitting', 'getup');
            }
            GotoState('Sitting', 'getup');
        }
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


    __NFUN_259__('sitstart',, 0.1200000);
    FinishAnim();
    __NFUN_260__('sitidle',, 0.1200000);
SoundLoop:


    // End:0x94
    if(((FRand() < 0.7500000) && TrailingChar[0].GetStateName() != 'Sitting') && TrailingChar[0].GetStateName() != 'PathToGoal')
    {
        TrailingChar[0].GotoState('Sitting');
    }
    // End:0xA6
    if(FRand() < 0.1200000)
    {
        PlayAmbientEmoteSound();
    }
    Sleep(12.0000000 + byte(Rand(10)));
    goto 'SoundLoop';
    stop;                
}

state PlayerWalking
{
    event OnLedge(Vector ThrowDir)
    {
        // End:0x42
        if(bool(Physics) != bool(2))
        {
            __NFUN_260__('jumploop',, 0.1200000);
            SetPhysics(2);
            Velocity = Normal(LastNewAccel) * byte(96);
            Velocity.Z += byte(96);
        }
        return;
    }

    function AnimEnd()
    {
        // End:0x61
        if(((((AnimSequence == 'fidget_1') || AnimSequence == 'fidget_2') || AnimSequence == 'idle_2') || AnimSequence == 'fidget_3') || AnimSequence == 'fidget_4')
        {
            TweenToWaiting(0.1200000);            
        }
        else
        {
            super.AnimEnd();
        }
        return;
    }

    function PlayerTick(float DeltaTime)
    {
        local float CurrentAccel;

        CurrentAccel = VSize2D(Acceleration);
        // End:0x46
        if(bWet)
        {
            WetTimer += DeltaTime;
            // End:0x46
            if(WetTimer > byte(30))
            {
                WetTimer = 0.0000000;
                bWet = false;
            }
        }
        LastStandTime += DeltaTime;
        // End:0x177
        if((((((!bIsCaptured && bool(Physics) == bool(1)) && CurrentAccel == byte(0)) && AnimSequence != 'fidget_1') && AnimSequence != 'fidget_2') && AnimSequence != 'fidget_3') && AnimSequence != 'idle_2')
        {
            // End:0xDE
            if(bWet)
            {
                FidgetTime += (DeltaTime * 1.5000000);                
            }
            else
            {
                FidgetTime += DeltaTime;
            }
            // End:0x129
            if((LastStandTime > 45.0000000) && FRand() < 0.2100000)
            {
                LastStandTime = 0.0000000;
                __NFUN_259__('idle_2',, 0.1300000);
                PlayAmbientEmoteSound();                
            }
            else
            {
                // End:0x174
                if((FidgetTime > 12.0000000) && FRand() < 0.2200000)
                {
                    // End:0x16E
                    if(bWet)
                    {
                        GotoState('ShakeOff');
                        bWet = false;
                        FidgetTime = 0.0000000;
                        return;                        
                    }
                    else
                    {
                        PlayFidgetAnim();
                    }
                }
            }            
        }
        else
        {
            FidgetTime = 0.0000000;
        }
        super.PlayerTick(DeltaTime);
        return;
    }
    stop;
}

state Pain
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    // End:0x24
    if(AnimSequence == 'roar')
    {
        __NFUN_259__('React2', 0.8500000, 0.1200000);        
    }
    else
    {
        __NFUN_259__('react1', 0.8500000, 0.1200000);
    }
    PlayPainSound();
    FinishAnim();
    TweenToWaiting(0.1200000);
    GotoState('PlayerWalking');
    stop;        
}

state Roaring
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }

    function Timer()
    {
        return;
    }
Begin:

    PlayRoarSound();
    __NFUN_259__('roar', 1.5000000);
    FinishAnim();
    GotoState('PlayerWalking');
    stop;        
}

state Sniffing
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    __NFUN_259__('fidget_1');
    FinishAnim();
    GotoState('PlayerWalking');
    stop;    
}

state ShakeOff
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    // End:0x24
    if(!Region.Zone.bWaterZone)
    {
        __NFUN_259__('ShakeOff');
        FinishAnim();
    }
    GotoState('PlayerWalking');
    stop;                
}

state FrightRoar
{
    function BeginState()
    {
        return;
    }

    function EndState()
    {
        StopRoarEffect();
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }

    function FrightEffect()
    {
        local Class<PowerRing> EffectClass;

        // End:0x13
        if(bFirstFrightRoarEffect)
        {
            __NFUN_264__(Sound'HPSounds.Events.KEN_roar_damage_Sabertooth', 3);
        }
        __NFUN_278__(Class'HGame.PowerRing', self,, Location + vect(0.0000000, 0.0000000, 64.0000000));
        // End:0x58
        if(HasTigerTotem())
        {
            __NFUN_278__(Class'HGame.PowerRingStrong', self,, Location + vect(0.0000000, 0.0000000, 72.0000000));
        }
        bFirstFrightRoarEffect = false;
        return;
    }

    function RadiusDamage()
    {
        local Denahi D;

        // End:0x42
        foreach __NFUN_310__(Class'HGame.Denahi', D, 650.0000000)
        {
            BearsCombatDirector(Director).EventDenahiHit();
            D.HandleSwiped(int(Rotation));
            // End:0x42
            break;            
        }        
        return;
    }

    function Timer()
    {
        FrightEffect();
        return;
    }

    function StopRoarEffect()
    {
        SetTimer(0.0000000, false);
        return;
    }
Begin:

    __NFUN_259__('masterroar',, 0.1200000);
    PlayRoarSound();
    __NFUN_264__(Sound'HPSounds.Events.KEN_roar_damage', 0);
    Sleep(0.1800000);
    // End:0x58
    if((HasTigerTotem()) && !IsLowerDetail())
    {
        bFirstFrightRoarEffect = true;
        SetTimer(0.4300000, true);
        Sleep(0.7500000);        
    }
    else
    {
        SetTimer(0.4300000, false);
        Sleep(1.0000000);
    }
    RadiusDamage();
    FinishAnim();
    GotoState('PlayerWalking');
    stop;        
}

state Swiping
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }

    function SwipeTest()
    {
        local Actor HitActor;
        local Vector HitLocation, HitNormal, Extent;

        Extent.X = CollisionRadius;
        Extent.Y = CollisionRadius;
        Extent.Z = CollisionHeight;
        HitActor = Trace(HitLocation, HitNormal, Location + (int(Rotation) * (CollisionRadius * 3.5000000)), Location, true, Extent);
        // End:0xC3
        if(HitActor.__NFUN_303__('Denahi') && HitActor.GetStateName() == 'Cowering')
        {
            BearsCombatDirector(Director).EventDenahiHit();
            Denahi(HitActor).HandleSwiped(int(Rotation));
        }
        return;
    }
Begin:

    __NFUN_259__('swipe');
    FinishAnim();
    GotoState('PlayerWalking');
    stop;    
}

state SwipingObject
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }

    function bool SafeToBackUp()
    {
        return PointReachable(Location + (int(Rotation) * byte(-32)));
        return;
    }

    function EndState()
    {
        RotationRate.Yaw = default.RotationRate.Yaw;
        CachedGoalActor = none;
        return;
    }
Begin:

    FinishRotation(SwipableObject.Location);
    __NFUN_259__(SwipeObjectAnim);
    FinishAnim();
    GotoState('PlayerWalking');
    stop;                
}

state Fishing
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    __NFUN_259__('fishingswipe');
    FinishAnim();
    GotoState('PlayerWalking');
    stop;    
}

state CombatVictory
{Begin:

    __NFUN_260__('OutOfBreath',, 0.1200000);
    stop;    
}

defaultproperties
{
    IceRunWaterSound(0)=Sound'HPSounds.Events.IRun_slide_water1'
    IceRunWaterSound(1)=Sound'HPSounds.Events.IRun_slide_water2'
    IceRunWaterSound(2)=Sound'HPSounds.Events.IRun_slide_water3'
    IceRunWaterSound(3)=Sound'HPSounds.Events.IRun_slide_water4'
    BearFallHurtSounds(0)="pc_ken_kenaiEmotes_43"
    BearFallHurtSounds(1)="pc_ken_kenaiEmotes_58"
    BearFallHurtSounds(2)="pc_ken_kenaiEmotes_59"
    BearFallDeadSounds(0)="pc_ken_kenaiEmotes_30"
    BearFallDeadSounds(1)="pc_ken_kenaiEmotes_31"
    BearFallDeadSounds(2)="pc_ken_kenaiEmotes_32"
    BearSpearHurtSounds(0)="pc_ken_kenaiEmotes_2"
    BearSpearHurtSounds(1)="pc_ken_kenaiEmotes_34"
    BearSpearHurtSounds(2)="pc_ken_kenaiEmotes_15"
    BearSpearHurtSounds(3)="pc_ken_kenaiEmotes_16"
    BearSpearHurtSounds(4)="pc_ken_kenaiEmotes_18"
    BearEasyPullupSounds(0)="pc_ken_kenaiEmotes_3"
    BearEasyPullupSounds(1)="pc_ken_kenaiEmotes_4"
    BearEasyPullupSounds(2)="pc_ken_kenaiEmotes_5"
    BearEasyPullupSounds(3)="pc_ken_kenaiEmotes_9"
    BearEasyPullupSounds(4)="pc_ken_kenaiEmotes_10"
    BearEasyPullupSounds(5)="pc_ken_kenaiEmotes_8"
    BearEasyPullupSounds(6)="pc_ken_kenaiEmotes_41"
    BearEasyPullupSounds(7)="pc_ken_kenaiEmotes_42"
    BearHardPullupSounds(0)="pc_ken_kenaiEmotes_1"
    BearHardPullupSounds(1)="pc_ken_kenaiEmotes_6"
    BearHardPullupSounds(2)="pc_ken_kenaiEmotes_26"
    BearHardPullupSounds(3)="pc_ken_kenaiEmotes_27"
    BearHardPullupSounds(4)="pc_ken_kenaiEmotes_28"
    BearHardPullupSounds(5)="pc_ken_kenaiEmotes_37"
    BearHardPullupSounds(6)="pc_ken_kenaiEmotes_39"
    BearHardPullupSounds(7)="pc_ken_kenaiEmotes_40"
    BearSpongifySounds(0)="pc_ken_kenaiEmotes_51"
    BearSpongifySounds(1)="pc_ken_kenaiEmotes_52"
    BearSpongifySounds(2)="pc_ken_kenaiEmotes_53"
    BearAmbientSounds(0)="pc_ken_kenaiEmotes_44"
    BearAmbientSounds(1)="pc_ken_kenaiEmotes_48"
    BearAmbientSounds(2)="pc_ken_kenaiEmotes_49"
    BearTurboSounds(0)="pc_ken_KenaiEmotes_17"
    BearTurboSounds(1)="pc_ken_KenaiEmotes_30"
    iChooseEagleSounds=3
    iNumEagleSounds=3
    BearEagleSounds(0)="pc_ken_kenaiEmotes_21"
    BearEagleSounds(1)="pc_ken_kenaiEmotes_14"
    BearEagleSounds(2)="pc_ken_kenaiEmotes_19"
    iChooseIceSlideSounds=8
    iNumIceSlideSounds=8
    BearIceSlideSounds(0)="pc_ken_kenaiEmotes_17"
    BearIceSlideSounds(1)="pc_ken_kenaiEmotes_21"
    BearIceSlideSounds(2)="pc_ken_kenaiEmotes_50"
    BearIceSlideSounds(3)="pc_ken_kenaiEmotes_11"
    BearIceSlideSounds(4)="pc_ken_kenaiEmotes_12"
    BearIceSlideSounds(5)="pc_ken_kenaiEmotes_13"
    BearIceSlideSounds(6)="pc_ken_kenaiEmotes_14"
    BearIceSlideSounds(7)="pc_ken_kenaiEmotes_19"
    RoarSound(0)=Sound'HPSounds.Events.KEN_roar01'
    RoarSound(1)=Sound'HPSounds.Events.KEN_roar02'
    RoarSound(2)=Sound'HPSounds.Events.KEN_roar03'
    RoarSound(3)=Sound'HPSounds.Events.KEN_roar04'
    RoarSound(4)=Sound'HPSounds.Events.KEN_roar05'
    RoarSound(5)=Sound'HPSounds.Events.KEN_roar06'
    TotalGruntSounds=9
    GruntSound(0)=Sound'HPSounds.Critters.KEN_grunt01'
    GruntSound(1)=Sound'HPSounds.Critters.KEN_grunt02'
    GruntSound(2)=Sound'HPSounds.Critters.KEN_grunt03'
    GruntSound(3)=Sound'HPSounds.Critters.KEN_grunt04'
    GruntSound(4)=Sound'HPSounds.Critters.KEN_grunt05'
    GruntSound(5)=Sound'HPSounds.Critters.KEN_grunt06'
    GruntSound(6)=Sound'HPSounds.Critters.KEN_grunt07'
    GruntSound(7)=Sound'HPSounds.Critters.KEN_grunt08'
    GruntSound(8)=Sound'HPSounds.Critters.KEN_grunt09'
    TrailingCharsToMake=Class'HGame.Koda'
    SiblingOffset(1)=(X=-70.0000000,Y=-50.0000000,Z=-40.0000000)
    ShadowClass=Class'HGame.KenaiShadow'
    MaxIdleTime=20.0000000
    HeroAnims(0)=()
    HeroAnims(1)=()
    HeroAnims(2)=()
    HeroAnims(3)=()
    HeroAnims(4)=()
    HeroAnims(5)=()
    AnimTurnLeft="turnleft"
    AnimTurnRight="turnright"
    TurnAnimRate=1.5000000
    GroundSpeed=270.0000000
    GroundRunSpeed=270.0000000
    bExtraLedgeCheck=true
    ExtraLedgeExtent=(X=11.0000000,Y=11.0000000,Z=11.0000000)
    ExtraLedgeZCheck=150.0000000
    CollisionRadius=34.0000000
    CollisionHeight=34.0000000
}