class MixMover extends Mover
    notplaceable;

var() float OpenTimes[6];
var() float CloseTimes[6];
var() name Tags[6];
var() name Events[6];
var() name AttachTag;
var int LastKeyNum;
var int NextKeyNum;
var int MoveDirection;
var bool bMoveKey;

function BeginPlay()
{
    KeyNum = 0;
    bMoveKey = true;
    super.BeginPlay();
    return;
}

function PostBeginPlay()
{
    local Actor Act;
    local Mover Mov;

    super.PostBeginPlay();
    // End:0x93
    if(!bSlave && AttachTag != 'None')
    {
        // End:0x92
        foreach AllActors(Class'Engine.Actor', Act, AttachTag)
        {
            Mov = Mover(Act);
            // End:0x62
            if(Mov == none)
            {
                Act.SetBase(self);
                // End:0x91
                continue;
            }
            // End:0x91
            if(Mov.bSlave)
            {
                Mov.GotoState('None');
                Mov.SetBase(self);
            }            
        }        
    }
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

function MoveKeyframe(int NewKeyNum)
{
    // End:0x0D
    if(!bMoveKey)
    {
        return;
    }
    NextKeyNum = NewKeyNum;
    // End:0x3F
    if(NextKeyNum < bool(KeyNum))
    {
        MoveDirection = -1;
        GotoState('ElevatorTriggerGradual', 'ChangeFrame');
    }
    // End:0x62
    if(NextKeyNum > bool(KeyNum))
    {
        MoveDirection = 1;
        GotoState('ElevatorTriggerGradual', 'ChangeFrame');
    }
    return;
}

state() ElevatorTriggerGradual
{
    function bool HandleDoor(Pawn Other)
    {
        return HandleTriggerDoor(Other);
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
ChangeFrame:

    bMoveKey = false;
    // End:0x2F
    if(MoveDirection > 0)
    {
        DoOpen();
        __NFUN_301__();
        FinishedClosing();
        __NFUN_568__(MoveAmbientSound, 1);        
    }
    else
    {
        DoClose();
        __NFUN_301__();
        FinishedOpening();
        __NFUN_568__(MoveAmbientSound, 1);
    }
    // End:0x64
    if(bool(KeyNum) != NextKeyNum)
    {
        GotoState('ElevatorTriggerGradual', 'ChangeFrame');
    }
    bMoveKey = true;
    stop;
    stop;        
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
Begin:

    Tag = Tags[0];
    Event = Events[0];
    Enable('Trigger');
    stop;
Open:


    Disable('Trigger');
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x7A
    if(bool(KeyNum) == bool(NumKeys))
    {
        Sleep(StayOpenTime);
        // End:0x6E
        if(bTriggerOnceOnly)
        {
            GotoState('None');            
        }
        else
        {
            GotoState('GradualTriggerOpenTimed', 'Close');
        }
    }
    // End:0xA2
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
    // End:0x106
    if(bool(KeyNum) > 0)
    {
        GotoState('GradualTriggerOpenTimed', 'Close');
    }
    Tag = Tags[0];
    Event = Events[0];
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

    function BeginState()
    {
        bOpening = false;
        return;
    }
Begin:

    Tag = Tags[0];
    Event = Events[0];
    stop;
Open:


    Disable('Trigger');
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x58
    if(bool(KeyNum) < bool(NumKeys))
    {
        GotoState('GradualTriggerOpenTimed', 'Open');
    }
Close:


    Disable('Trigger');
    DoClose();
    __NFUN_301__();
    FinishedClosing();
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x90
    if(bool(KeyNum) > 0)
    {
        GotoState('GradualTriggerOpenTimed', 'Close');
    }
    Sleep(StayOpenTime);
    // End:0xA8
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
    // End:0xB9
    if(SavedTrigger != none)
    {
        goto 'Open';
    }
    stop;        
}
