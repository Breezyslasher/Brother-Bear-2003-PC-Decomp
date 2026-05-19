class UWindowWindow extends UWindowBase;

const DE_Created = 0;
const DE_Change = 1;
const DE_Click = 2;
const DE_Enter = 3;
const DE_Exit = 4;
const DE_MClick = 5;
const DE_RClick = 6;
const DE_EnterPressed = 7;
const DE_MouseMove = 8;
const DE_MouseLeave = 9;
const DE_LMouseDown = 10;
const DE_DoubleClick = 11;
const DE_MouseEnter = 12;
const DE_HelpChanged = 13;
const DE_WheelUpPressed = 14;
const DE_WheelDownPressed = 15;

enum WinMessage
{
    WM_LMouseDown,                  // 0
    WM_LMouseUp,                    // 1
    WM_MMouseDown,                  // 2
    WM_MMouseUp,                    // 3
    WM_RMouseDown,                  // 4
    WM_RMouseUp,                    // 5
    WM_KeyUp,                       // 6
    WM_KeyDown,                     // 7
    WM_KeyType,                     // 8
    WM_Paint                        // 9
};

struct MouseCursor
{
    var Texture Tex;
    var Texture tex2;
    var int HotX;
    var int HotY;
    var int Tex2XOffset;
    var int Tex2YOffset;
    var byte WindowsCursor;
};

var float WinLeft;
var float WinTop;
var float WinWidth;
var float WinHeight;
var UWindowWindow ParentWindow;
var UWindowWindow FirstChildWindow;
var UWindowWindow LastChildWindow;
var UWindowWindow NextSiblingWindow;
var UWindowWindow PrevSiblingWindow;
var UWindowWindow ActiveWindow;
var UWindowRootWindow Root;
var UWindowWindow OwnerWindow;
var UWindowWindow ModalWindow;
var bool bWindowVisible;
var bool bNoClip;
var bool bMouseDown;
var bool bRMouseDown;
var bool bMMouseDown;
var bool bAlwaysBehind;
var bool bAcceptsFocus;
var bool bAlwaysOnTop;
var bool bLeaveOnscreen;
var bool bUWindowActive;
var bool bTransient;
var bool bAcceptsHotKeys;
var bool bIgnoreLDoubleClick;
var bool bIgnoreMDoubleClick;
var bool bIgnoreRDoubleClick;
var float ClickTime;
var float MClickTime;
var float RClickTime;
var float ClickX;
var float ClickY;
var float MClickX;
var float MClickY;
var float RClickX;
var float RClickY;
var UWindowLookAndFeel LookAndFeel;
var Region ClippingRegion;
var MouseCursor Cursor;

function WindowEvent(UWindowWindow.WinMessage Msg, Canvas C, float X, float Y, int Key)
{
    switch(Msg)
    {
        // End:0x39
        case 9:
            Paint(C, X, Y);
            PaintClients(C, X, Y);
            // End:0x292
            break;
        // End:0x89
        case 0:
            // End:0x86
            if(!Root.CheckCaptureMouseDown())
            {
                // End:0x86
                if(!MessageClients(Msg, C, X, Y, Key))
                {
                    LMouseDown(X, Y);
                }
            }
            // End:0x292
            break;
        // End:0xD9
        case 1:
            // End:0xD6
            if(!Root.CheckCaptureMouseUp())
            {
                // End:0xD6
                if(!MessageClients(Msg, C, X, Y, Key))
                {
                    LMouseUp(X, Y);
                }
            }
            // End:0x292
            break;
        // End:0x115
        case 4:
            // End:0x112
            if(!MessageClients(Msg, C, X, Y, Key))
            {
                RMouseDown(X, Y);
            }
            // End:0x292
            break;
        // End:0x151
        case 5:
            // End:0x14E
            if(!MessageClients(Msg, C, X, Y, Key))
            {
                RMouseUp(X, Y);
            }
            // End:0x292
            break;
        // End:0x18D
        case 2:
            // End:0x18A
            if(!MessageClients(Msg, C, X, Y, Key))
            {
                MMouseDown(X, Y);
            }
            // End:0x292
            break;
        // End:0x1C9
        case 3:
            // End:0x1C6
            if(!MessageClients(Msg, C, X, Y, Key))
            {
                MMouseUp(X, Y);
            }
            // End:0x292
            break;
        // End:0x20A
        case 7:
            // End:0x207
            if(!PropagateKey(Msg, C, X, Y, Key))
            {
                KeyDown(Key, X, Y);
            }
            // End:0x292
            break;
        // End:0x24B
        case 6:
            // End:0x248
            if(!PropagateKey(Msg, C, X, Y, Key))
            {
                KeyUp(Key, X, Y);
            }
            // End:0x292
            break;
        // End:0x28C
        case 8:
            // End:0x289
            if(!PropagateKey(Msg, C, X, Y, Key))
            {
                KeyType(Key, X, Y);
            }
            // End:0x292
            break;
        // End:0xFFFF
        default:
            // End:0x292
            break;
            break;
    }
    return;
}

function SaveConfigs()
{
    return;
}

final function PlayerPawn GetPlayerOwner()
{
    return Root.Console.Viewport.Actor;
    return;
}

final function LevelInfo GetLevel()
{
    return Root.Console.Viewport.Actor.Level;
    return;
}

final function LevelInfo GetEntryLevel()
{
    return Root.Console.Viewport.Actor.super(UWindowWindow).GetEntryLevel();
    return;
}

function Resized()
{
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    return;
}

function AfterPaint(Canvas C, float X, float Y)
{
    return;
}

function Paint(Canvas C, float X, float Y)
{
    return;
}

function Click(float X, float Y)
{
    return;
}

function MClick(float X, float Y)
{
    return;
}

function RClick(float X, float Y)
{
    return;
}

function DoubleClick(float X, float Y)
{
    return;
}

function MDoubleClick(float X, float Y)
{
    return;
}

function RDoubleClick(float X, float Y)
{
    return;
}

function BeginPlay()
{
    return;
}

function BeforeCreate()
{
    return;
}

function Created()
{
    return;
}

function AfterCreate()
{
    return;
}

function MouseEnter()
{
    return;
}

function Activated()
{
    return;
}

function DeActivated()
{
    return;
}

function MouseLeave()
{
    bMouseDown = false;
    bMMouseDown = false;
    bRMouseDown = false;
    return;
}

function MouseMove(float X, float Y)
{
    return;
}

function KeyUp(int Key, float X, float Y)
{
    return;
}

function KeyDown(int Key, float X, float Y)
{
    return;
}

function bool HotKeyDown(int Key, float X, float Y)
{
    return false;
    return;
}

