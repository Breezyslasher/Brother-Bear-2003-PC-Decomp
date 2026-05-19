class TurnToController extends Info
    notplaceable;

function Init(Pawn Parent)
{
    SetOwner(Parent);
    return;
}

function Tick(float dtime)
{
    Pawn(Owner).DesiredRotation.Yaw = Rotator(Pawn(Owner).TurnTo_TargetActor.Location - Pawn(Owner).Location).Yaw;
    return;
}
