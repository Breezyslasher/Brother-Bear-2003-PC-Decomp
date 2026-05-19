class ElevatorMover extends Mover
    notplaceable;

var int LastKeyNum;
var int NextKeyNum;
var int MoveDirection;
var float MoveTimeInterval;
var bool bMoveKey;
var() bool bGoStraight;
var() bool bUseTriggerMoveTime;
var() name PuzzleName;

function BeginPlay()
{
    super.BeginPlay();
    bMoveKey = true;
    return;
}

function MoveKeyframe(int NewKeyNum, float newMoveTime)
{
    // End:0x0D
    if(!bMoveKey)
    {
        return;
    }
    NextKeyNum = NewKeyNum;
    // End:0x5A
    if(NextKeyNum < bool(KeyNum))
    {
        MoveDirection = -1;
        MoveTimeInterval = newMoveTime / byte(bool(KeyNum) - NextKeyNum);
        GotoState('ElevatorTriggerGradual', 'ChangeFrame');
    }
    // End:0x98
    if(NextKeyNum > bool(KeyNum))
    {
        MoveDirection = 1;
        MoveTimeInterval = newMoveTime / byte(NextKeyNum - bool(KeyNum));
        GotoState('ElevatorTriggerGradual', 'ChangeFrame');
    }
    return;
}

function DoOpen()
{
    local float localMoveTime;

    bOpening = true;
    bDelaying = false;
    LastKeyNum = bool(KeyNum);
    // End:0x33
    if(bUseTriggerMoveTime)
    {
        localMoveTime = MoveTimeInterval;        
    }
    else
    {
        localMoveTime = MoveTime;
    }
    // End:0x61
    if(!bGoStraight)
    {
        InterpolateTo(bool(bool(KeyNum) + 1), localMoveTime);        
    }
    else
    {
        // End:0x7E
        if(bKeepRotationDirection)
        {
            InterpolateTo(bool(NextKeyNum), localMoveTime);            
        }
        else
        {
            InterpolateTo(bool(NextKeyNum), localMoveTime * byte(NextKeyNum - bool(KeyNum)));
        }
    }
    __NFUN_264__(OpeningSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    return;
}

function DoClose()
{
    local float localMoveTime;

    bOpening = false;
    bDelaying = false;
    LastKeyNum = bool(KeyNum);
    // End:0x33
    if(bUseTriggerMoveTime)
    {
        localMoveTime = MoveTimeInterval;        
    }
    else
    {
        localMoveTime = MoveTime;
    }
    // End:0x61
    if(!bGoStraight)
    {
        InterpolateTo(bool(bool(KeyNum) - 1), localMoveTime);        
    }
    else
    {
        // End:0x7E
        if(bKeepRotationDirection)
        {
            InterpolateTo(bool(NextKeyNum), localMoveTime);            
        }
        else
        {
            InterpolateTo(bool(NextKeyNum), localMoveTime * byte(bool(KeyNum) - NextKeyNum));
        }
    }
    __NFUN_264__(ClosingSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    return;
}

state() ElevatorTriggerGradual
{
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
