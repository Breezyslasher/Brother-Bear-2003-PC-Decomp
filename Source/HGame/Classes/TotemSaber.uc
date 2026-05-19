class TotemSaber extends Totem
    config;

function Touch(Actor Other)
{
    super.Touch(Other);
    // End:0x5D
    if(Other.__NFUN_303__('Kenai'))
    {
        __NFUN_264__(soundPickup);
        // End:0x43
        if(OnTouchFX != none)
        {
            Other.__NFUN_278__(OnTouchFX);
        }
        BearHero(Other).SetTigerTotemAmount(1);
        Destroy();
        return;
    }
    return;
}

defaultproperties
{
    OnTouchFX=Class'HPParticle.TotemPickedUp'
    ambientParticleClass=Class'HPParticle.Totem_Emit_eagle'
    ambientParticleOffset(0)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    ambientParticleOffset(1)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    soundPickup=Sound'HPSounds.Items.pickup_totem_SabertoothTiger'
    classStatusGroup=Class'HGame.StatusGroupTIgerTotemPower'
    classStatusItem=Class'HGame.StatusItemTigerTotemPower'
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=12.0000000)
    Tag="TotemSaber"
    Texture=Texture'HPParticle.hp_fx.General.GoldTotem_SKIN'
    Mesh=SkeletalMesh'HProps.skTotemSaberMesh'
    DrawScale=2.0000000
    AmbientGlow=200
    bUnlit=true
    bMeshEnviroMap=true
    CollisionRadius=20.0000000
    CollisionHeight=20.0000000
}