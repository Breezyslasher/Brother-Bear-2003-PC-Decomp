class AttachedTargetBear extends AttachedTarget
    config;

var BearHero AttachedBear;

function SetAttachedActor(Actor A)
{
    AttachedBear = BearHero(A);
    super.SetAttachedActor(A);
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x24
    if(AttachedBear != none)
    {
        AttachedBear.ArrivedAtPathPoint(InterpolationPoint(Other));
    }
    return;
}

function bool PawnAtInterpolationPoint(InterpolationPoint IPoint, InterpolationManager IManager)
{
    // End:0x1F
    if(AttachedBear != none)
    {
        AttachedBear.ArrivedAtPathPoint(IPoint);
    }
    return super(PathPawn).PawnAtInterpolationPoint(IPoint, IManager);
    return;
}
