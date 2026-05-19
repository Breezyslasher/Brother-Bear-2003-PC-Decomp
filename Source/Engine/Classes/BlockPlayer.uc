class BlockPlayer extends Keypoint
    notplaceable;

var() bool bTriggerToggles;

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x20
    if(bTriggerToggles)
    {
        SetCollision(bCollideActors, bBlockActors, !bBlockPlayers);
    }
    return;
}

defaultproperties
{
    bCollideActors=true
    bBlockPlayers=true
}