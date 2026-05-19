class TotemDeer extends SpiritTotemIcon
    config;

defaultproperties
{
    TotemName="Deer"
    Id=1
    strDescriptionId="SpiritTotem_1"
    nameTextureBig="SpiritTotemDeerBigTexture"
    nameTextureSmall="SpiritTotemDeerSmallTexture"
    nameHighlightSmall="SpiritTotemDeerSmallTextureRO"
    nameTextureMissing="DeerMissing"
    strToolTip="mainmenu_52"
    descriptionSound="AllDialog.pc_tug_ScrtCave1_6"
    ambientParticleClass(0)=Class'HPParticle.Totem_Emit_eagle'
    ambientParticleClass(1)=Class'HPParticle.totem_emit_sparkle_gold'
    ambientParticleOffset(0)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    ambientParticleOffset(1)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=12.0000000)
    Tag="TotemDeer"
    Mesh=SkeletalMesh'HProps.skTotemDeerMesh'
    DrawScale=3.0000000
    AmbientGlow=200
    CollisionRadius=15.0000000
    CollisionHeight=30.0000000
}