class UWindowConsoleClientWindow extends UWindowDialogClientWindow;

var UWindowConsoleTextAreaControl TextArea;
var UWindowEditControl EditControl;

function Created()
{
    TextArea = UWindowConsoleTextAreaControl(CreateWindow(Class'UWindow.UWindowConsoleTextAreaControl', 0.0000000, 0.0000000, WinWidth, WinHeight));
    EditControl = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', 0.0000000, WinHeight - byte(16), WinWidth, 16.0000000));
    EditControl.SetFont(0);
    EditControl.SetNumericOnly(false);
    EditControl.SetMaxLength(400);
    EditControl.SetHistory(true);
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    local string S;

    super.Notify(C, E);
    switch(E)
    {
        // End:0xF1
        case 7:
            switch(C)
            {
                // End:0xEB
                case EditControl:
                    // End:0xE8
                    if(EditControl.GetValue() != "")
                    {
                        S = EditControl.GetValue();
                        Root.Console.Message(none, "> " $ S, 'Console');
                        EditControl.Clear();
                        // End:0xE8
                        if(!Root.Console.ConsoleCommand(S))
                        {
                            Root.Console.Message(none, Localize("Errors", "Exec", "Core"), 'Console');
                        }
                    }
                    // End:0xEE
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x168
            break;
        // End:0x12B
        case 14:
            switch(C)
            {
                // End:0x125
                case EditControl:
                    TextArea.VertSB.Scroll(-1.0000000);
                    // End:0x128
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x168
            break;
        // End:0x165
        case 15:
            switch(C)
            {
                // End:0x15F
                case EditControl:
                    TextArea.VertSB.Scroll(1.0000000);
                    // End:0x162
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x168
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
    EditControl.SetSize(WinWidth, 17.0000000);
    EditControl.WinLeft = 0.0000000;
    EditControl.WinTop = WinHeight - EditControl.WinHeight;
    EditControl.EditBoxWidth = WinWidth;
    TextArea.SetSize(WinWidth, WinHeight - EditControl.WinHeight);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    DrawStretchedTexture(C, 0.0000000, 0.0000000, WinWidth, WinHeight, Texture'UWindow.BlackTexture');
    return;
}
