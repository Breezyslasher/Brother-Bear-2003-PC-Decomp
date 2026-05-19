class UWindowVSplitter extends UWindowWindow;

var UWindowWindow TopClientWindow;
var UWindowWindow BottomClientWindow;
var bool bSizing;
var float SplitPos;
var float MinWinHeight;
var float MaxSplitPos;
var float OldWinHeight;
var bool bBottomGrow;
var bool bSizable;

function Created()
{
    super.Created();
    bAlwaysBehind = true;
    SplitPos = WinHeight / byte(2);
    MinWinHeight = 24.0000000;
    OldWinHeight = WinHeight;
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local Texture t;

    t = GetLookAndFeelTexture();
    DrawUpBevel(C, 0.0000000, SplitPos, WinWidth, 7.0000000, t);
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float NewW, NewH;

    // End:0x35
    if((OldWinHeight != WinHeight) && !bBottomGrow)
    {
        SplitPos = (SplitPos + WinHeight) - OldWinHeight;
    }
    SplitPos = FClamp(SplitPos, MinWinHeight, (WinHeight - byte(7)) - MinWinHeight);
    // End:0x7B
    if(MaxSplitPos != byte(0))
    {
        SplitPos = FClamp(SplitPos, 0.0000000, MaxSplitPos);
    }
    NewW = WinWidth;
    NewH = SplitPos;
    // End:0xDC
    if((NewW != TopClientWindow.WinWidth) || NewH != TopClientWindow.WinHeight)
    {
        TopClientWindow.SetSize(NewW, NewH);
    }
    NewH = (WinHeight - SplitPos) - byte(7);
    // End:0x13E
    if((NewW != BottomClientWindow.WinWidth) || NewH != BottomClientWindow.WinHeight)
    {
        BottomClientWindow.SetSize(NewW, NewH);
    }
    BottomClientWindow.WinTop = SplitPos + byte(7);
    BottomClientWindow.WinLeft = 0.0000000;
    OldWinHeight = WinHeight;
    return;
}

function LMouseDown(float X, float Y)
{
    super.LMouseDown(X, Y);
    // End:0x57
    if((bSizable && Y >= SplitPos) && Y <= (SplitPos + byte(7)))
    {
        bSizing = true;
        Root.CaptureMouse();
    }
    return;
}

function MouseMove(float X, float Y)
{
    // End:0x47
    if((bSizable && Y >= SplitPos) && Y <= (SplitPos + byte(7)))
    {
        Cursor = Root.VSplitCursor;        
    }
    else
    {
        Cursor = Root.NormalCursor;
    }
    // End:0x7D
    if(bSizing && bMouseDown)
    {
        SplitPos = Y;        
    }
    else
    {
        bSizing = false;
    }
    return;
}

defaultproperties
{
    bSizable=true
}