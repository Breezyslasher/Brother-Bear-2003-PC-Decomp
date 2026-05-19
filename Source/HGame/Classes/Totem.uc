class Totem extends BearsPickups
    config;

var FadeActorController FA;
var bool bDormant;
var() bool bRebirthingTotem;
var() float fFadeTime;
var() float fDormantTimeMin;
var() float fDormantTimeMax;
var() Class<TotemEffects> TotemEffectClass;
var() Class<ParticleFX> OnTouchFX;
var TotemEffects MyTotemEffect;
var Sound SavedAmbientSound;

event Touch(Actor Other)
{
    // End:0xD1
    if(bRebirthingTotem && !bDormant)
    {
        // End:0xD1
        if((Other != none) && Other.__NFUN_303__('Kenai'))
        {
            __NFUN_264__(soundPickup);
            // End:0x5B
            if(OnTouchFX != none)
            {
                Other.__NFUN_278__(OnTouchFX);
            }
            bDormant = true;
            bClickableHPawn = false;
            FA = __NFUN_278__(Class'HGame.FadeActorController');
            FA.Init(self, 0.0000000, fFadeTime);
            killAmbientParticleFX(fFadeTime);
            AmbientSound = none;
            // End:0xC8
            if(fDormantTimeMin != fDormantTimeMax)
            {
                SetTimer(__NFUN_1033__(fDormantTimeMin, fDormantTimeMax), false);                
            }
            else
            {
                SetTimer(fDormantTimeMin, false);
            }
        }
    }
    return;
}

function Timer()
{
    // End:0xA5
    if(!PlayerCanSeeMe())
    {
        // End:0xA2
        if(bDormant)
        {
            LogInternal("TotemEagle tick default.Opacity " $ string(default.Opacity));
            bDormant = false;
            FA = __NFUN_278__(Class'HGame.FadeActorController');
            FA.Init(self, default.Opacity, fFadeTime);
            AmbientSound = default.AmbientSound;
            CreateAmbientParticleFX();
            bClickableHPawn = true;
            // End:0xA2
            if(MyTotemEffect != none)
            {
                MyTotemEffect.bHidden = false;
            }
        }        
    }
    else
    {
        SetTimer(5.0000000, false);
    }
    return;
}

function ActivateTotemEffect()
{
    // End:0x25
    if(MyTotemEffect == none)
    {
        MyTotemEffect = __NFUN_278__(TotemEffectClass, self,, Location, Rotation);
    }
    // End:0x3F
    if(bDormant)
    {
        MyTotemEffect.bHidden = true;
    }
    MyTotemEffect.RotationRate = RotationRate;
    MyTotemEffect.SetPhysics(0);
    MyTotemEffect.bFixedRotationDir = true;
    MyTotemEffect.bRotateToDesired = false;
    return;
}

function DeactivateTotemEffect()
{
    // End:0x1E
    if(MyTotemEffect != none)
    {
        MyTotemEffect.Destroy();
        MyTotemEffect = none;
    }
    return;
}

function DoBob()
{
    super(HProp).DoBob();
    // End:0x25
    if(MyTotemEffect != none)
    {
        MyTotemEffect.PrePivot = PrePivot;
    }
    return;
}

defaultproperties
{
    fFadeTime=8.0000000
    fDormantTimeMin=20.0000000
    fDormantTimeMax=40.0000000
    ambientParticleClass(1)=Class'HPParticle.totem_emit_sparkle'
    soundPickup=Sound'HPSounds.Items.pkup_totem'
    EventToSendOnPickup="JellyBeanPickupEvent"
    classStatusGroup=Class'HGame.StatusGroupJellybeans'
    classStatusItem=Class'HGame.StatusItemJellybeans'
    bBob=true
    bRotate=true
    rRotationRate=(Pitch=0,Yaw=20000,Roll=0)
    bInterestActor=true
    bSpecialPawn=true
    AmbientSound=Sound'HPSounds.Events.totem_ambient_loop1'
    SoundRadius=5000.0000000
    SoundVolume=4.0000000
    TransientSoundVolume=4.0000000
    TransientSoundRadius=5000.0000000
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
    bBlockCamera=false
}