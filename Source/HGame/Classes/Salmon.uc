class Salmon extends HealthPickup
    config;

var Rotator DefaultRot;
var Vector WaterSurfaceLocation;
var() Sound JumpSounds[6];
var() Sound LandSounds[6];
var() bool bLieStill;
var() bool bSalmonRun;
var bool bBeingCarriedInMouth;
var Vector vFreeDirection;
var Sound CatchSound[5];
var Sound SR_CatchSound[5];
var() name PointStartCutName;
var() name PointEndCutName;
var() float SpeedRate;
var InterpolationManager IM;
var InterpolationPoint IPStart;
var InterpolationPoint IPEnd;
var Vector StartLocation;
var() name FlockName;
var Actor myLeader;
var Vector vDir;
var Rotator vRot;
var float changeSpeed;
var float changeSpeedTime;
var bool bFlocking;
var WaterSplashEffect WaterSplash;

function PostGamePlayActivate()
{
    super(HProp).PostGamePlayActivate();
    // End:0x16
    if(bSalmonRun)
    {
        GotoState('SalmonRun');
    }
    // End:0x26
    if(bLieStill)
    {
        GotoState('Still');
    }
    // End:0x38
    if(!IsLowerDetail())
    {
        GotoState('Hopping');
    }
    return;
}

function PostGamePlayDeactivate()
{
    super(HProp).PostGamePlayDeactivate();
    GotoState('Still');
    return;
}

function PostBeginPlay()
{
    // End:0x2F
    if(!IsLowerDetail())
    {
        WaterSplash = __NFUN_278__(Class'HGame.WaterSplashEffect', self,, Location + vect(0.0000000, 0.0000000, 498.0000000));
    }
    // End:0x4B
    if(bSalmonRun)
    {
        soundPickup = SR_CatchSound[Rand(5)];        
    }
    else
    {
        soundPickup = CatchSound[Rand(5)];
    }
    super(BearsPickups).PostBeginPlay();
    return;
}

function StoreWaterSurfaceLocation()
{
    // End:0x3B
    if(!IsLowerDetail())
    {
        __NFUN_667__(WaterSurfaceLocation, Location + vect(0.0000000, 0.0000000, -8.0000000), Location + vect(0.0000000, 0.0000000, 5000.0000000));
    }
    return;
}

function GetOnSpline()
{
    local InterpolationPoint IP;

    // End:0x77
    foreach AllActors(Class'Engine.InterpolationPoint', IP)
    {
        // End:0x37
        if(IP.CutName ~= string(PointStartCutName))
        {
            IPStart = IP;            
        }
        else
        {
            // End:0x5B
            if(IP.CutName ~= string(PointEndCutName))
            {
                IPEnd = IP;
            }
        }
        // End:0x76
        if((IPStart != none) && IPEnd != none)
        {
            // End:0x77
            break;
        }        
    }    
    // End:0x8E
    if(IPStart != none)
    {
        FlyOnPathAtPoint(IPStart);
    }
    return;
}

function GetOffSpline()
{
    // End:0x61
    if(IM != none)
    {
        TickParent = none;
        IM.SetOwner(none);
        IM.Destroy();
        IM = none;
        IPSpeed = 0.0000000;
        PointStartCutName = 'None';
        PointEndCutName = 'None';
        IPStart = none;
        IPEnd = none;
    }
    return;
}

function FlyOnPathAtPoint(InterpolationPoint IP, optional bool bJumpToStart)
{
    local InterpolationPoint I;

    // End:0x80
    if(IP != none)
    {
        SetLocation(IP.Location);
        SetRotation(Rotator(IP.StartControlPoint));
        SetCollision(true, false, false);
        bCollideWorld = false;
        bInterpolating = true;
        SetPhysics(0);
        IM = __NFUN_278__(Class'Engine.InterpolationManager', self);
        IM.Init(IP.Next, 1.0000000, bJumpToStart);
    }
    // End:0x10A
    if(IM == none)
    {
        LogInternal((string(Name) $ " couldn't find point ") $ string(IP));
        // End:0x109
        foreach AllActors(Class'Engine.InterpolationPoint', I)
        {
            LogInternal((((("i " $ string(I)) $ " Tag ") $ string(I.Tag)) $ " Event ") $ string(I.Event));            
        }        
    }
    LogInternal((((string(Name) $ " Started interpolation with ") $ string(IM.Name)) $ ":") $ string(IM));
    return;
}

