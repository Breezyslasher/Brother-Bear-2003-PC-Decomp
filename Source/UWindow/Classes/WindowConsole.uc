class WindowConsole extends Console
    transient
    config;

var UWindowRootWindow Root;
var() config string RootWindow;
var float OldClipX;
var float OldClipY;
var bool bCreatedRoot;
var float MouseX;
var float MouseY;
var Class<UWindowConsoleWindow> ConsoleClass;
var config float MouseScale;
var config bool ShowDesktop;
var config bool bShowConsole;
var bool bBlackout;
var bool bUWindowType;
var bool bUWindowActive;
var bool bQuickKeyEnable;
var bool bLocked;
var bool bLevelChange;
var string OldLevel;
var globalconfig byte ConsoleKey;
var config Console.EInputKey UWindowKey;
var UWindowConsoleWindow ConsoleWindow;

function ResetUWindow()
{
    // End:0x1A
    if(Root != none)
    {
        Root.Close();
    }
    Root = none;
    bCreatedRoot = false;
    ConsoleWindow = none;
    bShowConsole = false;
    CloseUWindow();
    return;
}

event bool KeyEvent(Console.EInputKey Key, Console.EInputAction Action, float Delta)
{
    local byte k;

    k = Key;
    switch(Action)
    {
        // End:0x78
        case 1:
            switch(k)
            {
                // End:0x3E
                case 27:
                    // End:0x2E
                    if(bLocked)
                    {
                        return true;
                    }
                    bQuickKeyEnable = false;
                    LaunchUWindow();
                    return true;
                // End:0x72
                case ConsoleKey:
                    // End:0x51
                    if(bLocked)
                    {
                        return true;
                    }
                    bQuickKeyEnable = true;
                    LaunchUWindow();
                    // End:0x70
                    if(!bShowConsole)
                    {
                        ShowConsole();
                    }
                    return true;
                // End:0xFFFF
                default:
                    // End:0x7B
                    break;
                    break;
            }
        // End:0xFFFF
        default:
            return false;
            break;
    }
    return;
}

function ShowConsole()
{
    return;
    // End:0x18
    if(!Root.bAllowConsole)
    {
        return;
    }
    bShowConsole = true;
    // End:0x38
    if(bCreatedRoot)
    {
        ConsoleWindow.ShowWindow();
    }
    return;
}

function HideConsole()
{
    ConsoleLines = 0;
    bShowConsole = false;
    // End:0x29
    if(ConsoleWindow != none)
    {
        ConsoleWindow.HideWindow();
    }
    return;
}

event Tick(float Delta)
{
    super.Tick(Delta);
    // End:0xAE
    if((bLevelChange && Root != none) && string(Viewport.Actor.Level) != OldLevel)
    {
        OldLevel = string(Viewport.Actor.Level);
        // End:0x9F
        if(Viewport.Actor.Level != Viewport.Actor.GetEntryLevel())
        {
            bLevelChange = false;
        }
        Root.NotifyAfterLevelChange();
    }
    return;
}

function ToggleUWindow()
{
    return;
}

function LaunchUWindow(optional bool bPause)
{
    local int I;

    Viewport.bSuspendPrecaching = true;
    bUWindowActive = !bQuickKeyEnable;
    Viewport.bShowWindowsMouse = true;
    // End:0x89
    if(!bQuickKeyEnable && bPause)
    {
        // End:0x89
        if(bool(Viewport.Actor.Level.NetMode) == bool(NM_Standalone))
        {
            Viewport.Actor.SetPause(true);
        }
    }
    // End:0xA5
    if(Root != none)
    {
        Root.bWindowVisible = true;
    }
    GotoState('UWindow');
    return;
}

function CloseUWindow()
{
    // End:0x24
    if(!bQuickKeyEnable)
    {
        Viewport.Actor.SetPause(false);
    }
    bNoDrawWorld = false;
    bQuickKeyEnable = false;
    bUWindowActive = false;
    Viewport.bShowWindowsMouse = false;
    // End:0x69
    if(Root != none)
    {
        Root.bWindowVisible = false;
    }
    GotoState('None');
    Viewport.bSuspendPrecaching = false;
    return;
}

