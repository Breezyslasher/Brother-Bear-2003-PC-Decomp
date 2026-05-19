class Bird extends AmbientCreatures
    config;

var() name GoalTag;
var Actor GoalActor;
var() float CircleRadius;
var float angle;
var Vector CircleCenter;
var() bool bCircle;
var() bool bDoNothingAtStart;
var() Sound CallSound;
var() bool bDestroyOnGoalReach;

function PreBeginPlay()
{
    super(Creatures).PreBeginPlay();
    CircleCenter = Location;
    // End:0x4C
    if(GoalTag != 'None')
    {
        AirSpeed = 2.0000000 * AirSpeed;
        // End:0x4B
        foreach AllActors(Class'Engine.Actor', GoalActor, GoalTag)
        {
            // End:0x4B
            break;            
        }        
    }
    return;
}

function PostBeginPlay()
{
    SetPhysics(0);
    return;
}

function PlayCall()
{
    // End:0x2F
    if(CallSound != none)
    {
        __NFUN_264__(CallSound,, 1.0000000 + FRand(),,, 1.0000000 + (0.7000000 * FRand()));
    }
    return;
}

function WhatToDoNext()
{
    // End:0x0E
    if(bDoNothingAtStart)
    {
        return;        
    }
    else
    {
        // End:0x21
        if(bCircle)
        {
            GotoState('circle');            
        }
        else
        {
            // End:0x36
            if(GoalActor != none)
            {
                GotoState('movetogoal');                
            }
            else
            {
                GotoState('Meander');
            }
        }
    }
    return;
}

auto state Startup
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        LogInternal((string(self) $ " TRIGGERED BY: ") $ string(Other));
        // End:0x31
        if(GoalActor != none)
        {
            GotoState('movetogoal');
        }
        return;
    }
Begin:

    // End:0x11
    if(GoalActor == none)
    {
        WhatToDoNext();
    }
    stop;        
}

state Meander
{
    singular function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x5F
        if(NewZone.bWaterZone || NewZone.bPainZone)
        {
            SetLocation(OldLocation);
            Velocity = vect(0.0000000, 0.0000000, 0.0000000);
            Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
            MoveTimer = -1.0000000;
        }
        return;
    }
Begin:

    SetPhysics(4);
wander:


    // End:0x17
    if(FRand() < 0.2000000)
    {
        PlayCall();
    }
    Destination = CircleCenter + ((FRand() * CircleRadius) * VRand());
    // End:0x66
    if(Abs(Destination.Z - CircleCenter.Z) > byte(200))
    {
        Destination.Z = CircleCenter.Z;
    }
    // End:0x9E
    if((Destination.Z >= Location.Z) || FRand() < 0.5000000)
    {
        __NFUN_260__('Fly',, 0.1200000);        
    }
    else
    {
        __NFUN_260__('glide',, 0.1200000);
    }
    MoveTo(Destination);
    goto 'wander';
    stop;    
}

state movetogoal
{
    function HitWall(Vector HitNormal, Actor Wall)
    {
        return;
    }
Begin:

    SetPhysics(4);
wander:


    // End:0x17
    if(FRand() < 0.5000000)
    {
        PlayCall();
    }
    __NFUN_260__('Fly', 2.0000000);
    MoveTo(GoalActor.Location);
    // End:0x44
    if(bDestroyOnGoalReach)
    {
        Destroy();        
    }
    else
    {
        // End:0x6D
        if(VSize(Location - GoalActor.Location) < byte(100))
        {
            GotoState('circle');            
        }
        else
        {
            goto 'wander';
        }
    }
    stop;                
}

state circle
{
    singular function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x5F
        if(NewZone.bWaterZone || NewZone.bPainZone)
        {
            SetLocation(OldLocation);
            Velocity = vect(0.0000000, 0.0000000, 0.0000000);
            Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
            MoveTimer = -1.0000000;
        }
        return;
    }
Begin:

    SetPhysics(4);
    CircleCenter = Location;
wander:


    // End:0x2D
    if(FRand() < 0.2000000)
    {
        __NFUN_260__('glide');
        PlayCall();        
    }
    else
    {
        __NFUN_260__('Fly');
    }
    angle += 1.0484000;
    Destination.X = CircleCenter.X - (CircleRadius * Sin(angle));
    Destination.Y = CircleCenter.Y + (CircleRadius * Cos(angle));
    Destination.Z = (CircleCenter.Z + (byte(30) * FRand())) - byte(15);
    MoveTo(Destination);
    goto 'wander';
    stop;            
}

state Dying
{
    function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
    {
        Destroy();
        return;
    }

    function Landed(Vector HitNormal)
    {
        local Rotator NewRot;

        NewRot = Rotation;
        NewRot.Pitch = 0;
        NewRot.Roll = 0;
        // End:0x3F
        if(FRand() < 0.5000000)
        {
            __NFUN_294__('Land', 0.2000000);            
        }
        else
        {
            __NFUN_294__('Land', 0.2000000);
        }
        SetRotation(NewRot);
        SetPhysics(0);
        SetTimer(2.0000000, true);
        return;
    }

    function Timer()
    {
        // End:0x0B
        if(!PlayerCanSeeMe())
        {
            Destroy();
        }
        return;
    }
Begin:

    SetPhysics(2);
    Sleep(10.0000000);
    Timer();
    stop;                
}

state SCATTER
{Begin:

    RotationRate.Yaw = 20000;
    RotationRate.Pitch = 20000;
    SetPhysics(4);
    __NFUN_294__('takeOff', 0.1200000);
    __NFUN_259__('Fly');
    MoveTo(Destination);
    StopMoving();
    GotoState('circle');
    LogInternal(string(self) $ "Going to Circle state");
    stop;            
}

defaultproperties
{
    CircleRadius=200.0000000
    ShadowClass=none
    AirSpeed=300.0000000
    AccelRate=800.0000000
    SightRadius=2000.0000000
    Health=17
    IdleAnimName="Fly"
    WalkAnimName="Fly"
    RunAnimName="Fly"
    Physics=0
    Mesh=SkeletalMesh'HPModels.skCrowMesh'
    CollisionRadius=13.0000000
    CollisionHeight=18.0000000
    RotationRate=(Pitch=12000,Yaw=20000,Roll=12000)
}