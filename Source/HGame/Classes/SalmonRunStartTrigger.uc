class SalmonRunStartTrigger extends Trigger;

function Activate(Actor Other, Pawn Instigator)
{
    Kenai(Level.PlayerHeroActor).StartSalmonRun(false);
    return;
}
