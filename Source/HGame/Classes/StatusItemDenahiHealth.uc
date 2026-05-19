class StatusItemDenahiHealth extends StatusItem
    notplaceable;

const strDENAHIHEALTH_EMPTY = "Bears_Interface.HUD.SpearBorder";
const strDENAHIHEALTH_FULL = "Bears_Interface.HUD.SpearFill";
const fDENAHIHEALTH_EMPTY_W = 356.0;
const fDENAHIHEALTH_EMPTY_H = 62.0;
const fDENAHIHEALTH_X = 80;
const fDENAHIHEALTH_Y = 58;
const fFULL_BAR_W = 222.0;

var Texture textureDenahiHealthEmpty;
var Texture textureDenahiHealthFull;
var float fFULL_OFFSET_X;
var float fFULL_OFFSET_Y;
var float fAmountHealth;
var float fFullHealth;

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int Ox, Oy;
    local float fFullRatio, fSegmentWidth;

    // End:0x16D
    if(BearHero(sgParent.smParent.playerHero).CombatDirector != none)
    {
        // End:0x3C
        if(textureDenahiHealthEmpty == none)
        {
            LoadHealthBarGraphics();
        }
        fScaleFactor = Canvas.GetHudScaleFactor();
        Ox = nCurrX;
        Oy = nCurrY;
        Canvas.SetPos(byte(Ox), byte(Oy));
        Canvas.DrawIcon(textureDenahiHealthEmpty, fScaleFactor);
        fAmountHealth = byte(nCount);
        // End:0xC1
        if(fAmountHealth > fFullHealth)
        {
            fAmountHealth = fFullHealth;
        }
        fFullRatio = fAmountHealth / fFullHealth;
        fSegmentWidth = fFullRatio * 222.0000000;
        Canvas.SetPos(byte(Ox) + (fFULL_OFFSET_X * fScaleFactor), byte(Oy) + (fFULL_OFFSET_Y * fScaleFactor));
        Canvas.__NFUN_466__(textureDenahiHealthFull, fSegmentWidth * fScaleFactor, byte(textureDenahiHealthFull.VSize) * fScaleFactor, 0.0000000, 0.0000000, fSegmentWidth, byte(textureDenahiHealthFull.VSize));
    }
    return;
}

function LoadHealthBarGraphics()
{
    fFULL_OFFSET_X = 0.1000000;
    fFULL_OFFSET_Y = 0.1000000;
    fAmountHealth = 100.0000000;
    fFullHealth = 100.0000000;
    textureDenahiHealthEmpty = Texture(DynamicLoadObject("Bears_Interface.HUD.SpearBorder", Class'Engine.Texture'));
    textureDenahiHealthFull = Texture(DynamicLoadObject("Bears_Interface.HUD.SpearFill", Class'Engine.Texture'));
    return;
}

defaultproperties
{
    strHudIcon="Bears_Interface.HUD.SpearBorder"
    nCount=100
    nActualIconW=222
    nActualIconH=39
    strToolTipId="InGameMenu_0013"
    bDisplayWhenCountZero=false
}