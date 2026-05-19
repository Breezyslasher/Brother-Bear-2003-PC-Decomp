class FollowActor extends HChar
    config;

var float aForward;
var float aStrafe;
var bool bAbleToFly;
var bool bJump;
var bool bCamTargetRelative;
var Vector vLookAtOffset;
var float fLookAtDistance;
var float fRotTightness;
var float fRotSpeed;
var float fMoveTightness;
var float fMoveSpeed;
var float fCameraPitch;
var float fDelayTime;
var float fJumpForward;
var float fJumpUp;
var Vector StartLocation;
var Rotator startRotation;
var(Sounds) Sound BeanSpawnSound[3];
var Class<GenericSpawner> BirdSpawnerClass;
var Class<GenericSpawner> RabbitSpawnerClass;

function Vector CalculateJumpVelocity(Rotator Rot, optional float Gravity)
{
    local Vector Vel;
    local float velForward, velUp, ZAccel, f;

    // End:0x1A
    if(Gravity != byte(0))
    {
        ZAccel = Gravity;        
    }
    else
    {
        ZAccel = Region.Zone.ZoneGravity.Z;
    }
    Vel.X = 0.0000000;
    Vel.Y = 0.0000000;
    Vel.Z = 0.0000000;
    // End:0x7A
    if(ZAccel >= byte(0))
    {
        return Vel;
    }
    // End:0x8C
    if(fJumpForward <= byte(0))
    {
        return Vel;
    }
    // End:0x9E
    if(fJumpUp <= byte(0))
    {
        return Vel;
    }
    f = Sqrt((-2.0000000 * ZAccel) * fJumpUp);
    velUp = f;
    velForward = fJumpForward / ((-2.0000000 * velUp) / ZAccel);
    Vel = int(Rot);
    Vel *= velForward;
    Vel.Z += velUp;
    return Vel;
    return;
}

function DestroyFollowActor(Actor Other)
{
    // End:0x0D
    if(Other != self)
    {
        return;
    }
    playerHero.TurnHarryToFollowActor(4096.0000000);
    playerHero.Cam.SetCameraMode(playerHero.Cam.11);
    playerHero.Cam.FollowCamActor = none;
    switch(Rand(3))
    {
        // End:0x8B
        case 0:
            __NFUN_278__(Class'HPParticle.Spawn_flash_1',,, Other.Location);
            // End:0xCD
            break;
        // End:0xAA
        case 1:
            __NFUN_278__(Class'HPParticle.Spawn_flash_2',,, Other.Location);
            // End:0xCD
            break;
        // End:0xCA
        case 2:
            __NFUN_278__(Class'HPParticle.Spawn_flash_3',,, Other.Location);
            // End:0xCD
            break;
        // End:0xFFFF
        default:
            break;
    }
    __NFUN_264__(BeanSpawnSound[Rand(3)]);
    SetCollision(false, false, false);
    // End:0x100
    if(bAbleToFly)
    {
        __NFUN_278__(BirdSpawnerClass,,, StartLocation, startRotation);        
    }
    else
    {
        __NFUN_278__(RabbitSpawnerClass,,, StartLocation, startRotation);
    }
    baseWand(playerHero.Weapon).StopChargingSpell();
    playerHero.HeroAnimType = 0;
    playerHero.PlayIdle();
    Other.Destroy();
    Other = none;
    return;
}

function SetCamFollowVariables(BaseCam Cam)
{
    Cam.CamSetFollow.vLookAtOffset = vLookAtOffset;
    Cam.CamSetFollow.fLookAtDistance = fLookAtDistance;
    Cam.CamSetFollow.fRotTightness = fRotTightness;
    Cam.CamSetFollow.fRotSpeed = fRotSpeed;
    Cam.CamSetFollow.fMoveTightness = fMoveTightness;
    Cam.CamSetFollow.fMoveSpeed = fMoveSpeed;
    return;
}

function Tick(float fTimeDelta)
{
    local Rotator Rot;

    super.Tick(fTimeDelta);
    // End:0x3F
    if(bool(playerHero.Cam.CameraMode) != bool(playerHero.Cam.10))
    {
        return;
    }
    Rot.Yaw = playerHero.Cam.Rotation.Yaw;
    Rot.Pitch = 0;
    Rot.Roll = 0;
    SetRotation(Rot);
    DesiredRotation = Rot;
    return;
}

auto state StateStart
{
    function OnEvent(name EventName)
    {
        GotoState('stateIdle');
        return;
    }

    function Tick(float dtime)
    {
        DesiredRotation.Yaw = playerHero.Cam.Rotation.Yaw;
        return;
    }
Begin:

    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    playerHero.Cam.FollowCamActor = self;
    playerHero.Cam.vCurrPosition = playerHero.Cam.Location;
    playerHero.Cam.rCurrRotation = playerHero.Cam.Rotation;
    playerHero.Cam.SetCameraMode(playerHero.Cam.12);
    bCamTargetRelative = playerHero.Cam.CamTarget.bRelative;
    playerHero.Cam.CamTarget.bRelative = true;
    playerHero.StopAiming();
    baseWand(playerHero.Weapon).StartChargingSpell(false, false);
    playerHero.HeroAnimChannel.GotoStateCasting(false);
    stop;                
}

defaultproperties
{
    bDespawnable=true
    DesiredSpeed=1.0000000
    SightRadius=400.0000000
}