function bool HotKeyUp(int Key, float X, float Y)
{
    return false;
    return;
}

function KeyType(int Key, float X, float Y)
{
    return;
}

function ProcessMenuKey(int Key, string KeyName)
{
    return;
}

function KeyFocusEnter()
{
    return;
}

function KeyFocusExit()
{
    return;
}

function RMouseDown(float X, float Y)
{
    ActivateWindow(0, false);
    bRMouseDown = true;
    return;
}

function RMouseUp(float X, float Y)
{
    // End:0xBD
    if(bRMouseDown)
    {
        // End:0x82
        if(((!bIgnoreRDoubleClick && Abs(X - RClickX) <= byte(1)) && Abs(Y - RClickY) <= byte(1)) && GetLevel().TimeSeconds < (RClickTime + 0.6000000))
        {
            RDoubleClick(X, Y);
            RClickTime = 0.0000000;            
        }
        else
        {
            RClickTime = GetLevel().TimeSeconds;
            RClickX = X;
            RClickY = Y;
            RClick(X, Y);
        }
    }
    bRMouseDown = false;
    return;
}

function MMouseDown(float X, float Y)
{
    ActivateWindow(0, false);
    bMMouseDown = true;
    return;
}

function MMouseUp(float X, float Y)
{
    // End:0xBB
    if(bMMouseDown)
    {
        // End:0x80
        if(((!bIgnoreMDoubleClick && Abs(X - MClickX) <= byte(1)) && (Y - MClickY) <= byte(1)) && GetLevel().TimeSeconds < (MClickTime + 0.6000000))
        {
            MDoubleClick(X, Y);
            MClickTime = 0.0000000;            
        }
        else
        {
            MClickTime = GetLevel().TimeSeconds;
            MClickX = X;
            MClickY = Y;
            MClick(X, Y);
        }
    }
    bMMouseDown = false;
    return;
}

function LMouseDown(float X, float Y)
{
    ActivateWindow(0, false);
    bMouseDown = true;
    return;
}

function LMouseUp(float X, float Y)
{
    // End:0xBB
    if(bMouseDown)
    {
        // End:0x80
        if(((!bIgnoreLDoubleClick && Abs(X - ClickX) <= byte(1)) && (Y - ClickY) <= byte(1)) && GetLevel().TimeSeconds < (ClickTime + 0.6000000))
        {
            DoubleClick(X, Y);
            ClickTime = 0.0000000;            
        }
        else
        {
            ClickTime = GetLevel().TimeSeconds;
            ClickX = X;
            ClickY = Y;
            Click(X, Y);
        }
    }
    bMouseDown = false;
    return;
}

function FocusWindow()
{
    // End:0x43
    if((Root.FocusedWindow != none) && Root.FocusedWindow != self)
    {
        Root.FocusedWindow.FocusOtherWindow(self);
    }
    Root.FocusedWindow = self;
    return;
}

function FocusOtherWindow(UWindowWindow W)
{
    return;
}

function EscClose()
{
    Close();
    return;
}

function Close(optional bool bByParent)
{
    local UWindowWindow Prev, Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x48 [Loop If]
    if(Child != none)
    {
        Prev = Child.PrevSiblingWindow;
        Child.Close(true);
        Child = Prev;
        // [Loop Continue]
        goto J0x0B;
    }
    SaveConfigs();
    // End:0x5F
    if(!bByParent)
    {
        HideWindow();
    }
    return;
}

final function SetSize(float W, float H)
{
    // End:0x3C
    if((WinWidth != W) || WinHeight != H)
    {
        WinWidth = W;
        WinHeight = H;
        Resized();
    }
    return;
}

function Tick(float Delta)
{
    return;
}

final function DoTick(float Delta)
{
    local UWindowWindow Child;

    Tick(Delta);
    Child = FirstChildWindow;
    J0x16:

    // End:0x99 [Loop If]
    if(Child != none)
    {
        Child.bUWindowActive = bUWindowActive;
        // End:0x51
        if(bLeaveOnscreen)
        {
            Child.bLeaveOnscreen = true;
        }
        // End:0x82
        if(bUWindowActive || Child.bLeaveOnscreen)
        {
            Child.super(UWindowWindow).DoTick(Delta);
        }
        Child = Child.NextSiblingWindow;
        // [Loop Continue]
        goto J0x16;
    }
    return;
}

final function PaintClients(Canvas C, float X, float Y)
{
    local float OrgX, OrgY, ClipX, ClipY;
    local UWindowWindow Child;

    OrgX = C.OrgX;
    OrgY = C.OrgY;
    ClipX = C.ClipX;
    ClipY = C.ClipY;
    Child = FirstChildWindow;
    J0x5B:

    // End:0x5CE [Loop If]
    if(Child != none)
    {
        Child.bUWindowActive = bUWindowActive;
        C.SetPos(0.0000000, 0.0000000);
        C.Style = GetPlayerOwner().1;
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
        C.SpaceX = 0.0000000;
        C.SpaceY = 0.0000000;
        Child.BeforePaint(C, X - Child.WinLeft, Y - Child.WinTop);
        // End:0x175
        if(bLeaveOnscreen)
        {
            Child.bLeaveOnscreen = true;
        }
        // End:0x5B7
        if(bUWindowActive || Child.bLeaveOnscreen)
        {
            C.OrgX = C.OrgX + (Child.WinLeft * Root.GUIScale);
            C.OrgY = C.OrgY + (Child.WinTop * Root.GUIScale);
            // End:0x4DC
            if(!Child.bNoClip)
            {
                C.ClipX = FMin(WinWidth - Child.WinLeft, Child.WinWidth) * Root.GUIScale;
                C.ClipY = FMin(WinHeight - Child.WinTop, Child.WinHeight) * Root.GUIScale;
                Child.ClippingRegion.X = bool(byte(ClippingRegion.X) - Child.WinLeft);
                Child.ClippingRegion.Y = bool(byte(ClippingRegion.Y) - Child.WinTop);
                Child.ClippingRegion.W = ClippingRegion.W;
                Child.ClippingRegion.H = ClippingRegion.H;
                // End:0x39A
                if(Child.ClippingRegion.X < 0)
                {
                    Child.ClippingRegion.W += Child.ClippingRegion.X;
                    Child.ClippingRegion.X = 0;
                }
                // End:0x3F0
                if(Child.ClippingRegion.Y < 0)
                {
                    Child.ClippingRegion.H += Child.ClippingRegion.Y;
                    Child.ClippingRegion.Y = 0;
                }
                // End:0x466
                if(byte(Child.ClippingRegion.W) > (Child.WinWidth - byte(Child.ClippingRegion.X)))
                {
                    Child.ClippingRegion.W = bool(Child.WinWidth - byte(Child.ClippingRegion.X));
                }
                // End:0x4DC
                if(byte(Child.ClippingRegion.H) > (Child.WinHeight - byte(Child.ClippingRegion.Y)))
                {
                    Child.ClippingRegion.H = bool(Child.WinHeight - byte(Child.ClippingRegion.Y));
                }
            }
            // End:0x58F
            if((Child.ClippingRegion.W > 0) && Child.ClippingRegion.H > 0)
            {
                Child.WindowEvent(9, C, X - Child.WinLeft, Y - Child.WinTop, 0);
                Child.AfterPaint(C, X - Child.WinLeft, Y - Child.WinTop);
            }
            C.OrgX = OrgX;
            C.OrgY = OrgY;
        }
        Child = Child.NextSiblingWindow;
        // [Loop Continue]
        goto J0x5B;
    }
    C.ClipX = ClipX;
    C.ClipY = ClipY;
    return;
}

