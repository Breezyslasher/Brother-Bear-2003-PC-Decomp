class RamFlowerPickup extends BearsPickups
    config;

defaultproperties
{
    soundPickup=Sound'HPSounds.Events.pkup_flower'
    classStatusGroup=Class'HGame.StatusGroupRamFlower'
    classStatusItem=Class'HGame.StatusItemRamFlower'
    Tag="RamFlowerPickup"
    Mesh=SkeletalMesh'HProps.skRamFlowerPickupMesh'
    DrawScale=3.0000000
    AmbientGlow=125
    CollisionRadius=15.0000000
    CollisionHeight=52.0000000
    bCollideWorld=true
    bBlockActors=false
    bBlockPlayers=false
    bBlockCamera=false
}