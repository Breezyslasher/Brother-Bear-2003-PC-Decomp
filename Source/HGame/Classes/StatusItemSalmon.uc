class StatusItemSalmon extends StatusItem
    notplaceable;

var float nHealthAmount;

function IncrementCount(int nNum)
{
    sgParent.smParent.playerHero.GetHealthStatusItem().IncrementCount(bool(nHealthAmount));
    return;
}

defaultproperties
{
    nHealthAmount=20.0000000
    strHudIcon="None"
    strToolTipId="InGameMenu_0013"
}