class TriggerGlow extends Triggers;

var Actor AffectedActor;
var() name AffectedActorTag;
var() float NewAmbientGlow;
var() bool bNewSpecialLit;

function Actor GetAffectedActor()
{
    local Actor A;

    // End:0x1D
    foreach AllActors(Class'Engine.Actor', A, AffectedActorTag)
    {        
        return A;        
    }    
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    AffectedActor = GetAffectedActor();
    AffectedActor.AmbientGlow = int(NewAmbientGlow);
    AffectedActor.bSpecialLit = bNewSpecialLit;
    return;
}
