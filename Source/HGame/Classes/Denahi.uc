class Denahi extends HChar
    config;

var bool bClimbingUp;
var StarCrown MyStarCrown;
var bool bBracing;
var bool bDead;
var name CurrentLabel;
var NavigationPoint CurrentBestNode;
var Vector SwipeDir;
var bool bAbortSideStep;
var bool bLeft;
var SpongifyPad HitSpongifyPad;
var Actor DenahiSpecialGoal;
var BearsCombatDirector CombatDirector;
var float FallTime;
var int Difficulty;
var int ReClimbAttempts;
var NavigationPoint ClimbNodeOne;
var NavigationPoint ClimbNodeTwo;
var NavigationPoint ClimbNodeThree;
var name ClimbNodeOneDest;
var name ClimbNodeTwoDest;
var name ClimbNodeThreeDest;
var string HitWithDirectionalRoarEmotes[6];
var string HitWithSuperRoarEmotes[6];
var string ClimbUpSmallObstacleEmotes[4];
var string ClimbUpLargeObstacleEmotes[4];
var string JumpingFromHeightEmotes[4];
var string ThrowingSpearEmotes[7];
var float ReClimbTime;

function SetHealth(int iHealth)
{
    local StatusItem siHealth;

    siHealth = GetHealthStatusItem();
    // End:0x2E
    if(siHealth != none)
    {
        siHealth.SetCount(iHealth);        
    }
    else
    {
        LogInternal("Error getting health status item");
    }
    return;
}

function int GetHealthCount()
{
    local StatusItem siHealth;

    siHealth = GetHealthStatusItem();
    // End:0x29
    if(siHealth != none)
    {
        return siHealth.nCount;        
    }
    else
    {
        LogInternal("Error getting health status item");
        return 0;
    }
    return;
}

function AddHealth(int iHealth)
{
    local StatusItem siHealth;

    siHealth = GetHealthStatusItem();
    // End:0x2E
    if(siHealth != none)
    {
        siHealth.IncrementCount(iHealth);        
    }
    else
    {
        LogInternal("Error getting health status item");
    }
    return;
}

function StatusItem GetHealthStatusItem()
{
    local StatusItem I;

    // End:0x2C
    foreach AllActors(Class'HGame.StatusItem', I)
    {
        // End:0x2B
        if(I.__NFUN_303__('StatusItemDenahiHealth'))
        {            
            return I;
        }        
    }    
    return;
}

function bool EnemyInRange(float Odds)
{
    local float DistFromEnemy;

    // End:0x0E
    if(FRand() > Odds)
    {
        return false;
    }
    DistFromEnemy = DistanceFromEnemy();
    // End:0x4E
    if(((DistFromEnemy < byte(1301)) && DistFromEnemy > byte(300)) && LineOfSightTo(Enemy))
    {
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function BearHero GetPlayer()
{
    local Kenai B;

    // End:0x18
    foreach AllActors(Class'HGame.Kenai', B)
    {        
        return B;        
    }    
    return;
}

function BaseCam GetEnemyCamera()
{
    local BaseCam A;

    // End:0x18
    foreach AllActors(Class'HGame.BaseCam', A)
    {        
        return A;        
    }    
    return;
}

function ReactToRoar()
{
    PlayHitWithDirectionalRoarEmote();
    StopMoving();
    __NFUN_260__('Idle', 0.1200000);
    GotoState('Cowering');
    SetTimer(4.0000000, false);
    return;
}

event Mount(Vector Delta)
{
    Destination = Location + Delta;
    MountBase = Base;
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    GotoState('Mounting');
    return;
}

function bool PickRetreatDestination()
{
    // End:0x54
    if(PointReachable(Location + (byte(64) * Normal(Location - Enemy.Location))))
    {
        Destination = Location + (byte(64) * Normal(Location - Enemy.Location));
        return true;
    }
    return false;
    return;
}

function Vector PickAdvanceDestination()
{
    local Vector X, Y, Z;

    GetAxes(Rotation, X, Y, Z);
    // End:0x59
    if(PointReachable(Location + (X * byte(64))))
    {
        Destination = Location + (X * byte(64));
        return Location + (X * byte(64));        
    }
    else
    {
        return Location;
    }
    return;
}

function Vector PickOffsetDestination()
{
    local Vector X, Y, Z;

    GetAxes(Rotation, X, Y, Z);
    // End:0x5E
    if((FRand() < 0.5000000) && PointReachable(Location + (Y * byte(-64))))
    {
        bLeft = true;
        return Location + (Y * byte(-64));        
    }
    else
    {
        // End:0x92
        if(PointReachable(Location + (Y * byte(64))))
        {
            bLeft = false;
            return Location + (Y * byte(64));            
        }
        else
        {
            bAbortSideStep = true;
            return Location;
        }
    }
    return;
}

function NavigationPoint GetRandomNavPoint()
{
    local NavigationPoint p, TestPoint;
    local int I, J;
    local NavigationPoint ChosenArray[200];
    local Vector HitLocation, HitNormal;
    local Actor HitActor;

    // End:0xA4
    foreach AllActors(Class'Engine.NavigationPoint', p)
    {
        // End:0x86
        if((VSize(p.Location - Enemy.Location) < byte(256)) && Abs(p.Location.Z - Enemy.Location.Z) < byte(50))
        {
            p.ExtraCost = 10000000;
            // End:0xA3
            continue;
        }
        p.ExtraCost = p.default.ExtraCost;        
    }    
    p = Level.NavigationPointList;
    J0xB9:

    // End:0x1BC [Loop If]
    if(p != none)
    {
        // End:0x1A5
        if(FindBestPathToward(p))
        {
            HitActor = Trace(HitLocation, HitNormal, p.Location + vect(0.0000000, 0.0000000, -128.0000000), p.Location, true);
            // End:0x1A5
            if(((VSize(p.Location - Location) > byte(550)) && !HitActor.__NFUN_303__('SpongifyPad')) && !p.__NFUN_303__('JumpNode') || !JumpNode(p).bJumpNode)
            {
                ChosenArray[I] = p;
                I++;
                // End:0x1A5
                if(I > 199)
                {
                    // [Explicit Break]
                    goto J0x1BC;
                }
            }
        }
        p = p.nextNavigationPoint;
        // [Loop Continue]
        goto J0xB9;
    }
    J0x1BC:

    HitActor = none;
    TestPoint = ChosenArray[Rand(I)];
    HitActor = Trace(HitLocation, HitNormal, TestPoint.Location + vect(0.0000000, 0.0000000, -64.0000000), TestPoint.Location, true);
    // End:0x22B
    if(HitActor.__NFUN_303__('SpongifyPad'))
    {
        return none;
    }
    // End:0x25F
    if(FindBestPathToward(TestPoint))
    {
        I = 0;
        J0x240:

        // End:0x256 [Loop If]
        if(I <= 15)
        {
            I++;
            // [Loop Continue]
            goto J0x240;
        }
        return TestPoint;        
    }
    else
    {
        return none;
    }
    return;
}

function AnimNotifyJump()
{
    JumpVelocity();
    return;
}

function JumpVelocity()
{
    local float CurrentJumpTime;

    SetPhysics(2);
    // End:0x1C
    if(bHidden)
    {
        CurrentJumpTime = 4.0000000;        
    }
    else
    {
        CurrentJumpTime = 1.0000000;
    }
    Velocity = ComputeTrajectoryByTime(Location, DenahiSpecialGoal.Location, CurrentJumpTime);
    NextState = GetStateName();
    MoveTarget = none;
    GotoState('FallingState', 'Waiting');
    return;
}

function BigJump(Actor JumpDest)
{
    StopMoving();
    DenahiSpecialGoal = JumpDest;
    // End:0x2A
    if(GetStateName() == 'Hunting')
    {
        GotoState('Hunting', 'BigJump');
    }
    return;
}

event Falling()
{
    // End:0x41
    if((((GetHealthCount()) > 0) && GetStateName() != 'FallingState') && GetStateName() != 'MountFinish')
    {
        NextState = GetStateName();
        __NFUN_260__('jumploop',, 0.2200000);
    }
    return;
}

function bool SpongifyPadBelow(optional float ZDist)
{
    local Vector DistanceToCheck;
    local Actor HitActor;
    local Vector HitLocation, HitNormal;

    // End:0x19
    if(ZDist > byte(0))
    {
        DistanceToCheck *= byte(-1);
    }
    // End:0x30
    if(ZDist == byte(0))
    {
        ZDist = -512.0000000;
    }
    DistanceToCheck = Location + (vect(0.0000000, 0.0000000, 1.0000000) * ZDist);
    HitActor = Trace(HitLocation, HitNormal, DistanceToCheck, Location, true);
    // End:0x85
    if(HitActor.__NFUN_303__('BearSpongifyPad'))
    {
        return true;
    }
    return false;
    return;
}

function TweenToWaiting(float TweenTime)
{
    __NFUN_260__('Idle',, TweenTime);
    return;
}

function TweenToWalking(float TweenTime)
{
    __NFUN_260__('advance',, TweenTime);
    return;
}

function TweenToRunning(float TweenTime)
{
    __NFUN_260__('run', 1.2000000, TweenTime);
    return;
}

function ZoneChange(ZoneInfo NewZone)
{
    local BearsCombatDirector MyDirector;

    // End:0x33
    if(NewZone.bKillZone)
    {
        // End:0x32
        foreach AllActors(Class'HGame.BearsCombatDirector', MyDirector)
        {
            MyDirector.EventDenahiKilled();            
        }        
    }
    return;
}

function DrawDebugInfo(Canvas Canvas)
{
    super(Actor).DrawDebugInfo(Canvas);
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6200000);
    Canvas.__NFUN_465__("Label......." $ string(CurrentLabel));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6400000);
    Canvas.__NFUN_465__("MoveTarget.." $ string(CurrentBestNode));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6600000);
    Canvas.__NFUN_465__("PathActor..." $ string(PathToActor));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6800000);
    Canvas.__NFUN_465__(("Enemy Dist.." $ string(DistanceFromEnemy())) $ " Units");
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.7000000);
    Canvas.__NFUN_465__("Enemy Range." $ string(EnemyInRange(1.0000000)));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.7200000);
    Canvas.__NFUN_465__("Sequence...." $ string(AnimSequence));
    return;
}