final function UWindowWindow FindWindowUnder(float X, float Y)
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x17A [Loop If]
    if(Child != none)
    {
        Child.bUWindowActive = bUWindowActive;
        // End:0x46
        if(bLeaveOnscreen)
        {
            Child.bLeaveOnscreen = true;
        }
        // End:0x163
        if(bUWindowActive || Child.bLeaveOnscreen)
        {
            // End:0x163
            if(((((X >= Child.WinLeft) && X <= (Child.WinLeft + Child.WinWidth)) && Y >= Child.WinTop) && Y <= (Child.WinTop + Child.WinHeight)) && !Child.CheckMousePassThrough(X - Child.WinLeft, Y - Child.WinTop))
            {
                return Child.super(UWindowWindow).FindWindowUnder(X - Child.WinLeft, Y - Child.WinTop);
            }
        }
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return self;
    return;
}

final function bool PropagateKey(UWindowWindow.WinMessage Msg, Canvas C, float X, float Y, int Key)
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    // End:0x48
    if(((ActiveWindow != none) && Child != ActiveWindow) && !Child.bTransient)
    {
        Child = ActiveWindow;
    }
    J0x48:

    // End:0x115 [Loop If]
    if(Child != none)
    {
        Child.bUWindowActive = bUWindowActive;
        // End:0x83
        if(bLeaveOnscreen)
        {
            Child.bLeaveOnscreen = true;
        }
        // End:0xFE
        if((bUWindowActive || Child.bLeaveOnscreen) && Child.bAcceptsFocus)
        {
            Child.WindowEvent(Msg, C, X - Child.WinLeft, Y - Child.WinTop, Key);
            return true;
        }
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x48;
    }
    return false;
    return;
}

final function UWindowWindow CheckKeyFocusWindow()
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    // End:0x48
    if(((ActiveWindow != none) && Child != ActiveWindow) && !Child.bTransient)
    {
        Child = ActiveWindow;
    }
    J0x48:

    // End:0xD9 [Loop If]
    if(Child != none)
    {
        Child.bUWindowActive = bUWindowActive;
        // End:0x83
        if(bLeaveOnscreen)
        {
            Child.bLeaveOnscreen = true;
        }
        // End:0xC2
        if(bUWindowActive || Child.bLeaveOnscreen)
        {
            // End:0xC2
            if(Child.bAcceptsFocus)
            {
                return Child.super(UWindowWindow).CheckKeyFocusWindow();
            }
        }
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x48;
    }
    return self;
    return;
}

final function bool MessageClients(UWindowWindow.WinMessage Msg, Canvas C, float X, float Y, int Key)
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x18A [Loop If]
    if(Child != none)
    {
        Child.bUWindowActive = bUWindowActive;
        // End:0x46
        if(bLeaveOnscreen)
        {
            Child.bLeaveOnscreen = true;
        }
        // End:0x173
        if(bUWindowActive || Child.bLeaveOnscreen)
        {
            // End:0x173
            if(((((X >= Child.WinLeft) && X <= (Child.WinLeft + Child.WinWidth)) && Y >= Child.WinTop) && Y <= (Child.WinTop + Child.WinHeight)) && !Child.CheckMousePassThrough(X - Child.WinLeft, Y - Child.WinTop))
            {
                Child.WindowEvent(Msg, C, X - Child.WinLeft, Y - Child.WinTop, Key);
                return true;
            }
        }
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return false;
    return;
}

final function ActivateWindow(int depth, bool bTransientNoDeactivate)
{
    // End:0x1E
    if(self == Root)
    {
        // End:0x1C
        if(depth == 0)
        {
            FocusWindow();
        }
        return;
    }
    // End:0x29
    if(WaitModal())
    {
        return;
    }
    // End:0x54
    if(!bAlwaysBehind)
    {
        ParentWindow.HideChildWindow(self);
        ParentWindow.ShowChildWindow(self);
    }
    // End:0xDD
    if(!bTransient || bTransientNoDeactivate)
    {
        // End:0xAC
        if((ParentWindow.ActiveWindow != none) && ParentWindow.ActiveWindow != self)
        {
            ParentWindow.ActiveWindow.DeActivated();
        }
        ParentWindow.ActiveWindow = self;
        ParentWindow.super(UWindowWindow).ActivateWindow(depth + 1, false);
        Activated();        
    }
    else
    {
        ParentWindow.super(UWindowWindow).ActivateWindow(depth + 1, true);
    }
    // End:0x106
    if(depth == 0)
    {
        FocusWindow();
    }
    return;
}

final function BringToFront()
{
    // End:0x0D
    if(self == Root)
    {
        return;
    }
    // End:0x45
    if(!bAlwaysBehind && !WaitModal())
    {
        ParentWindow.HideChildWindow(self);
        ParentWindow.ShowChildWindow(self);
    }
    ParentWindow.super(UWindowWindow).BringToFront();
    return;
}

final function SendToBack()
{
    ParentWindow.HideChildWindow(self);
    ParentWindow.ShowChildWindow(self, true);
    return;
}

