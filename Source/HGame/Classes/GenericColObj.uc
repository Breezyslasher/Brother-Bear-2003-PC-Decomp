class GenericColObj extends HiddenHPawn
    config;

var bool bIsHead;

function bool HandleSpellFlipendo(optional baseSpell spell, optional Vector vHitLocation)
{
    return HPawn(Owner).HandleSpellFlipendo(spell, vHitLocation);
    return;
}

function Touch(Actor Other)
{
    // End:0x2A
    if(HPawn(Owner) != none)
    {
        HPawn(Owner).ColObjTouch(Other, self);
    }
    return;
}

defaultproperties
{
    bIgnoreZonePainDamage=true
    DrawType=0
    CollisionRadius=20.0000000
    CollisionHeight=30.0000000
    bCollideActors=true
}