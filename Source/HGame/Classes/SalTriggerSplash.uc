class SalTriggerSplash extends Trigger;

function Activate(Actor Other, Pawn Instigator)
{
    __NFUN_278__(Class'HPParticle.WaterSplash',,, Other.Location + vect(0.0000000, 0.0000000, 32.0000000));
    return;
}

defaultproperties
{
    bDoActionWhenTriggered=true
}