function CreateRootWindow(Canvas Canvas)
{
    local int I;

    // End:0x36
    if(Canvas != none)
    {
        OldClipX = Canvas.ClipX;
        OldClipY = Canvas.ClipY;        
    }
    else
    {
        OldClipX = 0.0000000;
        OldClipY = 0.0000000;
    }
    LogInternal("Creating root window: " $ RootWindow);
    Root = new (none) Class<UWindowRootWindow>(DynamicLoadObject(RootWindow, Class'Core.Class'));
    Root.BeginPlay();
    Root.WinTop = 0.0000000;
    Root.WinLeft = 0.0000000;
    // End:0x165
    if(Canvas != none)
    {
        Root.WinWidth = Canvas.ClipX / Root.GUIScale;
        Root.WinHeight = Canvas.ClipY / Root.GUIScale;
        Root.RealWidth = Canvas.ClipX;
        Root.RealHeight = Canvas.ClipY;        
    }
    else
    {
        Root.WinWidth = 0.0000000;
        Root.WinHeight = 0.0000000;
        Root.RealWidth = 0.0000000;
        Root.RealHeight = 0.0000000;
    }
    Root.ClippingRegion.X = 0;
    Root.ClippingRegion.Y = 0;
    Root.ClippingRegion.W = bool(Root.WinWidth);
    Root.ClippingRegion.H = bool(Root.WinHeight);
    Root.Console = self;
    Root.bUWindowActive = bUWindowActive;
    Root.Created();
    bCreatedRoot = true;
    ConsoleWindow = UWindowConsoleWindow(Root.CreateWindow(ConsoleClass, 100.0000000, 100.0000000, 200.0000000, 200.0000000));
    // End:0x2A6
    if(!bShowConsole)
    {
        HideConsole();
    }
    UWindowConsoleClientWindow(ConsoleWindow.ClientArea).TextArea.AddText(" ");
    I = 0;
    J0x2D6:

    // End:0x31D [Loop If]
    if(I < 4)
    {
        UWindowConsoleClientWindow(ConsoleWindow.ClientArea).TextArea.AddText(MsgText[I]);
        I++;
        // [Loop Continue]
        goto J0x2D6;
    }
    return;
}

function RenderUWindow(Canvas Canvas)
{
    local UWindowWindow NewFocusWindow;

    Canvas.bNoSmooth = true;
    Canvas.Z = 1.0000000;
    Canvas.Style = 1;
    Canvas.DrawColor.R = bool(255);
    Canvas.DrawColor.G = bool(255);
    Canvas.DrawColor.B = bool(255);
    // End:0xE2
    if(Viewport.bWindowsMouseAvailable && Root != none)
    {
        MouseX = Viewport.WindowsMouseX / Root.GUIScale;
        MouseY = Viewport.WindowsMouseY / Root.GUIScale;
    }
    // End:0xF8
    if(!bCreatedRoot)
    {
        CreateRootWindow(Canvas);
    }
    Root.bWindowVisible = true;
    Root.bUWindowActive = bUWindowActive;
    Root.bQuickKeyEnable = bQuickKeyEnable;
    // End:0x2CA
    if((Canvas.ClipX != OldClipX) || Canvas.ClipY != OldClipY)
    {
        OldClipX = Canvas.ClipX;
        OldClipY = Canvas.ClipY;
        Root.WinTop = 0.0000000;
        Root.WinLeft = 0.0000000;
        Root.WinWidth = Canvas.ClipX / Root.GUIScale;
        Root.WinHeight = Canvas.ClipY / Root.GUIScale;
        Root.RealWidth = Canvas.ClipX;
        Root.RealHeight = Canvas.ClipY;
        Root.ClippingRegion.X = 0;
        Root.ClippingRegion.Y = 0;
        Root.ClippingRegion.W = bool(Root.WinWidth);
        Root.ClippingRegion.H = bool(Root.WinHeight);
        Root.Resized();
    }
    // End:0x2F6
    if(MouseX > Root.WinWidth)
    {
        MouseX = Root.WinWidth;
    }
    // End:0x322
    if(MouseY > Root.WinHeight)
    {
        MouseY = Root.WinHeight;
    }
    // End:0x339
    if(MouseX < byte(0))
    {
        MouseX = 0.0000000;
    }
    // End:0x350
    if(MouseY < byte(0))
    {
        MouseY = 0.0000000;
    }
    NewFocusWindow = Root.CheckKeyFocusWindow();
    // End:0x3C1
    if(NewFocusWindow != Root.KeyFocusWindow)
    {
        Root.KeyFocusWindow.KeyFocusExit();
        Root.KeyFocusWindow = NewFocusWindow;
        Root.KeyFocusWindow.KeyFocusEnter();
    }
    Root.MoveMouse(MouseX, MouseY);
    Root.WindowEvent(9, Canvas, MouseX, MouseY, 0);
    // End:0x423
    if(bUWindowActive || bQuickKeyEnable)
    {
        Root.DrawMouse(Canvas);
    }
    return;
}

