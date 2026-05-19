class LocalMessage extends Info
    notplaceable;

var bool bComplexString;
var bool bIsSpecial;
var bool bIsUnique;
var bool bIsConsoleMessage;
var bool bFadeMessage;
var bool bBeep;
var bool bOffsetYPos;
var int Lifetime;
var Class<LocalMessage> ChildMessage;
var bool bFromBottom;
var Color DrawColor;
var float XPos;
var float YPos;
var bool bCenter;

static function RenderComplexMessage(Canvas Canvas, out float XL, out float YL, optional string MessageString, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
    return;
}

static function string GetString(optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
    return "";
    return;
}

static function string AssembleString(HUD myHUD, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional string MessageString)
{
    return "";
    return;
}

static function ClientReceive(PlayerPawn P, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
    // End:0x45
    if(P.myHUD != none)
    {
        P.myHUD.LocalizedMessage(default.Class, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
    }
    // End:0x71
    if(default.bBeep && P.bMessageBeep)
    {
        P.PlayBeepSound();
    }
    // End:0xE8
    if(default.bIsConsoleMessage)
    {
        // End:0xE8
        if((P.Player != none) && P.Player.Console != none)
        {
            P.Player.Console.AddString(GetString(Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject));
        }
    }
    return;
}

static function Color GetColor(optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2)
{
    return default.DrawColor;
    return;
}

static function float GetOffset(int Switch, float YL, float ClipY)
{
    return default.YPos;
    return;
}

static function int GetFontSize(int Switch)
{
    return;
}

defaultproperties
{
    Lifetime=3
    DrawColor=(R=255,G=255,B=255,A=0)
}