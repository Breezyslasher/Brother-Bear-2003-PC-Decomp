class StatusGroupFishRaceCounter extends StatusGroup
    notplaceable;

function GetGroupFinalXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    GetGroupFinalXY_2(bMenuMode, Canvas.SizeX, Canvas.SizeY, nIconWidth, nIconHeight, nOutX, nOutY);
    return;
}

function GetGroupFinalXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    // End:0x2D
    if(nCanvasSizeX <= 640)
    {
        nOutX = (nCanvasSizeX - 171) / 2;
        nOutY = 4;        
    }
    else
    {
        nOutX = (nCanvasSizeX - 210) / 2;
        nOutY = 8;
    }
    return;
}

defaultproperties
{
    fTotalEffectInTime=0.3000000
    fTotalHoldTime=2.0000000
    fTotalEffectOutTime=0.3000000
    GameEffectType=2
    bNormallyRenderInCutScene=true
    bCurrRenderInCutScene=true
}