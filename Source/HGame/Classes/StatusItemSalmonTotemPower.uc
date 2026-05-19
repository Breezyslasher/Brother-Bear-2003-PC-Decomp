class StatusItemSalmonTotemPower extends StatusItem
    notplaceable;

var Texture iconTexture[4];
var int iconWidth[4];
var int iconHeight[4];

event PreBeginPlay()
{
    super.PreBeginPlay();
    iconTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.SalmonBorder", Class'Engine.Texture'));
    iconTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.SalmonBorderMed", Class'Engine.Texture'));
    iconTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.SalmonBorderLrg", Class'Engine.Texture'));
    iconTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.SalmonBorderXLg", Class'Engine.Texture'));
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
    iconWidth(0)=26
    iconWidth(1)=39
    iconWidth(2)=50
    iconWidth(3)=63
    iconHeight(0)=46
    iconHeight(1)=67
    iconHeight(2)=87
    iconHeight(3)=113
    strToolTipId="InGameMenu_0013"
    bDisplayWhenCountZero=false
}