function HandleSwiped(Vector SwipeDirection)
{
    local Vector X, Y, Z;
    local Rotator TempRot;

    Enemy = GetPlayer();
    SwipeDir = SwipeDirection;
    SwipeDir.Z = 0.0000000;
    TempRot = Rotator(Enemy.Location - Location);
    TempRot.Pitch = 0;
    SetRotation(TempRot);
    DesiredRotation = Rotator(Enemy.Location - Location);
    DesiredRotation.Pitch = 0;
    // End:0x8C
    if(GetStateName() != 'Swiped')
    {
    }
    NextState = GetStateName();
    PlayHitWithSuperRoarEmote();
    GotoState('Swiped');
    return;
}

function MoveToBoneLocation()
{
    local Actor HitActor;
    local Vector HitLocation, HitNormal, BoneLocation;

    BoneLocation = __NFUN_257__('Body_Root');
    HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -128.0000000), Location, true);
    BoneLocation.Z = HitLocation.Z;
    SetLocation(BoneLocation);
    return;
}

function CreateStarCrown()
{
    local Vector BoneLocation;

    BoneLocation = __NFUN_257__('Body_Head');
    MyStarCrown = __NFUN_278__(Class'HGame.StarCrown', self);
    MyStarCrown.SetPhysics(0);
    MyStarCrown.SetLocation(BoneLocation + vect(0.0000000, 0.0000000, 24.0000000));
    return;
}

function StoppedMoving()
{
    Acceleration *= byte(0);
    MoveTimer = -1.0000000;
    Velocity *= byte(0);
    StopMoving();
    return;
}

function float DistanceFromEnemy()
{
    return VSize(Enemy.Location - Location);
    return;
}

function bool EvaluateRouteCache()
{
    local int I;
    local Actor HitActor;
    local Vector HitLocation, HitNormal, Extent;

    Extent.X = Enemy.CollisionRadius;
    Extent.Y = Enemy.CollisionRadius;
    Extent.Z = Enemy.CollisionHeight;
    // End:0x71
    if((DistanceFromEnemy()) > VSize(RouteCache[0].Location - Location))
    {
        return false;
    }
    I = 0;
    J0x78:

    // End:0xFC [Loop If]
    if(I <= 15)
    {
        // End:0xF2
        if(RouteCache[I + 1] != none)
        {
            HitActor = Trace(HitLocation, HitNormal, RouteCache[I + 1].Location, RouteCache[I].Location, true, Extent);
            // End:0xF2
            if(HitActor.__NFUN_303__('Kenai'))
            {
                return false;
            }
        }
        I++;
        // [Loop Continue]
        goto J0x78;
    }
    return true;
    return;
}

simulated function PlayFootStep()
{
    local Sound NewStepSound;
    local Texture HitTexture;
    local bool bMakeNoise;
    local float Volume;
    local int SurfType, Flags;
    local float NewHeight;

    Volume = 1000.0000000;
    // End:0x41
    if(FootRegion.Zone.bWaterZone)
    {
        __NFUN_264__(WaterStep, 3, 1.0000000, false, Volume, 1.0000000);
        return;        
    }
    else
    {
        // End:0x65
        if(bool(Fatness) > 200)
        {
            ShakeView(0.2200000, 50.0000000, 50.0000000);
            return;
        }
    }
    HitTexture = __NFUN_285__(Location + vect(0.0000000, 0.0000000, -128.0000000), Location, Flags);
    bMakeNoise = true;
    // End:0xB7
    if(HitTexture != none)
    {
        SurfType = bool(HitTexture.FootstepSound);        
    }
    else
    {
        // End:0xDF
        if((DefaultFootstepSoundType > -1) && DefaultFootstepSoundType < 13)
        {
            SurfType = DefaultFootstepSoundType;
        }
    }
    // End:0x122
    if(SurfType == 5)
    {
        NewHeight = CollisionHeight * 0.5000000;
        __NFUN_278__(Class'HPParticle.WaterSplashSmall',,, Location + (vect(0.0000000, 0.0000000, 1.0000000) * NewHeight));
    }
    NewStepSound = FootstepSounds[SurfType].Variants[Rand(FootstepSounds[SurfType].TotalVariations)];
    // End:0x190
    if(NewStepSound != none)
    {
        __NFUN_264__(NewStepSound, 3, (GetFootStepVol()) * __NFUN_1033__(0.7000000, 1.0000000), false, 2000.0000000, __NFUN_1033__(0.7000000, 1.3000000), false,,, 0.1000000);
    }
    return;
}

