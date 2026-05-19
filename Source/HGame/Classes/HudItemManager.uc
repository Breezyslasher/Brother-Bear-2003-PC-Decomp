class HudItemManager extends Actor
    notplaceable;

const BASE_RESOLUTION_X = 640.0;

function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
{
    return;
}

function float GetScaleFactor(Canvas Canvas)
{
    return byte(Canvas.SizeX) / 640.0000000;
    return;
}

defaultproperties
{
    DrawType=0
}