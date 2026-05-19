class WarpZoneMarker extends NavigationPoint
    native
    notplaceable;

var WarpZoneInfo markedWarpZone;
var Actor TriggerActor;
var Actor TriggerActor2;

function PostBeginPlay()
{
    // End:0x1A
    if(markedWarpZone.numDestinations > 1)
    {
        FindTriggerActor();
    }
    super.PostBeginPlay();
    return;
}

function FindTriggerActor()
{
    local ZoneTrigger Z;

    // End:0x40
    foreach AllActors(Class'Engine.ZoneTrigger', Z)
    {
        // End:0x3F
        if(Z.Event == markedWarpZone.ZoneTag)
        {
            TriggerActor = Z;            
            return;
        }        
    }    
    return;
}

function Actor SpecialHandling(Pawn Other)
{
    // End:0x31
    if(Other.Region.Zone == markedWarpZone)
    {
        markedWarpZone.ActorEntered(Other);
    }
    return self;
    return;
}

defaultproperties
{
    bHiddenEd=true
    bCollideWhenPlacing=false
    CollisionRadius=20.0000000
    CollisionHeight=40.0000000
}