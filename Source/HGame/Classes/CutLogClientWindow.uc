class CutLogClientWindow extends UWindowDialogClientWindow;

var UWindowConsoleTextAreaControl TextArea;

function Created()
{
    TextArea = UWindowConsoleTextAreaControl(CreateWindow(Class'UWindow.UWindowConsoleTextAreaControl', 0.0000000, 0.0000000, WinWidth, WinHeight));
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    local string S;

    super.Notify(C, E);
    switch(E)
    {
        // End:0x1F
        case 7:
            // End:0x6C
            break;
        // End:0x44
        case 14:
            TextArea.VertSB.Scroll(-1.0000000);
            // End:0x6C
            break;
        // End:0x69
        case 15:
            TextArea.VertSB.Scroll(1.0000000);
            // End:0x6C
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super(UWindowWindow).BeforePaint(C, X, Y);
    TextArea.SetSize(WinWidth, WinHeight);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    DrawStretchedTexture(C, 0.0000000, 0.0000000, WinWidth, WinHeight, Texture'UWindow.BlackTexture');
    return;
}
