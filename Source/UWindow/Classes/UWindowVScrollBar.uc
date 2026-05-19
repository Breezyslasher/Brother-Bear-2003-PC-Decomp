class UWindowVScrollBar extends UWindowWindow;

var UWindowSBUpButton UpButton;
var UWindowSBDownButton DownButton;
var bool bDisabled;
var float MinPos;
var float MaxPos;
var float MaxVisible;
var float Pos;
var float ThumbStart;
var float ThumbHeight;
var float NextClickTime;
var float DragY;
var bool bDragging;
var float ScrollAmount;

function Show(float p)
{
    // End:0x0E
    if(p < byte(0))
    {
        return;
    }
    // End:0x26
    if(p > (MaxPos + MaxVisible))
    {
        return;
    }
    J0x26:

    // End:0x4B [Loop If]
    if(p < Pos)
    {
        // End:0x48
        if(!Scroll(-1.0000000))
        {
            // [Explicit Break]
            goto J0x4B;
        }
        // [Loop Continue]
        goto J0x26;
    }
    J0x4B:

    // End:0x7B [Loop If]
    if((p - Pos) > (MaxVisible - byte(1)))
    {
        // End:0x78
        if(!Scroll(1.0000000))
        {
            // [Explicit Break]
            goto J0x7B;
        }
        // [Loop Continue]
        goto J0x4B;
    }
    J0x7B:

    return;
}

function bool Scroll(float Delta)
{
    local float OldPos;

    OldPos = Pos;
    Pos = Pos + Delta;
    CheckRange();
    return Pos == (OldPos + Delta);
    return;
}

function SetRange(float NewMinPos, float NewMaxPos, float NewMaxVisible, optional float NewScrollAmount)
{
    // End:0x17
    if(NewScrollAmount == byte(0))
    {
        NewScrollAmount = 1.0000000;
    }
    ScrollAmount = NewScrollAmount;
    MaxPos = NewMaxPos - NewMaxVisible;
    MaxVisible = NewMaxVisible;
    CheckRange();
    return;
}

function CheckRange()
{
    // End:0x1D
    if(Pos < MinPos)
    {
        Pos = MinPos;        
    }
    else
    {
        // End:0x37
        if(Pos > MaxPos)
        {
            Pos = MaxPos;
        }
    }
    bDisabled = MaxPos <= MinPos;
    DownButton.bDisabled = bDisabled;
    UpButton.bDisabled = bDisabled;
    // End:0x8D
    if(bDisabled)
    {
        Pos = 0.0000000;        
    }
    else
    {
        ThumbStart = ((Pos - MinPos) * (WinHeight - (byte(2) * LookAndFeel.Size_ScrollbarButtonHeight))) / ((MaxPos + MaxVisible) - MinPos);
        ThumbHeight = (MaxVisible * (WinHeight - (byte(2) * LookAndFeel.Size_ScrollbarButtonHeight))) / ((MaxPos + MaxVisible) - MinPos);
        // End:0x138
        if(ThumbHeight < LookAndFeel.Size_MinScrollbarHeight)
        {
            ThumbHeight = LookAndFeel.Size_MinScrollbarHeight;
        }
        // End:0x18A
        if((ThumbHeight + ThumbStart) > (WinHeight - (byte(2) * LookAndFeel.Size_ScrollbarButtonHeight)))
        {
            ThumbStart = (WinHeight - (byte(2) * LookAndFeel.Size_ScrollbarButtonHeight)) - ThumbHeight;
        }
        ThumbStart = ThumbStart + LookAndFeel.Size_ScrollbarButtonHeight;
    }
    return;
}

function Created()
{
    super.Created();
    UpButton = UWindowSBUpButton(CreateWindow(Class'UWindow.UWindowSBUpButton', 0.0000000, 0.0000000, 12.0000000, 10.0000000));
    DownButton = UWindowSBDownButton(CreateWindow(Class'UWindow.UWindowSBDownButton', 0.0000000, WinHeight - byte(10), 12.0000000, 10.0000000));
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    UpButton.WinTop = 0.0000000;
    UpButton.WinLeft = 0.0000000;
    UpButton.WinWidth = LookAndFeel.Size_ScrollbarWidth;
    UpButton.WinHeight = LookAndFeel.Size_ScrollbarButtonHeight;
    DownButton.WinTop = WinHeight - LookAndFeel.Size_ScrollbarButtonHeight;
    DownButton.WinLeft = 0.0000000;
    DownButton.WinWidth = LookAndFeel.Size_ScrollbarWidth;
    DownButton.WinHeight = LookAndFeel.Size_ScrollbarButtonHeight;
    CheckRange();
    return;
}

function Paint(Canvas C, float X, float Y)
{
    LookAndFeel.SB_VDraw(self, C);
    return;
}

function LMouseDown(float X, float Y)
{
    super.LMouseDown(X, Y);
    // End:0x1B
    if(bDisabled)
    {
        return;
    }
    // End:0x59
    if(Y < ThumbStart)
    {
        Scroll(-MaxVisible - byte(1));
        NextClickTime = GetLevel().TimeSeconds + 0.5000000;
        return;
    }
    // End:0x9C
    if(Y > (ThumbStart + ThumbHeight))
    {
        Scroll(MaxVisible - byte(1));
        NextClickTime = GetLevel().TimeSeconds + 0.5000000;
        return;
    }
    // End:0xEE
    if((Y >= ThumbStart) && Y <= (ThumbStart + ThumbHeight))
    {
        DragY = Y - ThumbStart;
        bDragging = true;
        Root.CaptureMouse();
        return;
    }
    return;
}

function Tick(float Delta)
{
    local bool bUp, bDown;
    local float X, Y;

    // End:0x0B
    if(bDragging)
    {
        return;
    }
    bUp = false;
    bDown = false;
    // End:0x61
    if(bMouseDown)
    {
        GetMouseXY(X, Y);
        bUp = Y < ThumbStart;
        bDown = Y > (ThumbStart + ThumbHeight);
    }
    // End:0xCB
    if(((bMouseDown && NextClickTime > byte(0)) && NextClickTime < GetLevel().TimeSeconds) && bUp)
    {
        Scroll(-MaxVisible - byte(1));
        NextClickTime = GetLevel().TimeSeconds + 0.1000000;
    }
    // End:0x133
    if(((bMouseDown && NextClickTime > byte(0)) && NextClickTime < GetLevel().TimeSeconds) && bDown)
    {
        Scroll(MaxVisible - byte(1));
        NextClickTime = GetLevel().TimeSeconds + 0.1000000;
    }
    // End:0x163
    if(!bMouseDown || !bUp && !bDown)
    {
        NextClickTime = 0.0000000;
    }
    return;
}

function MouseMove(float X, float Y)
{
    // End:0x8E
    if((bDragging && bMouseDown) && !bDisabled)
    {
        J0x21:

        // End:0x56 [Loop If]
        if((Y < (ThumbStart + DragY)) && Pos > MinPos)
        {
            Scroll(-1.0000000);
            // [Loop Continue]
            goto J0x21;
        }
        J0x56:

        // End:0x8B [Loop If]
        if((Y > (ThumbStart + DragY)) && Pos < MaxPos)
        {
            Scroll(1.0000000);
            // [Loop Continue]
            goto J0x56;
        }        
    }
    else
    {
        bDragging = false;
    }
    return;
}
