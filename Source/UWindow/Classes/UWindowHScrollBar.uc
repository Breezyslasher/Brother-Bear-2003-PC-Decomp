class UWindowHScrollBar extends UWindowWindow;

var UWindowSBLeftButton LeftButton;
var UWindowSBRightButton RightButton;
var bool bDisabled;
var float MinPos;
var float MaxPos;
var float MaxVisible;
var float Pos;
var float ThumbStart;
var float ThumbWidth;
var float NextClickTime;
var float DragX;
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
    MinPos = NewMinPos;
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
    LeftButton.bDisabled = bDisabled;
    RightButton.bDisabled = bDisabled;
    // End:0x8D
    if(bDisabled)
    {
        Pos = 0.0000000;        
    }
    else
    {
        ThumbStart = ((Pos - MinPos) * (WinWidth - (byte(2) * LookAndFeel.Size_ScrollbarButtonHeight))) / ((MaxPos + MaxVisible) - MinPos);
        ThumbWidth = (MaxVisible * (WinWidth - (byte(2) * LookAndFeel.Size_ScrollbarButtonHeight))) / ((MaxPos + MaxVisible) - MinPos);
        // End:0x138
        if(ThumbWidth < LookAndFeel.Size_MinScrollbarHeight)
        {
            ThumbWidth = LookAndFeel.Size_MinScrollbarHeight;
        }
        // End:0x18A
        if((ThumbWidth + ThumbStart) > (WinWidth - (byte(2) * LookAndFeel.Size_ScrollbarButtonHeight)))
        {
            ThumbStart = (WinWidth - (byte(2) * LookAndFeel.Size_ScrollbarButtonHeight)) - ThumbWidth;
        }
        ThumbStart = ThumbStart + LookAndFeel.Size_ScrollbarButtonHeight;
    }
    return;
}

function Created()
{
    super.Created();
    LeftButton = UWindowSBLeftButton(CreateWindow(Class'UWindow.UWindowSBLeftButton', 0.0000000, 0.0000000, 10.0000000, 12.0000000));
    RightButton = UWindowSBRightButton(CreateWindow(Class'UWindow.UWindowSBRightButton', WinWidth - byte(10), 0.0000000, 10.0000000, 12.0000000));
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    LeftButton.WinTop = 0.0000000;
    LeftButton.WinLeft = 0.0000000;
    LeftButton.WinWidth = LookAndFeel.Size_ScrollbarButtonHeight;
    LeftButton.WinHeight = LookAndFeel.Size_ScrollbarWidth;
    RightButton.WinTop = 0.0000000;
    RightButton.WinLeft = WinWidth - LookAndFeel.Size_ScrollbarButtonHeight;
    RightButton.WinWidth = LookAndFeel.Size_ScrollbarButtonHeight;
    RightButton.WinHeight = LookAndFeel.Size_ScrollbarWidth;
    CheckRange();
    return;
}

function Paint(Canvas C, float X, float Y)
{
    LookAndFeel.SB_HDraw(self, C);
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
    if(X < ThumbStart)
    {
        Scroll(-MaxVisible - byte(1));
        NextClickTime = GetLevel().TimeSeconds + 0.5000000;
        return;
    }
    // End:0x9C
    if(X > (ThumbStart + ThumbWidth))
    {
        Scroll(MaxVisible - byte(1));
        NextClickTime = GetLevel().TimeSeconds + 0.5000000;
        return;
    }
    // End:0xEE
    if((X >= ThumbStart) && X <= (ThumbStart + ThumbWidth))
    {
        DragX = X - ThumbStart;
        bDragging = true;
        Root.CaptureMouse();
        return;
    }
    return;
}

function Tick(float Delta)
{
    local bool bLeft, bRight;
    local float X, Y;

    // End:0x0B
    if(bDragging)
    {
        return;
    }
    bLeft = false;
    bRight = false;
    // End:0x61
    if(bMouseDown)
    {
        GetMouseXY(X, Y);
        bLeft = X < ThumbStart;
        bRight = X > (ThumbStart + ThumbWidth);
    }
    // End:0xCB
    if(((bMouseDown && NextClickTime > byte(0)) && NextClickTime < GetLevel().TimeSeconds) && bLeft)
    {
        Scroll(-MaxVisible - byte(1));
        NextClickTime = GetLevel().TimeSeconds + 0.1000000;
    }
    // End:0x133
    if(((bMouseDown && NextClickTime > byte(0)) && NextClickTime < GetLevel().TimeSeconds) && bRight)
    {
        Scroll(MaxVisible - byte(1));
        NextClickTime = GetLevel().TimeSeconds + 0.1000000;
    }
    // End:0x163
    if(!bMouseDown || !bLeft && !bRight)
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
        if((X < (ThumbStart + DragX)) && Pos > MinPos)
        {
            Scroll(-1.0000000);
            // [Loop Continue]
            goto J0x21;
        }
        J0x56:

        // End:0x8B [Loop If]
        if((X > (ThumbStart + DragX)) && Pos < MaxPos)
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
