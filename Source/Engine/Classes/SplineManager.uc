class SplineManager extends InterpolationManager
    notplaceable;

auto state patrolFollowSpline
{
    function Tick(float dtime)
    {
        Pawn(Owner).SplineTick(dtime);
        return;
    }
    stop;
}
