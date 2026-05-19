class StatusItemSalmonPoints extends StatusItem
    notplaceable;

var Texture iconTexture[2];
var int iconWidth[2];
var int iconHeight[2];

event PreBeginPlay()
{
    super.PreBeginPlay();
    iconTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.SalmonRunCounter", Class'Engine.Texture'));
    iconTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.SalmonRunCounterMed", Class'Engine.Texture'));
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int nIconX, nIconY;
    local Color colorSave;
    local Font fontSave;
    local int distanceBetween, iStartX, iStartY, scoreX, scoreY;

    local Texture scoreBG;
    local int kenaiSalmon, otherBearSalmon;

    // End:0x2D
    if(Kenai(sgParent.smParent.playerHero).SalmonRunManager == none)
    {
        return;
    }
    colorSave = Canvas.DrawColor;
    fontSave = Canvas.Font;
    nIconX = nCurrX;
    nIconY = nCurrY;
    // End:0xD9
    if(Canvas.SizeX <= 640)
    {
        scoreBG = iconTexture[0];
        nActualIconW = iconWidth[0];
        nActualIconH = iconHeight[0];
        scoreX = 45;
        scoreY = 10;
        distanceBetween = 69;
        Canvas.Font = Font'UWindow.MenuFontSmallBold640';        
    }
    else
    {
        scoreBG = iconTexture[1];
        nActualIconW = iconWidth[1];
        nActualIconH = iconHeight[1];
        scoreX = 55;
        scoreY = 14;
        distanceBetween = 85;
        Canvas.Font = Font'UWindow.MenuFontSmallBold800';
    }
    Canvas.SetPos(byte(nIconX), byte(nIconY));
    Canvas.DrawIcon(scoreBG, 1.0000000);
    kenaiSalmon = nCount;
    otherBearSalmon = Kenai(sgParent.smParent.playerHero).SalmonRunManager.otherBearScore;
    Canvas.DrawColor.R = 0;
    Canvas.DrawColor.G = 0;
    Canvas.DrawColor.B = 0;
    iStartX = nIconX + scoreX;
    iStartY = nIconY + scoreY;
    Canvas.SetPos(byte(iStartX), byte(iStartY));
    Canvas.__NFUN_465__(string(kenaiSalmon), false);
    iStartX += distanceBetween;
    Canvas.SetPos(byte(iStartX), byte(iStartY));
    Canvas.__NFUN_465__(string(otherBearSalmon), false);
    Canvas.DrawColor = colorSave;
    Canvas.Font = fontSave;
    return;
}

defaultproperties
{
    iconWidth(0)=171
    iconWidth(1)=210
    iconHeight(0)=35
    iconHeight(1)=43
    strToolTipId="InGameMenu_0013"
}