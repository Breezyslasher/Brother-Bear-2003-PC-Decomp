class Dispatcher extends Triggers
    notplaceable;

var() name OutEvents[8];
var() float OutDelays[8];
var int I;

function Trigger(Actor Other, Pawn EventInstigator)
{
    Instigator = EventInstigator;
    GotoState('Dispatch');
    return;
}

state Dispatch
{Begin:

    Disable('Trigger');
    I = 0;
    J0x0E:

    // End:0x79 [Loop If]
    if(I < 8)
    {
        // End:0x6F
        if(OutEvents[I] != 'None')
        {
            Sleep(OutDelays[I]);
            // End:0x6E
            foreach AllActors(Class'Engine.Actor', Target, OutEvents[I])
            {
                Target.Trigger(self, Instigator);                
            }            
        }
        I++;
        // [Loop Continue]
        goto J0x0E;
    }
    Enable('Trigger');
    stop;            
}

defaultproperties
{
    Texture=Texture'Engine.S_Dispatcher'
}