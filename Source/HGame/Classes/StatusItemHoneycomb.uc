class StatusItemHoneycomb extends StatusItem
    notplaceable;

var Texture iconTexture[4];
var int iconWidth[4];
var int iconHeight[4];

event PreBeginPlay()
{
    super.PreBeginPlay();
    iconTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.Honeycomb", Class'Engine.Texture'));
    iconTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.HoneycombMed", Class'Engine.Texture'));
    iconTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.HoneycombLrg", Class'Engine.Texture'));
    iconTexture[3] = iconTexture[2];
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int sizeIndex;
    local Texture textureIcon;

    // End:0x1A6
    if(HPConsole(sgParent.smParent.playerHero.Player.Console).menuBook.bIsOpen || ((BearHud(sgParent.smParent.playerHero.myHUD).IceRunManager == none) && BearHud(sgParent.smParent.playerHero.myHUD).SalmonRunManager == none) && BearHero(sgParent.smParent.playerHero).CombatDirector == none)
    {
        sizeIndex = GetTextureSizeIndex(Canvas);
        textureIcon = iconTexture[sizeIndex];
        nActualIconW = iconWidth[sizeIndex];
        nActualIconH = iconHeight[sizeIndex];
        nCountMiddleX = (iconWidth[sizeIndex] * 3) / 8;
        nCountMiddleY = iconHeight[sizeIndex] / 2;
        Canvas.SetPos(byte(nCurrX), byte(nCurrY));
        Canvas.DrawIcon(textureIcon, 1.0000000);
        // End:0x1A6
        if(bDisplayCount)
        {
            DrawCount(Canvas, nCurrX, nCurrY, 1.0000000);
        }
    }
    return;
}

defaultproperties
{
    iconWidth(0)=46
    iconWidth(1)=58
    iconWidth(2)=75
    iconWidth(3)=75
    iconHeight(0)=50
    iconHeight(1)=63
    iconHeight(2)=80
    iconHeight(3)=80
    bDisplayCount=true
    CountColor=2
}