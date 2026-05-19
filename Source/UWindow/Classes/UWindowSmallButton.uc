class UWindowSmallButton extends UWindowButton;

function Created()
{
    bNoKeyboard = true;
    super.Created();
    ToolTipString = "";
    SetText("");
    SetFont(0);
    WinHeight = 16.0000000;
    return;
}

function AutoWidth(Canvas C)
{
    local float W, H;

    C.Font = Root.Fonts[Font];
    TextSize(C, RemoveAmpersand(Text), W, H);
    // End:0x67
    if(WinWidth < (W + byte(10)))
    {
        WinWidth = W + byte(10);
    }
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H;

    C.Font = Root.Fonts[Font];
    TextSize(C, RemoveAmpersand(Text), W, H);
    switch(Align)
    {
        // End:0x5D
        case 0:
            TextX = 0.0000000;
            // End:0x99
            break;
        // End:0x77
        case 1:
            TextX = WinWidth - W;
            // End:0x99
            break;
        // End:0x96
        case 2:
            TextX = (WinWidth - W) / byte(2);
            // End:0x99
            break;
        // End:0xFFFF
        default:
            break;
    }
    TextY = (WinHeight - H) / byte(2);
    // End:0xCB
    if(bMouseDown)
    {
        TextX += byte(1);
        TextY += byte(1);
    }
    return;
}

function Paint(Canvas C, float X, float Y)
{
    LookAndFeel.Button_DrawSmallButton(self, C);
    super.Paint(C, X, Y);
    return;
}
