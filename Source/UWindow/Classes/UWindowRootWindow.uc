class UWindowRootWindow extends UWindowWindow
    config;

var UWindowWindow MouseWindow;
var bool bMouseCapture;
var float MouseX;
var float MouseY;
var float OldMouseX;
var float OldMouseY;
var WindowConsole Console;
var UWindowWindow FocusedWindow;
var UWindowWindow KeyFocusWindow;
var MouseCursor NormalCursor;
var MouseCursor MoveCursor;
var MouseCursor DiagCursor1;
var MouseCursor HandCursor;
var MouseCursor HSplitCursor;
var MouseCursor VSplitCursor;
var MouseCursor DiagCursor2;
var MouseCursor NSCursor;
var MouseCursor WECursor;
var MouseCursor WaitCursor;
var bool bQuickKeyEnable;
var UWindowHotkeyWindowList HotkeyWindows;
var config float GUIScale;
var float RealWidth;
var float RealHeight;
var Font Fonts[10];
var UWindowLookAndFeel LooksAndFeels[20];
var config string LookAndFeelClass;
var bool bRequestQuit;
var float QuitTime;
var bool bAllowConsole;
var bool bShowMouseSparkle;
var bool bHideMouse;

function BeginPlay()
{
    Root = self;
    MouseWindow = self;
    KeyFocusWindow = self;
    return;
}

function UWindowLookAndFeel GetLookAndFeel(string LFClassName)
{
    local int I;
    local Class<UWindowLookAndFeel> LFClass;

    LFClass = Class<UWindowLookAndFeel>(DynamicLoadObject(LFClassName, Class'Core.Class'));
    I = 0;
    J0x22:

    // End:0xA9 [Loop If]
    if(I < 20)
    {
        // End:0x75
        if(LooksAndFeels[I] == none)
        {
            LooksAndFeels[I] = new LFClass;
            LooksAndFeels[I].Setup();
            return LooksAndFeels[I];
        }
        // End:0x9F
        if(LooksAndFeels[I].Class == LFClass)
        {
            return LooksAndFeels[I];
        }
        I++;
        // [Loop Continue]
        goto J0x22;
    }
    LogInternal("Out of LookAndFeel array space!!");
    return none;
    return;
}

function Created()
{
    LookAndFeel = GetLookAndFeel(LookAndFeelClass);
    SetupFonts();
    NormalCursor.Tex = Texture'UWindow.Icons.MouseCursor';
    NormalCursor.HotX = 0;
    NormalCursor.HotY = 0;
    NormalCursor.WindowsCursor = Console.Viewport.0;
    MoveCursor.Tex = Texture'UWindow.Icons.MouseMove';
    MoveCursor.HotX = 8;
    MoveCursor.HotY = 8;
    MoveCursor.WindowsCursor = Console.Viewport.1;
    DiagCursor1.Tex = Texture'UWindow.Icons.MouseDiag1';
    DiagCursor1.HotX = 8;
    DiagCursor1.HotY = 8;
    DiagCursor1.WindowsCursor = Console.Viewport.4;
    HandCursor.Tex = Texture'UWindow.Icons.MouseHand';
    HandCursor.HotX = 11;
    HandCursor.HotY = 1;
    HandCursor.WindowsCursor = Console.Viewport.0;
    HSplitCursor.Tex = Texture'UWindow.Icons.MouseHSplit';
    HSplitCursor.HotX = 9;
    HSplitCursor.HotY = 9;
    HSplitCursor.WindowsCursor = Console.Viewport.5;
    VSplitCursor.Tex = Texture'UWindow.Icons.MouseVSplit';
    VSplitCursor.HotX = 9;
    VSplitCursor.HotY = 9;
    VSplitCursor.WindowsCursor = Console.Viewport.3;
    DiagCursor2.Tex = Texture'UWindow.Icons.MouseDiag2';
    DiagCursor2.HotX = 7;
    DiagCursor2.HotY = 7;
    DiagCursor2.WindowsCursor = Console.Viewport.2;
    NSCursor.Tex = Texture'UWindow.Icons.MouseNS';
    NSCursor.HotX = 3;
    NSCursor.HotY = 7;
    NSCursor.WindowsCursor = Console.Viewport.3;
    WECursor.Tex = Texture'UWindow.Icons.MouseWE';
    WECursor.HotX = 7;
    WECursor.HotY = 3;
    WECursor.WindowsCursor = Console.Viewport.5;
    WaitCursor.Tex = Texture'UWindow.Icons.MouseWait';
    WECursor.HotX = 6;
    WECursor.HotY = 9;
    WECursor.WindowsCursor = Console.Viewport.6;
    HotkeyWindows = new Class'UWindow.UWindowHotkeyWindowList';
    HotkeyWindows.Last = HotkeyWindows;
    HotkeyWindows.Next = none;
    HotkeyWindows.Sentinel = HotkeyWindows;
    Cursor = NormalCursor;
    bShowMouseSparkle = true;
    return;
}

