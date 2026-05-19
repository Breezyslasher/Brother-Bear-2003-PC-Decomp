class Skurge_react extends AllSpellCast_FX;

function PreBeginPlay()
{
    super(Emitter).PreBeginPlay();
    SetRotation(DesiredRotation);
    return;
}

defaultproperties
{
    ParticlesPerSec=()
    SourceWidth=()
    SourceHeight=()
    SourceDepth=()
    bSteadyState=true
    Speed=()
    Lifetime=()
    ColorStart=()
    ColorEnd=()
    SizeWidth=()
    SizeLength=()
    SizeEndScale=()
    SpinRate=()
    Chaos=2.0000000
    Damping=0.5000000
    GravityModifier=0.0500000
    Textures=Texture'HPParticle.hp_fx.Particles.Smoke4'
    Rotation=(Pitch=16352,Yaw=0,Roll=0)
    bFixedRotationDir=true
    bRotateToDesired=true
}