class StatusItemBearTotemPower extends StatusItem
    notplaceable;

var Texture iconTexture[4];
var int iconWidth[4];
var int iconHeight[4];

event PreBeginPlay()
{
    super.PreBeginPlay();
    iconTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.BearBorder", Class'Engine.Texture'));
    iconTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.BearBorderMed", Class'Engine.Texture'));
    iconTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.BearBorderLrg", Class'Engine.Texture'));
    iconTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.BearBorderXLg", Class'Engine.Texture'));
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int sizeIndex;
    local Texture textureTotem;

    // End:0xF4
    if(HPConsole(sgParent.smParent.playerHero.Player.Console).menuBook.bIsOpen || BearHero(sgParent.smParent.playerHero).CombatDirector != none)
    {
        // End:0xF4
        if(nCount > 0)
        {
            sizeIndex = GetTextureSizeIndex(Canvas);
            textureTotem = iconTexture[sizeIndex];
            nActualIconW = iconWidth[sizeIndex];
            nActualIconH = iconHeight[sizeIndex];
            Canvas.SetPos(byte(nCurrX), byte(nCurrY));
            Canvas.DrawIcon(textureTotem, 1.0000000);
        }
    }
    return;
}

defaultproperties
{
    iconWidth(0)=19
    iconWidth(1)=30
    iconWidth(2)=37
    iconWidth(3)=47
    iconHeight(0)=43
    iconHeight(1)=64
    iconHeight(2)=83
    iconHeight(3)=106
    strToolTipId="InGameMenu_0013"
    bDisplayWhenCountZero=false
}