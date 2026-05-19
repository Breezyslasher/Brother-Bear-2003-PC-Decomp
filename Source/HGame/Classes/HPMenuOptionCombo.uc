class HPMenuOptionCombo extends UWindowComboControl;

var Texture IdleTexture;
var Texture OverTexture;

function Created()
{
    super.Created();
    IdleTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButton", Class'Engine.Texture'));
    OverTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButtonRO", Class'Engine.Texture'));
    return;
}

function CreateEditBox()
{
    EditBox = HPMenuOptionEditBox(CreateWindow(Class'HGame.HPMenuOptionEditBox', 0.0000000, 0.0000000, WinWidth, WinHeight));
    return;
}

function CreateComboButton()
{
    Button = HPMenuOptionComboButton(CreateWindow(Class'HGame.HPMenuOptionComboButton', 0.0000000, 0.0000000, WinWidth, WinHeight));
    return;
}

function CreateComboList()
{
    List = HPMenuOptionComboList(Root.CreateWindow(ListClass, 0.0000000, 0.0000000, WinWidth, WinHeight));
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H;

    C.Font = Root.Fonts[Font];
    List.bLeaveOnscreen = bListVisible && bLeaveOnscreen;
    TextSize(C, Text, W, H);
    TextY = (WinHeight - H) / byte(2);
    TextX = ((WinWidth - W) - byte(20)) - EditBoxWidth;
    return;
}

function Paint(Canvas C, float X, float Y)
{
    // End:0x7F
    if(Text != "")
    {
        C.DrawColor = TextColor;
        ClipText(C, TextX, TextY, Text);
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
    }
    // End:0xAC
    if(bListVisible)
    {
        DrawClippedTexture(C, WinWidth - EditBoxWidth, 1.0000000, OverTexture);        
    }
    else
    {
        // End:0x101
        if((MouseIsOver() || EditBox.MouseIsOver()) || Button.MouseIsOver())
        {
            DrawClippedTexture(C, WinWidth - EditBoxWidth, 1.0000000, OverTexture);            
        }
        else
        {
            DrawClippedTexture(C, WinWidth - EditBoxWidth, 1.0000000, IdleTexture);
        }
    }
    return;
}

function CloseUpWithNoSound()
{
    bListVisible = false;
    EditBox.SetEditable(bCanEdit);
    EditBox.SelectAll();
    List.HideWindow();
    return;
}

defaultproperties
{
    ListClass=Class'HGame.HPMenuOptionComboList'
}