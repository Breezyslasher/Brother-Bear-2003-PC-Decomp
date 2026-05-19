class AssertMover extends Mover
    notplaceable;

var() float OpenTimes[6];
var() float CloseTimes[6];
var() bool bOnceOnlyStopOpen;
var() float WaitUnAssertTime;
var int LastKeyNum;

function BeginPlay()
{
    KeyNum = 0;
    super.BeginPlay();
    return;
}

function DoOpen()
{
    bOpening = true;
    bDelaying = false;
    LastKeyNum = bool(KeyNum);
    InterpolateTo(bool(bool(KeyNum) + 1), OpenTimes[bool(KeyNum)]);
    __NFUN_264__(OpeningSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    return;
}

function DoClose()
{
    bOpening = false;
    bDelaying = false;
    LastKeyNum = bool(KeyNum);
    InterpolateTo(bool(bool(KeyNum) - 1), CloseTimes[bool(KeyNum) - 1]);
    __NFUN_264__(ClosingSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    return;
}

state() AssertTriggerOpenTimed
{
    function bool HandleDoor(Pawn Other)
    {
        return HandleTriggerDoor(Other);
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        SavedTrigger = Other;
        Instigator = EventInstigator;
        // End:0x30
        if(SavedTrigger != none)
        {
            SavedTrigger.BeginEvent();
        }
        GotoState('AssertTriggerOpenTimed', 'Open');
        return;
    }

    function UnTrigger(Actor Other, Pawn EventInstigator)
    {
        SavedTrigger = Other;
        Instigator = EventInstigator;
        GotoState('AssertTriggerOpenTimed', 'WaitClose');
        return;
    }

    function InterpolateEnd(Actor Other)
    {
        return;
    }

    function BeginState()
    {
        bOpening = false;
        return;
    }
Open:

    Disable('Trigger');
    // End:0x23
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    // End:0x6D
    if((bool(KeyNum) + 1) >= bool(NumKeys))
    {
        // End:0x52
        if(bTriggerOnceOnly && bOnceOnlyStopOpen)
        {
            GotoState('None');
        }
        Disable('UnTrigger');
        Sleep(StayOpenTime);
        GotoState('AssertTriggerOpenTimed', 'CloseFully');
    }
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    __NFUN_568__(MoveAmbientSound, 1);
    GotoState('AssertTriggerOpenTimed', 'Open');
WaitClose:


    Disable('UnTrigger');
    __NFUN_301__();
    FinishedOpening();
    Sleep(WaitUnAssertTime);
CloseFully:


    DoClose();
    __NFUN_301__();
    FinishedClosing();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0xDB
    if(bool(KeyNum) > 0)
    {
        GotoState('AssertTriggerOpenTimed', 'CloseFully');
    }
    // End:0xEB
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
    Enable('Trigger');
    Enable('UnTrigger');
    stop;
    stop;    
}
