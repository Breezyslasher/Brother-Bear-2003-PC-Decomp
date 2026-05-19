class TriggerDestroyActor extends Trigger;

var() name DestroyActorTag;

function Trigger(Actor Other, Pawn EventInstigator)
{
    local Actor A;

    // End:0x22
    foreach AllActors(Class'Engine.Actor', A, DestroyActorTag)
    {
        A.Destroy();        
    }    
    return;
}
