class EffectsManager extends Actor
    notplaceable;

var() Class<ParticleFX> ParticleClass[3];
var() Vector ParticleOffset[3];
var() name AttachToBoneName[3];
var ParticleFX ParticleFX[3];
var() int bAlwaysPlay[3];
var() name OwnerCutName;
var() float ParticleFadeTime;
var int BONE_ROOT;
var int BONE_LEFT;
var int BONE_RIGHT;

function PreBeginPlay()
{
    super.PreBeginPlay();
    BONE_ROOT = 0;
    BONE_LEFT = 1;
    BONE_RIGHT = 2;
    return;
}

function PostBeginPlay()
{
    local Actor A;

    super.PostBeginPlay();
    // End:0x4B
    if(OwnerCutName != 'None')
    {
        // End:0x4A
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0x49
            if(A.CutName ~= string(OwnerCutName))
            {
                SetOwner(A);
                // End:0x4A
                break;
            }            
        }        
    }
    return;
}

function SetTheOwner(Actor o)
{
    SetOwner(o);
    return;
}

function LeftEffect()
{
    stopParticleFX(BONE_LEFT, ParticleFadeTime);
    PlayEffect(BONE_RIGHT);
    return;
}

function RightEffect()
{
    stopParticleFX(BONE_RIGHT, ParticleFadeTime);
    PlayEffect(BONE_LEFT);
    return;
}

function IdleEffect()
{
    stopParticleFX(BONE_LEFT, ParticleFadeTime);
    stopParticleFX(BONE_RIGHT, ParticleFadeTime);
    PlayEffect(BONE_ROOT);
    return;
}

function PlayEffect(int iEffect)
{
    playParticleFX(iEffect);
    return;
}

function KillEffect(int iEffect)
{
    killParticleFX(iEffect, ParticleFadeTime);
    return;
}

function StopEffect()
{
    stopParticleFX(BONE_LEFT, ParticleFadeTime);
    stopParticleFX(BONE_RIGHT, ParticleFadeTime);
    stopParticleFX(BONE_ROOT, ParticleFadeTime);
    return;
}

function playParticleFX(int iType)
{
    // End:0x55
    if(ParticleClass[iType] != none)
    {
        // End:0x2D
        if(ParticleFX[iType] == none)
        {
            CreateParticleFX(iType);
        }
        ParticleFX[iType].EnableEmission(true);
        ParticleFX[iType].__NFUN_573__();
    }
    return;
}

function CreateParticleFX(int iType)
{
    // End:0x13D
    if(ParticleClass[iType] != none)
    {
        // End:0x13D
        if(ParticleFX[iType] == none)
        {
            ParticleFX[iType] = ParticleFX(FancySpawn(ParticleClass[iType], Owner,, Owner.Location + ParticleOffset[iType]));
            ParticleFX[iType].SetRotation(ParticleClass[iType].default.Rotation);
            ParticleFX[iType].SetPhysics(11);
            // End:0xF3
            if(ParticleOffset[iType] != vect(0.0000000, 0.0000000, 0.0000000))
            {
                ParticleFX[iType].bTrailerPrePivot = true;
                ParticleFX[iType].PrePivot = ParticleOffset[iType];
            }
            // End:0x128
            if(AttachToBoneName[iType] != 'None')
            {
                ParticleFX[iType].AttachToOwner(AttachToBoneName[iType]);
            }
            ParticleFX[iType].SetupTrigger();
        }
    }
    return;
}

function stopParticleFX(int iType, float Time)
{
    // End:0x27
    if(ParticleFX[iType] != none)
    {
        ParticleFX[iType].EnableEmission(false);
    }
    return;
}

function killParticleFX(int iType, float Time)
{
    // End:0xC2
    if(ParticleFX[iType] != none)
    {
        // End:0xAD
        if(bool(ParticleFX[iType].DrawType) == bool(8))
        {
            ParticleFX[iType].ParticlesPerSec.Base = 0.0000000;
            ParticleFX[iType].Lifetime.Base = 0.0000000;
            // End:0x90
            if(Time == 0.0000000)
            {
                ParticleFX[iType].Destroy();                
            }
            else
            {
                ParticleFX[iType].LifeSpan = Time;
            }            
        }
        else
        {
            ParticleFX[iType].Shutdown();
        }
    }
    ParticleFX[iType] = none;
    return;
}

function Timer()
{
    return;
}

function Shutdown()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x43 [Loop If]
    if(I < 2)
    {
        // End:0x39
        if(ParticleFX[I] != none)
        {
            ParticleFX[I].Shutdown();
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

event Destroyed()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x43 [Loop If]
    if(I < 2)
    {
        // End:0x39
        if(ParticleFX[I] != none)
        {
            ParticleFX[I].Shutdown();
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    super.Destroyed();
    return;
}

defaultproperties
{
    ParticleClass(0)=Class'HPParticle.WaterTurbulence_BowWave'
    ParticleClass(1)=Class'HPParticle.WaterTurbulence_Rapids'
    ParticleClass(2)=Class'HPParticle.WaterTurbulence_Rapids'
    AttachToBoneName(0)="Body_Root"
    AttachToBoneName(1)="Body_FLFoot"
    AttachToBoneName(2)="Body_FRFoot"
    ParticleFadeTime=2.0000000
    bHidden=true
}