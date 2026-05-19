class StatusItemAcorn extends StatusItem
    notplaceable;

var float nHealthAmount;

function IncrementCount(int nNum)
{
    sgParent.smParent.playerHero.GetHealthStatusItem().IncrementCount(bool(nHealthAmount));
    return;
}

defaultproperties
{
    nHealthAmount=10.0000000
    strHudIcon="None"
    bDisplayCount=true
    nCountMiddleX=32
    nCountMiddleY=32
    strToolTipId="InGameMenu_0013"
    bDisplayWhenCountZero=false
}