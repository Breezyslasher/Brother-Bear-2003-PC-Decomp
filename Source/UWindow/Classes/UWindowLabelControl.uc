class UWindowLabelControl extends UWindowDialogControl;

var bool bShadowText;

function Created()
{
    TextX = 0.0000000;
    TextY = 0.0000000;
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H;

    super.BeforePaint(C, X, Y);
    TextSize(C, Text, W, H);
    WinHeight = H + byte(1);
    TextY = (WinHeight - H) / byte(2);
    switch(Align)
    {
        // End:0x64
        case 0:
            // End:0xA0
            break;
        // End:0x83
        case 2:
            TextX = (WinWidth - W) / byte(2);
            // End:0xA0
            break;
        // End:0x9D
        case 1:
            TextX = WinWidth - W;
            // End:0xA0
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function Paint(Canvas C, float X, float Y)
{
    // End:0x10F
    if(Text != "")
    {
        C.Font = Root.Fonts[Font];
        // End:0x9C
        if(bShadowText)
        {
            C.DrawColor.R = 0;
            C.DrawColor.G = 0;
            C.DrawColor.B = 0;
            ClipText(C, TextX + byte(1), TextY + byte(1), Text);
        }
        C.DrawColor = TextColor;
        ClipText(C, TextX, TextY, Text);
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
    }
    return;
}
