class BearSwatTrigger extends Trigger;

var() name SwatAnimName;
var() float TimeDelayBeforeMove;
var Actor savedOther;
var Pawn savedInstigator;

function bool IsRelevant(Actor Other)
{
    return super.IsRelevant(Other);
    return;
}

function Activate(Actor Other, Pawn Instigator)
{
    LogInternal("BearSwatTrigger Activated by " $ string(Instigator));
    // End:0xF8
    if(Other.__NFUN_303__('Kenai'))
    {
        BearHero(Other).SwipableObject = self;
        BearHero(Other).SwipeObjectAnim = SwatAnimName;
        Other.GotoState('SwipingObject');
        // End:0xA8
        if(BearHero(Other).bSpecialNavMode)
        {
            BearHero(Other).bSpecialNavMode = false;
        }
        savedOther = Other;
        savedInstigator = Instigator;
        // End:0xD6
        if(TimeDelayBeforeMove > byte(0))
        {
            SetTimer(TimeDelayBeforeMove, false);            
        }
        else
        {
            Timer();
        }
        LogInternal("* Timer should be set");        
    }
    else
    {
        // End:0x159
        if(Other.__NFUN_303__('Koda') && Koda(Other).bDebugPath)
        {
            savedOther = Other;
            savedInstigator = Instigator;
            // End:0x153
            if(TimeDelayBeforeMove > byte(0))
            {
                SetTimer(TimeDelayBeforeMove, false);                
            }
            else
            {
                Timer();
            }
        }
    }
    return;
}

function Timer()
{
    LogInternal("BearSwatTrigger Timer called");
    Activate(savedOther, savedInstigator);
    SetTimer(0.0000000, false);
    return;
}

defaultproperties
{
    SwatAnimName="roar"
    TimeDelayBeforeMove=0.5000000
    TriggerType=5
    bTriggerOnceOnly=true
}