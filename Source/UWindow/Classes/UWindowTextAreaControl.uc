class UWindowTextAreaControl extends UWindowDialogControl;

var string TextArea[750];
var string Prompt;
var int Font;
var Font AbsoluteFont;
var int BufSize;
var int Head;
var int Tail;
var int Lines;
var int VisibleRows;
var bool bCursor;
var bool bScrollable;
var bool bShowCaret;
var bool bScrollOnResize;
var UWindowVScrollBar VertSB;
var float LastDrawTime;

function Created()
{
    super.Created();
    LastDrawTime = GetLevel().TimeSeconds;
    return;
}

function SetScrollable(bool newScrollable)
{
    bScrollable = newScrollable;
    // End:0x59
    if(newScrollable)
    {
        VertSB = UWindowVScrollBar(CreateWindow(Class'UWindow.UWindowVScrollBar', WinWidth - byte(12), 0.0000000, 12.0000000, WinHeight));
        VertSB.bAlwaysOnTop = true;        
    }
    else
    {
        // End:0x7A
        if(VertSB != none)
        {
            VertSB.Close();
            VertSB = none;
        }
    }
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super.BeforePaint(C, X, Y);
    // End:0x89
    if(VertSB != none)
    {
        VertSB.WinTop = 0.0000000;
        VertSB.WinHeight = WinHeight;
        VertSB.WinWidth = LookAndFeel.Size_ScrollbarWidth;
        VertSB.WinLeft = WinWidth - LookAndFeel.Size_ScrollbarWidth;
    }
    return;
}

function SetAbsoluteFont(Font f)
{
    AbsoluteFont = f;
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local int I, J, Line, TempHead, TempTail;

    local float XL, YL, W, H;

    // End:0x22
    if(AbsoluteFont != none)
    {
        C.Font = AbsoluteFont;        
    }
    else
    {
        C.Font = Root.Fonts[Font];
    }
    C.DrawColor = TextColor;
    TextSize(C, "TEST", XL, YL);
    VisibleRows = bool(WinHeight / YL);
    TempHead = Head;
    TempTail = Tail;
    Line = TempHead;
    TextArea[Line] = Prompt;
    // End:0xE3
    if(Prompt == "")
    {
        Line--;
        // End:0xE3
        if(Line < 0)
        {
            Line += BufSize;
        }
    }
    // End:0x18B
    if(bScrollable)
    {
        // End:0x18B
        if((VertSB.MaxPos - VertSB.Pos) >= byte(0))
        {
            Line -= bool(VertSB.MaxPos - VertSB.Pos);
            TempTail -= bool(VertSB.MaxPos - VertSB.Pos);
            // End:0x174
            if(Line < 0)
            {
                Line += BufSize;
            }
            // End:0x18B
            if(TempTail < 0)
            {
                TempTail += BufSize;
            }
        }
    }
    // End:0x1A1
    if(!bCursor)
    {
        bShowCaret = false;        
    }
    else
    {
        // End:0x200
        if((GetLevel().TimeSeconds > (LastDrawTime + 0.3000000)) || GetLevel().TimeSeconds < LastDrawTime)
        {
            LastDrawTime = GetLevel().TimeSeconds;
            bShowCaret = !bShowCaret;
        }
    }
    I = 0;
    J0x207:

    // End:0x2E9 [Loop If]
    if(I < (VisibleRows + 1))
    {
        ClipText(C, 2.0000000, WinHeight - (YL * byte(I + 1)), TextArea[Line]);
        // End:0x2AF
        if((Line == Head) && bShowCaret)
        {
            TextSize(C, TextArea[Line], W, H);
            ClipText(C, W, WinHeight - (YL * byte(I + 1)), "|");
        }
        // End:0x2C1
        if(TempTail == Line)
        {
            // [Explicit Break]
            goto J0x2E9;
        }
        Line--;
        // End:0x2DF
        if(Line < 0)
        {
            Line += BufSize;
        }
        I++;
        // [Loop Continue]
        goto J0x207;
    }
    J0x2E9:

    return;
}

function AddText(string NewLine)
{
    local int I;

    TextArea[Head] = NewLine;
    Head = bool(byte(Head + 1) % byte(BufSize));
    // End:0x50
    if(Head == Tail)
    {
        Tail = bool(byte(Tail + 1) % byte(BufSize));
    }
    Lines = Head - Tail;
    // End:0x79
    if(Lines < 0)
    {
        Lines += BufSize;
    }
    // End:0xBF
    if(bScrollable)
    {
        VertSB.SetRange(0.0000000, byte(Lines), byte(VisibleRows));
        VertSB.Pos = VertSB.MaxPos;
    }
    return;
}

function Resized()
{
    // End:0x4F
    if(bScrollable)
    {
        VertSB.SetRange(0.0000000, byte(Lines), byte(VisibleRows));
        // End:0x4F
        if(bScrollOnResize)
        {
            VertSB.Pos = VertSB.MaxPos;
        }
    }
    return;
}

function SetPrompt(string NewPrompt)
{
    Prompt = NewPrompt;
    return;
}

function Clear()
{
    TextArea[0] = "";
    Head = 0;
    Tail = 0;
    return;
}

defaultproperties
{
    BufSize=750
    bScrollOnResize=true
    TextColor=(R=255,G=255,B=255,A=0)
}