function FollowTheLeader(Actor A)
{
    myLeader = A;
    bFlocking = true;
    return;
}

function AttachToBearLeftPaw(Actor bear)
{
    bHidden = false;
    // End:0x34
    if(bear.__NFUN_303__('BearHero'))
    {
        BearHero(bear).AttachToLeftPaw(self);        
    }
    else
    {
        SalmonRunCreatureOtherBear(bear).AttachToLeftPaw(self);
    }
    return;
}

function FreeFish(Actor bear)
{
    NewOwner = bear;
    classStatusGroup = Class'HGame.StatusGroupSalmonPoints';
    classStatusItem = Class'HGame.StatusItemSalmonPoints';
    playerHero.managerStatus.DropOffItem(self);
    GotoState('SalmonRunFree');
    return;
}

state stateMovingToLoc
{
    function BeginState()
    {
        SetPhysics(1);
        super(Object).BeginState();
        return;
    }

    function EndState()
    {
        SetPhysics(2);
        super.EndState();
        return;
    }
    stop;
}

state Hopping
{
    function BeginState()
    {
        local int I;

        // End:0x10
        if(bSalmonRun)
        {
            GotoState('SalmonRun');
        }
        // End:0x20
        if(bLieStill)
        {
            GotoState('Still');
        }
        RotationRate.Pitch = 60000;
        DefaultRot = Rotation;
        // End:0x58
        if(FootRegion.Zone.bWaterZone)
        {
            StoreWaterSurfaceLocation();
        }
        return;
    }

    function Tick(float DeltaTime)
    {
        // End:0x5E
        if(((bool(Physics) == bool(2)) && Velocity.Z < byte(0)) && !Region.Zone.bWaterZone)
        {
            DesiredRotation = Rotator((Location + vect(0.0000000, 0.0000000, -500.0000000)) - Location);
        }
        super(HProp).Tick(DeltaTime);
        return;
    }

    function Launch()
    {
        local Vector JumpLocation;

        SetPhysics(2);
        __NFUN_264__(JumpSounds[Rand(6)], 3, 1.0000000,, 10000.0000000);
        JumpLocation = WaterSurfaceLocation + vect(0.0000000, 0.0000000, 72.0000000);
        Velocity = ComputeTrajectoryByTime(Location, JumpLocation, 1.0000000);
        return;
    }

    function LandLaunch()
    {
        local Vector JumpLocation;

        __NFUN_264__(JumpSounds[Rand(6)], 3, 1.0000000,, 10000.0000000);
        return;
    }

    event FootZoneChange(ZoneInfo NewZone)
    {
        WaterSplash.splash();
        __NFUN_264__(LandSounds[Rand(6)], 3, 1.0000000,, 10000.0000000);
        // End:0x43
        if(!IsLowerDetail())
        {
            GotoState('Hopping', 'Resting');            
        }
        else
        {
            GotoState('Resting');
        }
        return;
    }

    event Landed(Vector HitNormal)
    {
        // End:0x57
        if(!FootRegion.Zone.bWaterZone)
        {
            __NFUN_264__(LandSounds[Rand(6)], 3, 1.0000000,, 10000.0000000);
            __NFUN_260__('swim', __NFUN_1033__(0.8000000, 1.2000000));
            WaterSplash.splash();
        }
        return;
    }
Begin:

    __NFUN_260__('swim',, __NFUN_1033__(0.8000000, 1.2000000));
    // End:0x9F
    if(FootRegion.Zone.bWaterZone)
    {
        // End:0x9C
        if((FRand() < 0.5000000) && Velocity.Z < byte(10))
        {
            bRotateToDesired = true;
            DesiredRotation = Rotator((Location + vect(0.0000000, 0.0000000, 500.0000000)) - Location);
            Sleep(1.0000000);
            // End:0x9C
            if(FootRegion.Zone.bWaterZone)
            {
                Launch();
            }
        }        
    }
    else
    {
        // End:0x121
        if((FRand() < 0.2200000) && Velocity.Z < byte(10))
        {
            bRotateToDesired = false;
            LandLaunch();
            Sleep(0.1000000);
            WaterSplash.splash();
            __NFUN_259__('Jump',, __NFUN_1033__(1.0000000, 1.2000000));
            FinishAnim();
            WaterSplash.splash();
            __NFUN_260__('swim', __NFUN_1033__(0.8000000, 1.2000000));
        }
    }
    Sleep(2.0000000);
    goto 'Begin';
Resting:


    Sleep(1.0000000);
    DesiredRotation = DefaultRot;
    Sleep(4.0000000);
    goto 'Begin';
    stop;            
}

