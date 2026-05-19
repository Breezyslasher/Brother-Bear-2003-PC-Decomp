class StatusItem extends Actor
    abstract
    notplaceable;

enum ECountColor
{
    CountColor_Black,               // 0
    CountColor_NearWhite,           // 1
    CountColor_White                // 2
};

var StatusItem siNext;
var StatusGroup sgParent;
var string strHudIcon;
var Texture textureHudIcon;
var bool bDisplayCount;
var bool bDisplayMaxCount;
var bool bMenuModeOnly;
var int nCount;
var int nMaxCount;
var int nCurrCountPotential;
var int nActualIconW;
var int nActualIconH;
var int nCountMiddleX;
var int nCountMiddleY;
var string strToolTipId;
var bool bDisplayWhenCountZero;
var bool bIncrementPosWhenCountZero;
var bool bTravelStatus;
var StatusItem.ECountColor CountColor;
var StatusItem.ECountColor CountShadowColor;

event PreBeginPlay()
{
    // End:0x27
    if(strHudIcon != "")
    {
        textureHudIcon = Texture(DynamicLoadObject(strHudIcon, Class'Engine.Texture'));
    }
    return;
}

function IncrementCount(int nNum)
{
    SetCount(nCount + nNum);
    return;
}

function SetCount(int nNum)
{
    nCount = nNum;
    // End:0x20
    if(nCount < 0)
    {
        nCount = 0;        
    }
    else
    {
        // End:0x48
        if(nCurrCountPotential != 0)
        {
            // End:0x45
            if(nCount > nCurrCountPotential)
            {
                nCount = nCurrCountPotential;
            }            
        }
        else
        {
            // End:0x6D
            if(nMaxCount != 0)
            {
                // End:0x6D
                if(nCount > nMaxCount)
                {
                    nCount = nMaxCount;
                }
            }
        }
    }
    return;
}

function int GetCount()
{
    return nCount;
    return;
}

function int GetPotentialCount()
{
    return nCurrCountPotential;
    return;
}

function IncrementCountPotential(int nNum)
{
    nCurrCountPotential += nNum;
    // End:0x21
    if(nCurrCountPotential < 0)
    {
        nCurrCountPotential = 0;        
    }
    else
    {
        // End:0x48
        if((nMaxCount != 0) && nCurrCountPotential > nMaxCount)
        {
            nCurrCountPotential = nMaxCount;
        }
    }
    return;
}

function SetCountToMaxPotential()
{
    nCount = nCurrCountPotential;
    return;
}

function float GetPotentialToMaxCountRatio()
{
    // End:0x1D
    if(nMaxCount != 0)
    {
        return byte(nCurrCountPotential) / byte(nMaxCount);        
    }
    else
    {
        LogInternal("Divide by 0");
        return 0.0000000;
    }
    return;
}

function float GetCountToMaxCountRatio()
{
    // End:0x1D
    if(nMaxCount > 0)
    {
        return byte(nCount) / byte(nMaxCount);        
    }
    else
    {
        LogInternal("Divide by 0");
        return 0.0000000;
    }
    return;
}

function float GetCountToCurrPotentialRatio()
{
    return byte(nCount) / byte(nCurrCountPotential);
    return;
}

function Color GetCountColor(optional bool bShadow)
{
    local Color colorRet;
    local StatusItem.ECountColor ColorToGet;

    // End:0x17
    if(bShadow)
    {
        ColorToGet = CountShadowColor;        
    }
    else
    {
        ColorToGet = CountColor;
    }
    switch(ColorToGet)
    {
        // End:0x58
        case 0:
            colorRet.R = 0;
            colorRet.G = 0;
            colorRet.B = 0;
            // End:0xBF
            break;
        // End:0x8A
        case 2:
            colorRet.R = bool(255);
            colorRet.G = bool(255);
            colorRet.B = bool(255);
            // End:0xBF
            break;
        // End:0xB9
        case 1:
            colorRet.R = 206;
            colorRet.G = 200;
            colorRet.B = 190;
            // End:0xBF
            break;
        // End:0xFFFF
        default:
            // End:0xBF
            break;
            break;
    }
    return colorRet;
    return;
}