function float GetFootStepVol()
{
    return 1.0000000;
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
    // End:0x5B
    if(sActualCommand ~= "Capture")
    {
        // End:0x58
        if(IsInState('stateIdle') || IsInState('Dead'))
        {
            bCapturedFromStateIdle = true;
            bHidden = false;
            GotoState('stateCutCapture');
        }        
    }
    else
    {
        // End:0x85
        if(sActualCommand ~= "CutJump")
        {
            return CutCommand_CutJump(Command, cue, bFastFlag);
        }
    }
    return super.CutCommand(Command, cue, bFastFlag);
    return;
}

function bool CutCommand_CutJump(string Command, optional string cue, optional bool bFastFlag)
{
    sCutNotifyCue = cue;
    // End:0x20
    if(!bFastFlag)
    {
        GotoState('CutJump');        
    }
    else
    {
        GotoState('CutJump', 'WaitForLand');
    }
    return true;
    return;
}

function PlayHitWithDirectionalRoarEmote()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ HitWithDirectionalRoarEmotes[Rand(6)], Class'Engine.Sound')), 5);
    return;
}

function PlayHitWithSuperRoarEmote()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ HitWithSuperRoarEmotes[Rand(6)], Class'Engine.Sound')), 5);
    return;
}

function PlayThrowingSpearEmote()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ ThrowingSpearEmotes[Rand(7)], Class'Engine.Sound')), 5);
    return;
}

function PlayEasyPullupEmoteSound()
{
    PlayClimbUpSmallObstacleEmote();
    return;
}

function PlayClimbUpSmallObstacleEmote()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ ClimbUpSmallObstacleEmotes[Rand(4)], Class'Engine.Sound')), 5);
    return;
}

function PlayHardPullupEmoteSound()
{
    PlayClimbUpLargeObstacleEmote();
    return;
}

function PlayClimbUpLargeObstacleEmote()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ ClimbUpLargeObstacleEmotes[Rand(4)], Class'Engine.Sound')), 5);
    return;
}

function PlayJumpingFromHeightEmote()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ JumpingFromHeightEmotes[Rand(4)], Class'Engine.Sound')), 5);
    return;
}

state stateIdle
{
    function SeePlayer(Actor Other)
    {
        // End:0x14
        if(Other.__NFUN_303__('Kenai'))
        {
        }
        return;
    }
    stop;
}

state FallingState
{
    ignores WarnTarget;

    function BeginState()
    {
        CurrentLabel = 'None';
        bPendingBigJump = false;
        SetPhysics(2);
        return;
    }

    function Tick(float DeltaTime)
    {
        local NavigationPoint N;
        local Vector HitNormal, HitLocation;
        local Actor HitActor;
        local BearsCombatDirector MyDirector;

        // End:0x133
        if(Velocity.Z < byte(0))
        {
            FallTime += DeltaTime;
            // End:0xCC
            if(FallTime > 2.0000000)
            {
                // End:0x6B
                if(!MyDirector.bFinalBattle || ReClimbAttempts > 3)
                {
                    FallTime = 0.0000000;
                    MyDirector.EventDenahiKilled();                    
                }
                else
                {
                    // End:0xCB
                    foreach AllActors(Class'Engine.NavigationPoint', N)
                    {
                        // End:0xCA
                        if(N.Tag == 'Denahi_EmergencyClimb_01')
                        {
                            bHidden = true;
                            ReClimbAttempts++;
                            SetLocation(N.Location);
                            SetPhysics(1);
                            PathActorTag = 'Denahi_EmergencyClimb_2';
                            GotoState('PathToGoal');
                        }                        
                    }                    
                }
            }
            HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -226.0000000), Location, true);
            // End:0x133
            if((HitActor != none) && !HitActor.__NFUN_303__('SpongifyPad'))
            {
                // End:0x133
                if(AnimSequence != 'jumpend')
                {
                    __NFUN_259__('jumpend');
                }
            }
        }
        super(HChar).Tick(DeltaTime);
        return;
    }

    function FakeSpongify()
    {
        local SpongifyPad S, LastS;
        local BearSpongifyPad CheckPad;
        local Actor HitActor;
        local Vector HitLocation, HitNormal;

        HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -128.0000000), Location, true);
        // End:0x51
        if(HitActor.__NFUN_303__('BearSpongifyPad'))
        {
            HitSpongifyPad = SpongifyPad(HitActor);
        }
        // End:0x7A
        if(HitSpongifyPad != none)
        {
            __NFUN_260__('jumploop');
            HitSpongifyPad.OnBounce(self);
            PlayInAir();
        }
        return;
    }

    event Landed(Vector HitNormal)
    {
        FallTime = 0.0000000;
        StopMoving();
        AirControl = default.AirControl;
        super(HChar).Landed(HitNormal);
        PlayJumpingFromHeightEmote();
        __NFUN_264__(Sound'HPSounds.Events.land_from_jump', 0);
        return;
    }
Waiting:

    CurrentLabel = 'Waiting';
    WaitForLanding();
    StopMoving();
    // End:0x2C
    if(SpongifyPadBelow())
    {
        FakeSpongify();
        WaitForLanding();
        StopMoving();
    }
    // End:0x3E
    if(AnimSequence == 'jumpend')
    {
        FinishAnim();
    }
    TweenToWaiting(0.1200000);
    // End:0x62
    if(NextState != 'None')
    {
        GotoState(NextState);        
    }
    else
    {
        StopMoving();
        GotoState('Walking');
    }
    stop;                
}

