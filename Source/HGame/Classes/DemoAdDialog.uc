class DemoAdDialog extends UWindowDialogClientWindow;

struct Background
{
    var Texture p1;
    var Texture p2;
    var Texture p3;
    var Texture p4;
    var Texture p5;
    var Texture p6;
    var float durration;
};

var Background DemoAd1Background;
var Background curBackground;
var bool bClosing;
var bool bClosedFromTick;
var bool bShift;
var int FrameCount;
var float TimeOutTime;
var float TimeOut;
var float AcceptKeyInputTime;
var float TimeTillAcceptInput;

function Setup(float setTimeOut)
{
    TimeOut = setTimeOut;
    TimeOutTime = 0.0000000;
    FrameCount = 0;
    curBackground = DemoAd1Background;
    curBackground.p1 = Texture(DynamicLoadObject("HPDemoAd.FEDemoAdBack1Texture1", Class'Engine.Texture'));
    curBackground.p2 = Texture(DynamicLoadObject("HPDemoAd.FEDemoAdBack1Texture2", Class'Engine.Texture'));
    curBackground.p3 = Texture(DynamicLoadObject("HPDemoAd.FEDemoAdBack1Texture3", Class'Engine.Texture'));
    curBackground.p4 = Texture(DynamicLoadObject("HPDemoAd.FEDemoAdBack1Texture4", Class'Engine.Texture'));
    curBackground.p5 = Texture(DynamicLoadObject("HPDemoAd.FEDemoAdBack1Texture5", Class'Engine.Texture'));
    curBackground.p6 = Texture(DynamicLoadObject("HPDemoAd.FEDemoAdBack1Texture6", Class'Engine.Texture'));
    return;
}

function ScaleAndDraw(Canvas Canvas, float X, float Y, Texture Tex)
{
    local float FX, fy;

    FX = byte(Canvas.SizeX) / 640.0000000;
    fy = byte(Canvas.SizeY) / 480.0000000;
    FX = 1.0000000;
    fy = 1.0000000;
    DrawStretchedTexture(Canvas, X * FX, Y * fy, byte(Tex.USize) * FX, byte(Tex.VSize) * fy, Tex);
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    ScaleAndDraw(Canvas, 0.0000000, 0.0000000, curBackground.p1);
    ScaleAndDraw(Canvas, 256.0000000, 0.0000000, curBackground.p2);
    ScaleAndDraw(Canvas, 512.0000000, 0.0000000, curBackground.p3);
    ScaleAndDraw(Canvas, 0.0000000, 256.0000000, curBackground.p4);
    ScaleAndDraw(Canvas, 256.0000000, 256.0000000, curBackground.p5);
    ScaleAndDraw(Canvas, 512.0000000, 256.0000000, curBackground.p6);
    return;
}

function AfterPaint(Canvas C, float X, float Y)
{
    super(UWindowWindow).AfterPaint(C, X, Y);
    // End:0x77
    if(TimeOut != byte(0))
    {
        FrameCount++;
        // End:0x77
        if(FrameCount >= 5)
        {
            AcceptKeyInputTime = GetEntryLevel().TimeSeconds + TimeTillAcceptInput;
            TimeOutTime = GetEntryLevel().TimeSeconds + TimeOut;
            TimeOut = 0.0000000;
        }
    }
    // End:0xB7
    if((TimeOutTime != byte(0)) && GetEntryLevel().TimeSeconds > TimeOutTime)
    {
        TimeOutTime = 0.0000000;
        bClosedFromTick = true;
        Close();
    }
    return;
}

function EscClose()
{
    return;
}

function bool KeyEvent(byte Key, byte Action, float Delta)
{
    // End:0x67
    if((GetEntryLevel().TimeSeconds > AcceptKeyInputTime) || bShift)
    {
        // End:0x64
        if((bool(Action) == 3) && ((bool(Key) == 32) || bool(Key) == 12) || bool(Key) == 27)
        {
            Close();
        }        
    }
    else
    {
        // End:0x8D
        if((bool(Action) == 1) && bool(Key) == 16)
        {
            bShift = true;            
        }
        else
        {
            // End:0xB1
            if((bool(Action) == 4) && bool(Key) == 16)
            {
                bShift = false;
            }
        }
    }
    return false;
    return;
}

function Close(optional bool bByParent)
{
    // End:0x2F
    if(!bClosing)
    {
        bClosing = true;
        super(UWindowClientWindow).Close(bByParent);
        OwnerWindow.WindowDone(self);
    }
    return;
}
