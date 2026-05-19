class TriggerWind extends Wind
    notplaceable;

var() float ChangeTime;
var() bool bInitiallyOn;
var() bool bDelayFullOn;
var bool bWindOn;
var float InitialWindSpeed;
var float Alpha;
var float Direction;

simulated function BeginPlay()
{
    Disable('Tick');
    InitialWindSpeed = WindSpeed;
    // End:0x34
    if(bInitiallyOn)
    {
        Alpha = 1.0000000;
        Direction = 1.0000000;        
    }
    else
    {
        WindSpeed = 0.0000000;
        Alpha = 0.0000000;
        Direction = -1.0000000;
    }
    return;
}

function Tick(float DeltaTime)
{
    Alpha += (Direction * (DeltaTime / ChangeTime));
    // End:0x3E
    if(Alpha > 1.0000000)
    {
        Alpha = 1.0000000;
        Disable('Tick');        
    }
    else
    {
        // End:0x5F
        if(Alpha < 0.0000000)
        {
            Alpha = 0.0000000;
            Disable('Tick');
        }
    }
    WindSpeed = Alpha * InitialWindSpeed;
    // End:0x91
    if(!bDelayFullOn)
    {
        WindSpeed = Alpha * InitialWindSpeed;        
    }
    else
    {
        // End:0xC7
        if(((Direction > byte(0)) && Alpha != byte(1)) || Alpha == byte(0))
        {
            WindSpeed = 0.0000000;            
        }
        else
        {
            WindSpeed = InitialWindSpeed;
        }
    }
    return;
}

state() TriggerTurnsOn
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        Direction = 1.0000000;
        Enable('Tick');
        return;
    }
Begin:

    stop;            
}

state() TriggerTurnsOff
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        Direction = -1.0000000;
        Enable('Tick');
        return;
    }
Begin:

    stop;            
}

state() TriggerToggles
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        Direction *= byte(-1);
        Enable('Tick');
        return;
    }
Begin:

    stop;            
}

state() NormalWind
{    stop;
}

state() TriggerControl
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x17
        if(bInitiallyOn)
        {
            Direction = -1.0000000;            
        }
        else
        {
            Direction = 1.0000000;
        }
        Enable('Tick');
        return;
    }

    function UnTrigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x17
        if(bInitiallyOn)
        {
            Direction = 1.0000000;            
        }
        else
        {
            Direction = -1.0000000;
        }
        Enable('Tick');
        return;
    }
    stop;
}
