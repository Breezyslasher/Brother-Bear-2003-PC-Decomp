class UWindowMessageBoxCW extends UWindowDialogClientWindow;

var UWindowBase.MessageBoxButtons Buttons;
var UWindowBase.MessageBoxResult EnterResult;
var UWindowSmallButton YesButton;
var UWindowSmallButton NoButton;
var UWindowSmallButton OKButton;
var UWindowSmallButton CancelButton;
var localized string YesText;
var localized string NoText;
var localized string OKText;
var localized string CancelText;
var UWindowMessageBoxArea MessageArea;

function Created()
{
    super(UWindowWindow).Created();
    SetAcceptsFocus();
    MessageArea = UWindowMessageBoxArea(CreateWindow(Class'UWindow.UWindowMessageBoxArea', 10.0000000, 10.0000000, WinWidth - byte(20), WinHeight - byte(44)));
    return;
}

function KeyDown(int Key, float X, float Y)
{
    local UWindowMessageBox p;

    p = UWindowMessageBox(ParentWindow);
    // End:0x6A
    if((Key == bool(GetPlayerOwner().13)) && bool(EnterResult) != bool(0))
    {
        p = UWindowMessageBox(ParentWindow);
        p.Result = EnterResult;
        p.Close();
    }
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super(UWindowWindow).BeforePaint(C, X, Y);
    MessageArea.SetSize(WinWidth - byte(20), WinHeight - byte(44));
    switch(Buttons)
    {
        // End:0xDD
        case 3:
            CancelButton.WinLeft = WinWidth - byte(52);
            CancelButton.WinTop = WinHeight - byte(20);
            NoButton.WinLeft = WinWidth - byte(104);
            NoButton.WinTop = WinHeight - byte(20);
            YesButton.WinLeft = WinWidth - byte(156);
            YesButton.WinTop = WinHeight - byte(20);
            // End:0x1F2
            break;
        // End:0x149
        case 0:
            NoButton.WinLeft = WinWidth - byte(52);
            NoButton.WinTop = WinHeight - byte(20);
            YesButton.WinLeft = WinWidth - byte(104);
            YesButton.WinTop = WinHeight - byte(20);
            // End:0x1F2
            break;
        // End:0x1B5
        case 1:
            CancelButton.WinLeft = WinWidth - byte(52);
            CancelButton.WinTop = WinHeight - byte(20);
            OKButton.WinLeft = WinWidth - byte(104);
            OKButton.WinTop = WinHeight - byte(20);
            // End:0x1F2
            break;
        // End:0x1EF
        case 2:
            OKButton.WinLeft = WinWidth - byte(52);
            OKButton.WinTop = WinHeight - byte(20);
            // End:0x1F2
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function Resized()
{
    super(UWindowWindow).Resized();
    MessageArea.SetSize(WinWidth - byte(20), WinHeight - byte(44));
    return;
}

function float GetHeight(Canvas C)
{
    return 44.0000000 + MessageArea.GetHeight(C);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local Texture t;

    super.Paint(C, X, Y);
    t = GetLookAndFeelTexture();
    DrawUpBevel(C, 0.0000000, WinHeight - byte(24), WinWidth, 24.0000000, t);
    return;
}

function SetupMessageBoxClient(string InMessage, UWindowBase.MessageBoxButtons InButtons, UWindowBase.MessageBoxResult InEnterResult)
{
    MessageArea.Message = InMessage;
    Buttons = InButtons;
    EnterResult = InEnterResult;
    switch(Buttons)
    {
        // End:0x1A4
        case 3:
            CancelButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(52), WinHeight - byte(20), 48.0000000, 16.0000000));
            CancelButton.SetText(CancelText);
            // End:0x9F
            if(bool(EnterResult) == bool(4))
            {
                CancelButton.SetFont(1);                
            }
            else
            {
                CancelButton.SetFont(0);
            }
            NoButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(104), WinHeight - byte(20), 48.0000000, 16.0000000));
            NoButton.SetText(NoText);
            // End:0x118
            if(bool(EnterResult) == bool(2))
            {
                NoButton.SetFont(1);                
            }
            else
            {
                NoButton.SetFont(0);
            }
            YesButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(156), WinHeight - byte(20), 48.0000000, 16.0000000));
            YesButton.SetText(YesText);
            // End:0x191
            if(bool(EnterResult) == bool(1))
            {
                YesButton.SetFont(1);                
            }
            else
            {
                YesButton.SetFont(0);
            }
            // End:0x41C
            break;
        // End:0x29E
        case 0:
            NoButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(52), WinHeight - byte(20), 48.0000000, 16.0000000));
            NoButton.SetText(NoText);
            // End:0x212
            if(bool(EnterResult) == bool(2))
            {
                NoButton.SetFont(1);                
            }
            else
            {
                NoButton.SetFont(0);
            }
            YesButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(104), WinHeight - byte(20), 48.0000000, 16.0000000));
            YesButton.SetText(YesText);
            // End:0x28B
            if(bool(EnterResult) == bool(1))
            {
                YesButton.SetFont(1);                
            }
            else
            {
                YesButton.SetFont(0);
            }
            // End:0x41C
            break;
        // End:0x398
        case 1:
            CancelButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(52), WinHeight - byte(20), 48.0000000, 16.0000000));
            CancelButton.SetText(CancelText);
            // End:0x30C
            if(bool(EnterResult) == bool(4))
            {
                CancelButton.SetFont(1);                
            }
            else
            {
                CancelButton.SetFont(0);
            }
            OKButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(104), WinHeight - byte(20), 48.0000000, 16.0000000));
            OKButton.SetText(OKText);
            // End:0x385
            if(bool(EnterResult) == bool(3))
            {
                OKButton.SetFont(1);                
            }
            else
            {
                OKButton.SetFont(0);
            }
            // End:0x41C
            break;
        // End:0x419
        case 2:
            OKButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(52), WinHeight - byte(20), 48.0000000, 16.0000000));
            OKButton.SetText(OKText);
            // End:0x406
            if(bool(EnterResult) == bool(3))
            {
                OKButton.SetFont(1);                
            }
            else
            {
                OKButton.SetFont(0);
            }
            // End:0x41C
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    local UWindowMessageBox p;

    p = UWindowMessageBox(ParentWindow);
    // End:0xD3
    if(bool(E) == 2)
    {
        switch(C)
        {
            // End:0x4F
            case YesButton:
                p.Result = 1;
                p.Close();
                // End:0xD3
                break;
            // End:0x7A
            case NoButton:
                p.Result = 2;
                p.Close();
                // End:0xD3
                break;
            // End:0xA5
            case OKButton:
                p.Result = 3;
                p.Close();
                // End:0xD3
                break;
            // End:0xD0
            case CancelButton:
                p.Result = 4;
                p.Close();
                // End:0xD3
                break;
            // End:0xFFFF
            default:
                break;
        }
    }
    else
    {
        return;
    }
}

defaultproperties
{
    YesText="Yes"
    NoText="No"
    OKText="OK"
    CancelText="Cancel"
}