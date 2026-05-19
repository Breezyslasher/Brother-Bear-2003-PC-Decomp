class IceRunStartTrigger extends Trigger;

function Activate(Actor Other, Pawn Instigator)
{
    Kenai(Level.PlayerHeroActor).StartIceRun(false);
    return;
}
