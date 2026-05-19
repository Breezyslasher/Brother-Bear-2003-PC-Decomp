class StatusGroupSpeedBoost extends StatusGroup
    notplaceable;

function GetGroupFinalXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    GetGroupFinalXY_2(bMenuMode, Canvas.SizeX, Canvas.SizeY, nIconWidth, nIconHeight, nOutX, nOutY);
    return;
}

function GetGroupFinalXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    // End:0x22
    if(nCanvasSizeX <= 640)
    {
        nOutX = 5;
        nOutY = 32;        
    }
    else
    {
        // End:0x44
        if(nCanvasSizeX < 1024)
        {
            nOutX = 6;
            nOutY = 42;            
        }
        else
        {
            nOutX = 6;
            nOutY = 52;
        }
    }
    return;
}

defaultproperties
{
    fTotalEffectInTime=0.3000000
    fTotalHoldTime=1.0000000
    fTotalEffectOutTime=0.3000000
    GameEffectType=2
}