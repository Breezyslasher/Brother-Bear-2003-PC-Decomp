class TimedCue extends Actor
    notplaceable;

var bool bAlreadyDestroyed;

function Timer()
{
    // End:0x0B
    if(bAlreadyDestroyed)
    {
        return;
    }
    DoCutCueNotify();
    bAlreadyDestroyed = true;
    Destroy();
    return;
}

function SetupTimer(float Delay, string cue)
{
    sCutNotifyCue = cue;
    // End:0x25
    if(Delay <= 0.0100000)
    {
        Timer();
        return;        
    }
    else
    {
        SetTimer(Delay, false);
    }
    return;
}

defaultproperties
{
    bHidden=true
}