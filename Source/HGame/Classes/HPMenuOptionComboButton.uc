class HPMenuOptionComboButton extends UWindowComboButton;

function Created()
{
    super(UWindowButton).Created();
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
    bMouseDown = Owner.bListVisible;
    return;
}
