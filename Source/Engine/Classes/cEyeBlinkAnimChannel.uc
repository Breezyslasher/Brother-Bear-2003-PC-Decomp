class cEyeBlinkAnimChannel extends AnimChannel
    notplaceable;

var float MinEyeBlinkPeriod;
var float MaxEyeBlinkPeriod;
var bool bBlinksEnabled;
var name EyeCloseAnimName;
var name EyeOpenAnimName;

function InitChannel()
{
    local Pawn PawnOwner;

    // End:0x70
    if(Pawn(Owner) != none)
    {
        PawnOwner = Pawn(Owner);
        MinEyeBlinkPeriod = PawnOwner.EyeBlinkPeriodMin;
        MaxEyeBlinkPeriod = PawnOwner.EyeBlinkPeriodMax;
        EyeCloseAnimName = PawnOwner.EyeCloseAnimName;
        EyeOpenAnimName = PawnOwner.EyeOpenAnimName;
    }
    return;
}

auto state stateBlink
{    J0x00:
    // End:0x40 [Loop If]
    if(bBlinksEnabled)
    {
        __NFUN_259__(EyeCloseAnimName);
        FinishAnim();
        Sleep(0.0000100);
        Sleep(0.0000100);
        // End:0x38
        if(FRand() < 0.2000000)
        {
            Sleep(0.1500000);
        }
        __NFUN_259__(EyeOpenAnimName);
    }
    // End:0x5F
    if(FRand() < 0.3000000)
    {
        Sleep(__NFUN_1033__(0.4000000, 0.6000000));        
    }
    else
    {
        Sleep(__NFUN_1033__(MinEyeBlinkPeriod, MaxEyeBlinkPeriod));
    }
    // End:0x00
    if(!(false))
        goto J0x00;
    stop;                
}

defaultproperties
{
    MinEyeBlinkPeriod=2.5000000
    MaxEyeBlinkPeriod=4.0000000
    bBlinksEnabled=true
}