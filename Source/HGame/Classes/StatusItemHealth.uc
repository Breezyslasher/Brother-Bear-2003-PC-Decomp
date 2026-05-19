class StatusItemHealth extends StatusItem
    notplaceable;

const TOP_OFFSET = 1;
const BOTTOM_OFFSET = 11;
const CHANGE_BASE_HOLD = 0.1;
const CHANGE_PERPOINT_HOLD = 0.055;
const CHANGE_BASE_FADE = 0.1;
const CHANGE_PERPOINT_FADE = 0.026;

var Texture borderTexture[4];
var Texture fillTexture[4];
var int iconWidth[4];
var int iconHeight[4];
var int nCurrChange;
var float fTotalFadeTime;
var float fCurrFadeTime;
var int nUnitsPerIcon;
var int nMaxIcons;
var bool bHide;

event PreBeginPlay()
{
    super.PreBeginPlay();
    borderTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.HeartBorder", Class'Engine.Texture'));
    borderTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.HeartBorderMed", Class'Engine.Texture'));
    borderTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.HeartBorderLrg", Class'Engine.Texture'));
    borderTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.HeartBorderXLg", Class'Engine.Texture'));
    fillTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.HeartFill", Class'Engine.Texture'));
    fillTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.HeartFillMed", Class'Engine.Texture'));
    fillTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.HeartFillLrg", Class'Engine.Texture'));
    fillTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.HeartFillXLg", Class'Engine.Texture'));
    return;
}

function IncrementCount(int nNum)
{
    super.IncrementCount(nNum);
    nCurrChange = nNum;
    GotoState('HoldChange');
    return;
}

function IncrementCountPotential(int nNum)
{
    super.IncrementCountPotential(nNum);
    // End:0x21
    if(nNum > 0)
    {
        nCount = nCurrCountPotential;
    }
    return;
}

function Color GetHealthDrawColor()
{
    local Color colorReturn;

    colorReturn.R = bool(255);
    colorReturn.G = bool(255);
    colorReturn.B = bool(255);
    return colorReturn;
    return;
}

function Color GetChangeInHealthDrawColor()
{
    local Color colorReturn;

    colorReturn.R = 0;
    colorReturn.G = 0;
    colorReturn.B = 0;
    return colorReturn;
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int nX, nY;
    local float fSegmentHeight, fSegmentStartAt;
    local int nTotalOffsets;
    local Texture textureEmpty;
    local Color colorSave;
    local byte byStyleSave;
    local int I, nNumHealthIcons, nRemainingCount;
    local float fFillRatio, fCurrBarBeforeEffect, fCurrBarAfterEffect;
    local Texture textureBorder, textureFill;
    local int textureHeight, textureWidth, sizeIndex;

    // End:0x0E
    if(bHide == true)
    {
        return;
    }
    nX = nCurrX;
    nY = nCurrY;
    fSegmentHeight = 0.0000000;
    fSegmentStartAt = 0.0000000;
    nTotalOffsets = 1 + 11;
    sizeIndex = GetTextureSizeIndex(Canvas);
    textureBorder = borderTexture[sizeIndex];
    textureFill = fillTexture[sizeIndex];
    textureWidth = iconWidth[sizeIndex];
    textureHeight = iconHeight[sizeIndex];
    nActualIconW = textureWidth;
    nActualIconH = textureHeight;
    nNumHealthIcons = nCurrCountPotential / nUnitsPerIcon;
    // End:0xDE
    if((byte(nCurrCountPotential) % byte(nUnitsPerIcon)) > byte(0))
    {
        ++nNumHealthIcons;
    }
    nRemainingCount = nCount;
    byStyleSave = Canvas.Style;
    colorSave = Canvas.DrawColor;
    I = 0;
    J0x118:

    // End:0x30B [Loop If]
    if(I < nNumHealthIcons)
    {
        // End:0x144
        if(nRemainingCount >= nUnitsPerIcon)
        {
            fFillRatio = 1.0000000;            
        }
        else
        {
            fFillRatio = byte(nRemainingCount) / byte(nUnitsPerIcon);
        }
        nRemainingCount -= nUnitsPerIcon;
        // End:0x176
        if(nRemainingCount < 0)
        {
            nRemainingCount = 0;
        }
        Canvas.DrawColor.R = bool(255);
        Canvas.DrawColor.G = bool(255);
        Canvas.DrawColor.B = bool(255);
        Canvas.Style = byStyleSave;
        Canvas.SetPos(byte(nX), byte(nY));
        Canvas.DrawIcon(textureBorder, 1.0000000);
        // End:0x25E
        if(!IsInState('NormalDisplay'))
        {
            fCurrBarAfterEffect = byte(nCount) / byte(nUnitsPerIcon);
            // End:0x25E
            if((fCurrBarAfterEffect >= byte(I)) && fCurrBarAfterEffect <= byte(I + 1))
            {
                Canvas.DrawColor = GetHealthDrawColor();
            }
        }
        // End:0x2F5
        if(fFillRatio > byte(0))
        {
            fSegmentHeight = fFillRatio * byte(textureHeight);
            fSegmentStartAt = byte(textureHeight) - fSegmentHeight;
            Canvas.SetPos(byte(nX), byte(nY) + fSegmentStartAt);
            Canvas.__NFUN_466__(textureFill, byte(textureFill.USize), fSegmentHeight, 0.0000000, fSegmentStartAt, byte(textureFill.USize), fSegmentHeight);
        }
        nX += textureWidth;
        I++;
        // [Loop Continue]
        goto J0x118;
    }
    Canvas.DrawColor = colorSave;
    return;
}

