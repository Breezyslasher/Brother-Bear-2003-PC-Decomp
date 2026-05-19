class StatusItemTananasCharm extends StatusItem
    notplaceable;

var Texture iconTexture[4];
var int iconWidth[4];
var int iconHeight[4];

event PreBeginPlay()
{
    super.PreBeginPlay();
    iconTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.Charm", Class'Engine.Texture'));
    iconTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.CharmMed", Class'Engine.Texture'));
    iconTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.CharmLrg", Class'Engine.Texture'));
    iconTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.CharmXLg", Class'Engine.Texture'));
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int sizeIndex;
    local Texture textureCharm;

    // End:0x160
    if(HPConsole(sgParent.smParent.playerHero.Player.Console).menuBook.bIsOpen || ((BearHud(sgParent.smParent.playerHero.myHUD).IceRunManager == none) && BearHud(sgParent.smParent.playerHero.myHUD).SalmonRunManager == none) && BearHero(sgParent.smParent.playerHero).CombatDirector == none)
    {
        // End:0x160
        if(nCount > 0)
        {
            sizeIndex = GetTextureSizeIndex(Canvas);
            textureCharm = iconTexture[sizeIndex];
            nActualIconW = iconWidth[sizeIndex];
            nActualIconH = iconHeight[sizeIndex];
            Canvas.SetPos(byte(nCurrX), byte(nCurrY));
            Canvas.DrawIcon(textureCharm, 1.0000000);
        }
    }
    return;
}

defaultproperties
{
    iconWidth(0)=29
    iconWidth(1)=35
    iconWidth(2)=45
    iconWidth(3)=63
    iconHeight(0)=50
    iconHeight(1)=61
    iconHeight(2)=77
    iconHeight(3)=111
    bDisplayWhenCountZero=false
}