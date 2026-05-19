class UWindowFramedWindow extends UWindowWindow;

var Class<UWindowWindow> ClientClass;
var UWindowWindow ClientArea;
var localized string WindowTitle;
var string StatusBarText;
var float MoveX;
var float MoveY;
var float MinWinWidth;
var float MinWinHeight;
var bool bTLSizing;
var bool bTSizing;
var bool bTRSizing;
var bool bLSizing;
var bool bRSizing;
var bool bBLSizing;
var bool bBSizing;
var bool bBRSizing;
var bool bMoving;
var bool bSizable;
var bool bStatusBar;
var UWindowFrameCloseBox CloseBox;

function Created()
{
    super.Created();
    MinWinWidth = 50.0000000;
    MinWinHeight = 50.0000000;
    ClientArea = CreateWindow(ClientClass, 4.0000000, 16.0000000, WinWidth - byte(8), WinHeight - byte(20), OwnerWindow);
    CloseBox = UWindowFrameCloseBox(CreateWindow(Class'UWindow.UWindowFrameCloseBox', WinWidth - byte(20), WinHeight - byte(20), 11.0000000, 10.0000000));
    return;
}

function Texture GetLookAndFeelTexture()
{
    return LookAndFeel.GetTexture(self);
    return;
}

function bool IsActive()
{
    return ParentWindow.ActiveWindow == self;
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super.BeforePaint(C, X, Y);
    Resized();
    LookAndFeel.FW_SetupFrameButtons(self, C);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    LookAndFeel.FW_DrawWindowFrame(self, C);
    return;
}

