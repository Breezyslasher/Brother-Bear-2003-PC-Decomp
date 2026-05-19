class HPMessageBox extends UWindowDialogClientWindow;

var string Result;
var UWindowButton button1;
var UWindowButton button2;
var UWindowWrappedTextArea Message;
var bool bClosing;
var bool bClosedFromTick;
var int FrameCount;
var float TimeOutTime;
var float TimeOut;
var Texture FEMessageBoxBg;
var Texture FENormalButtonTexture;
var Texture FEROButtonTexture;

function Setup(string set_message, string set_button1, optional string set_button2, optional float setTimeOut)
{
    Message = UWindowWrappedTextArea(CreateControl(Class'UWindow.UWindowWrappedTextArea', 45.0000000, 45.0000000, 168.0000000, 50.0000000));
    Message.Clear();
    Message.TextColor.R = 0;
    Message.TextColor.G = 0;
    Message.TextColor.B = 0;
    Message.Align = 2;
    Message.AddText(set_message);
    TimeOut = setTimeOut;
    TimeOutTime = 0.0000000;
    FrameCount = 0;
    FEMessageBoxBg = Texture(DynamicLoadObject("Bears_Interface.Dialogs.popupbkgnd", Class'Engine.Texture'));
    FENormalButtonTexture = Texture(DynamicLoadObject("Bears_Interface.Dialogs.yesnobut", Class'Engine.Texture'));
    FEROButtonTexture = Texture(DynamicLoadObject("Bears_Interface.Dialogs.yesnobutRO", Class'Engine.Texture'));
    // End:0x26A
    if(set_button2 != "")
    {
        button1 = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 32.0000000, 114.0000000, 92.0000000, 32.0000000));
        button1.UpTexture = FENormalButtonTexture;
        button1.DownTexture = FEROButtonTexture;
        button1.OverTexture = FEROButtonTexture;
        button1.DownSound = Sound'HPSounds.UI.Menu_generic_button';
        button1.SetText(set_button1);
        button1.bShadowText = true;
        button1.TextColor.R = bool(255);
        button1.TextColor.G = bool(255);
        button1.TextColor.B = bool(255);
        button1.Align = 2;
    }
    button2 = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 134.0000000, 114.0000000, 92.0000000, 32.0000000));
    button2.UpTexture = FENormalButtonTexture;
    button2.DownTexture = FEROButtonTexture;
    button2.OverTexture = FEROButtonTexture;
    button2.DownSound = Sound'HPSounds.UI.Menu_generic_button';
    // End:0x307
    if(set_button2 != "")
    {
        button2.SetText(set_button2);        
    }
    else
    {
        button2.SetText(set_button1);
    }
    button2.bShadowText = true;
    button2.TextColor.R = bool(255);
    button2.TextColor.G = bool(255);
    button2.TextColor.B = bool(255);
    button2.Align = 2;
    WinWidth = 256.0000000;
    WinHeight = 200.0000000;
    WinLeft = (640.0000000 - WinWidth) / byte(2);
    WinTop = (480.0000000 - WinHeight) / byte(2);
    LogInternal((("HPMessageBox Setup message=" $ Message.Text) $ ", timeOut=") $ string(TimeOut));
    return;
}

function ScaleAndDraw(Canvas Canvas, float X, float Y, Texture Tex)
{
    DrawStretchedTexture(Canvas, X, Y, byte(Tex.USize), byte(Tex.VSize), Tex);
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    DrawStretchedTexture(Canvas, 0.0000000, 0.0000000, 256.0000000, 200.0000000, FEMessageBoxBg);
    return;
}

function AfterPaint(Canvas C, float X, float Y)
{
    super(UWindowWindow).AfterPaint(C, X, Y);
    // End:0x5B
    if(TimeOut != byte(0))
    {
        FrameCount++;
        // End:0x5B
        if(FrameCount >= 5)
        {
            TimeOutTime = GetEntryLevel().TimeSeconds + TimeOut;
            TimeOut = 0.0000000;
        }
    }
    // End:0x9B
    if((TimeOutTime != byte(0)) && GetEntryLevel().TimeSeconds > TimeOutTime)
    {
        TimeOutTime = 0.0000000;
        bClosedFromTick = true;
        Close();
    }
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    super.Notify(C, E);
    // End:0x57
    if(bool(E) == 2)
    {
        // End:0x57
        if((C == button1) || C == button2)
        {
            Result = C.Text;
            Close();
        }
    }
    return;
}

function Close(optional bool bByParent)
{
    // End:0x69
    if(!bClosing)
    {
        LogInternal((("HPMessageBox Close" @ Message.Text) $ ", Result=") @ Result);
        bClosing = true;
        super(UWindowClientWindow).Close(bByParent);
        OwnerWindow.WindowDone(self);
    }
    return;
}
