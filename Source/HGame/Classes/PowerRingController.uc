class PowerRingController extends Actor
    notplaceable;

function StopRoarEffect()
{
    SetTimer(0.0000000, false);
    return;
}

auto state FrightRoar
{
    function BeginState()
    {
        return;
    }

    function EndState()
    {
        StopRoarEffect();
        return;
    }

    function FrightEffect()
    {
        local Class<PowerRing> EffectClass;

        __NFUN_278__(Class'HGame.PowerRing', self,, Location + vect(0.0000000, 0.0000000, 64.0000000));
        __NFUN_278__(Class'HGame.PowerRingStrong', self,, Location + vect(0.0000000, 0.0000000, 72.0000000));
        return;
    }

    function Timer()
    {
        FrightEffect();
        return;
    }

    function StopRoarEffect()
    {
        SetTimer(0.0000000, false);
        return;
    }
Begin:

    // End:0x1F
    if(!IsLowerDetail())
    {
        SetTimer(0.4300000, true);
        Sleep(0.7500000);        
    }
    else
    {
        SetTimer(0.4300000, false);
        Sleep(1.0000000);
    }
    Sleep(4.0000000);
    GotoState('Done');
    stop;                
}

state Done
{
    function BeginState()
    {
        Destroy();
        return;
    }
    stop;
}

defaultproperties
{
    bHidden=true
}