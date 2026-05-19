class StatusItemSpeedBoost extends StatusItem
    notplaceable;

const fSPEEDBOOST_INCREMENT = 10;

var Texture iconTexture[3];
var int iconWidth[3];
var int iconHeight[3];

event PreBeginPlay()
{
    super.PreBeginPlay();
    iconTexture[0] = Texture(DynamicLoadObject("Bears_Interface.HUD.SpeedBoost", Class'Engine.Texture'));
    iconTexture[1] = Texture(DynamicLoadObject("Bears_Interface.HUD.SpeedBoostMed", Class'Engine.Texture'));
    iconTexture[2] = Texture(DynamicLoadObject("Bears_Interface.HUD.SpeedBoostLrg", Class'Engine.Texture'));
    return;
}

function DrawItem(Canvas Canvas, int nCurrX, int nCurrY, float fScaleFactor)
{
    local int I, Y, sizeIndex;
    local Texture textureIcon;

    sizeIndex = GetTextureSizeIndex(Canvas);
    // End:0x25
    if(sizeIndex > 2)
    {
        sizeIndex = 2;
    }
    textureIcon = iconTexture[sizeIndex];
    nActualIconW = iconWidth[sizeIndex];
    nActualIconH = iconHeight[sizeIndex];
    Y = nCurrY;
    I = 0;
    J0x6A:

    // End:0xC7 [Loop If]
    if(I < nCount)
    {
        Canvas.SetPos(byte(nCurrX), byte(Y));
        Canvas.DrawIcon(textureIcon, 1.0000000);
        Y += (nActualIconH + 8);
        I++;
        // [Loop Continue]
        goto J0x6A;
    }
    return;
}

defaultproperties
{
    iconWidth(0)=72
    iconWidth(1)=98
    iconWidth(2)=115
    iconHeight(0)=57
    iconHeight(1)=75
    iconHeight(2)=93
    bDisplayCount=true
    strToolTipId="InGameMenu_0013"
    bDisplayWhenCountZero=false
}