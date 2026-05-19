class ShortCutWindow extends UWindowFramedWindow;

function Created()
{
    super.Created();
    return;
}

function BeginPlay()
{
    super(UWindowWindow).BeginPlay();
    WindowTitle = "Shortcut Window";
    ClientClass = Class'HGame.ShortCutClientWindow';
    ToolTip("short cut tool tip");
    SetAcceptsFocus();
    bTransient = false;
    bUWindowActive = true;
    bLeaveOnscreen = true;
    bAcceptsHotKeys = true;
    bSizable = true;
    return;
}

function Activated()
{
    local UWindowWindow Prev, Child;

    Child = LastChildWindow;
    J0x0B:

    // End:0x47 [Loop If]
    if(Child != none)
    {
        Prev = Child.PrevSiblingWindow;
        Child.Activated();
        Child = Prev;
        // [Loop Continue]
        goto J0x0B;
    }
    bUWindowActive = true;
    return;
}

function Close(optional bool bByParent)
{
    super(UWindowWindow).Close(bByParent);
    bUWindowActive = false;
    return;
}
