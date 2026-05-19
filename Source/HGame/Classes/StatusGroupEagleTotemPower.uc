class StatusGroupEagleTotemPower extends StatusGroup
    notplaceable;

function GetGroupFinalXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    GetGroupFinalXY_2(bMenuMode, Canvas.SizeX, Canvas.SizeY, nIconWidth, nIconHeight, nOutX, nOutY);
    return;
}

function GetGroupFinalXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    // End:0x84
    if(!bMenuMode)
    {
        // End:0x2D
        if(nCanvasSizeX == 512)
        {
            nOutX = 28;
            nOutY = 32;            
        }
        else
        {
            // End:0x4F
            if(nCanvasSizeX == 640)
            {
                nOutX = 28;
                nOutY = 36;                
            }
            else
            {
                // End:0x71
                if(nCanvasSizeX == 800)
                {
                    nOutX = 45;
                    nOutY = 42;                    
                }
                else
                {
                    nOutX = 55;
                    nOutY = 52;
                }
            }
        }        
    }
    else
    {
        // End:0xA6
        if(nCanvasSizeX == 512)
        {
            nOutX = 80;
            nOutY = 105;            
        }
        else
        {
            // End:0xC8
            if(nCanvasSizeX == 640)
            {
                nOutX = 92;
                nOutY = 130;                
            }
            else
            {
                // End:0xEA
                if(nCanvasSizeX == 800)
                {
                    nOutX = 120;
                    nOutY = 150;                    
                }
                else
                {
                    nOutX = 137;
                    nOutY = 195;
                }
            }
        }
    }
    return;
}

defaultproperties
{
    fTotalEffectInTime=0.3000000
    fTotalHoldTime=2.0000000
    fTotalEffectOutTime=0.3000000
    GameEffectType=2
}