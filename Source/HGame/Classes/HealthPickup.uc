class HealthPickup extends BearsPickups
    config;

var bool bForcePickup;

event Touch(Actor Other)
{
    // End:0x63
    if((Other.__NFUN_303__('Kenai') || Other.__NFUN_303__('Koda')) && (Kenai(Level.PlayerHeroActor).GetHealth() >= 1.0000000) && !bForcePickup)
    {        
    }
    else
    {
        // End:0xE0
        if((CanPickupNow(Other)) && !Other.__NFUN_303__('Koda') || Koda(Other).GetStateName() != 'IdleWander')
        {
            NewOwner = Other;
            DoPickupProp();
            // End:0xE0
            if(Other.__NFUN_303__('BearHero'))
            {
                BearHero(Other).PickedUp(self);
            }
        }
    }
    return;
}

defaultproperties
{
    bForcePickup=true
}