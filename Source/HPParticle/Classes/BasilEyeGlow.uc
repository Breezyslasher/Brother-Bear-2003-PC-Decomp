class BasilEyeGlow extends Game_FX;

var float GlowTime;
var float GlowTimeSpan;

function Trigger(Actor Other, Pawn EventInstigator)
{
    Glow(1.0000000);
    return;
}

function Glow(float Time)
{
    // End:0x2C
    if(Time > byte(0))
    {
        GlowTimeSpan = Time;
        GlowTime = 0.0000000;
        GotoState('stateGlow');        
    }
    else
    {
        EnableEmission(false);
        GotoState('stateIdle');
        return;
    }
    return;
}

auto state stateIdle
{    stop;
}

state stateGlow
{
    function BeginState()
    {
        EnableEmission(true);
        return;
    }

    function Tick(float dtime)
    {
        local float Scale;

        GlowTime += dtime;
        // End:0x26
        if(GlowTime >= GlowTimeSpan)
        {
            GlowTime = GlowTimeSpan;
        }
        Scale = 1.0000000 + ((GlowTime / GlowTimeSpan) * byte(50));
        ParticlesPerSec.Base = (default.ParticlesPerSec.Base * Scale) / byte(10);
        SourceHeight.Base = (default.SourceHeight.Base * Scale) / byte(4);
        SourceWidth.Base = (default.SourceWidth.Base * Scale) / byte(4);
        SourceDepth.Base = (default.SourceDepth.Base * Scale) / byte(4);
        SizeWidth.Base = default.SizeWidth.Base * Scale;
        SizeLength.Base = default.SizeLength.Base * Scale;
        return;
    }
    stop;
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
    bSystemRelative=true
    Textures=Texture'HPParticle.hp_fx.Particles.flare4'
    bEmit=false
}