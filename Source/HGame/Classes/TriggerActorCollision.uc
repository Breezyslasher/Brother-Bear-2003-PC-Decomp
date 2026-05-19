class TriggerActorCollision extends Triggers;

var() bool NewCollideActors;
var() bool NewBlockActors;
var() bool NewBlockPlayers;

function Trigger(Actor Other, Pawn EventInstigator)
{
    local Actor ModifiedActor;

    // End:0x34
    foreach AllActors(Class'Engine.Actor', ModifiedActor, Event)
    {
        ModifiedActor.SetCollision(NewCollideActors, NewBlockActors, NewBlockPlayers);        
    }    
    return;
}
