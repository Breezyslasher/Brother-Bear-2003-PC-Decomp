class FollowWalkingActor extends FollowActor
    config;

struct cWalkActorAnims
{
    var() name Idle;
    var() name MoveStart;
    var() name MoveLoop;
    var() name MoveBackwards;
    var() name StartJump;
    var() name IdleJump;
    var() name EndJump;
};

var() cWalkActorAnims WalkActorAnims;
var float WalkAnimLeaveGround;
var float WalkAnimLandGround;
var float WalkAnimNumFrames;
var() float WalkAnimRate;
var() float GroundSpeedForwards;
var() float GroundSpeedBackwards;
var() float ExtraGravity;
var() float AirControlAccel;

state stateIdle
{Begin:

    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    __NFUN_260__(WalkActorAnims.Idle, 1.0000000, 0.2000000);
    stop;    
}

state StateMove
{
    function BeginState()
    {
        GroundSpeed = GroundSpeedForwards;
        __NFUN_260__(WalkActorAnims.MoveStart, WalkAnimRate, 0.2000000);
        return;
    }

    function AnimEnd()
    {
        // End:0x16
        if(aForward == byte(0))
        {
            GotoState('stateIdle');            
        }
        else
        {
            // End:0x2C
            if(aForward < byte(0))
            {
                GotoState('StateMoveBackwards');                
            }
            else
            {
                __NFUN_260__(WalkActorAnims.MoveLoop, WalkAnimRate, 0.2000000);
            }
        }
        return;
    }
    stop;
}

state StateMoveBackwards
{
    function BeginState()
    {
        GroundSpeed = GroundSpeedBackwards;
        __NFUN_260__(WalkActorAnims.MoveBackwards, 1.0000000, 0.2000000);
        return;
    }

    function AnimEnd()
    {
        // End:0x16
        if(aForward == byte(0))
        {
            GotoState('stateIdle');            
        }
        else
        {
            // End:0x2C
            if(aForward > byte(0))
            {
                GotoState('StateMove');                
            }
            else
            {
                __NFUN_260__(WalkActorAnims.MoveBackwards, 1.0000000, 0.2000000);
            }
        }
        return;
    }
    stop;
}

state stateJump
{
    function BeginState()
    {
        local Rotator Rot;

        return;
    }

    function Tick(float dtime)
    {
        local Rotator R;

        // End:0xB4
        if(bool(Physics) == bool(2))
        {
            Velocity.Z -= (ExtraGravity * dtime);
            R = Rotator(Velocity);
            R.Yaw += bool((dtime * byte(RotationDir(R.Yaw, Rotation.Yaw))) * AirControlAccel);
            R.Pitch = 0;
            Velocity = (Velocity * vect(0.0000000, 0.0000000, 1.0000000)) + ((int(R) * VSize2D(Velocity)) * vect(1.0000000, 1.0000000, 0.0000000));
        }
        DesiredRotation.Yaw = playerHero.Cam.Rotation.Yaw;
        return;
    }

    function AnimEnd()
    {
        // End:0x1B
        if(AnimSequence == WalkActorAnims.EndJump)
        {
            GotoState('stateIdle');
        }
        return;
    }

    function Landed(Vector HitNormal)
    {
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        bJump = false;
        // End:0x31
        if(aForward > byte(0))
        {
            GotoState('StateMove');            
        }
        else
        {
            // End:0x47
            if(aForward < byte(0))
            {
                GotoState('StateMoveBackwards');                
            }
            else
            {
                __NFUN_259__(WalkActorAnims.EndJump, 1.0000000, 0.1000000);
            }
        }
        return;
    }
Begin:

    Velocity = CalculateJumpVelocity(Rotation, Region.Zone.ZoneGravity.Z - ExtraGravity);
    SetPhysics(2);
Falling:


    __NFUN_260__(WalkActorAnims.IdleJump, 1.0000000, 0.9000000);
    bJump = false;
    stop;            
}

defaultproperties
{
    WalkActorAnims=()
    WalkAnimLeaveGround=8.0000000
    WalkAnimLandGround=24.0000000
    WalkAnimNumFrames=34.0000000
    WalkAnimRate=1.7500000
    GroundSpeedForwards=300.0000000
    GroundSpeedBackwards=150.0000000
    ExtraGravity=500.0000000
    AirControlAccel=2.0000000
    vLookAtOffset=(X=0.0000000,Y=0.0000000,Z=40.0000000)
    fLookAtDistance=130.0000000
    fRotTightness=8.0000000
    fRotSpeed=4.0000000
    fMoveTightness=20.0000000
    fCameraPitch=-1500.0000000
    fDelayTime=0.5000000
    fJumpForward=100.0000000
    fJumpUp=100.0000000
    AccelRate=5000.0000000
    Mesh=SkeletalMesh'HPModels.skRabbitMesh'
    DrawScale=0.6000000
    AmbientGlow=65
    CollisionRadius=15.0000000
    CollisionHeight=20.0000000
}