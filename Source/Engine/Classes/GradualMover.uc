class GradualMover extends Mover
    notplaceable;

var(GradualProperties) float OpenTimes[6];
var(GradualProperties) float CloseTimes[6];
var(GradualProperties) name Tags[6];
var(GradualProperties) name Events[6];
var int LastKeyNum;
var bool bIsFullyOpen;

function BeginPlay()
{
    Tag = Tags[0];
    Event = Events[0];
    KeyNum = 0;
    bIsFullyOpen = false;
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

state() GradualTriggerOpenTimed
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
        GotoState('GradualTriggerOpenTimed', 'Open');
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
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x62
    if(bool(KeyNum) == (bool(NumKeys) - 1))
    {
        Sleep(StayOpenTime);
        AmbientSound = none;
        // End:0x56
        if(bTriggerOnceOnly)
        {
            GotoState('None');            
        }
        else
        {
            GotoState('GradualTriggerOpenTimed', 'Close');
        }
    }
    // End:0x8A
    if(Tags[bool(KeyNum)] == Tags[LastKeyNum])
    {
        GotoState('GradualTriggerOpenTimed', 'Open');
    }
    Tag = Tags[bool(KeyNum)];
    Event = Events[bool(KeyNum)];
    Enable('Trigger');
    stop;
Close:


    Disable('Trigger');
    DoClose();
    __NFUN_301__();
    FinishedClosing();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0xEE
    if(bool(KeyNum) > 0)
    {
        GotoState('GradualTriggerOpenTimed', 'Close');
    }
    Tag = Tags[0];
    Event = Events[0];
    AmbientSound = none;
    Enable('Trigger');
    stop;    
}

state() GradualTriggerPound
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        SavedTrigger = Other;
        Instigator = EventInstigator;
        GotoState('GradualTriggerPound', 'Open');
        return;
    }

    function UnTrigger(Actor Other, Pawn EventInstigator)
    {
        SavedTrigger = none;
        Instigator = none;
        GotoState('GradualTriggerPound', 'Close');
        return;
    }
Open:

    Disable('Trigger');
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x40
    if(bool(KeyNum) < (bool(NumKeys) - 1))
    {
        GotoState('GradualTriggerOpenTimed', 'Open');
    }
Close:


    Disable('Trigger');
    DoClose();
    __NFUN_301__();
    FinishedClosing();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x78
    if(bool(KeyNum) > 0)
    {
        GotoState('GradualTriggerOpenTimed', 'Close');
    }
    Sleep(StayOpenTime);
    // End:0x97
    if(bTriggerOnceOnly)
    {
        AmbientSound = none;
        GotoState('None');
    }
    // End:0xA8
    if(SavedTrigger != none)
    {
        goto 'Open';
    }
    stop;            
}

state() GradualTriggerToggle
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        SavedTrigger = Other;
        Instigator = EventInstigator;
        SavedTrigger.BeginEvent();
        // End:0x3D
        if(bIsFullyOpen)
        {
            GotoState('GradualTriggerToggle', 'Close');            
        }
        else
        {
            GotoState('GradualTriggerToggle', 'Open');
        }
        return;
    }

    function InterpolateEnd(Actor Other)
    {
        return;
    }
Open:

    Disable('Trigger');
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x4B
    if(bool(KeyNum) == (bool(NumKeys) - 1))
    {
        bIsFullyOpen = true;
        AmbientSound = none;
        Enable('Trigger');
        stop;
    }
    GotoState('GradualTriggerToggle', 'Open');
Close:


    Disable('Trigger');
    DoClose();
    __NFUN_301__();
    FinishedClosing();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x8F
    if(bool(KeyNum) > 0)
    {
        GotoState('GradualTriggerToggle', 'Close');
    }
    bIsFullyOpen = false;
    AmbientSound = none;
    Enable('Trigger');
    stop;        
}
