class SpeedBoost extends BearsPickups
    config;

event Touch(Actor Other)
{
    LogInternal((("touch BearsPickup " $ string(self)) $ " by ") $ string(Other));
    // End:0x7C
    if(Other.__NFUN_303__('Kenai'))
    {
        // End:0x7C
        if(CanPickupNow(Other))
        {
            NewOwner = Other;
            DoPickupProp();
            BearHero(Other).PickedUp(self);
            __NFUN_264__(Sound'HPSounds.Events.IRun_Orca_powerup', 5);
        }
    }
    return;
}

defaultproperties
{
    classStatusGroup=Class'HGame.StatusGroupSpeedBoost'
    classStatusItem=Class'HGame.StatusItemSpeedBoost'
    Tag="SpeedBoost"
    Mesh=SkeletalMesh'HProps.skSpeedBoostMesh'
    AmbientGlow=150
    CollisionRadius=40.0000000
    CollisionWidth=25.0000000
    CollisionHeight=35.0000000
    CollideType=2
    bBlockActors=false
    bBlockPlayers=false
    bBlockCamera=false
}