function MoveMouse(float X, float Y)
{
    local UWindowWindow NewMouseWindow;
    local float tX, tY;

    MouseX = X;
    MouseY = Y;
    // End:0x3A
    if(!bMouseCapture)
    {
        NewMouseWindow = FindWindowUnder(X, Y);        
    }
    else
    {
        NewMouseWindow = MouseWindow;
    }
    // End:0x7D
    if(NewMouseWindow != MouseWindow)
    {
        MouseWindow.MouseLeave();
        NewMouseWindow.MouseEnter();
        MouseWindow = NewMouseWindow;
    }
    // End:0xE5
    if((MouseX != OldMouseX) || MouseY != OldMouseY)
    {
        OldMouseX = MouseX;
        OldMouseY = MouseY;
        MouseWindow.GetMouseXY(tX, tY);
        MouseWindow.MouseMove(tX, tY);
    }
    return;
}

function DisableMouse()
{
    bHideMouse = true;
    return;
}

function EnableMouse()
{
    bHideMouse = false;
    return;
}

function DrawMouse(Canvas C)
{
    local int nSaveStyle;

    // End:0x0B
    if(bHideMouse)
    {
        return;
    }
    // End:0x54
    if(Console.Viewport.bWindowsMouseAvailable)
    {
        Console.Viewport.SelectedCursor = MouseWindow.Cursor.WindowsCursor;        
    }
    else
    {
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
        C.bNoSmooth = true;
        C.SetPos((MouseX * GUIScale) - byte(MouseWindow.Cursor.HotX), (MouseY * GUIScale) - byte(MouseWindow.Cursor.HotY));
        C.DrawIcon(MouseWindow.Cursor.Tex, 1.0000000);
        // End:0x1FD
        if(bShowMouseSparkle && MouseWindow.Cursor.tex2 != none)
        {
            nSaveStyle = bool(C.Style);
            C.Style = 3;
            C.SetPos((MouseX * GUIScale) + byte(MouseWindow.Cursor.Tex2XOffset), (MouseY * GUIScale) + byte(MouseWindow.Cursor.Tex2XOffset));
            C.DrawIcon(MouseWindow.Cursor.tex2, 1.0000000);
            C.Style = bool(nSaveStyle);
        }
    }
    return;
}

function bool CheckCaptureMouseUp()
{
    local float X, Y;

    // End:0x45
    if(bMouseCapture)
    {
        MouseWindow.GetMouseXY(X, Y);
        MouseWindow.LMouseUp(X, Y);
        bMouseCapture = false;
        return true;
    }
    return false;
    return;
}

function bool CheckCaptureMouseDown()
{
    local float X, Y;

    // End:0x45
    if(bMouseCapture)
    {
        MouseWindow.GetMouseXY(X, Y);
        MouseWindow.LMouseDown(X, Y);
        bMouseCapture = false;
        return true;
    }
    return false;
    return;
}

function CancelCapture()
{
    bMouseCapture = false;
    return;
}

function CaptureMouse(optional UWindowWindow W)
{
    bMouseCapture = true;
    // End:0x1E
    if(W != none)
    {
        MouseWindow = W;
    }
    return;
}

function Texture GetLookAndFeelTexture()
{
    return LookAndFeel.Active;
    return;
}

function bool IsActive()
{
    return true;
    return;
}

function AddHotkeyWindow(UWindowWindow W)
{
    UWindowHotkeyWindowList(HotkeyWindows.Insert(Class'UWindow.UWindowHotkeyWindowList')).Window = W;
    return;
}

function RemoveHotkeyWindow(UWindowWindow W)
{
    local UWindowHotkeyWindowList L;

    L = HotkeyWindows.FindWindow(W);
    // End:0x34
    if(L != none)
    {
        L.Remove();
    }
    return;
}

function WindowEvent(UWindowWindow.WinMessage Msg, Canvas C, float X, float Y, int Key)
{
    switch(Msg)
    {
        // End:0x29
        case 7:
            // End:0x26
            if(HotKeyDown(Key, X, Y))
            {
                return;
            }
            // End:0x4E
            break;
        // End:0x4B
        case 6:
            // End:0x48
            if(HotKeyUp(Key, X, Y))
            {
                return;
            }
            // End:0x4E
            break;
        // End:0xFFFF
        default:
            break;
    }
    super.WindowEvent(Msg, C, X, Y, Key);
    return;
}

function bool HotKeyDown(int Key, float X, float Y)
{
    local UWindowHotkeyWindowList L;

    L = UWindowHotkeyWindowList(HotkeyWindows.Next);
    J0x19:

    // End:0x82 [Loop If]
    if(L != none)
    {
        // End:0x66
        if((L.Window != self) && L.Window.HotKeyDown(Key, X, Y))
        {
            return true;
        }
        L = UWindowHotkeyWindowList(L.Next);
        // [Loop Continue]
        goto J0x19;
    }
    return false;
    return;
}

function bool HotKeyUp(int Key, float X, float Y)
{
    local UWindowHotkeyWindowList L;

    L = UWindowHotkeyWindowList(HotkeyWindows.Next);
    J0x19:

    // End:0x82 [Loop If]
    if(L != none)
    {
        // End:0x66
        if((L.Window != self) && L.Window.HotKeyUp(Key, X, Y))
        {
            return true;
        }
        L = UWindowHotkeyWindowList(L.Next);
        // [Loop Continue]
        goto J0x19;
    }
    return false;
    return;
}

