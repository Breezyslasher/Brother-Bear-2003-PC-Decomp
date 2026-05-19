class UWindowMenuBar extends UWindowListControl;

var UWindowMenuBarItem Selected;
var UWindowMenuBarItem Over;
var bool bAltDown;
var int Spacing;

function Created()
{
    ListClass = Class'UWindow.UWindowMenuBarItem';
    SetAcceptsHotKeys(true);
    super.Created();
    Spacing = 10;
    return;
}

function UWindowMenuBarItem AddHelpItem(string Caption)
{
    local UWindowMenuBarItem I;

    I = AddItem(Caption);
    I.SetHelp(true);
    return I;
    return;
}

function UWindowMenuBarItem AddItem(string Caption)
{
    local UWindowMenuBarItem I;

    I = UWindowMenuBarItem(Items.Append(Class'UWindow.UWindowMenuBarItem'));
    I.Owner = self;
    I.SetCaption(Caption);
    return I;
    return;
}

function ResolutionChanged(float W, float H)
{
    local UWindowMenuBarItem I;

    I = UWindowMenuBarItem(Items.Next);
    J0x19:

    // End:0x76 [Loop If]
    if(I != none)
    {
        // End:0x5A
        if(I.Menu != none)
        {
            I.Menu.ResolutionChanged(W, H);
        }
        I = UWindowMenuBarItem(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    super(UWindowWindow).ResolutionChanged(W, H);
    return;
}

function Paint(Canvas C, float MouseX, float MouseY)
{
    local float X, W, H;
    local UWindowMenuBarItem I;

    DrawMenuBar(C);
    I = UWindowMenuBarItem(Items.Next);
    J0x24:

    // End:0x129 [Loop If]
    if(I != none)
    {
        C.Font = Root.Fonts[0];
        TextSize(C, RemoveAmpersand(I.Caption), W, H);
        // End:0xC7
        if(I.bHelp)
        {
            DrawItem(C, I, WinWidth - (W + byte(Spacing)), 1.0000000, W + byte(Spacing), 14.0000000);            
        }
        else
        {
            DrawItem(C, I, X, 1.0000000, W + byte(Spacing), 14.0000000);
            X = (X + W) + byte(Spacing);
        }
        I = UWindowMenuBarItem(I.Next);
        // [Loop Continue]
        goto J0x24;
    }
    return;
}

function MouseMove(float X, float Y)
{
    local UWindowMenuBarItem I;

    super(UWindowDialogControl).MouseMove(X, Y);
    Over = none;
    I = UWindowMenuBarItem(Items.Next);
    J0x30:

    // End:0xF5 [Loop If]
    if(I != none)
    {
        // End:0xD9
        if((X >= I.ItemLeft) && X <= (I.ItemLeft + I.ItemWidth))
        {
            // End:0xCE
            if(Selected != none)
            {
                // End:0xCB
                if(Selected != I)
                {
                    Selected.DeSelect();
                    Selected = I;
                    Selected.Select();
                    Select(Selected);
                }                
            }
            else
            {
                Over = I;
            }
        }
        I = UWindowMenuBarItem(I.Next);
        // [Loop Continue]
        goto J0x30;
    }
    return;
}

function MouseLeave()
{
    super(UWindowDialogControl).MouseLeave();
    Over = none;
    return;
}

function Select(UWindowMenuBarItem I)
{
    return;
}

function LMouseDown(float X, float Y)
{
    local UWindowMenuBarItem I;

    I = UWindowMenuBarItem(Items.Next);
    J0x19:

    // End:0xE7 [Loop If]
    if(I != none)
    {
        // End:0xCB
        if((X >= I.ItemLeft) && X <= (I.ItemLeft + I.ItemWidth))
        {
            // End:0x80
            if(Selected != none)
            {
                Selected.DeSelect();
            }
            // End:0xA4
            if(Selected == I)
            {
                Selected = none;
                Over = I;                
            }
            else
            {
                Selected = I;
                Selected.Select();
            }
            Select(Selected);
            return;
        }
        I = UWindowMenuBarItem(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    // End:0x101
    if(Selected != none)
    {
        Selected.DeSelect();
    }
    Selected = none;
    Select(Selected);
    return;
}

function DrawItem(Canvas C, UWindowList Item, float X, float Y, float W, float H)
{
    local string Text, Underline;

    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    UWindowMenuBarItem(Item).ItemLeft = X;
    UWindowMenuBarItem(Item).ItemWidth = W;
    LookAndFeel.Menu_DrawMenuBarItem(self, UWindowMenuBarItem(Item), X, Y, W, H, C);
    return;
}

function DrawMenuBar(Canvas C)
{
    DrawStretchedTexture(C, 0.0000000, 0.0000000, WinWidth, 16.0000000, Texture'UWindow.Icons.MenuBar');
    return;
}

function CloseUp()
{
    // End:0x21
    if(Selected != none)
    {
        Selected.DeSelect();
        Selected = none;
    }
    return;
}

function Close(optional bool bByParent)
{
    Root.Console.CloseUWindow();
    return;
}

function UWindowMenuBar GetMenuBar()
{
    return self;
    return;
}

function bool HotKeyDown(int Key, float X, float Y)
{
    local UWindowMenuBarItem I;

    // End:0x14
    if(Key == 18)
    {
        bAltDown = true;
    }
    // End:0xBF
    if(bAltDown)
    {
        I = UWindowMenuBarItem(Items.Next);
        J0x36:

        // End:0xBF [Loop If]
        if(I != none)
        {
            // End:0xA3
            if(Key == bool(I.HotKey))
            {
                // End:0x74
                if(Selected != none)
                {
                    Selected.DeSelect();
                }
                Selected = I;
                Selected.Select();
                Select(Selected);
                bAltDown = false;
                return true;
            }
            I = UWindowMenuBarItem(I.Next);
            // [Loop Continue]
            goto J0x36;
        }
    }
    return false;
    return;
}

function bool HotKeyUp(int Key, float X, float Y)
{
    // End:0x14
    if(Key == 18)
    {
        bAltDown = false;
    }
    return false;
    return;
}

function KeyDown(int Key, float X, float Y)
{
    local UWindowMenuBarItem I;

    switch(Key)
    {
        // End:0x9C
        case 37:
            I = UWindowMenuBarItem(Selected.Prev);
            // End:0x5A
            if((I == none) || I == Items)
            {
                I = UWindowMenuBarItem(Items.Last);
            }
            // End:0x74
            if(Selected != none)
            {
                Selected.DeSelect();
            }
            Selected = I;
            Selected.Select();
            Select(Selected);
            // End:0x123
            break;
        // End:0x120
        case 39:
            I = UWindowMenuBarItem(Selected.Next);
            // End:0xDE
            if(I == none)
            {
                I = UWindowMenuBarItem(Items.Next);
            }
            // End:0xF8
            if(Selected != none)
            {
                Selected.DeSelect();
            }
            Selected = I;
            Selected.Select();
            Select(Selected);
            // End:0x123
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function MenuCmd(int Menu, int Item)
{
    local UWindowMenuBarItem I;
    local int J;

    J = 0;
    I = UWindowMenuBarItem(Items.Next);
    J0x20:

    // End:0xD1 [Loop If]
    if(I != none)
    {
        // End:0xAE
        if((J == Menu) && I.Menu != none)
        {
            // End:0x6A
            if(Selected != none)
            {
                Selected.DeSelect();
            }
            Selected = I;
            Selected.Select();
            Select(Selected);
            I.Menu.MenuCmd(Item);
            return;
        }
        J++;
        I = UWindowMenuBarItem(I.Next);
        // [Loop Continue]
        goto J0x20;
    }
    return;
}
