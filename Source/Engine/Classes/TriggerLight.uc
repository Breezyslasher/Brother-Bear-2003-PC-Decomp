class TriggerLight extends Light
    notplaceable;

var() float ChangeTime;
var() bool bInitiallyOn;
var() bool bDelayFullOn;
var() float RemainOnTime;
var float OnTime;
var float InitialBrightness;
var float Alpha;
var float Direction;
var Actor SavedTrigger;
var float poundTime;

simulated function BeginPlay()
{
    InitialBrightness = byte(LightBrightness);
    // End:0x2E
    if(bInitiallyOn)
    {
        Alpha = 1.0000000;
        Direction = 1.0000000;        
    }
    else
    {
        Alpha = 0.0000000;
        Direction = -1.0000000;
    }
    DrawType = 0;
    return;
}

function Tick(float DeltaTime)
{
    OnTime += DeltaTime;
    // End:0x2E
    if(OnTime > RemainOnTime)
    {
        LightBrightness = 0;
        Direction = -1.0000000;
    }
    Alpha += ((Direction * DeltaTime) / ChangeTime);
    // End:0x7F
    if(Alpha > 1.0000000)
    {
        Alpha = 1.0000000;
        // End:0x7C
        if(SavedTrigger != none)
        {
            SavedTrigger.EndEvent();
        }        
    }
    else
    {
        // End:0xB3
        if(Alpha < 0.0000000)
        {
            Alpha = 0.0000000;
            // End:0xB3
            if(SavedTrigger != none)
            {
                SavedTrigger.EndEvent();
            }
        }
    }
    // End:0xD4
    if(!bDelayFullOn)
    {
        LightBrightness = int(Alpha * InitialBrightness);        
    }
    else
    {
        // End:0x107
        if(((Direction > byte(0)) && Alpha != byte(1)) || Alpha == byte(0))
        {
            LightBrightness = 0;            
        }
        else
        {
            LightBrightness = int(InitialBrightness);
        }
    }
    return;
}

state() TriggerTurnsOn
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x1A
        if(SavedTrigger != none)
        {
            SavedTrigger.EndEvent();
        }
        // End:0x2D
        if(RemainOnTime > byte(0))
        {
            Enable('Tick');
        }
        SavedTrigger = Other;
        SavedTrigger.BeginEvent();
        Direction = 1.0000000;
        OnTime = 0.0000000;
        Enable('Tick');
        return;
    }
    stop;
}

state() TriggerTurnsOff
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x1A
        if(SavedTrigger != none)
        {
            SavedTrigger.EndEvent();
        }
        SavedTrigger = Other;
        SavedTrigger.BeginEvent();
        Direction = -1.0000000;
        Enable('Tick');
        return;
    }
    stop;
}

state() TriggerToggle
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x1A
        if(SavedTrigger != none)
        {
            SavedTrigger.EndEvent();
        }
        SavedTrigger = Other;
        SavedTrigger.BeginEvent();
        Direction *= byte(-1);
        Enable('Tick');
        return;
    }
    stop;
}

state() TriggerControl
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x1A
        if(SavedTrigger != none)
        {
            SavedTrigger.EndEvent();
        }
        SavedTrigger = Other;
        SavedTrigger.BeginEvent();
        // End:0x4B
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
        // End:0x1A
        if(SavedTrigger != none)
        {
            SavedTrigger.EndEvent();
        }
        SavedTrigger = Other;
        SavedTrigger.BeginEvent();
        // End:0x4B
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

state() TriggerPound
{
    function Timer()
    {
        // End:0x16
        if(poundTime >= RemainOnTime)
        {
            Disable('Timer');
        }
        poundTime += ChangeTime;
        Direction *= byte(-1);
        SetTimer(ChangeTime, false);
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x1A
        if(SavedTrigger != none)
        {
            SavedTrigger.EndEvent();
        }
        SavedTrigger = Other;
        SavedTrigger.BeginEvent();
        Direction = 1.0000000;
        poundTime = ChangeTime;
        SetTimer(ChangeTime, false);
        Enable('Timer');
        Enable('Tick');
        return;
    }
    stop;
}

defaultproperties
{
    bStatic=false
    bHidden=false
    RemoteRole=2
    bMovable=true
}