class TotemEagle extends Totem
    config;

var() bool bNoClimb;
var() float FlyHeight;

event Touch(Actor Other)
{
    // End:0x8D
    if(!bDormant)
    {
        // End:0x8D
        if((Other != none) && Other.__NFUN_303__('Kenai'))
        {
            // End:0x83
            if(BearHero(Other).GetEagleTotemAmount() >= 100)
            {
                BearHero(Other).TransformToEagle(Rotation, bNoClimb, FlyHeight);
                BearHero(Other).SetEagleTotemAmount(0);                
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
    bNoClimb=true
    FlyHeight=160.0000000
    bRebirthingTotem=true
    TotemEffectClass=Class'HGame.TotemEagleEffect'
    ambientParticleClass=Class'HPParticle.Totem_Emit_eagle'
    ambientParticleOffset(0)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    ambientParticleOffset(1)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    soundPickup=Sound'HPSounds.Items.pickup_totem_eagle'
    bPickupOnTouch=false
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=12.0000000)
    Tag="TotemEagle"
    Mesh=SkeletalMesh'HProps.skTotemEagleMesh'
    DrawScale=3.0000000
    AmbientGlow=200
    CollisionRadius=15.0000000
    CollisionHeight=25.0000000
}