class ParticleFX extends Emitter
    native
    notplaceable;

enum EParticlePrimitive
{
    PPRIM_Line,                     // 0
    PPRIM_Billboard,                // 1
    PPRIM_Liquid,                   // 2
    PPRIM_Shard,                    // 3
    PPRIM_TriTube                   // 4
};

enum EDistributionType
{
    DIST_Random,                    // 0
    DIST_Uniform,                   // 1
    DIST_OwnerMesh                  // 2
};

struct FloatParams
{
    var() float Base;
    var() float Rand;
};

struct ColorParams
{
    var() Color Base;
    var() Color Rand;
};

struct ParticleParams
{
    var Vector Position;
    var Vector Velocity;
    var float Lifetime;
    var float Alpha;
    var Color Color;
    var float Width;
    var float Length;
    var float DripTimer;
    var float SpinRate;
};

var(PS_Emission) FloatParams ParticlesPerSec;
var(PS_Emission) FloatParams SourceWidth;
var(PS_Emission) FloatParams SourceHeight;
var(PS_Emission) FloatParams SourceDepth;
var(PS_Emission) FloatParams Period;
var(PS_Emission) FloatParams Decay;
var(PS_Emission) FloatParams AngularSpreadWidth;
var(PS_Emission) FloatParams AngularSpreadHeight;
var(PS_Emission) bool bSteadyState;
var(PS_Emission) bool bPrime;
var(PS_Movement) FloatParams Speed;
var(PS_Movement) FloatParams Lifetime;
var(PS_Appearance) ColorParams ColorStart;
var(PS_Appearance) ColorParams ColorEnd;
var(PS_Appearance) FloatParams AlphaStart;
var(PS_Appearance) FloatParams AlphaEnd;
var(PS_Appearance) FloatParams SizeWidth;
var(PS_Appearance) FloatParams SizeLength;
var(PS_Appearance) FloatParams SizeEndScale;
var(PS_Appearance) FloatParams SpinRate;
var(PS_Appearance) FloatParams DripTime;
var(PS_Movement) bool bUpdate;
var(PS_Movement) bool bVelocityRelative;
var(PS_Movement) bool bSystemRelative;
var(PS_Appearance) float ParentBlend;
var transient float LOD;
var(PS_Appearance) float AlphaDelay;
var(PS_Appearance) float ColorDelay;
var(PS_Appearance) float SizeDelay;
var(PS_Appearance) float AlphaGrowPeriod;
var(PS_Appearance) float SizeGrowPeriod;
var(PS_Movement) float Chaos;
var(PS_Movement) float ChaosDelay;
var(PS_Movement) float Elasticity;
var(PS_Movement) Vector Attraction;
var(PS_Movement) float Damping;
var(PS_Emission) ParticleFX.EDistributionType Distribution;
var(PS_Emission) Gesture Pattern;
var(PS_Movement) float WindModifier;
var(PS_Movement) bool bWindPerParticle;
var(PS_Movement) float GravityModifier;
var(PS_Movement) Vector Gravity;
var(PS_Emission) int ParticlesAlive;
var(PS_Emission) int ParticlesMax;
var(PS_Appearance) Texture Textures[5];
var(PS_Appearance) Texture ColorPalette;
var(PS_Appearance) ParticleFX.EParticlePrimitive RenderPrimitive;
var transient ParticleList ParticleList;
var float EmitDelay;
var Vector LastUpdateLocation;
var Vector LastEmitLocation;
var Rotator LastUpdateRotation;
var float EmissionResidue;
var float Age;
var transient float ElapsedTime;
var int ParticlesEmitted;
var transient Plane LightColor;
var transient int CurrentPriorityTag;
var bool bShellOnly;
var(PS_Emission) bool bEmit;
var() bool bRespondToTrigger;
var() bool bStartDisabled;
var() float fParticleFadeOutTime;
var() bool bConverted;
var int PrevDrawType;

function EnableEmission(bool B)
{
    local int I;

    // End:0x4A
    if(bool(DrawType) == bool(8))
    {
        // End:0x3A
        if(!bEmit && B)
        {
            Age = 0.0000000;
            ElapsedTime = 0.0000000;
        }
        bEmit = B;        
    }
    else
    {
        I = 0;
        J0x51:

        // End:0xC9 [Loop If]
        if(I < 4)
        {
            // End:0xBF
            if(GeneralInfo[I].MaxParticles > 0)
            {
                // End:0xA5
                if(LocalInfo[I].Disabled && B)
                {
                    LocalInfo[I].Disabled = false;
                }
                LocalInfo[I].Disabled = !B;
            }
            I++;
            // [Loop Continue]
            goto J0x51;
        }
    }
    return;
}

