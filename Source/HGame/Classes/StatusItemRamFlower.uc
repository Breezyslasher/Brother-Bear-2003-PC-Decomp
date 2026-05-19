class StatusItemRamFlower extends StatusItem
    notplaceable;

var Texture iconTexture[4];
var int iconWidth[4];
var int iconHeight[4];

event PreBeginPlay()
{
    super.PreBeginPlay();
    iconTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.RamFlower", Class'Engine.Texture'));
    iconTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.RamFlowerMed", Class'Engine.Texture'));
    iconTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.RamFlowerLrg", Class'Engine.Texture'));
    iconTexture[3] = Texture(DynamicLoadObject("Bears_Interface.HUD.RamFlowerXlg", Class'Engine.Texture'));
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int I;
    local float X;
    local int sizeIndex;
    local Texture textureIcon;

    // End:0x1AE
    if(HPConsole(sgParent.smParent.playerHero.Player.Console).menuBook.bIsOpen || ((BearHud(sgParent.smParent.playerHero.myHUD).IceRunManager == none) && BearHud(sgParent.smParent.playerHero.myHUD).SalmonRunManager == none) && BearHero(sgParent.smParent.playerHero).CombatDirector == none)
    {
        sizeIndex = GetTextureSizeIndex(Canvas);
        textureIcon = iconTexture[sizeIndex];
        nActualIconW = iconWidth[sizeIndex];
        nActualIconH = iconHeight[sizeIndex];
        X = byte((nCurrX + iconWidth[sizeIndex]) + 4);
        I = 0;
        J0x145:

        // End:0x1AE [Loop If]
        if(I < nCount)
        {
            Canvas.SetPos(X, byte(nCurrY));
            Canvas.DrawIcon(textureIcon, 1.0000000);
            X -= byte(iconWidth[sizeIndex]);
            X -= byte(4);
            I++;
            // [Loop Continue]
            goto J0x145;
        }
    }
    return;
}

defaultproperties
{
    iconWidth(0)=24
    iconWidth(1)=29
    iconWidth(2)=38
    iconWidth(3)=47
    iconHeight(0)=58
    iconHeight(1)=71
    iconHeight(2)=92
    iconHeight(3)=115
    bDisplayWhenCountZero=false
}