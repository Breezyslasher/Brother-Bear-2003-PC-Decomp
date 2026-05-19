class Triggers extends Actor
    native
    notplaceable;

event OnResolveGameState()
{
    // End:0x20
    if(!bInCurrentGameState)
    {
        bHidden = true;
        SetCollision(false, false, false);
        Disable('Trigger');
    }
    return;
}

defaultproperties
{
    bHidden=true
    CollisionRadius=40.0000000
    CollisionHeight=40.0000000
    bCollideActors=true
}