state StillState
{Begin:

    // End:0x15
    if(Rand(2) == 0)
    {
        __NFUN_260__('StillFlat');        
    }
    else
    {
        __NFUN_260__('StillBent');
    }
    Sleep(__NFUN_1033__(1.0000000, 5.0000000));
Flip:


    __NFUN_260__('SwipeFlip');
    Sleep(__NFUN_1033__(5.0000000, 10.0000000));
    goto 'Begin';
    stop;                
}

state Still
{    stop;
}

state SalmonRun
{
    function Tick(float DeltaTime)
    {
        local float RandNum, fDotProduct;
        local Vector X, Y, Z, vDirectionCheck;
        local Rotator rRotationCheck;

        super(HProp).Tick(DeltaTime);
        // End:0x1B5
        if((bFlocking == true) && myLeader != none)
        {
            changeSpeed += DeltaTime;
            // End:0x118
            if(changeSpeed >= changeSpeedTime)
            {
                changeSpeed = 0.0000000;
                RandNum = byte(Rand(10));
                // End:0x87
                if(RandNum == byte(0))
                {
                    AirSpeed = VSize(myLeader.Velocity);
                    __NFUN_260__('swim', 1.0000000);                    
                }
                else
                {
                    // End:0xD1
                    if(RandNum > byte(5))
                    {
                        AirSpeed = VSize(myLeader.Velocity) + byte(Rand(10));
                        __NFUN_260__('swim', 1.0000000 + FClamp(FRand(), 0.1000000, 0.3000000));                        
                    }
                    else
                    {
                        // End:0x118
                        if(RandNum < byte(5))
                        {
                            AirSpeed = VSize(myLeader.Velocity) - byte(Rand(10));
                            __NFUN_260__('swim', 1.0000000 - FClamp(FRand(), 0.1000000, 0.3000000));
                        }
                    }
                }
            }
            vDirectionCheck = Normal(myLeader.Location - Location);
            rRotationCheck = Rotator(vDir);
            GetAxes(myLeader.Rotation, X, Y, Z);
            fDotProduct = vDirectionCheck Dot X;
            // End:0x197
            if(fDotProduct > 0.2000000)
            {
                vDir = vDirectionCheck;
                vRot = rRotationCheck;
            }
            MoveSmooth((vDir * AirSpeed) * DeltaTime);
            SetRotation(vRot);
        }
        return;
    }

    function bool PawnAtInterpolationPoint(InterpolationPoint IPoint, InterpolationManager IManager)
    {
        // End:0x1F
        if(IPoint == IPEnd)
        {
            GetOffSpline();
            GotoState('SalmonRun');            
        }
        else
        {
            IPSpeed = IPoint.DesiredSpeed * SpeedRate;
        }
        return super(Pawn).PawnAtInterpolationPoint(IPoint, IManager);
        return;
    }

    function BeginState()
    {
        bDestroyOnPickup = false;
        bDestroyAfterDropOff = false;
        AfterPickupStateName = 'SalmonRunAfterPickup';
        classStatusGroup = Class'HGame.StatusGroupSalmonPoints';
        classStatusItem = Class'HGame.StatusItemSalmonPoints';
        // End:0x17D
        if(!bBeingCarriedInMouth)
        {
            SetCollisionSize(60.0000000, 25.0000000);
            SetCollision(true, false, false);
            attachedParticleClass[0] = Class'HPParticle.BubbleStream';
            attachedParticleOffset[0] = Vec(0.0000000, 0.0000000, 0.0000000);
            CreateAttachedParticleFX();
            // End:0x14B
            if(attachedParticleFX[0] != none)
            {
                attachedParticleFX[0].SizeWidth.Base *= 0.5000000;
                attachedParticleFX[0].SizeWidth.Rand *= 0.5000000;
                attachedParticleFX[0].SizeLength.Base *= 0.5000000;
                attachedParticleFX[0].SizeLength.Rand *= 0.5000000;
                attachedParticleFX[0].ParticlesPerSec.Base *= 0.2500000;
                attachedParticleFX[0].ParticlesPerSec.Rand *= 0.2500000;
                attachedParticleFX[0].rTrailerRotationOffset.Pitch = 0;
            }
            // End:0x160
            if(PointStartCutName != 'None')
            {
                GetOnSpline();
            }
            // End:0x17D
            if(FlockName != 'None')
            {
                bFlocking = true;
                SetCollision(true, true, false);
            }
        }
        return;
    }

    event Touch(Actor Other)
    {
        local int Chance;
        local SalmonRunControllerBear bearController;
        local SalmonRunControllerOtherBear otherBearController;
        local ScoreManagerSalmonRun scoreManager;

        // End:0x11B
        if(Other.__NFUN_303__('BearHero'))
        {
            Chance = 7;
            scoreManager = Kenai(Other).SalmonRunManager;
            // End:0x53
            if(Rand(10) < Chance)
            {
                scoreManager.otherBearDesiredScore++;
            }
            bearController = SalmonRunControllerBear(BearHero(Other).MyAttachedController);
            // End:0x118
            if(bearController != none)
            {
                // End:0x118
                if(((CanPickupNow(Other)) && NewOwner != Other) && bearController.CanPickUpSalmon(self))
                {
                    // End:0xC5
                    if(PointStartCutName != 'None')
                    {
                        GetOffSpline();
                    }
                    // End:0xE2
                    if(FlockName != 'None')
                    {
                        bFlocking = false;
                        SetCollision(false, false, false);
                    }
                    NewOwner = Other;
                    bearController.TouchedSalmon(self);
                    DoPickupProp();
                    BearHero(NewOwner).PickedUp(self);
                }
            }            
        }
        else
        {
            // End:0x1F9
            if(Other.__NFUN_303__('SalmonRunCreatureOtherBear'))
            {
                otherBearController = SalmonRunControllerOtherBear(SalmonRunCreatureOtherBear(Other).MyAttachedController);
                // End:0x1F9
                if((NewOwner != Other) && otherBearController.CanPickUpSalmon(self))
                {
                    // End:0x186
                    if(PointStartCutName != 'None')
                    {
                        GetOffSpline();
                    }
                    // End:0x1A3
                    if(FlockName != 'None')
                    {
                        bFlocking = false;
                        SetCollision(false, false, false);
                    }
                    scoreManager = Kenai(playerHero).SalmonRunManager;
                    NewOwner = Other;
                    SetPhysics(4);
                    bBounce = false;
                    bCollideWorld = true;
                    SetCollision(false, false, false);
                    otherBearController.TouchedSalmon(self);
                    GotoState('SalmonRunAfterPickup');
                }
            }
        }
        return;
    }
Begin:

    __NFUN_260__('swim',, __NFUN_1033__(0.8000000, 1.2000000));
    stop;    
}

