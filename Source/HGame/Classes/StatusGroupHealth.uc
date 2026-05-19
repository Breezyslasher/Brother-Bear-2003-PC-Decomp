class StatusGroupHealth extends StatusGroup
    notplaceable;

function GetGroupFinalXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    // End:0x84
    if(!bMenuMode)
    {
        // End:0x2D
        if(nCanvasSizeX == 512)
        {
            nOutX = 4;
            nOutY = 4;            
        }
        else
        {
            // End:0x4F
            if(nCanvasSizeX == 640)
            {
                nOutX = 4;
                nOutY = 4;                
            }
            else
            {
                // End:0x71
                if(nCanvasSizeX == 800)
                {
                    nOutX = 4;
                    nOutY = 4;                    
                }
                else
                {
                    nOutX = 6;
                    nOutY = 6;
                }
            }
        }        
    }
    else
    {
        // End:0xA6
        if(nCanvasSizeX == 512)
        {
            nOutX = 40;
            nOutY = 40;            
        }
        else
        {
            // End:0xC8
            if(nCanvasSizeX == 640)
            {
                nOutX = 50;
                nOutY = 50;                
            }
            else
            {
                // End:0xEA
                if(nCanvasSizeX == 800)
                {
                    nOutX = 62;
                    nOutY = 62;                    
                }
                else
                {
                    nOutX = 72;
                    nOutY = 80;
                }
            }
        }
    }
    return;
}

defaultproperties
{
    fTotalEffectInTime=0.5000000
    fTotalHoldTime=3.0000000
    fTotalEffectOutTime=0.2000000
    GameEffectType=2
}