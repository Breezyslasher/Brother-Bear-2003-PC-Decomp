class HUD extends Actor
    abstract
    native
    config(User)
    notplaceable;

struct HUDLocalizedMessage
{
    var Class<LocalMessage> Message;
    var int Switch;
    var PlayerReplicationInfo RelatedPRI;
    var Object OptionalObject;
    var float EndOfLife;
    var float Lifetime;
    var bool bDrawing;
    var int NumLines;
    var string StringMessage;
    var Color DrawColor;
    var Font StringFont;
    var float XL;
    var float YL;
    var float YPos;
};

var globalconfig int HudMode;
var globalconfig int Crosshair;
var() Class<Menu> MainMenuType;
var() string HUDConfigWindowType;
var Color WhiteColor;
var Menu MainMenu;
var Mutator HUDMutator;
var PlayerPawn PlayerOwner;

function ClearMessage(out HUDLocalizedMessage M)
{
    M.Message = none;
    M.Switch = 0;
    M.RelatedPRI = none;
    M.OptionalObject = none;
    M.EndOfLife = 0.0000000;
    M.StringMessage = "";
    M.DrawColor = WhiteColor;
    M.XL = 0.0000000;
    M.bDrawing = false;
    return;
}

function CopyMessage(out HUDLocalizedMessage M1, HUDLocalizedMessage M2)
{
    M1.Message = M2.Message;
    M1.Switch = M2.Switch;
    M1.RelatedPRI = M2.RelatedPRI;
    M1.OptionalObject = M2.OptionalObject;
    M1.EndOfLife = M2.EndOfLife;
    M1.StringMessage = M2.StringMessage;
    M1.DrawColor = M2.DrawColor;
    M1.XL = M2.XL;
    M1.YL = M2.YL;
    M1.YPos = M2.YPos;
    M1.bDrawing = M2.bDrawing;
    M1.Lifetime = M2.Lifetime;
    M1.NumLines = M2.NumLines;
    return;
}

simulated event PreRender(Canvas Canvas)
{
    return;
}

simulated event PostRender(Canvas Canvas)
{
    return;
}

simulated function InputNumber(byte F)
{
    return;
}

simulated function ChangeHud(int D)
{
    return;
}

simulated function ChangeCrosshair(int D)
{
    return;
}

simulated function DrawCrossHair(Canvas Canvas, int StartX, int StartY)
{
    return;
}

simulated function Message(PlayerReplicationInfo PRI, coerce string Msg, name N)
{
    return;
}

simulated function LocalizedMessage(Class<LocalMessage> Message, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject, optional string CriticalString)
{
    return;
}

simulated function PlayReceivedMessage(string S, string PName, ZoneInfo PZone)
{
    PlayerPawn(Owner).ClientMessage(S);
    // End:0x44
    if(PlayerPawn(Owner).bMessageBeep)
    {
        PlayerPawn(Owner).PlayBeepSound();
    }
    return;
}

simulated function bool DisplayMessages(Canvas Canvas)
{
    return false;
    return;
}

function bool ProcessKeyEvent(int Key, int Action, float Delta)
{
    return false;
    return;
}

function StartCutScene()
{
    return;
}

function EndCutScene()
{
    return;
}

function SetSubtitleText(string Text, float duration)
{
    return;
}

function ClearSubtitleText()
{
    return;
}

defaultproperties
{
    HUDConfigWindowType="UMenu.UMenuHUDConfigCW"
    WhiteColor=(R=255,G=128,B=0,A=0)
    bHidden=true
    RemoteRole=2
}