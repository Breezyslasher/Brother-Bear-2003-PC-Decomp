class TriggerLoopMoverDeactivate extends Trigger;

function Activate(Actor Other, Pawn Instigator)
{
    local LoopMover L;

    // End:0x2B
    foreach AllActors(Class'Engine.LoopMover', L, Event)
    {
        L.UnTrigger(self, Instigator);        
    }    
    return;
}

defaultproperties
{
    bDoActionWhenTriggered=true
}