state AttackingTarget
{
    function BeginState()
    {
        bHidden = false;
        Enemy = GetPlayer();
        PathActorTag = Enemy.Tag;
        StopMoving();
        return;
    }

    function TossSpear()
    {
        local DenahiSpear MySpear;
        local Rotator AdjustedAim;
        local Vector X, Y, Z, SpearStart;

        PlaySpearTossSound();
        // End:0x16
        if(Rand(4) == 0)
        {
            PlayThrowingSpearEmote();
        }
        GetAxes(Rotation, X, Y, Z);
        SpearStart = (Location + (Y * byte(24))) + (X * byte(-16));
        SpearStart += vect(0.0000000, 0.0000000, 32.0000000);
        AdjustedAim = AdjustToss(550.0000000, SpearStart, 0, true, false);
        DesiredRotation = AdjustedAim;
        DesiredRotation.Pitch = 0;
        MySpear = __NFUN_278__(Class'HGame.DenahiSpear', self,, SpearStart, AdjustedAim);
        MySpear.SetPhysics(2);
        MySpear.Velocity = int(MySpear.Rotation) * byte(550);
        MySpear.Velocity.Z += byte(250);
        return;
    }

    function PlaySpearTossSound()
    {
        local int I;
        local Sound ThrowSound;

        I = Rand(3);
        switch(I)
        {
            // End:0x23
            case 0:
                ThrowSound = Sound'HPSounds.Events.Comb_spear_throw1';
                // End:0x5E
                break;
            // End:0x35
            case 1:
                ThrowSound = Sound'HPSounds.Events.Comb_spear_throw2';
                // End:0x5E
                break;
            // End:0x48
            case 2:
                ThrowSound = Sound'HPSounds.Events.Comb_spear_throw3';
                // End:0x5E
                break;
            // End:0x5B
            case 3:
                ThrowSound = Sound'HPSounds.Events.Comb_spear_throw4';
                // End:0x5E
                break;
            // End:0xFFFF
            default:
                break;
        }
        __NFUN_264__(ThrowSound, 0, 2000.0000000,, 1800.0000000);
        return;
    }

    function Rotator AdjustToss(float ProjSpeed, Vector projStart, int AimError, bool leadTarget, bool WarnTarget)
    {
        local Rotator FireRotation;
        local Vector FireSpot;
        local Actor HitActor;
        local Vector HitLocation, HitNormal, FireDir;
        local float TargetDist, TossSpeed, TossTime;
        local int realYaw;
        local float Skill, Accuracy;

        Skill = 0.1000000;
        // End:0x39
        if(ProjSpeed == byte(0))
        {
            return AdjustAim(ProjSpeed, projStart, AimError, leadTarget, WarnTarget);
        }
        // End:0x6C
        if((Difficulty == 0) && FRand() < 0.5000000)
        {
            AimError = 1500;
            Target = GetEnemyCamera();            
        }
        else
        {
            AimError = bool(__NFUN_1033__(250.0000000, 300.0000000));
            switch(Difficulty)
            {
                // End:0xA2
                case 0:
                    AimError = bool(__NFUN_1033__(100.0000000, 200.0000000));
                    // End:0xDC
                    break;
                // End:0xBD
                case 1:
                    AimError = bool(__NFUN_1033__(50.0000000, 80.0000000));
                    // End:0xDC
                    break;
                // End:0xD9
                case 2:
                    AimError = bool(__NFUN_1033__(10.0000000, 25.0000000));
                    // End:0xDC
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            Target = Enemy;
        }
        FireSpot = Target.Location + vect(0.0000000, 0.0000000, 16.0000000);
        TargetDist = VSize(Target.Location - projStart);
        // End:0x1EF
        if(!Target.bIsPawn)
        {
            // End:0x1D6
            if((Region.Zone.ZoneGravity.Z != Region.Zone.default.ZoneGravity.Z) || TargetDist > ProjSpeed)
            {
                TossTime = TargetDist / ProjSpeed;
                FireSpot.Z -= (((((0.2500000 * Region.Zone.ZoneGravity.Z) * TossTime) + byte(200)) * TossTime) + byte(24));
            }
            ViewRotation = Rotator(FireSpot - projStart);
            return ViewRotation;
        }
        AimError = bool(byte(AimError) * (byte(11) - (byte(10) * (((Target.Location - Location) / TargetDist) Dot Normal((Target.Location + (1.2000000 * Target.Velocity)) - (projStart + Velocity))))));
        AimError = bool(byte(AimError) * (1.5000000 - (0.3500000 * (Skill + FRand()))));
        // End:0x2AF
        if(!leadTarget || Accuracy < byte(0))
        {
            AimError -= bool(byte(AimError) * Accuracy);
        }
        // End:0x328
        if(leadTarget)
        {
            FireSpot += (FMin(1.0000000, 0.7000000 + (0.6000000 * FRand())) * ((Target.Velocity * TargetDist) / ProjSpeed));
            // End:0x328
            if(!FastTrace(FireSpot, projStart))
            {
                FireSpot = 0.5000000 * (FireSpot + Target.Location);
            }
        }
        FireSpot.Z = Target.Location.Z;
        // End:0x3CE
        if((Target == Enemy) && !FastTrace(FireSpot, projStart))
        {
            FireSpot = LastSeenPos;
            HitActor = Trace(HitLocation, HitNormal, FireSpot, projStart, false);
            // End:0x3CE
            if(HitActor != none)
            {
                bFire = 0;
                bAltFire = 0;
                FireSpot += ((byte(2) * Target.CollisionHeight) * HitNormal);
            }
        }
        TossSpeed = ProjSpeed + (0.4000000 * VSize(Velocity));
        // End:0x495
        if((Region.Zone.ZoneGravity.Z != Region.Zone.default.ZoneGravity.Z) || (TargetDist > TossSpeed) || TargetDist < TossSpeed)
        {
            TossTime = TargetDist / TossSpeed;
            FireSpot.Z -= (((((0.2500000 * Region.Zone.ZoneGravity.Z) * TossTime) + byte(200)) * TossTime) + byte(60));
        }
        // End:0x4C2
        if(Target.__NFUN_303__('BaseCam'))
        {
            FireSpot.Z -= __NFUN_1033__(128.0000000, 156.0000000);
        }
        FireRotation = Rotator(FireSpot - projStart);
        realYaw = FireRotation.Yaw;
        AimError = Rand(2 * AimError) - AimError;
        FireRotation.Yaw = (FireRotation.Yaw + AimError) & 65535;
        // End:0x610
        if((Abs(byte(FireRotation.Yaw - (Rotation.Yaw & 65535))) > byte(8192)) && Abs(byte(FireRotation.Yaw - (Rotation.Yaw & 65535))) < byte(57343))
        {
            // End:0x5F4
            if((FireRotation.Yaw > (Rotation.Yaw + 32768)) || (FireRotation.Yaw < Rotation.Yaw) && FireRotation.Yaw > (Rotation.Yaw - 32768))
            {
                FireRotation.Yaw = Rotation.Yaw - 8192;                
            }
            else
            {
                FireRotation.Yaw = Rotation.Yaw + 8192;
            }
        }
        FireDir = int(FireRotation);
        HitActor = Trace(HitLocation, HitNormal, projStart + (FMin(VSize(FireSpot - projStart), 400.0000000) * FireDir), projStart, false);
        // End:0x793
        if((HitActor != none) && HitNormal.Z < 0.7000000)
        {
            FireRotation.Yaw = (realYaw - AimError) & 65535;
            // End:0x787
            if((Abs(byte(FireRotation.Yaw - (Rotation.Yaw & 65535))) > byte(8192)) && Abs(byte(FireRotation.Yaw - (Rotation.Yaw & 65535))) < byte(57343))
            {
                // End:0x76B
                if((FireRotation.Yaw > (Rotation.Yaw + 32768)) || (FireRotation.Yaw < Rotation.Yaw) && FireRotation.Yaw > (Rotation.Yaw - 32768))
                {
                    FireRotation.Yaw = Rotation.Yaw - 8192;                    
                }
                else
                {
                    FireRotation.Yaw = Rotation.Yaw + 8192;
                }
            }
            FireDir = int(FireRotation);
        }
        // End:0x7CD
        if(WarnTarget && Pawn(Target) != none)
        {
            Pawn(Target).WarnTarget(self, ProjSpeed, FireDir);
        }
        return FireRotation;
        return;
    }

    function Tick(float DeltaTime)
    {
        super(HChar).Tick(DeltaTime);
        return;
    }

    function EndState()
    {
        bAbortSideStep = false;
        return;
    }
Retreat:

    CurrentLabel = 'Retreat';
    // End:0x4C
    if(PickRetreatDestination())
    {
        TweenToRunning(0.1200000);
        MoveTo(Destination);
        // End:0x3E
        if((DistanceFromEnemy()) < byte(512))
        {
            goto 'Retreat';
        }
        TweenToWaiting(0.1200000);        
    }
    else
    {
        GotoState('Hunting', 'RandomPath');
    }
    J0x58:

    CurrentLabel = 'advance';
    Destination = PickAdvanceDestination();
    // End:0xA4
    if(Destination != Location)
    {
        __NFUN_259__('advance',, 0.2200000);
        MoveTo(Destination, 0.1500000);
        TweenToWaiting(0.1200000);
    }
    Sleep(0.1000000);
    goto 'Begin';
SideStep:


    CurrentLabel = 'SideStep';
    Destination = PickOffsetDestination();
    // End:0xF4
    if((Destination == Location) || bAbortSideStep)
    {
        Sleep(0.0000000);
        goto 'Begin';        
    }
    else
    {
        // End:0x10E
        if(bLeft)
        {
            __NFUN_259__('stepLeft',, 0.2200000);            
        }
        else
        {
            __NFUN_259__('stepRight',, 0.2200000);
        }
        DesiredRotation = Rotation;
        RotationRate.Yaw = 0;
        __NFUN_504__(Destination, Location + (int(Rotation) * byte(32)), 0.1500000);
        RotationRate = default.RotationRate;
        StopMoving();
        __NFUN_260__('Idle',, 0.2200000);
    }
    Sleep(0.1000000);
    goto 'Begin';
Bracing:


    bBracing = true;
    StopMoving();
    CurrentLabel = 'Bracing';
    __NFUN_510__(Enemy);
    CurrentLabel = 'Bracing 1';
    __NFUN_259__('bracestart',, 0.2000000);
    CurrentLabel = 'Bracing 2';
    FinishAnim();
    CurrentLabel = 'Bracing 3';
braceloop:


    CurrentLabel = 'BraceLoop 1';
    __NFUN_260__('braceloop',, 0.1200000);
    CurrentLabel = 'BraceLoop 2';
    J0x1F6:

    // End:0x228 [Loop If]
    if((DistanceFromEnemy()) < byte(200))
    {
        CurrentLabel = 'BraceLoop 3';
        __NFUN_510__(Enemy);
        Sleep(0.0000000);
        goto 'braceloop';
        // [Loop Continue]
        goto J0x1F6;
    }
    CurrentLabel = 'BraceLoop 4';
    __NFUN_259__('braceend');
    CurrentLabel = 'BraceLoop 5';
    FinishAnim();
    CurrentLabel = 'BraceLoop 6';
    bBracing = false;
    GotoState('Hunting');
Begin:


    CurrentLabel = 'Begin';
    __NFUN_260__('Idle',, 0.1200000);
    // End:0x290
    if((DistanceFromEnemy()) < byte(200))
    {
        goto 'Retreat';
    }
    __NFUN_510__(Enemy);
    // End:0x2BA
    if((FRand() < 0.1200000) && !bAbortSideStep)
    {
        goto 'SideStep';        
    }
    else
    {
        // End:0x2DF
        if((FRand() < 0.1200000) && (DistanceFromEnemy()) > byte(500))
        {
            goto 'advance';
        }
    }
    // End:0x305
    if(!CanSee(Enemy) || !EnemyInRange(1.0000000))
    {
        GotoState('Hunting');
    }
throwing:


    CurrentLabel = 'throwing';
    __NFUN_259__('throw');
    PathToActor = Enemy;
    FinishAnim();
DoneThrow:


    CurrentLabel = 'DoneThrow';
    __NFUN_260__('Idle',, 0.1200000);
    Sleep(0.2000000);
    // End:0x3A6
    if((DistanceFromEnemy()) < byte(750))
    {
        // End:0x395
        if(FRand() < 0.7000000)
        {
            // End:0x383
            if(PathToActor != none)
            {
                PathActorTag = PathToActor.Tag;
            }
            Sleep(0.0000000);
            GotoState('Hunting');            
        }
        else
        {
            Sleep(0.0000000);
            goto 'Begin';
        }        
    }
    else
    {
        // End:0x3D1
        if(FRand() < 0.9900000)
        {
            // End:0x3D1
            if(PathToActor != none)
            {
                PathActorTag = PathToActor.Tag;
            }
        }
        Sleep(0.0000000);
        GotoState('AttackingTarget');
    }
    stop;            
}

state Hunting
{
    function BeginState()
    {
        Enemy = GetPlayer();
        return;
    }

    function Bump(Actor Other)
    {
        // End:0x30
        if(Other.__NFUN_303__('Kenai'))
        {
            StopMoving();
            GotoState('Hunting', 'RandomPath');
            Disable('Bump');            
        }
        else
        {
            super(HChar).Bump(Other);
        }
        return;
    }

    event Falling()
    {
        local Actor HitActor;
        local Vector HitLocation, HitNormal;

        HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -156.0000000), Location);
        // End:0x5F
        if(HitActor == none)
        {
            __NFUN_260__('jumploop',, 0.2200000);
            NextState = 'Hunting';
            GotoState('FallingState', 'Waiting');            
        }
        else
        {
            __NFUN_259__('jumpend',, 0.2200000);
        }
        return;
    }

    function BigJump(Actor JumpDest)
    {
        StopMoving();
        DenahiSpecialGoal = JumpDest;
        GotoState('Hunting', 'BigJump');
        return;
    }

    event Landed(Vector HitNormal)
    {
        super(HChar).Landed(HitNormal);
        StopMoving();
        LastMoveTarget = MoveTarget;
        PlayJumpingFromHeightEmote();
        return;
    }

    function bool PointClear(NavigationPoint TestPoint)
    {
        local Actor HitActor;
        local Vector HitNormal, HitLocation;

        HitActor = Trace(HitLocation, HitNormal, Enemy.Location, TestPoint.Location + (vect(0.0000000, 0.0000000, 1.0000000) * byte(-16)));
        // End:0x57
        if(HitActor == Enemy)
        {
            return true;
        }
        return false;
        return;
    }

    function bool EnemyTrace()
    {
        local Actor HitActor;
        local Vector HitNormal, HitLocation, X, Y, Z, Extent;

        Extent.X = CollisionRadius * 1.2500000;
        Extent.Y = CollisionRadius * 1.2500000;
        Extent.Z = CollisionHeight;
        GetAxes(Rotation, X, Y, Z);
        HitActor = Trace(HitLocation, HitNormal, Location + (X * byte(650)), Location, true, Extent);
        // End:0x9F
        if(HitActor.__NFUN_303__('Kenai'))
        {
            return true;            
        }
        else
        {
            return false;
        }
        return;
    }

    function NavigationPoint BestNode()
    {
        local NavigationPoint N;
        local bool bBadNode;
        local int I;
        local Actor HitActor;
        local Vector HitLocation, HitNormal;
        local NavigationPoint p;

        // End:0xCF
        foreach AllActors(Class'Engine.NavigationPoint', p)
        {
            // End:0xB1
            if(((VSize(p.Location - Location) > byte(200)) && VSize(p.Location - Enemy.Location) < VSize(p.Location - Location)) && VSize(p.Location - Enemy.Location) < byte(550))
            {
                p.ExtraCost = 10000000;
                // End:0xCE
                continue;
            }
            p.ExtraCost = p.default.ExtraCost;            
        }        
        N = Level.NavigationPointList;
        J0xE4:

        // End:0x3D0 [Loop If]
        if(N != none)
        {
            // End:0x3B9
            if((((((N.Tag != 'Denahi_EmergencyClimb_1') && N.Tag != 'Denahi_EmergencyClimb_0') && N.Tag != 'Denahi_EmergencyClimb_01') && N.Tag != 'SideClimb1') && N.Tag != 'SideClimb2') && N.Tag != 'InLedge1')
            {
                // End:0x3B9
                if((!N.bOneWayPath && N.ExtraCost == 0) && !N.__NFUN_303__('JumpNode') || !JumpNode(N).bJumpNode)
                {
                    HitActor = Trace(HitLocation, HitNormal, N.Location + vect(0.0000000, 0.0000000, -280.0000000), N.Location, true);
                    // End:0x39D
                    if(!HitActor.__NFUN_303__('SpongifyPad') && !N.__NFUN_303__('JumpNode') || !JumpNode(N).bJumpNode)
                    {
                        // End:0x395
                        if(((__NFUN_535__(Enemy, N.Location, Rotator(Enemy.Location - N.Location)) && VSize(N.Location - Location) > byte(400)) && VSize(N.Location - Enemy.Location) < byte(2000)) && VSize(N.Location - Enemy.Location) > byte(550))
                        {
                            // End:0x392
                            if(FindBestPathToward(N))
                            {
                                // End:0x392
                                if((VSize(N.Location - Enemy.Location) < byte(600)) || VSize(N.Location - Enemy.Location) > byte(1200))
                                {
                                    bBadNode = true;
                                }
                            }                            
                        }
                        else
                        {
                            bBadNode = true;
                        }
                    }
                    // End:0x3B1
                    if(!bBadNode)
                    {
                        return N;                        
                    }
                    else
                    {
                        bBadNode = false;
                    }
                }
            }
            N = N.nextNavigationPoint;
            // [Loop Continue]
            goto J0xE4;
        }
        return;
    }

    function LogRouteCache()
    {
        local int I;

        I = 0;
        J0x07:

        // End:0x34 [Loop If]
        if(I <= 15)
        {
            // End:0x27
            if(RouteCache[I] != none)
            {
                // [Explicit Continue]
                goto J0x2A;
            }
            // [Explicit Break]
            goto J0x34;
            J0x2A:

            I++;
            // [Loop Continue]
            goto J0x07;
        }
        J0x34:

        return;
    }

    function Tick(float DeltaTime)
    {
        local BearsCombatDirector B;

        // End:0x4E
        if(bClimbingUp)
        {
            // End:0x3F
            if(ReClimbTime > 15.0000000)
            {
                // End:0x3B
                foreach AllActors(Class'HGame.BearsCombatDirector', B)
                {
                    B.EventDenahiKilled();                    
                    return;                    
                }                                
            }
            else
            {
                ReClimbTime += DeltaTime;
            }            
        }
        else
        {
            ReClimbTime = 0.0000000;
        }
        super(HChar).Tick(DeltaTime);
        return;
    }
