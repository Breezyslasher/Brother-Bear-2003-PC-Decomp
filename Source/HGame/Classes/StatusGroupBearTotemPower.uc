class StatusGroupBearTotemPower extends StatusGroup
    notplaceable;

const GOLDEN_TOTEM_NUM = 2;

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
            nOutX = 35;
            nOutY = 32;            
        }
        else
        {
            // End:0x4F
            if(nCanvasSizeX == 640)
            {
                nOutX = 32;
                nOutY = 32;                
            }
            else
            {
                // End:0x71
                if(nCanvasSizeX == 800)
                {
                    nOutX = 47;
                    nOutY = 42;                    
                }
                else
                {
                    nOutX = 58;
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
            nOutX = 90;
            nOutY = 200;            
        }
        else
        {
            // End:0xC8
            if(nCanvasSizeX == 640)
            {
                nOutX = 100;
                nOutY = 230;                
            }
            else
            {
                // End:0xED
                if(nCanvasSizeX == 800)
                {
                    nOutX = 120;
                    nOutY = 260;                    
                }
                else
                {
                    nOutX = 150;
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