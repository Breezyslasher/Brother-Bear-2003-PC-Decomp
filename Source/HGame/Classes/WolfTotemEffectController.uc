class WolfTotemEffectController extends Info;

var int CurrentWolfEffect;
var WolfTotemEffect WolfEffect_A;
var WolfTotemEffect WolfEffect_B;
var WolfTotemEffect WolfEffect_C;
var WolfTotemEffect WolfEffect_D;
var WolfTotemEffect WolfEffect_E;
var WolfTotemEffect WolfEffect_F;
var WolfTotemEffect WolfEffect_G;
var WolfTotemEffect WolfEffect_H;
var float TimerFrequency;

function PostBeginPlay()
{
    Enable('Timer');
    SetTimer(TimerFrequency, true);
    return;
}

function Timer()
{
    CreateWolfEffects();
    return;
}

function WolfTotemEffect CreateWolf(Vector SpawnLocation)
{
    return __NFUN_278__(Class'HGame.WolfTotemEffect', Owner,, SpawnLocation, Rotator(Normal(SpawnLocation - Location)));
    return;
}

function CreateWolfEffects()
{
    local Vector X, Y, Z, SpawnLocation;

    GetAxes(Owner.Rotation, X, Y, Z);
    switch(CurrentWolfEffect)
    {
        // End:0x55
        case 0:
            SpawnLocation = Location - (Y * byte(72));
            WolfEffect_E = CreateWolf(SpawnLocation);
            // End:0x1D7
            break;
        // End:0x84
        case 1:
            SpawnLocation = Location + (Y * byte(72));
            WolfEffect_A = CreateWolf(SpawnLocation);
            // End:0x1D7
            break;
        // End:0xC0
        case 2:
            SpawnLocation = (Location - (X * byte(72))) - (Y * byte(72));
            WolfEffect_D = CreateWolf(SpawnLocation);
            // End:0x1D7
            break;
        // End:0xFC
        case 3:
            SpawnLocation = (Location - (X * byte(72))) + (Y * byte(72));
            WolfEffect_C = CreateWolf(SpawnLocation);
            // End:0x1D7
            break;
        // End:0x138
        case 4:
            SpawnLocation = (Location + (X * byte(72))) + (Y * byte(72));
            WolfEffect_G = CreateWolf(SpawnLocation);
            // End:0x1D7
            break;
        // End:0x174
        case 5:
            SpawnLocation = (Location + (X * byte(72))) - (Y * byte(72));
            WolfEffect_F = CreateWolf(SpawnLocation);
            // End:0x1D7
            break;
        // End:0x1A4
        case 6:
            SpawnLocation = Location - (X * byte(72));
            WolfEffect_B = CreateWolf(SpawnLocation);
            // End:0x1D7
            break;
        // End:0x1D4
        case 7:
            SpawnLocation = Location + (X * byte(96));
            WolfEffect_H = CreateWolf(SpawnLocation);
            // End:0x1D7
            break;
        // End:0xFFFF
        default:
            break;
    }
    CurrentWolfEffect++;
    // End:0x206
    if(CurrentWolfEffect > 7)
    {
        Owner.GotoState('PlayerWalking');
        SetTimer(0.0000000, false);
        Destroy();
    }
    return;
}

defaultproperties
{
    TimerFrequency=0.2500000
}