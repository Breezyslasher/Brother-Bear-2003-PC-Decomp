class AmbientBugs_Butterfly extends Game_FX;

var float FrightenedTime;
var bool bFrightened;

function ReactToRoar(optional Pawn Roarer)
{
    // End:0x11
    if(!bFrightened)
    {
        Scatter();
    }
    return;
}

function RestoreBehavior()
{
    bFrightened = false;
    Speed.Base = default.Speed.Base;
    SpinRate.Base = default.SpinRate.Base;
    Gravity.Z = default.Gravity.Z;
    Attraction = default.Attraction;
    Chaos = default.Chaos;
    FrightenedTime = 0.0000000;
    return;
}

function Scatter()
{
    Speed.Base = 500.0000000;
    SpinRate.Base = 500.0000000;
    Gravity.Z = default.Gravity.Z * byte(60);
    Attraction = vect(1.0000000, 1.0000000, 5.0000000);
    Chaos = default.Chaos * byte(10);
    bFrightened = true;
    return;
}

function Tick(float DeltaTime)
{
    // End:0x46
    if(bFrightened)
    {
        // End:0x27
        if(FrightenedTime < 5.0000000)
        {
            FrightenedTime += DeltaTime;            
        }
        else
        {
            // End:0x46
            if(Speed.Base != default.Speed.Base)
            {
                RestoreBehavior();
            }
        }
    }
    return;
}

defaultproperties
{
    ParticlesPerSec=()
    SourceWidth=()
    SourceHeight=()
    SourceDepth=()
    AngularSpreadWidth=()
    AngularSpreadHeight=()
    bSteadyState=true
    Speed=()
    Lifetime=()
    ColorStart=()
    ColorEnd=()
    SizeWidth=()
    SizeLength=()
    SizeEndScale=()
    SpinRate=()
    SizeDelay=14.0000000
    SizeGrowPeriod=0.5833333
    Chaos=10.0000000
    Elasticity=1.0000000
    Attraction=(X=0.1250000,Y=0.1250000,Z=0.2500000)
    Damping=1.0000000
    Gravity=(X=0.0000000,Y=0.0000000,Z=0.2500000)
    ParticlesAlive=8
    Textures=Texture'HPParticle.hp_fx.Bugs.butt_a00'
    bConverted=true
    AccelerationInfo=()
    CollisionInfo=()
    ColorInfo=()
    GeneralInfo=()
    LocalInfo=()
    LocationInfo=()
    SizeInfo(0)=()
    SizeInfo(1)=()
    SizeInfo(2)=()
    SizeInfo(3)=()
    RotationInfo=()
    VelocityInfo=()
    SpawningInfo=()
    TextureInfo=()
    TimeInfo=()
    TriggerInfo=()
    SpriteInfo=()
    AutoReset=true
    bHighDetail=true
    Tag="AmbientBugs_Butterfly"
    Rotation=(Pitch=48995,Yaw=0,Roll=0)
    DrawType=9
    Style=2
    AmbientGlow=32
    DesiredRotation=(Pitch=0,Yaw=0,Roll=0)
}