BigJump:

    CurrentLabel = 'BigJump';
    StopMoving();
    __NFUN_259__('jumpstart',, 0.1200000);
    Sleep(50.0000000);
Begin:


    CurrentLabel = 'Begin';
    SetPhysics(1);
    // End:0x4E
    if(CurrentBestNode == none)
    {
        CurrentBestNode = BestNode();
    }
Pathing:


    CurrentLabel = 'Pathing';
    // End:0xA7
    if(CurrentBestNode == none)
    {
        CurrentBestNode = BestNode();
        // End:0xA7
        if(CurrentBestNode == none)
        {
            PathToActor = none;
            GotoState('Hunting', 'RandomPath');
            TweenToWaiting(0.1200000);
            Sleep(2.0000000);
            goto 'Pathing';
        }
    }
    CurrentBestNode = BestNode();
    // End:0x182
    if(FindBestPathToward(CurrentBestNode))
    {
        TweenToRunning(0.2000000);
        CurrentLabel = 'Pathing MoveTo Enemy';
        MoveTo(Destination);
        CurrentLabel = 'Pathing PostMoveTo';
        // End:0x179
        if((VSize(CurrentBestNode.Location - Location) < byte(32)) || EnemyInRange(1.0000000))
        {
            __NFUN_510__(Enemy);
            CurrentLabel = 'Pathing PostMoveTo';
            // End:0x152
            if(VSize(CurrentBestNode.Location - Location) < byte(32))
            {
                CurrentBestNode = none;
            }
            // End:0x16A
            if(EnemyInRange(1.0000000))
            {
                GotoState('AttackingTarget');                
            }
            else
            {
                GotoState('Hunting', 'Begin');
            }            
        }
        else
        {
            goto 'Pathing';
        }        
    }
    else
    {
        CurrentBestNode = none;
        TweenToWaiting(0.1200000);
        // End:0x1B6
        if(PathToActor != none)
        {
            PathActorTag = PathToActor.Tag;            
        }
        else
        {
            Sleep(0.0000000);
            goto 'RandomPath';
        }
        J0x1C4:

        CurrentLabel = 'RandomPath';
        // End:0x1F7
        if((PathToActor == none) || PathToActor == Enemy)
        {
            PathToActor = GetRandomNavPoint();
        }
        // End:0x2B4
        if(FindBestPathToward(PathToActor))
        {
            TweenToRunning(0.2000000);
            MoveTo(Destination);
            // End:0x280
            if((VSize(PathToActor.Location - Location) < byte(32)) || EnemyInRange(1.0000000))
            {
                // End:0x270
                if(EnemyInRange(0.1000000))
                {
                    StopMoving();
                    TweenToWaiting(0.1200000);
                    GotoState('AttackingTarget');                    
                }
                else
                {
                    PathToActor = none;
                    goto 'Begin';
                }                
            }
            else
            {
                // End:0x2AE
                if(FRand() < 0.2000000)
                {
                    StopMoving();
                    TweenToWaiting(0.1200000);
                    Sleep(0.0000000);
                    goto 'Begin';                    
                }
                else
                {
                    goto 'RandomPath';
                }
            }
        }
        CurrentLabel = 'FailedRandomPath';
        StopMoving();
        TweenToWaiting(0.1200000);
        // End:0x2F3
        if((FRand() < 0.8500000) && EnemyInRange(1.0000000))
        {
            GotoState('AttackingTarget');
        }
        Sleep(0.0000000);
        goto 'Begin';
    }
    stop;        
}

