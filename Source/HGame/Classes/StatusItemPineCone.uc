class StatusItemPineCone extends StatusItem
    notplaceable;

function IncrementCount(int nNum)
{
    sgParent.smParent.playerHero.GetHealthStatusItem().IncrementCountPotential(StatusItemHealth(sgParent.smParent.playerHero.GetHealthStatusItem()).nUnitsPerIcon);
    return;
}

defaultproperties
{
    strHudIcon="None"
    strToolTipId="InGameMenu_0013"
}