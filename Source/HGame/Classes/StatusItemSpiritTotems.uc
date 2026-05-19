class StatusItemSpiritTotems extends StatusItem
    notplaceable;

struct TTotemData
{
    var int nId;
    var int bPickedUp;
};

var TTotemData SpiritTotems[6];

function bool AllSpiritTotemsPickedUp()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x38 [Loop If]
    if(I < 6)
    {
        // End:0x2C
        if(SpiritTotems[I].bPickedUp > 0)
        {
            // [Explicit Continue]
            goto J0x2E;
        }
        return false;
        J0x2E:

        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return true;
    return;
}

function bool AnySpiritTotemsPickedUp()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x35 [Loop If]
    if(I < 6)
    {
        // End:0x2B
        if(SpiritTotems[I].bPickedUp > 0)
        {
            return true;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return false;
    return;
}

function int IsPickedUp(int nId)
{
    local int I;

    // End:0x5C
    if(nId == 0)
    {
        sgParent.smParent.playerHero.ClientMessage("ERROR in IsPickedUp- 0 is an invalid card id");
        return 0;
    }
    I = 0;
    J0x63:

    // End:0xA4 [Loop If]
    if(I < 6)
    {
        // End:0x9A
        if(SpiritTotems[I].nId == nId)
        {
            return SpiritTotems[I].bPickedUp;
        }
        I++;
        // [Loop Continue]
        goto J0x63;
    }
    return 0;
    return;
}

function SetPickedUp(int nId)
{
    local int I;

    // End:0x5D
    if(nId == 0)
    {
        sgParent.smParent.playerHero.ClientMessage("ERROR in SetPickedUp- 0 is an invalid card id");
        return;
    }
    I = 0;
    J0x64:

    // End:0xED [Loop If]
    if(I < 6)
    {
        // End:0xA2
        if(SpiritTotems[I].nId == nId)
        {
            SpiritTotems[I].bPickedUp = 1;
            // [Explicit Break]
            goto J0xED;
            // [Explicit Continue]
            goto J0xE3;
        }
        // End:0xE3
        if(SpiritTotems[I].nId == 0)
        {
            SpiritTotems[I].nId = nId;
            SpiritTotems[I].bPickedUp = 1;
            // [Explicit Break]
            goto J0xED;
        }
        J0xE3:

        I++;
        // [Loop Continue]
        goto J0x64;
    }
    J0xED:

    UpdateCount();
    return;
}

function MoveCardToEnd(int nStartIdx)
{
    local int I, nMovedCardId, MovedCardIsPickedUp;

    nMovedCardId = SpiritTotems[nStartIdx].nId;
    MovedCardIsPickedUp = SpiritTotems[nStartIdx].bPickedUp;
    I = nStartIdx + 1;
    J0x3A:

    // End:0xB4 [Loop If]
    if(I < 6)
    {
        // End:0xA7
        if(SpiritTotems[I].nId > 0)
        {
            SpiritTotems[I - 1].nId = SpiritTotems[I].nId;
            SpiritTotems[I - 1].bPickedUp = SpiritTotems[I].bPickedUp;
            // [Explicit Continue]
            goto J0xAA;
        }
        // [Explicit Break]
        goto J0xB4;
        J0xAA:

        I++;
        // [Loop Continue]
        goto J0x3A;
    }
    J0xB4:

    --I;
    SpiritTotems[I].nId = nMovedCardId;
    SpiritTotems[I].bPickedUp = MovedCardIsPickedUp;
    return;
}

function UpdateCount()
{
    local int I;

    nCount = 0;
    I = 0;
    J0x0E:

    // End:0x5C [Loop If]
    if(I < 6)
    {
        // End:0x35
        if(SpiritTotems[I].nId == 0)
        {
            return;
            // [Explicit Continue]
            goto J0x52;
        }
        // End:0x52
        if(SpiritTotems[I].bPickedUp == 1)
        {
            ++nCount;
        }
        J0x52:

        I++;
        // [Loop Continue]
        goto J0x0E;
    }
    return;
}

function Class<Actor> GetTotemClassFromId(int nTotemId)
{
    local Class<Actor> classST;

    switch(nTotemId)
    {
        // End:0x19
        case 1:
            classST = Class'HGame.TotemDeer';
            // End:0x7E
            break;
        // End:0x2C
        case 2:
            classST = Class'HGame.TotemChipmunk';
            // End:0x7E
            break;
        // End:0x3F
        case 3:
            classST = Class'HGame.TotemMammoth';
            // End:0x7E
            break;
        // End:0x52
        case 4:
            classST = Class'HGame.TotemMoose';
            // End:0x7E
            break;
        // End:0x65
        case 5:
            classST = Class'HGame.TotemOtter';
            // End:0x7E
            break;
        // End:0x78
        case 6:
            classST = Class'HGame.TotemBeaver';
            // End:0x7E
            break;
        // End:0xFFFF
        default:
            // End:0x7E
            break;
            break;
    }
    // End:0x9A
    if(VerifyTotemClass(nTotemId, classST))
    {
        return classST;        
    }
    else
    {
        return none;
    }
    return;
}

function bool VerifyTotemClass(int nTotemId, Class<Actor> classST)
{
    // End:0x98
    if(ClassIsChildOf(classST, Class'HGame.SpiritTotemIcon'))
    {
        // End:0x32
        if(Class<SpiritTotemIcon>(classST).default.Id == nTotemId)
        {
            return true;            
        }
        else
        {
            sgParent.smParent.playerHero.ClientMessage((("ERROR in spirit totem id" $ string(nTotemId)) $ " <> ") $ string(Class<SpiritTotemIcon>(classST).default.Id));
            return false;
        }        
    }
    else
    {
        sgParent.smParent.playerHero.ClientMessage((("ERROR in VerifyTotemClass- class is not SpiritTotemIcon " $ string(nTotemId)) $ " ") $ string(classST));
        return false;
    }
    return;
}

function GetTotemData(int nIdx, out int nId, out int bPickedUp)
{
    // End:0x48
    if((nIdx >= 0) && nIdx < 6)
    {
        nId = SpiritTotems[nIdx].nId;
        bPickedUp = SpiritTotems[nIdx].bPickedUp;        
    }
    else
    {
        sgParent.smParent.playerHero.ClientMessage("ERROR: Invalid Spirit Totem index in GetCardData");
        nId = 0;
        bPickedUp = 0;
    }
    return;
}

function int GetTotemId(int nIdx)
{
    local int nId, bPickedUp;

    GetTotemData(nIdx, nId, bPickedUp);
    return nId;
    return;
}

function SetTotemData(int nIdx, int nId, int bPickedUp)
{
    // End:0x48
    if((nIdx >= 0) && nIdx < 6)
    {
        SpiritTotems[nIdx].nId = nId;
        SpiritTotems[nIdx].bPickedUp = bPickedUp;        
    }
    else
    {
        sgParent.smParent.playerHero.ClientMessage("ERROR: Invalid SpiritTotems index in SetTotemData");
    }
    return;
}

function ShowTotemData()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x93 [Loop If]
    if(I < 6)
    {
        // End:0x2C
        if(SpiritTotems[I].nId == 0)
        {
            // [Explicit Break]
            goto J0x93;
        }
        sgParent.smParent.playerHero.ClientMessage((("ID: " $ string(SpiritTotems[I].nId)) $ " Picked Up: ") $ string(SpiritTotems[I].bPickedUp));
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0x93:

    return;
}

defaultproperties
{
    nActualIconW=52
    nActualIconH=64
    strToolTipId="InGameMenu_0021"
}