class UWindowScrollingDialogClient extends UWindowPageWindow;

var bool bShowHorizSB;
var bool bShowVertSB;
var UWindowDialogClientWindow ClientArea;
var UWindowDialogClientWindow FixedArea;
var Class<UWindowDialogClientWindow> ClientClass;
var Class<UWindowDialogClientWindow> FixedAreaClass;
var UWindowVScrollBar VertSB;
var UWindowHScrollBar HorizSB;
var UWindowBitmap BRBitmap;

function Created()
{
    super(UWindowWindow).Created();
    // End:0x54
    if(FixedAreaClass != none)
    {
        FixedArea = UWindowDialogClientWindow(CreateWindow(FixedAreaClass, 0.0000000, 0.0000000, 100.0000000, 100.0000000, OwnerWindow));
        FixedArea.bAlwaysOnTop = true;        
    }
    else
    {
        FixedArea = none;
    }
    ClientArea = UWindowDialogClientWindow(CreateWindow(ClientClass, 0.0000000, 0.0000000, WinWidth, WinHeight, OwnerWindow));
    VertSB = UWindowVScrollBar(CreateWindow(Class'UWindow.UWindowVScrollBar', WinWidth - byte(12), 0.0000000, 12.0000000, WinHeight));
    VertSB.bAlwaysOnTop = true;
    VertSB.HideWindow();
    HorizSB = UWindowHScrollBar(CreateWindow(Class'UWindow.UWindowHScrollBar', 0.0000000, WinHeight - byte(12), WinWidth, 12.0000000));
    HorizSB.bAlwaysOnTop = true;
    HorizSB.HideWindow();
    BRBitmap = UWindowBitmap(CreateWindow(Class'UWindow.UWindowBitmap', WinWidth - byte(12), WinHeight - byte(12), 12.0000000, 12.0000000));
    BRBitmap.bAlwaysOnTop = true;
    BRBitmap.HideWindow();
    BRBitmap.bStretch = true;
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float ClientWidth, ClientHeight, FixedHeight;

    // End:0x22
    if(FixedArea != none)
    {
        FixedHeight = FixedArea.WinHeight;        
    }
    else
    {
        FixedHeight = 0.0000000;
    }
    ClientWidth = ClientArea.DesiredWidth;
    ClientHeight = ClientArea.DesiredHeight;
    // End:0x6F
    if(ClientWidth <= WinWidth)
    {
        ClientWidth = WinWidth;
    }
    // End:0x97
    if(ClientHeight <= (WinHeight - FixedHeight))
    {
        ClientHeight = WinHeight - FixedHeight;
    }
    ClientArea.SetSize(ClientWidth, ClientHeight);
    bShowVertSB = ClientHeight > (WinHeight - FixedHeight);
    bShowHorizSB = ClientWidth > WinWidth;
    // End:0x16C
    if(bShowHorizSB)
    {
        ClientHeight = ClientArea.DesiredHeight;
        // End:0x142
        if(ClientHeight <= ((WinHeight - LookAndFeel.Size_ScrollbarWidth) - FixedHeight))
        {
            ClientHeight = (WinHeight - LookAndFeel.Size_ScrollbarWidth) - FixedHeight;
        }
        bShowVertSB = ClientHeight > ((WinHeight - LookAndFeel.Size_ScrollbarWidth) - FixedHeight);
    }
    // End:0x316
    if(bShowVertSB)
    {
        VertSB.ShowWindow();
        VertSB.WinTop = 0.0000000;
        VertSB.WinLeft = WinWidth - LookAndFeel.Size_ScrollbarWidth;
        VertSB.WinWidth = LookAndFeel.Size_ScrollbarWidth;
        // End:0x2BD
        if(bShowHorizSB)
        {
            BRBitmap.ShowWindow();
            BRBitmap.WinWidth = LookAndFeel.Size_ScrollbarWidth;
            BRBitmap.WinHeight = LookAndFeel.Size_ScrollbarWidth;
            BRBitmap.WinTop = (WinHeight - LookAndFeel.Size_ScrollbarWidth) - FixedHeight;
            BRBitmap.WinLeft = WinWidth - LookAndFeel.Size_ScrollbarWidth;
            BRBitmap.t = GetLookAndFeelTexture();
            VertSB.WinHeight = (WinHeight - LookAndFeel.Size_ScrollbarWidth) - FixedHeight;            
        }
        else
        {
            BRBitmap.HideWindow();
            VertSB.WinHeight = WinHeight - FixedHeight;
        }
        VertSB.SetRange(0.0000000, ClientHeight, VertSB.WinHeight, 10.0000000);        
    }
    else
    {
        BRBitmap.HideWindow();
        VertSB.HideWindow();
        VertSB.Pos = 0.0000000;
    }
    // End:0x42F
    if(bShowHorizSB)
    {
        HorizSB.ShowWindow();
        HorizSB.WinLeft = 0.0000000;
        HorizSB.WinTop = (WinHeight - LookAndFeel.Size_ScrollbarWidth) - FixedHeight;
        HorizSB.WinHeight = LookAndFeel.Size_ScrollbarWidth;
        // End:0x3EC
        if(bShowVertSB)
        {
            HorizSB.WinWidth = WinWidth - LookAndFeel.Size_ScrollbarWidth;            
        }
        else
        {
            HorizSB.WinWidth = WinWidth;
        }
        HorizSB.SetRange(0.0000000, ClientWidth, HorizSB.WinWidth, 10.0000000);        
    }
    else
    {
        HorizSB.HideWindow();
        HorizSB.Pos = 0.0000000;
    }
    ClientArea.WinLeft = -HorizSB.Pos;
    ClientArea.WinTop = -VertSB.Pos;
    // End:0x504
    if(FixedArea != none)
    {
        FixedArea.WinLeft = 0.0000000;
        FixedArea.WinTop = WinHeight - FixedHeight;
        // End:0x504
        if(FixedArea.WinWidth != WinWidth)
        {
            FixedArea.SetSize(WinWidth, FixedArea.WinHeight);
        }
    }
    super(UWindowWindow).BeforePaint(C, X, Y);
    return;
}

function GetDesiredDimensions(out float W, out float H)
{
    super(UWindowWindow).GetDesiredDimensions(W, H);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    return;
}

defaultproperties
{
    ClientClass=Class'UWindow.UWindowDialogClientWindow'
}