function LMouseDown(float X, float Y)
{
    local UWindowBase.FrameHitTest H;

    H = LookAndFeel.FW_HitTest(self, X, Y);
    super.LMouseDown(X, Y);
    // End:0x6D
    if(bool(H) == bool(8))
    {
        MoveX = X;
        MoveY = Y;
        bMoving = true;
        Root.CaptureMouse();
        return;
    }
    // End:0x170
    if(bSizable)
    {
        switch(H)
        {
            // End:0x9B
            case 0:
                bTLSizing = true;
                Root.CaptureMouse();
                return;
            // End:0xB9
            case 2:
                bTRSizing = true;
                Root.CaptureMouse();
                return;
            // End:0xD7
            case 5:
                bBLSizing = true;
                Root.CaptureMouse();
                return;
            // End:0xF5
            case 7:
                bBRSizing = true;
                Root.CaptureMouse();
                return;
            // End:0x113
            case 1:
                bTSizing = true;
                Root.CaptureMouse();
                return;
            // End:0x131
            case 6:
                bBSizing = true;
                Root.CaptureMouse();
                return;
            // End:0x14F
            case 3:
                bLSizing = true;
                Root.CaptureMouse();
                return;
            // End:0x16D
            case 4:
                bRSizing = true;
                Root.CaptureMouse();
                return;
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

function Resized()
{
    local Region R;

    // End:0x2D
    if(ClientArea == none)
    {
        LogInternal("Client Area is None for " $ string(self));
        return;
    }
    R = LookAndFeel.FW_GetClientArea(self);
    ClientArea.WinLeft = byte(R.X);
    ClientArea.WinTop = byte(R.Y);
    // End:0xDA
    if((byte(R.W) != ClientArea.WinWidth) || byte(R.H) != ClientArea.WinHeight)
    {
        ClientArea.SetSize(byte(R.W), byte(R.H));
    }
    return;
}

function MouseMove(float X, float Y)
{
    local float OldW, OldH;
    local UWindowBase.FrameHitTest H;

    H = LookAndFeel.FW_HitTest(self, X, Y);
    // End:0x6D
    if(bMoving && bMouseDown)
    {
        WinLeft = byte(bool((WinLeft + X) - MoveX));
        WinTop = byte(bool((WinTop + Y) - MoveY));        
    }
    else
    {
        bMoving = false;
    }
    Cursor = Root.NormalCursor;
    // End:0x12D
    if(bSizable && !bMoving)
    {
        switch(H)
        {
            // End:0xAB
            case 0:
            // End:0xC7
            case 7:
                Cursor = Root.DiagCursor1;
                // End:0x12D
                break;
            // End:0xCC
            case 2:
            // End:0xE8
            case 5:
                Cursor = Root.DiagCursor2;
                // End:0x12D
                break;
            // End:0xED
            case 3:
            // End:0x109
            case 4:
                Cursor = Root.WECursor;
                // End:0x12D
                break;
            // End:0x10E
            case 1:
            // End:0x12A
            case 6:
                Cursor = Root.NSCursor;
                // End:0x12D
                break;
            // End:0xFFFF
            default:
                break;
        }
    }
    else
    {
        // End:0x1D6
        if(bTLSizing && bMouseDown)
        {
            Cursor = Root.DiagCursor1;
            OldW = WinWidth;
            OldH = WinHeight;
            SetSize(byte(Max(bool(MinWinWidth), bool(WinWidth - X))), byte(Max(bool(MinWinHeight), bool(WinHeight - Y))));
            WinLeft = byte(bool((WinLeft + OldW) - WinWidth));
            WinTop = byte(bool((WinTop + OldH) - WinHeight));            
        }
        else
        {
            bTLSizing = false;
        }
        // End:0x250
        if(bTSizing && bMouseDown)
        {
            Cursor = Root.NSCursor;
            OldH = WinHeight;
            SetSize(WinWidth, byte(Max(bool(MinWinHeight), bool(WinHeight - Y))));
            WinTop = byte(bool((WinTop + OldH) - WinHeight));            
        }
        else
        {
            bTSizing = false;
        }
        // End:0x2D4
        if(bTRSizing && bMouseDown)
        {
            Cursor = Root.DiagCursor2;
            OldH = WinHeight;
            SetSize(byte(Max(bool(MinWinWidth), bool(X))), byte(Max(bool(MinWinHeight), bool(WinHeight - Y))));
            WinTop = byte(bool((WinTop + OldH) - WinHeight));            
        }
        else
        {
            bTRSizing = false;
        }
        // End:0x34E
        if(bLSizing && bMouseDown)
        {
            Cursor = Root.WECursor;
            OldW = WinWidth;
            SetSize(byte(Max(bool(MinWinWidth), bool(WinWidth - X))), WinHeight);
            WinLeft = byte(bool((WinLeft + OldW) - WinWidth));            
        }
        else
        {
            bLSizing = false;
        }
        // End:0x39B
        if(bRSizing && bMouseDown)
        {
            Cursor = Root.WECursor;
            SetSize(byte(Max(bool(MinWinWidth), bool(X))), WinHeight);            
        }
        else
        {
            bRSizing = false;
        }
        // End:0x41F
        if(bBLSizing && bMouseDown)
        {
            Cursor = Root.DiagCursor2;
            OldW = WinWidth;
            SetSize(byte(Max(bool(MinWinWidth), bool(WinWidth - X))), byte(Max(bool(MinWinHeight), bool(Y))));
            WinLeft = byte(bool((WinLeft + OldW) - WinWidth));            
        }
        else
        {
            bBLSizing = false;
        }
        // End:0x46C
        if(bBSizing && bMouseDown)
        {
            Cursor = Root.NSCursor;
            SetSize(WinWidth, byte(Max(bool(MinWinHeight), bool(Y))));            
        }
        else
        {
            bBSizing = false;
        }
        // End:0x4C3
        if(bBRSizing && bMouseDown)
        {
            Cursor = Root.DiagCursor1;
            SetSize(byte(Max(bool(MinWinWidth), bool(X))), byte(Max(bool(MinWinHeight), bool(Y))));            
        }
        else
        {
            bBRSizing = false;
        }
        return;
    }
}

function ToolTip(string strTip)
{
    StatusBarText = strTip;
    return;
}

function WindowEvent(UWindowWindow.WinMessage Msg, Canvas C, float X, float Y, int Key)
{
    // End:0x3A
    if((bool(Msg) == bool(9)) || !WaitModal())
    {
        super.WindowEvent(Msg, C, X, Y, Key);
    }
    return;
}

function WindowHidden()
{
    super.WindowHidden();
    LookAndFeel.PlayMenuSound(self, 4);
    return;
}

defaultproperties
{
    ClientClass=Class'UWindow.UWindowClientWindow'
}