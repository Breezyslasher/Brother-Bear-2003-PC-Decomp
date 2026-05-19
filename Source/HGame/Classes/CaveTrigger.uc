class CaveTrigger extends Trigger;

var() int NumHoneycombsNeeded;
var bool bCaveOpen;

function Activate(Actor Other, Pawn Instigator)
{
    local BearsDialogManager BDM;
    local int numHoneycomb;

    numHoneycomb = BearHero(Other).GetHoneycombAmount();
    // End:0x28
    if(bCaveOpen == true)
    {
        return;
    }
    // End:0x3C
    foreach AllActors(Class'HGame.BearsDialogManager', BDM)
    {
        // End:0x3C
        break;        
    }    
    // End:0x5E
    if(numHoneycomb < NumHoneycombsNeeded)
    {
        BDM.HoneyCombWarning();        
    }
    else
    {
        bCaveOpen = true;
        BearHero(Other).SetHoneycombAmount(numHoneycomb - NumHoneycombsNeeded);
        bTriggerOnceOnly = true;
        super.Activate(Other, Instigator);
    }
    return;
}

defaultproperties
{
    NumHoneycombsNeeded=50
}