final function HideChildWindow(UWindowWindow Child)
{
    local UWindowWindow Window;

    // End:0x16
    if(!Child.bWindowVisible)
    {
        return;
    }
    Child.bWindowVisible = false;
    // End:0x4D
    if(Child.bAcceptsHotKeys)
    {
        Root.RemoveHotkeyWindow(Child);
    }
    // End:0x98
    if(LastChildWindow == Child)
    {
        LastChildWindow = Child.PrevSiblingWindow;
        // End:0x8E
        if(LastChildWindow != none)
        {
            LastChildWindow.NextSiblingWindow = none;            
        }
        else
        {
            FirstChildWindow = none;
        }        
    }
    else
    {
        // End:0xE3
        if(FirstChildWindow == Child)
        {
            FirstChildWindow = Child.NextSiblingWindow;
            // End:0xD9
            if(FirstChildWindow != none)
            {
                FirstChildWindow.PrevSiblingWindow = none;                
            }
            else
            {
                LastChildWindow = none;
            }            
        }
        else
        {
            Window = FirstChildWindow;
            J0xEE:

            // End:0x165 [Loop If]
            if(Window != none)
            {
                // End:0x14E
                if(Window.NextSiblingWindow == Child)
                {
                    Window.NextSiblingWindow = Child.NextSiblingWindow;
                    Window.NextSiblingWindow.PrevSiblingWindow = Window;
                    // [Explicit Break]
                    goto J0x165;
                }
                Window = Window.NextSiblingWindow;
                // [Loop Continue]
                goto J0xEE;
            }
        }
    }
    J0x165:

    ActiveWindow = none;
    Window = LastChildWindow;
    J0x177:

    // End:0x1BB [Loop If]
    if(Window != none)
    {
        // End:0x1A4
        if(!Window.bAlwaysOnTop)
        {
            ActiveWindow = Window;
            // [Explicit Break]
            goto J0x1BB;
        }
        Window = Window.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x177;
    }
    J0x1BB:

    // End:0x1D1
    if(ActiveWindow == none)
    {
        ActiveWindow = LastChildWindow;
    }
    return;
}

final function SetAcceptsFocus()
{
    // End:0x0B
    if(bAcceptsFocus)
    {
        return;
    }
    bAcceptsFocus = true;
    // End:0x2D
    if(self != Root)
    {
        ParentWindow.super(UWindowWindow).SetAcceptsFocus();
    }
    return;
}

final function CancelAcceptsFocus()
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x3C [Loop If]
    if(Child != none)
    {
        Child.super(UWindowWindow).CancelAcceptsFocus();
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    bAcceptsFocus = false;
    return;
}

final function GetMouseXY(out float X, out float Y)
{
    local UWindowWindow p;

    X = byte(bool(Root.MouseX));
    Y = byte(bool(Root.MouseY));
    p = self;
    J0x33:

    // End:0x8F [Loop If]
    if(p != Root)
    {
        X = X - p.WinLeft;
        Y = Y - p.WinTop;
        p = p.ParentWindow;
        // [Loop Continue]
        goto J0x33;
    }
    return;
}

final function GlobalToWindow(float GlobalX, float GlobalY, out float WinX, out float WinY)
{
    local UWindowWindow p;

    WinX = GlobalX;
    WinY = GlobalY;
    p = self;
    J0x1D:

    // End:0x6D [Loop If]
    if(p != Root)
    {
        WinX -= p.WinLeft;
        WinY -= p.WinTop;
        p = p.ParentWindow;
        // [Loop Continue]
        goto J0x1D;
    }
    return;
}

final function WindowToGlobal(float WinX, float WinY, out float GlobalX, out float GlobalY)
{
    local UWindowWindow p;

    GlobalX = WinX;
    GlobalY = WinY;
    p = self;
    J0x1D:

    // End:0x6D [Loop If]
    if(p != Root)
    {
        GlobalX += p.WinLeft;
        GlobalY += p.WinTop;
        p = p.ParentWindow;
        // [Loop Continue]
        goto J0x1D;
    }
    return;
}

final function ShowChildWindow(UWindowWindow Child, optional bool bAtBack)
{
    local UWindowWindow W;

    // End:0x1F
    if(!Child.bTransient)
    {
        ActiveWindow = Child;
    }
    // End:0x33
    if(Child.bWindowVisible)
    {
        return;
    }
    Child.bWindowVisible = true;
    // End:0x6A
    if(Child.bAcceptsHotKeys)
    {
        Root.AddHotkeyWindow(Child);
    }
    // End:0xFD
    if(bAtBack)
    {
        // End:0xB7
        if(FirstChildWindow == none)
        {
            Child.NextSiblingWindow = none;
            Child.PrevSiblingWindow = none;
            LastChildWindow = Child;
            FirstChildWindow = Child;            
        }
        else
        {
            FirstChildWindow.PrevSiblingWindow = Child;
            Child.NextSiblingWindow = FirstChildWindow;
            Child.PrevSiblingWindow = none;
            FirstChildWindow = Child;
        }        
    }
    else
    {
        W = LastChildWindow;
        J0x108:

        // End:0x274 [Loop If]
        if(true)
        {
            // End:0x25D
            if((Child.bAlwaysOnTop || W == none) || !W.bAlwaysOnTop)
            {
                // End:0x1D6
                if(W == none)
                {
                    // End:0x190
                    if(LastChildWindow == none)
                    {
                        Child.NextSiblingWindow = none;
                        Child.PrevSiblingWindow = none;
                        LastChildWindow = Child;
                        FirstChildWindow = Child;                        
                    }
                    else
                    {
                        Child.NextSiblingWindow = FirstChildWindow;
                        Child.PrevSiblingWindow = none;
                        FirstChildWindow.PrevSiblingWindow = Child;
                        FirstChildWindow = Child;
                    }                    
                }
                else
                {
                    Child.NextSiblingWindow = W.NextSiblingWindow;
                    Child.PrevSiblingWindow = W;
                    // End:0x23B
                    if(W.NextSiblingWindow != none)
                    {
                        W.NextSiblingWindow.PrevSiblingWindow = Child;                        
                    }
                    else
                    {
                        LastChildWindow = Child;
                    }
                    W.NextSiblingWindow = Child;
                }
                // [Explicit Break]
                goto J0x274;
            }
            W = W.PrevSiblingWindow;
            // [Loop Continue]
            goto J0x108;
        }
    }
    J0x274:

    return;
}

function ShowWindow()
{
    ParentWindow.ShowChildWindow(self);
    WindowShown();
    return;
}

function HideWindow()
{
    WindowHidden();
    ParentWindow.HideChildWindow(self);
    return;
}

final function UWindowWindow CreateWindow(Class<UWindowWindow> WndClass, float X, float Y, float W, float H, optional UWindowWindow OwnerW, optional bool bUnique, optional name ObjectName)
{
    local UWindowWindow Child;

    // End:0x53
    if(bUnique)
    {
        Child = Root.FindChildWindow(WndClass, true);
        // End:0x53
        if(Child != none)
        {
            Child.ShowWindow();
            Child.BringToFront();
            return Child;
        }
    }
    // End:0x78
    if(ObjectName != 'None')
    {
        Child = new (none, ObjectName) WndClass;        
    }
    else
    {
        Child = new (none) WndClass;
    }
    Child.BeginPlay();
    Child.WinTop = Y;
    Child.WinLeft = X;
    Child.WinWidth = W;
    Child.WinHeight = H;
    Child.Root = Root;
    Child.ParentWindow = self;
    Child.OwnerWindow = OwnerW;
    // End:0x142
    if(Child.OwnerWindow == none)
    {
        Child.OwnerWindow = self;
    }
    Child.Cursor = Cursor;
    Child.bAlwaysBehind = false;
    Child.LookAndFeel = LookAndFeel;
    Child.BeforeCreate();
    Child.Created();
    ShowChildWindow(Child);
    Child.AfterCreate();
    return Child;
    return;
}

