class ElevatorTrigger extends Triggers
    notplaceable;

enum ETriggerType
{
    TT_PlayerProximity,             // 0
    TT_PawnProximity,               // 1
    TT_ClassProximity,              // 2
    TT_AnyProximity,                // 3
    TT_Shoot                        // 4
};

var() int GotoKeyframe;
var() float MoveTime;
var() bool bTriggerOnceOnly;
var() Class<Actor> ClassProximityType;
var() ElevatorTrigger.ETriggerType TriggerType;

final function bool IsRelevant(Actor Other)
{
    switch(TriggerType)
    {
        // End:0x33
        case 0:
            return (Pawn(Other) != none) && Pawn(Other).bIsPlayer;
        // End:0x64
        case 1:
            return (Pawn(Other) != none) && bool(Pawn(Other).Intelligence) > bool(0);
        // End:0x80
        case 2:
            return ClassIsChildOf(Other.Class, ClassProximityType);
        // End:0x87
        case 3:
            return true;
        // End:0x9A
        case 4:
            return Projectile(Other) != none;
        // End:0xFFFF
        default:
            return;
            break;
    }
}

function Touch(Actor Other)
{
    local ElevatorMover EM;

    // End:0x5A
    if(IsRelevant(Other))
    {
        // End:0x4D
        if(Event != 'None')
        {
            // End:0x4C
            foreach AllActors(Class'Engine.ElevatorMover', EM, Event)
            {
                EM.MoveKeyframe(GotoKeyframe, MoveTime);                
            }            
        }
        // End:0x5A
        if(bTriggerOnceOnly)
        {
            SetCollision(false);
        }
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    local ElevatorMover EM;

    // End:0x3F
    if(Event != 'None')
    {
        // End:0x3E
        foreach AllActors(Class'Engine.ElevatorMover', EM, Event)
        {
            EM.MoveKeyframe(GotoKeyframe, MoveTime);            
        }        
    }
    return;
}

defaultproperties
{
    Style=2
    Texture=Texture'Engine.elevator'
}