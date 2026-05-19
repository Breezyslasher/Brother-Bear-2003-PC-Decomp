class Crow extends Bird
    config;

function PlayRunAnim(optional float TweenTime)
{
    __NFUN_260__('hop', 3.0000000, 0.1200000);
    return;
}

function TweenToRunning(float TweenTime)
{
    PlayRunAnim(TweenTime);
    return;
}

function TweenToWalking(float TweenTime)
{
    PlayRunAnim(TweenTime);
    return;
}

function PlayWaiting(optional float TweenTime)
{
    __NFUN_260__('Idle',, TweenTime);
    return;
}

function DrawDebugInfo(Canvas Canvas)
{
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.5800000);
    Canvas.__NFUN_465__("Tracking...." $ string(self));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6000000);
    Canvas.__NFUN_465__("State......." $ string(GetStateName()));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6200000);
    Canvas.__NFUN_465__("Anim........" $ string(AnimSequence));
    return;
}

state PathToGoal
{
    function BeginState()
    {
        RotationRate.Yaw = 65000;
        SetTimer(FRand(), false);
        super.BeginState();
        return;
    }

    function Timer()
    {
        LogInternal(string(self) $ " Timer called");
        GotoState('PathToGoal', 'BirdPause');
        return;
    }

    function EndState()
    {
        RotationRate.Yaw = default.RotationRate.Yaw;
        super.EndState();
        return;
    }
BirdPause:

    StopMoving();
    PlayWaiting(0.1200000);
    Sleep(FRand() + 0.4000000);
    SetTimer(FRand() + 1.0000000, false);
    CachedNavPoint = none;
    GotoState('PathToGoal', 'Begin');
Reached:


    SetTimer(0.0000000, false);
    StopMoving();
    OnEvent('ActionDone');
    DoCutCueNotify();
    // End:0x9C
    if((AnimSequence != 'takeOff') && AnimSequence != 'Fly')
    {
        __NFUN_259__('takeOff',, 0.1200000);
        FinishAnim();
        __NFUN_260__('Fly',, 0.1200000);
    }
    GotoState('movetogoal');
    stop;                
}

defaultproperties
{
    bDoNothingAtStart=true
    GroundSpeed=210.0000000
    WalkAnimName="hop"
    RunAnimName="hop"
    AnimSequence="Idle"
    AmbientGlow=65
}