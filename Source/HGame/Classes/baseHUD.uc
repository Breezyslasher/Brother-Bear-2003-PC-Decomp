class baseHUD extends HUD
    config(User);

enum _HUDGameType
{
    HUDG_QUIDDITCH,                 // 0
    HUDG_FLYINGKEYS                 // 1
};

struct IconMessage
{
    var bool valid;
    var Texture Icon;
    var string Message;
    var float duration;
};

var bool bCutSceneMode;
var bool bCutPopupMode;
var bool bDrawDialogText;
var baseHUD._HUDGameType HUDGameType;
var IconMessage curIconMessage;
var basePopup curPopup;
var string DebugString;
var int DebugValA;
var int DebugValX;
var int DebugValY;
var int DebugValZ;
var string DebugString2;
var int DebugValA2;
var int DebugValX2;
var int DebugValY2;
var int DebugValZ2;
var bool bScoreCountup;
var float fScoreCountTime;
var float fMaxScoreCountTime;
var bool bPlayQHUDGame;

event Tick(float fDeltaTime)
{
    super(Actor).Tick(fDeltaTime);
    // End:0x48
    if(curIconMessage.valid)
    {
        curIconMessage.duration -= fDeltaTime;
        // End:0x48
        if(curIconMessage.duration < byte(0))
        {
            curIconMessage.valid = false;
        }
    }
    return;
}

function SetScoreCountTime(float t)
{
    fScoreCountTime = t;
    fMaxScoreCountTime = t;
    return;
}

function PlayHUDGame(bool bEnable)
{
    bPlayQHUDGame = bEnable;
    return;
}

function SetHUDGameType(baseHUD._HUDGameType GameType)
{
    HUDGameType = GameType;
    return;
}

function DrawDebug(Canvas Canvas)
{
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 240));
    Canvas.__NFUN_465__("Text " $ DebugString, false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 224));
    Canvas.__NFUN_465__("ValA " $ string(DebugValA), false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 208));
    Canvas.__NFUN_465__("ValX " $ string(DebugValX), false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 192));
    Canvas.__NFUN_465__("ValY " $ string(DebugValY), false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 176));
    Canvas.__NFUN_465__("ValZ " $ string(DebugValZ), false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 144));
    Canvas.__NFUN_465__("Text " $ DebugString2, false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 128));
    Canvas.__NFUN_465__("ValA " $ string(DebugValA2), false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 112));
    Canvas.__NFUN_465__("ValX " $ string(DebugValX2), false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 96));
    Canvas.__NFUN_465__("ValY " $ string(DebugValY2), false);
    Canvas.SetPos(8.0000000, byte(Canvas.SizeY - 80));
    Canvas.__NFUN_465__("ValZ " $ string(DebugValZ2), false);
    return;
}

function ShowPopup(Class<basePopup> Popup)
{
    curPopup = __NFUN_278__(Popup);
    return;
}

function DestroyPopup()
{
    // End:0x1E
    if(curPopup != none)
    {
        curPopup.Destroy();
        curPopup = none;
    }
    return;
}

function DrawPopup(Canvas Canvas)
{
    // End:0x0D
    if(curPopup == none)
    {
        return;
    }
    curPopup.Draw(Canvas);
    // End:0x3A
    if(curPopup.bDeleteMe)
    {
        curPopup = none;
    }
    return;
}

function ReceiveIconMessage(Texture Icon, string Message, float duration)
{
    curIconMessage.Icon = Icon;
    curIconMessage.Message = Message;
    curIconMessage.duration = duration;
    curIconMessage.valid = true;
    return;
}

simulated function HUDSetup(Canvas Canvas)
{
    Canvas.Reset();
    Canvas.SpaceX = 0.0000000;
    Canvas.bNoSmooth = true;
    Canvas.DrawColor.R = bool(255);
    Canvas.DrawColor.G = bool(255);
    Canvas.DrawColor.B = bool(255);
    Canvas.Font = baseConsole(PlayerPawn(Owner).Player.Console).LocalMedFont;
    return;
}

exec function ToggleDialog()
{
    bDrawDialogText = !bDrawDialogText;
    return;
}

defaultproperties
{
    bDrawDialogText=true
}