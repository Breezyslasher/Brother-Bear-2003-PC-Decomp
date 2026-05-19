class TotemBeaver extends SpiritTotemIcon
    config;

defaultproperties
{
    TotemName="Beaver"
    Id=6
    strDescriptionId="SpiritTotem_6"
    nameTextureBig="SpiritTotemBeaverBigTexture"
    nameTextureSmall="SpiritTotemBeaverSmallTexture"
    nameHighlightSmall="SpiritTotemBeaverSmallTextureRO"
    nameTextureMissing="BeaverMissing"
    strToolTip="mainmenu_57"
    descriptionSound="AllDialog.pc_tug_ScrtCave1_22"
    ambientParticleClass(0)=Class'HPParticle.Totem_Emit_eagle'
    ambientParticleClass(1)=Class'HPParticle.totem_emit_sparkle_gold'
    ambientParticleOffset(0)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    ambientParticleOffset(1)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=12.0000000)
    Tag="TotemBeaver"
    Mesh=SkeletalMesh'HProps.skTotemBeaverMesh'
    DrawScale=3.0000000
    AmbientGlow=200
    CollisionRadius=15.0000000
    CollisionHeight=30.0000000
}