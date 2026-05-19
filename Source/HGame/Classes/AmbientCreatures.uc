class AmbientCreatures extends Creatures
    config;

var float WanderDistance;
var CritterScatterController ScatterController;
var float FidgetTime;
var float WanderPauseOdds;
var float WanderPauseDuration;

state SCATTER
{Begin:

    RotationRate.Yaw = 20000;
    RotationRate.Pitch = 0;
    TweenToWalking(1.5000000);
    MoveTo(Destination);
    StopMoving();
    GotoState('IdleWander');
    stop;            
}

state IdleWanderNearLoc
{
    function BeginState()
    {
        super(Object).BeginState();
        return;
    }

    function HandleGesture()
    {
        StopMoving();
        GotoState('IdleWanderNearLoc', 'Gesture');
        return;
    }

    function Timer()
    {
        return;
    }

    function Vector GetBumpLocation()
    {
        local Vector X, Y, Z, ChoiceA, ChoiceB;

        GetAxes(ScatterController.Rotation, X, Y, Z);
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

    function EndState()
    {
        Disable('Timer');
        SetTimer(0.0000000, false);
        super(Object).EndState();
        return;
    }

    function Tick(float DeltaTime)
    {
        local float CurrentAccel;

        CurrentAccel = VSize2D(Acceleration);
        // End:0x6D
        if((CurrentAccel == byte(0)) && AnimSequence != 'idle_1')
        {
            FidgetTime += DeltaTime;
            // End:0x6A
            if((FidgetTime > 3.5000000) && FRand() < 0.2100000)
            {
                __NFUN_259__('idle_1');
                FidgetTime = 0.0000000;
            }            
        }
        else
        {
            FidgetTime = 0.0000000;
        }
        super(HChar).Tick(DeltaTime);
        return;
    }

    function SetTurn()
    {
        local float YawErr;
        local Actor HitActor;
        local Vector HitNormal, HitLocation, RandomDir;

        RandomDir = VRand();
        RandomDir.Z = 0.0000000;
        // End:0x6B
        if(VSize(ScatterController.Location - Destination) > ScatterController.fIdleWanderRadius)
        {
            Destination = Location + Normal(ScatterController.Location - Location);
            return;            
        }
        else
        {
            Destination = Location + (WanderDistance * RandomDir);
        }
        DesiredRotation = Rotator(Destination - Location);
        DesiredRotation.Yaw = DesiredRotation.Yaw & 65535;
        YawErr = byte(bool(byte(DesiredRotation.Yaw - (Rotation.Yaw & 65535))) & 65535);
        // End:0x187
        if((YawErr > byte(16384)) && YawErr < byte(49151))
        {
            // End:0x131
            if(YawErr > byte(32768))
            {
                DesiredRotation.Yaw = DesiredRotation.Yaw + 16384;                
            }
            else
            {
                DesiredRotation.Yaw = DesiredRotation.Yaw - 16384;
            }
            Destination = Location + (WanderDistance * int(DesiredRotation));
            HitActor = Trace(HitLocation, HitNormal, Destination, Location);            
        }
        else
        {
            HitActor = Trace(HitLocation, HitNormal, Destination, Location, true);
        }
        // End:0x212
        if(((HitActor != none) || VSize(Destination - ScatterController.Location) < byte(48)) || !PointReachable(Destination))
        {
            DesiredRotation.Yaw = Rotation.Yaw;
            TweenToWaiting(0.1200000);
            StopMoving();
            GotoState('IdleWanderNearLoc', 'AbortTurn');
        }
        return;
    }

    function OnIdleWanderGotToMoveDest()
    {
        return;
    }
AbortTurn:

    TweenToWaiting(0.1200000);
    Sleep(0.2500000);
    goto 'Turn';
Begin:


    SetPhysics(1);
WanderLoop:


    goto 'Turn';
Moving:


    TweenToWalking(1.5000000);
    Enable('Bump');
    MoveTo(Destination);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    OnIdleWanderGotToMoveDest();
    goto 'WanderLoop';
Turn:


    TweenToWaiting(0.1200000);
    // End:0xA0
    if(FRand() < WanderPauseOdds)
    {
        TweenToWaiting(0.1200000);
        StopMoving();
        Sleep(WanderPauseDuration);
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    }
    SetTurn();
    FinishRotation(Destination);
    goto 'Moving';
    stop;            
}

defaultproperties
{
    WanderDistance=96.0000000
    WanderPauseOdds=0.4000000
    WanderPauseDuration=5.0000000
}