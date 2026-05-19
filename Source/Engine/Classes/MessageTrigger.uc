class MessageTrigger extends Trigger
    notplaceable;

var() name nOnEvent;

function Activate(Actor Other, Pawn Instigator)
{
    local Pawn A;

    // End:0x3A
    if(nOnEvent != 'None')
    {
        // End:0x39
        foreach AllActors(Class'Engine.Pawn', A, Event)
        {
            A.OnEvent(nOnEvent);            
        }        
    }
    return;
}
