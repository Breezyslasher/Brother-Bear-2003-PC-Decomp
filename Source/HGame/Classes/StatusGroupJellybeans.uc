class StatusGroupJellybeans extends StatusGroup
    notplaceable;

function GetGroupFinalXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    GetGroupFinalXY_2(bMenuMode, Canvas.SizeX, Canvas.SizeY, nIconWidth, nIconHeight, nOutX, nOutY);
    return;
}

function GetGroupFinalXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    local float fScaleFactor;

    fScaleFactor = GetScaleFactor(nCanvasSizeX);
    nOutX = bool((byte(nCanvasSizeX) - (fScaleFactor * byte(nIconWidth))) - (fScaleFactor * byte(4)));
    nOutY = bool(fScaleFactor * byte(4));
    return;
}

function GetGroupFlyOriginXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nX, out int nY)
{
    local int nFinalX, nFinalY;
    local float fScaleFactor;

    fScaleFactor = GetScaleFactor(Canvas.SizeX);
    GetGroupFinalXY(bMenuMode, Canvas, nIconWidth, nIconHeight, nFinalX, nFinalY);
    nX = nFinalX;
    nY = bool(-fScaleFactor * byte(nIconHeight));
    return;
}

defaultproperties
{
    fTotalEffectInTime=0.3000000
    fTotalHoldTime=3.0000000
    fTotalEffectOutTime=0.3000000
}