class StatusGroupSpiritTotems extends StatusGroup
    notplaceable;

const nSTART_X = 416;
const nSTART_Y = 4;

function GetGroupFinalXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    GetGroupFinalXY_2(bMenuMode, Canvas.SizeX, Canvas.SizeY, nIconWidth, nIconHeight, nOutX, nOutY);
    return;
}

function GetGroupFinalXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    local float fScaleFactor;

    fScaleFactor = GetScaleFactor(nCanvasSizeX);
    nOutX = bool(fScaleFactor * byte(416));
    nOutY = bool(fScaleFactor * byte(4));
    return;
}

function GetGroupFlyOriginXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    local int nFinalX, nFinalY;
    local float fScaleFactor;

    fScaleFactor = GetScaleFactor(Canvas.SizeX);
    GetGroupFinalXY(bMenuMode, Canvas, nIconWidth, nIconHeight, nFinalX, nFinalY);
    nOutX = nFinalX;
    nOutY = bool(-byte(nIconHeight) * fScaleFactor);
    return;
}

function RemovePickedUpTotemsFromLevel(SpiritTotemIcon stExceptThisInstance)
{
    local SpiritTotemIcon STotem;
    local int I;
    local StatusItemSpiritTotems siTotems;
    local Class<SpiritTotemIcon> classST;

    LogInternal("EXCEPT THIS INSTANCE  =  " $ string(stExceptThisInstance));
    // End:0xFE
    foreach AllActors(Class'HGame.SpiritTotemIcon', STotem)
    {
        // End:0xFD
        if((stExceptThisInstance == none) || STotem.Name != stExceptThisInstance.Name)
        {
            // End:0xFD
            if(StatusItemSpiritTotems(GetStatusItem(Class'HGame.StatusItemSpiritTotems')).IsPickedUp(STotem.Id) == 1)
            {
                smParent.playerHero.ClientMessage("Deleting spirit totem from level because Hero already has it: " $ string(STotem));
                STotem.Destroy();
            }
        }        
    }    
    return;
}

function bool GetGameStateTokenIndex(string strGameState, out int nIdx)
{
    local string strTest;

    nIdx = 0;
    J0x07:

    // End:0x66 [Loop If]
    if(nIdx < smParent.playerHero.TotalGameStateTokens)
    {
        strTest = smParent.playerHero.GetGameStateMasterListToken(nIdx);
        // End:0x5C
        if(strTest == strGameState)
        {
            return true;
        }
        nIdx++;
        // [Loop Continue]
        goto J0x07;
    }
    nIdx = 0;
    return false;
    return;
}

function bool HasCardGameStatePassed(string strCardGameState)
{
    local int nCurrStateTokenIdx, nCardStateTokenIdx;

    // End:0xCF
    if(GetGameStateTokenIndex(smParent.playerHero.CurrentGameState, nCurrStateTokenIdx))
    {
        // End:0x7F
        if(GetGameStateTokenIndex(strCardGameState, nCardStateTokenIdx))
        {
            // End:0x7C
            if(nCardStateTokenIdx <= nCurrStateTokenIdx)
            {
                smParent.playerHero.ClientMessage("Game state passed " $ strCardGameState);
                return true;
            }            
        }
        else
        {
            smParent.playerHero.ClientMessage("ERROR getting wizard card game state token idx " $ strCardGameState);
        }
    }
    return false;
    return;
}

defaultproperties
{
    bDisplayJustFirstItem=true
    fTotalEffectInTime=0.5000000
    fTotalHoldTime=3.0000000
    fTotalEffectOutTime=0.2000000
    MenuProps=3
}