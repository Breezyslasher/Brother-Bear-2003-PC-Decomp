class BearsPickups extends HProp
    config;

var() bool bKodaCanTake;
var() name PickupEvent;
var() Class<ParticleFX> ambientParticleClass[2];
var() Vector ambientParticleOffset[2];
var ParticleFX ambientParticleFX[2];
var Actor NewOwner;

function PreGamePlayActivate()
{
    super.PreGamePlayActivate();
    CreateAmbientParticleFX();
    return;
}

function PreGamePlayDeactivate()
{
    super.PreGamePlayDeactivate();
    killAmbientParticleFX(0.0000000);
    return;
}

function PreBeginPlay()
{
    super.PreBeginPlay();
    return;
}

function PostBeginPlay()
{
    // End:0x1A
    if(PickupEvent != 'None')
    {
        EventToSendOnPickup = PickupEvent;
    }
    super(HPawn).PostBeginPlay();
    return;
}

function StatusManagerPickUp()
{
    // End:0x2F
    if(NewOwner.__NFUN_303__('Koda') && NewOwner.GetStateName() == 'StateAttachedToTarget')
    {        
    }
    else
    {
        playerHero.managerStatus_PickupItem(self);
    }
    return;
}

function CreateAmbientParticleFX()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x105 [Loop If]
    if(I < 2)
    {
        // End:0xFB
        if(ambientParticleClass[I] != none)
        {
            ambientParticleFX[I] = ParticleFX(FancySpawn(ambientParticleClass[I], self, ambientParticleClass[I].default.Tag, Location + ambientParticleOffset[I]));
            ambientParticleFX[I].SetRotation(ambientParticleClass[I].default.Rotation);
            ambientParticleFX[I].SetPhysics(11);
            // End:0xFB
            if(ambientParticleOffset[I] != vect(0.0000000, 0.0000000, 0.0000000))
            {
                ambientParticleFX[I].bTrailerPrePivot = true;
                ambientParticleFX[I].PrePivot = ambientParticleOffset[I];
            }
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function killAmbientParticleFX(float Time)
{
    local int I;

    I = 0;
    J0x07:

    // End:0xAA [Loop If]
    if(I < 2)
    {
        // End:0xA0
        if(ambientParticleFX[I] != none)
        {
            ambientParticleFX[I].ParticlesPerSec.Base = 0.0000000;
            ambientParticleFX[I].Lifetime.Base = 0.0000000;
            // End:0x86
            if(Time == 0.0000000)
            {
                ambientParticleFX[I].Destroy();
                // [Explicit Continue]
                goto J0xA0;
            }
            ambientParticleFX[I].LifeSpan = Time;
        }
        J0xA0:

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
        if(ambientParticleFX[I] != none)
        {
            ambientParticleFX[I].Shutdown();
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    super(HPawn).Destroyed();
    return;
}

event Touch(Actor Other)
{
    // End:0x48
    if(CanPickupNow(Other))
    {
        NewOwner = Other;
        DoPickupProp();
        // End:0x48
        if(Other.__NFUN_303__('BearHero'))
        {
            BearHero(Other).PickedUp(self);
        }
    }
    return;
}

function bool CanPickupNow(Actor Other)
{
    // End:0x26
    if(Other.__NFUN_303__('Koda') && !bKodaCanTake)
    {
        return false;        
    }
    else
    {
        return super.CanPickupNow(Other);
    }
    return;
}

defaultproperties
{
    bPickupOnTouch=true
    TransientSoundRadius=50000.0000000
}