auto state NormalDisplay
{
    function BeginState()
    {
        nCurrChange = 0;
        return;
    }
    stop;
}

state HoldChange
{
    function Timer()
    {
        GotoState('FadeChangeOut');
        return;
    }

    function Color GetHealthDrawColor()
    {
        local Color colorReturn;

        // End:0x36
        if(nCurrChange < 0)
        {
            colorReturn.R = 0;
            colorReturn.G = 0;
            colorReturn.B = bool(255);            
        }
        else
        {
            colorReturn.R = 0;
            colorReturn.G = bool(255);
            colorReturn.B = 0;
        }
        return colorReturn;
        return;
    }

    function Color GetChangeInHealthDrawColor()
    {
        local Color colorReturn;

        colorReturn.R = bool(255);
        colorReturn.G = bool(255);
        colorReturn.B = bool(255);
        return colorReturn;
        return;
    }

    function float GetHoldChangeTime()
    {
        local float fHoldTime;

        fHoldTime = ((Abs(byte(nCurrChange)) - byte(1)) * 0.0550000) + 0.1000000;
        // End:0x3A
        if(fHoldTime > 2.0000000)
        {
            fHoldTime = 2.0000000;
        }
        return fHoldTime;
        return;
    }

    function BeginState()
    {
        SetTimer(GetHoldChangeTime(), false);
        return;
    }
    stop;
}

state FadeChangeOut
{
    event Tick(float fDelta)
    {
        local float fBlueGreen;

        // End:0x3C
        if(fCurrFadeTime <= fTotalFadeTime)
        {
            fCurrFadeTime += fDelta;
            // End:0x3C
            if(fCurrFadeTime >= fTotalFadeTime)
            {
                fCurrFadeTime = fTotalFadeTime;
                GotoState('NormalDisplay');
            }
        }
        return;
    }

    function Color GetHealthDrawColor()
    {
        local Color colorReturn;
        local float fFade;

        fFade = 255.0000000 * (fCurrFadeTime / fTotalFadeTime);
        // End:0x57
        if(nCurrChange <= 0)
        {
            colorReturn.R = int(fFade);
            colorReturn.G = int(fFade);
            colorReturn.B = bool(255);            
        }
        else
        {
            colorReturn.R = int(fFade);
            colorReturn.G = bool(255);
            colorReturn.B = int(fFade);
        }
        return colorReturn;
        return;
    }

    function Color GetChangeInHealthDrawColor()
    {
        local Color colorReturn;
        local float fColor;

        fColor = 255.0000000 - (byte(255) * (fCurrFadeTime / fTotalFadeTime));
        colorReturn.R = int(fColor);
        colorReturn.G = int(fColor);
        colorReturn.B = int(fColor);
        return colorReturn;
        return;
    }

    function float GetFadeChangeTime()
    {
        local float fChangeTime;

        fChangeTime = ((Abs(byte(nCurrChange)) - byte(1)) * 0.0260000) + 0.1000000;
        // End:0x3A
        if(fChangeTime > 2.0000000)
        {
            fChangeTime = 2.0000000;
        }
        return fChangeTime;
        return;
    }

    function BeginState()
    {
        fCurrFadeTime = 0.0000000;
        fTotalFadeTime = GetFadeChangeTime();
        return;
    }
    stop;
}

defaultproperties
{
    iconWidth(0)=25
    iconWidth(1)=37
    iconWidth(2)=47
    iconWidth(3)=55
    iconHeight(0)=22
    iconHeight(1)=32
    iconHeight(2)=42
    iconHeight(3)=50
    nUnitsPerIcon=100
    nMaxIcons=8
    bDisplayCount=true
    bDisplayMaxCount=true
    nCount=300
    nMaxCount=800
    nCurrCountPotential=300
    strToolTipId="InGameMenu_0022"
}