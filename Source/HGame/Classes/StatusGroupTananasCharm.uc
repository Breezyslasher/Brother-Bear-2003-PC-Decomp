class StatusGroupTananasCharm extends StatusGroup
    notplaceable;

function GetGroupFinalXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    GetGroupFinalXY_2(bMenuMode, Canvas.SizeX, Canvas.SizeY, nIconWidth, nIconHeight, nOutX, nOutY);
    return;
}

function GetGroupFinalXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    // End:0x90
    if(!bMenuMode)
    {
        // End:0x30
        if(nCanvasSizeX == 512)
        {
            nOutX = 465;
            nOutY = 63;            
        }
        else
        {
            // End:0x55
            if(nCanvasSizeX == 640)
            {
                nOutX = 595;
                nOutY = 63;                
            }
            else
            {
                // End:0x7A
                if(nCanvasSizeX == 800)
                {
                    nOutX = 745;
                    nOutY = 75;                    
                }
                else
                {
                    nOutX = 960;
                    nOutY = 95;
                }
            }
        }        
    }
    else
    {
        // End:0xB5
        if(nCanvasSizeX == 512)
        {
            nOutX = 305;
            nOutY = 202;            
        }
        else
        {
            // End:0xDA
            if(nCanvasSizeX == 640)
            {
                nOutX = 380;
                nOutY = 235;                
            }
            else
            {
                // End:0x102
                if(nCanvasSizeX == 800)
                {
                    nOutX = 475;
                    nOutY = 295;                    
                }
                else
                {
                    nOutX = 608;
                    nOutY = 376;
                }
            }
        }
    }
    return;
}

defaultproperties
{
    fTotalEffectInTime=0.3000000
    fTotalHoldTime=3.0000000
    fTotalEffectOutTime=0.3000000
    GameEffectType=2
}