function Font GetCountFont(Canvas Canvas)
{
    local Font fontRet;

    // End:0x26
    if(Canvas.SizeX < 640)
    {
        fontRet = Font'UWindow.MenuFontSmallBold512';        
    }
    else
    {
        // End:0x4C
        if(Canvas.SizeX == 640)
        {
            fontRet = Font'UWindow.MenuFontSmallBold640';            
        }
        else
        {
            // End:0x72
            if(Canvas.SizeX == 800)
            {
                fontRet = Font'UWindow.MenuFontSmallBold800';                
            }
            else
            {
                fontRet = Font'UWindow.MenuFontSmallBold1024';
            }
        }
    }
    return fontRet;
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    Canvas.SetPos(byte(nCurrX), byte(nCurrY));
    Canvas.DrawIcon(textureHudIcon, fScaleFactor);
    // End:0x57
    if(bDisplayCount)
    {
        DrawCount(Canvas, nCurrX, nCurrY, fScaleFactor);
    }
    return;
}

function DrawSpecifiedCount(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor, int nLocalCount)
{
    local Font fontSave;
    local string strCountDisplay;
    local float fXTextLen, fYTextLen, fXPos, fYPos;

    fXTextLen = 0.0000000;
    fYTextLen = 0.0000000;
    fontSave = Canvas.Font;
    strCountDisplay = string(nLocalCount);
    // End:0x5A
    if(bDisplayMaxCount == true)
    {
        strCountDisplay = (strCountDisplay $ "/") $ string(nMaxCount);
    }
    Canvas.Font = GetCountFont(Canvas);
    Canvas.__NFUN_470__(strCountDisplay, fXTextLen, fYTextLen);
    fXPos = (byte(nCurrX) + (byte(nCountMiddleX) * fScaleFactor)) - (fXTextLen / byte(2));
    fYPos = (byte(nCurrY) + (byte(nCountMiddleY) * fScaleFactor)) - (fYTextLen / byte(2));
    // End:0x11E
    if((fXPos + fXTextLen) > byte(Canvas.SizeX))
    {
        fXPos = (byte(Canvas.SizeX) - fXTextLen) - byte(2);
    }
    // End:0x15F
    if((fYPos + fYTextLen) > byte(Canvas.SizeY))
    {
        fYPos = (byte(Canvas.SizeY) - fYTextLen) - byte(2);
    }
    Canvas.SetPos(fXPos, fYPos);
    Canvas.DrawShadowText(strCountDisplay, GetCountColor(), GetCountColor(true));
    Canvas.Font = fontSave;
    return;
}

function DrawCount(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    DrawSpecifiedCount(Canvas, nCurrX, nCurrY, fScaleFactor, nCount);
    return;
}

function int GetHudIconUSize()
{
    // End:0x11
    if(textureHudIcon == none)
    {
        return nActualIconW;
    }
    // End:0x2E
    if(nActualIconW == 0)
    {
        return textureHudIcon.USize;        
    }
    else
    {
        return nActualIconW;
    }
    return;
}

function int GetHudIconVSize()
{
    // End:0x11
    if(textureHudIcon == none)
    {
        return nActualIconH;
    }
    // End:0x2E
    if(nActualIconH == 0)
    {
        return textureHudIcon.VSize;        
    }
    else
    {
        return nActualIconH;
    }
    return;
}

function string GetToolTip()
{
    return Localize("All", strToolTipId, "HPMenu");
    return;
}

function int GetTextureSizeIndex(Canvas Canvas)
{
    local int sizeIndex;

    // End:0x94
    if(HPConsole(sgParent.smParent.playerHero.Player.Console).menuBook.bIsOpen)
    {
        // End:0x66
        if(Canvas.SizeX <= 640)
        {
            sizeIndex = 1;            
        }
        else
        {
            // End:0x89
            if(Canvas.SizeX < 1024)
            {
                sizeIndex = 2;                
            }
            else
            {
                sizeIndex = 3;
            }
        }        
    }
    else
    {
        // End:0xB6
        if(Canvas.SizeX <= 640)
        {
            sizeIndex = 0;            
        }
        else
        {
            // End:0xD8
            if(Canvas.SizeX < 1024)
            {
                sizeIndex = 1;                
            }
            else
            {
                sizeIndex = 2;
            }
        }
    }
    return sizeIndex;
    return;
}

defaultproperties
{
    nCountMiddleX=50
    nCountMiddleY=58
    bDisplayWhenCountZero=true
    bIncrementPosWhenCountZero=true
    bTravelStatus=true
    CountColor=1
    bHidden=true
    DrawType=0
}