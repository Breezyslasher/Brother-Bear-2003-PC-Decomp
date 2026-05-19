class LiftExit extends NavigationPoint
    native
    notplaceable;

var() name LiftTag;
var Mover MyLift;
var() name LiftTrigger;
var Trigger RecommendedTrigger;
var float LastTriggerTime;

function PostBeginPlay()
{
    // End:0x29
    if(LiftTag != 'None')
    {
        // End:0x28
        foreach AllActors(Class'Engine.Mover', MyLift, LiftTag)
        {
            // End:0x28
            break;            
        }        
    }
    // End:0x52
    if(LiftTrigger != 'None')
    {
        // End:0x51
        foreach AllActors(Class'Engine.Trigger', RecommendedTrigger, LiftTrigger)
        {
            // End:0x51
            break;            
        }        
    }
    super.PostBeginPlay();
    return;
}

function Actor SpecialHandling(Pawn Other)
{
    // End:0x113
    if((Other.Base == MyLift) && MyLift != none)
    {
        // End:0x70
        if((self.Location.Z < (Other.Location.Z + Other.CollisionHeight)) && Other.LineOfSightTo(self))
        {
            return self;
        }
        Other.SpecialGoal = none;
        Other.DesiredRotation = Rotator(Location - Other.Location);
        MyLift.HandleDoor(Other);
        // End:0x104
        if((Other.SpecialGoal == MyLift) || Other.SpecialGoal == none)
        {
            Other.SpecialGoal = MyLift.MyMarker;
        }
        return Other.SpecialGoal;
    }
    return self;
    return;
}
