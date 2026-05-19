class StatusItemCrowTotemPower extends StatusItem
    notplaceable;

var Texture borderTexture[4];
var Texture fillTexture[4];
var int iconWidth[4];
var int iconHeight[4];
var float fAmountTotemPower;
var float fFullTotemPower;
var float fAddTotemPower;
var bool bTotemEffectsActive;

event PreBeginPlay()
{
    super.PreBeginPlay();
    borderTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.CrowBorder", Class'Engine.Texture'));
    borderTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.CrowBorderMed", Class'Engine.Texture'));
    borderTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.CrowBorderLrg", Class'Engine.Texture'));
    borderTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.CrowBorderXLg", Class'Engine.Texture'));
    fillTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.CrowFill", Class'Engine.Texture'));
    fillTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.CrowFillMed", Class'Engine.Texture'));
    fillTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.CrowFillLrg", Class'Engine.Texture'));
    fillTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.CrowFillXLg", Class'Engine.Texture'));
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int Ox, Oy;
    local float fFullRatio, fSegmentHeight, fSegmentStartAt;
    local int fFullBarHeight;
    local Texture textureBorder, textureFill;
    local int textureHeight, textureWidth, sizeIndex;

    // End:0x2B4
    if(HPConsole(sgParent.smParent.playerHero.Player.Console).menuBook.bIsOpen || ((BearHud(sgParent.smParent.playerHero.myHUD).IceRunManager == none) && BearHud(sgParent.smParent.playerHero.myHUD).SalmonRunManager == none) && BearHero(sgParent.smParent.playerHero).CombatDirector == none)
    {
        fScaleFactor = Canvas.GetHudScaleFactor();
        sizeIndex = GetTextureSizeIndex(Canvas);
        textureBorder = borderTexture[sizeIndex];
        textureFill = fillTexture[sizeIndex];
        textureWidth = iconWidth[sizeIndex];
        textureHeight = iconHeight[sizeIndex];
        nActualIconW = textureWidth;
        nActualIconH = textureHeight;
        Ox = nCurrX;
        Oy = nCurrY;
        Canvas.SetPos(byte(Ox), byte(Oy));
        Canvas.DrawIcon(textureBorder, 1.0000000);
        fAmountTotemPower = fAddTotemPower * byte(nCount);
        // End:0x1D4
        if(fAmountTotemPower > fFullTotemPower)
        {
            fAmountTotemPower = fFullTotemPower;
        }
        // End:0x1F7
        if(fAmountTotemPower == fFullTotemPower)
        {
            // End:0x1F4
            if(!bTotemEffectsActive)
            {
                ActivateTotemEffects();
            }            
        }
        else
        {
            // End:0x217
            if((fAmountTotemPower < fFullTotemPower) && bTotemEffectsActive)
            {
                DeactivateTotemEffects();
            }
        }
        fFullRatio = fAmountTotemPower / fFullTotemPower;
        fSegmentHeight = fFullRatio * byte(textureHeight);
        fSegmentStartAt = byte(textureHeight) - fSegmentHeight;
        Canvas.SetPos(byte(Ox), byte(Oy) + fSegmentStartAt);
        Canvas.__NFUN_466__(textureFill, byte(textureFill.USize), fSegmentHeight, 0.0000000, fSegmentStartAt, byte(textureFill.USize), fSegmentHeight);
    }
    return;
}

function ActivateTotemEffects()
{
    local Pawn p;

    bTotemEffectsActive = true;
    p = Level.SpecialPawnList;
    J0x1C:

    // End:0x66 [Loop If]
    if(p != none)
    {
        // End:0x4F
        if(p.__NFUN_303__('TotemCrow'))
        {
            Totem(p).ActivateTotemEffect();
        }
        p = p.nextSpecialPawn;
        // [Loop Continue]
        goto J0x1C;
    }
    return;
}

function DeactivateTotemEffects()
{
    local Pawn p;

    bTotemEffectsActive = false;
    p = Level.SpecialPawnList;
    J0x1C:

    // End:0x66 [Loop If]
    if(p != none)
    {
        // End:0x4F
        if(p.__NFUN_303__('TotemCrow'))
        {
            Totem(p).DeactivateTotemEffect();
        }
        p = p.nextSpecialPawn;
        // [Loop Continue]
        goto J0x1C;
    }
    return;
}

defaultproperties
{
    iconWidth(0)=36
    iconWidth(1)=55
    iconWidth(2)=72
    iconWidth(3)=94
    iconHeight(0)=41
    iconHeight(1)=63
    iconHeight(2)=82
    iconHeight(3)=106
    fFullTotemPower=100.0000000
    fAddTotemPower=10.0000000
    strHudIcon="None"
    strToolTipId="InGameMenu_0013"
}