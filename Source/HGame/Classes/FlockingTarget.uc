class FlockingTarget extends PathPawn
    config;

var bool bDebugOn;
var(Flocking) name FlockName;
var(Flocking) bool bWaitForTrigger;

function Start(optional bool bJumpToStart)
{
    // End:0x42
    if(bDebugOn)
    {
        playerHero.ClientMessage(string(self.Name) $ ": The target is on the path");
    }
    super.Start(false);
    return;
}

function bool PawnAtInterpolationPoint(InterpolationPoint IPoint, InterpolationManager IManager)
{
    return super(Pawn).PawnAtInterpolationPoint(IPoint, IManager);
    return;
}

event FinishedInterpolation(InterpolationPoint Other)
{
    // End:0x3E
    if(bDebugOn)
    {
        playerHero.ClientMessage(string(self.Name) $ ": FinishedInterpolation");
    }
    super.FinishedInterpolation(Other);
    return;
}

auto state StartOnPath
{Begin:

    // End:0x13
    if(bWaitForTrigger)
    {
        GotoState('waitForTrigger');        
    }
    else
    {
        Start();
        GotoState('startFlock');
    }
    stop;            
}

state startFlock
{Begin:

    stop;            
}

state waitForTrigger
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        Start();
        GotoState('startFlock');
        return;
    }
Begin:

    stop;            
}

defaultproperties
{
    bDebugOn=true
}