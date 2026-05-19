class FollowFlyingActor extends FollowActor
    config;

struct cFlyActorAnims
{
    var() name Idle;
    var() name Land;
    var() name Flap;
    var() name Coast;
    var() name WalkForward;
    var() name WalkBackward;
};

var() cFlyActorAnims FlyActorAnims;
var() float InitialFlapZSpeed;
var() float NormalFlapZSpeed;
var() float MaxFlyHeight;
var() float TerminalVelocity;
var() float TwoDFlyAccelRate;
var() float LaunchFlySpeed2d;
var() float MinFlySpeed2d;
var() float NormalFlySpeed2d;
var() float BoostFlySpeed2d;
var() float TurnRateMagnifier;
var float fFlapTimer;
var float fAutoFlapRate;
var bool bLastJumpKey;
var() float FlapAnimRate;

function Tick(float dtime)
{
    super.Tick(dtime);
    return;
}

state stateIdle
{
    function ProcessWalking(float dtime)
    {
        local Vector X, Y, Z;

        // End:0x7A
        if(bJump && (fFlapTimer >= (byte(1) / fAutoFlapRate)) || bLastJumpKey == false)
        {
            fFlapTimer = 0.0000000;
            Velocity = int(Rotation) * LaunchFlySpeed2d;
            Velocity.Z += InitialFlapZSpeed;
            SetPhysics(2);
            __NFUN_259__(FlyActorAnims.Flap, FlapAnimRate, 0.2000000);            
        }
        else
        {
            GetAxes(Rotation, X, Y, Z);
            Acceleration = aForward * X;
            // End:0xC9
            if(aForward > byte(10))
            {
                __NFUN_260__(FlyActorAnims.WalkForward, 1.0000000, 1.0000000);                
            }
            else
            {
                // End:0xF3
                if(aForward < byte(-10))
                {
                    __NFUN_260__(FlyActorAnims.WalkBackward, 1.0000000, 1.0000000);                    
                }
                else
                {
                    __NFUN_260__(FlyActorAnims.Idle, 1.0000000, 1.0000000);
                }
            }
        }
        return;
    }

    function ProcessFalling(float dtime)
    {
        local Vector X, Y, Z;
        local Actor HitActor;
        local Vector HitLocation, HitNormal;
        local float FlapAmount, DesiredSpeed, S;
        local Vector V;
        local Rotator R;
        local int diff;

        // End:0x135
        if(bJump && (fFlapTimer >= (byte(1) / fAutoFlapRate)) || bLastJumpKey == false)
        {
            fFlapTimer = 0.0000000;
            FlapAmount = 0.0000000;
            HitActor = Trace(HitLocation, HitNormal, Location - Vec(0.0000000, 0.0000000, MaxFlyHeight));
            // End:0xD1
            if((HitActor != none) && HitActor.__NFUN_303__('LevelInfo'))
            {
                FlapAmount = FClamp(VSize(HitLocation - Location) / MaxFlyHeight, 0.0000000, 1.0000000);
                FlapAmount = (-FlapAmount * FlapAmount) + byte(1);
            }
            FlapAmount *= ((-Velocity.Z / NormalFlapZSpeed) + byte(1));
            // End:0x106
            if(FlapAmount < byte(0))
            {
                FlapAmount = 0.0000000;
            }
            Velocity.Z += (FlapAmount * NormalFlapZSpeed);
            __NFUN_259__(FlyActorAnims.Flap, FlapAnimRate, 0.2000000);
        }
        // End:0x16A
        if(Velocity.Z < -TerminalVelocity)
        {
            Velocity.Z *= (-TerminalVelocity / Velocity.Z);
        }
        V = Velocity * vect(1.0000000, 1.0000000, 0.0000000);
        S = VSize(V);
        // End:0x1AD
        if(aForward > byte(10))
        {
            DesiredSpeed = BoostFlySpeed2d;            
        }
        else
        {
            // End:0x1CB
            if(aForward < byte(-10))
            {
                DesiredSpeed = MinFlySpeed2d;                
            }
            else
            {
                DesiredSpeed = NormalFlySpeed2d;
            }
        }
        // End:0x1FB
        if(S < DesiredSpeed)
        {
            S += (TwoDFlyAccelRate * dtime);            
        }
        else
        {
            // End:0x237
            if(S > DesiredSpeed)
            {
                S -= (TwoDFlyAccelRate * dtime);
                // End:0x237
                if(S < MinFlySpeed2d)
                {
                    S = MinFlySpeed2d;
                }
            }
        }
        // End:0x251
        if(S > BoostFlySpeed2d)
        {
            S = BoostFlySpeed2d;
        }
        R = Rotator(V);
        diff = RotationDir(R.Yaw, Rotation.Yaw);
        R.Yaw += bool((byte(diff) * TurnRateMagnifier) * dtime);
        R.Roll = Clamp(diff, -16000, 16000);
        V = int(R) * S;
        Velocity.X = V.X;
        Velocity.Y = V.Y;
        SetRotation(R);
        DesiredRotation = R;
        return;
    }

    function Landed(Vector HitNormal)
    {
        __NFUN_259__(FlyActorAnims.Land, 1.0000000, 1.0000000);
        return;
    }

    function AnimEnd()
    {
        // End:0x3E
        if((bool(Physics) == bool(1)) && AnimSequence == FlyActorAnims.Land)
        {
            __NFUN_260__(FlyActorAnims.Idle, 1.0000000, 0.5000000);            
        }
        else
        {
            // End:0x79
            if((bool(Physics) == bool(2)) && AnimSequence == FlyActorAnims.Flap)
            {
                __NFUN_260__(FlyActorAnims.Coast, 1.0000000, 1.0000000);
            }
        }
        return;
    }
    stop;
}

defaultproperties
{
    FlyActorAnims=()
    InitialFlapZSpeed=300.0000000
    NormalFlapZSpeed=250.0000000
    MaxFlyHeight=400.0000000
    TerminalVelocity=100.0000000
    TwoDFlyAccelRate=200.0000000
    LaunchFlySpeed2d=140.0000000
    MinFlySpeed2d=100.0000000
    NormalFlySpeed2d=200.0000000
    BoostFlySpeed2d=250.0000000
    TurnRateMagnifier=1.6000000
    fAutoFlapRate=2.0000000
    FlapAnimRate=1.0000000
    bAbleToFly=true
    vLookAtOffset=(X=0.0000000,Y=0.0000000,Z=30.0000000)
    fLookAtDistance=70.0000000
    fRotTightness=8.0000000
    fRotSpeed=6.0000000
    fCameraPitch=-1500.0000000
    fDelayTime=0.5000000
    GroundSpeed=20.0000000
    AirSpeed=120.0000000
    GroundWalkSpeed=20.0000000
    GroundRunSpeed=20.0000000
    Physics=2
    Mesh=none
    CollisionRadius=12.0000000
    CollisionHeight=10.0000000
}