class Critters extends AmbientCreatures
    abstract
    config;

var() float WakeUpDistance;
var bool bPanicking;
var Pawn ThreatBear;
var bool bPanicFailed;
var bool bWanderAfterPath;
var() Sound CritterSounds[4];
var float LastSoundTime;
var bool bDormant;

function PreBeginPlay()
{
    super(Creatures).PreBeginPlay();
    // End:0x21
    if(Shadow != none)
    {
        Shadow.MultiDecalLevel = 1;
    }
    return;
}

function Tick(float DeltaTime)
{
    // End:0x42
    if(!bDormant)
    {
        LastSoundTime += DeltaTime;
        // End:0x42
        if((LastSoundTime > __NFUN_1033__(5.0000000, 10.0000000)) && FRand() < 0.3300000)
        {
            PlayCritterSound();
        }
    }
    super(HChar).Tick(DeltaTime);
    return;
}

function PlayCritterSound()
{
    local int I;
    local Sound ChosenSound;

    I = Rand(3);
    switch(I)
    {
        // End:0x25
        case 0:
            ChosenSound = CritterSounds[0];
            // End:0x76
            break;
        // End:0x39
        case 1:
            ChosenSound = CritterSounds[1];
            // End:0x76
            break;
        // End:0x4F
        case 2:
            ChosenSound = CritterSounds[2];
            // End:0x76
            break;
        // End:0x65
        case 3:
            ChosenSound = CritterSounds[3];
            // End:0x76
            break;
        // End:0xFFFF
        default:
            ChosenSound = CritterSounds[3];
            break;
    }
    // End:0xA1
    if(ChosenSound != none)
    {
        __NFUN_264__(ChosenSound, 5, 10.0000000,, 10000.0000000);
        LastSoundTime = 0.0000000;
    }
    return;
}

function TweenToWaiting(optional float TweenTime)
{
    PlayWaiting(TweenTime);
    return;
}

function PlayWaiting(optional float TweenTime)
{
    // End:0x1D
    if(FRand() < 0.5000000)
    {
        __NFUN_260__('Idle',, TweenTime);        
    }
    else
    {
        __NFUN_260__('Idle2',, TweenTime);
    }
    return;
}

function TweenToRunning(optional float TweenTime)
{
    PlayRunAnim(TweenTime);
    return;
}

function PlayRunAnim(optional float TweenTime)
{
    __NFUN_260__(RunAnimName);
    return;
}

function ReactToRoar(optional Pawn Roarer)
{
    bPanicking = true;
    ThreatBear = Roarer;
    GotoState('IdleWander', 'Panic');
    return;
}

function MovingToInit()
{
    local float AnimScale;
    local name AnimName;

    AnimScale = 1.0000000;
    // End:0x53
    if(bDoingWalk)
    {
        // End:0x2E
        if(fMoveToSpeed != byte(0))
        {
            GroundSpeed = fMoveToSpeed;            
        }
        else
        {
            // End:0x45
            if(GroundWalkSpeed != byte(0))
            {
                GroundSpeed = GroundWalkSpeed;
            }
        }
        AnimName = WalkAnimName;        
    }
    else
    {
        // End:0x6D
        if(fMoveToSpeed != byte(0))
        {
            GroundSpeed = fMoveToSpeed;            
        }
        else
        {
            // End:0x84
            if(GroundRunSpeed != byte(0))
            {
                GroundSpeed = GroundRunSpeed;
            }
        }
        AnimName = RunAnimName;
    }
    AirSpeed = GroundSpeed;
    __NFUN_260__(AnimName, 3.0000000, 1.0000000);
    return;
}

state PathToGoal
{
    function BeginState()
    {
        PlayCritterSound();
        super.BeginState();
        return;
    }

    function EndState()
    {
        __NFUN_260__('cheer', __NFUN_1033__(0.9000000, 1.2000000), 0.1200000);
        // End:0x51
        if(PathToActor != none)
        {
            bRotateToDesired = true;
            RotationRate.Yaw = 70000;
            DesiredRotation = PathToActor.Rotation;
        }
        super.EndState();
        // End:0x67
        if(bWanderAfterPath)
        {
            GotoState('IdleWander');
        }
        return;
    }
    stop;
}

auto state Dormant
{
    function BeginState()
    {
        bDormant = true;
        // End:0x1E
        if(WakeUpDistance < byte(0))
        {
            GotoState('IdleWander');            
        }
        else
        {
            SetTimer(1.0000000 + byte(Rand(5)), true);
        }
        return;
    }

    function Timer()
    {
        // End:0x3C
        if(VSize(Level.PlayerHeroActor.Location - Location) < WakeUpDistance)
        {
            SetTimer(0.0000000, false);
            GotoState('IdleWander');
            return;
        }
        return;
    }

    function EndState()
    {
        bDormant = false;
        return;
    }
Begin:

    TweenToWaiting(0.1200000);
    stop;                
}