event Message(PlayerReplicationInfo PRI, coerce string Msg, name N)
{
    local string OutText;

    super.Message(PRI, Msg, N);
    // End:0x2B
    if(Viewport.Actor == none)
    {
        return;
    }
    // End:0xDA
    if(Msg != "")
    {
        // End:0x93
        if((MsgType[TopLine] == 'Say') || MsgType[TopLine] == 'TeamSay')
        {
            OutText = (MsgPlayer[TopLine].PlayerName $ ": ") $ MsgText[TopLine];            
        }
        else
        {
            OutText = MsgText[TopLine];
        }
        // End:0xDA
        if(ConsoleWindow != none)
        {
            UWindowConsoleClientWindow(ConsoleWindow.ClientArea).TextArea.AddText(OutText);
        }
    }
    return;
}

event AddString(coerce string Msg)
{
    super.AddString(Msg);
    // End:0x4D
    if(Msg != "")
    {
        // End:0x4D
        if(ConsoleWindow != none)
        {
            UWindowConsoleClientWindow(ConsoleWindow.ClientArea).TextArea.AddText(Msg);
        }
    }
    return;
}

function UpdateHistory()
{
    History[bool(byte(HistoryCur++) % byte(16))] = TypedStr;
    // End:0x30
    if(HistoryCur > HistoryBot)
    {
        HistoryBot++;
    }
    // End:0x55
    if((HistoryCur - HistoryTop) >= 16)
    {
        HistoryTop = (HistoryCur - 16) + 1;
    }
    return;
}

function HistoryUp()
{
    // End:0x41
    if(HistoryCur > HistoryTop)
    {
        History[bool(byte(HistoryCur) % byte(16))] = TypedStr;
        TypedStr = History[bool(byte(--HistoryCur) % byte(16))];
    }
    return;
}

function HistoryDown()
{
    History[bool(byte(HistoryCur) % byte(16))] = TypedStr;
    // End:0x44
    if(HistoryCur < HistoryBot)
    {
        TypedStr = History[bool(byte(++HistoryCur) % byte(16))];        
    }
    else
    {
        TypedStr = "";
    }
    return;
}

function NotifyLevelChange()
{
    super.NotifyLevelChange();
    bLevelChange = true;
    // End:0x28
    if(Root != none)
    {
        Root.NotifyBeforeLevelChange();
    }
    return;
}

state UWindow
{
    event PostRender(Canvas Canvas)
    {
        // End:0x1A
        if(bTimeDemo)
        {
            TimeDemoCalc();
            TimeDemoRender(Canvas);
        }
        // End:0x36
        if(Root != none)
        {
            Root.bUWindowActive = true;
        }
        RenderUWindow(Canvas);
        return;
    }

    event bool KeyType(Console.EInputKey Key)
    {
        // End:0x2D
        if(Root != none)
        {
            Root.WindowEvent(8, none, MouseX, MouseY, bool(Key));
        }
        return true;
        return;
    }
Begin:

    stop;            
}

defaultproperties
{
    RootWindow="UWindow.UWindowRootWindow"
    ConsoleClass=Class'UWindow.UWindowConsoleWindow'
    MouseScale=0.6000000
    ConsoleKey=192
}