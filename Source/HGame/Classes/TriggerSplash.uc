class TriggerSplash extends Trigger;

var int SplashCount;
var bool bActive;
var Actor ActorInstigator;

function Activate(Actor Other, Pawn Instigator)
{
    // End:0x4E
    if(!bActive)
    {
        ActorInstigator = Other;
        __NFUN_278__(Class'HPParticle.WaterSplash',,, Other.Location + vect(0.0000000, 0.0000000, 32.0000000));
        SetTimer(0.1200000, true);
        bActive = true;
    }
    return;
}

function Timer()
{
    __NFUN_278__(Class'HPParticle.WaterSplash',,, ActorInstigator.Location + vect(0.0000000, 0.0000000, 32.0000000));
    SplashCount++;
    // End:0x3D
    if(SplashCount > 8)
    {
        Destroy();
    }
    return;
}

defaultproperties
{
    bDoActionWhenTriggered=true
}