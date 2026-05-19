class SalmonFlockingTarget extends FlockingTarget
    config;

var Salmon Salmon;

function bool PawnAtInterpolationPoint(InterpolationPoint IPoint, InterpolationManager IManager)
{
    // End:0x88
    if(IPoint.bDestroyPawn == true)
    {
        // End:0x52
        if(bDebugOn)
        {
            playerHero.ClientMessage(string(self.Name) $ ": bDestroyPawn is TRUE");
        }
        // End:0x87
        foreach AllActors(Class'HGame.Salmon', Salmon)
        {
            // End:0x86
            if(Salmon.FlockName == FlockName)
            {
                Salmon.Destroy();
            }            
        }        
    }
    return super(Pawn).PawnAtInterpolationPoint(IPoint, IManager);
    return;
}

state startFlock
{Begin:

    // End:0x39
    foreach AllActors(Class'HGame.Salmon', Salmon)
    {
        // End:0x38
        if(Salmon.FlockName == FlockName)
        {
            Salmon.FollowTheLeader(self);
        }        
    }    
    stop;    
}
