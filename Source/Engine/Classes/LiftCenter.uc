class LiftCenter extends NavigationPoint
    native
    notplaceable;

var() name LiftTag;
var Mover MyLift;
var() name LiftTrigger;
var Trigger RecommendedTrigger;
var float LastTriggerTime;
var() float MaxZDiffAdd;
var() float MaxDist2D;
var Vector LiftOffset;

function PostBeginPlay()
{
    // End:0xDE
    if(LiftTag != 'None')
    {
        // End:0xDD
        foreach AllActors(Class'Engine.Mover', MyLift, LiftTag)
        {
            MyLift.MyMarker = self;
            SetBase(MyLift);
            LiftOffset = Location - MyLift.Location;
            // End:0xD9
            if(MyLift.InitialState == 'BumpOpenTimed')
            {
                LogInternal(("Warning: " $ string(MyLift)) $ " is BumpOpenTimed.  Bots don't understand this well - use StandOpenTimed instead!");
            }
            // End:0xDD
            break;            
        }        
    }
    // End:0x107
    if(LiftTrigger != 'None')
    {
        // End:0x106
        foreach AllActors(Class'Engine.Trigger', RecommendedTrigger, LiftTrigger)
        {
            // End:0x106
            break;            
        }        
    }
    super.PostBeginPlay();
    return;
}

function Actor SpecialHandling(Pawn Other)
{
    local float Dist2D;
    local NavigationPoint N, Exit;

    // End:0x0D
    if(MyLift == none)
    {
        return self;
    }
    // End:0x95
    if(Other.Base == MyLift)
    {
        // End:0x93
        if(((RecommendedTrigger != none) && MyLift.SavedTrigger == none) && (Level.TimeSeconds - LastTriggerTime) > byte(5))
        {
            Other.SpecialGoal = RecommendedTrigger;
            LastTriggerTime = Level.TimeSeconds;
            return RecommendedTrigger;
        }
        return self;
    }
    // End:0x291
    if((((((((LiftExit(Other.MoveTarget) != none) && LiftExit(Other.MoveTarget).RecommendedTrigger != none) && LiftExit(Other.MoveTarget).LiftTag == LiftTag) && (Level.TimeSeconds - LiftExit(Other.MoveTarget).LastTriggerTime) > byte(5)) && MyLift.SavedTrigger == none) && Abs(Other.Location.X - Other.MoveTarget.Location.X) < Other.CollisionRadius) && Abs(Other.Location.Y - Other.MoveTarget.Location.Y) < Other.CollisionRadius) && Abs(Other.Location.Z - Other.MoveTarget.Location.Z) < Other.CollisionHeight)
    {
        LiftExit(Other.MoveTarget).LastTriggerTime = Level.TimeSeconds;
        Other.SpecialGoal = LiftExit(Other.MoveTarget).RecommendedTrigger;
        return LiftExit(Other.MoveTarget).RecommendedTrigger;
    }
    SetLocation(MyLift.Location + LiftOffset);
    SetBase(MyLift);
    Dist2D = Square(Location.X - Other.Location.X) + Square(Location.Y - Other.Location.Y);
    // End:0x3A8
    if(((((Location.Z - CollisionHeight) - MaxZDiffAdd) < ((Other.Location.Z - Other.CollisionHeight) + Other.MaxStepHeight)) && (Location.Z - CollisionHeight) > ((Other.Location.Z - Other.CollisionHeight) - byte(1200))) && Dist2D < (MaxDist2D * MaxDist2D))
    {
        return self;
    }
    // End:0x3D7
    if((bool(MyLift.BumpType) == bool(0)) && !Other.bIsPlayer)
    {
        return none;
    }
    Other.SpecialGoal = none;
    // End:0x541
    if(LiftExit(Other.MoveTarget) == none)
    {
        N = Level.NavigationPointList;
        J0x414:

        // End:0x534 [Loop If]
        if(N != none)
        {
            // End:0x51D
            if((((N.__NFUN_303__('LiftExit') && LiftExit(N).LiftTag == LiftTag) && Abs(Other.Location.X - N.Location.X) < Other.CollisionRadius) && Abs(Other.Location.Y - N.Location.Y) < Other.CollisionRadius) && Abs(Other.Location.Z - N.Location.Z) < Other.CollisionHeight)
            {
                Exit = N;
                // [Explicit Break]
                goto J0x534;
            }
            N = N.nextNavigationPoint;
            // [Loop Continue]
            goto J0x414;
        }
        J0x534:

        // End:0x541
        if(Exit == none)
        {
            return self;
        }
    }
    MyLift.HandleDoor(Other);
    MyLift.RecommendedTrigger = none;
    // End:0x5A3
    if((Other.SpecialGoal == MyLift) || Other.SpecialGoal == none)
    {
        Other.SpecialGoal = self;
    }
    return Other.SpecialGoal;
    return;
}

defaultproperties
{
    MaxDist2D=400.0000000
    ExtraCost=400
    bStatic=false
    bNoDelete=true
    RemoteRole=0
}