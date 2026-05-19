class AttachedTargetCreature extends AttachedTarget
    config;

var AttachedCreature creature;

function SetAttachedActor(Actor A)
{
    creature = AttachedCreature(A);
    super.SetAttachedActor(A);
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x24
    if(creature != none)
    {
        creature.ArrivedAtPathPoint(InterpolationPoint(Other));
    }
    return;
}

function bool PawnAtInterpolationPoint(InterpolationPoint IPoint, InterpolationManager IManager)
{
    // End:0x1F
    if(creature != none)
    {
        creature.ArrivedAtPathPoint(IPoint);
    }
    return super(PathPawn).PawnAtInterpolationPoint(IPoint, IManager);
    return;
}