state SalmonRunFree
{
    function BeginState()
    {
        local Vector forward, Side, up, Vel;

        GetAxes(NewOwner.Rotation, forward, Side, up);
        SetLocation2(NewOwner.Location + Vec(0.0000000, 0.0000000, 75.0000000));
        SetPhysics(2);
        Vel = Vec(byte(Rand(20)), byte(Rand(20)), 100.0000000 + byte(Rand(200)));
        SetCollision(false);
        RotationRate.Pitch = 0;
        RotationRate.Yaw = 40000;
        RotationRate.Roll = 2000;
        AddVelocity(Vel);
        attachedParticleClass[0] = Class'HPParticle.BubbleSplashEntry';
        attachedParticleOffset[0] = Vec(0.0000000, 0.0000000, 0.0000000);
        CreateAttachedParticleFX();
        // End:0x1A8
        if(attachedParticleFX[0] != none)
        {
            attachedParticleFX[0].SizeWidth.Base *= 0.5000000;
            attachedParticleFX[0].SizeWidth.Rand *= 0.5000000;
            attachedParticleFX[0].SizeLength.Base *= 0.5000000;
            attachedParticleFX[0].SizeLength.Rand *= 0.5000000;
            attachedParticleFX[0].ParticlesPerSec.Base *= 0.2500000;
            attachedParticleFX[0].ParticlesPerSec.Rand *= 0.2500000;
            attachedParticleFX[0].rTrailerRotationOffset.Pitch = 0;
        }
        return;
    }
Disappear:

    bHidden = true;
    killAttachedParticleFX(0.0000000);
    Destroy();
    GotoState('SalmonRun');
WaitToDisappear:


    Sleep(4.0000000);
    goto 'Disappear';
Begin:


    __NFUN_260__('splash',, __NFUN_1033__(0.8000000, 1.2000000));
    goto 'WaitToDisappear';
    stop;                
}

