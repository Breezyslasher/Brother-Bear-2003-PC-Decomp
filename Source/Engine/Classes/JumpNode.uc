class JumpNode extends NavigationPoint
    native
    notplaceable;

var() name NodeConnectTag[8];
var() bool bJumpNode;
var() name JumpDestTag;
var() float SpecialPauseTime;
var() float JumpTime;

function PostBeginPlay()
{
    Enable('NodeReached');
    super.PostBeginPlay();
    return;
}

event NodeReached(Pawn Incoming)
{
    // End:0xA5
    if(bJumpNode)
    {
        Incoming.bPendingBigJump = true;
        Incoming.SetJumpTime(JumpTime);
        Incoming.DesiredRotation = Rotator((FindJumpDest().Location * vect(1.0000000, 1.0000000, 0.0000000)) - (Incoming.Location * vect(1.0000000, 1.0000000, 0.0000000)));
        Incoming.BigJump(FindJumpDest());
        Incoming.LastMoveTarget = none;        
    }
    else
    {
        // End:0xE6
        if((SpecialPauseTime > 0.0000000) && Incoming.GetStateName() == 'PathToGoal')
        {
            Incoming.HandleSpecialPause();
            SpecialPauseTime = 0.0000000;
        }
    }
    return;
}

function Actor FindJumpDest()
{
    local NavigationPoint J;

    // End:0x1D
    foreach AllActors(Class'Engine.NavigationPoint', J, JumpDestTag)
    {        
        return J;        
    }    
    return none;
    return;
}

defaultproperties
{
    JumpTime=1.0000000
}