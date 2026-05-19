class TriggerRoar extends Triggers;

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x27
    if(EventInstigator.__NFUN_303__('Kenai'))
    {
        EventInstigator.GotoState('Roaring');        
    }
    else
    {
        EventInstigator.GotoState('IdleWander', 'KodaRoar');
    }
    return;
}
