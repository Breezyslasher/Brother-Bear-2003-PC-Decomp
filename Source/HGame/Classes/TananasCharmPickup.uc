class TananasCharmPickup extends BearsPickups
    config;

var() Sound FailedPickupSound;

event Touch(Actor Other)
{
    // End:0x70
    if(Other.__NFUN_303__('Kenai'))
    {
        // End:0x68
        if(!Kenai(Other).HasCharm())
        {
            Hero(Level.PlayerHeroActor).managerStatus.AddCharm(1);
            HideOtherFeathers();
            super.Touch(Other);            
        }
        else
        {
            __NFUN_264__(FailedPickupSound);
        }
    }
    return;
}

function HideOtherFeathers()
{
    local TananasCharmPickup t;

    // End:0x3C
    foreach AllActors(Class'HGame.TananasCharmPickup', t)
    {
        // End:0x3B
        if(t != self)
        {
            t.bHidden = true;
            t.SetCollision(false, false, false);
        }        
    }    
    return;
}

defaultproperties
{
    FailedPickupSound=Sound'HPSounds.Events.pkup_acorn_fail_fullhealth'
    soundPickup=Sound'HPSounds.Items.pkup_feather'
    classStatusGroup=Class'HGame.StatusGroupTananasCharm'
    classStatusItem=Class'HGame.StatusItemTananasCharm'
    Tag="TananasCharmPickup"
    Mesh=SkeletalMesh'HProps.skTananasCharmMesh'
    DrawScale=3.0000000
    AmbientGlow=125
    CollisionRadius=15.0000000
    CollisionHeight=52.0000000
    bCollideWorld=true
    bBlockActors=false
    bBlockPlayers=false
    bBlockCamera=false
}