state Cowering
{
    ignores TakeDamage;

    function BeginState()
    {
        RotationRate.Yaw = default.RotationRate.Yaw;
        return;
    }

    function EndState()
    {
        return;
    }
Begin:

    CurrentLabel = 'Begin';
    __NFUN_510__(Enemy);
    __NFUN_259__('cowerstart', 0.3800000, 0.1200000);
    FinishAnim();
    __NFUN_260__('cowerloop',, 0.1200000);
    Sleep(5.0000000);
    __NFUN_259__('cowerend',, 0.1200000);
    FinishAnim();
    GotoState('Hunting');
    stop;    
}

state Mounting
{
    function EventRoared(BearHero Roarer)
    {
        return;
    }
Begin:

    bClimbingUp = false;
    bHidden = false;
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    DesiredRotation.Yaw = Rotator(Vec(Destination.X, Destination.Y, Location.Z) - Location).Yaw;
    DesiredRotation.Pitch = 0;
    MountDelta = Destination - Location;
    MountDelta -= (Normal(MountDelta * vect(1.0000000, 1.0000000, 0.0000000)) * byte(30));
    // End:0x10A
    if(bFallingMount && MountDelta.Z >= (byte(80) * DrawScale))
    {
        MountDelta.Z -= (byte(82) * DrawScale);
        __NFUN_259__('Climb96',, 0.2000000,, 'Move');
        PlayFallingPullupEmoteSound();        
    }
    else
    {
        // End:0x166
        if(MountDelta.Z < (byte(48) * DrawScale))
        {
            PrePivot.X = -16.0000000;
            MountDelta.Z -= (byte(32) * DrawScale);
            __NFUN_259__('Climb32', 1.0000000,,, 'Move');
            PlayEasyPullupEmoteSound();            
        }
        else
        {
            // End:0x1AE
            if(MountDelta.Z < (byte(80) * DrawScale))
            {
                MountDelta.Z -= (byte(64) * DrawScale);
                __NFUN_259__('Climb64',,,, 'Move');
                PlayHardPullupEmoteSound();                
            }
            else
            {
                MountDelta.Z -= (byte(96) * DrawScale);
                __NFUN_259__('Climb96',,,, 'Move');
            }
        }
    }
    GotoState('MountFinish');
    stop;                
}

