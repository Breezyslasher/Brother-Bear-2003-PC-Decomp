class PopupTrigger extends Trigger;

var(Popup) string dialogId;
var(Popup) bool bPlayDialogSound;
var(Popup) float fPopupDuration;
var(Popup) bool bDoNothingIfHeroCaptured;

function Trigger(Actor Other, Pawn EventInstigator)
{
    Activate(Other, EventInstigator);
    return;
}

function Activate(Actor Other, Pawn Instigator)
{
    // End:0x2D
    if(bDoNothingIfHeroCaptured && Hero(Level.PlayerHeroActor).bIsCaptured)
    {
        return;
    }
    // End:0x4F
    if(dialogId != "")
    {
        DeliverLocalizedDialog(dialogId, bPlayDialogSound, fPopupDuration);
    }
    return;
}

defaultproperties
{
    bPlayDialogSound=true
    bDoNothingIfHeroCaptured=true
    bTriggerOnceOnly=true
}