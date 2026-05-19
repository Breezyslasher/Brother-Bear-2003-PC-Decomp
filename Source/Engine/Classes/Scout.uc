class Scout extends Pawn
    native
    config
    notplaceable;

function PreBeginPlay()
{
    Destroy();
    return;
}

defaultproperties
{
    AccelRate=1.0000000
    SightRadius=4100.0000000
    CombatStyle=4363468000000000000000000.0000000
    CollisionRadius=52.0000000
    CollisionHeight=50.0000000
    bCollideActors=false
    bCollideWorld=false
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
}