function CloseActiveWindow()
{
    // End:0x1D
    if(ActiveWindow != none)
    {
        ActiveWindow.EscClose();        
    }
    else
    {
        Console.CloseUWindow();
    }
    return;
}

function Resized()
{
    ResolutionChanged(WinWidth, WinHeight);
    return;
}

function SetScale(float NewScale)
{
    local string langCode;

    WinWidth = RealWidth / NewScale;
    WinHeight = RealHeight / NewScale;
    GUIScale = NewScale;
    ClippingRegion.X = 0;
    ClippingRegion.Y = 0;
    ClippingRegion.W = bool(WinWidth);
    ClippingRegion.H = bool(WinHeight);
    langCode = GetLanguage();
    switch(Caps(langCode))
    {
        // End:0x86
        case "SIM":
        // End:0x8E
        case "CHI":
        // End:0x96
        case "TRA":
        // End:0x9E
        case "KOR":
        // End:0xA6
        case "THA":
        // End:0xAE
        case "JAP":
        // End:0xB6
        case "POL":
        // End:0xBE
        case "GRE":
        // End:0xC6
        case "RUS":
        // End:0xCE
        case "CHE":
        // End:0xD9
        case "CZE":
            // End:0xFD
            break;
        // End:0xE1
        case "ENG":
        // End:0xE9
        case "INT":
        // End:0xF1
        case "GER":
        // End:0xFFFF
        default:
            SetupFonts();
            // End:0xFD
            break;
            break;
    }
    Resized();
    return;
}

final function SetPosScaled(Canvas C, float X, float Y)
{
    C.SetPos(X * Root.GUIScale, Y * Root.GUIScale);
    return;
}

final function DrawTileScaled(Canvas C, Texture Tex, float XL, float YL, float U, float V, float UL, float VL)
{
    C.__NFUN_466__(Tex, XL * Root.GUIScale, YL * Root.GUIScale, U, V, UL, VL);
    return;
}

function SetupFonts()
{
    Fonts[5] = Font'UWindow.FontHPMenuMedium';
    Fonts[4] = Font'UWindow.FontHPMenuLarge';
    // End:0x64
    if(GUIScale > 1.4000000)
    {
        Fonts[0] = Font'UWindow.MenuFontSmall1024';
        Fonts[1] = Font'UWindow.MenuFontSmallBold1024';
        Fonts[2] = Font'UWindow.MenuFontLarge1024';
        Fonts[3] = Font'UWindow.MenuFontLargeBold1024';        
    }
    else
    {
        // End:0xAC
        if(GUIScale > 1.2000000)
        {
            Fonts[0] = Font'UWindow.MenuFontSmall800';
            Fonts[1] = Font'UWindow.MenuFontSmallBold800';
            Fonts[2] = Font'UWindow.MenuFontLarge800';
            Fonts[3] = Font'UWindow.MenuFontLargeBold800';            
        }
        else
        {
            // End:0xF4
            if(GUIScale ~= 1.0000000)
            {
                Fonts[0] = Font'UWindow.MenuFontSmall640';
                Fonts[1] = Font'UWindow.MenuFontSmallBold640';
                Fonts[2] = Font'UWindow.MenuFontLarge640';
                Fonts[3] = Font'UWindow.MenuFontLargeBold640';                
            }
            else
            {
                Fonts[0] = Font'UWindow.MenuFontSmall512';
                Fonts[1] = Font'UWindow.MenuFontSmallBold512';
                Fonts[2] = Font'UWindow.MenuFontLarge512';
                Fonts[3] = Font'UWindow.MenuFontLargeBold512';
            }
        }
    }
    return;
}

function ChangeLookAndFeel(string NewLookAndFeel)
{
    LookAndFeelClass = NewLookAndFeel;
    SaveConfig();
    Console.ResetUWindow();
    return;
}

function HideWindow()
{
    return;
}

function SetMousePos(float X, float Y)
{
    Console.MouseX = X;
    Console.MouseY = Y;
    return;
}

function QuitGame()
{
    bRequestQuit = true;
    QuitTime = 0.0000000;
    NotifyQuitUnreal();
    return;
}

function DoQuitGame(bool bRestartFE)
{
    SaveConfig();
    Console.SaveConfig();
    Console.Viewport.Actor.SaveConfig();
    Close();
    // End:0x6E
    if(bRestartFE)
    {
        Console.Viewport.Actor.ConsoleCommand("exitrestart");        
    }
    else
    {
        Console.Viewport.Actor.ConsoleCommand("exit");
    }
    return;
}

function Tick(float Delta)
{
    // End:0x2B
    if(bRequestQuit)
    {
        // End:0x1F
        if(QuitTime > 0.2500000)
        {
            DoQuitGame(false);
        }
        QuitTime += Delta;
    }
    super.Tick(Delta);
    return;
}

defaultproperties
{
    GUIScale=1.0000000
    LookAndFeelClass="UWindow.UWindowWin95LookAndFeel"
    bAllowConsole=true
}