final function Tile(Canvas C, Texture t)
{
    local int X, Y;

    X = 0;
    Y = 0;
    J0x0E:

    // End:0x81 [Loop If]
    if(byte(X) < WinWidth)
    {
        J0x1E:

        // End:0x62 [Loop If]
        if(byte(Y) < WinHeight)
        {
            DrawClippedTexture(C, byte(X), byte(Y), t);
            Y += t.VSize;
            // [Loop Continue]
            goto J0x1E;
        }
        X += t.USize;
        Y = 0;
        // [Loop Continue]
        goto J0x0E;
    }
    return;
}

final function DrawHorizTiledPieces(Canvas C, float DestX, float DestY, float DestW, float DestH, TexRegion T1, TexRegion T2, TexRegion T3, TexRegion T4, TexRegion T5, float Scale)
{
    local TexRegion Pieces[5], R;
    local int PieceCount, J;
    local float X, L;

    Pieces[0] = T1;
    // End:0x24
    if(T1.t != none)
    {
        PieceCount = 1;
    }
    Pieces[1] = T2;
    // End:0x49
    if(T2.t != none)
    {
        PieceCount = 2;
    }
    Pieces[2] = T3;
    // End:0x6F
    if(T3.t != none)
    {
        PieceCount = 3;
    }
    Pieces[3] = T4;
    // End:0x95
    if(T4.t != none)
    {
        PieceCount = 4;
    }
    Pieces[4] = T5;
    // End:0xBB
    if(T5.t != none)
    {
        PieceCount = 5;
    }
    J = 0;
    X = DestX;
    J0xCD:

    // End:0x1CC [Loop If]
    if(X < (DestX + DestW))
    {
        L = DestW - (X - DestX);
        R = Pieces[J];
        DrawStretchedTextureSegment(C, X, DestY, FMin(byte(R.W) * Scale, L), byte(R.H) * Scale, byte(R.X), byte(R.Y), FMin(byte(R.W), L / Scale), byte(R.H), R.t);
        X += FMin(byte(R.W) * Scale, L);
        J = bool(byte(J + 1) % byte(PieceCount));
        // [Loop Continue]
        goto J0xCD;
    }
    return;
}

final function DrawVertTiledPieces(Canvas C, float DestX, float DestY, float DestW, float DestH, TexRegion T1, TexRegion T2, TexRegion T3, TexRegion T4, TexRegion T5, float Scale)
{
    local TexRegion Pieces[5], R;
    local int PieceCount, J;
    local float Y, L;

    Pieces[0] = T1;
    // End:0x24
    if(T1.t != none)
    {
        PieceCount = 1;
    }
    Pieces[1] = T2;
    // End:0x49
    if(T2.t != none)
    {
        PieceCount = 2;
    }
    Pieces[2] = T3;
    // End:0x6F
    if(T3.t != none)
    {
        PieceCount = 3;
    }
    Pieces[3] = T4;
    // End:0x95
    if(T4.t != none)
    {
        PieceCount = 4;
    }
    Pieces[4] = T5;
    // End:0xBB
    if(T5.t != none)
    {
        PieceCount = 5;
    }
    J = 0;
    Y = DestY;
    J0xCD:

    // End:0x1CC [Loop If]
    if(Y < (DestY + DestH))
    {
        L = DestH - (Y - DestY);
        R = Pieces[J];
        DrawStretchedTextureSegment(C, DestX, Y, byte(R.W) * Scale, FMin(byte(R.H) * Scale, L), byte(R.X), byte(R.Y), byte(R.W), FMin(byte(R.H), L / Scale), R.t);
        Y += FMin(byte(R.H) * Scale, L);
        J = bool(byte(J + 1) % byte(PieceCount));
        // [Loop Continue]
        goto J0xCD;
    }
    return;
}

final function DrawClippedTexture(Canvas C, float X, float Y, Texture Tex)
{
    DrawStretchedTextureSegment(C, X, Y, byte(Tex.USize), byte(Tex.VSize), 0.0000000, 0.0000000, byte(Tex.USize), byte(Tex.VSize), Tex);
    return;
}

final function DrawStretchedTexture(Canvas C, float X, float Y, float W, float H, Texture Tex)
{
    DrawStretchedTextureSegment(C, X, Y, W, H, 0.0000000, 0.0000000, byte(Tex.USize), byte(Tex.VSize), Tex);
    return;
}

final function DrawStretchedTextureSegment(Canvas C, float X, float Y, float W, float H, float tX, float tY, float TW, float TH, Texture Tex)
{
    local float OrgX, OrgY, ClipX, ClipY;

    OrgX = C.OrgX;
    OrgY = C.OrgY;
    ClipX = C.ClipX;
    ClipY = C.ClipY;
    C.SetOrigin(OrgX + (byte(ClippingRegion.X) * Root.GUIScale), OrgY + (byte(ClippingRegion.Y) * Root.GUIScale));
    C.SetClip(byte(ClippingRegion.W) * Root.GUIScale, byte(ClippingRegion.H) * Root.GUIScale);
    C.SetPos((X - byte(ClippingRegion.X)) * Root.GUIScale, (Y - byte(ClippingRegion.Y)) * Root.GUIScale);
    C.__NFUN_468__(Tex, W * Root.GUIScale, H * Root.GUIScale, tX, tY, TW, TH);
    C.SetClip(ClipX, ClipY);
    C.SetOrigin(OrgX, OrgY);
    return;
}

final function ClipText(Canvas C, float X, float Y, coerce string S, optional bool bCheckHotKey)
{
    local float OrgX, OrgY, ClipX, ClipY;

    OrgX = C.OrgX;
    OrgY = C.OrgY;
    ClipX = C.ClipX;
    ClipY = C.ClipY;
    C.SetOrigin(OrgX + (byte(ClippingRegion.X) * Root.GUIScale), OrgY + (byte(ClippingRegion.Y) * Root.GUIScale));
    C.SetClip(byte(ClippingRegion.W) * Root.GUIScale, byte(ClippingRegion.H) * Root.GUIScale);
    C.SetPos((X - byte(ClippingRegion.X)) * Root.GUIScale, (Y - byte(ClippingRegion.Y)) * Root.GUIScale);
    C.__NFUN_469__(S, bCheckHotKey);
    C.SetClip(ClipX, ClipY);
    C.SetOrigin(OrgX, OrgY);
    return;
}

