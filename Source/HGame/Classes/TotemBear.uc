class TotemBear extends Totem
    config;

function Touch(Actor Other)
{
    super.Touch(Other);
    // End:0x55
    if(Other.__NFUN_303__('Kenai'))
    {
        // End:0x3B
        if(OnTouchFX != none)
        {
            Other.__NFUN_278__(OnTouchFX);
        }
        BearHero(Other).SetBearTotemAmount(1);
        Destroy();
        return;
    }
    return;
}

defaultproperties
{
    bRebirthingTotem=true
    OnTouchFX=Class'HPParticle.TotemPickedUp'
    ambientParticleClass=Class'HPParticle.Totem_Emit_eagle'
    ambientParticleOffset(0)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    ambientParticleOffset(1)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    soundPickup=Sound'HPSounds.Items.pickup_totem_Bear'
    bPickupOnTouch=false
    classStatusGroup=Class'HGame.StatusGroupBearTotemPower'
    classStatusItem=Class'HGame.StatusItemBearTotemPower'
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=12.0000000)
    Tag="TotemBear"
    Texture=Texture'HPParticle.hp_fx.General.GoldTotem_SKIN'
    Mesh=SkeletalMesh'HProps.skTotemBearMesh'
    DrawScale=2.0000000
    AmbientGlow=200
    bUnlit=true
    bMeshEnviroMap=true
    CollisionRadius=25.0000000
    CollisionHeight=20.0000000
}