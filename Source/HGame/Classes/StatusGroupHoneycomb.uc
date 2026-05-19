class StatusGroupHoneycomb extends StatusGroup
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
            nOutX = 457;
            nOutY = 4;            
        }
        else
        {
            // End:0x55
            if(nCanvasSizeX == 640)
            {
                nOutX = 585;
                nOutY = 4;                
            }
            else
            {
                // End:0x7A
                if(nCanvasSizeX == 800)
                {
                    nOutX = 735;
                    nOutY = 4;                    
                }
                else
                {
                    nOutX = 940;
                    nOutY = 6;
                }
            }
        }        
    }
    else
    {
        // End:0xB2
        if(nCanvasSizeX == 512)
        {
            nOutX = 250;
            nOutY = 104;            
        }
        else
        {
            // End:0xD7
            if(nCanvasSizeX == 640)
            {
                nOutX = 310;
                nOutY = 130;                
            }
            else
            {
                // End:0xFC
                if(nCanvasSizeX == 800)
                {
                    nOutX = 388;
                    nOutY = 163;                    
                }
                else
                {
                    nOutX = 495;
                    nOutY = 208;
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