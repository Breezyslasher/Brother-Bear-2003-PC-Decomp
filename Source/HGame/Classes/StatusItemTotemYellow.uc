class StatusItemTotemYellow extends StatusItem
    notplaceable;

const strYELLOWTOTEMBAR_FULL = "HP2_Menu.Icon.HP2Timer";
const strYELLOWTOTEMBAR_EMPTY = "HP2_Menu.Icon.HP2EmptyBar";
const fYELLOWTOTEM_EMPTY_W = 205.0;
const fYELLOWTOTEM_EMPTY_H = 58.0;
const fYELLOWTOTEM_X = 80;
const fYELLOWTOTEM_Y = 100;
const fFULL_BAR_W = 118.0;

var Texture textureYellowTotemEmpty;
var Texture textureFullBar;
var float fFULL_OFFSET_X;
var float fFULL_OFFSET_Y;
var float fAmountTotemPower;
var float fFullTotemPower;
var float fAddTotemPower;

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int Ox, Oy;
    local float fFullRatio, fSegmentWidth;

    // End:0x1BF
    if((BearHud(sgParent.smParent.playerHero.myHUD).IceRunManager == none) && BearHud(sgParent.smParent.playerHero.myHUD).SalmonRunManager == none)
    {
        // End:0x7B
        if(textureYellowTotemEmpty == none)
        {
            LoadTotemBarGraphics();
        }
        fScaleFactor = Canvas.GetHudScaleFactor();
        Ox = bool(byte(80) * fScaleFactor);
        Oy = bool(byte(100) * fScaleFactor);
        Canvas.SetPos(byte(Ox), byte(Oy));
        Canvas.DrawIcon(textureYellowTotemEmpty, fScaleFactor);
        fAmountTotemPower = fAddTotemPower * byte(nCount);
        // End:0x113
        if(fAmountTotemPower > fFullTotemPower)
        {
            fAmountTotemPower = fFullTotemPower;
        }
        fFullRatio = fAmountTotemPower / fFullTotemPower;
        fSegmentWidth = fFullRatio * 118.0000000;
        Canvas.SetPos(byte(Ox) + (fFULL_OFFSET_X * fScaleFactor), byte(Oy) + (fFULL_OFFSET_Y * fScaleFactor));
        Canvas.__NFUN_466__(textureFullBar, fSegmentWidth * fScaleFactor, byte(textureFullBar.VSize) * fScaleFactor, 0.0000000, 0.0000000, fSegmentWidth, byte(textureFullBar.VSize));
    }
    return;
}

function LoadTotemBarGraphics()
{
    fFULL_OFFSET_X = 51.0000000;
    fFULL_OFFSET_Y = 26.0000000;
    fAmountTotemPower = 0.0000000;
    fFullTotemPower = 100.0000000;
    fAddTotemPower = 10.0000000;
    textureYellowTotemEmpty = Texture(DynamicLoadObject("HP2_Menu.Icon.HP2Timer", Class'Engine.Texture'));
    textureFullBar = Texture(DynamicLoadObject("HP2_Menu.Icon.HP2EmptyBar", Class'Engine.Texture'));
    return;
}

defaultproperties
{
    nCountMiddleX=32
    nCountMiddleY=32
    strToolTipId="InGameMenu_0013"
    bDisplayWhenCountZero=false
}