final function int WrapClipText(Canvas C, float X, float Y, coerce string S, optional bool bCheckHotKey, optional int Length, optional int PaddingLength, optional bool bNoDraw)
{
    local float W, H;
    local int SpacePos, CRPos, WordPos, TotalPos;
    local string Out, temp, Padding;
    local bool bCR, bSentry;
    local int I, NumLines;
    local float pW, pH;
    local bool bThai;
    local string TextLine, SearchStr;
    local int iOrgPos, iNewPos, iSpacePos;

    bThai = Caps(GetLanguage()) == "THA";
    I = InStr(S, "\\n");
    J0x27:

    // End:0x74 [Loop If]
    if(I != -1)
    {
        S = (Left(S, I) $ Chr(13)) $ Mid(S, I + 2);
        I = InStr(S, "\\n");
        // [Loop Continue]
        goto J0x27;
    }
    I = 0;
    bSentry = true;
    Out = "";
    NumLines = 1;
    // End:0x2D6
    if(bThai)
    {
        TextLine = "";
        iOrgPos = 0;
        C.SetPos(X, Y);
        SearchStr = S;
        J0xCE:

        // End:0x28C [Loop If]
        if(Y < WinHeight)
        {
            iNewPos = InStr(SearchStr, "_");
            iSpacePos = InStr(SearchStr, " ");
            // End:0x137
            if(iSpacePos != -1)
            {
                // End:0x137
                if((iSpacePos < iNewPos) || iNewPos == -1)
                {
                    iNewPos = iSpacePos;
                }
            }
            // End:0x190
            if(iNewPos != -1)
            {
                // End:0x174
                if(iNewPos == iSpacePos)
                {
                    TextLine = TextLine $ Left(SearchStr, iNewPos + 1);                    
                }
                else
                {
                    TextLine = TextLine $ Left(SearchStr, iNewPos);
                }                
            }
            else
            {
                TextLine = TextLine $ SearchStr;
            }
            C.__NFUN_470__(TextLine, W, H);
            // End:0x24A
            if(W > (WinWidth - X))
            {
                TextLine = Left(TextLine, iOrgPos - 1);
                // End:0x213
                if(!bNoDraw)
                {
                    ClipText(C, X, Y, TextLine, bCheckHotKey);
                }
                Y += H;
                C.SetPos(X, Y);
                TextLine = "";
                NumLines++;                
            }
            else
            {
                // End:0x286
                if(iNewPos != -1)
                {
                    iOrgPos += iNewPos;
                    SearchStr = Right(SearchStr, (Len(SearchStr) - iNewPos) - 1);                    
                }
                else
                {
                    // [Explicit Break]
                    goto J0x28C;
                }
            }
            // [Loop Continue]
            goto J0xCE;
        }
        J0x28C:

        C.SetPos(X, Y);
        // End:0x2D0
        if(!bNoDraw)
        {
            ClipText(C, X, Y, TextLine, bCheckHotKey);
        }
        return NumLines;
    }
    J0x2D6:

    // End:0x593 [Loop If]
    if(bSentry && Y < WinHeight)
    {
        // End:0x32E
        if(Out == "")
        {
            I++;
            // End:0x323
            if(Length > 0)
            {
                Out = Left(S, Length);                
            }
            else
            {
                Out = S;
            }
        }
        SpacePos = InStr(Out, " ");
        CRPos = InStr(Out, Chr(13));
        bCR = false;
        // End:0x39E
        if((CRPos != -1) && (CRPos < SpacePos) || SpacePos == -1)
        {
            WordPos = CRPos;
            bCR = true;            
        }
        else
        {
            WordPos = SpacePos;
        }
        C.SetPos(0.0000000, 0.0000000);
        // End:0x3DF
        if(WordPos == -1)
        {
            temp = Out;            
        }
        else
        {
            temp = Left(Out, WordPos) $ " ";
        }
        TotalPos += WordPos;
        TextSize(C, temp, W, H);
        // End:0x4BB
        if((Mid(Out, Len(temp)) == "") && PaddingLength > 0)
        {
            Padding = Mid(S, Length, PaddingLength);
            TextSize(C, Padding, pW, pH);
            // End:0x4B8
            if((((W + X) + pW) > WinWidth) && X > byte(0))
            {
                X = 0.0000000;
                Y += H;
                NumLines++;
            }            
        }
        else
        {
            // End:0x4FD
            if(((W + X) > WinWidth) && X > byte(0))
            {
                X = 0.0000000;
                Y += H;
                NumLines++;
            }
        }
        // End:0x528
        if(!bNoDraw)
        {
            ClipText(C, X, Y, temp, bCheckHotKey);
        }
        X += W;
        // End:0x55B
        if(bCR)
        {
            X = 0.0000000;
            Y += H;
            NumLines++;
        }
        Out = Mid(Out, Len(temp));
        // End:0x590
        if((Out == "") && I > 0)
        {
            bSentry = false;
        }
        // [Loop Continue]
        goto J0x2D6;
    }
    return NumLines;
    return;
}

final function ClipTextWidth(Canvas C, float X, float Y, coerce string S, float W)
{
    ClipText(C, X, Y, S);
    return;
}

final function DrawClippedActor(Canvas C, float X, float Y, Actor A, bool WireFrame, Rotator RotOffset, Vector LocOffset)
{
    local Vector MeshLoc;
    local float FOV;

    FOV = (GetPlayerOwner().FovAngle * 3.1415930) / byte(180);
    MeshLoc.X = 4.0000000 / Tan(FOV / byte(2));
    MeshLoc.Y = 0.0000000;
    MeshLoc.Z = 0.0000000;
    A.SetRotation(RotOffset);
    A.SetLocation(MeshLoc + LocOffset);
    C.__NFUN_471__(A, WireFrame, bool(byte(ClippingRegion.W) * Root.GUIScale), bool(byte(ClippingRegion.H) * Root.GUIScale), bool(C.OrgX + (byte(ClippingRegion.X) * Root.GUIScale)), bool(C.OrgY + (byte(ClippingRegion.Y) * Root.GUIScale)), true);
    return;
}