state MountFinish
{
    function EventRoared(BearHero Roarer)
    {
        return;
    }

    function GotoNextState()
    {
        GotoState(NextState);
        return;
    }
Begin:

    FinishAnim();
    PrePivot.X = default.PrePivot.X;
    SetPhysics(1);
    OnEvent('ClimbDone');
    GotoState('Hunting');
    stop;                
}

state Swiped
{
    function Mount(Vector Delta)
    {
        return;
    }

    function BeginState()
    {
        FallTime = 0.0000000;
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        StopMoving();
        return;
    }

    function Bump(Actor Other)
    {
        StopMoving();
        return;
    }

    function Tick(float DeltaTime)
    {
        local Vector HitNormal, HitLocation;
        local Actor HitActor;
        local BearsCombatDirector MyDirector;
        local NavigationPoint N, CurrentClimbNode;
        local name CurrentClimbNodeDest;

        // End:0x1A5
        if(Velocity.Z < byte(0))
        {
            FallTime += DeltaTime;
            // End:0x1A5
            if((FallTime > 2.0000000) && byte(GetHealthCount()) > 0.0000000)
            {
                // End:0x1A4
                foreach AllActors(Class'HGame.BearsCombatDirector', MyDirector)
                {
                    // End:0x91
                    if(!MyDirector.bFinalBattle || ReClimbAttempts > 3)
                    {
                        FallTime = 0.0000000;
                        MyDirector.EventDenahiKilled();                        
                        return;
                        // End:0x1A3
                        continue;
                    }
                    // End:0x101
                    foreach AllActors(Class'Engine.NavigationPoint', N)
                    {
                        // End:0xD2
                        if(N.Tag == 'Denahi_EmergencyClimb_01')
                        {
                            ClimbNodeOne = N;
                            ClimbNodeOneDest = 'Denahi_EmergencyClimb_2';
                            // End:0x100
                            continue;
                        }
                        // End:0x100
                        if(N.Tag == 'Denahi_EmergencyClimb_07')
                        {
                            ClimbNodeThree = N;
                            ClimbNodeThreeDest = 'Denahi_EmergencyClimb_10';
                        }                        
                    }                    
                    bHidden = true;
                    ReClimbAttempts++;
                    bClimbingUp = true;
                    // End:0x165
                    if(VSize(ClimbNodeThree.Location - Location) > VSize(ClimbNodeOne.Location - Location))
                    {
                        CurrentClimbNode = ClimbNodeOne;
                        CurrentClimbNodeDest = ClimbNodeOneDest;                        
                    }
                    else
                    {
                        CurrentClimbNode = ClimbNodeThree;
                        CurrentClimbNodeDest = ClimbNodeThreeDest;
                    }
                    SetLocation(CurrentClimbNode.Location);
                    SetPhysics(1);
                    PathActorTag = CurrentClimbNodeDest;
                    GotoState('Hunting');                    
                }                
            }
        }
        super(HChar).Tick(DeltaTime);
        return;
    }

    function EndState()
    {
        return;
    }

    event Falling()
    {
        local Actor HitActor;
        local Vector HitLocation, HitNormal;

        return;
    }

    function Vector SlideLocation()
    {
        local Vector X, Y, Z;

        GetAxes(Rotation, X, Y, Z);
        return Location + (int(Rotation) * -265.4443000);
        return;
    }
Falling:

    CurrentLabel = 'Falling';
    __NFUN_260__('hitloop',, 0.1800000);
    WaitForLanding();
    FallTime = 0.0000000;
    StopMoving();
    Sleep(30.0000000);
Begin:


    CurrentLabel = 'Begin';
    __NFUN_259__('hitground2');
    SetPhysics(2);
    AddVelocity(int(Rotation) * -265.4443000);
    Velocity.Z = 200.0000000;
    WaitForLanding();
    StopMoving();
    FinishAnim();
    // End:0x8C
    if(bDead)
    {
        GotoState('Dead');
    }
getup:


    CurrentLabel = 'getup';
    __NFUN_259__('getup');
    FinishAnim();
    PathToActor = GetRandomNavPoint();
    GotoState('Hunting', 'RandomPath');
    stop;    
}

state Dead
{
    ignores TakeDamage;

    function Tick(float DeltaTime)
    {
        local Vector BoneLocation;

        // End:0x47
        if(MyStarCrown != none)
        {
            BoneLocation = __NFUN_257__('Body_Head');
            MyStarCrown.SetPhysics(0);
            MyStarCrown.SetLocation(BoneLocation + vect(0.0000000, 0.0000000, 24.0000000));
        }
        // End:0x9D
        if(PrePivot.X > byte(-10))
        {
            // End:0x87
            if(PrePivot.Z > byte(-10))
            {
                PrePivot.Z -= (byte(100) * DeltaTime);
            }
            PrePivot.X -= (byte(100) * DeltaTime);
        }
        super(HChar).Tick(DeltaTime);
        return;
    }

    function EndState()
    {
        local StarsOverHead S;

        // End:0x46
        if(MyStarCrown != none)
        {
            MyStarCrown.bHidden = true;
            MyStarCrown.Destroy();
            // End:0x45
            foreach AllActors(Class'HPParticle.StarsOverHead', S)
            {
                S.Destroy();                
            }            
        }
        PrePivot = default.PrePivot;
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        StopMoving();
        SetPhysics(2);
        return;
    }

    function BeginState()
    {
        return;
    }
Begin:

    SetPhysics(2);
    CreateStarCrown();
    __NFUN_260__('seeingstars',, 0.2000000);
    stop;        
}

