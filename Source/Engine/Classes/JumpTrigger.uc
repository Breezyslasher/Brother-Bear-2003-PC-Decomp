class JumpTrigger extends Triggers
    native
    notplaceable;

var(JumpDestinations) JumpTrigger JumpDestinations[12];
var() bool bNoLedge;

function Touch(Actor Other)
{
    local Vector Result;

    // End:0xA6
    if(((JumpDestinations[0] != none) && Other.__NFUN_303__('Hero')) && !PlayerPawn(Other).bIsMainPlayer)
    {
        Pawn(Other).JumpDest = JumpDestinations[0];
        // End:0x91
        if(Pawn(Other).GetStateName() == 'JumpTriggered')
        {
            Pawn(Other).GotoState('JumpTriggered', 'WaitForLanding');            
        }
        else
        {
            Pawn(Other).GotoState('JumpTriggered');
        }
    }
    return;
}

defaultproperties
{
    bNoLedge=true
    Texture=Texture'Engine.S_Keypoint'
    CollideType=2
}