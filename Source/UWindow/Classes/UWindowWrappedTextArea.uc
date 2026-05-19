class UWindowWrappedTextArea extends UWindowTextAreaControl;

var bool bLog;
var int NumLinesInLastDraw;
var int DontDrawIfMoreLines;

function Paint(Canvas C, float X, float Y)
{
    local int I, J, Line, TempHead, TempTail;

    local float XL, YL;

    C.Font = Root.Fonts[Font];
    C.DrawColor = TextColor;
    TextSize(C, "TEST", XL, YL);
    VisibleRows = bool(WinHeight / YL);
    // End:0x8E
    if(bScrollable)
    {
        VertSB.SetRange(0.0000000, byte(Lines), byte(VisibleRows));
    }
    TempHead = Head;
    TempTail = Tail;
    Line = TempHead;
    TextArea[Line] = Prompt;
    // End:0x13A
    if(bScrollable)
    {
        // End:0x13A
        if((VertSB.MaxPos - VertSB.Pos) > byte(0))
        {
            Line -= bool(VertSB.MaxPos - VertSB.Pos);
            TempTail -= bool(VertSB.MaxPos - VertSB.Pos);
        }
    }
    // End:0x195
    if(DontDrawIfMoreLines > 0)
    {
        I = DontDrawIfMoreLines;
        DontDrawIfMoreLines = 0;
        NumLinesInLastDraw = WrapClipText(C, 2.0000000, 0.0000000, TextArea[Line - 1],,,, true);
        // End:0x195
        if(NumLinesInLastDraw > I)
        {
            return;
        }
    }
    I = 0;
    J0x19C:

    // End:0x244 [Loop If]
    if(I < VisibleRows)
    {
        NumLinesInLastDraw = WrapClipText(C, 2.0000000, YL * byte(I), TextArea[Line - 1]);
        // End:0x203
        if(bLog)
        {
            LogInternal("*********NumLines:" $ string(J));
        }
        Line--;
        // End:0x21C
        if(TempTail == Line)
        {
            // [Explicit Break]
            goto J0x244;
        }
        // End:0x235
        if(Line < 0)
        {
            Line = BufSize - 1;
        }
        I += J;
        // [Loop Continue]
        goto J0x19C;
    }
    J0x244:

    return;
}
