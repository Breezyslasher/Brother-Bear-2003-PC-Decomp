class StatusItemWolfTotemPower extends StatusItem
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
    borderTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.WolfBorder", Class'Engine.Texture'));
    borderTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.WolfBorderMed", Class'Engine.Texture'));
    borderTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.WolfBorderLrg", Class'Engine.Texture'));
    borderTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.WolfBorderXLg", Class'Engine.Texture'));
    fillTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.WolfFill", Class'Engine.Texture'));
    fillTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.WolfFillMed", Class'Engine.Texture'));
    fillTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.WolfFillLrg", Class'Engine.Texture'));
    fillTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.WolfFillXLg", Class'Engine.Texture'));
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int Ox, Oy;
    local float fFullRatio, fSegmentHeight, fSegmentStartAt;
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

    LogInternal(string(self) $ " ActivateTotemEffects!");
    bTotemEffectsActive = true;
    p = Level.SpecialPawnList;
    J0x3A:

    // End:0x84 [Loop If]
    if(p != none)
    {
        // End:0x6D
        if(p.__NFUN_303__('TotemWolf'))
        {
            Totem(p).ActivateTotemEffect();
        }
        p = p.nextSpecialPawn;
        // [Loop Continue]
        goto J0x3A;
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
        if(p.__NFUN_303__('TotemWolf'))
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
    iconWidth(0)=20
    iconWidth(1)=31
    iconWidth(2)=41
    iconWidth(3)=52
    iconHeight(0)=45
    iconHeight(1)=68
    iconHeight(2)=88
    iconHeight(3)=114
    fFullTotemPower=100.0000000
    fAddTotemPower=10.0000000
    strHudIcon="None"
    strToolTipId="InGameMenu_0013"
}