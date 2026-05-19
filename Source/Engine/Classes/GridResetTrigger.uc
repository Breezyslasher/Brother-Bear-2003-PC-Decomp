class GridResetTrigger extends Trigger
    notplaceable;

function Activate(Actor Other, Pawn Instigator)
{
    local GridMover M;

    // End:0x20
    foreach AllActors(Class'Engine.GridMover', M)
    {
        M.InstantReset();        
    }    
    return;
}