state SalmonRunAfterPickup
{Disappear:

    bHidden = true;
    killAttachedParticleFX(0.0000000);
    Destroy();
    GotoState('SalmonRun');
AttachToLeftPaw:


    AttachToBearLeftPaw(NewOwner);
    Sleep(0.2000000);
    goto 'Disappear';
WaitToBeSwiped:


    goto 'AttachToLeftPaw';
Begin:


    __NFUN_260__('splash',, __NFUN_1033__(0.8000000, 1.2000000));
    bHidden = false;
    goto 'WaitToBeSwiped';
    stop;            
}

defaultproperties
{
    JumpSounds(0)=Sound'HPSounds.Critters.salmon_jump_jump1'
    JumpSounds(1)=Sound'HPSounds.Critters.salmon_jump_jump2'
    JumpSounds(2)=Sound'HPSounds.Critters.salmon_jump_jump3'
    JumpSounds(3)=Sound'HPSounds.Critters.salmon_jump_jump4'
    JumpSounds(4)=Sound'HPSounds.Critters.salmon_jump_jump5'
    JumpSounds(5)=Sound'HPSounds.Critters.salmon_jump_jump6'
    LandSounds(0)=Sound'HPSounds.Critters.salmon_jump_land1'
    LandSounds(1)=Sound'HPSounds.Critters.salmon_jump_land2'
    LandSounds(2)=Sound'HPSounds.Critters.salmon_jump_land3'
    LandSounds(3)=Sound'HPSounds.Critters.salmon_jump_land4'
    LandSounds(4)=Sound'HPSounds.Critters.salmon_jump_land5'
    LandSounds(5)=Sound'HPSounds.Critters.salmon_jump_land6'
    CatchSound(0)=Sound'HPSounds.Events.fish_catch1'
    CatchSound(1)=Sound'HPSounds.Events.fish_catch2'
    CatchSound(2)=Sound'HPSounds.Events.fish_catch3'
    CatchSound(3)=Sound'HPSounds.Events.fish_catch4'
    CatchSound(4)=Sound'HPSounds.Events.fish_catch5'
    SR_CatchSound(0)=Sound'HPSounds.Events.SRun_fish_catch1'
    SR_CatchSound(1)=Sound'HPSounds.Events.SRun_fish_catch2'
    SR_CatchSound(2)=Sound'HPSounds.Events.SRun_fish_catch3'
    SR_CatchSound(3)=Sound'HPSounds.Events.SRun_fish_catch4'
    SR_CatchSound(4)=Sound'HPSounds.Events.SRun_fish_catch5'
    SpeedRate=1.0000000
    bKodaCanTake=true
    soundPickup=Sound'HPSounds.Events.fish_catch1'
    EventToSendOnPickup="SalmonPickupEvent"
    classStatusGroup=Class'HGame.StatusGroupSalmon'
    classStatusItem=Class'HGame.StatusItemSalmon'
    Tag="Salmon"
    Mesh=SkeletalMesh'HProps.skSalmonMesh'
    CollisionRadius=20.0000000
    CollisionHeight=10.0000000
    bCollideWorld=true
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
    bBlockCamera=false
    bIgnoreWaterWhenFalling=true
}