function SetupTrigger()
{
    local int I;

    AutoDestroy = false;
    I = 0;
    J0x0F:

    // End:0xE3 [Loop If]
    if(I < 4)
    {
        // End:0xD9
        if(GeneralInfo[I].MaxParticles > 0)
        {
            LocalInfo[I].AutoDestroy = false;
            TriggerInfo[I].TriggerDisabled = false;
            TriggerInfo[I].ResetOnTrigger = true;
            TriggerInfo[I].SpawnOnTriggerRange.Min = byte(GeneralInfo[I].MaxParticles);
            TriggerInfo[I].SpawnOnTriggerRange.Max = byte(GeneralInfo[I].MaxParticles);
            TriggerInfo[I].SpawnOnTriggerPPS = SpawningInfo[I].InitialParticlesPerSecond;
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    return;
}

function Shutdown()
{
    local int I;

    // End:0x2D
    if(bool(DrawType) == bool(8))
    {
        // End:0x1F
        if(ParticlesEmitted == 0)
        {
            Destroy();            
        }
        else
        {
            ParticlesMax = ParticlesEmitted;
        }        
    }
    else
    {
        I = 0;
        J0x34:

        // End:0x86 [Loop If]
        if(I < 4)
        {
            // End:0x7C
            if(GeneralInfo[I].MaxParticles > 0)
            {
                LocalInfo[I].AutoReset = false;
                LocalInfo[I].AutoDestroy = true;
            }
            I++;
            // [Loop Continue]
            goto J0x34;
        }
        AutoReset = false;
        AutoDestroy = true;
        Destroy();
    }
    return;
}

// Export UParticleFX::execNumParticles(FFrame&, void* const)
native(431) final function int NumParticles();

// Export UParticleFX::execAddParticle(FFrame&, void* const)
native(432) final function bool AddParticle(int Id, Vector Loc);

// Export UParticleFX::execGetParticleParams(FFrame&, void* const)
native(433) final function bool GetParticleParams(int Id, ParticleParams Params);

// Export UParticleFX::execSetParticleParams(FFrame&, void* const)
native(434) final function bool SetParticleParams(int Id, ParticleParams Params);

// Export UParticleFX::execRecomputeDeltas(FFrame&, void* const)
native(435) final function bool RecomputeDeltas(int Id);

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, targetName;
    local Actor TempActor;
    local Sound tempSound;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x47
    if(sActualCommand ~= "EnableEmission")
    {
        EnableEmission(true);
        CutCue(cue);
        return true;        
    }
    else
    {
        // End:0x79
        if(sActualCommand ~= "DisableEmission")
        {
            EnableEmission(false);
            CutCue(cue);
            return true;            
        }
        else
        {
            // End:0xA3
            if((sActualCommand ~= "Capture") || sActualCommand ~= "Release")
            {
                return true;
            }
        }
    }
    return super(Actor).CutCommand(Command, cue, bFastFlag);
    return;
}

function PostBeginPlay()
{
    super(Actor).PostBeginPlay();
    // End:0x16
    if(bStartDisabled)
    {
        EnableEmission(false);
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x0F
    if(bRespondToTrigger)
    {
        ToggleParticlesOnOff();
    }
    return;
}

function ToggleParticlesOnOff()
{
    local bool bTurnOff;

    // End:0x3C
    if(bool(DrawType) == bool(8))
    {
        bTurnOff = bEmit;
        // End:0x32
        if(bTurnOff)
        {
            SlowlyKillParticleFX(fParticleFadeOutTime);            
        }
        else
        {
            EnableEmission(true);
        }        
    }
    else
    {
        // End:0x82
        if(GeneralInfo[0].MaxParticles > 0)
        {
            bTurnOff = !LocalInfo[0].Disabled;
            // End:0x7B
            if(bTurnOff)
            {
                SlowlyKillParticleFX(fParticleFadeOutTime);                
            }
            else
            {
                EnableEmission(true);
            }
        }
    }
    return;
}

function SlowlyKillParticleFX(float Time)
{
    // End:0x55
    if(bool(DrawType) == bool(8))
    {
        ParticlesPerSec.Base = 0.0000000;
        Lifetime.Base = 0.0000000;
        // End:0x47
        if(Time == 0.0000000)
        {
            EnableEmission(false);            
        }
        else
        {
            LifeSpan = Time;
        }        
    }
    else
    {
        EnableEmission(false);
    }
    return;
}

defaultproperties
{
    ParticlesPerSec=()
    SourceWidth=()
    SourceHeight=()
    AngularSpreadWidth=()
    AngularSpreadHeight=()
    Speed=()
    Lifetime=()
    ColorStart=()
    ColorEnd=()
    AlphaStart=()
    SizeWidth=()
    SizeLength=()
    SizeEndScale=()
    bUpdate=true
    Textures=Texture'Engine.Particle'
    RenderPrimitive=1
    bEmit=true
    RemoteRole=2
    Rotation=(Pitch=16464,Yaw=0,Roll=0)
    bDirectional=true
    DrawType=8
    Style=3
    DesiredRotation=(Pitch=16464,Yaw=0,Roll=0)
}