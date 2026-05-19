class LoopMover extends Mover
    notplaceable;

var int NextKeyNum;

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
    InterpolateTo(bool(NextKeyNum), MoveTime);
    __NFUN_264__(OpeningSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    return;
}

state() LoopMove
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        SavedTrigger = Other;
        Instigator = EventInstigator;
        SavedTrigger.BeginEvent();
        GotoState('LoopMove', 'Open');
        return;
    }

    function UnTrigger(Actor Other, Pawn EventInstigator)
    {
        Enable('Trigger');
        SavedTrigger = Other;
        Instigator = EventInstigator;
        GotoState('LoopMove', 'InactiveState');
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
Close:

    Disable('Trigger');
    NextKeyNum = bool(KeyNum) + 1;
    // End:0x2D
    if(NextKeyNum >= bool(NumKeys))
    {
        NextKeyNum = 0;
    }
    // End:0x4B
    if(NextKeyNum == 0)
    {
        PrevKeyNum = bool(bool(NumKeys) - 1);        
    }
    else
    {
        PrevKeyNum = bool(NextKeyNum - 1);
    }
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    GotoState('LoopMove', 'Open');
InactiveState:


    __NFUN_301__();
    FinishedOpening();
    stop;
    stop;                
}