final function DrawUpBevel(Canvas C, float X, float Y, float W, float H, Texture t)
{
    local Region R;

    R = LookAndFeel.BevelUpTL;
    DrawStretchedTextureSegment(C, X, Y, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.BevelUpT;
    DrawStretchedTextureSegment(C, X + byte(LookAndFeel.BevelUpTL.W), Y, (W - byte(LookAndFeel.BevelUpTL.W)) - byte(LookAndFeel.BevelUpTR.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.BevelUpTR;
    DrawStretchedTextureSegment(C, (X + W) - byte(R.W), Y, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.BevelUpL;
    DrawStretchedTextureSegment(C, X, Y + byte(LookAndFeel.BevelUpTL.H), byte(R.W), (H - byte(LookAndFeel.BevelUpTL.H)) - byte(LookAndFeel.BevelUpBL.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.BevelUpR;
    DrawStretchedTextureSegment(C, (X + W) - byte(R.W), Y + byte(LookAndFeel.BevelUpTL.H), byte(R.W), (H - byte(LookAndFeel.BevelUpTL.H)) - byte(LookAndFeel.BevelUpBL.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.BevelUpBL;
    DrawStretchedTextureSegment(C, X, (Y + H) - byte(R.H), byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.BevelUpB;
    DrawStretchedTextureSegment(C, X + byte(LookAndFeel.BevelUpBL.W), (Y + H) - byte(R.H), (W - byte(LookAndFeel.BevelUpBL.W)) - byte(LookAndFeel.BevelUpBR.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.BevelUpBR;
    DrawStretchedTextureSegment(C, (X + W) - byte(R.W), (Y + H) - byte(R.H), byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.BevelUpArea;
    DrawStretchedTextureSegment(C, X + byte(LookAndFeel.BevelUpTL.W), Y + byte(LookAndFeel.BevelUpTL.H), (W - byte(LookAndFeel.BevelUpBL.W)) - byte(LookAndFeel.BevelUpBR.W), (H - byte(LookAndFeel.BevelUpTL.H)) - byte(LookAndFeel.BevelUpBL.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    return;
}

final function DrawMiscBevel(Canvas C, float X, float Y, float W, float H, Texture t, int BevelType)
{
    local Region R;

    R = LookAndFeel.MiscBevelTL[BevelType];
    DrawStretchedTextureSegment(C, X, Y, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.MiscBevelT[BevelType];
    DrawStretchedTextureSegment(C, X + byte(LookAndFeel.MiscBevelTL[BevelType].W), Y, (W - byte(LookAndFeel.MiscBevelTL[BevelType].W)) - byte(LookAndFeel.MiscBevelTR[BevelType].W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.MiscBevelTR[BevelType];
    DrawStretchedTextureSegment(C, (X + W) - byte(R.W), Y, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.MiscBevelL[BevelType];
    DrawStretchedTextureSegment(C, X, Y + byte(LookAndFeel.MiscBevelTL[BevelType].H), byte(R.W), (H - byte(LookAndFeel.MiscBevelTL[BevelType].H)) - byte(LookAndFeel.MiscBevelBL[BevelType].H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.MiscBevelR[BevelType];
    DrawStretchedTextureSegment(C, (X + W) - byte(R.W), Y + byte(LookAndFeel.MiscBevelTL[BevelType].H), byte(R.W), (H - byte(LookAndFeel.MiscBevelTL[BevelType].H)) - byte(LookAndFeel.MiscBevelBL[BevelType].H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.MiscBevelBL[BevelType];
    DrawStretchedTextureSegment(C, X, (Y + H) - byte(R.H), byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.MiscBevelB[BevelType];
    DrawStretchedTextureSegment(C, X + byte(LookAndFeel.MiscBevelBL[BevelType].W), (Y + H) - byte(R.H), (W - byte(LookAndFeel.MiscBevelBL[BevelType].W)) - byte(LookAndFeel.MiscBevelBR[BevelType].W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.MiscBevelBR[BevelType];
    DrawStretchedTextureSegment(C, (X + W) - byte(R.W), (Y + H) - byte(R.H), byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = LookAndFeel.MiscBevelArea[BevelType];
    DrawStretchedTextureSegment(C, X + byte(LookAndFeel.MiscBevelTL[BevelType].W), Y + byte(LookAndFeel.MiscBevelTL[BevelType].H), (W - byte(LookAndFeel.MiscBevelBL[BevelType].W)) - byte(LookAndFeel.MiscBevelBR[BevelType].W), (H - byte(LookAndFeel.MiscBevelTL[BevelType].H)) - byte(LookAndFeel.MiscBevelBL[BevelType].H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    return;
}

final function string RemoveAmpersand(string S)
{
    local string Result, Underline;

    ParseAmpersand(S, Result, Underline, false);
    return Result;
    return;
}

final function byte ParseAmpersand(string S, out string Result, out string Underline, bool bCalcUnderline)
{
    local string temp;
    local int Pos, NewPos, I;
    local byte HotKey;

    HotKey = 0;
    Pos = 0;
    Result = "";
    Underline = "";
    J0x1F:

    // End:0x152 [Loop If]
    if(true)
    {
        temp = Mid(S, Pos);
        NewPos = InStr(temp, "&");
        // End:0x57
        if(NewPos == -1)
        {
            // [Explicit Break]
            goto J0x152;
        }
        Pos += NewPos;
        // End:0xBC
        if(Mid(temp, NewPos + 1, 1) == "&")
        {
            Result = (Result $ Left(temp, NewPos)) $ "&";
            // End:0xB2
            if(bCalcUnderline)
            {
                Underline = Underline $ " ";
            }
            Pos++;
            // [Explicit Continue]
            goto J0x148;
        }
        // End:0xE3
        if(bool(HotKey) == 0)
        {
            HotKey = bool(Asc(Caps(Mid(temp, NewPos + 1, 1))));
        }
        Result = Result $ Left(temp, NewPos);
        // End:0x148
        if(bCalcUnderline)
        {
            I = 0;
            J0x10C:

            // End:0x138 [Loop If]
            if(I < (NewPos - 1))
            {
                Underline = Underline $ " ";
                I++;
                // [Loop Continue]
                goto J0x10C;
            }
            Underline = Underline $ "_";
        }
        J0x148:

        Pos++;
        // [Loop Continue]
        goto J0x1F;
    }
    J0x152:

    Result = Result $ temp;
    return HotKey;
    return;
}

final function bool MouseIsOver()
{
    return Root.MouseWindow == self;
    return;
}

function ToolTip(string strTip)
{
    // End:0x23
    if(ParentWindow != Root)
    {
        ParentWindow.ToolTip(strTip);
    }
    return;
}

final function SetMouseWindow()
{
    Root.MouseWindow = self;
    return;
}

function Texture GetLookAndFeelTexture()
{
    return ParentWindow.GetLookAndFeelTexture();
    return;
}

function bool IsActive()
{
    return ParentWindow.IsActive();
    return;
}

function SetAcceptsHotKeys(bool bNewAccpetsHotKeys)
{
    // End:0x31
    if((bNewAccpetsHotKeys && !bAcceptsHotKeys) && bWindowVisible)
    {
        Root.AddHotkeyWindow(self);
    }
    // End:0x62
    if((!bNewAccpetsHotKeys && bAcceptsHotKeys) && bWindowVisible)
    {
        Root.RemoveHotkeyWindow(self);
    }
    bAcceptsHotKeys = bNewAccpetsHotKeys;
    return;
}

final function UWindowWindow GetParent(Class<UWindowWindow> ParentClass, optional bool bExactClass)
{
    local UWindowWindow p;

    p = ParentWindow;
    J0x0B:

    // End:0x7A [Loop If]
    if(p != Root)
    {
        // End:0x44
        if(bExactClass)
        {
            // End:0x41
            if(p.Class == ParentClass)
            {
                return p;
            }            
        }
        else
        {
            // End:0x63
            if(ClassIsChildOf(p.Class, ParentClass))
            {
                return p;
            }
        }
        p = p.ParentWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return none;
    return;
}

final function UWindowWindow FindChildWindow(Class<UWindowWindow> ChildClass, optional bool bExactClass)
{
    local UWindowWindow Child, Found;

    Child = LastChildWindow;
    J0x0B:

    // End:0xA1 [Loop If]
    if(Child != none)
    {
        // End:0x40
        if(bExactClass)
        {
            // End:0x3D
            if(Child.Class == ChildClass)
            {
                return Child;
            }            
        }
        else
        {
            // End:0x5F
            if(ClassIsChildOf(Child.Class, ChildClass))
            {
                return Child;
            }
        }
        Found = Child.super(UWindowWindow).FindChildWindow(ChildClass);
        // End:0x8A
        if(Found != none)
        {
            return Found;
        }
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return none;
    return;
}

function GetDesiredDimensions(out float W, out float H)
{
    local float MaxW, MaxH, TW, TH;
    local UWindowWindow Child, Found;

    MaxW = 0.0000000;
    MaxH = 0.0000000;
    Child = LastChildWindow;
    J0x21:

    // End:0x90 [Loop If]
    if(Child != none)
    {
        Child.GetDesiredDimensions(TW, TH);
        // End:0x5F
        if(TW > MaxW)
        {
            MaxW = TW;
        }
        // End:0x79
        if(TH > MaxH)
        {
            MaxH = TH;
        }
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x21;
    }
    W = MaxW;
    H = MaxH;
    return;
}

final function TextSize(Canvas C, string Text, out float W, out float H)
{
    C.SetPos(0.0000000, 0.0000000);
    C.__NFUN_470__(Text, W, H);
    W = W / Root.GUIScale;
    H = H / Root.GUIScale;
    return;
}

function ResolutionChanged(float W, float H)
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x46 [Loop If]
    if(Child != none)
    {
        Child.ResolutionChanged(W, H);
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return;
}

function ShowModal(UWindowWindow W)
{
    ModalWindow = W;
    W.ShowWindow();
    W.BringToFront();
    return;
}

function bool WaitModal()
{
    // End:0x21
    if((ModalWindow != none) && ModalWindow.bWindowVisible)
    {
        return true;
    }
    ModalWindow = none;
    return false;
    return;
}

function WindowHidden()
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x3C [Loop If]
    if(Child != none)
    {
        Child.WindowHidden();
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return;
}

function WindowShown()
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x3C [Loop If]
    if(Child != none)
    {
        Child.WindowShown();
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return;
}

function bool CheckMousePassThrough(float X, float Y)
{
    return false;
    return;
}

final function bool WindowIsVisible()
{
    // End:0x0D
    if(self == Root)
    {
        return true;
    }
    // End:0x1A
    if(!bWindowVisible)
    {
        return false;
    }
    return ParentWindow.super(UWindowWindow).WindowIsVisible();
    return;
}

function SetParent(UWindowWindow NewParent)
{
    HideWindow();
    ParentWindow = NewParent;
    ShowWindow();
    return;
}

function UWindowMessageBox MessageBox(string Title, string Message, UWindowBase.MessageBoxButtons Buttons, UWindowBase.MessageBoxResult ESCResult, optional UWindowBase.MessageBoxResult EnterResult, optional int TimeOut)
{
    local UWindowMessageBox W;
    local UWindowFramedWindow f;

    W = UWindowMessageBox(Root.CreateWindow(Class'UWindow.UWindowMessageBox', 100.0000000, 100.0000000, 100.0000000, 100.0000000, self));
    W.SetupMessageBox(Title, Message, Buttons, ESCResult, EnterResult, TimeOut);
    f = UWindowFramedWindow(GetParent(Class'UWindow.UWindowFramedWindow'));
    // End:0x99
    if(f != none)
    {
        f.ShowModal(W);        
    }
    else
    {
        Root.ShowModal(W);
    }
    return W;
    return;
}

function MessageBoxDone(UWindowMessageBox W, UWindowBase.MessageBoxResult Result)
{
    return;
}

function WindowDone(UWindowWindow W)
{
    return;
}

function NotifyQuitUnreal()
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x3C [Loop If]
    if(Child != none)
    {
        Child.NotifyQuitUnreal();
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return;
}

function NotifyBeforeLevelChange()
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x3C [Loop If]
    if(Child != none)
    {
        Child.NotifyBeforeLevelChange();
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return;
}

function SetCursor(MouseCursor C)
{
    local UWindowWindow Child;

    Cursor = C;
    Child = LastChildWindow;
    J0x16:

    // End:0x4C [Loop If]
    if(Child != none)
    {
        Child.SetCursor(C);
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x16;
    }
    return;
}

function NotifyAfterLevelChange()
{
    local UWindowWindow Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x3C [Loop If]
    if(Child != none)
    {
        Child.NotifyAfterLevelChange();
        Child = Child.PrevSiblingWindow;
        // [Loop Continue]
        goto J0x0B;
    }
    return;
}

final function ReplaceText(out string Text, string Replace, string With)
{
    local int I;
    local string Input;

    Input = Text;
    Text = "";
    I = InStr(Input, Replace);
    J0x25:

    // End:0x84 [Loop If]
    if(I != -1)
    {
        Text = (Text $ Left(Input, I)) $ With;
        Input = Mid(Input, I + Len(Replace));
        I = InStr(Input, Replace);
        // [Loop Continue]
        goto J0x25;
    }
    Text = Text $ Input;
    return;
}

function StripCRLF(out string Text)
{
    ReplaceText(Text, Chr(13) $ Chr(10), "");
    ReplaceText(Text, Chr(13), "");
    ReplaceText(Text, Chr(10), "");
    return;
}