state PathToGoal
{
    function Tick(float DeltaTime)
    {
        local BearsCombatDirector MyDirector;

        // End:0x5C
        if(PathActorTag == 'Denahi_EmergencyClimb_2')
        {
            ReClimbTime += DeltaTime;
            // End:0x59
            if(ReClimbTime > 15.0000000)
            {
                FallTime = 0.0000000;
                // End:0x58
                foreach AllActors(Class'HGame.BearsCombatDirector', MyDirector)
                {
                    MyDirector.EventDenahiKilled();                    
                    return;                    
                }                
            }            
        }
        else
        {
            ReClimbTime = 0.0000000;
        }
        super(Actor).Tick(DeltaTime);
        return;
    }

    event Falling()
    {
        local Actor HitActor;
        local Vector HitLocation, HitNormal;

        Acceleration.X = 0.0000000;
        Acceleration.Y = 0.0000000;
        Velocity.X = 0.0000000;
        Velocity.Y = 0.0000000;
        HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -156.0000000), Location);
        // End:0x88
        if(HitActor == none)
        {
            __NFUN_260__('jumploop',, 0.2200000);            
        }
        else
        {
            __NFUN_259__('jumpend',, 0.2200000);
        }
        return;
    }
    stop;
}

state AngleTest
{
    function BeginState()
    {
        local Kenai k;

        // End:0x1C
        foreach AllActors(Class'HGame.Kenai', k)
        {
            Enemy = k;            
        }        
        return;
    }

    function Tick(float DeltaTime)
    {
        // End:0x48
        if((Normal(Enemy.Location - Location) Dot Normal(int(Rotation))) > 0.9300000)
        {
            cm("********** CAN HIT");            
        }
        else
        {
            cm("********** CANNOT HIT");
        }
        return;
    }
    stop;
}

state CutJump
{
    function CutBypass()
    {
        GotoState('CutJump', 'WaitForLand');
        return;
    }

    function AnimNotifyJump()
    {
        return;
    }

    event MayFall()
    {
        bCanJump = true;
        return;
    }

    function AnimEnd()
    {
        return;
    }

    function Tick(float DeltaTime)
    {
        local Actor HitActor;
        local Vector HitLocation, HitNormal;

        // End:0xA1
        if((bool(Physics) == bool(2)) && Velocity.Z < byte(0))
        {
            Velocity.Z -= (byte(500) * DeltaTime);
            HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -226.0000000), Location, true);
            // End:0xA1
            if((HitActor != none) && !HitActor.__NFUN_303__('SpongifyPad'))
            {
                // End:0xA1
                if(AnimSequence != 'jumpend')
                {
                    __NFUN_259__('jumpend');
                }
            }
        }
        super(HChar).Tick(DeltaTime);
        return;
    }

    function EndState()
    {
        bAvoidLedges = default.bAvoidLedges;
        bStopAtLedges = default.bStopAtLedges;
        return;
    }
WaitForLand:

    // End:0x47
    if(bool(Physics) != bool(2))
    {
        SetPhysics(2);
        __NFUN_260__('jumploop');
        DesiredRotation = Rotation;
        Velocity = int(Rotation) * byte(96);
        Velocity.Z = 300.0000000;
    }
    WaitForLanding();
    OnEvent('ActionDone');
    DoCutCueNotify();
Begin:


    bAvoidLedges = false;
    bStopAtLedges = false;
    __NFUN_259__('jumpstart',, 0.1200000);
    FinishAnim();
    SetPhysics(2);
    __NFUN_260__('jumploop',, 0.1200000);
    DesiredRotation = Rotation;
    DesiredRotation.Pitch = 0;
    Velocity = int(Rotation) * byte(128);
    Velocity.Z = 200.0000000;
    // End:0xFE
    if(!HPConsole(Level.PlayerHeroActor.Player.Console).bFastForwardMode)
    {
        WaitForLanding();
    }
    // End:0x11F
    if(AnimSequence != 'jumpend')
    {
        __NFUN_259__('jumpend', 2.5000000, 0.1200000);
    }
    // End:0x128
    if(__NFUN_282__())
    {
        FinishAnim();
    }
    OnEvent('ActionDone');
    DoCutCueNotify();
    stop;        
}

defaultproperties
{
    Difficulty=1
    HitWithDirectionalRoarEmotes(0)="pc_den_Denahi_02"
    HitWithDirectionalRoarEmotes(1)="pc_den_Denahi_14"
    HitWithDirectionalRoarEmotes(2)="pc_den_Denahi_16"
    HitWithDirectionalRoarEmotes(3)="pc_den_Denahi_18"
    HitWithDirectionalRoarEmotes(4)="pc_den_Denahi_20"
    HitWithDirectionalRoarEmotes(5)="pc_den_Denahi_22"
    HitWithSuperRoarEmotes(0)="pc_den_Denahi_04"
    HitWithSuperRoarEmotes(1)="pc_den_Denahi_24"
    HitWithSuperRoarEmotes(2)="pc_den_Denahi_26"
    HitWithSuperRoarEmotes(3)="pc_den_Denahi_28"
    HitWithSuperRoarEmotes(4)="pc_den_Denahi_30"
    HitWithSuperRoarEmotes(5)="pc_den_Denahi_32"
    ClimbUpSmallObstacleEmotes(0)="pc_den_Denahi_06"
    ClimbUpSmallObstacleEmotes(1)="pc_den_Denahi_34"
    ClimbUpSmallObstacleEmotes(2)="pc_den_Denahi_36"
    ClimbUpSmallObstacleEmotes(3)="pc_den_Denahi_38"
    ClimbUpLargeObstacleEmotes(0)="pc_den_Denahi_08"
    ClimbUpLargeObstacleEmotes(1)="pc_den_Denahi_40"
    ClimbUpLargeObstacleEmotes(2)="pc_den_Denahi_42"
    ClimbUpLargeObstacleEmotes(3)="pc_den_Denahi_44"
    JumpingFromHeightEmotes(0)="pc_den_Denahi_10"
    JumpingFromHeightEmotes(1)="pc_den_Denahi_46"
    JumpingFromHeightEmotes(2)="pc_den_Denahi_48"
    JumpingFromHeightEmotes(3)="pc_den_Denahi_50"
    ThrowingSpearEmotes(0)="pc_den_Denahi_12"
    ThrowingSpearEmotes(1)="pc_den_Denahi_52"
    ThrowingSpearEmotes(2)="pc_den_Denahi_54"
    ThrowingSpearEmotes(3)="pc_den_Denahi_56"
    ThrowingSpearEmotes(4)="pc_den_Denahi_58"
    ThrowingSpearEmotes(5)="pc_den_Denahi_60"
    ThrowingSpearEmotes(6)="pc_den_Denahi_62"
    ShadowClass=Class'HGame.KodaShadow'
    bIsPlayer=true
    bCanStrafe=true
    bCanDoSpecial=true
    DesiredSpeed=1.0000000
    bClimbSpecial=true
    GroundSpeed=550.0000000
    AirSpeed=400.0000000
    AccelRate=2048.0000000
    JumpZ=96.0000000
    MaxMountHeight=96.5000000
    AirControl=0.2500000
    GroundRunSpeed=550.0000000
    FootstepSounds(5)=()
    FootstepSounds(8)=()
    FootstepSounds(9)=()
    FootstepSounds(10)=()
    FootstepSounds(11)=()
    DefaultFootstepSoundType=12
    Mesh=SkeletalMesh'HPModels.skDenahiMesh'
    AmbientGlow=75
    TransientSoundRadius=50000.0000000
    CollisionRadius=17.0000000
    CollisionHeight=39.0000000
    RotationRate=(Pitch=0,Yaw=100000,Roll=0)
}