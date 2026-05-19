class RoundRobin extends Triggers
    notplaceable;

var() name OutEvents[16];
var() bool bLoop;
var int I;

function Trigger(Actor Other, Pawn EventInstigator)
{
    local Actor A;

    // End:0x85
    if(OutEvents[I] != 'None')
    {
        // End:0x46
        foreach AllActors(Class'Engine.Actor', A, OutEvents[I])
        {
            A.Trigger(self, EventInstigator);            
        }        
        // End:0x85
        if((++I >= 16) || OutEvents[I] == 'None')
        {
            // End:0x7F
            if(bLoop)
            {
                I = 0;                
            }
            else
            {
                SetCollision(false, false, false);
            }
        }
    }
    return;
}

defaultproperties
{
    Style=2
    Texture=Texture'Engine.Rndrobin'
}