state IdleWander
{
    function BeginState()
    {
        bCanJump = false;
        Enable('HitWall');
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        StopMoving();
        GotoState('IdleWander', 'AboutFace');
        return;
    }

    function Bump(Actor Other)
    {
        StopMoving();
        GotoState('IdleWander', 'AboutFace');
        return;
    }

    function SetTurn()
    {
        local float YawErr;
        local Actor HitActor;
        local Vector HitNormal, HitLocation, RandomDir, X, Y, Z;

        local float TraceDist;
        local Vector Extent;

        Extent.X = CollisionRadius;
        Extent.Y = CollisionRadius;
        Extent.Z = CollisionHeight;
        // End:0x71
        if((!bPanicking || bPanicFailed) || ThreatBear == none)
        {
            bPanicFailed = false;
            RandomDir = VRand();
            TraceDist = 64.0000000;            
        }
        else
        {
            RandomDir = Normal(Location - ThreatBear.Location);
            TraceDist = 32.0000000;
        }
        RandomDir.Z = 0.0000000;
        GetAxes(Rotation, X, Y, Z);
        HitActor = Trace(HitLocation, HitNormal, Location, Location + (RandomDir * TraceDist), true, Extent);
        // End:0x11F
        if(HitActor != none)
        {
            Destination = Location + (WanderDistance * (RandomDir * byte(-1)));            
        }
        else
        {
            Destination = Location + (WanderDistance * RandomDir);
        }
        DesiredRotation = Rotator(Destination - Location);
        DesiredRotation.Yaw = DesiredRotation.Yaw & 65535;
        YawErr = byte(bool(byte(DesiredRotation.Yaw - (Rotation.Yaw & 65535))) & 65535);
        // End:0x241
        if((YawErr > byte(16384)) && YawErr < byte(49151))
        {
            // End:0x1E5
            if(YawErr > byte(32768))
            {
                DesiredRotation.Yaw = DesiredRotation.Yaw + 16384;                
            }
            else
            {
                DesiredRotation.Yaw = DesiredRotation.Yaw - 16384;
            }
            Destination = Location + (WanderDistance * int(DesiredRotation));
            HitActor = Trace(HitLocation, HitNormal, Destination, Location, true, Extent);            
        }
        else
        {
            HitActor = Trace(HitLocation, HitNormal, Destination, Location, true, Extent);
        }
        // End:0x2B2
        if((HitActor != none) || !PointReachable(Destination))
        {
            bPanicFailed = true;
            DesiredRotation.Yaw = Rotation.Yaw;
            PlayWaiting(0.1200000);
            GotoState('IdleWander', 'AboutFace');
        }
        return;
    }

    function EndState()
    {
        bCanJump = true;
        JumpZ = default.JumpZ;
        RotationRate = default.RotationRate;
        GroundSpeed = default.GroundSpeed;
        return;
    }

    function Vector GetBackwards()
    {
        local Vector X, Y, Z;

        GetAxes(Rotation, X, Y, Z);
        return X * byte(-1);
        return;
    }
Panic:

    goto 'Begin';
AboutFace:


    StopMoving();
    PlayWaiting();
    FinishRotation(GetBackwards());
    goto 'Begin';
AbortTurn:


    PlayWaiting(0.1200000);
    // End:0x40
    if(bPanicking)
    {
        Sleep(0.1000000);        
    }
    else
    {
        Sleep(0.2500000);
    }
    goto 'Turn';
Begin:


    SetPhysics(2);
    WaitForLanding();
    SetPhysics(1);
WanderLoop:


    goto 'Turn';
Moving:


    PlayRunAnim();
    Enable('Bump');
    MoveTo(Destination);
    goto 'WanderLoop';
Turn:


    // End:0xC8
    if((FRand() < 0.1100000) && !bPanicking)
    {
        PlayWaiting(0.1200000);
        StopMoving();
        Sleep(1.0000000 + byte(Rand(5)));
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    }
    SetTurn();
    bRotateToDesired = true;
    DesiredRotation = Rotator(Normal(Destination - Location));
    goto 'Moving';
    stop;        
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

defaultproperties
{
    WakeUpDistance=1024.0000000
    bCanJump=true
    GroundSpeed=300.0000000
    AccelRate=4000.0000000
    JumpZ=72.0000000
    MinHitWall=-0.5000000
    WalkAnimName="run"
    AmbientGlow=65
    TransientSoundRadius=10000.0000000
    bBlockActors=false
    bBlockPlayers=false
    RotationRate=(Pitch=4096,Yaw=120000,Roll=3072)
}