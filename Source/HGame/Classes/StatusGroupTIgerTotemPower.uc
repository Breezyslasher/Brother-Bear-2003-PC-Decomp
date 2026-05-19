class StatusGroupTIgerTotemPower extends StatusGroup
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
            nOutX = 60;
            nOutY = 32;            
        }
        else
        {
            // End:0x4F
            if(nCanvasSizeX == 640)
            {
                nOutX = 57;
                nOutY = 32;                
            }
            else
            {
                // End:0x71
                if(nCanvasSizeX == 800)
                {
                    nOutX = 80;
                    nOutY = 42;                    
                }
                else
                {
                    nOutX = 98;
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
            nOutX = 130;
            nOutY = 200;            
        }
        else
        {
            // End:0xC8
            if(nCanvasSizeX == 640)
            {
                nOutX = 140;
                nOutY = 230;                
            }
            else
            {
                // End:0xED
                if(nCanvasSizeX == 800)
                {
                    nOutX = 170;
                    nOutY = 260;                    
                }
                else
                {
                    nOutX = 212;
                    nOutY = 340;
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