class UWindowConsoleWindow extends UWindowFramedWindow;

var float OldParentWidth;
var float OldParentHeight;

function Created()
{
    super.Created();
    bSizable = true;
    bStatusBar = true;
    bLeaveOnscreen = true;
    OldParentWidth = ParentWindow.WinWidth;
    OldParentHeight = ParentWindow.WinHeight;
    SetDimensions();
    SetAcceptsFocus();
    return;
}

function ShowWindow()
{
    super(UWindowWindow).ShowWindow();
    // End:0x66
    if((ParentWindow.WinWidth != OldParentWidth) || ParentWindow.WinHeight != OldParentHeight)
    {
        SetDimensions();
        OldParentWidth = ParentWindow.WinWidth;
        OldParentHeight = ParentWindow.WinHeight;
    }
    return;
}

function ResolutionChanged(float W, float H)
{
    SetDimensions();
    return;
}

function SetDimensions()
{
    // End:0x2C
    if(ParentWindow.WinWidth < byte(500))
    {
        SetSize(200.0000000, 150.0000000);        
    }
    else
    {
        SetSize(410.0000000, 310.0000000);
    }
    WinLeft = (ParentWindow.WinWidth / byte(2)) - (WinWidth / byte(2));
    WinTop = (ParentWindow.WinHeight / byte(2)) - (WinHeight / byte(2));
    return;
}

function Close(optional bool bByParent)
{
    ClientArea.Close(true);
    Root.Console.HideConsole();
    return;
}

defaultproperties
{
    ClientClass=Class'UWindow.UWindowConsoleClientWindow'
    WindowTitle="System Console"
}