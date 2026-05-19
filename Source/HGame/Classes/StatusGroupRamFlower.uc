class StatusGroupRamFlower extends StatusGroup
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
            nOutX = 400;
            nOutY = 60;            
        }
        else
        {
            // End:0x55
            if(nCanvasSizeX == 640)
            {
                nOutX = 530;
                nOutY = 60;                
            }
            else
            {
                // End:0x7A
                if(nCanvasSizeX == 800)
                {
                    nOutX = 665;
                    nOutY = 72;                    
                }
                else
                {
                    nOutX = 860;
                    nOutY = 90;
                }
            }
        }        
    }
    else
    {
        // End:0xB2
        if(nCanvasSizeX == 512)
        {
            nOutX = 200;
            nOutY = 198;            
        }
        else
        {
            // End:0xD4
            if(nCanvasSizeX == 640)
            {
                nOutX = 250;
                nOutY = 230;                
            }
            else
            {
                // End:0xFC
                if(nCanvasSizeX == 800)
                {
                    nOutX = 313;
                    nOutY = 288;                    
                }
                else
                {
                    nOutX = 400;
                    nOutY = 368;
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