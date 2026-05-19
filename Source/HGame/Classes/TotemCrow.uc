class TotemCrow extends Totem
    config;

var() name crowEvent;

event Touch(Actor Other)
{
    // End:0x9A
    if(!bDormant)
    {
        // End:0x9A
        if((Other != none) && Other.__NFUN_303__('Kenai'))
        {
            // End:0x90
            if(BearHero(Other).GetCrowTotemAmount() >= 100)
            {
                __NFUN_264__(soundPickup);
                // End:0x6B
                if(OnTouchFX != none)
                {
                    Other.__NFUN_278__(OnTouchFX);
                }
                BearHero(Other).SetCrowTotemAmount(0);
                TriggerEvent(crowEvent, none, none);                
            }
            else
            {
                __NFUN_264__(Sound'HPSounds.Events.use_totem_fail');
                return;
            }
        }
    }
    super.Touch(Other);
    return;
}

defaultproperties
{
    bRebirthingTotem=true
    TotemEffectClass=Class'HGame.TotemCrowEffect'
    ambientParticleClass=Class'HPParticle.Totem_Emit_eagle'
    ambientParticleOffset(0)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    ambientParticleOffset(1)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    soundPickup=Sound'HPSounds.Items.pickup_totem_crow'
    bPickupOnTouch=false
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=12.0000000)
    Tag="TotemCrow"
    Mesh=SkeletalMesh'HProps.skTotemCrowMesh'
    DrawScale=3.0000000
    AmbientGlow=200
    CollisionRadius=15.0000000
    CollisionHeight=30.0000000
}